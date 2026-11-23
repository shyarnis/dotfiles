function i24 --description 'IntelliJ IDEA 2024.3.7.1 (Ultimate)'
    set -q argv[1]; or set argv .
    /opt/intellij-idea-ultimate-2024/bin/idea $argv >/dev/null 2>&1 &
    disown
end
