function jv --description 'switch java + javac: jv 21 / jv 23; jv lists installed'
    if test -z "$argv[1]"
        update-alternatives --list java
        return
    end
    set bin (update-alternatives --list java | grep -E -- "-$argv[1][.-]" | head -1)
    if test -z "$bin"
        echo "no java $argv[1]"
        return 1
    end
    set dir (dirname $bin)
    sudo update-alternatives --set java $dir/java
    and sudo update-alternatives --set javac $dir/javac
    and java -version 2>&1 | head -1
end
