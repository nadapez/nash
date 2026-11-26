local M = {}

local debug = require(".debug")
local debug_list = debug.debug_list

function M.get_ratios()
    local r = rt.mgr.ratio
    if r[1] then
        return { r[1], r[2], r[3] }
    else -- TODO: remove
        return { r.parent, r.current, r.preview }
    end
end

function M.set_ratios(...)
    debug.enter('function set_ratios')
    local actual = M.get_ratios()
    if M.original == nil then
        M.original = actual
    end
    local args = table.pack(...)
    debug.debug_table(args, 'args')
    -- debug_list(actual, "actual ratios")


    local ratios = {}

    for i = 1, 3 do
        local r = args[i]
        if r ~= nil and r:match("^%d") then
            ratios[i] = tonumber(args[i])
        else
            ratios[i] = actual[i]
        end
    end


    debug_list(ratios, "ratios")
    rt.mgr.ratio = ratios
    debug_list(rt.mgr.ratio, "new ratios")
    ya.emit("app:resize", {})
    debug.leave()
end

function M.reset()
    debug.enterf('reset')
    debug.debug_table(M.original, 'M.original')

    if M.original ~= nil then
        rt.mgr.ratio = M.original
        ya.emit("app:resize", {})
    end
    debug.leave()
end

return M
