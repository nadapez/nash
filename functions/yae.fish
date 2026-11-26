function yae
    set -l tmpfile (mktemp)
    if not set -q argv[1]
        set argv _
    end
    set -l args (string join -- " " $argv --file=$tmpfile)
    ya emit plugin nash $args
    cat $tmpfile
    rm $tmpfile
end
