#!/bin/bash

set -euo pipefail

DATE=$(date +%F)

mkdir -p /backup/"$DATE"

rsync -aA /srv /backup/"$DATE"/
rsync -aA /etc /backup/"$DATE"/

find /backup -maxdepth 1 -mindepth 1 -type d | sort | head -n -7 | xargs rm -rf 2>/dev/null || true

logger "Sauvegarde terminee"
