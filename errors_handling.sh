#!/bin/bash

set -x
set -e
set -u

if [ "$EUID" -ne 0 ]; then
    echo "Root required"
    exit 1
fi

exec 2> error.log

cp jasfda.txt backup/ || {
    echo "Error copying file"
    exit 1
}

set +x
