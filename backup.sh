#!/bin/bash
#
# backup.sh - create timestamped backups of a folder
# Usage: backup.sh [-d DEST] [-k KEEP] SOURCE
# Author: Joshua Kroos
#
# ---- settings ---------------------------------------------------
DEST="$HOME/backups"
KEEP=5

# ---- helper functions -------------------------------------------
# show how to use the script
usage() {
    cat <<EOF
Usage: $(basename "$0") [-d DEST] [-k KEEP] SOURCE
Options:
  -d DEST  where to store backups (default: $DEST)
  -k KEEP  how many backups to keep (default: $KEEP)
  -h       show this help
EOF
}

# print an error message and stop
die() {
    echo "Error: $*" >&2
    exit 1
}

# ---- main logic -------------------------------------------------
main() {
    # if the first thing typed is -h, show help and stop
    if [[ "$1" == "-h" ]]; then
        usage
        exit 0
    fi
}

main "$@"