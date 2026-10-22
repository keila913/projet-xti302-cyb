#!/bin/bash

set -euo pipefail

[ "$(id -u)" -eq 0 ] || {
    echo "Ce script doit etre lance en root"
    exit 1
}

apt update

apt install -y \
sudo \
acl \
openssh-server \
fail2ban \
nftables \
rsync \
unattended-upgrades \
tree

mkdir -p /etc/ssh/sshd_config.d

cp config/ssh/securite.conf /etc/ssh/sshd_config.d/
cp config/sudoers/admins /etc/sudoers.d/
cp config/sudoers/support /etc/sudoers.d/
cp config/fail2ban/ssh.conf /etc/fail2ban/jail.d/
cp config/nftables/nftables.conf /etc/
cp config/journald/journald.conf /etc/systemd/

chmod 440 /etc/sudoers.d/admins
chmod 440 /etc/sudoers.d/support

passwd -l root

bash ./creer_comptes.sh

/usr/sbin/sshd -t

systemctl restart ssh
systemctl restart fail2ban
systemctl restart nftables
systemctl restart systemd-journald

systemctl enable ssh
systemctl enable fail2ban
systemctl enable nftables

(crontab -l 2>/dev/null; echo "0 1 * * * /home/user/projet-xti302-cyb/sauvegarde.sh") | crontab -

echo "Installation terminee"
