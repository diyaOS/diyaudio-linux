**SRP · Srpski**  |  [ENG · English](BUILD.en.md)

# Izgradnja diyaudio.rs Linux

Postupak vraćen prema nekadašnjem projektu, opisanom u [Mikoristovom blogu](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) i na [forumu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/).

## Gotov ISO

[Zvanični sajt](https://linux.diyaudio.rs/) sadrži [uputstvo za instalaciju](https://linux.diyaudio.rs/instalacija/) i [preuzimanje](https://linux.diyaudio.rs/preuzimanje/).

Ako ne želiš samostalno da praviš ISO, [preuzmi diya.iso sa stalnog Google Drive linka](https://drive.google.com/file/d/14fCpKDDwaYW9FMTdBL4Veb6XSttrpHS-/view?usp=share_link). Autor zamenjuje verziju postojećeg fajla; link i naziv ostaju isti. Uporedi MD5 i SHA256 sa vrednostima objavljenim za tu konkretnu verziju.

```bash
md5sum diya.iso
sha256sum diya.iso
```

GitHub Releases služi za preuzimanje radnog snapshot-a i boot predloška, dok je Google Drive namenjen gotovom ISO-u.

## Status

R5.4, 23. decembar 2026: 1.625.030.656 bajta. Isti Liquorix 7.3.9-5 i XZ recept, dvojezični Live i instalater. Lokalni integritet proverili smo, a fizičku instalaciju autor je potvrdio.

Od fajlova iz izdanja r5.4 napravili smo ISO iz čistog klona 24. decembra 2026. U QEMU-u je stigao do Xfce-a i preko BIOS-a i preko UEFI-ja, bez mreže. Sadržaj svih redovnih fajlova u SquashFS-u poklapa se sa masterom. Razlikuju se vremena izmene 12 direktorijuma. Za proveru gotovog ISO-a sa Drive-a koristi njegov SHA256. Lokalni build ima drugu sumu. [Rezultati i ograničenja](R5.4.md).

## Kako se koristi nakon objavljivanja release-a

Na Debian/MX sistemu potrebni su Git, curl, Python 3, GNU tar, zstd, squashfs-tools, xorriso, sudo, QEMU i opcioni OVMF za UEFI. Pre instalacije zavisnosti proveriti pakete svoje distribucije. Potrebno je više slobodnog prostora od veličine samog završnog ISO-a; planirati najmanje 20 GB za preuzete arhive, raspakovani sistem i privremene provere.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh r5.4
./build.sh
./test_qemu.sh bios
./test_qemu.sh uefi
```

`setup_root.sh` bez argumenta čita poslednji objavljeni stabilni GitHub Release. Sa argumentom bira precizan tag. Za R5.4 pokreni `./setup_root.sh r5.4`. Draft release nije dostupan neautentifikovanom automatskom preuzimanju. Preuzima dva fajla, proverava SHA256 prema manifestu koji je deo Git repozitorijuma i obnavlja `root-mx25/` uz očuvanje numeričkog vlasništva, dozvola, ACL i xattr metapodataka. Ako nedostaje manifest za tag, prekida rad. Nijedan postojeći rootfs ne prepisuje.

`build.sh` proverava uparenost kernela i Live predloška, pakuje rootfs u SquashFS i preuzima postojeću BIOS/UEFI strukturu iz boot predloška. Izlaz je `output/diya.iso`, uz SHA256 i MD5. Ne menja instalirani sistem niti boot predložak.

`test_qemu.sh` otvara ISO bez povezivanja fizičkog diska. Podrazumevani je NAT; opcija `--offline` isključuje mrežu. Ovo nije zamena za punu instalacionu matricu ili proveru na stvarnom hardveru.

## Stalni format

- Snapshot: `diya-root-mx25.tar.zst`, arhiva sadržaja rootfs-a (bez dodatnog spoljnog direktorijuma).
- Boot predložak: `diya-boot-template.iso`, mali ISO izveden iz potvrđene slike, sa očuvanom BIOS/UEFI strukturom, kompletnim boot fajlovima i privremenim linuxfs koji se zamenjuje tokom builda.
- Manifest: `manifests/TAG.sha256`, objavljuje se tek uz provereni release. Mora imati odvojene SHA256 zapise sa tačnim nazivima oba fajla.
- ISO: SquashFS sa XZ, blok 1 MiB, rečnik 1 MiB, x86 BCJ. Maksimalna veličina 2039099392 bajta. Kompresija distribucije ostaje ista.
- Rootfs za prenos se pakuje Zstandard-om kao i ranije. GitHub zahteva da pojedinačni release asset bude manji od 2 GiB. Tačan nivo Zstandard kompresije bira se merenjem na odobrenoj kopiji, bez gubitka metapodataka. Ako jedan fajl ne stane, potreban je posebno testiran format delova; sadašnji pokretač očekuje jedan snapshot.

## Validacija pre prvog javnog release-a

1. Potvrditi lokalni master i veličinu ISO-a.
2. Napraviti javni rootfs i boot predložak iz iste potvrđene slike. Ne prenositi privatne korisničke konfiguracije, pristupne podatke niti komponente čija redistribucija nije dozvoljena.
3. Sačuvati i verifikovati prava, veze, ACL, xattr i SHA256. Proveriti da se rootfs obnavlja potpuno u novom direktorijumu.
4. Izgraditi ISO iz čistog checkout-a i ponoviti Live i instalacione testove za BIOS i UEFI. Proveriti stvarni hardver odvojeno. Nije obećana identičnost ISO-a bit za bit.
5. Tek posle ovoga objaviti release i njegov manifest. Stari privatni master i bekap ostaju lokalni.
