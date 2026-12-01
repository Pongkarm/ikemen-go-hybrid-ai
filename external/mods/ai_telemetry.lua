-- Ikemen GO P1/P2 telemetry, atomic replacement to avoid partial reads.
local OUT = 'ai_telemetry.tsv'
local TMP = OUT .. '.tmp'
local tick = 0
local function sample(n)
    local ok, selected = pcall(player, n)
    if not ok or selected ~= true then return nil end
    local good, x, face, st, hp = pcall(function()
        return posX(), facing(), stateNo(), life()
    end)
    if not good or type(x) ~= 'number' or type(face) ~= 'number' or type(st) ~= 'number' or type(hp) ~= 'number' then return nil end
    return {x=x, facing=face, state=st, hp=hp}
end
local function update()
    tick = tick + 1
    if tick % 3 ~= 0 then return end
    local a, b = sample(1), sample(2)
    if not a or not b then return end
    local f = io.open(TMP, 'w')
    if not f then return end
    f:write(string.format('%d\t%.4f\t%.4f\t%d\t%d\t%d\t%d\n',
        tick, a.x, b.x, b.facing, b.state, a.hp, b.hp))
    f:close()
    -- Windows may refuse rename over existing target; fallback to direct write.
    local ok = os.rename(TMP, OUT)
    if not ok then
        local g = io.open(OUT, 'w')
        if g then
            g:write(string.format('%d\t%.4f\t%.4f\t%d\t%d\t%d\t%d\n',
                tick, a.x, b.x, b.facing, b.state, a.hp, b.hp))
            g:close()
        end
        os.remove(TMP)
    end
end
if type(hook) == 'table' and type(hook.add) == 'function' then
    hook.add('loop', 'ai_telemetry_p1_p2', function()
        local ok, err = pcall(update)
        if not ok and type(printConsole) == 'function' then
            pcall(printConsole, '[AI TELEMETRY] ' .. tostring(err))
        end
    end)
end
