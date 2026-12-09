#!/usr/bin/env bash
# Skille są pisane w lawtern-plugins (plugin Claude). To repo dostaje ich kopię.
# Użycie: scripts/synchronizuj-skille.sh <ścieżka do lawtern-plugins>
set -euo pipefail
zrodlo="${1:?podaj ścieżkę do repo lawtern-plugins}/plugins/lawtern/skills"
cel="$(cd "$(dirname "$0")/.." && pwd)/skills"
[ -d "$zrodlo" ] || { echo "brak katalogu $zrodlo" >&2; exit 1; }
rsync -a --delete "$zrodlo/" "$cel/"
git -C "$cel/.." status --short -- skills
