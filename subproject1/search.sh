#!/bin/bash

mkdir -p ~/linux-cli-project/subproject1
cd ~/linux-cli-project/subproject1 || exit 1

echo "txt files:" > out.txt
find . -name "*.txt" >> out.txt
echo "txt files count:" >> out.txt
find . -name "*.txt" | wc -l >> out.txt

echo "errors:" >> out.txt
grep "ERROR" data.log >> out.txt

echo "matching error lines count:" >> out.txt
grep -c "ERROR" data.log >> out.txt

echo "sorted unique errors:" >> out.txt
grep "ERROR" data.log | sort | uniq -c >> out.txt

echo "first 3 lines:" >> out.txt
head -n 3 data.log >> out.txt

echo "last 2 lines:" >> out.txt
tail -n 2 data.log >> out.txt

echo "total lines:" >> out.txt
wc -l data.log >> out.txt

cat out.txt
