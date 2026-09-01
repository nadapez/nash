function __nash_emit
    set -lx YAZI_ID (tmux display-message -p '#{@yazi_id}')
    ya emit $argv
end

