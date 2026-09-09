local function cd_notify()
    ya.emit('shell',{'fish -c __nash_cd_notify'})
end

local function setup()
    ps.sub("tab",cd_notify)
    ps.sub("cd",cd_notify)
end

local function entry()
    ya.emit("notify", {content="hello"})
end
return { setup = setup, entry=entry }

