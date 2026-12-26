[SRP · Srpski](BUILD.md)  |  **ENG · English**

# Building diyaudio.rs Linux

These steps rebuild an ISO from the published snapshot. The original approach is documented on [Mikorist's blog](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) and on the [forum](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Both originals are in Serbian.

## Prebuilt ISO

The [official site](https://linux.diyaudio.rs/en/) has [installation instructions](https://linux.diyaudio.rs/en/installation/) and a [download page](https://linux.diyaudio.rs/en/download/).

[Get diya.iso from the permanent Google Drive link](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link) to skip the build. The author replaces the version of the existing file, keeping its name and link. Compare both checksums with the ones published for that exact version.

```bash
md5sum diya.iso
sha256sum diya.iso
```

GitHub Releases is for the working snapshot and boot template. Google Drive hosts the finished ISO.

## R5.6 from a clean clone

R5.6 was built on 26 December 2026. [Current release](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.6) · [Website instructions](https://linux.diyaudio.rs/en/download/#git)

### Build tools

The download uses public HTTPS. No GitHub account, token, SSH key or `gh` client is needed. On Debian 13 or MX 25, use a regular account with local `sudo` privileges. Allow at least 20 GB of free space on a Linux filesystem such as ext4.

```bash
sudo apt update
sudo apt install bash ca-certificates coreutils curl diffutils gawk git python3 sed squashfs-tools tar xorriso zstd
```

### Clone and build

Start in a directory that does not already contain a `diyaudio-linux` folder. Run each line in order and stop if a command fails. Run both scripts as your regular user, without a `sudo` prefix.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.6
./build.sh
```

The clone includes `manifests/r5.6.sha256`. Setup downloads the root filesystem and boot template, totalling 1,567,012,789 bytes, and verifies both SHA256 checksums. If `sudo` asks for your password, enter it locally in the terminal. Setup uses `sudo` to restore the original owners and permissions.

With no argument, `./setup_root.sh` queries the GitHub API for the latest stable release and stops if its manifest is absent from the checkout. The explicit `r5.6` command uses the public release URLs directly.

The files stay in `downloads/r5.6/`. Only `diya-root-mx25.tar.zst` is extracted, into `root-mx25/`, preserving numeric ownership, permissions, ACLs and extended attributes. The boot template `diya-boot-template.iso` stays intact. The build compares the kernel against the template, checks that the `lib/modules/<kernel-version>` directory exists and uses local `sudo` to run `mksquashfs`. Compression uses four workers. With `-no-progress`, several minutes of silence are normal.

### Machine keys after installation

Starting with R5.6, build every release from a clean base. Before compression and before assembling the ISO, `build.sh` checks for machine keys and the marker left by a completed first boot. If it finds either, the build stops. Start again with a clean release tree. Keep the keys on your running system intact.

Each fresh installation creates its own DKMS signing key and local test TLS certificate on first boot. Reboots preserve them. The default account and passwords stay the same. The same rule applies to future releases.

### Verify the local image

The result is `output/diya.iso`. Stay in the `diyaudio-linux` directory and check both local checksums. Both checks should report success, for example “diya.iso: OK” in English. The SHA256 and MD5 on the download page apply only to the ready-made Drive ISO. A local build can have a different size and different checksums.

```bash
(cd output && sha256sum -c diya.iso.sha256 && md5sum -c diya.iso.md5)
```

A successful build prints `ISO created:` and the path. It checks the boot layout, then reads `linuxfs`, `vmlinuz` and `initrd.gz` back from the finished image and compares them with the inputs. The final output identifies the `.build-*` directory containing the checks.

### Graphical test in QEMU

The `test_qemu.sh` script boots a live system with no installation target. We captured the installer screenshots in a separate virtual machine with a disk attached.

For a graphical test, install all three packages. `qemu-system-x86` runs the virtual machine, `qemu-system-gui` provides the window and `ovmf` supplies UEFI firmware. Skip this step if you only want to build the ISO.

```bash
sudo apt install qemu-system-x86 qemu-system-gui ovmf
```

Start the BIOS test first. Once Xfce appears, shut down the guest from its menu before starting UEFI. Each test uses 4 GiB of RAM and four virtual CPUs. The `--offline` option disables networking. The script boots a live session without an installation disk.

```bash
./test_qemu.sh bios --offline
./test_qemu.sh uefi --offline
```

Omit `--offline` for user-mode NAT. The script uses KVM when accessible and slower software emulation otherwise. If the window is missing, run `qemu-system-x86_64 -display help` and look for `gtk` or `sdl`. If only `none` and `curses` appear, check that `qemu-system-gui` is installed.

### Running the build again

If the download stops before extraction, run `./setup_root.sh r5.6` again. It rechecks files already downloaded. After a successful restore, continue with `./build.sh`. The scripts refuse to overwrite `root-mx25/`, `.release-tag` or the finished files in `output/`. For a fresh test, use another empty directory.

### What we tested

On 24 December 2026, after publication, we started in an empty directory without GitHub credentials or cached archives. We cloned the repository, verified both SHA256 checksums, restored the root filesystem and built the ISO using these instructions. The new ISO reached Xfce in both offline QEMU tests, in English with BIOS and in Serbian Latin with UEFI.

Historical R5.4 test: this test produced a 1,613,037,568-byte ISO. All regular files in its SquashFS matched the master byte for byte. Modification times differed on 12 directories. Other successful builds may have a different size. [Results and limitations](R5.6.en.md)

## File formats

- `diya-root-mx25.tar.zst` contains the contents of the root filesystem without an enclosing directory.
- `diya-boot-template.iso` is a small ISO derived from the validated image. It retains the BIOS and UEFI layout and all boot files. The build replaces the temporary linuxfs.
- `manifests/TAG.sha256` ships with a verified release. Provide one SHA256 record for each file with its exact name.
- The ISO uses SquashFS with XZ, a 1 MiB block, a 1 MiB dictionary and x86 BCJ. The maximum size is 2039099392 bytes. Keep the distribution compression settings unchanged.
- Zstandard compresses the root filesystem for transfer. Each GitHub release asset must stay below 2 GiB. Choose the compression level by measuring an approved copy and verifying metadata. If a single archive won't fit, a split format would need separate testing. The current script expects one snapshot.

## Checks for future releases

1. Confirm the local master and ISO size.
2. Prepare the public root filesystem and boot template from the same validated image. Exclude private user settings, access credentials and components that cannot be redistributed.
3. Preserve and verify permissions, links, ACLs, extended attributes and SHA256. Check that the full filesystem restores into a new directory.
4. Build the ISO from a clean checkout. Repeat BIOS and UEFI Live and installation tests. Check physical hardware separately. Byte-for-byte ISO identity is not guaranteed.
5. Only then publish the release and manifest. Keep the private master and backup local.
