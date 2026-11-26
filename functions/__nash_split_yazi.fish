function __nash_split_yazi
    ya emit plugin toggle-pane set_min-preview
    set -l editor_pane (tmux split -h -t(__nash_get_yazi_pane) -P -F '#{pane_id}' $argv)
    tmux set-w @editor_pane $editor_pane
end

