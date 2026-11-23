# today work log
#   twl            today's log
#   twl -d DATE    log for YYYY-MM-DD
#   twl -p N       log from N days ago
#   twl -f         fuzzy-pick an existing log
#   twl -n         open the log dir in nvim
function twl --description 'Open a daily work log in nvim'
    set -l log_dir ~/work/logs
    mkdir -p $log_dir
    set -l file_date

    switch "$argv[1]"
        case -f
            set -l file (ls -t $log_dir/*.md 2>/dev/null | fzf --prompt="Select log: ")
            test -n "$file"; and nvim $file
            return
        case -d
            if test -z "$argv[2]"
                echo "Usage: twl -d YYYY-MM-DD"
                return 1
            end
            set file_date $argv[2]
        case -p
            if test -z "$argv[2]"
                echo "Usage: twl -p <days>"
                return 1
            end
            set file_date (date -d "$argv[2] days ago" +%Y-%m-%d)
        case -n
            nvim $log_dir
            return
    end

    test -z "$file_date"; and set file_date (date +%Y-%m-%d)
    set -l file $log_dir/$file_date.md
    test -f $file; or touch $file
    cd $log_dir; and nvim $file
end
