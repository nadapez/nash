function __nash_is_running
    set -l yazi_pane (tmux display-message -p '#{@yazi_pane}')
    if test -z "$yazi_pane"
        return 1
    end
end
