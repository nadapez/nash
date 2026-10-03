function __nash_create_fish_pane
    set fish_pane_current (tmux display-message -p '#{@fish_pane}')
    if test -z $fish_pane_current
        set -f vars -e "YAZI_ID=$YAZI_ID"
        if set -q VIRTUAL_ENV[1]
            set -fa vars -e "VIRTUAL_ENV=$VIRTUAL_ENV"
        end
        set -l fish_pane (tmux split-w -P -F '#{pane_id}' -d $vars -- fish -C "__nash_install_fish_hook")
        tmux set-w @fish_pane $fish_pane
    else
        echo fish pane already created! > /dev/stderr
        return 1
    end
end
