<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux za muziku, filmove i svakodnevnu upotrebu.</strong></p>

Distribucija nastala iz prakse i diskusija na forumu diyaudio.rs. Zasnovana je na Debianu, MX Linuxu i antiX Live sistemu, sa Xfce grafičkim okruženjem i Liquorix kernelom.

Cilj je brz i stabilan sistem za kvalitetnu reprodukciju zvuka i slike, prilagođen kućnim računarima, Intel NUC i sličnim mini PC uređajima. Posebna pažnja posvećena je USB DAC uređajima, HDMI reprodukciji, čitljivosti ekrana i odzivu sistema.

GRUB i instalater su na srpskom (latinica), dok su desktop i aplikacije na engleskom.

**Autor: Mikorist**

## Preuzimanje

**1. Gotov ISO (najjednostavnije)**

[Preuzmi diya.iso sa Google Drive-a](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

Ovo je stalni link do ISO-a. Autor na istom mestu ručno menja verzije, pa naziv fajla i link ostaju isti. Svaka nova verzija ima sopstveni MD5 i SHA256. Posle preuzimanja uporedi kontrolne sume sa onima objavljenim za odgovarajuće izdanje.

```bash
md5sum diya.iso
sha256sum diya.iso
```

ISO možeš probati kao Live sistem sa USB-a, bez instalacije na disk.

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

Prvi snapshot novog repozitorijuma još je u pripremi. Ovaj postupak postaje dostupan kada se objavi odgovarajući release sa manifestom. Ako ne želiš da kompajliraš i pakuješ sistem, koristi gotov ISO sa stalnog Drive linka iznad.

## Kako izgleda

![Xfce desktop sa maskotom](screenshots/desktop-maskota-site.webp)

![UEFI GRUB](screenshots/grub-uefi.png)

[BIOS GRUB](screenshots/grub-bios.png) · [Legacy boot](screenshots/boot-legacy.png) · [Jezik, tastatura i vremenska zona](screenshots/grub-jezik.png)

Ovo su stvarni snimci iz razvojne QEMU probe R5, a ne prikaz finalno objavljenog ISO-a. Desktop je snimljen u izolovanom R4/R5 probnom gostu sa novom pozadinom.

## Projekat

- [diyaudio.rs forum](https://www.diyaudio.rs/)
- [Kako je nastao ovaj Linux](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)

## English

A Debian-based desktop and live Linux distribution developed for the diyaudio.rs community, focused on music and video playback, responsiveness and usability. Built on Debian, MX Linux and antiX Live, with Xfce and the Liquorix kernel.

Boot menus and installer: Serbian (Latin script). Desktop and applications: English.

[Download the prebuilt diya.iso](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link) (permanent Google Drive link), or see [build documentation](docs/BUILD.md) and use the latest published [GitHub Release](https://github.com/diyaOS/diyaudio-linux/releases). The first rebuilt snapshot release is still being prepared. The screenshots show an R5 development preview in QEMU, not a final release.
