#!/bin/sh
set -eu
umask 022
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
out="$PWD/diya-muzika.deb"
test ! -e "$out" || { echo "$out already exists" >&2; exit 1; }
cd "$here"
dir=$(mktemp -d)
trap 'rm -rf -- "$dir"' EXIT
chmod 0755 "$dir"
export SOURCE_DATE_EPOCH=1798416000 LC_ALL=C
install -Dm644 control "$dir/DEBIAN/control"
install -m755 postinst postrm "$dir/DEBIAN/"
install -Dm755 diya-muzika "$dir/usr/bin/diya-muzika"
install -Dm644 diya-muzika.desktop "$dir/usr/share/applications/diya-muzika.desktop"
install -Dm644 diya-muzika-watch.desktop "$dir/etc/xdg/autostart/diya-muzika-watch.desktop"
install -Dm644 README.md "$dir/usr/share/doc/diya-muzika/README.md"
(cd "$dir" && find usr etc -type f -print0 | sort -z | xargs -0 md5sum > DEBIAN/md5sums)
find "$dir" -exec touch -h -d "@$SOURCE_DATE_EPOCH" {} +
dpkg-deb --build --root-owner-group -Zxz -z6 "$dir" "$out"
