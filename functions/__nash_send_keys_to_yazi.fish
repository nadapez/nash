function __nash_send_keys_to_yazi
    set -l yazi_pane (tmux display-message -p \#{@yazi_pane})
    tmux send-keys -t $yazi_pane $argv
end
