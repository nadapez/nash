function nash
    if set -q YAZI_ID[1]
        echo nash is running already!
        return
    end

    set -lx YAZI_ID (date +%s)

    tmux set-w @yazi_id $YAZI_ID
    tmux set-w @yazi_pane (tmux display-message -p '#{pane_id}')

    __nash_create_fish_pane; or return 1

    yazi --client-id $YAZI_ID $argv

    # Close fish
    set fish_pane_pid (tmux display-message -p '#{@fish_pid}')

    if test -n "$fish_pane_pid"
        kill -HUP $fish_pane_pid
    end
end
