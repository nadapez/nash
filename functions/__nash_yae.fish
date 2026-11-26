function __nash_yae
    set -l tmpfile = (mktemp)
    set -l args (string join " " --file=$tmpfile $argv)
    ya emit plugin nash $args
end
