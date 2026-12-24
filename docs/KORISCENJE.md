**SRP · Srpski** | [ENG · English](KORISCENJE.en.md)

# Kako se koristi diyaudio.rs Linux R5.4

[Od fleša do prvog albuma, sa slikama](USB.md) · [Zašto Linux, Dell, daemon i rad sa AI](ISTORIJAT.md)

Ne treba posle svake instalacije ponavljati isti posao. Sistem je spreman za muziku, video, internet i običan rad. Chrome, Viber i kancelarijski paket ne trebaju baš svakom čoveku. Zato ih ne nosimo na svakom USB-u.

## Prvo pokretanje

Na prvom ekranu izaberite Srpski (latinica) ili English (USA), koji je podrazumevan. Na drugom ekranu birate pokretanje sistema, proveru medija ili rezervnu grafiku. U Live režimu proverite da li rade slika, zvuk, mreža i DAC. Za instalaciju na disk otvorite ikonu Instalacija. Pre toga napravite bekap podataka. [Detalji instalacije i izdanja](R5.4.md).

## Šta već imate

- GNOME Web (Epiphany): podrazumevani veb pregledač. Instaliran je i na USB-u. Bez interneta može otvoriti lokalne HTML fajlove, ali ne i udaljene sajtove.
- Strawberry Music Player, Album Player, VLC i postojeći audio izlazi: puštanje muzike i filmova. Proverite izabrani audio uređaj i jačinu zvuka pre reprodukcije.
- Thunar: rad sa fajlovima, pregled sličica slika i videa. Ristretto otvara slike, Mousepad tekst. Otvorite ličnu fasciklu, a za radne projekte koristite plavu fasciklu Projekti.
- FileZilla, qBittorrent, Flameshot i ostali instalirani alati nalaze se u odgovarajućim kategorijama menija Programi.

## Dodatni programi, bez konzole

| Gde kliknuti | Šta dobijate |
|---|---|
| Programi > Mreža > Izaberi veb pregledač… | Web (Epiphany), Firefox ESR ili Google Chrome |
| Programi > Mreža > Viber | Viber za poruke i pozive |
| Programi > Grafika > GIMP | Obrada fotografija i slika |
| Programi > Multimedija > MKVToolNix GUI | MKV remux, staze, titlovi i komandni alati |
| Programi > Kancelarija > Instaliraj LibreOffice… | Standardni MX LibreOffice paket sa Javom |

### Chrome ili Firefox?

1. Povežite računar na internet.
2. Otvorite Programi > Mreža > Izaberi veb pregledač…
3. Kliknite Google Chrome (instaliraj) ili Firefox ESR (instaliraj). Ako već imate odgovarajući pregledač, neće ga ponovo preuzimati.
4. Na pitanje o instalaciji kliknite Instaliraj. Ako se zatraži administratorska lozinka, unesite je lokalno. Sačekajte završetak.
5. Izabrani pregledač se otvara i postaje podrazumevan za veb veze i lokalne HTML fajlove. Ako se predomislite, ponovo otvorite isti izbor i kliknite Web ili neki drugi već instaliran pregledač. Za druge instalirane pregledače koristite Xfce podešavanja.

Promena podrazumevanog pregledača ne briše prethodni pregledač. Web je već tu; ne morate instalirati ništa da biste ga koristili.

### Viber, GIMP, MKVToolNix i LibreOffice

Klik na ikonicu programa koji još nije instaliran otvara pitanje da li ga želite. Otkaži ne instalira ništa. Instaliraj preuzima potrebne fajlove. Nemojte istovremeno pokretati drugi upravljač paketima.

Viber nije na donjem panelu. Na prvom pokretanju njegova namenska skripta preuzima tačno proverenu verziju DEB paketa i raspakuje fajlove u /opt/viber, uz postojeće postavke pokretanja. Ne instalira se klasičnom apt komandom. Ako proizvođač zameni paket i kontrolna suma više ne odgovara, skripta neće instalirati novi paket dok ne bude verifikovan. Ne brišite proveru.

GIMP i MKVToolNix koriste podešene repozitorijume. MKVToolNix uključuje GUI, mkvmerge, mkvinfo, mkvextract i mkvpropedit. Za običnu reprodukciju MKV filma dovoljan je VLC; MKVToolNix služi uređivanju kontejnera, ne gledanju filma.

LibreOffice se instalira istim izborom paketa koji nudi MX. Dobijate Writer, Calc i Impress, sa potrebnom Javom. Ne morate posebno birati Java paket. To je veće preuzimanje nego za manje programe. Ne mešajte ga sa drugim izdanjima kancelarijskih paketa iz nepovezanih repozitorijuma.

Po uspešnoj instalaciji iz menija pokrećete normalne programe. Za GIMP, MKVToolNix i LibreOffice privremene ikonice za instalaciju zamenjuju se standardnim prečicama iz paketa.

## Koliko prostora i šta se čuva?

ISO od 1,51 GiB je samo komprimovana slika sistema. To nije veličina raspakovanog sistema na disku. Na instaliranom računaru u Thunaru pogledajte slobodan prostor na sistemskom disku. Ostavite nekoliko GiB rezerve, naročito za LibreOffice, Chrome, ažuriranja i privremene fajlove. Tačna potrebna količina zavisi od verzija i zavisnosti paketa.

U običnom Live režimu bez persistence instalirate u privremeni prostor, koji je ograničen memorijom. Veliki paket može da ne stane iako imate veliki USB. Posle restarta izmene nestaju. Ako koristite pravilno podešen persistence, mogu se sačuvati u njegovom slobodnom prostoru. Za trajno korišćenje i veće pakete preporuka je instalacija sistema na disk, a zatim doinstaliranje. Na disku dodatni programi i podešavanja ostaju posle restarta.

Ako instalacija ne uspe, proverite mrežu, slobodan prostor i da li je otvoren drugi upravljač paketima. Sačekajte da se završi, pa pokušajte ponovo. Ne preskačite provere paketa i ne menjajte repozitorijume napamet.

## Jezik i održavanje

Srpski GUI koristi latinicu; gde nema odgovarajućeg prevoda sistem koristi dostupni latinični prevod ili engleski. Chrome i Firefox ESR koriste engleski umesto ćiriličnog interfejsa. qBittorrent koristi hrvatski gde je potrebno, Strawberry engleski. Bash i tekstualne konzole ostaju na američkom engleskom; meniji terminala prate grafički jezik.

Ostale Debian/MX programe možete dodati kroz postojeći MX Package Installer kad vam zatrebaju. Ne morate instalirati sve što postoji u repozitorijumu. Pre većih nadogradnji ili promena sistema napravite bekap. Ikona Instalacija ostaje i posle instalacije radi MX Snapshot postupka; kome ne treba može sam da je obriše. MX Snapshot nije zamena za odvojenu kopiju ličnih podataka.

TIDAL nije deo R5.4. Dodatni plejer diyabar2026 je poseban budući projekat.

## Ručno pokretanje iz terminala

U Xfce-u otvorite terminal kao običan korisnik. Izaberite jednu komandu iz tabele i potvrdite instalaciju u prozoru. Ne dodajte `sudo`. Isti dijalog se otvara i iz menija Programi. Ako sistem zatraži lozinku, unesite je u tom prozoru.

| Program | Komanda |
|---|---|
| Web, Firefox ESR, Google Chrome | `/usr/local/bin/diya-app browser` |
| Viber | `/usr/local/bin/viber.sh` |
| LibreOffice | `/usr/local/bin/diya-app office` |
| GIMP | `/usr/local/bin/diya-app gimp` |
| MKVToolNix | `/usr/local/bin/diya-app mkv` |

Web je već tu. U prozoru za izbor pregledača kliknite na Firefox ESR ili Google Chrome i potvrdite dugmetom Instaliraj. U istom prozoru možete ponovo da izaberete Web. Za pokretanje Vibera koristite `viber.sh`. Komanda `viber` služi za rezervnu kopiju i vraćanje podataka. Za LibreOffice sačekajte da MX završi instalaciju Jave i paketa, pa iz Kancelarije otvorite Writer, Calc ili Impress.

[Instalacija sistema i programa](https://linux.diyaudio.rs/instalacija/#dodatni-programi) · [Pravljenje ISO-a i proba u QEMU-u](BUILD.md)
