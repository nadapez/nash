function nash
    tput smcup
    if set -q YAZI_ID[1]
        tput rmcup
        echo nash is running already!
        return
    end

    set -lx YAZI_ID (date +%s)

    tmux set-w @yazi_id $YAZI_ID
    tmux set-w @yazi_pane (tmux display-message -p '#{pane_id}')

    _hide __nash_create_fish_pane
    or return 1
    _hide echo YAZI_ID: $YAZI_ID

	yazi --client-id $YAZI_ID $argv 

    # Close fish
    set fish_pane_pid (tmux display-message -p '#{@fish_pid}')

    set -S fish_pane_pid
    if test -n "$fish_pane_pid"
        echo kill -HUP $fish_pane_pid
        kill -HUP $fish_pane_pid
    else
        echo no fish pane
    end
        #kill -HUP (cat "$XDG_RUNTIME_DIR/yazi-fish-$YAZI_ID.pid")
        #rm "$XDG_RUNTIME_DIR/yazi-fish-$YAZI_ID.pid"
    echo Done!
end

function _hide
    tput rmcup
    if set -q argv[1]
        $argv
    end
    tput smcup
end
