function nash
    argparse d/debug f/fish -- $argv
    if set -q _flag_debug
        export DEBUG=1
        export YAZI_LOG=debug
    end

    if set -q _flag_fish
        export __NASH_FOCUS=fish
    end

    if not set -q TMUX[1]
        set tmux_session 'Nash'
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
    rm ~/.local/state/yazi/yazi.log &>/dev/null
    y --client-id $YAZI_ID $argv
    tmux set-w -u @yazi_pane

    tmux set-w -u @yazi_id
    # Close fish
    set fish_pane_pid (tmux display-message -p '#{@fish_pid}')

    if test -n "$fish_pane_pid"
        kill -HUP $fish_pane_pid
    end
end
