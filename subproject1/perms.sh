#!/bin/bash

cd ~/linux-cli-project/subproject1
mkdir -p perm_test
touch perm_test/secret.txt

echo "before:"
ls -ld perm_test
ls -l perm_test/secret.txt

chmod 750 perm_test
chmod 600 perm_test/secret.txt
chown $USER:$USER perm_test/secret.txt

echo "after:"
ls -ld perm_test
ls -l perm_test/secret.txt

echo "user info:"
whoami
id
groups
who
tail -n 5 /etc/passwd
