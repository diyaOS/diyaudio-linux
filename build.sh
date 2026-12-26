#!/usr/bin/env bash
# Build a new ISO using the release-matched antiX boot template.
set -euo pipefail
umask 022
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
die() { printf '%s\n' "$*" >&2; exit 1; }
[[ $# == 0 ]] || die "Usage: $0"
[[ $EUID != 0 ]] || die "Run as a normal user."
[[ -f .release-tag && ! -L .release-tag && -d root-mx25 && ! -L root-mx25 ]] || die "First restore a reviewed release with ./setup_root.sh RELEASE_TAG."
tag=$(cat .release-tag)
[[ $tag =~ ^[A-Za-z0-9][A-Za-z0-9._-]*$ ]] || die "Invalid release selection."
manifest="manifests/$tag.sha256"
template="downloads/$tag/diya-boot-template.iso"
[[ -f $manifest && ! -L $manifest && -f $template && ! -L $template ]] || die "Missing release template or manifest."
expected=$(awk '$2=="diya-boot-template.iso"{print $1}' "$manifest")
[[ $expected =~ ^[0-9a-fA-F]{64}$ ]] || die "Invalid template SHA256."
printf '%s  %s\n' "$expected" "$template" | sha256sum --check
for cmd in mksquashfs unsquashfs xorriso sudo find awk md5sum sha256sum cmp stat; do command -v "$cmd" >/dev/null || die "Missing command: $cmd"; done
[[ ! -L output ]] || die "output must not be a symlink."
mkdir -p output
for f in diya.iso diya.iso.sha256 diya.iso.md5; do
    [[ ! -e output/$f && ! -L output/$f ]] || die "Already exists: output/$f. Move the previous build first."
done
work=$(mktemp -d .build-XXXXXXXX)
# Failures retain this staging directory and never alter the source tree or template.
trap 'rc=$?; if ((rc != 0)); then printf "Build stopped. Temporary files and logs: %s\n" "$work" >&2; fi' EXIT
# Verify the live kernel and its checksum against the restored rootfs before a build.
xorriso -osirrox on -indev "$template" \
    -extract /antiX/vmlinuz "$work/vmlinuz" \
    -extract /antiX/vmlinuz.md5 "$work/vmlinuz.md5" \
    -extract /antiX/initrd.gz "$work/initrd.gz" \
    -extract /antiX/initrd.gz.md5 "$work/initrd.gz.md5" -end
(cd "$work"; md5sum --check vmlinuz.md5 initrd.gz.md5)
shopt -s nullglob
kernels=(root-mx25/boot/vmlinuz-*)
[[ ${#kernels[@]} -eq 1 && -f ${kernels[0]} && ! -L ${kernels[0]} ]] || die "Expected exactly one kernel in root-mx25/boot."
kver=${kernels[0]##*/vmlinuz-}
[[ -d root-mx25/lib/modules/$kver ]] || die "Kernel modules do not match the restored rootfs."
sudo cmp -- "${kernels[0]}" "$work/vmlinuz" || die "Live kernel differs from rootfs. A new matched template is required."
# Every installation owns its machine keys. Check the source and the resulting filesystem.
check_installation_state() {
    LC_ALL=C awk '
    {
        sub(/^(squashfs-root|root-mx25)\//, "")
        if ($0 ~ /^(etc\/ssh\/ssh_host_|etc\/ssl\/private\/.+|var\/lib\/dkms\/mok\.|etc\/ssl\/certs\/ssl-cert-snakeoil\.pem$|var\/lib\/diya-install-keys\.done$)/ ||
            $0 ~ /(^|\/)\.ssh\/id_[^/]+$/) found=1
        if ($0=="usr/lib/diyaudio/first-boot-keys") helper=1
        if ($0=="usr/lib/systemd/system/diya-install-keys.service") unit=1
        if ($0=="etc/systemd/system/multi-user.target.wants/diya-install-keys.service") enabled=1
    }
    END {
        if (found) { print "Machine keys or first-boot state found. Use a clean release rootfs." > "/dev/stderr"; exit 1 }
        if (!(helper && unit && enabled)) { print "Missing first-boot key initialization." > "/dev/stderr"; exit 1 }
    }'
}
# No deletion or rotation on the source system.
sudo find root-mx25 -print | check_installation_state || die "Source tree check failed."
# Preserve the established XZ recipe: 1 MiB blocks, 1 MiB dictionary, x86 BCJ.
sudo mksquashfs root-mx25 "$work/linuxfs" -comp xz -b 1M -Xdict-size 1M -Xbcj x86 -always-use-fragments -noappend -processors 4 -no-progress | tee "$work/mksquashfs.log"
sudo chmod a+r "$work/linuxfs"
unsquashfs -ls "$work/linuxfs" | check_installation_state || die "Packed filesystem check failed."
unsquashfs -s "$work/linuxfs" | tee "$work/compression.txt"
awk -F '[()]' '/uncompressed filesystem/ {split($2,a," "); value=a[1]} END {if(value !~ /^[0-9]+([.][0-9]+)?$/)exit 1; print "UncompressedSizeKB=" value}' "$work/mksquashfs.log" > "$work/linuxfs.info"
(cd "$work"; md5sum linuxfs > linuxfs.md5)
# Replay the reviewed boot topology; keep the matched kernel, initrd, menus, and version.
xorriso -indev "$template" -outdev "$work/diya.iso" -overwrite on \
    -map "$work/linuxfs" /antiX/linuxfs \
    -map "$work/linuxfs.md5" /antiX/linuxfs.md5 \
    -map "$work/linuxfs.info" /antiX/linuxfs.info \
    -boot_image any replay -commit -end
[[ $(stat -c %s "$work/diya.iso") -le 2039099392 ]] || die "ISO exceeds the project size limit (2039099392 bytes)."
xorriso -indev "$template" -report_el_torito as_mkisofs -end > "$work/template-boot.txt" 2>/dev/null
xorriso -indev "$work/diya.iso" -report_el_torito as_mkisofs -end > "$work/result-boot.txt" 2>/dev/null
sed -e '/^--modification-date/d' -e '/^-isohybrid-mbr/d' "$work/template-boot.txt" > "$work/template-normalized.txt"
sed -e '/^--modification-date/d' -e '/^-isohybrid-mbr/d' "$work/result-boot.txt" > "$work/result-normalized.txt"
cmp "$work/template-normalized.txt" "$work/result-normalized.txt" || die "Boot layout changed."
# Verify the new payload read from the completed ISO.
mkdir "$work/check"
xorriso -osirrox on -indev "$work/diya.iso" \
    -extract /antiX/linuxfs "$work/check/linuxfs" \
    -extract /antiX/linuxfs.md5 "$work/check/linuxfs.md5" \
    -extract /antiX/linuxfs.info "$work/check/linuxfs.info" \
    -extract /antiX/vmlinuz "$work/check/vmlinuz" \
    -extract /antiX/vmlinuz.md5 "$work/check/vmlinuz.md5" \
    -extract /antiX/initrd.gz "$work/check/initrd.gz" \
    -extract /antiX/initrd.gz.md5 "$work/check/initrd.gz.md5" -end
(cd "$work/check"; md5sum --check linuxfs.md5 vmlinuz.md5 initrd.gz.md5)
cmp "$work/linuxfs" "$work/check/linuxfs"
cmp "$work/linuxfs.info" "$work/check/linuxfs.info"
cmp "$work/vmlinuz" "$work/check/vmlinuz"
cmp "$work/initrd.gz" "$work/check/initrd.gz"
(cd "$work"; sha256sum diya.iso > diya.iso.sha256; md5sum diya.iso > diya.iso.md5)
for f in diya.iso diya.iso.sha256 diya.iso.md5; do mv -nT -- "$work/$f" "output/$f"; [[ ! -e "$work/$f" ]] || die "Output conflict for $f."; done
(cd output; sha256sum --check diya.iso.sha256; md5sum --check diya.iso.md5)
printf 'ISO created: %s/output/diya.iso\nQA files: %s\nNext: ./test_qemu.sh bios\n' "$PWD" "$work"
