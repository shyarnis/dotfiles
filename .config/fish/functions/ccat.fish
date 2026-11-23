function ccat --description 'Copy file contents to the clipboard'
    xclip -selection clipboard < $argv[1]
end
