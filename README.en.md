[SRP · Srpski](README.md)  |  **ENG · English**

<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux for music, films and everyday use.</strong></p>

<p align="center"><a href="https://linux.diyaudio.rs/en/"><strong>Website</strong></a> · <a href="https://linux.diyaudio.rs/en/installation/">Installation</a> · <a href="https://linux.diyaudio.rs/en/download/">Download</a></p>

[**A letter to the AI of 2076**](docs/2076.en.md) · How to build it if I’m not around to talk you through it.

[From USB to your first album, in pictures](docs/USB.en.md) · [Why Linux, the Dell, daemons and working with AI](docs/ISTORIJAT.en.md)

[Install apps from the menu, in pictures](docs/KORISCENJE.en.md#add-applications-without-the-terminal) · [APlayer, your USB DAC and albums](docs/APLAYER.en.md) · [Phone remote](docs/APLAYER.en.md#phone-remote) · [mconnect](docs/APLAYER.en.md#mconnect)

I've used Linux since 2003. For a while my music PC ran AV Linux on an MX base. A fine start. Someone had already recorded the album, though. All I wanted was a computer that could play it through my DAC, show a film and let me get on with my work. Eventually I got tired of repeating the same jobs after every installation. We've been comparing notes on the [diyAudio.rs forum](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438135&do=findComment) since February 2023.

diyaudio.rs Linux builds on Debian, MX Linux and antiX Live with Xfce and the Liquorix kernel. My part is getting the whole playback path to work together, from the kernel, USB, networking and services to ALSA, PipeWire and the desktop. The reference machine is a Dell OptiPlex Micro with an Amanero Combo384 USB interface. Intel NUC systems, other mini PCs and conventional x86_64 computers are also targets.

I could make the ISO smaller by taking out all the things I'd have to set up again after installing it. I've already done that job enough times.

### What's already set up

- Album Player and its renderer, direct ALSA output to the DAC, PipeWire for desktop sound and UPnP network playback.
- VLC for films and HDMI, including display and subtitle settings.
- Xfce with a custom theme, fonts, icons and panel. Select English (USA, default) or Serbian (Latin script) at boot; the Live desktop, installer and installed GUI follow the selected language. The shell and text console remain US English. Some upstream applications use Croatian or English where Serbian Latin is unavailable.
- Web (Epiphany) and Strawberry Music Player are included; Chrome, Firefox ESR, Viber, GIMP, MKVToolNix GUI and the standard MX LibreOffice suite with Java are optional installs. The browser choice remains yours. Conky and Flameshot help report issues.

In Serbian, Xfce uses labels such as Kopiraj (Copy), Nalepi (Paste) and Pregled mreže (Browse Network). We also reviewed the translations in MX Updater, Qt applications and Flameshot. Chrome and Firefox ESR fall back to English rather than Cyrillic. The terminal GUI follows the selected language, but the shell remains US English.

Start with **Apps → Multimedia → AP Web GUI** to play an album. To install Chrome or Firefox, choose **Apps → Internet → Choose Web Browser…**. The **Web Browser** item at the top simply opens your current browser.

### What waited five microseconds?

I turn the volume down in the player. The DAC still says 44.1 kHz. I've changed the sample values and the display is quite correctly showing what it showed before. To verify bit-perfect playback I'd have to compare samples at the receiver. This time we were looking at timing.

On 23 December 2026, using R5.1 with local fixes, we traced the USB thread and request resubmission on a Dell OptiPlex 3050 Micro with an Amanero Combo384. Chrome was playing stereo PCM via PipeWire at 48 kHz on Liquorix 7.3.9-5.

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

[What did people measure with Fidelizer and foobar2000 on Windows, Snakeoil OS, AudioLinux and Volumio?](docs/BIT-PERFECT.en.md#what-about-other-systems) On our Dell, lowering the priority of the background load brought the highest per-core P99 down by 17%. The number of waits over 100 µs went up from 60 to 73. Both results came from the same pair of runs.

[Full bit-perfect and timing report](docs/BIT-PERFECT.en.md) · [Interactive chart](https://linux.diyaudio.rs/en/bit-perfect/#pet-mikrosekundi) · [Histogram data (CSV)](docs/merenja-2026-12-23.csv)

[How we built the DAC and why I chose it](docs/DAC.en.md) · [Posts from all three forums](https://linux.diyaudio.rs/en/dac/#forum) · [Research by author](https://linux.diyaudio.rs/en/dac/#literatura)

[Niš studies](https://linux.diyaudio.rs/en/dac/#nis) · [ETF Belgrade and FTN Novi Sad](https://linux.diyaudio.rs/en/dac/#srbija) · [Interactive 59 µs chart](https://linux.diyaudio.rs/en/dac/#dva-merenja)

[The metal Pavouk, 16 photos and six scope captures](https://linux.diyaudio.rs/en/dac/#metalni-pavouk) · [Where did 47 requests go?](https://linux.diyaudio.rs/en/bit-perfect/#isti-interval) · [Verify the data](docs/check_windows.py)

We're keeping Liquorix. We couldn't reproduce a fault that would justify a custom kernel. Maintenance now focuses on specific bugs and reducing image size while retaining features and hardware support. I use AI to help with analysis, testing and documentation. I decide what ships.

[History](https://linux.diyaudio.rs/en/history/) · [System](https://linux.diyaudio.rs/en/system/) · [Audio and video](https://linux.diyaudio.rs/en/audio/) · [Hardware](https://linux.diyaudio.rs/en/hardware/) · [Development and AI](https://linux.diyaudio.rs/en/development/)

**By Mikorist**

## Download

### Prebuilt ISO on Drive

[Download diya.iso from Google Drive](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

The file name and link stay the same. I replace the file version when a new image is ready.

| Drive ISO | R5.4, 24 December 2026 (MCP) |
|---|---|
| GitHub Release | [r5.4](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.4), 24 December 2026 |
| File | `diya.iso` |
| Size | 1,625,030,656 bytes (1.51 GiB) |
| Kernel | `7.3.9-5-liquorix-amd64` |
| MD5 | `bafffa0f597b38d64557938665752c70` |
| SHA256 | `5130e906314b48ecec680ea8f1506004747bd0820b902ca11003989bb8fb6731` |

**R5.4 refresh, 24 December 2026.** Same release, kernel, boot template and finished ISO size. Only three program files changed for the optional diyaMCP: local recovery of three projects and read-only access to approved project documents and indexes. Activation and pairing remain manual. Private databases, projects, keys and approvals are not in the ISO. The author installed the refreshed ISO on the physical Dell; it previously booted in BIOS and UEFI QEMU live smoke tests. Earlier detailed language, Snapshot and audio tests refer to the previous R5.4 image; they were not repeated for every feature in this refresh.

R5.4 is the bilingual edition, tested in QEMU and installed on the author’s Dell. Compared with R5.1 it is 398,458,880 bytes smaller (about 19.7%). See [release notes](docs/R5.4.en.md) for test scope and limitations.

On my Dell OptiPlex 3050 Micro, music played without interruption under maximum load. Even when other tasks keep the CPU busy, the next block of audio has to arrive before the buffer runs dry. A missed deadline can cause an audible dropout. This was my listening experience with R5.4. The USB and PipeWire measurements were made on R5.1.

**[Browsers, Viber and LibreOffice](docs/KORISCENJE.en.md)** · [Terminal](docs/KORISCENJE.en.md#starting-the-installers-manually)

```bash
md5sum diya.iso
sha256sum diya.iso
```

Try the live system without installing it. Back up your USB stick and check which drive you selected. Write the image with MX Live USB Maker, Rufus or balenaEtcher. If the stick already runs [Ventoy](https://www.ventoy.net/en/doc_start.html), copy `diya.iso` to the partition containing your other images. Installing Ventoy for the first time can erase the stick.

## Build the ISO without a GitHub account

If I can build an ISO only in my own working directory, what I have is a well-configured computer. When I can start in an empty directory, I also have a way to rebuild the distribution.

[GitHub Release r5.4](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.4) · [SHA256](manifests/r5.4.sha256) · [Full build guide](docs/BUILD.en.md)

### Build tools

The download uses public HTTPS. No GitHub account, token, SSH key or `gh` client is needed. On Debian 13 or MX 25, use a regular account with local `sudo` privileges. Allow at least 20 GB of free space on a Linux filesystem such as ext4.

```bash
sudo apt update
sudo apt install bash ca-certificates coreutils curl diffutils gawk git python3 sed squashfs-tools tar xorriso zstd
```

Start in a directory that does not already contain a `diyaudio-linux` folder. Run each line in order and stop if a command fails. Run both scripts as your regular user, without a `sudo` prefix.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.4
./build.sh
```

The clone includes the manifest. `./setup_root.sh r5.4` selects R5.4 and downloads two files. Without an argument, the script asks GitHub for the latest stable release. If `sudo` prompts you, enter your local Linux password.

The result is `output/diya.iso`. Stay in the `diyaudio-linux` directory and check both local checksums. Both checks should report success, for example “diya.iso: OK” in English. The SHA256 and MD5 on the download page apply only to the ready-made Drive ISO. A local build can have a different size and different checksums.

```bash
(cd output && sha256sum -c diya.iso.sha256 && md5sum -c diya.iso.md5)
```

### Graphical test in QEMU

For a graphical test, install all three packages. `qemu-system-x86` runs the virtual machine, `qemu-system-gui` provides the window and `ovmf` supplies UEFI firmware. Skip this step if you only want to build the ISO.

```bash
sudo apt install qemu-system-x86 qemu-system-gui ovmf
```

Start the BIOS test first. Once Xfce appears, shut down the guest from its menu before starting UEFI. Each test uses 4 GiB of RAM and four virtual CPUs. The `--offline` option disables networking. The script boots a live session without an installation disk.

```bash
./test_qemu.sh bios --offline
./test_qemu.sh uefi --offline
```

On 24 December 2026, after publication, we started in an empty directory without GitHub credentials or cached archives. We cloned the repository, verified both SHA256 checksums, restored the root filesystem and built the ISO using these instructions. The new ISO reached Xfce in both offline QEMU tests, in English with BIOS and in Serbian Latin with UEFI.

## R5.4 in QEMU

![Xfce R5.4](screenshots/bios-desktop.jpg)

[R5.4 in QEMU](screenshots/README.en.md) · [From the BIOS menu to the desktop (MP4, 35 s, 941,393 B)](assets/diyaudio-linux-r54-boot.mp4)

Captured offline from the final ISO. The video shows a sped-up boot in Serbian Latin. The installer shows a virtual disk.

## Project

- [Official website](https://linux.diyaudio.rs/en/) · [Website mirror](https://github.com/diyaOS/linux.diyaudio.rs)
- [Distribution thread on diyAudio.rs, in Serbian](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
- [Why I built this Linux system, original blog post in Serbian](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)
- [Kernel](docs/KERNEL.en.md) · [Manifests](manifests/README.en.md) · [Screenshots](screenshots/README.en.md) · [Project guidelines](AGENTS.en.md)

[Everyday use and optional applications](docs/KORISCENJE.en.md)
