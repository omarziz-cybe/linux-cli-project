#!/bin/bash

dir="$HOME/linux-cli-project/subproject1"
cd "$dir"

run_task() {
    if [ -x "$1" ]; then
        ./"$1"
        if [ $? -eq 0 ]; then
            echo "done!"
        else
            echo "something failed"
        fi
    else
        echo "script $1 not found"
    fi
}

if [ -n "$1" ]; then
    case $1 in
        1) run_task files.sh ;;
        2) run_task search.sh ;;
        3) run_task perms.sh ;;
        4) run_task sysinfo.sh ;;
        5) run_task backup.sh ;;
        *) echo "wrong argument, use 1-5" ;;
    esac
    exit 0
fi

while true; do
    echo ""
    echo "1. Files management"
    echo "2. Search and text"
    echo "3. Permissions and users"
    echo "4. System info"
    echo "5. Backup"
    echo "6. Exit"
    read -p "choose (1-6): " ch

    case $ch in
        1) run_task files.sh ;;
        2) run_task search.sh ;;
        3) run_task perms.sh ;;
        4) run_task sysinfo.sh ;;
        5) run_task backup.sh ;;
        6) echo "bye"; break ;;
        *) echo "invalid choice, try again" ;;
    esac
done
