function bury_copy --description 'cp SRC DEST, creating DEST parent dirs'
    mkdir -p (dirname $argv[2]); and cp $argv[1] $argv[2]
end
