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
    # read the options one by one
    while getopts "d:k:h" opt; do
        case "$opt" in
            d) DEST="$OPTARG" ;;       # where to save
            k) KEEP="$OPTARG" ;;       # how many to keep
            h) usage; exit 0 ;;        # help
            *) usage >&2; exit 2 ;;    # wrong option
        esac
    done

    # remove the options, so $1 is now the folder
    shift $((OPTIND - 1))
    SOURCE="$1"

    # print the values to check them
    echo "SOURCE: $SOURCE"
    echo "DEST: $DEST"
    echo "KEEP: $KEEP"
}

main "$@"