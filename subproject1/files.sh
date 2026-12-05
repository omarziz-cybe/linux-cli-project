#!/bin/bash

main="$HOME/linux-cli-project/subproject1/test_main"
echo "Using absolute path for main dir: $main"

if [ -d "$main" ]; then
    echo "main dir already exists"
else
    mkdir -p "$main"
fi

cd "$main"
echo "Using relative paths inside: $(pwd)"
mkdir -p docs logs temp

if [ ! -f docs/note.txt ]; then
    touch docs/note.txt
else
    echo "docs/note.txt already exists"
fi

if [ ! -f temp/old.txt ]; then
    touch temp/old.txt
else
    echo "temp/old.txt already exists"
fi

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
