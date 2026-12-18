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

# print an error message and stop when asked to
die() {
    echo "Error: $*" >&2
    exit 1
}

# create a backup archive
create_backup() {
    local source_path="$1"
    local dest_dir="$2"

    local source_parent
    local source_name
    local timestamp
    local archive

    # get the source folder's parent directory
    source_parent=$(dirname "$source_path")

    # get the source folder's name
    source_name=$(basename "$source_path")

    # create the destination directory if it doesn't exist
    mkdir -p "$dest_dir" || die "Could not create destination directory: $dest_dir"

    # generate the current date and time
    timestamp=$(date +%Y%m%d-%H%M%S)

    # build the backup archive name
    archive="$dest_dir/$source_name-$timestamp.tar.gz"

    # create the compressed backup
    tar -czf "$archive" -C "$source_parent" "$source_name" || die "Backup failed"

    # display a success message
    echo "Backup created successfully: $(basename "$archive")"
}

# remove older backups and keep only the newest ones
rotate_backups() {
    local source_path="$1"
    local dest_dir="$2"
    local keep="$3"

    local source_name
    local backups
    local i

    # get the source folder's name
    source_name=$(basename "$source_path")

    # find backups belonging to this source and sort newest first
    mapfile -t backups < <(
        printf '%s\n' "$dest_dir"/"$source_name"-*.tar.gz | sort -r
    )

    # checking whether any backups were found
    if [[ ! -e "${backups[0]}" ]]; then
        return 0
    fi

    # delete backups beyond the KEEP limit
    for ((i=keep; i<${#backups[@]}; i++)); do
        rm -- "${backups[$i]}" || die "Could not delete old backup: ${backups[$i]}"
    done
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

    # get the source folder
    SOURCE="$1"

    # checking the display usage intruction
    if [[ -z "$SOURCE" ]]; then
      usage >&2
      echo "Error: SOURCE is required" >&2
      exit 2
    fi

    # checking if the source exists and is a directory
    if [[ ! -d "$SOURCE" ]]; then
        echo "Error: SOURCE is not a valid folder: $SOURCE" >&2
        exit 1
    fi

    # checking if KEEP is a positive integer
    if [[ ! "$KEEP" =~ ^[1-9][0-9]*$ ]]; then
        echo "Error: KEEP must be a positive integer" >&2
        exit 2
    fi

    # create the backup
    create_backup "$SOURCE" "$DEST"

    # remove older backups
    rotate_backups "$SOURCE" "$DEST" "$KEEP"
}

# run the main function
main "$@"