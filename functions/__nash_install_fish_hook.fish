function __nash_install_fish_hook
    if not set -q YAZI_ID[1]
        echo missing YAZI_ID
        return 1
    end

    echo $fish_pid >"$XDG_RUNTIME_DIR/yazi-fish-$YAZI_ID.pid"

    tmux set-w @fish_pid $fish_pid

    function __on_hup --on-signal SIGHUP
        exit
    end

    function __exit_hook --on-event fish_exit
        if test (tmux display-message -p '#{@fish_pid}') = $fish_pid
            tmux set-w -u @fish_pid
            tmux set-w -u @fish_pane
        end
        ya emit quit
        set -eU __yazi_cwd_$YAZI_ID
    end

    function __yazi_cwd_changed --on-variable __yazi_cwd_$YAZI_ID
        set -l _cwd_var __yazi_cwd_$YAZI_ID
        cd $$_cwd_var
        commandline -f repaint
    end

    function __cd_hook --on-variable PWD
        ya emit cd $PWD
    end

    # MAIN
    

    bind \e 'tmux if-shell -F "#{window_zoomed_flag}"  "select-pane -t :.+; resize-pane -Z" "select-pane -t :.+"'


end
