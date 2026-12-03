#!/bin/bash

cd ~/linux-cli-project/subproject1

echo "txt files:" > out.txt
find . -name "*.txt" >> out.txt
find . -name "*.txt" | wc -l >> out.txt

echo "errors:" >> out.txt
grep "ERROR" data.log >> out.txt
grep "ERROR" data.log | awk '{print $4}' | sed 's/user=//' | sort | uniq -c >> out.txt

head -n 3 data.log >> out.txt
tail -n 2 data.log >> out.txt
wc -l data.log >> out.txt

cat out.txt
