#!/bin/bash
set -euo pipefail

printf '%-12s %16s %12s %16s\n' 'Диск' 'Байты' 'Сектор, Б' 'Секторы'
lsblk -bdn -o NAME,TYPE,SIZE,LOG-SEC |
    while read -r name type bytes sector; do
        [[ $type == disk ]] || continue
        printf '%-12s %16d %12d %16d\n' "$name" "$bytes" "$sector" "$(( bytes / sector ))"
    done
