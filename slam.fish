function slam --description 'Compress a video with ffmpeg (libx264, CRF 23, audio copy)'
    set -l crf 23
    set -l args $argv
    set -l options_done 0

    while set -q args[1]
        set -l arg $args[1]
        set -e args[1]

        if test $options_done -eq 1
            if set -q input
                echo "slam: unexpected argument: $arg" >&2
                return 2
            end
            set input $arg
            continue
        end

        switch $arg
            case -o --output
                if not set -q args[1]
                    echo "slam: $arg requires a value" >&2
                    return 2
                end
                set output $args[1]
                set -e args[1]
            case -crf --crf
                if not set -q args[1]
                    echo "slam: $arg requires a value" >&2
                    return 2
                end
                set crf $args[1]
                set -e args[1]
            case -h --help
                echo "Usage: slam <input.mp4> [-o <output.mp4>] [-crf <value>]"
                echo ""
                echo "Compress a video with libx264 and copied audio."
                echo "Default output: <input>-slam.<ext> (e.g. file-slam.mp4)"
                echo "Default CRF: 23"
                return 0
            case --
                set options_done 1
            case '-*'
                echo "slam: unknown option: $arg" >&2
                return 2
            case '*'
                if set -q input
                    echo "slam: only one input file is supported" >&2
                    return 2
                end
                set input $arg
        end
    end

    if not set -q input
        echo "Usage: slam <input.mp4> [-o <output.mp4>] [-crf <value>]" >&2
        return 2
    end

    if not test -f "$input"
        echo "slam: input file not found: $input" >&2
        return 1
    end

    if not command -q ffmpeg
        echo "slam: ffmpeg not found in PATH" >&2
        return 127
    end

    if not set -q output
        if string match -qr '\.[^./]+$' -- $input
            set output (string replace -r -- '(\.[^./]+)$' '-slam$1' $input)
        else
            set output "$input-slam"
        end
    end

    ffmpeg -i "$input" -c:v libx264 -crf "$crf" -c:a copy "$output"
end
