#!/bin/bash

main="$HOME/linux-cli-project/subproject1/test_main"

if [ -d "$main" ]; then
    echo "main dir already exists"
else
    mkdir -p "$main"
fi

cd "$main"
mkdir -p docs logs temp

if [ ! -f docs/note.txt ]; then
    touch docs/note.txt
fi
touch temp/old.txt
touch temp/delete_me.txt

cp docs/note.txt logs/note_copy.txt
mv temp/old.txt docs/renamed.txt

echo "before delete:"
ls -R

if [ -f temp/delete_me.txt ]; then
    rm -i temp/delete_me.txt
fi

echo "after delete:"
ls -R
