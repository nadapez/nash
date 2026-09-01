function __nash_copy_file_name
    __nash_emit copy filename
    #sleep 0.1
    for file in (xclip -o -selection clipboard)
        __nash_send_keys_to_fish $file Space
    end
end
