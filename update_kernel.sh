#!/usr/bin/env bash
# Read-only kernel preflight, not an automatic kernel updater.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
[[ -d root-mx25 && ! -L root-mx25 ]] || { echo "Restore a reviewed rootfs first." >&2; exit 1; }
shopt -s nullglob
kernels=(root-mx25/boot/vmlinuz-*)
[[ ${#kernels[@]} -eq 1 && -f ${kernels[0]} && ! -L ${kernels[0]} ]] || { echo "Expected one kernel." >&2; exit 1; }
kver=${kernels[0]##*/vmlinuz-}
[[ -d root-mx25/lib/modules/$kver ]] || { echo "Missing matching kernel modules." >&2; exit 1; }
printf 'Kernel: %s\nMatching modules: present\n' "$kver"
printf '%s\n' 'No kernel was changed. A kernel upgrade requires a new matching antiX initrd and a tested boot template; see docs/KERNEL.md.'
