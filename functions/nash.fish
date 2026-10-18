function nash
    if not set -q TMUX[1]
        set tmux_session 'nash-session'
        tmux new-session -A -s $tmux_session $argv fish -c nash
        return
    end

    if __nash_is_running
        echo nash is running already!
        return
    end

    # Generate yazi id
    set -lx YAZI_ID (date +%s)

    # Set tmux variables
    tmux set-w @yazi_id $YAZI_ID
    tmux set-w @yazi_pane (tmux display-message -p '#{pane_id}')

    # Create fish pane
    __nash_create_fish_pane; or return 1

    # Run yazi
    yazi --client-id $YAZI_ID $argv
    tmux set-w -u @yazi-pane

    tmux set-w -u @yazi-id
    # Close fish
    set fish_pane_pid (tmux display-message -p '#{@fish_pid}')

    if test -n "$fish_pane_pid"
        kill -HUP $fish_pane_pid
    end
end
