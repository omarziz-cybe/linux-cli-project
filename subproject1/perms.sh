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

echo "permissions guide: r(4)=read, w(2)=write, x(1)=execute for Owner, Group, Others"
echo "750 -> Owner: rwx (7), Group: r-x (5), Others: --- (0)"
echo "600 -> Owner: rw- (6), Group: --- (0), Others: --- (0)"

echo "user info:"
whoami
id
groups
getent group "$USER"
who
tail -n 5 /etc/passwd

echo "admin commands (like useradd, usermod, groupadd) require sudo where permitted; staying safely inside perm_test"
