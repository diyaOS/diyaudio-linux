**SRP · Srpski**  |  [ENG · English](BUILD.en.md)

# Izgradnja diyaudio.rs Linux

Ovako od objavljenog snimka sistema pravimo ISO. Kako je nastao prvi postupak opisao sam [na blogu](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) i na [forumu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/).

## Gotov ISO

[Zvanični sajt](https://linux.diyaudio.rs/) sadrži [uputstvo za instalaciju](https://linux.diyaudio.rs/instalacija/) i [preuzimanje](https://linux.diyaudio.rs/preuzimanje/).

Ako ne želiš samostalno da praviš ISO, [preuzmi diya.iso sa stalnog Google Drive linka](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link). Autor zamenjuje verziju postojećeg fajla; link i naziv ostaju isti. Uporedi MD5 i SHA256 sa vrednostima objavljenim za tu konkretnu verziju.

```bash
md5sum diya.iso
sha256sum diya.iso
```

GitHub Releases služi za preuzimanje radnog snapshot-a i boot predloška, dok je Google Drive namenjen gotovom ISO-u.

## R5.6 iz čistog klona

Izdanje R5.6 je objavljeno 29. decembra 2026. [Aktuelno izdanje](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.6) · [Uputstvo na sajtu](https://linux.diyaudio.rs/preuzimanje/#git)

### Alati za izradu ISO-a

Za preuzimanje je dovoljan HTTPS. Ne treba ti GitHub nalog, token, SSH ključ ni `gh`. Na Debianu 13 ili MX 25 koristi običan korisnički nalog sa pravom na `sudo`. Planiraj bar 20 GB slobodnog prostora na Linux particiji, recimo ext4.

```bash
sudo apt update
sudo apt install bash ca-certificates coreutils curl diffutils gawk git python3 sed squashfs-tools tar xorriso zstd
```

### Kloniranje i izrada

Počni u direktorijumu u kome nema fascikle `diyaudio-linux`. Pokreći komande redom, jednu po jednu. Ako neka prijavi grešku, tu stani. Obe skripte pokreni bez `sudo` ispred imena.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.6
./build.sh
```

Klon već sadrži manifest `manifests/r5.6.sha256`. Skripta preuzima rootfs i boot predložak, ukupno 1.606.794.641 bajtova, i proverava obe SHA256 sume. Ako `sudo` zatraži lozinku, unesi je lokalno u terminalu. Skripta tako vraća originalne vlasnike i dozvole.

Bez argumenta `./setup_root.sh` koristi GitHub API i bira poslednje stabilno izdanje. Ako tvoj klon nema njegov manifest, skripta će se zaustaviti. Komanda sa oznakom `r5.6` koristi javne adrese tog izdanja direktno.

Posle preuzimanja fajlovi ostaju u `downloads/r5.6/`. Raspakuje se samo `diya-root-mx25.tar.zst`, u `root-mx25/`. Skripta čuva numeričke vlasnike, dozvole, ACL i proširene atribute. Predložak `diya-boot-template.iso` ostaje čitav. `build.sh` upoređuje kernel sa onim u predlošku, proverava da li postoji direktorijum `lib/modules/<verzija-kernela>` i pokreće `mksquashfs` preko lokalnog `sudo`. Kompresija koristi četiri niti. Ponekad nekoliko minuta nema ispisa, jer se pokreće sa `-no-progress`.

### Ključevi posle instalacije

Od R5.6 svako izdanje mora da se pravi iz čiste osnove. Pre kompresije i pre sklapanja ISO-a `build.sh` proverava da li su u sistemu ostali ključevi instaliranog računara ili oznaka da je prvo pokretanje već obavljeno. Ako ih pronađe, prekida izradu. Krenite ponovo iz čiste kopije izdanja. Nemojte brisati ključeve sa računara koji koristite.

Na prvom pokretanju nove instalacije nastaju zaseban DKMS ključ i lokalni testni TLS sertifikat. Restart ih čuva. Podrazumevani nalog i lozinke ostaju isti. Ovo pravilo važi i za naredne verzije.

### Provera lokalne slike

Rezultat je `output/diya.iso`. Ostani u direktorijumu `diyaudio-linux` i proveri obe sume. Za obe provere očekuj „diya.iso: U redu“ ili „diya.iso: OK“, zavisno od jezika terminala. SHA256 i MD5 na stranici za preuzimanje važe samo za gotov ISO sa Drive-a. Lokalno napravljena slika može imati drugu veličinu i druge sume.

```bash
(cd output && sha256sum -c diya.iso.sha256 && md5sum -c diya.iso.md5)
```

Uspešan build ispisuje `ISO created:` i putanju. Pre toga proverava raspored pokretanja, čita iz gotovog ISO-a `linuxfs`, `vmlinuz` i `initrd.gz` i poredi ih sa ulazima. Pomoćni fajlovi ostaju u direktorijumu `.build-*` navedenom na kraju ispisa.

### Grafička proba u QEMU-u

Skripta `test_qemu.sh` pokreće Live sistem bez ciljnog diska. Slike instalatera u galeriji snimljene su u zasebnoj virtuelnoj mašini sa priključenim diskom.

Za probu u grafičkoj sesiji instaliraj sva tri paketa. `qemu-system-x86` pokreće mašinu, `qemu-system-gui` daje prozor, a `ovmf` omogućava UEFI. Za samu izradu ISO-a možeš preskočiti ovaj korak.

```bash
sudo apt install qemu-system-x86 qemu-system-gui ovmf
```

Pokreni prvo BIOS. Kad vidiš Xfce, ugasi virtuelnu mašinu iz njenog menija. Tek tada pokreni UEFI. Svaka proba koristi 4 GiB RAM-a i četiri virtuelna procesora. Opcija `--offline` isključuje mrežu. Skripta pokreće Live sistem bez diska za instalaciju.

```bash
./test_qemu.sh bios --offline
./test_qemu.sh uefi --offline
```

Bez `--offline` gost dobija NAT. Skripta koristi KVM kada je dostupan, inače sporiju softversku emulaciju. Ako nema prozora, proveri `qemu-system-x86_64 -display help`. Potraži `gtk` ili `sdl`. Ako vidiš samo `none` i `curses`, proveri da li je instaliran `qemu-system-gui`.

### Ako ponavljaš postupak

Ako se preuzimanje prekine pre raspakivanja, ponovi `./setup_root.sh r5.6`. Skripta ponovo proverava već preuzete fajlove. Ako je obnova već uspela, za nastavak koristi `./build.sh`. Skripte neće prepisati postojeći `root-mx25/`, `.release-tag` ili završne fajlove u `output/`. Za potpuno novu probu koristi drugi prazan direktorijum.

### Šta smo proverili

Live sistem R5.6 pokrenut je u KVM-u preko BIOS-a i UEFI-ja bez mreže. Za proveru gotovog ISO-a koristite [sume izdanja R5.6](R5.6.md). Za sliku koju napravite kod sebe koristite sume iz direktorijuma `output/`.

Za poređenje, 24. decembra 2026. ponovili smo izradu R5.4 iz čistog klona bez GitHub naloga i prethodno preuzetih arhiva. Prošli su preuzimanje, provera SHA256 i obnova sistema. U QEMU-u smo stigli do Xfce-a bez mreže, preko BIOS-a na engleskom i UEFI-ja na srpskoj latinici. Ta slika je imala 1.613.037.568 bajtova. U SquashFS-u se poklopio sadržaj svih običnih fajlova. Razlikovala su se vremena izmene 12 direktorijuma.

## Stalni format

- Snapshot: `diya-root-mx25.tar.zst`, arhiva sadržaja rootfs-a (bez dodatnog spoljnog direktorijuma).
- Boot predložak: `diya-boot-template.iso`, mali ISO izveden iz potvrđene slike, sa očuvanom BIOS/UEFI strukturom, kompletnim boot fajlovima i privremenim linuxfs koji se zamenjuje tokom builda.
- Manifest: `manifests/TAG.sha256`, objavljuje se tek uz provereni release. Mora imati odvojene SHA256 zapise sa tačnim nazivima oba fajla.
- ISO: SquashFS sa XZ, blok 1 MiB, rečnik 1 MiB, x86 BCJ. Maksimalna veličina 2039099392 bajta. Kompresija distribucije ostaje ista.
- Rootfs za prenos se pakuje Zstandard-om kao i ranije. GitHub zahteva da pojedinačni release asset bude manji od 2 GiB. Tačan nivo Zstandard kompresije bira se merenjem na odobrenoj kopiji, bez gubitka metapodataka. Ako jedan fajl ne stane, potreban je posebno testiran format delova; sadašnji pokretač očekuje jedan snapshot.

## Provere za naredna izdanja

1. Proveriti polaznu sliku, njenu veličinu i kontrolne sume.
2. Napraviti javni rootfs i boot predložak iz iste potvrđene slike. Ne prenositi privatne korisničke konfiguracije, pristupne podatke niti komponente čija redistribucija nije dozvoljena.
3. Sačuvati i verifikovati prava, veze, ACL, xattr i SHA256. Proveriti da se rootfs obnavlja potpuno u novom direktorijumu.
4. Izgraditi ISO iz čistog checkout-a i ponoviti Live i instalacione testove za BIOS i UEFI. Proveriti stvarni hardver odvojeno. Nije obećana identičnost ISO-a bit za bit.
5. Tek posle ovoga objaviti release i njegov manifest.
