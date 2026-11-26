local debug = require(".debug")

local respond = ya.sync(function(state, filename, data)
    debug.dbg(filename .. ": responding to file")
    local file, err = io.open(filename, "w")
    if not file then
        return false
    end

    file:write(tostring(data))
    file:close()
    return true
end)

local send_hovered = ya.sync(function(filename)
    local hovered = cx.active.current.hovered
    if not hovered then
        return false
    end
    return respond(filename, hovered.url)
end)

return {
    respond = respond,
    send_hovered = send_hovered,
}
