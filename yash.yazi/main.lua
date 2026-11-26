--- @sync entry

local layout = require('.layout')
local debug = require(".debug")
local transport = require(".transport")

local function cd_notify()
    ya.emit('shell', { 'fish -c __nash_cd_notify' })
end

local function setup(state)
    debug:setup()
    debug.enter('nash.setup')
    --state.f = io.open("/tmp/yazi-output", "w")
    ps.sub("tab", cd_notify)
    ps.sub("cd", cd_notify)
    local focus = os.getenv("__NASH_FOCUS")
    if focus == 'fish' then
        debug.dbg('focusing fish shell')
        ya.emit('shell', { 'fish -c __nash_focus_fish' })
    end

    debug.leave()
end


local function usage()
    return [[Usage: nash <command> [args...]
Commands:
  set_ratios one two three     Set the pane ratio
  reset_ratios                 Reset to default ratios
  help                         Show this help message]]
end


local function entry(state, job)
    debug.enter("main.entry")
    debug.debug_table(job, 'job')
    debug.debug_table(job.args, 'job.args')
    local cmd = job.args[1]
    if cmd == "_" then
        cmd = nil
    end

    local result = ""
    debug.dbg(cmd, 'cmd')
    if cmd == 'hovered' then
        if job.args.basename or job.args.name then
            result = cx.active.current.hovered.name
        else
            result = tostring(cx.active.current.hovered.url)
        end
    elseif cmd == 'set_ratios' then
        layout.set_ratios(table.unpack(job.args, 2))
        result = 'ok'
    elseif cmd == 'reset_ratios' then
        layout.reset()
        result = 'ok'
    elseif cmd == 'help' then
        result = usage()
    elseif cmd == nil then
        result = 'no command passed'
    else
        result = 'unknown command'
    end

    if job.args.file then
        -- debug.debug_table(job.args.file, 'job.args.file')
        transport.respond(job.args.file, result)
    end
    debug.leave()
end



return { setup = setup, entry = entry }
