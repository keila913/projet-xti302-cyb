#!/bin/bash

OK=0
KO=0

ok() {
    echo "[OK] $1 $2"
    OK=$((OK+1))
}

ko() {
    echo "[KO] $1 $2"
    KO=$((KO+1))
}

test_C1_admins() { getent group admins >/dev/null && ok C1 "groupe admins existe" || ko C1 "groupe admins absent"; }
test_C1_support() { getent group support >/dev/null && ok C1 "groupe support existe" || ko C1 "groupe support absent"; }
test_C1_dev() { getent group dev >/dev/null && ok C1 "groupe dev existe" || ko C1 "groupe dev absent"; }
test_C1_design() { getent group design >/dev/null && ok C1 "groupe design existe" || ko C1 "groupe design absent"; }
test_C1_commercial() { getent group commercial >/dev/null && ok C1 "groupe commercial existe" || ko C1 "groupe commercial absent"; }
test_C1_freelance() { getent group freelance >/dev/null && ok C1 "groupe freelance existe" || ko C1 "groupe freelance absent"; }

test_C1_keila() { id keila >/dev/null 2>&1 && ok C1 "utilisateur keila existe" || ko C1 "keila absent"; }
test_C1_sibyl() { id sibyl >/dev/null 2>&1 && ok C1 "utilisateur sibyl existe" || ko C1 "sibyl absent"; }
test_C1_support_user() { id support >/dev/null 2>&1 && ok C1 "utilisateur support existe" || ko C1 "support absent"; }
test_C1_dev1() { id dev1 >/dev/null 2>&1 && ok C1 "utilisateur dev1 existe" || ko C1 "dev1 absent"; }
test_C1_dev2() { id dev2 >/dev/null 2>&1 && ok C1 "utilisateur dev2 existe" || ko C1 "dev2 absent"; }

test_C2_projets() { [ -d /srv/projets ] && ok C2 "/srv/projets existe" || ko C2 "/srv/projets absent"; }
test_C2_externe() { [ -d /srv/projets/externe ] && ok C2 "/srv/projets/externe existe" || ko C2 "/srv/projets/externe absent"; }
test_C2_clients() { [ -d /srv/clients ] && ok C2 "/srv/clients existe" || ko C2 "/srv/clients absent"; }
test_C2_maquettes() { [ -d /srv/maquettes ] && ok C2 "/srv/maquettes existe" || ko C2 "/srv/maquettes absent"; }
test_C2_acl() { getfacl /srv/projets >/dev/null 2>&1 && ok C2 "ACL presentes" || ko C2 "ACL absentes"; }

test_C3_sudo_admins() { [ -f /etc/sudoers.d/admins ] && ok C3 "sudo admins configure" || ko C3 "sudo admins absent"; }
test_C3_support() { [ -f /etc/sudoers.d/support ] && ok C3 "sudo support configure" || ko C3 "sudo support absent"; }

test_C4_root() {
    sudo passwd -S root | grep -q " L " &&
    ok C4 "root verrouille" ||
    ko C4 "root non verrouille"
}

test_S1() {
    sudo /usr/sbin/sshd -T | grep -q "^permitrootlogin no$" &&
    ok S1 "connexion root interdite" ||
    ko S1 "root autorise"
}

test_S2() {
    sudo /usr/sbin/sshd -T | grep -q "^passwordauthentication no$" &&
    ok S2 "authentification mot de passe refusee" ||
    ko S2 "mot de passe autorise"
}

test_S3() {
    sudo /usr/sbin/sshd -T | grep -q "allowgroups acces_ssh" &&
    ok S3 "AllowGroups configure" ||
    ko S3 "AllowGroups absent"
}

test_J1() {
    systemctl is-active fail2ban >/dev/null &&
    ok J1 "fail2ban actif" ||
    ko J1 "fail2ban inactif"
}

test_J2() {
    systemctl is-active nftables >/dev/null &&
    ok J2 "nftables actif" ||
    ko J2 "nftables inactif"
}

test_J3() {
    grep -q "^Storage=persistent" /etc/systemd/journald.conf &&
    ok J3 "journalisation persistante" ||
    ko J3 "journalisation absente"
}

test_B1() {
    [ -d /backup ] &&
    ok B1 "backup present" ||
    ko B1 "backup absent"
}

test_B2() {
    crontab -l | grep -q sauvegarde.sh &&
    ok B2 "cron configure" ||
    ko B2 "cron absent"
}

echo "===== DEBUT DES TESTS ====="

test_C1_admins
test_C1_support
test_C1_dev
test_C1_design
test_C1_commercial
test_C1_freelance
test_C1_keila
test_C1_sibyl
test_C1_support_user
test_C1_dev1
test_C1_dev2

test_C2_projets
test_C2_externe
test_C2_clients
test_C2_maquettes
test_C2_acl

test_C3_sudo_admins
test_C3_support

test_C4_root

test_S1
test_S2
test_S3

test_J1
test_J2
test_J3

test_B1
test_B2

echo "---"
echo "$OK tests réussis"
echo "$KO tests en échec"

if [ "$KO" -eq 0 ]
then
    exit 0
else
    exit 1
fi
