[SRP · Srpski](KERNEL.md)  |  **ENG · English**

# Kernel and Live initrd

R5.5 uses `7.3.9-5-liquorix-amd64`. The root filesystem should contain a single kernel with its modules. The Live files `antiX/vmlinuz` and `antiX/initrd.gz` must belong to the same verified generation as the root filesystem.

The previous project's `update_kernel.sh` adapted the Live initrd with the antiX/MX tools `unpack-initrd` and `copy-initrd-modules`. A standard Debian initramfs cannot automatically replace the Live initrd.

The `update_kernel.sh` script checks that the restored filesystem contains exactly one kernel image and a matching module directory. It does not load or test individual modules. It never updates the kernel or overwrites the initrd. Restoring the original procedure for a standalone checkout requires a separate test in an isolated tree. Check Live boot, the squashfs, overlay, ISO and loop modules and the complete BIOS and UEFI matrix. Until then the build uses the already validated kernel and initrd from the matching boot template.

## Decision after the measurements on 23 December 2026

We're keeping Liquorix 7.3.9-5 and the tested audio settings. During PCM playback on R5.1 with local fixes, using a Dell OptiPlex 3050 Micro with an Amanero Combo384 we found no reproducible fault that would justify a custom kernel. This experiment is closed.

[Report, methods and limitations](BIT-PERFECT.en.md) · [Timing distributions](merenja-2026-12-23.csv) · [What 5 µs means](https://linux.diyaudio.rs/en/bit-perfect/#pet-mikrosekundi)

If playback breaks up, report the exact device, audio path, sample rate, buffer settings and steps to reproduce it. We'll compare the existing and proposed settings under the same conditions.
