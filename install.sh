#!/bin/sh
# Install the verified NetEase Steam Deck core on an x86-64 systemd host.
set -eu

if [ "$#" -ne 0 ]; then
    printf '%s\n' 'Usage: sh install.sh' \
        'Fresh install only. Downloads and verifies UU, then starts it without enabling boot startup.'
    if [ "$#" -eq 1 ] && { [ "$1" = --help ] || [ "$1" = -h ]; }; then
        exit 0
    fi
    exit 2
fi

fail() { printf '%s\n' "$*" >&2; exit 1; }

[ "$(id -u)" -ne 0 ] || fail 'Run as your normal user. The installer calls sudo only to install and start UU.'
[ "$(uname -m)" = x86_64 ] || fail 'This NetEase core requires x86-64 Linux.'
[ -d /run/systemd/system ] || fail 'This installer requires a running systemd system instance.'
[ -c /dev/net/tun ] || fail 'The Linux TUN device /dev/net/tun is missing.'
for tool in curl install ip pgrep sha256sum sudo systemctl tar; do
    command -v "$tool" >/dev/null || fail "Missing required command: $tool"
done

root=/opt/uu-linux
unit=uu-linux.service
dest=/etc/systemd/system/$unit
if [ -e "$root" ] || [ -L "$root" ] || [ -e "$dest" ] || [ -L "$dest" ] ||
   systemctl cat "$unit" >/dev/null 2>&1 ||
   systemctl cat uuplugin.service >/dev/null 2>&1 ||
   pgrep -x uuplugin >/dev/null; then
    fail 'An existing UU installation was found. Nothing changed.'
fi

src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
[ -f "$src/$unit" ] || fail "Keep $unit next to install.sh, or download the full project ZIP."
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
install -m 0600 -- "$src/$unit" "$work/$unit"
printf '%s  %s\n' \
    96b939a0c80faed41b0318599c80cb7e0d4c3d12c333e6a22ae4b41beecb6e9e \
    "$work/$unit" | sha256sum -c -

printf '%s\n' 'Downloading NetEase UU v14.14.4…'
curl -fLSs --retry 1 --max-time 30 --proto '=https' --proto-redir '=https' \
    'https://uurouter.gdl.netease.com/uuplugin/steam-deck-plugin-x86_64/v14.14.4/uu.tar.gz' \
    -o "$work/uu.tar.gz"
printf '%s  %s\n' \
    f932025cd6f7b4a2a825de79515381f80532e921447951f2fc774108e994a0b6 \
    "$work/uu.tar.gz" | sha256sum -c -
tar --no-same-owner --no-same-permissions -xzf "$work/uu.tar.gz" \
    -C "$work" uuplugin xuplugin-guardian uu.conf

sudo mkdir -m 0700 -- "$root"
sudo install -o root -g root -m 0700 -- \
    "$work/uuplugin" "$work/xuplugin-guardian" "$root/"
sudo install -o root -g root -m 0600 -- "$work/uu.conf" "$root/"
sudo install -o root -g root -m 0644 -- "$work/$unit" "$dest"
sudo systemctl daemon-reload
sudo systemctl start "$unit"
systemctl is-active --quiet "$unit"
printf '%s\n' 'UU is running. The installer has not enabled boot startup.' \
    'Pair it in the UU console app (UU主机加速器 → 用硬件加速 → Steam 硬件).'
