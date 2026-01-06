#!/bin/bash

i=1
while [ $i -le 1 ]
do
echo "the variable int is ${i}"
echo "Please enter the name of the role..."

read ROLENAME

if [ -z "$ROLENAME" ]
then

echo "Nothing was entered"

else

mkdir /admin/ansible/roles/${ROLENAME}
cd /admin/ansible/roles/${ROLENAME}


mkdir tasks
mkdir handlers
mkdir templates
mkdir files
mkdir vars
mkdir defaults
mkdir meta
mkdir library
mkdir module_utils
mkdir lookup_plugins
i=$((${i} + 2))
fi
done