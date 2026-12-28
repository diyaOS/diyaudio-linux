**SRP · Srpski** | [ENG · English](KORISCENJE.en.md)

# Kako se koristi diyaudio.rs Linux R5.6

[Od fleša do prvog albuma, sa slikama](USB.md) · [Zašto Linux, Dell, daemon i rad sa AI](ISTORIJAT.md)

[APlayer, USB DAC i izbor albuma](APLAYER.md) · [Telefon kao daljinski](APLAYER.md#telefon-kao-daljinski) · [mconnect](APLAYER.md#mconnect)

Ne treba posle svake instalacije ponavljati isti posao. Sistem je spreman za muziku, video, internet i običan rad. Chrome, Viber i kancelarijski paket ne trebaju baš svakom čoveku. Zato ih ne nosimo na svakom USB-u.

## Prvo pokretanje

Na prvom ekranu izaberite Srpski (latinica) ili English (USA), koji je podrazumevan. Na drugom ekranu birate pokretanje sistema, proveru medija ili rezervnu grafiku. U Live režimu proverite da li rade slika, zvuk, mreža i DAC. Za instalaciju na disk otvorite ikonu Instalacija. Pre toga napravite bekap podataka. [Instalacija](USB.md) · [Beleške o izdanju](R5.6.md).

## Šta već imate

- [Dodaj disk sa muzikom](APLAYER.md#dodaj-disk-sa-muzikom) je u grupi **Multimedija**. Album Player vidi više diskova kroz jednu putanju.

- GNOME Web (Epiphany): podrazumevani veb pregledač. Instaliran je i na USB-u. Bez interneta može otvoriti lokalne HTML fajlove, ali ne i udaljene sajtove.
- Strawberry Music Player, Album Player, VLC i postojeći audio izlazi: puštanje muzike i filmova. Proverite izabrani audio uređaj i jačinu zvuka pre reprodukcije.
- Thunar: rad sa fajlovima, pregled sličica slika i videa. Ristretto otvara slike, Mousepad tekst. Otvorite ličnu fasciklu, a za radne projekte koristite plavu fasciklu Projekti.
- FileZilla, qBittorrent, Flameshot i ostali instalirani alati nalaze se u odgovarajućim kategorijama menija Programi.

## Dodatni programi, bez konzole

Ikonice su već u meniju **Programi**, gore levo. Otvorite stavku i pogledajte šta nudi. Preuzimanje kreće tek kad potvrdite **Instaliraj**. Za to treba internet. Ako odustanete, ništa se ne instalira. Klik na sliku u vodiču otvara veću sliku.

| Gde kliknuti | Šta dobijate |
|---|---|
| Programi > Mreža > Izaberi veb pregledač… | Web (Epiphany), Firefox ESR ili Google Chrome |
| Programi > Mreža > Viber | Viber za poruke i pozive |
| Mreža > WhatsApp Web | Prečica do razgovora u pregledaču |
| Programi > Grafika > GIMP | Obrada fotografija i slika |
| Programi > Multimedija > MKVToolNix GUI | MKV remux, staze, titlovi i komandni alati |
| Programi > Multimedija > TIDAL Hi-Fi | Nezvanični klijent za TIDAL |
| Programi > Multimedija > fooyin | Plejer za lokalnu kolekciju muzike |
| Programi > Multimedija > Spotify | Spotify plejer za Linux |
| Programi > Multimedija > JRiver Media Center 36 | Biblioteka i plejer za muziku i filmove |
| Programi > Kancelarija > Instaliraj LibreOffice… | Standardni MX LibreOffice paket sa Javom |

### Chrome ili Firefox?

**Veb pregledač** pri vrhu menija otvara pregledač koji već koristite. Za izbor drugog otvorite **Mreža**.

![U meniju Mreža označena je stavka Izaberi veb pregledač. Viber je pri dnu istog menija.](../screenshots/apps/sr/meni-pregledac.webp)

1. Povežite računar na internet.
2. Otvorite Programi > Mreža > Izaberi veb pregledač…
3. Kliknite Google Chrome (instaliraj) ili Firefox ESR (instaliraj). Ako već imate odgovarajući pregledač, neće ga ponovo preuzimati.
4. Na pitanje o instalaciji kliknite Instaliraj. Ako se zatraži administratorska lozinka, unesite je lokalno. Sačekajte završetak.
5. Izabrani pregledač se otvara i postaje podrazumevan za veb veze i lokalne HTML fajlove. Ako se predomislite, ponovo otvorite isti izbor i kliknite Web ili neki drugi već instaliran pregledač. Za druge instalirane pregledače koristite Xfce podešavanja.

![Ugrađeni Web i izbor Firefox ESR ili Google Chrome za instalaciju](../screenshots/apps/sr/pregledac.webp)

| Google Chrome | Firefox ESR |
|---|---|
| ![Instaliraj Google Chrome? Dugmad Otkaži i Instaliraj.](../screenshots/apps/sr/potvrda-chrome.webp) | ![Instaliraj Firefox ESR? Dugmad Otkaži i Instaliraj.](../screenshots/apps/sr/potvrda-firefox.webp) |

Ako se kraj prozora ne vidi na užem ekranu, držite **Alt** i levim tasterom miša prevucite prozor ulevo.

Promena podrazumevanog pregledača ne briše prethodni pregledač. Web je već tu; ne morate instalirati ništa da biste ga koristili.

Chrome koristi uravnoteženi režim štednje memorije. Kad se vratite na dugo neaktivnu karticu, stranica može ponovo da se učita. U Chromeu su ograničene ugrađene generativne funkcije. U Firefoxu ESR su isključene ugrađene AI funkcije, uključujući prevod stranica. Ova podešavanja važe od prvog pokretanja pregledača instaliranih iz menija.

### Viber, GIMP, MKVToolNix i LibreOffice

Kad upravljač paketima već radi, sačekajte da završi pre nego što otvorite sledeći instalater.

#### Programi → Mreža → Viber

Viber nije na donjem panelu. Na prvom pokretanju njegova namenska skripta preuzima tačno proverenu verziju DEB paketa i raspakuje fajlove u `/opt/viber`, uz postojeće postavke pokretanja. Ne instalira se klasičnom apt komandom. Ako proizvođač zameni paket i kontrolna suma više ne odgovara, skripta neće instalirati novi paket dok ne bude verifikovan. Ne brišite proveru.

| Meni | Potvrda |
|---|---|
| ![Programi → Mreža → Viber](../screenshots/apps/sr/meni-viber.webp) | ![Instaliraj Viber?](../screenshots/apps/sr/potvrda-viber.webp) |

#### Programi → Kancelarija → Instaliraj LibreOffice…

LibreOffice se instalira istim izborom paketa koji nudi MX. Dobijate Writer, Calc i Impress, sa potrebnom Javom. Ne morate posebno birati Java paket. To je veće preuzimanje nego za manje programe. Ne mešajte ga sa drugim izdanjima kancelarijskih paketa iz nepovezanih repozitorijuma.

| Meni | Potvrda |
|---|---|
| ![Programi → Kancelarija → Instaliraj LibreOffice…](../screenshots/apps/sr/meni-office.webp) | ![Instaliraj LibreOffice?](../screenshots/apps/sr/potvrda-office.webp) |

#### Programi → Grafika → GIMP

GIMP se preuzima iz podešenih repozitorijuma. Sledeći put klik na GIMP otvara program za obradu slika.

| Meni | Potvrda |
|---|---|
| ![Programi → Grafika → GIMP](../screenshots/apps/sr/meni-gimp.webp) | ![Instaliraj GIMP?](../screenshots/apps/sr/potvrda-gimp.webp) |

#### Programi → Multimedija → MKVToolNix GUI

MKVToolNix GUI se instalira iz podešenih repozitorijuma zajedno sa alatima `mkvmerge`, `mkvinfo`, `mkvextract` i `mkvpropedit`. To je za rad sa titlovima i stazama. Za gledanje filma već imate VLC.

| Meni | Potvrda |
|---|---|
| ![Programi → Multimedija → MKVToolNix GUI](../screenshots/apps/sr/meni-mkv.webp) | ![Instaliraj MKVToolNix GUI?](../screenshots/apps/sr/potvrda-mkv.webp) |

Po uspešnoj instalaciji iz menija pokrećete normalne programe. Za GIMP, MKVToolNix i LibreOffice privremene ikonice za instalaciju zamenjuju se standardnim prečicama iz paketa.

### TIDAL Hi-Fi i fooyin

U meniju **Programi → Multimedija** nalaze se **TIDAL Hi-Fi** (nezvanični klijent za TIDAL) i **fooyin** (plejer po uzoru na foobar2000, sa bibliotekom, listama, gapless reprodukcijom i prilagodljivim rasporedom). Prvi klik preuzima i instalira program preko interneta. Sledeći ga otvara. TIDAL zahteva odgovarajući nalog. Za fooyin pogledajte [stvarne snimke interfejsa](https://fooyin.org/screenshots). Muziku možete slati i sa telefona preko [mconnecta i AP Renderera](APLAYER.md#mconnect).

### Spotify i JRiver Media Center 36

Otvori **Programi → Multimedija** i izaberi **Spotify** ili **JRiver Media Center 36**. U ISO-u su samo pokretači. Ako klikneš na **Odustani**, ništa se ne preuzima.

Klikni na **Instaliraj**. Otvoriće se terminal. Kad zatraži administratorsku lozinku, ukucaj je i pritisni Enter. Dok kucaš, na ekranu se ništa ne vidi. Sistem preuzima odabrani paket sa sajta proizvođača, proverava ga i dodaje potrebne biblioteke. Kad završi, program se otvara. Sledeći put klikneš na istu ikonicu.

U [Spotify](https://www.spotify.com/download/linux/) se prijavi svojim nalogom. Za [JRiver](https://jriver.com/purchase.html) možeš da koristiš probni period. Za nastavak rada treba ti licenca za MC36 za Linux ili Master License za MC36. Ako si kupio samo Windows verziju, proveri mogućnost prelaska na Master pre kupovine.

Ako preuzimanje stane ili provera paketa ne prođe, sačuvaj poruku iz terminala. Proveri vezu i pokušaj ponovo. Ako je proizvođač promenio paket, prijavi na forumu koji si program izabrao i datum ISO-a.

### WhatsApp Web

Otvori **Mreža** i klikni na **WhatsApp Web**. Prečica je u istoj grupi kao Viber. U podrazumevanom pregledaču otvara se [web.whatsapp.com](https://web.whatsapp.com/). Nema dodatne instalacije.

Na telefonu otvori WhatsApp. Na Androidu dodirni tri tačke, a na iPhone-u otvori podešavanja. Izaberi **Povezani uređaji → Poveži uređaj** i telefonom očitaj QR kod sa ekrana računara. Ako je računar već povezan, odmah ćeš videti razgovore.

Na tuđem računaru se posle korišćenja odjavi. Vezu možeš da prekineš i sa telefona u odeljku **Povezani uređaji**. [Uputstvo za povezivanje](https://faq.whatsapp.com/1317564962315842/)

## Koliko prostora i šta se čuva?

ISO od 1,37 GiB je samo komprimovana slika sistema. To nije veličina raspakovanog sistema na disku. Na instaliranom računaru u Thunaru pogledajte slobodan prostor na sistemskom disku. Ostavite nekoliko GiB rezerve, naročito za LibreOffice, Chrome, ažuriranja i privremene fajlove. Tačna potrebna količina zavisi od verzija i zavisnosti paketa.

U običnom Live režimu bez persistence instalirate u privremeni prostor, koji je ograničen memorijom. Veliki paket može da ne stane iako imate veliki USB. Posle restarta izmene nestaju. Ako koristite pravilno podešen persistence, mogu se sačuvati u njegovom slobodnom prostoru. Za trajno korišćenje i veće pakete preporuka je instalacija sistema na disk, a zatim doinstaliranje. Na disku dodatni programi i podešavanja ostaju posle restarta.

Ako instalacija ne uspe, proverite mrežu, slobodan prostor i da li je otvoren drugi upravljač paketima. Sačekajte da se završi, pa pokušajte ponovo. Ne preskačite provere paketa i ne menjajte repozitorijume napamet.

## Jezik i održavanje

Srpski GUI koristi latinicu; gde nema odgovarajućeg prevoda sistem koristi dostupni latinični prevod ili engleski. Chrome i Firefox ESR koriste engleski umesto ćiriličnog interfejsa. qBittorrent koristi hrvatski gde je potrebno, Strawberry engleski. Bash i tekstualne konzole ostaju na američkom engleskom; meniji terminala prate grafički jezik.

Ostale Debian/MX programe možete dodati kroz postojeći MX Package Installer kad vam zatrebaju. Ne morate instalirati sve što postoji u repozitorijumu. Pre većih nadogradnji ili promena sistema napravite bekap. Ikona Instalacija ostaje i posle instalacije radi MX Snapshot postupka; kome ne treba može sam da je obriše. MX Snapshot nije zamena za odvojenu kopiju ličnih podataka.

## Ručno pokretanje iz terminala

U Xfce-u otvorite terminal kao običan korisnik. Izaberite jednu komandu iz tabele i potvrdite instalaciju u prozoru. Ne dodajte `sudo`. Isti dijalog se otvara i iz menija Programi. Ako sistem zatraži lozinku, unesite je u tom prozoru.

| Program | Komanda |
|---|---|
| Web, Firefox ESR, Google Chrome | `/usr/local/bin/diya-app browser` |
| Viber | `/usr/local/bin/viber.sh` |
| LibreOffice | `/usr/local/bin/diya-app office` |
| GIMP | `/usr/local/bin/diya-app gimp` |
| MKVToolNix | `/usr/local/bin/diya-app mkv` |
| TIDAL Hi-Fi | `/usr/local/bin/diya-media-install tidal-hifi` |
| fooyin | `/usr/local/bin/diya-media-install fooyin` |
| Spotify | `/usr/local/bin/diya-player spotify` |
| JRiver Media Center 36 | `/usr/local/bin/diya-player jriver` |
| WhatsApp Web | `/usr/bin/xdg-open https://web.whatsapp.com/` |

Web je već tu. U prozoru za izbor pregledača kliknite na Firefox ESR ili Google Chrome i potvrdite dugmetom Instaliraj. U istom prozoru možete ponovo da izaberete Web. Za pokretanje Vibera koristite `viber.sh`. Komanda `viber` služi za rezervnu kopiju i vraćanje podataka. Za LibreOffice sačekajte da MX završi instalaciju Jave i paketa, pa iz Kancelarije otvorite Writer, Calc ili Impress.

[Instalacija sistema i programa](https://linux.diyaudio.rs/instalacija/#dodatni-programi) · [Pravljenje ISO-a i proba u QEMU-u](BUILD.md)
