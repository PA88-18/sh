#!/bin/bash
#TODO: Get priv keys somewhere
user="$1"
svcuser="$2"
upass=$3
svcpass="$4"

echo "Creating username and directories"
#NOTES: User creation block
useradd $user
usermod -s /sbin/nologin $1
usermod -aG 'sftpusers' ${user}

mkdir -p /sftp/${user}/inbound
mkdir -p /sftp/${user}/outbound

mkdir -p /home/${user}/.ssh
touch /home/$1/.ssh/authorized_keys

chown ${user}:sftpservice /sftp/${user}/inbound
chown ${user}:sftpservice /sftp/${user}/outbound

chown -R ${user}:${user} /home/${user}
chmod -R 700 /home/${user}
chmod 644 /home/${user}/.ssh/authorized_keys


echo "Creating service account and linking to user directories"
#NOTES: Service account block
useradd -d /home/${svcuser} -m -s /bin/bash $svcuser
usermod -aG 'sftpservice' ${svcuser}
usermod -d /sftp/$user -m -s /bin/bash $svcuser


echo "Adding service account to Chrooted Directory"
configblock="Match User ${svcuser}\n"
configblock+="  ChrootDirectory /sftp/${user}\n"
configblock+="  AllowUsers ${svcuser}@x.x.x.x/x ${svcuser}@x.x.x.x/x\n"
configblock+="  ForceCommand internal-sftp\n"

sed -i "/#SERVICE_ACCOUNTS/a ${configblock}" /etc/ssh/sshd_config


echo "Generating an SSH keypair. This will be stored in /admin/${user}/keys"
#NOTES: SSH Keypair block
key_dir="/admin/keys/${user}"
mkdir -p "${key_dir}"

ssh-keygen -t rsa -b 4096 -f "${key_dir}/id_rsa" -N ""

echo "Moving pub key to the authorized key directory of ${user}"

cat "${key_dir}/id_rsa.pub" >> /home/${user}/.ssh/authorized_keys

service sshd restart

echo $user:$upass | chpasswd
echo $svcuser:$svcpass | chpasswd