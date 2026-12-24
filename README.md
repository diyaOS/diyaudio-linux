**SRP · Srpski**  |  [ENG · English](README.en.md)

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

- APlayer i renderer, direktan ALSA izlaz za DAC, PipeWire za zvuk na desktopu i UPnP reprodukcija preko mreže.
- VLC za filmove i HDMI, uz podešavanja prikaza i titlova.
- Xfce sa prilagođenom temom, fontovima, ikonicama i panelom. Pri pokretanju izaberi English (USA, podrazumevano) ili srpsku latinicu. Izbor važi za Live, instalater i instalirani GUI. Bash i tekstualna konzola ostaju na američkom engleskom. Gde nema srpske latinice, pojedine aplikacije koriste hrvatski ili engleski.
- Web (Epiphany) i Strawberry Music Player su ugrađeni. Chrome, Firefox ESR, Viber, GIMP, MKVToolNix GUI i standardni MX LibreOffice sa Javom instaliraju se po izboru. Ti biraš pregledač. Conky i Flameshot olakšavaju prijavu problema.

Srpski GUI koristi prirodne izraze Kopiraj, Nalepi, Kartica, Mikser zvuka i Pregled mreže. Pregledani su prevodi MX Updatera, Qt aplikacija i Flameshota. Chrome i Firefox ESR koriste engleski umesto ćirilice. Meniji terminala prate izabrani jezik, a komandna linija ostaje na američkom engleskom.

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

[Kako je nastao moj DAC i zašto sam ga izabrao](docs/DAC.md) · [Poruke sa oba foruma](https://linux.diyaudio.rs/dac/#forum) · [Radovi po autorima](https://linux.diyaudio.rs/dac/#literatura)

Zadržavamo Liquorix. Propust koji bi tražio poseban kernel nismo uspeli da ponovimo. Dalje sređujemo konkretne bagove i smanjujemo ISO gde to možemo bez gubitka funkcija i podrške za hardver. AI mi pomaže u analizi, probama i dokumentovanju. Šta ostaje u sistemu odlučujem ja.

Detaljnije: [istorijat](https://linux.diyaudio.rs/istorijat/) · [sistem](https://linux.diyaudio.rs/sistem/) · [zvuk i slika](https://linux.diyaudio.rs/zvuk/) · [hardver](https://linux.diyaudio.rs/hardver/) · [razvoj i AI](https://linux.diyaudio.rs/razvoj/).

**Autor: Mikorist**

## Preuzimanje

**1. Gotov ISO (najjednostavnije)**

[Preuzmi diya.iso sa Google Drive-a](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

Stalni link i naziv ISO-a ne menjaju se; autor ručno rotira verzije.

| Trenutni ISO | R5.4, 23. decembar 2026. |
|---|---|
| Fajl | `diya.iso` |
| Veličina | 1.625.030.656 bajta (1,51 GiB) |
| Kernel | `7.3.9-5-liquorix-amd64` |
| MD5 | `27e64130392b17b77d6a521f8a08e3b2` |
| SHA256 | `1bb18ad48a21bd7288b69dabe5d0e185946fe1b70bfe4bd3da28364a564a5d4c` |

R5.4 je dvojezično izdanje, isprobano u QEMU-u i instalirano na autorovom Dellu. Od R5.1 je manje za 398.458.880 bajta (oko 19,7%). Vidi [beleške o izdanju](docs/R5.4.md) za obim i ograničenja proba.

Na Dellu OptiPlex 3050 Micro sam pod maksimalnim opterećenjem slušao muziku bez prekida. Kad drugi poslovi zauzmu procesor, zvuk i dalje mora na vreme da dobije sledeći blok podataka. Ako zakasni, čuje se prekid. Ovo je proba slušanja na R5.4. Brojke o USB-u i PipeWire-u izmerene su na R5.1.

**[Pregledači, Viber i LibreOffice](docs/KORISCENJE.md)** · [Terminal](docs/KORISCENJE.md#ručno-pokretanje-iz-terminala)

```bash
md5sum diya.iso
sha256sum diya.iso
```

ISO možeš probati kao Live sistem sa USB-a, bez instalacije na disk. Za zapis na USB koristi MX Live USB Maker, Rufus, balenaEtcher ili Ventoy. Proveri koji disk biraš: zapis slike može obrisati sadržaj fleša.

**2. Napravi ISO sam**

[GitHub Release r5.4](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.4) · [rootfs, boot ISO, SHA256](manifests/r5.4.sha256)

Ako svoj ISO mogu da napravim samo u sopstvenom radnom direktorijumu, imam sređen računar. Tek kad mogu da počnem iz praznog direktorijuma znam da imam i postupak kojim se distribucija iznova pravi.

Na Debian/MX Linux sistemu, prvo instaliraj potrebne alate prema [uputstvu za build](docs/BUILD.md), zatim:

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.4
./build.sh
```

Bez argumenta `setup_root.sh` automatski pronalazi poslednji objavljeni stabilni [GitHub Release](https://github.com/diyaOS/diyaudio-linux/releases), preuzima rootfs arhivu i boot predložak, proverava SHA256 i raspakuje ih. `build.sh` pravi `output/diya.iso`, uz MD5 i SHA256.

Za probu u QEMU:

```bash
./test_qemu.sh bios
./test_qemu.sh uefi
```

Od fajlova iz izdanja r5.4 napravili smo ISO iz čistog klona 24. decembra 2026. U QEMU-u je stigao do Xfce-a i preko BIOS-a i preko UEFI-ja, bez mreže. Sadržaj svih redovnih fajlova u SquashFS-u poklapa se sa masterom. Razlikuju se vremena izmene 12 direktorijuma. Za proveru gotovog ISO-a sa Drive-a koristi njegov SHA256. Lokalni build ima drugu sumu.

## R5.4 u QEMU-u

![Xfce R5.4](screenshots/uefi-desktop.jpg)

[R5.4 u QEMU-u](screenshots/README.md) · [Od BIOS menija do radne površine (MP4, 35 s, 941393 B)](assets/diyaudio-linux-r54-boot.mp4)

Snimljeno sa konačnog ISO-a, bez mreže. Video prikazuje ubrzano pokretanje na srpskom. Disk u instalateru je virtuelan.

## Projekat

- [Zvanični sajt distribucije](https://linux.diyaudio.rs/)
- [Tema distribucije na diyaudio.rs forumu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
- [Kako je nastao ovaj Linux](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)
- [Kernel](docs/KERNEL.md) · [Manifesti](manifests/README.md) · [Snimci](screenshots/README.md) · [Pravila projekta](AGENTS.md)

## English

[Full English README](README.en.md) · [Website](https://linux.diyaudio.rs/en/) · [Installation](https://linux.diyaudio.rs/en/installation/) · [Download](https://linux.diyaudio.rs/en/download/)

[Praktično uputstvo za korišćenje i dodatne programe](docs/KORISCENJE.md)
