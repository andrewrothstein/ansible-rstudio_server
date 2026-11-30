#!/usr/bin/env sh
set -e
DIR=$(mktemp -d)
trap 'rm -rf "$DIR"' EXIT
MIRROR=https://download2.rstudio.org/server

# https://download2.rstudio.org/server/jammy/amd64/rstudio-server-2026.11.1-204-amd64.deb
# https://download2.rstudio.org/server/rhel9/x86_64/rstudio-server-rhel-2026.11.1-204-x86_64.rpm
dl()
{
    local ver=$1
    local os=$2
    local arch=$3
    local pkg=$4
    local file=$pkg
    local url=$MIRROR/$os/$arch/$file
    local lfile=$DIR/$os-$file
    curl -fsSL --proto '=https' --tlsv1.2 -o "$lfile" "$url"
    local sum
    sum=$(sha256sum "$lfile" | awk '{print $1}')
    if ! printf '%s' "$sum" | grep -Eq '^[0-9a-f]{64}$'
    then
        echo "bad or missing checksum for $url: '$sum'" >&2
        exit 1
    fi
    rm -f "$lfile"
    printf "    # %s\n" "$url"
    printf "    %s-%s: sha256:%s\n" "$os" "$arch" "$sum"
}

dl_ver ()
{
    local ver=$1
    printf "  '%s':\n" "$ver"
    dl "$ver" jammy amd64 "rstudio-server-$ver-amd64.deb"
    dl "$ver" rhel8 x86_64 "rstudio-server-rhel-$ver-x86_64.rpm"
    dl "$ver" rhel9 x86_64 "rstudio-server-rhel-$ver-x86_64.rpm"
}

dl_ver "${1:-2026.11.1-204}"
