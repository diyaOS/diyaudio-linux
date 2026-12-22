<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux za muziku, filmove i svakodnevnu upotrebu.</strong></p>

<p align="center"><a href="https://linux.diyaudio.rs/"><strong>Zvanični sajt</strong></a> · <a href="https://linux.diyaudio.rs/instalacija/">Instalacija</a> · <a href="https://linux.diyaudio.rs/preuzimanje/">Preuzimanje</a></p>

Distribucija nastala iz prakse i diskusija na forumu diyaudio.rs. Zasnovana je na Debianu, MX Linuxu i antiX Live sistemu, sa Xfce grafičkim okruženjem i Liquorix kernelom.

Cilj je brz i stabilan sistem za kvalitetnu reprodukciju zvuka i slike, prilagođen kućnim računarima, Intel NUC i sličnim mini PC uređajima. Posebna pažnja posvećena je USB DAC uređajima, HDMI reprodukciji, čitljivosti ekrana i odzivu sistema.

GRUB i instalater su na srpskom (latinica), dok su desktop i aplikacije na engleskom.

**Autor: Mikorist**

## Preuzimanje

**1. Gotov ISO (najjednostavnije)**

[Preuzmi diya.iso sa Google Drive-a](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

Stalni link i naziv ISO-a ne menjaju se; autor ručno rotira verzije.

| Trenutni ISO | R5 (22. decembar 2026.) |
|---|---|
| Fajl | `diya.iso` |
| Veličina | 2.023.489.536 bajtova (1,88 GiB) |
| Kernel | `7.3.9-5-liquorix-amd64` |
| MD5 | `908b9373a029b18ebd6c9e4ad7ededdb` |
| SHA256 | `0e1d3e76270e5539b26c8083eae1778d88ffa618622d6e5f98855b9549f48f94` |

Autor je postavio ovaj ISO na Drive i potvrdio dve probe na stvarnom hardveru. SHA256 je izračunat iz lokalnog mastera; Drive nije ponovo preuzet radi nezavisne provere.

```bash
md5sum diya.iso
sha256sum diya.iso
```

ISO možeš probati kao Live sistem sa USB-a, bez instalacije na disk. Za zapis na USB koristi Rufus, balenaEtcher ili Ventoy. Proveri koji disk biraš: zapis slike može obrisati sadržaj fleša.

**2. Napravi ISO sam**

Na Debian/MX Linux sistemu, prvo instaliraj potrebne alate prema [uputstvu za build](docs/BUILD.md), zatim:

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh
./build.sh
```

`setup_root.sh` automatski pronalazi poslednji objavljeni stabilni [GitHub Release](https://github.com/diyaOS/diyaudio-linux/releases), preuzima rootfs arhivu i boot predložak, proverava SHA256 i raspakuje ih. `build.sh` pravi `output/diya.iso`, uz MD5 i SHA256.

Za probu u QEMU:

```bash
./test_qemu.sh bios
./test_qemu.sh uefi
```

R5 snapshot i boot predložak su pripremljeni i preneti u draft release `r5-inter`. Provera rekonstrukcije iz svežeg checkout-a još nije završena; javni build sa poslednjeg release-a biće dostupan tek kada se izdanje i odgovarajući manifest objave. Do tada koristi gotov ISO sa Drive-a.

## Kako izgleda

![Xfce desktop sa maskotom, R5 Live](screenshots/r5-desktop.jpg)

![UEFI GRUB](screenshots/grub-uefi.png)

[BIOS GRUB](screenshots/grub-bios.png) · [Legacy boot](screenshots/boot-legacy.png) · [Jezik, tastatura i vremenska zona](screenshots/grub-jezik.png)

Desktop je snimljen u QEMU-u iz lokalnog R5 ISO-a koji odgovara verziji postavljenoj na Drive. Prethodni snimci UEFI/BIOS menija su razvojni pregledi iste teme.

[**Pogledaj snimak podizanja R5 od BIOS menija do desktopa (MP4, 40 s)**](assets/diyaudio-linux-r5-boot.mp4)

Snimak je ubrzan sa 102 s na 40 s. Nije merenje brzine fizičkog računara.

## Projekat

- [Zvanični sajt distribucije](https://linux.diyaudio.rs/)
- [Tema distribucije na diyaudio.rs forumu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
- [Kako je nastao ovaj Linux](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)

## English

A Debian-based desktop and live Linux distribution developed for the diyaudio.rs community, focused on music and video playback, responsiveness and usability. Built on Debian, MX Linux and antiX Live, with Xfce and the Liquorix kernel.

Boot menus and installer: Serbian (Latin script). Desktop and applications: English.

[Official project website (Serbian)](https://linux.diyaudio.rs/).

[Download the prebuilt diya.iso](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link) (permanent Google Drive link), or see [build documentation](docs/BUILD.md) and use the latest published [GitHub Release](https://github.com/diyaOS/diyaudio-linux/releases). The R5 ISO is available on Drive. The R5 snapshot release is currently a draft; clean-checkout reconstruction is pending. The boot video and desktop screenshot were captured from the R5 ISO in QEMU.
