-- Ikemen GO 1.0.0 - State Reader PoC
-- Place in: external/mods/ai_state_reader.lua
-- Reads any P1/P2 during a match. No character modifications.

local LOG = 'ai_state_reader.log'
local ticks = 0
local last = {}
local first_ok = false
local errors_seen = {}

local function write(msg, console)
    local f = io.open(LOG, 'a')
    if f then
        f:write(os.date('%Y-%m-%d %H:%M:%S'), ' ', msg, '\n')
        f:close()
    end
    if console and type(printConsole) == 'function' then
        pcall(printConsole, '[AI STATE] ' .. msg)
    end
end

local function safe(label, fn)
    local ok, value = pcall(fn)
    if ok then return value end
    if not errors_seen[label] then
        errors_seen[label] = true
        write('ERROR ' .. label .. ': ' .. tostring(value), true)
    end
    return nil
end

local function tostring_safe(v)
    if v == nil then return 'nil' end
    return tostring(v)
end

local function snapshot(no)
    -- player(n) selects player by PlayerNo, 1-based; not a character name.
    local found = safe('player(' .. no .. ')', function() return player(no) end)
    if not found then return nil end
    local p = {slot = no}
    p.name = safe('name', function() return name() end)
    p.hp = safe('life', function() return life() end)
    p.x = safe('posX', function() return posX() end)
    p.state = safe('stateNo', function() return stateNo() end)
    p.move = safe('moveType', function() return moveType() end)
    p.dist = safe('p2BodyDistX', function() return p2BodyDistX() end)
    -- v5.3: live projectiles / helpers owned by this player (to measure bullet damage)
    p.nproj = safe('numProj', function() return numProj() end)
    p.nhelper = safe('numHelper', function() return numHelper() end)
    return p
end

local function describe(p)
    -- New fields go at the end so older log parsers (regex up to Move=/Dist=) still match.
    return string.format('P%d name=%s HP=%s X=%s State=%s Move=%s Dist=%s NumProj=%s NumHelper=%s',
        p.slot, tostring_safe(p.name), tostring_safe(p.hp),
        tostring_safe(p.x), tostring_safe(p.state),
        tostring_safe(p.move), tostring_safe(p.dist),
        tostring_safe(p.nproj), tostring_safe(p.nhelper))
end

local function probe()
    ticks = ticks + 1
    if ticks == 1 then write('loop hook invoked for the first time', true) end
    -- Avoid writing every frame; still detect changes quickly.
    if ticks % 5 ~= 0 then return end

    local p1 = snapshot(1)
    local p2 = snapshot(2)
    if not p1 or not p2 then
        if ticks % 300 == 0 then
            write('loop active, waiting for both players (tick=' .. ticks .. ')', false)
        end
        return
    end
    if not first_ok then
        first_ok = true
        write('Both players found; state sampling started', true)
    end
    for _, p in ipairs({p1, p2}) do
        local key = tostring_safe(p.state) .. '/' .. tostring_safe(p.move) .. '/' .. tostring_safe(p.hp)
        local prior = last[p.slot]
        if prior ~= key or ticks % 120 == 0 then
            local kind = prior ~= key and 'CHANGE' or 'SAMPLE'
            write(kind .. ' tick=' .. ticks .. ' ' .. describe(p), prior ~= key)
            last[p.slot] = key
        end
    end
end

write('Module loaded; registering loop hook', true)
if type(hook) == 'table' and type(hook.add) == 'function' then
    hook.add('loop', 'ai_state_reader', function()
        local ok, err = pcall(probe)
        if not ok and not errors_seen.probe then
            errors_seen.probe = true
            write('ERROR probe: ' .. tostring(err), true)
        end
    end)
    write('loop hook registered', true)
else
    write('ERROR: hook.add unavailable', true)
end