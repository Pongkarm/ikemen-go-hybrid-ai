-- Ikemen GO v1.0.0 - simple external/mods load test
-- Place this file at: external/mods/ai_mod_test.lua
-- Restart Ikemen GO after copying it.

local MESSAGE = "[AI MOD TEST] Lua module loaded successfully!"
local LOG_FILE = "ai_mod_test.log"

local function write_log(message)
    if not (io and io.open) then
        return false, "Lua file I/O is unavailable"
    end
    local file, err = io.open(LOG_FILE, "a")
    if not file then return false, tostring(err) end
    file:write(os.date("%Y-%m-%d %H:%M:%S"), " ", message, "\n")
    file:close()
    return true
end

local ok, err = write_log(MESSAGE)

-- Show message in Ikemen GO's in-game debug console, if available.
if type(printConsole) == "function" then
    local success, console_err = pcall(printConsole, MESSAGE)
    if not success then
        write_log("printConsole failed: " .. tostring(console_err))
    end
else
    write_log("printConsole is not available in this Lua context")
end

-- Also attempt stdout; some Windows GUI builds do not show stdout.
if type(print) == "function" then
    print(MESSAGE)
    if not ok then print("[AI MOD TEST] Log error: " .. tostring(err)) end
end