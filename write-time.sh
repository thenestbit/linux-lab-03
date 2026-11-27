#!/bin/bash
set -e

if (( $# != 1 )); then
    echo 'Использование: write-time.sh ФАЙЛ' >&2
    exit 2
fi

while true; do
    date '+%F %T %z' >> "$1"
    sleep 3
done
