#!/bin/bash
set -euo pipefail

usage() {
    echo "Usage: $0 <source_dir> <backup_dir>" >&2
    exit 1
}

log() {
    echo "Success $1"
}

if [[ -z "${1:-}" || -z "${2:-}" ]]; then
	usage
fi

if [[ ! -d "$1" ]]; then
	echo "The source directory does not exist"
	exit 2
fi

mkdir -p "$2"

file_name="backup_$(date +%F_%H-%M-%S).tar.gz"

tar -czf "$2/$file_name" -C "$1" .

log "$2/$file_name"
