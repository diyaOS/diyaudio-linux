#!/usr/bin/env bash
# Interactive live boot test; the host disk is never attached.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
die() { printf '%s\n' "$*" >&2; exit 1; }
[[ $# -le 2 ]] || die "Usage: $0 [bios|uefi] [--offline]"
mode=${1:-bios}
net=(-nic user,model=e1000)
if [[ ${2:-} == --offline ]]; then net=(-nic none); elif [[ $# == 2 ]]; then die "Unknown option."; fi
[[ -f output/diya.iso && -f output/diya.iso.sha256 ]] || die "Build output/diya.iso first."
(cd output; sha256sum --check diya.iso.sha256)
command -v qemu-system-x86_64 >/dev/null || die "Install QEMU first."
accel=(-accel tcg)
[[ -r /dev/kvm && -w /dev/kvm ]] && accel=(-accel kvm)
args=( "${accel[@]}" -m 4096 -smp 4 -vga std -boot d -cdrom output/diya.iso "${net[@]}" )
case "$mode" in
    bios) ;;
    uefi)
        code=/usr/share/OVMF/OVMF_CODE_4M.fd
        vars=/usr/share/OVMF/OVMF_VARS_4M.fd
        [[ -r $code && -r $vars ]] || die "OVMF 4M firmware missing; install the distribution's ovmf package."
        tmp=$(mktemp -d)
        trap 'rm -f -- "$tmp/vars.fd"; rmdir -- "$tmp"' EXIT
        cp -- "$vars" "$tmp/vars.fd"
        args+=(-drive "if=pflash,format=raw,readonly=on,file=$code" -drive "if=pflash,format=raw,file=$tmp/vars.fd")
        ;;
    *) die "Select bios or uefi." ;;
esac
qemu-system-x86_64 "${args[@]}"
