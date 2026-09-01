function __nash_send_keys_to_fish
    set -l fish_pane (tmux display-message -p \#{@fish_pane})
    tmux send-keys -t $fish_pane $argv
end
