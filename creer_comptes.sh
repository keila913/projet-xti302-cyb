#!/bin/bash

set -euo pipefail

[ "$(id -u)" -eq 0 ] || {
    echo "Ce script doit etre lance en root"
    exit 1
}

groupadd admins 2>/dev/null || true
groupadd support 2>/dev/null || true
groupadd acces_ssh 2>/dev/null || true
groupadd dev 2>/dev/null || true
groupadd design 2>/dev/null || true
groupadd commercial 2>/dev/null || true
groupadd freelance 2>/dev/null || true

tail -n +2 comptes.csv | while IFS=';' read -r login nom groupe secondaire
do
    if ! id "$login" >/dev/null 2>&1
    then
        useradd -m -s /bin/bash -g "$groupe" "$login"
    fi

    if [ -n "$secondaire" ]
    then
        IFS=',' read -ra GROUPES <<< "$secondaire"

        for g in "${GROUPES[@]}"
        do
            groupadd "$g" 2>/dev/null || true
            usermod -aG "$g" "$login"
        done
    fi
done

mkdir -p /srv/projets
mkdir -p /srv/projets/externe
mkdir -p /srv/maquettes
mkdir -p /srv/clients

setfacl -m g:dev:rwx /srv/projets
setfacl -m g:design:rx /srv/projets
setfacl -m g:commercial:--- /srv/projets
setfacl -m g:freelance:--- /srv/projets

setfacl -d -m g:dev:rwx /srv/projets
setfacl -d -m g:design:rx /srv/projets

setfacl -m g:freelance:rwx /srv/projets/externe
setfacl -m g:commercial:r-x /srv/projets/externe

setfacl -m g:design:rwx /srv/maquettes
setfacl -m g:dev:r-x /srv/maquettes

setfacl -m g:commercial:rwx /srv/clients
setfacl -m g:design:r-x /srv/clients

chage -E 2027-01-31 free1 2>/dev/null || true
chage -E 2027-01-31 free2 2>/dev/null || true

echo "Configuration terminee"
