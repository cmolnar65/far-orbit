#!/bin/sh
set -eu

usage() {
    printf '%s\n' "Usage: $0 --source /path/to/far-orbit"
}

case "${1:-}" in
    -h|--help)
        usage
        exit 0
        ;;
    -s|--source)
        if [ "$#" -ne 2 ] || [ -z "$2" ]; then
            usage >&2
            exit 2
        fi
        ;;
    *)
        usage >&2
        exit 2
        ;;
esac

source_file="$2/far-orbit-exchange"
if [ ! -f "$source_file" ] || [ ! -r "$source_file" ]; then
    printf 'Cannot read the door executable at %s\n' "$source_file" >&2
    exit 1
fi

if ! /usr/bin/php -r 'exit(PHP_VERSION_ID >= 80100 && extension_loaded("pdo_sqlite") ? 0 : 1);'; then
    printf '%s\n' 'Install PHP 8.1 or newer with PDO SQLite at /usr/bin/php first.' >&2
    exit 1
fi
/usr/bin/php -l -f "$source_file" < /dev/null

door_dir=/opt/cm-fido/doors/far-orbit-exchange
state_dir=/var/lib/cm-fido-doors

as_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    else
        sudo "$@"
    fi
}

as_root install -d -o root -g root -m 0755 -- "$door_dir"
as_root install -d -o www-data -g www-data -m 0750 -- "$state_dir"

staged_file=$(as_root mktemp -- "$door_dir/.far-orbit-exchange.XXXXXXXX")
trap 'as_root rm -f -- "$staged_file"' EXIT
trap 'exit 1' HUP INT TERM
as_root install -o root -g root -m 0755 -- "$source_file" "$staged_file"
as_root mv -fT -- "$staged_file" "$door_dir/far-orbit-exchange"
trap - EXIT HUP INT TERM

printf 'Installed %s\n' "$door_dir/far-orbit-exchange"
