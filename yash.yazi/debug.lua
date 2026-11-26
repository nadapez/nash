local M = {}

function M.setup(state)
    M.dbg_indent_level = 0
end

function M.debug_list(l, name)
    for i = 1, #l do
        M.dbg(name .. "[" .. i .. "] = " .. l[i])
    end
end

function M.debug_table(t, name)
    if type(t) ~= 'table' then
        M.dbg(name .. " = <not a table!>" .. tostring(t))
    else
        for k, v in pairs(t) do
            M.dbg(name .. "[" .. k .. "] = " ..tostring(v))
        end
    end
end

function M.dbg(x, name)
    local output = tostring(x)
    local indent = string.rep(' ', 4 * M.dbg_indent_level)
    if name then
	  output = name .. ': ' .. output
    end
    ya.dbg(indent .. output)
end

function M.enter(name)
    M.dbg(name)
    M.dbg_indent_level = M.dbg_indent_level + 1
end

function M.enterf(name)
    M.dbg('function ' .. name)
    M.dbg_indent_level = M.dbg_indent_level + 1
end

function M.leave()
    M.dbg_indent_level = M.dbg_indent_level - 1
    M.dbg("end")
end

return M
