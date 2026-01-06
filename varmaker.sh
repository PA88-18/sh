#!/bin/bash

echo "What is the name of your group?"
read groupName
echo -e "\n"


mkdir -p /admin/ansible/group_vars/$groupName

echo "What type of system do you need a variable file for?"
echo "1 - Linux"
echo "2 - Windows" 
echo "3 - IOS"
read number;
echo -e "\n"

case $number in
    1) cp /admin/scripts/variable_maker/linvars /admin/ansible/group_vars/$groupName/vars ;;
    2) cp /admin/scripts/variable_maker/winvars /admin/ansible/group_vars/$groupName/vars ;;
    3) cp /admin/scripts/variable_maker/iosvars /admin/ansible/group_vars/$groupName/vars ;;
esac

sudo chown root:ansible /admin/ansible/group_vars/$groupName
sudo chmod -R 770 /admin/ansible/group_vars/$groupName

sudo chown root:ansible /admin/ansible/group_vars/$groupName/vars
sudo chmod -R 770 /admin/ansible/group_vars/$groupName/vars


echo -e "\n"
echo "Group var directory created, below is tree"

tree /admin/ansible/group_vars/$groupName