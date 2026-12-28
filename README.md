**SRP · Srpski**  |  [ENG · English](README.en.md)

<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux za muziku, filmove i svakodnevnu upotrebu.</strong></p>

<p align="center"><a href="https://linux.diyaudio.rs/"><strong>Zvanični sajt</strong></a> · <a href="https://linux.diyaudio.rs/instalacija/">Instalacija</a> · <a href="https://linux.diyaudio.rs/preuzimanje/">Preuzimanje</a></p>

[**Pismo AI-ju iz 2076. godine**](docs/2076.md) · Kako da ga napraviš ako mene nema da ti objasnim.

[Od fleša do prvog albuma, sa slikama](docs/USB.md) · [Zašto Linux, Dell, daemon i rad sa AI](docs/ISTORIJAT.md)

[Programi na klik, sa slikama](docs/KORISCENJE.md#dodatni-programi-bez-konzole) · [APlayer, USB DAC i izbor albuma](docs/APLAYER.md) · [Muzika sa više diskova](docs/APLAYER.md#dodaj-disk-sa-muzikom) · [Telefon kao daljinski](docs/APLAYER.md#telefon-kao-daljinski) · [mconnect](docs/APLAYER.md#mconnect)

Linux koristim od 2003. godine. Za muziku sam jedno vreme koristio AV Linux na MX osnovi. Odličan početak, samo što meni nije bio potreban muzički studio. Ploču je neko već snimio. Trebao mi je računar koji svira preko DAC-a, pušta filmove i na kom mogu normalno da radim. Nisam pravio novu distribuciju zato što je svetu nedostajao još jedan Linux, nego zato što mi je dosadilo da posle svake instalacije ponavljam isti posao. Na [forumu diyAudio.rs](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/) o projektu pričamo od februara 2023.

diyaudio.rs Linux je zasnovan na Debianu, MX Linuxu i antiX Live sistemu, sa Xfce okruženjem i Liquorix kernelom. Ne pravim novi Linux od nule. Posao je u prilagođavanju celog sistema reprodukciji: od kernela, USB-a, mreže i servisa do ALSA-e, PipeWire-a i izgleda desktopa. Referentni računar je Dell OptiPlex Micro sa Amanero Combo384 USB interfejsom. Ciljna oprema su i Intel NUC, drugi mini PC računari i standardni x86_64 računari.

Ne takmičim se u tome ko će da napravi manji ISO. Ako sam uštedeo prostor, a posle instalacije moram ponovo da podešavam sve ono zbog čega sam pravio sistem, nisam dobio ništa naročito. Minimalan po sadržaju ne mora da znači nedovršen.

### Šta je već podešeno

- APlayer i renderer, direktan ALSA izlaz za DAC, PipeWire za zvuk na desktopu i UPnP reprodukcija preko mreže.
- VLC za filmove i HDMI, uz podešavanja prikaza i titlova.
- Xfce sa prilagođenom temom, fontovima, ikonicama i panelom. Pri pokretanju izaberi English (USA, podrazumevano) ili srpsku latinicu. Izbor važi za Live, instalater i instalirani GUI. Bash i tekstualna konzola ostaju na američkom engleskom. Gde nema srpske latinice, pojedine aplikacije koriste hrvatski ili engleski.
- **Dodaj disk sa muzikom** je u grupi Multimedija. [Kako da povežeš dva diska sa Album Playerom](https://linux.diyaudio.rs/zvuk/#diya-muzika)
- Web (Epiphany) i Strawberry Music Player su ugrađeni. Chrome, Firefox ESR, Viber, GIMP, MKVToolNix GUI, TIDAL Hi-Fi, fooyin, Spotify, JRiver Media Center 36 i standardni MX LibreOffice sa Javom instaliraju se po izboru. Ti biraš pregledač. Conky i Flameshot olakšavaju prijavu problema.

Srpski GUI koristi prirodne izraze Kopiraj, Nalepi, Kartica, Mikser zvuka i Pregled mreže. Pregledani su prevodi MX Updatera, Qt aplikacija i Flameshota. Chrome i Firefox ESR koriste engleski umesto ćirilice. Meniji terminala prate izabrani jezik, a komandna linija ostaje na američkom engleskom.

Za prvi album otvori **Programi → Multimedija → AP Web GUI**. Ako želiš Chrome ili Firefox, klikni na **Programi → Mreža → Izaberi veb pregledač…**. Stavka **Veb pregledač** na vrhu menija samo otvara već izabrani program.

### Šta je čekalo pet mikrosekundi?

Smanjim ton u plejeru. Na DAC-u je i dalje 44,1 kHz. Promenio sam vrednosti uzoraka, a displej sasvim tačno pokazuje isto što i pre toga. Da bih potvrdio bit-perfect, morao bih da uporedim uzorke na prijemniku. Ovog puta smo gledali na sat.

Za ovo merenje koristili smo R5.1 sa lokalnim ispravkama. Na Dellu OptiPlex 3050 Micro sa Amanerom Combo384 merili smo čekanje USB niti i ponovnu predaju USB zahteva dok je Chrome puštao muziku preko PipeWire-a. Stereo PCM, 48 kHz, Liquorix 7.3.9-5, 23. decembar 2026.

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

[Šta su izmerili na Windowsu sa Fidelizerom i foobarom, a šta na Snakeoil OS-u, AudioLinuxu i Volumiu?](docs/BIT-PERFECT.md#a-koliko-je-na-drugim-sistemima) Na našem Dellu je posle promene prioriteta najviši P99 po jezgrima pao za 17%, a broj čekanja dužih od 100 µs porastao sa 60 na 73. Isti test, dva podatka. Oba treba pogledati.

[Bit-perfect bez audiofilske magle](docs/BIT-PERFECT.md) · [Interaktivni grafikon](https://linux.diyaudio.rs/bit-perfect/#pet-mikrosekundi) · [Zbirni podaci u CSV-u](docs/merenja-2026-12-23.csv)

[Kako je nastao moj DAC i zašto sam ga izabrao](docs/DAC.md) · [Poruke sa tri foruma](https://linux.diyaudio.rs/dac/#forum) · [Radovi po autorima](https://linux.diyaudio.rs/dac/#literatura)

[Radovi iz Niša](https://linux.diyaudio.rs/dac/#nis) · [ETF Beograd i FTN Novi Sad](https://linux.diyaudio.rs/dac/#srbija) · [Infografika o 59 µs](https://linux.diyaudio.rs/dac/#dva-merenja)

[Metalni Pavouk, 16 fotografija i šest oscilograma](https://linux.diyaudio.rs/dac/#metalni-pavouk) · [Gde nestade 47 zahteva?](https://linux.diyaudio.rs/bit-perfect/#isti-interval) · [Provera podataka](docs/check_windows.py)

Zadržavamo Liquorix. Propust koji bi tražio poseban kernel nismo uspeli da ponovimo. Dalje sređujemo konkretne bagove i smanjujemo ISO gde to možemo bez gubitka funkcija i podrške za hardver. AI mi pomaže u analizi, probama i dokumentovanju. Šta ostaje u sistemu odlučujem ja.

Detaljnije: [istorijat](https://linux.diyaudio.rs/istorijat/) · [sistem](https://linux.diyaudio.rs/sistem/) · [zvuk i slika](https://linux.diyaudio.rs/zvuk/) · [hardver](https://linux.diyaudio.rs/hardver/) · [razvoj i AI](https://linux.diyaudio.rs/razvoj/).

**Autor: Mikorist**

## Preuzimanje

### Gotov ISO sa Drive-a

[Preuzmi diya.iso sa Google Drive-a](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link)

Kad objavim novu verziju, zamenim fajl na Drive-u. Ime i link ostaju isti.

| ISO sa Drive-a | R5.6, 29. decembar 2026. |
|---|---|
| GitHub Release | [r5.6](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.6) |
| Fajl | `diya.iso` |
| Veličina | 1.468.727.296 bajtova (1,37 GiB) |
| Kernel | `7.3.9-5-liquorix-amd64` |
| MD5 | `e40c34995e8209011167add1b8fd8a48` |
| SHA256 | `09b7f8ad3b523babe22ab7e343fa27cff2bae17d6a05f90926bcef59977b419c` |

U osveženoj slici R5.6 ispravljeno je ALSA pravilo za vraćanje podešavanja zvučne kartice. Ispravili smo instalater. Kad uključite ZRAM, sistem posle instalacije koristi veličinu, prioritet i algoritam koje ste izabrali.

Podrazumevano su izabrani swap fajl od 4 GiB i opšti initramfs. ZRAM je isključen. U grupi Multimedija biraš TIDAL Hi-Fi, fooyin, Spotify ili JRiver Media Center 36. WhatsApp Web je prečica u grupi Mreža.

Conky za prikaz statistike troši približno upola manje procesorskog vremena. Ikonica Vibera se ažurira kad se promeni stanje prozora. [Merenja za Conky, Viber i pregledače](docs/R5.6.md#šta-smo-ubrzali-u-r56).

[Beleške o izdanju](docs/R5.6.md) · [Instalacija](docs/USB.md)

Na Dellu OptiPlex 3050 Micro sam pod maksimalnim opterećenjem slušao muziku bez prekida. Kad drugi poslovi zauzmu procesor, zvuk i dalje mora na vreme da dobije sledeći blok podataka. Ako zakasni, čuje se prekid. Ovo je proba slušanja na R5.4. Brojke o USB-u i PipeWire-u izmerene su na R5.1.

**[Programi na klik i WhatsApp Web](docs/KORISCENJE.md)** · [Terminal](docs/KORISCENJE.md#ručno-pokretanje-iz-terminala)

```bash
md5sum diya.iso
sha256sum diya.iso
```

Live sistem možeš da probaš bez instalacije na disk. Sačuvaj podatke sa fleša i proveri koji uređaj biraš. Za upis slike koristi MX Live USB Maker, Rufus ili balenaEtcher. Ako na flešu već imaš [Ventoy](https://www.ventoy.net/en/doc_start.html), samo kopiraj `diya.iso` na particiju sa ostalim slikama. Prva instalacija Ventoya može obrisati fleš.

## Napravi ISO bez GitHub naloga

Ako svoj ISO mogu da napravim samo u sopstvenom radnom direktorijumu, imam sređen računar. Tek kad mogu da počnem iz praznog direktorijuma znam da imam i postupak kojim se distribucija iznova pravi.

[GitHub Release r5.6](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.6) · [SHA256](manifests/r5.6.sha256) · [Detaljno uputstvo](docs/BUILD.md)

### Alati za izradu ISO-a

Za preuzimanje je dovoljan HTTPS. Ne treba ti GitHub nalog, token, SSH ključ ni `gh`. Na Debianu 13 ili MX 25 koristi običan korisnički nalog sa pravom na `sudo`. Planiraj bar 20 GB slobodnog prostora na Linux particiji, recimo ext4.

```bash
sudo apt update
sudo apt install bash ca-certificates coreutils curl diffutils gawk git python3 sed squashfs-tools tar xorriso zstd
```

Počni u direktorijumu u kome nema fascikle `diyaudio-linux`. Pokreći komande redom, jednu po jednu. Ako neka prijavi grešku, tu stani. Obe skripte pokreni bez `sudo` ispred imena.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.6
./build.sh
```

Klon sadrži manifest. `./setup_root.sh r5.6` bira baš R5.6 i preuzima dve datoteke. Bez argumenta skripta traži najnovije stabilno izdanje na GitHubu. Ako `sudo` traži lozinku, to je lozinka lokalnog Linux naloga.

Rezultat je `output/diya.iso`. Ostani u direktorijumu `diyaudio-linux` i proveri obe sume. Za obe provere očekuj „diya.iso: U redu“ ili „diya.iso: OK“, zavisno od jezika terminala. SHA256 i MD5 na stranici za preuzimanje važe samo za gotov ISO sa Drive-a. Lokalno napravljena slika može imati drugu veličinu i druge sume.

```bash
(cd output && sha256sum -c diya.iso.sha256 && md5sum -c diya.iso.md5)
```

### Grafička proba u QEMU-u

Za probu u grafičkoj sesiji instaliraj sva tri paketa. `qemu-system-x86` pokreće mašinu, `qemu-system-gui` daje prozor, a `ovmf` omogućava UEFI. Za samu izradu ISO-a možeš preskočiti ovaj korak.

```bash
sudo apt install qemu-system-x86 qemu-system-gui ovmf
```

Pokreni prvo BIOS. Kad vidiš Xfce, ugasi virtuelnu mašinu iz njenog menija. Tek tada pokreni UEFI. Svaka proba koristi 4 GiB RAM-a i četiri virtuelna procesora. Opcija `--offline` isključuje mrežu. Skripta pokreće Live sistem bez diska za instalaciju.

```bash
./test_qemu.sh bios --offline
./test_qemu.sh uefi --offline
```

U KVM-u smo bez mreže pokrenuli Live R5.6 preko BIOS-a i UEFI-ja. [Provera R5.6 i ranija izrada R5.4 iz čistog klona](docs/BUILD.md#šta-smo-proverili).

## R5.4 u QEMU-u

![Xfce R5.4](screenshots/uefi-desktop.jpg)

[R5.4 u QEMU-u](screenshots/README.md) · [Od BIOS menija do radne površine (MP4, 35 s, 941.393 B)](assets/diyaudio-linux-r54-boot.mp4)

Snimljeno sa konačnog ISO-a, bez mreže. Video prikazuje ubrzano pokretanje na srpskom. Disk u instalateru je virtuelan.

## Projekat

- [Zvanični sajt distribucije](https://linux.diyaudio.rs/) · [Kopija sajta](https://github.com/diyaOS/linux.diyaudio.rs)
- [Tema distribucije na diyaudio.rs forumu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
- [Kako je nastao ovaj Linux](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)
- [Kernel](docs/KERNEL.md) · [Manifesti](manifests/README.md) · [Snimci](screenshots/README.md) · [Pravila projekta](AGENTS.md)

## English

[Full English README](README.en.md) · [Website](https://linux.diyaudio.rs/en/) · [Installation](https://linux.diyaudio.rs/en/installation/) · [Download](https://linux.diyaudio.rs/en/download/)

[Praktično uputstvo za korišćenje i dodatne programe](docs/KORISCENJE.md)
