#!/usr/bin/env bash
# Restore a published, checksum-pinned diyaudio.rs Linux snapshot.
set -euo pipefail
umask 022
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
die() { printf '%s\n' "$*" >&2; exit 1; }
[[ $# -le 1 ]] || die "Usage: $0 [RELEASE_TAG]"
if [[ $# == 0 ]]; then
    command -v curl >/dev/null && command -v python3 >/dev/null || die "Missing curl or python3."
    tag=$(curl --fail --silent --show-error --proto '=https' \
        https://api.github.com/repos/diyaOS/diyaudio-linux/releases/latest |
        python3 -c 'import json,sys; print(json.load(sys.stdin)["tag_name"])') ||
        die "No published latest release is available."
else
    tag=$1
fi
[[ $tag =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]] || die "Invalid release tag."
manifest="manifests/$tag.sha256"
[[ -f $manifest && ! -L $manifest ]] || die "No reviewed manifest for $tag. The snapshot is not available for this build."
[[ $EUID != 0 ]] || die "Run as a normal user; sudo is only used for restoring ownership and metadata."
[[ ! -e root-mx25 && ! -L root-mx25 ]] || die "root-mx25 already exists; leaving it untouched."
[[ ! -e .release-tag && ! -L .release-tag ]] || die "Existing release selection; use a fresh checkout."
for cmd in curl sha256sum tar zstd sudo awk mktemp; do command -v "$cmd" >/dev/null || die "Missing command: $cmd"; done
[[ ! -L downloads ]] || die "downloads must not be a symlink."
mkdir -p downloads
[[ -d downloads && ! -L "downloads/$tag" ]] || die "Invalid download directory."
mkdir -p "downloads/$tag"
base="https://github.com/diyaOS/diyaudio-linux/releases/download/$tag"
# The reviewed manifest selects either the original or refreshed root filesystem.
# Historical release assets are retained so old pinned clones still work.
root_asset=$(awk '$2=="diya-root-mx25.tar.zst" || $2=="diya-root-mx25-mcp.tar.zst" {print $2}' "$manifest")
case "$root_asset" in
    diya-root-mx25.tar.zst|diya-root-mx25-mcp.tar.zst) ;;
    *) die "Expected exactly one approved rootfs asset in $manifest." ;;
esac
for asset in "$root_asset" diya-boot-template.iso; do
    expected=$(awk -v f="$asset" '$2==f { print $1 }' "$manifest")
    [[ $expected =~ ^[0-9a-fA-F]{64}$ ]] || die "Missing or invalid SHA256 for $asset."
    dest="downloads/$tag/$asset"
    [[ ! -L $dest ]] || die "Not following symlink: $dest"
    if [[ ! -e $dest ]]; then
        tmp=$(mktemp "downloads/$tag/.download.XXXXXXXX")
        if ! curl --fail --location --proto '=https' --proto-redir '=https' --retry 2 --output "$tmp" "$base/$asset"; then
            rm -f -- "$tmp"
            die "Download failed: $asset."
        fi
        if ! printf '%s  %s\n' "$expected" "$tmp" | sha256sum --check --status; then
            rm -f -- "$tmp"
            die "SHA256 mismatch: $asset."
        fi
        mv -nT -- "$tmp" "$dest"
    fi
    [[ -f $dest && ! -L $dest ]] || die "Unexpected download file: $dest"
    printf '%s  %s\n' "$expected" "$dest" | sha256sum --check
done
# Only the reviewed release archive is extracted, into a fresh private staging directory.
stage=$(mktemp -d .setup-XXXXXXXX)
mkdir "$stage/root-mx25"
sudo tar --extract --zstd --file "downloads/$tag/$root_asset" \
    --directory "$stage/root-mx25" --numeric-owner --same-owner --same-permissions \
    --acls --xattrs --xattrs-include='*'
[[ -d "$stage/root-mx25/etc" && -d "$stage/root-mx25/usr" && -d "$stage/root-mx25/boot" ]] || die "Unexpected snapshot layout; preserved in $stage."
# tar restored root ownership; the move must preserve it and cannot be done as the ordinary user.
sudo mv -nT -- "$stage/root-mx25" root-mx25
[[ ! -e "$stage/root-mx25" ]] || die "Target appeared during restore; staged content preserved."
rmdir -- "$stage"
printf '%s\n' "$tag" > .release-tag
printf 'Rootfs restored from %s. Next: ./build.sh\n' "$tag"
