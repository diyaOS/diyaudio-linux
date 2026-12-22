<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux za muziku, filmove i svakodnevnu upotrebu.</strong></p>

<p align="center"><a href="https://linux.diyaudio.rs/"><strong>Zvanični sajt</strong></a> · <a href="https://linux.diyaudio.rs/instalacija/">Instalacija</a> · <a href="https://linux.diyaudio.rs/preuzimanje/">Preuzimanje</a></p>

Linux koristim od 2003. godine. Za muziku sam jedno vreme koristio AV Linux na MX osnovi. Bio je dobar polazni sistem, ali meni nije bio potreban muzički studio. Trebao mi je računar koji svira preko mog DAC-a, pušta filmove i na kom mogu normalno da radim. Posle dovoljno reinstalacija i ponavljanja istih podešavanja napravio sam svoj ISO. O projektu se na [forumu diyAudio.rs](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/) diskutuje od februara 2023.

diyaudio.rs Linux je zasnovan na Debianu, MX Linuxu i antiX Live sistemu, sa Xfce okruženjem i Liquorix kernelom. Ne pravim novi Linux od nule. Posao je u prilagođavanju celog sistema reprodukciji: od kernela, USB-a, mreže i servisa do ALSA-e, PipeWire-a i izgleda desktopa. Referentni računar je Dell OptiPlex Micro sa Amanero Combo384 USB interfejsom. Ciljna oprema su i Intel NUC, drugi mini PC računari i standardni x86_64 računari.

### Šta je već podešeno

- APlayer i renderer 2.18, direktan ALSA izlaz za DAC, PipeWire za zvuk na desktopu i UPnP reprodukcija preko mreže.
- VLC za filmove i HDMI, uz podešavanja prikaza i titlova.
- Xfce sa prilagođenom temom, fontovima, ikonicama i panelom. Boot meniji i instalater su na srpskom, latinicom; desktop i aplikacije na engleskom.
- Conky i Flameshot olakšavaju prijavu problema na forumu. Sistem se može probati sa USB-a pre instalacije.

Podešavanja proveravam kroz konkretne probe. Manja latencija raspoređivanja procesa nije isto što i manji jitter takta DAC-a, a ono što radi na mom računaru mora posebno da se proveri na drugom hardveru. Zato čuvam verzije sistema i postupak izrade ISO-a, umesto da svaki put ponavljam istu listu komandi. AI agente koristim za poređenje konfiguracija, pripremu izmena i ponovljive testove; odluke o sistemu i probe slušanja ostaju moje.

Detaljnije: [istorijat](https://linux.diyaudio.rs/istorijat/) · [sistem](https://linux.diyaudio.rs/sistem/) · [zvuk i slika](https://linux.diyaudio.rs/zvuk/) · [hardver](https://linux.diyaudio.rs/hardver/) · [razvoj i AI](https://linux.diyaudio.rs/razvoj/).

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
