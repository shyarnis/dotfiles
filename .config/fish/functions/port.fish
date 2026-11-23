function port --description 'Show what is listening on a TCP port'
    if test -z "$argv[1]"
        echo "Usage: port <number>"
        return 1
    end
    sudo ss -ltnp "sport = :$argv[1]"
end
