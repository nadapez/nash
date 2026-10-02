function __nash_maximize
    tmux if-shell -F "#{window_zoomed_flag}" "" "resize-pane -Z"
end

