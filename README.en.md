[SRP · Srpski](README.md)  |  **ENG · English**

<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux for music, films and everyday use.</strong></p>

<p align="center"><a href="https://linux.diyaudio.rs/en/"><strong>Website</strong></a> · <a href="https://linux.diyaudio.rs/en/installation/">Installation</a> · <a href="https://linux.diyaudio.rs/en/download/">Download</a></p>

I've used Linux since 2003. For a while my music PC ran AV Linux on an MX base. A fine start. Someone had already recorded the album, though. All I wanted was a computer that could play it through my DAC, show a film and let me get on with my work. Eventually I got tired of repeating the same jobs after every installation. We've been comparing notes on the [diyAudio.rs forum](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438135&do=findComment) since February 2023.

diyaudio.rs Linux builds on Debian, MX Linux and antiX Live with Xfce and the Liquorix kernel. My part is getting the whole playback path to work together, from the kernel, USB, networking and services to ALSA, PipeWire and the desktop. The reference machine is a Dell OptiPlex Micro with an Amanero Combo384 USB interface. Intel NUC systems, other mini PCs and conventional x86_64 computers are also targets.

I could make the ISO smaller by taking out all the things I'd have to set up again after installing it. I've already done that job enough times.

### What's already set up

- Album Player and the 2.18 renderer, direct ALSA output to the DAC, PipeWire for desktop sound and UPnP network playback.
- VLC for films and HDMI, including display and subtitle settings.
- Xfce with a custom theme, fonts, icons and panel. Boot menus and the installer use Serbian in Latin script. The desktop and applications use English. The [English installation guide](https://linux.diyaudio.rs/en/installation/) explains the original labels.
- Conky and Flameshot for reporting issues on the forum. Boot from USB to try the system before installing.

### What waited five microseconds?

I turn the volume down in the player. The DAC still says 44.1 kHz. I've changed the sample values and the display is quite correctly showing what it showed before. To verify bit-perfect playback I'd have to compare samples at the receiver. This time we were looking at timing.

On 23 December 2026 we traced the USB thread and request resubmission on a Dell OptiPlex 3050 Micro with an Amanero Combo384. Chrome was playing stereo PCM via PipeWire at 48 kHz on Liquorix 7.3.9-5.

| Host measurement | No added load | Under load |
|---|---:|---:|
| USB audio resubmission, P99 | 34 µs | 30 µs |
| Longest audio resubmission interval | 59 µs | 55 µs |
| xHCI thread wait, P99 | 6 µs | 5 µs |
| PipeWire thread wait, P99 | 18 µs | 2 µs |
| USB feedback resubmission, P99 | 15 µs | 21 µs |
| ERR on both observed nodes | 0 | 0 |
| Trace events lost in the final captures | 0 | 0 |

Under load, 6,234 of 6,286 matched xHCI wake-ups waited at most 5 µs. The other 52 waited longer, up to 23 µs. In five microseconds sound travels about 1.7 mm through air at 20 °C. That's the scale of the number. We measured how long a runnable thread waited for CPU time. End-to-end latency, sample integrity and DAC clock jitter each require a separate test.

[Full bit-perfect and timing report](docs/BIT-PERFECT.en.md) · [Interactive chart](https://linux.diyaudio.rs/en/bit-perfect/#pet-mikrosekundi) · [Histogram data (CSV)](docs/merenja-2026-12-23.csv)

[How we built the DAC and why I chose it](docs/DAC.en.md) · [Posts from both forums](https://linux.diyaudio.rs/en/dac/#forum) · [Research by author](https://linux.diyaudio.rs/en/dac/#literatura)

We're keeping Liquorix. We couldn't reproduce a fault that would justify a custom kernel. Maintenance now focuses on specific bugs and reducing image size while retaining features and hardware support. I use AI to help with analysis, testing and documentation. I decide what ships.

[History](https://linux.diyaudio.rs/en/history/) · [System](https://linux.diyaudio.rs/en/system/) · [Audio and video](https://linux.diyaudio.rs/en/audio/) · [Hardware](https://linux.diyaudio.rs/en/hardware/) · [Development and AI](https://linux.diyaudio.rs/en/development/)

**By Mikorist**

## Download

**1. Get the prebuilt ISO**

[Download diya.iso from Google Drive](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

The file name and link stay the same. I replace the file version when a new image is ready.

| Current ISO | v2.0 (R5.1), 22 December 2026 |
|---|---|
| File | `diya.iso` |
| Size | 2,023,489,536 bytes (1.88 GiB) |
| Kernel | `7.3.9-5-liquorix-amd64` |
| MD5 | `4b0c1b37848b3e1f22a58411d8de0ae9` |
| SHA256 | `88a0ccba70c8cbe52ff438ba302b4b4a2c5141543f7d2289ac85b85d9d1b6590` |

R5.1 fixes MX Live USB Maker. The old local command now points to the APT package version. QEMU tests covered BIOS and UEFI Live boot, a full virtual USB write with checksum verification and booting the resulting USB in both modes. I've put R5.1 on Drive. Two earlier hardware tests used R5. The reference Dell now has an installed copy of R5.1 and was used for the PCM/USB trace on 23 December 2026. Other machines and audio modes remain to be tested. The checksums come from the locally validated ISO. The copy on Drive has not been independently downloaded again.

```bash
md5sum diya.iso
sha256sum diya.iso
```

You can try the Live system without installing it to disk. Write the image with MX Live USB Maker, Rufus, balenaEtcher or Ventoy. Check the target drive first. Writing the image can erase the contents of the USB stick.

**2. Build your own ISO**

This route needs a published release and manifest. R5.1 is still a draft. Use the Drive link above for the finished image.

If I can build an ISO only in my own working directory, what I have is a well-configured computer. When I can start in an empty directory, I also have a way to rebuild the distribution.

On Debian or MX Linux install the tools in the [build guide](docs/BUILD.en.md), then run

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh
./build.sh
```

`setup_root.sh` locates the latest published stable [GitHub Release](https://github.com/diyaOS/diyaudio-linux/releases), downloads the root filesystem archive and boot template, checks SHA256 and extracts them. `build.sh` produces `output/diya.iso` with MD5 and SHA256 checksums.

To try it in QEMU, run

```bash
./test_qemu.sh bios
./test_qemu.sh uefi
```

The R5 snapshot and boot template are in the `r5-inter` draft. Reconstruction from a clean checkout and archives downloaded from GitHub passed on 22 December 2026, including BIOS and UEFI Live boot in QEMU. That checkout was tested in a VM. The installation on the physical Dell uses R5.1. The separate `r5.1` draft contains the R5.1 snapshot, template and SHA256 manifest. GitHub confirmed the sizes and digests. Clean-checkout reconstruction of R5.1 is still pending. The drafts are not public releases.

## Screenshots and video

![Xfce desktop with mascot, R5 Live](screenshots/r5-desktop.jpg)

![UEFI GRUB](screenshots/grub-uefi.png)

[BIOS GRUB](screenshots/grub-bios.png) · [Legacy boot](screenshots/boot-legacy.png) · [Language, keyboard and time zone](screenshots/grub-jezik.png)

The desktop was captured in QEMU using the earlier R5 ISO. R5.1 retains the same look and boot menus. The UEFI and BIOS menu images are development previews of that theme.

[**Watch R5 boot from the BIOS menu to the desktop (MP4, 40 seconds)**](assets/diyaudio-linux-r5-boot.mp4)

The recording was sped up from 102 to 40 seconds. It cannot be used to time a physical computer.

## Project

- [Official website](https://linux.diyaudio.rs/en/)
- [Distribution thread on diyAudio.rs, in Serbian](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
- [Why I built this Linux system, original blog post in Serbian](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)
- [Kernel](docs/KERNEL.en.md) · [Manifests](manifests/README.en.md) · [Screenshots](screenshots/README.en.md) · [Project guidelines](AGENTS.en.md)
