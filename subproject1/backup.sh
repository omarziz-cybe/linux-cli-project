#!/bin/bash

cd ~/linux-cli-project/subproject1

src="$HOME/linux-cli-project/subproject1/test_main"
mkdir -p backups restore_test

if [ ! -d "$src" ]; then
    echo "source folder not found"
    exit 1
fi

d=$(date +%Y-%m-%d_%H-%M-%S)
tar -czf "backups/backup_$d.tar.gz" -C "$HOME/linux-cli-project/subproject1" test_main

if [ $? -eq 0 ]; then
    echo "backup created: backups/backup_$d.tar.gz"
else
    echo "backup failed"
    exit 1
fi

tar -xzf "backups/backup_$d.tar.gz" -C restore_test test_main/docs/note.txt
if [ $? -eq 0 ]; then
    echo "restore done"
else
    echo "restore failed"
fi

ls -l backups
ls -R restore_test
