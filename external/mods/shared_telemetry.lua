-- Shared telemetry for Ikemen GO 1.0.x; no third-party JSON library.
-- Install only this telemetry writer in external/mods/.
local OUTPUT = 'shared_telemetry.json'
local INTERVAL = 3
local tick = 0
local warned = {}
local function warn_once(key, msg)
  if warned[key] then return end
  warned[key] = true
  if type(printConsole) == 'function' then pcall(printConsole, '[TELEMETRY] ' .. msg) end
end
local function read(key, fn)
  if type(fn) ~= 'function' then
    warn_once(key, 'API unavailable: ' .. key)
    return nil
  end
  local ok, value = pcall(fn)
  if not ok then warn_once(key, 'API failed: ' .. key .. ': ' .. tostring(value)); return nil end
  return value
end
local function esc(s)
  return '"' .. tostring(s):gsub('\\', '\\\\'):gsub('"', '\\"'):gsub('\n', '\\n'):gsub('\r', '\\r'):gsub('\t', '\\t'):gsub('[%z\1-\31]', function(c) return string.format('\\u%04x', string.byte(c)) end) .. '"'
end
local function json(v)
  if v == nil then return 'null' end
  if type(v) == 'boolean' then return tostring(v) end
  if type(v) == 'number' then
    if v ~= v or v == math.huge or v == -math.huge then return 'null' end
    return string.format('%.12g', v)
  end
  if type(v) == 'string' then return esc(v) end
  if type(v) == 'table' then
    local parts = {}
    for _, key in ipairs({'char_name','state_no','x','y','vx','vy','facing','hp','power','state_type','move_type','ctrl'}) do
      parts[#parts+1] = esc(key) .. ':' .. json(v[key])
    end
    return '{' .. table.concat(parts, ',') .. '}'
  end
  return 'null'
end
local function normalize_state_type(v)
  -- Engine APIs can return numeric constants. Keep raw value; mapping is student-owned.
  return v
end
local function normalize_ctrl(v)
  if type(v) == 'boolean' then return v end
  if type(v) == 'number' then return v ~= 0 end
  return nil
end
local function snapshot(slot)
  local ok, selected = pcall(player, slot)
  if not ok or selected ~= true then return nil end
  return {
    char_name = read('name', name),
    state_no = read('stateNo', stateNo),
    x = read('posX', posX),
    y = read('posY', posY),
    vx = read('velX', velX),
    vy = read('velY', velY),
    facing = read('facing', facing),
    hp = read('life', life),
    power = read('power', power),
    state_type = normalize_state_type(read('stateType', stateType)),
    move_type = read('moveType', moveType),
    ctrl = normalize_ctrl(read('ctrl', ctrl)),
  }
end
local function write_atomic(content)
  -- Use a stable temp name. On Windows rename over existing target may fail;
  -- fallback writes directly and can briefly expose incomplete JSON to readers.
  local temp = OUTPUT .. '.tmp'
  local f = io.open(temp, 'wb')
  if not f then warn_once('open', 'Cannot write ' .. temp); return end
  f:write(content); f:close()
  local ok = os.rename(temp, OUTPUT)
  if not ok then
    local g = io.open(OUTPUT, 'wb')
    if g then g:write(content); g:close() else warn_once('output', 'Cannot write ' .. OUTPUT) end
    os.remove(temp)
  end
end
local function update()
  tick = tick + 1
  if tick % INTERVAL ~= 0 then return end
  local p1, p2 = snapshot(1), snapshot(2)
  if not p1 or not p2 then return end
  local content = '{"schema_version":1,"tick":' .. tostring(tick)
    .. ',"p1":' .. json(p1) .. ',"p2":' .. json(p2) .. '}\n'
  write_atomic(content)
end
if type(hook) == 'table' and type(hook.add) == 'function' then
  hook.add('loop', 'shared_telemetry_json_v1', function()
    local ok, err = pcall(update)
    if not ok then warn_once('update', 'Update failed: ' .. tostring(err)) end
  end)
  if type(printConsole) == 'function' then pcall(printConsole, '[TELEMETRY] Shared JSON telemetry loaded') end
end