function i26 --description 'IntelliJ IDEA 2026.1.3 (Ultimate)'
    set -q argv[1]; or set argv .
    /opt/intellij-idea-2026/bin/idea $argv >/dev/null 2>&1 &
    disown
end
