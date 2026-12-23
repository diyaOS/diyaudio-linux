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

Gotov ISO v2.0 (R5.1) od 22.12.2026. je na stalnom Drive linku. Veličina i kontrolne sume su u [README-u](../README.md). Ispravljen je MX Live USB Maker; QEMU probe BIOS/UEFI, kompletan virtuelni USB upis i podizanje sa napravljenog USB-a u oba režima prošli su. Dve starije fizičke probe pripadaju R5. R5.1 je instaliran na referentnom Dellu, gde je 23.12.2026. izvedena [PCM/USB proba](BIT-PERFECT.md). To ne potvrđuje kompatibilnost ostalih računara. Provera kompletnog postupka posle rekonstrukcije R5.1 i dalje je otvorena. Snapshot i boot predložak za stariji tag `r5-inter` preneti su u draft; izgradnja iz čistog checkout-a i QEMU Live probe prošle su 22.12.2026. R5.1 snapshot, boot predložak i SHA256 manifest su u zasebnom draftu `r5.1`, a GitHub asset digestovi odgovaraju lokalnim fajlovima. Rekonstrukcija R5.1 još nije potvrđena. Draft nije javno izdanje.

## Kako se koristi nakon objavljivanja release-a

Na Debian/MX sistemu potrebni su Git, curl, Python 3, GNU tar, zstd, squashfs-tools, xorriso, sudo, QEMU i opcioni OVMF za UEFI. Pre instalacije zavisnosti proveriti pakete svoje distribucije. Potrebno je više slobodnog prostora od veličine samog završnog ISO-a; planirati najmanje 20 GB za preuzete arhive, raspakovani sistem i privremene provere.

```bash
git clone https://github.com/diyaOS/diyaudio-linux.git
cd diyaudio-linux
./setup_root.sh
./build.sh
./test_qemu.sh bios
./test_qemu.sh uefi
```

`setup_root.sh` bez argumenta čita poslednji objavljeni stabilni GitHub Release. Sa argumentom bira precizan tag. Kada odgovarajući release i manifest budu objavljeni, može se izabrati i eksplicitno komandom `./setup_root.sh TAG`, gde je TAG oznaka tog izdanja. Draft release nije dostupan neautentifikovanom automatskom preuzimanju. Preuzima dva fajla, proverava SHA256 prema manifestu koji je deo Git repozitorijuma i obnavlja `root-mx25/` uz očuvanje numeričkog vlasništva, dozvola, ACL i xattr metapodataka. Ako nedostaje manifest za tag, prekida rad. Nijedan postojeći rootfs ne prepisuje.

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
