<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux za muziku, filmove i svakodnevnu upotrebu.</strong></p>

<p align="center"><a href="https://linux.diyaudio.rs/"><strong>Zvanični sajt</strong></a> · <a href="https://linux.diyaudio.rs/instalacija/">Instalacija</a> · <a href="https://linux.diyaudio.rs/preuzimanje/">Preuzimanje</a></p>

Linux koristim od 2003. godine. Za muziku sam jedno vreme koristio AV Linux na MX osnovi. Odličan početak, samo što meni nije bio potreban muzički studio. Ploču je neko već snimio. Trebao mi je računar koji svira preko DAC-a, pušta filmove i na kom mogu normalno da radim. Nisam pravio novu distribuciju zato što je svetu nedostajao još jedan Linux, nego zato što mi je dosadilo da posle svake instalacije ponavljam isti posao. Na [forumu diyAudio.rs](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/) o projektu pričamo od februara 2023.

diyaudio.rs Linux je zasnovan na Debianu, MX Linuxu i antiX Live sistemu, sa Xfce okruženjem i Liquorix kernelom. Ne pravim novi Linux od nule. Posao je u prilagođavanju celog sistema reprodukciji: od kernela, USB-a, mreže i servisa do ALSA-e, PipeWire-a i izgleda desktopa. Referentni računar je Dell OptiPlex Micro sa Amanero Combo384 USB interfejsom. Ciljna oprema su i Intel NUC, drugi mini PC računari i standardni x86_64 računari.

Ne takmičim se u tome ko će da napravi manji ISO. Ako sam uštedeo prostor, a posle instalacije moram ponovo da podešavam sve ono zbog čega sam pravio sistem, nisam dobio ništa naročito. Minimalan po sadržaju ne mora da znači nedovršen.

### Šta je već podešeno

- APlayer i renderer 2.18, direktan ALSA izlaz za DAC, PipeWire za zvuk na desktopu i UPnP reprodukcija preko mreže.
- VLC za filmove i HDMI, uz podešavanja prikaza i titlova.
- Xfce sa prilagođenom temom, fontovima, ikonicama i panelom. Boot meniji i instalater su na srpskom, latinicom; desktop i aplikacije na engleskom.
- Conky i Flameshot olakšavaju prijavu problema na forumu. Sistem se može probati sa USB-a pre instalacije.

### Šta je čekalo pet mikrosekundi?

Smanjim ton u plejeru. Na DAC-u je i dalje 44,1 kHz. Promenio sam vrednosti uzoraka, a displej sasvim tačno pokazuje isto što i pre toga. Da bih potvrdio bit-perfect, morao bih da uporedim uzorke na prijemniku. Ovog puta smo gledali na sat.

Na Dellu OptiPlex 3050 Micro sa Amanerom Combo384 merili smo čekanje USB niti i ponovnu predaju USB zahteva dok je Chrome puštao muziku preko PipeWire-a. Stereo PCM, 48 kHz, Liquorix 7.3.9-5, 23. decembar 2026.

| Merenje na računaru | Bez dodatnog tereta | Pod teretom |
|---|---:|---:|
| Ponovna predaja USB audio zahteva, P99 | 34 µs | 30 µs |
| Najduže vreme ponovne predaje | 59 µs | 55 µs |
| Čekanje xHCI niti, P99 | 6 µs | 5 µs |
| Čekanje PipeWire niti, P99 | 18 µs | 2 µs |
| Povratna informacija USB uređaja, ponovna predaja, P99 | 15 µs | 21 µs |
| ERR na oba posmatrana čvora | 0 | 0 |
| Izgubljeni događaji u završnom snimanju | 0 | 0 |

Od 6.286 buđenja xHCI niti pod teretom, 6.234 su čekala najviše 5 µs. Preostala 52 čekala su duže, najviše 23 µs. Za pet mikrosekundi zvuk u vazduhu na 20 °C pređe oko 1,7 mm. Toliko o veličini broja. Ovde smo merili samo koliko spremna nit čeka procesor. Ukupno kašnjenje zvuka, integritet uzoraka i jitter DAC-a zahtevaju posebne provere.

[Bit-perfect bez audiofilske magle](docs/BIT-PERFECT.md) · [Interaktivni grafikon](https://linux.diyaudio.rs/bit-perfect/#pet-mikrosekundi) · [Zbirni podaci u CSV-u](docs/merenja-2026-12-23.csv)

Zadržavamo Liquorix. Propust koji bi tražio poseban kernel nismo uspeli da ponovimo. Dalje sređujemo konkretne bagove i smanjujemo ISO gde to možemo bez gubitka funkcija i podrške za hardver. AI mi pomaže u analizi, probama i dokumentovanju. Šta ostaje u sistemu odlučujem ja.

Detaljnije: [istorijat](https://linux.diyaudio.rs/istorijat/) · [sistem](https://linux.diyaudio.rs/sistem/) · [zvuk i slika](https://linux.diyaudio.rs/zvuk/) · [hardver](https://linux.diyaudio.rs/hardver/) · [razvoj i AI](https://linux.diyaudio.rs/razvoj/).

**Autor: Mikorist**

## Preuzimanje

**1. Gotov ISO (najjednostavnije)**

[Preuzmi diya.iso sa Google Drive-a](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

Stalni link i naziv ISO-a ne menjaju se; autor ručno rotira verzije.

| Trenutni ISO | v2.0 (R5.1), 22. decembar 2026. |
|---|---|
| Fajl | `diya.iso` |
| Veličina | 2.023.489.536 bajtova (1,88 GiB) |
| Kernel | `7.3.9-5-liquorix-amd64` |
| MD5 | `4b0c1b37848b3e1f22a58411d8de0ae9` |
| SHA256 | `88a0ccba70c8cbe52ff438ba302b4b4a2c5141543f7d2289ac85b85d9d1b6590` |

R5.1 je ispravka MX Live USB Makera: stara lokalna komanda zamenjena je vezom ka verziji iz APT paketa. BIOS i UEFI Live probe, kompletan upis na virtuelni USB sa proverom kontrolne sume i ponovno podizanje sa tog USB-a u oba režima prošli su u QEMU-u. Autor je postavio R5.1 na Drive. Dve ranije fizičke probe pripadaju R5. R5.1 je sada fizički instaliran na referentnoj diya mašini i na njoj je izvedena PCM/USB proba 23.12.2026; kompatibilnost drugih računara i ostalih audio režima ne smatramo potvrđenom. Kontrolne sume su iz lokalno validiranog ISO-a; Drive nije ponovo preuzet radi nezavisne provere.

```bash
md5sum diya.iso
sha256sum diya.iso
```

ISO možeš probati kao Live sistem sa USB-a, bez instalacije na disk. Za zapis na USB koristi MX Live USB Maker, Rufus, balenaEtcher ili Ventoy. Proveri koji disk biraš: zapis slike može obrisati sadržaj fleša.

**2. Napravi ISO sam**

Ako svoj ISO mogu da napravim samo u sopstvenom radnom direktorijumu, imam sređen računar. Tek kad mogu da počnem iz praznog direktorijuma znam da imam i postupak kojim se distribucija iznova pravi.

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

R5 snapshot i boot predložak preneti su u draft release `r5-inter`. Rekonstrukcija iz čistog checkout-a i arhiva preuzetih sa GitHuba prošla je 22.12.2026, uključujući Live probe novog ISO-a u QEMU-u u BIOS i UEFI režimu. Proba R5 iz tog checkout-a završena je u QEMU-u. Fizička instalacija na Dellu odnosi se na R5.1. Draft nije javni release. R5.1 snapshot, boot predložak i SHA256 manifest preneti su u zaseban draft `r5.1`; GitHub je potvrdio veličine i digestove. Rekonstrukcija R5.1 iz čistog checkout-a još nije potvrđena. Do objave koristi gotov R5.1 ISO sa Drive-a.

## Kako izgleda

![Xfce desktop sa maskotom, R5 Live](screenshots/r5-desktop.jpg)

![UEFI GRUB](screenshots/grub-uefi.png)

[BIOS GRUB](screenshots/grub-bios.png) · [Legacy boot](screenshots/boot-legacy.png) · [Jezik, tastatura i vremenska zona](screenshots/grub-jezik.png)

Desktop je snimljen u QEMU-u iz prethodnog R5 ISO-a. R5.1 zadržava isti izgled i boot menije. Prethodni snimci UEFI/BIOS menija su razvojni pregledi iste teme.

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

[Download the prebuilt diya.iso](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link) (permanent Google Drive link), or see [build documentation](docs/BUILD.md) and use the latest published [GitHub Release](https://github.com/diyaOS/diyaudio-linux/releases). The R5.1 ISO is available on Drive. It fixes MX Live USB Maker; BIOS and UEFI Live boot, a full virtual USB write with checksum verification, and boot from the resulting virtual USB passed in QEMU. R5.1 is now installed on the reference Dell PC, where physical PCM/USB audio measurements were conducted on 23 December 2026. This is not a general hardware compatibility claim. In the loaded run 6,234 of 6,286 matched xHCI thread wake-ups waited at most 5 µs for CPU time (maximum 23 µs). End-to-end audio latency, sample integrity and DAC clock jitter require separate tests. See the [measurement report](docs/BIT-PERFECT.md), [interactive chart](https://linux.diyaudio.rs/bit-perfect/#pet-mikrosekundi) and [histograms](docs/merenja-2026-12-23.csv). The kernel is retained; future maintenance focuses on bug fixes and safe size reductions without sacrificing functionality. The earlier R5 snapshot remains a draft; its clean-checkout reconstruction passed on 22 December 2026. The R5.1 snapshot, boot template and SHA256 manifest have been uploaded to a separate draft release; GitHub asset digests match the local files. Clean-checkout reconstruction of R5.1 is still pending. The boot video and desktop screenshot show the earlier R5 ISO in QEMU.
