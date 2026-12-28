**SRP · Srpski** | [ENG · English](APLAYER.en.md)

# APlayer, USB DAC i izbor albuma · R5.6

[Izbor DAC-a](#usb-dac) · [Muzika sa diska](#muzika-sa-diska) · [Dodaj disk sa muzikom](#dodaj-disk-sa-muzikom) · [Telefon kao daljinski](#telefon-kao-daljinski) · [mconnect](#mconnect)

**Programi → Multimedija → AP Web GUI** otvara plejer u pregledaču. Isto dobijate ako na tom računaru u adresnu traku upišete `http://localhost:7778/d`. Servis se pokreće sa sistemom. Za ovo vam je dovoljan ugrađeni Web.

![Programi → Multimedija → AP Web GUI](../screenshots/ap/sr/meni-web.webp)

U istom meniju su još dve slične ikonice. **APlayer** otvara zaseban grafički program. **AP Renderer** služi kad muziku šaljete preko UPnP-a, recimo iz mconnecta. Za album sa diska ostanite u **AP Web GUI**.

![Album Player u pregledaču, gore desno su zupčanici i fascikla.](../screenshots/ap/sr/pocetak.webp)

Gore desno su zupčanici za podešavanja i fascikla za muziku. Kliknite na sliku u vodiču da je uvećate.

## USB DAC

Povežite DAC i uključite ga. Pre prve probe smanjite glasnoću na pojačalu. Otvorite **zupčanike → Card**. Ako je izlaz već dobar i svira, pređite na [izbor albuma](#muzika-sa-diska).

1. U okviru **Available cards** skrolujte dok ne nađete naziv svog DAC-a ili USB interfejsa. Kod mene je to Amanero Combo384. Na slici je virtuelni **QEMU USB Audio**.
2. Prepišite broj sa početka odgovarajućeg reda u **Select card**. Broj čitate ovde. U ovoj probi Linux ga je prijavio kao karticu 1, a red `Audio,DEV=0` u plejeru ima broj **2**. Vaš spisak može da izgleda drugačije.
3. Kliknite **Apply** i sačekajte nekoliko sekundi. Gore u okviru `/etc/asound.conf` proverite izlaz. Polje **Select card** se posle upisa isprazni.

| Pre klika na Apply | Posle klika na Apply |
|---|---|
| ![QEMU USB Audio je ovde pod brojem 2. Isti broj je u polju Select card.](../screenshots/ap/sr/kartica.webp) | ![Sačuvan izlaz card Audio, prazno polje Select card.](../screenshots/ap/sr/sacuvana.webp) |

## Dodaj disk sa muzikom

Na jednom disku je džez, na drugom klasika. Album Player ima jedno polje za putanju. U R5.6 od 29. decembra 2026. već imaš program koji obe fascikle pokaže plejeru na jednom mestu. Muzika ostaje gde je i bila.

1. Otvori **Programi → Multimedija → Dodaj disk sa muzikom**. Klikni **Dodaj fasciklu**, izaberi fasciklu sa albumima i klikni **Dodaj**.
2. Ponovi za drugi disk. Ako ga ne vidiš, klikni **Diskovi**, izaberi disk pa **Otvori**. Izaberi fasciklu i klikni **Dodaj**. Kad piše **Dostupno 2/2**, obe su tu.
3. Klikni **Kopiraj i otvori AP**. U plejeru klikni na zupčanike gore desno pa na **General**. Klikni u polje **Root folder**, pritisni `Ctrl+A` pa `Ctrl+V` i klikni **Apply**.
4. Zatvori podešavanja i klikni na ikonicu fascikle gore desno. U **Music Library** otvori album sa bilo kog diska i klikni **▶**.

![Prvi disk i Drugi disk na spisku. Dugme Kopiraj i otvori AP je dole desno.](../screenshots/ap/sr/diya-muzika.webp)

R5.6 u Live režimu. Na slici su dve probne fascikle. Putanja kod tebe može da bude drugačija. Dugme „Kopiraj i otvori AP“ kopira baš tvoju.

**Treći disk?** Dodaj još jednu fasciklu. Putanja u plejeru ostaje ista. Klik na **Ukloni** skida fasciklu sa spiska. Fajlovi na disku ostaju gde su bili.

**Ako fali neki album**, otvori disk u Thunaru pa u programu klikni **Osveži**. Ako AP još prikazuje stari spisak, zatvori i ponovo otvori biblioteku. Po potrebi ponovo pokreni plejer.

## Muzika sa diska

Ako si već kliknuo **Apply** po gornjem uputstvu, preskoči unos putanje u ovom odeljku.

Otvorite u Thunaru fasciklu u kojoj držite albume. Pritisnite `Ctrl` + `L` pa `Ctrl` + `C` da kopirate putanju. Ako je muzika na drugom disku, prvo ga otvorite u Thunaru.

U plejeru otvorite **General → Root folder** i nalepite putanju. Na drugom disku putanja će se razlikovati od one na slici. **Cover folders** je za omote. Ostavite **Select card** prazno i ponovo kliknite **Apply**. Izbor kartice i fascikla čuvaju se odvojeno. Zatim kliknite **Close** ako je prozor još otvoren.

![Root folder za albume u fascikli Muzika](../screenshots/ap/sr/folder.webp)

Kliknite na **fasciklu** gore desno. U **Music Library** klik na ime otvara fasciklu. Ako vidite spisak od `bin` do `var`, kao kod mene na prvoj probi, otvorite **home**, izaberite svoj korisnički direktorijum, pa fasciklu sa muzikom.

![Uz ime albuma stoje plus za dodavanje i trougao za reprodukciju.](../screenshots/ap/sr/album.webp)

**▶** desno od albuma pušta prvu pesmu. **+** dodaje album na spisak. Za određenu pesmu kliknite njen naziv u listi. Naslov putanje gore vraća vas u prethodnu fasciklu.

![Prva od dve probne FLAC numere je aktivna.](../screenshots/ap/sr/pesma.webp)

Da proverite šta svira, otvorite **Settings → Status** i pogledajte **Playing file**.

**Disketa** čuva listu pesama. U **Save playlist** upišite naziv i kliknite **Save**. Za povratak kliknite na natpis **Music Library** da pređete na **Playlists**. U Live sesiji bez trajnog čuvanja podešavanja i liste nestaju posle restarta.

## Telefon kao daljinski

Kad sednem da slušam muziku, poslednje što mi treba je upaljen monitor. Na desktopu pogledajte **Conky**, gore desno. U redu **Lokalna Ip** na ovoj slici piše `192.168.50.15`. Red **Javna Ip** preskočite.

![Lokalna adresa virtuelnog računara je 192.168.50.15](../screenshots/ap/sr/conky-ip.webp)

Telefon povežite na kućni Wi-Fi. Računar može da bude na kablu, samo da se međusobno vide na istoj mreži. U pregledaču na telefonu otvorite adresu iz primera sa svojom lokalnom IP adresom.

`http://192.168.50.15:7778/d`

Zamenite samo **192.168.50.15** adresom iz svog Conkyja. Na telefonu bi `localhost` značio sam telefon. Sačuvajte stranicu u obeleživačima.

Sa telefona birate album, menjate pesmu i pauzirate. Muziku i dalje pušta računar preko DAC-a. Monitor slobodno ugasite. Računar mora da ostane budan, a plejer pokrenut. Ako sutra obeleživač ne radi, proverite da li je ruter dodelio drugu adresu. Ako piše **N/A** uz lokalnu adresu, prvo proverite mrežnu vezu.

## mconnect

Kad je FLAC na telefonu ili slušam muziku sa servisa, koristim mconnect. U meniju otvorite **Programi → Multimedija → AP Renderer**. Podešavanja možete da otvorite i na računaru preko `http://localhost:7779/`.

![Programi → Multimedija → AP Renderer](../screenshots/ap/sr/meni-ap.webp)

Na kartici **Card** proverite DAC. Ako je već izabran, ostavite ga. Inače unesite broj iz spiska **Available cards** u **Select card** i kliknite **Apply**. Dugme **Exit Renderer** gasi renderer. Ako samo hoćete da sklonite podešavanja, zatvorite karticu pregledača.[^1]

Na slici sa mog računara iz 2025. Amanero je imao broj **0**. U probi sa R5.4 virtuelni USB izlaz ima broj **2**. Zato prvo pročitajte ime uređaja.

| Amanero na forumu, 21. 10. 2025. | Virtuelni izlaz, R5.4 |
|---|---|
| ![0 · Amanero,DEV=0 · Combo384 Amanero](../screenshots/ap/amanero-2025.webp) | ![AP Renderer sa izabranim brojem 2 u QEMU-u](../screenshots/ap/sr/r-izbor.webp) |

**mconnect Player** za [Android](https://play.google.com/store/apps/details?id=com.conversdigitalpaid) i [iPhone](https://apps.apple.com/us/app/mconnect-player/id503760460) ima dva važna izbora.

1. Na telefonu povezanom na istu mrežu otvorite **mconnect Player**.
2. U **Play to → UPnP Devices** izaberite **APlayer Media Renderer** ili ime koje ste dali svom rendereru. Tako birate gde će da svira.
3. U **Browser** birate odakle ide muzika. Otvorite lokalne fajlove telefona, ili izaberite **TIDAL** ili **Qobuz** ako ih vaša verzija nudi. Za servis se prijavite na svoj nalog. Pustite jednu pesmu.[^2]

Ako zvuk ostane na telefonu, vratite se na **Play to**. Ako renderera nema na spisku, proverite mrežu i da li servis radi. Ako se vidi, a nema tona, prvo zaustavite druge plejere koji koriste isti DAC.

## Šta je provereno

Na dva Live sistema u QEMU-u preko izdvojene mreže probali smo izbor virtuelnog USB izlaza i upravljanje iz drugog pregledača. Na prvom računaru je u polju **Playing file** posle promene sa drugog računara pisalo `02.flac`. Ako prvi prozor i dalje pokazuje prethodnu pesmu, osvežite stranicu. Oba probna FLAC fajla sadržala su tišinu, 48 kHz, 16 bita. Fizički DAC, telefon i prijavljivanje na muzičke servise nismo proveravali u ovoj probi. Uputstvo za mconnect potiče iz iskustva sa foruma.

[APlayer, USB DAC i izbor albuma](https://linux.diyaudio.rs/zvuk/#aplayer) · [Programi na klik, sa slikama](KORISCENJE.md#dodatni-programi-bez-konzole) · [Bit-perfect i merenja](BIT-PERFECT.md)

[^1]: [Mikorist #752 · 21. 10. 2025.](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/35/#comment-470806) · [Uputstvo autora za Album Player](https://albumplayer.ru/linux/guide_en.txt)

[^2]: [Mikorist #4 · 30. 3. 2023.](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/#comment-441219) · [Mikorist #503 · 6. 4. 2023.](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/23/#comment-441655) · [mconnect na telefonu, primer menija (PDF)](https://silentangel.com/files/Interim-Tidal-Support-for-SilentAngel.pdf#page=6)
