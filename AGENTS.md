**SRP · Srpski**  |  [ENG · English](AGENTS.en.md)

# Pravila za rad na diyaudio.rs Linux

Autor: Mikorist. Distribucija je namenjena muzici i video reprodukciji, uz svakodnevno upotrebljiv desktop.

## Izgradnja i testovi

- Nastaviti od poslednje potvrđene baze, ne od fabričkog sistema. Izvorni ISO i instalirani sistem ne menjati tokom builda.
- Zadržati Debian/MX/antiX osnovu, pravila APT-a i poslednji kompatibilni Liquorix kernel. Kernel i Live initrd testirati kao uparenu celinu.
- Podrazumevani je američki engleski; ponuditi srpsku latinicu od prvog boot menija do instaliranog GUI-ja. Bash i TTY ostaju američki engleski. Ikonica instalatera ostaje i posle instalacije dok je korisnik sam ne obriše. Sačuvati sve boot opcije i funkcije.
- Čuvati namenski izgled, maskotu, fontove i čitljivost, uz postojeći Xfce desktop.
- Poboljšanja odziva, audio i video reprodukcije zasnivati na merenju i proveri stabilnosti. Ne proglašavati simulirane rezultate dokazom kompatibilnosti fizičkog hardvera.
- ISO pakuje SquashFS XZ, blok 1 MiB, rečnik 1 MiB, x86 BCJ. Veličina ne sme preći 2039099392 bajta.
- Snapshot za prenos ide u Release, uz SHA256 manifest, a ne među obične Git fajlove.
- Pre objavljivanja testirati podizanje, instalaciju, mrežu, aplikacije, audio i video. Razlikovati QEMU i pravi hardver. Kandidat nije potvrđeni release.
- Redovne nadogradnje i validaciju planirati na dva do tri meseca; izuzetke dokumentovati.

## Priprema izdanja

Uz izdanje priložiti jednu arhivu sistema, odgovarajući boot predložak i SHA256 manifest za oba fajla. Proveriti prava distribucije, vlasnike, dozvole i ostale metapodatke. Izostaviti privatne ključeve, lozinke, tokene, prijavljene profile, lične postavke i neobrađene dnevnike.

Dokumentaciju i rezultate proba ažurirati na srpskom i engleskom. Uz merenja i snimke navesti izdanje na kome su nastali. Ranije postupke jasno odvojiti od važećeg uputstva za izradu.
