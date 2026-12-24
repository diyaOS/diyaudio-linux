[SRP · Srpski](BUILD.md)  |  **ENG · English**

# Building diyaudio.rs Linux

This process restores the approach used by the earlier project, described in [Mikorist's blog](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) and on the [forum](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Both originals are in Serbian.

## Prebuilt ISO

The [official site](https://linux.diyaudio.rs/en/) has [installation instructions](https://linux.diyaudio.rs/en/installation/) and a [download page](https://linux.diyaudio.rs/en/download/).

[Get diya.iso from the permanent Google Drive link](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link) to skip the build. The author replaces the version of the existing file, keeping its name and link. Compare both checksums with the ones published for that exact version.

```bash
md5sum diya.iso
sha256sum diya.iso
```

GitHub Releases is for the working snapshot and boot template. Google Drive hosts the finished ISO.

## Status

R5.4, 23 December 2026: 1,625,030,656 bytes. Same Liquorix 7.3.9-5 and XZ recipe, bilingual Live environment and installer. Local integrity verified and physical installation approved by the author.

On 24 December 2026 we rebuilt the ISO from a clean clone using the r5.4 release files. It reached Xfce offline in QEMU with both BIOS and UEFI. All regular files in SquashFS match the master byte for byte. Modification times differ on 12 directories. Use the published ISO checksum for the Drive download. A local build has its own checksum. [Results and limitations](R5.4.en.md).

## Once the release is published

On Debian or MX Linux you'll need Git, curl, Python 3, GNU tar, zstd, squashfs-tools, xorriso, sudo and QEMU. Add OVMF for UEFI. Check your distribution's packages before installing dependencies. Allow at least 20 GB for downloaded archives, the extracted system and temporary tests.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.4
./build.sh
./test_qemu.sh bios
./test_qemu.sh uefi
```

Without arguments, `setup_root.sh` reads the latest published stable GitHub Release. To select a specific published tag with a matching manifest, run `./setup_root.sh TAG` with the actual tag. Anonymous automatic downloads cannot access draft releases. The script fetches two files, verifies SHA256 against the manifest in the Git checkout and restores `root-mx25/`, retaining numeric ownership, permissions, ACLs and extended attributes. It stops if the tag has no manifest and never overwrites an existing root filesystem.

`build.sh` checks that the kernel and Live template match, packs the root filesystem into SquashFS and reuses the BIOS and UEFI structure of the boot template. It writes `output/diya.iso`, SHA256 and MD5. The installed system and boot template remain unchanged.

`test_qemu.sh` boots the ISO without attaching a physical disk. NAT is the default. Use `--offline` to disable networking. Installation tests and checks on physical machines are separate steps.

## File formats

- `diya-root-mx25.tar.zst` contains the contents of the root filesystem without an enclosing directory.
- `diya-boot-template.iso` is a small ISO derived from the validated image. It retains the BIOS and UEFI layout and all boot files. The build replaces the temporary linuxfs.
- `manifests/TAG.sha256` ships with a verified release. Provide one SHA256 record for each file with its exact name.
- The ISO uses SquashFS with XZ, a 1 MiB block, a 1 MiB dictionary and x86 BCJ. The maximum size is 2039099392 bytes. Keep the distribution compression settings unchanged.
- Zstandard compresses the root filesystem for transfer. Each GitHub release asset must stay below 2 GiB. Choose the compression level by measuring an approved copy and verifying metadata. If a single archive won't fit, a split format would need separate testing. The current script expects one snapshot.

## Checks before the first public release

1. Confirm the local master and ISO size.
2. Prepare the public root filesystem and boot template from the same validated image. Exclude private user settings, access credentials and components that cannot be redistributed.
3. Preserve and verify permissions, links, ACLs, extended attributes and SHA256. Check that the full filesystem restores into a new directory.
4. Build the ISO from a clean checkout. Repeat BIOS and UEFI Live and installation tests. Check physical hardware separately. Byte-for-byte ISO identity is not guaranteed.
5. Only then publish the release and manifest. Keep the private master and backup local.
