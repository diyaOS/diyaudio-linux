**SRP · Srpski**  |  [ENG · English](BIT-PERFECT.en.md)

# Bit-perfect bez audiofilske magle

Mikorist, diyaudio.rs Linux | Merenja od 23. decembra 2026. · Poređenja dopunjena 24. decembra 2026.

Pustim FLAC. Na DAC-u piše 44,1 kHz. Smanjim malo ton u plejeru. I dalje piše 44,1 kHz.

Šta sam proverio pogledom na displej?

Da je ostalo 44,1 kHz.

Ako je plejer smanjio nivo množenjem PCM uzoraka, njihove vrednosti su se promenile. DAC sasvim uredno prikazuje frekvenciju uzorkovanja. Sve vreme sam od njega očekivao da mi odgovori na pitanje koje mu nisam ni postavio.

[Pavouk AD1865N-K, sastavljanje i literatura](DAC.md) · [Predlog sledeće probe](https://linux.diyaudio.rs/dac/#protokol)

## Šta je bit-perfect?

Kad dekodiram FLAC, dobijem niz brojeva za levi i desni kanal. Ako hoću da tvrdim da je reprodukcija bit-perfect do ulaza u DAC, treba da proverim da li su tamo stigle iste vrednosti, istim redosledom, u odgovarajućim kanalima i pri istoj frekvenciji uzorkovanja. Poredim dekodirani PCM sa primljenim PCM-om. Uzorak može da bude spakovan u širu reč i da zadrži istu vrednost.

To može da se proveri poređenjem uzoraka ili namenskim bit-testom koji prijemnik ume da prepozna. RME u uputstvu za ADI-2 DAC opisuje jedan takav postupak [1]. To važi za ispitanu putanju, format i podešavanja.

**Na Dellu OptiPlex 3050 Micro sa Amanerom Combo384 merili smo kako računar stiže da isporuči podatke dok svira muzika. Za potvrdu bit-perfect reprodukcije na prijemniku nedostaje nam zaseban test uzoraka.**

Hoćete da uključite ekvilajzer, korigujete sobu ili smanjite ton iz fotelje? Naravno. Jedino bih voleo da znam gde je u lancu to urađeno. Kad oborim nivo na analognom pretpojačalu, digitalni uzorci su odavno prošli kroz DAC.

## Koliko je 5 µs?

Pet mikrosekundi je **0,005 milisekundi**, odnosno 0,000005 sekundi. U jednu sekundu stane 200.000 takvih intervala.

Sedite dva metra od zvučnika. Zvuku do vas treba oko 5,8 milisekundi. Ako se pomerite oko **1,7 milimetara** prema zvučniku, direktan zvuk stići će otprilike tih pet mikrosekundi ranije. Računam sa 343 m/s u vazduhu na 20 °C [16]. Svetlost u vakuumu za isto vreme pređe skoro kilometar i po [17].

Otkud baš pet?

Dok je na Dellu svirala muzika, a u pozadini su radili i grafika, disk i mrežni test, pratili smo nit koja obrađuje prekide USB kontrolera (xHCI). Kernel je zabeležio kada je spremna za rad i kada je dobila procesor. Između ta dva zapisa izmerili smo čekanje.

**U 6.234 od ukupno 6.286 uparenih buđenja nit je čekala najviše 5 µs.** U preostala 52 slučaja čekala je duže. Najduže 23 µs. Kad ta vremena poređamo od najmanjeg do najvećeg, na mestu 6.224 stoji 5 µs. To je ovde P99, odnosno 99. percentil. Medijana je bila 1 µs.

Sad bih mogao da napišem da moj Linux ima latenciju od pet mikrosekundi. Podatak bih uzeo iz sopstvene tabele i opet bih vas slagao.

| Šta tačno traje | Vreme |
|---|---:|
| Čekanje xHCI niti pod teretom, P99 | 5 µs |
| Razmak dva uzastopna uzorka istog kanala na 44,1 kHz | 22,68 µs |
| Isti razmak na 48 kHz, koliko smo koristili | 20,83 µs |
| Isti razmak na 192 kHz, samo za poređenje | 5,21 µs |
| Jedan mikrookvir High Speed USB-a [8] | 125 µs |
| ALSA period od 512 frejmova na 48 kHz | 10,67 ms |
| PipeWire blok od 1.024 frejma na 48 kHz | 21,33 ms |

Trajanje jednog intervala u sekundama dobijate kad jedinicu podelite brojem uzoraka u sekundi. Na 48 kHz pet mikrosekundi zauzima otprilike četvrtinu tog vremena. Na 192 kHz skoro celo. Znači li to da će mi na 192 kHz ispasti uzorak?

Računar unapred pripremi čitave blokove. USB kontroler ima posla i dok nit čeka procesor. Zato se iz ova dva broja ne može izračunati koliko je uzoraka izgubljeno, koliko zvuk kasni od plejera do zvučnika ili koliko koleba takt DAC-a. Udaljenost od zvučnika služi samo da steknemo osećaj za vreme.

## Kako muzika stiže do DAC-a

```mermaid
flowchart TD
 A["Muzički fajl ili stream"] --> B["Plejer daje PCM uzorke"]
 B --> C["Direktan ALSA hw: izlaz"]
 B --> D["PipeWire po potrebi miksuje ili menja format"]
 D --> E["ALSA drajver"]
 C --> E
 E --> F["Baferi i USB audio zahtevi (URB)"]
 F --> G["USB xHCI host kontroler"]
 G --> H["Asinhroni USB prijemnik / DAC"]
 H --> I["Analogni izlaz"]
 H -. "Povratna informacija o brzini (feedback)" .-> F
 J["Takt konverzije uređaja"] --> H
```

Dve putanje su namerno dostupne. Album Player (APlayer i renderer 2.18) može da koristi direktan ALSA hardverski izlaz, mimo zajedničkog PipeWire miksera. PipeWire i WirePlumber služe za normalan desktop, izbor uređaja i više izvora zvuka. Po potrebi koriste konverziju, a ALSA plug sloj takođe može menjati format, frekvenciju i broj kanala [2, 3]. Direktni put ne garantuje da sam plejer nije promenio podatke.

[APlayer, USB DAC i izbor albuma](APLAYER.md) · [Telefon kao daljinski](APLAYER.md#telefon-kao-daljinski) · [mconnect](APLAYER.md#mconnect)

USB DAC nije zvučnik koji operativni sistem uključuje i isključuje za svaki pojedinačni uzorak. Kod asinhronog USB audio uređaja brzina uzorkovanja prati takt koji nije vezan za USB SOF takt [4]. Host predaje blokove podataka, a uz povratnu informaciju prilagođava njihovu isporuku. U konkretnom uređaju baferi i konverzioni takt razdvajaju isporuku od konverzije.

Ako muzika prekine čim počnem da kopiram fajlove, prvo bih pogledao bafer, greške i vreme koje su niti provele čekajući procesor. Ako sumnjam da je plejer nešto preračunao, proveriću uzorke. Za tvrdnju o šumu ili izobličenju na izlazu DAC-a moraću da se preselim na drugu stranu tog uređaja, sa odgovarajućim instrumentom. Tamo se ispituje i uticaj kolebanja takta konverzije na analogni signal [13].

## Windows, macOS ili Linux?

Windows, macOS i Linux mogu da isporuče iste uzorke. Windows ima, između ostalog, ekskluzivni režim WASAPI-ja [5], macOS Core Audio, Linux direktan pristup ALSA uređaju. U praksi me prvo zanima šta su uradili plejer, mikser i drajver. Ako isti DAC dobije iste uzorke bez prekida i pod istim uslovima konverzije, otkud bih iz imena operativnog sistema znao koji bolje svira?

Linux koristim od 2003. Dobar deo odgovora je navika. A kad me zanima zašto je nešto zastalo, mogu da otvorim izvorni kod drajvera, da snimim događaje u kernelu i pokažem drugome kako sam došao do rezultata. Otud Linux. U samoj distribuciji ima i programa zatvorenog koda.

Za slušanje bih rekao da mi se dopada kako ovaj računar radi sa mojim DAC-om. To sam mogao da napišem i pre merenja.

## Šta smo merili

Na Dellu je 23. decembra 2026. bio instaliran R5.1 sa lokalnim ispravkama za sledeću reviziju. Merili smo postojeći Liquorix 7.3.9-5-liquorix-amd64 bez rekompajliranja i bez promene audio parametara tokom merenja. Referenca je Dell OptiPlex 3050 Micro, Intel Core i5-7500T (4 jezgra), 16 GB RAM, Intel HD 630, NVMe i Amanero Combo384 (asinhroni USB Audio).

Muzika je išla iz Chromea kroz PipeWire i ALSA-u do Amanera. Stereo PCM na 48 kHz, Chrome F32LE, ALSA S32_LE. Snimili smo događaje u kernelu bez sadržaja muzike. Direktan APlayer izlaz, DSD i HDMI ostali su van ove probe.

U aktivnom toku ALSA period je iznosio 512 frejmova (10,667 ms), kapacitet bafera 32.768 frejmova (682,667 ms), a PipeWire quantum 1.024 frejma (21,333 ms). U 120 očitavanja tokom 60 sekundi prijavljeni ALSA delay kretao se od 2.157 do 3.199 frejmova, približno od 44,94 do 66,65 ms. Medijana je bila 56,26 ms. Svih 120 očitavanja pokazalo je RUNNING, sa istim vremenom pokretanja. Posmatrani PipeWire čvorovi nisu prijavili greške. Kapacitet bafera, prijavljeni ALSA delay i ukupno kašnjenje od aplikacije do analognog izlaza tri su različite veličine.

### Koliko kasni probna nit

Probna nit čita `CLOCK_MONOTONIC` kad se vrati iz spavanja. Od tog vremena oduzimamo planirani termin. Razmak između termina je 1 ms. Ako je i sledeći već prošao, program zakazuje novi za milisekundu. Svaki red obuhvata 120.000 buđenja na četiri jezgra. Prva dva reda imaju po tri serije od 10.000 po jezgru, ostali po jednu od 30.000.

U programu `wakeup.c` P99 je element sortiranog niza sa indeksom `floor(0,99 × n)`, brojeći od nule. Za 10.000 buđenja to je 9.901. vrednost. Tabela daje raspon tih P99 iz dvanaest ili četiri sažetka, najveće kašnjenje i zbir prekoračenja. Iz sažetaka se ne može dobiti jedan P99 svih 120.000 buđenja.

| Uslov | Raspon P99 (µs) | Max (µs) | Preko 100 µs | Preko 1 ms |
|---|---:|---:|---:|---:|
| Obična sonda | 18,620 do 59,162 | 2014,707 | 524 | 36 |
| FIFO 10 | 8,838 do 27,496 | 186,626 | 3 | 0 |
| FIFO 10 uz muziku | 9,253 do 19,707 | 142,253 | 3 | 0 |
| FIFO 10 uz kombinovani teret | 13,239 do 18,672 | 212,555 | 60 | 0 |
| FIFO 10 uz isti teret, nice +10 na testnom teretu | 13,035 do 15,423 | 245,992 | 73 | 0 |
| Zasebna I/O proba A, NVMe Kyber | 11,051 do 13,810 | 206,044 | 59 | 0 |

P99 je pod opterećenjem izgledao bolji u odnosu na najveći bazni P99, ali broj retkih kašnjenja preko 100 µs porastao je sa 3 na 60. Oba podatka su važna. Nice +10 nije dokazao korist. U zasebnoj I/O probi A, P99 čitanja bio je 151,512 µs, maksimum 3.984,298 µs. Kod pisanja P99 je bio 94,678 µs, maksimum 405,301 µs. Nije izvedena uporediva proba B sa drugim schedulerom, pa nema zaključka o njegovoj superiornosti. Ova sonda nije hard-real-time dokaz granice kašnjenja. O ograničenjima ovakvih testova vredi pročitati [6, 7].

U prvom punom kombinovanom testu od 45 sekundi zabeležili smo ukupni CPU max 49,62%, pojedinačno jezgro 54,08%, NVMe busy 33,18%, GPU izvan RC6 max 71,12%, render-engine prosečno 17,05%. NVMe 9,475 GB čitanja i 32 MiB pisanja, TCP loopback oko 220 Mbit/s u svakom smeru, temperatura max 63 °C. Svih 45 ALSA očitavanja RUNNING, ERR 0 pre i posle. Ruter je na običan ICMP odgovarao 44 puta, max 0,363 ms, ali nije bio fizički opterećen. U drugoj rundi sa nice +10 zabeleženi su CPU max 50,75%, jezgro 56,12%, disk 34,28%, GPU awake 70,12%, temperatura 65 °C, ERR 0. Prva jača runda zaustavljena je nakon 8,01 s pri GPU awake 77,9%. Nije predstavljena kao završena proba.

### Stvarni USB zahtevi tokom reprodukcije

URB (USB Request Block) je struktura kojom drajver predaje posao USB podsistemu. Izohroni audio transferi koriste red zahteva, sa unapred pripremljenim blokovima, pa se nakon završetka bloka zahtev ponovo predaje. Linux USB dokumentacija opisuje taj mehanizam [8].

U oba smera uparujem `xhci_urb_giveback` sa sledećim `xhci_urb_enqueue` za isti URB na istom endpointu. Razmak obuhvata i rad USB podsistema. Oznake u kernelu ne govore kada je paket prošao kablom. Za čekanje niti uparujem `sched_wakeup` sa prvim sledećim `sched_switch` na tu nit. Sat traga je `mono`. Iz redosleda predaja i povrataka procenjujem broj zahteva u radu. Stanje hardverskog reda nisam čitao.

Pasivna proba od 29,024 s dala je 29/29 nepromenjenih ALSA formata, 30/30 aktivnih uzoraka oba PipeWire čvora, ERR 0. Prijavljena momentna frekvencija feedbacka bila je 48.000 Hz 21 put, 48.001 Hz 8 puta. To je indikacija drajvera, ne fizičko merenje oscilatora. Odvojeno smo tokom 20,023 s pratili kumulativni schedstat. Za xHCI je srednje čekanje po timeslice 1,279 µs, PipeWire 1,161 µs, pipewire-pulse 1,276 µs, dve renderer niti 1,142 i 1,297 µs. To nisu percentili.

U prvoj probi od 10,003 s premali kružni bafer na jednom jezgru doveo je do prepisivanja 16.589 događaja. Analizirali smo samo zajednički sačuvani prozor od 4,837296 s. Audio je imao 1.815 predaja i 1.815 završetaka, feedback 1.210 i 1.210. Vremena p50/P99/max resubmit audio 12/33/43 µs, feedback 5/25/58 µs. Posmatrano 5 audio i 4 feedback objekta, pending 4 do 5 i 3 do 4. xHCI P99/max 7/23 µs, PipeWire 17/41 µs. Niži rezultat nije razlog da prećutimo gubitak traga.

Ponovili smo merenje sa 4 MiB prostora po jezgru. U konačnoj probi oba snimanja trajala su 10,003 s, bez prepisanih ili ispuštenih događaja. Analizirani zajednički intervali po CPU-ima bili su 9,997668 i 9,871891 s. Prvi pokušaj jačeg tereta zaustavljen je pri uzorkovanih 76,77% na jednom jezgru, pre snimanja pod teretom. Smanjen teret je zatim uspešno preklopljen sa čitavim snimanjem.

| Stvarni audio transport | Bez dodatnog tereta | Pod teretom |
|---|---:|---:|
| Audio predaje / završeci | 3749 / 3749 | 3702 / 3702 |
| Audio objekti / procenjeni pending | 5 / 4 do 5 | 5 / 4 do 5 |
| Audio resubmit p50/p95/P99/P99,9/max (µs) | 12/20/34/47/59 | 9/16/30/38/55 |
| Feedback predaje / završeci | 2500 / 2500 | 2468 / 2468 |
| Feedback objekti / procenjeni pending | 4 / 3 do 4 | 4 / 3 do 4 |
| Feedback resubmit p50/p95/P99/P99,9/max (µs) | 6/9/15/31/33 | 5/10/21/29/33 |
| Nepoklapanje ukupne tražene i stvarne dužine, OUT/IN | 0/0 | 0/0 |
| xHCI broj uparenih buđenja | 6361 | 6286 |
| xHCI p50/P99/P99,9/max čekanja (µs) | 2/6/16/35 | 1/5/21/23 |
| PipeWire broj uparenih buđenja | 942 | 930 |
| PipeWire p50/P99/P99,9/max čekanja (µs) | 1/18/61/61 | 1/2/5/5 |
| PipeWire-Pulse broj uparenih buđenja | 468 | 462 |
| PipeWire-Pulse p50/P99/max čekanja (µs) | 1/5/22 | 1/3/3 |
| Uparena čekanja preko 100 µs | 0 | 0 |
| PipeWire ERR, oba aktivna čvora (11/11 uzoraka po čvoru) | 0 | 0 |
| Izgubljeni događaji u tragu | 0 | 0 |

Za trag USB-a i čekanja niti [9] koristim drugi račun. Za P99 množim broj uparenih događaja sa 0,99, zaokružim naviše i brojim od jedan. Isti postupak sa 0,999 za manje od 1.000 merenja uvek bira maksimum. Zato je kod PipeWire-a P99,9 jednak maksimumu. Dva prelaska na PipeWire nit u A i jedan u B bez uparenog buđenja izostavljeni su iz raspodele.

Kombinovani teret trajao je 20,013 s. TCP loopback je preneo 300.220.416 B u svakom smeru (oko 120 Mbit/s), stvarno NVMe O_DIRECT čitanje 2.123.694.080 B, pisanje 8.388.608 B, Intel HD 630 GLES2 2015 frejmova za 19,962 s. Ukupni CPU max 43,15%, jezgro 46,94%, disk busy 20,09%, GPU vreme van RC6 max 72,22% (prosečna zauzetost render-engine jedinice bila je 14,53%), fizički mrežni interfejs samo 0,18% nominalnog 1 Gbit/s, temperatura max 64 °C. Svih 20 uzoraka USB ALSA stream-a Running. Ne tvrdimo da je cela mašina bila opterećena 80%. Loopback opterećuje TCP put u hostu, ne fizičku mrežnu vezu.

### Gde nas sopstvena tabela može prevariti

Ako hoću da ulepšam rezultat, pokazaću vam kako je pod opterećenjem čekanje PipeWire niti na P99 palo sa 18 na 2 µs. Ako hoću da ga pokvarim, pokazaću vam kako je kod povratne informacije iz USB uređaja P99 porastao sa 15 na 21 µs. Obe rečenice su tačne.

U snimljenom intervalu procesor je u drugoj probi čak imao niži zabeleženi maksimum. Ukupno 22,19% prema 29,12% u prvoj, a na pojedinačnom jezgru 28,12% prema 30,93%. Desktop radi svoje. Dva kratka snimka nisu dovoljna za zaključak da opterećenje ubrzava ili usporava audio.

U sačuvanim događajima procenjeni red audio zahteva nijednom se nije ispraznio. Ukupne dužine zahteva su se poklopile. Na posmatranim čvorovima PipeWire-a u svim očitavanjima stajala je nula u koloni ERR. To što nismo izgubili događaje proverava način snimanja. Za pojedinačne izohrone pakete nemamo završne statuse. Sadržaj primljenih uzoraka i analogni izlaz nismo merili.

### Gde nestade 47 zahteva?

Bez dodatnog posla izbrojao sam 3.749 ponovnih predaja audio zahteva. Kad sam opteretio računar, 3.702. Prvo sam pogledao gde sam uključio štopericu.

U oba slučaja snimao sam 10,003 s. Za račun sam uzeo vreme od trenutka kad se i poslednje od četiri jezgra prvi put pojavi u tragu do poslednjeg događaja. U drugoj probi jedno jezgro se prvi put javilo oko 128 ms posle prvog. Razlika u trajanju dva obračuna iznosi 125,777 ms. Pri 375 predaja u sekundi u taj razmak stane oko 47 predaja.

Kad odsečem sve posle prvih devet sekundi svakog obračuna, dobijem **po 3.375 predaja**. P99 je tada 33 i 30 µs. U punim intervalima bio je 34 i 30 µs. Promenio sam granicu brojanja na istim snimcima.

[Promeni trajanje na grafikonu](https://linux.diyaudio.rs/bit-perfect/#isti-interval)

U punom intervalu 30 µs je premašilo 65 od 3.749 predaja u A (1,73%) i 30 od 3.702 u B (0,81%). Izabrao sam 30 µs jer je to P99 u B. To nije granica na kojoj zvuk puca. Za xHCI nit čak i smer razlike zavisi od toga koji red gledam. P99 je pao sa 6 na 5 µs, a sedmo najduže čekanje, ovde P99,9, poraslo je sa 16 na 21 µs.

Koliko onda imam lufta? Na stereo izlazu S32_LE jedan frejm zauzima osam bajtova. U tragu sam našao zahteve od 1.008, 1.016 i 1.056 bajtova. To je 126, 127 ili 132 frejma, prosečno oko 2,67 ms muzike na 48 kHz. Deo posla je već u toku. Broj zahteva pomnožen tim prosekom ne daje rok do prekida. Za njega bih morao da znam koliko neodsviranih frejmova u tom trenutku zaista čeka i gde.

Da li je drugi put procesor ređe ulazio u dublja stanja mirovanja? Moguće. U istim intervalima nisam beležio stvarnu frekvenciju i vreme provedeno u pojedinim stanjima. [Podešeni režim rada procesora](https://docs.kernel.org/admin-guide/pm/cpufreq.html) sam po sebi ne daje taj podatak. Za proveru bih ponovio probe nasumičnim redom u parovima uz [hardverske brojače vremena u stanjima mirovanja](https://docs.kernel.org/admin-guide/pm/cpuidle.html). U ovoj proveri nisam menjao sistem.

U [CSV-u po sekundama](windows-2026-12-23.csv) interval pripada sekundi u kojoj se završio. Poslednja je nepotpuna. Trajanje se ponavlja u svakom redu iste sekunde i broji se jednom. Izostavljene učestalosti su nule. [Provera računa](check_windows.py) radi u Pythonu 3 bez dodatnih paketa. Obe tabele su zbirne. Iz njih se ne mogu rekonstruisati pojedinačni paketi.

`python3 docs/check_windows.py`

## A koliko je na drugim sistemima?

Ako običan foobar2000 na Windowsu može da isporuči iste uzorke kao Linux, čemu sve ovo moje čačkanje? Mene zanima šta se događa kad usred ploče počnem da raspakujem nekoliko gigabajta. Zato sam pogledao gde je ko merio. Jedan prati kad će program dobiti procesor, drugi čita uzorke na digitalnom ulazu, treći snima analogni izlaz DAC-a.

### Kako sam mogao da dobijem 17% jednim potezom

Na Dellu sam zadao probnoj niti da se budi svake milisekunde. Jedna milisekunda (ms) traje 1.000 mikrosekundi (µs). Ako je trebalo da se probudi 10.000 µs od početka probe, a probudila se posle 10.023 µs, zakasnila je 23 µs. U svakoj glavnoj probi imali smo 30.000 buđenja po jezgru, ukupno 120.000.

Sa običnim prioritetom 36 puta je zakasnila više od cele milisekunde. Sa FIFO prioritetom 10 u tim probama nijednom. **Tih 36 kašnjenja pripada probnom programu.** Prekide muzike bismo morali posebno da utvrdimo.

Onda sam spustio prioritet samo programima kojima sam opteretio računar. Plejer nisam dirao. P99 je granica do koje stigne bar 99% poređanih rezultata. Računao sam je za svako jezgro i ovde pokazujem najveću od četiri vrednosti. Maksimum i broj prekoračenja obuhvataju sva četiri jezgra.

| Isti tip opterećenja, FIFO 10 | Prva proba | Teret uz nice +10 |
|---|---:|---:|
| Najviši P99 po jezgrima | 18,672 µs | 15,423 µs |
| Najduže čekanje | 212,555 µs | 245,992 µs |
| Čekanja preko 100 µs | 60 | 73 |

Ako objavim samo prvi red, već imam 17% poboljšanja i mogu da nacrtam dugme AUDIOPHILE EXTREME MODE. Još samo da smislim šta ću s druga dva reda. Dve ovakve probe su mi bile dovoljne da promenu ne proglasim uspehom.

### Fidelizer, foobar2000 i JPLAY na Windowsu

[Fidelizer](https://fidelizer-audio.com/user-guide/) može da promeni prioritete, ograniči rad pojedinih servisa i zatraži rezoluciju sistemskog tajmera od 0,5 ms. To je podešavanje tajmera. [AudiophileOptimizer](https://www.highend-audiopc.com/PDF/audiophile-optimizer-setup-guide.pdf#page=13) takođe nudi izmene u upravljanju procesorom, napajanjem i prekidima. Šta se posle toga dogodilo sa zvukom proverava se na izlazu.

[Archimago je 2015. snimio analogni izlaz TEAC-a UD-501](https://archimago.blogspot.com/2015/08/measurements-audiophile-sound-and.html) preko E-MU 0404 USB. Na Windowsu 10 je uz Fidelizer 6.8 Demo u režimu Extremist podesio i foobar2000, uključujući WASAPI event i bafer od 50 ms. Broj procesa pao je sa **59 na 51**, broj niti sa **893 na 705**. Pri reprodukciji 24-bitnog zapisa na 96 kHz nije našao značajnu promenu frekvencijskog odziva, šuma ni intermodulacionih izobličenja sa šumom. I spektri J-Testa bili su praktično isti.

Probao je i sa tridesetak sekundi muzike. Poravnao je dva snimka analognog izlaza i oduzeo jedan od drugog. Što manje ostane, veća je dubina poništavanja u decibelima (dB). Sa zapisima bez gubitaka dobijao je oko **80 dB**, sa kontrolnim MP3 fajlom od 320 kb/s oko **65 dB**. Tako vidimo da je postupak registrovao promenu izvora. To je razlika u podudarnosti snimaka, a jačinu reprodukcije ovde uopšte ne poredimo.

U istom tekstu JPLAY 6.2 Trial u kombinaciji ULTRAstream i Kernel Streaming dao je lošiji rezultat na 24 bita i 48 kHz nego Classic sa ASIO izlazom. [Uputstvo za JPLAY](https://jplay.eu/manual/) za takav fajl preko foobara navodi podešavanje Bitstream na **Force 24**. Test ne prikazuje ponavljanje sa tom postavkom. Zaključak ograničavam na tada isprobanu kombinaciju.

### Šta je izašlo iz foobara, a šta iz DAC-a?

[BitPerfect za Mac](https://bitperfectsound.blogspot.com/p/what-is-bitperfect.html) je ime programa koji preuzima reprodukciju dok u iTunesu birate muziku. Kad za neki prenos kažem da je bit-perfect, tvrdim da su do prijemnika stigle iste vrednosti uzoraka. Kako bih to proverio?

[Jack Whitham je 2022. priključio osciloskop na S/PDIF izlaz](https://www.jwhitham.org/2022/05/spdif.html), snimio deo poznatog obrasca iz testnog WAV-a, dekodirao signal i uporedio ga sa originalom. Poklopio se u plejeru foobar2000 sa WASAPI dodatkom na Windowsu i kod programa aplay i mplayer na Linuxu. Kod verzije Audacityja koju je probao nije, iako je koristio WASAPI. Eto zašto mi ime drajvera nije dovoljno.

[Archimago je 2017. na isti USB DAC TEAC UD-501 povezao tri računara](https://archimago.blogspot.com/2017/01/measurements-raspberry-pi-3-as-usb.html). Ovog puta gledamo analogni izlaz.

Surface i ODROID je merio gotovo pet meseci pre Raspberry Pi-ja.

| Računar | Sistem i plejer |
|---|---|
| Microsoft Surface Pro 3 | Windows, foobar2000 |
| Raspberry Pi 3 | Linux, piCorePlayer [14] |
| ODROID-C2 | Linux, Volumio [15] |

Na 16 bita i 44,1 kHz, 24 bita i 96 kHz i 24 bita i 192 kHz u toj postavci nije našao značajne razlike. Naš Dell sa Amanerom nije učestvovao u tom poređenju.

### Snakeoil OS, AudioLinux i nevolje sa mikrosekundama

Na [forumu Snakeoil OS-a](https://community.snakeoil-os.net/t/huge-latency-snakeoil-iso-1-0-0/770) čoveka zabrine prosek oko 2.000. Uz TinyMPD pominje najviše 10. Preračunam 2.000 ns i dobijem 2 µs. Ostaje da saznamo šta je onih 10 µs. U poruci ne piše da je i to prosek.

[Član foruma snoopy8](https://community.snakeoil-os.net/t/latency-from-cyclic-test-in-nuc/1044/13) je 2022. na Intel NUC-u 8i5BEH uz MPD i muziku pokrenuo cyclictest. Koristio je sopstveni kernel 5.10.41-rt42, podešen BIOS, CPUset i prioritet 90. Ovo je njegova postavka. Osnovni opis Snakeoil OS-a je u izvoru [19]. Preračunao sam nanosekunde u mikrosekunde i zadržao njegove oznake niti.

| Nit | Period | Prosek | Maksimum |
|---|---:|---:|---:|
| 0 | 10 ms | 2,258 µs | 5,748 µs |
| 1 | 10,5 ms | 2,343 µs | 5,747 µs |
| 2 | 11 ms | 2,426 µs | 6,335 µs |
| 3 | 11,5 ms | 2,774 µs | 5,383 µs |

Na našem Dellu je probna nit uz muziku, sa periodom 1 ms i FIFO prioritetom 10, najviše zakasnila 142,253 µs. Onih **5 µs** iz naslova odnosi se na P99 čekanja stvarne USB niti. Kad bih stavio 5 pored 6,335, poredio bih percentil jedne niti sa maksimumom druge, na različitim mašinama i sa različitim poslovima.

Na [snimku AudioLinuxa](https://www.audio-linux.com/images/latency_linux.jpg) [18] vidim Ryzen 5800X, cyclictest, prioritet 98, period 100 µs i 600.000 ciklusa po prikazanoj niti. Maksimumi su od 3 do 7 µs. Onih 0 µs uz `/dev/cpu_dma_latency` je [zahtev PM QoS](https://docs.kernel.org/admin-guide/pm/cpuidle.html#power-management-quality-of-service-for-cpus) koji ograničava izbor stanja mirovanja. [Slika Windowsa 11](https://www.audio-linux.com/images/latency.jpg) pokazuje 2.151 µs u polju Absolute Maximum. [Klippel upozorava](https://www.klippel.de/dm/?page=details&pid=3639) da DPC Latency Checker od Windowsa 10 radi ograničeno. Taj broj izostavljam iz poređenja.

U radu sa ETRAN-a iz 2021. zaokruženi prosečni pomaci dve merne putanje bez grafičkog okruženja razlikuju se za 59 µs. Na Dellu je toliko trajala najsporija od 3.749 ponovnih predaja USB zahteva u osnovnoj probi. Na grafikonu možete da menjate stanje grafičkog okruženja na Raspberry Pi-ju i opterećenje Della.

[Radovi iz Niša](https://linux.diyaudio.rs/dac/#nis) · [ETF Beograd i FTN Novi Sad](https://linux.diyaudio.rs/dac/#srbija) · [Infografika o 59 µs](https://linux.diyaudio.rs/dac/#dva-merenja)

### Šta bih ponovio na istom računaru

Za početak bih zadržao Dell, isti USB priključak, Amanero, isti PCM zapis, frekvenciju, bafer i posao u pozadini. Ponovio bih svaku probu više puta, jednako dugo. Na Windowsu bih u Windows Performance Analyzeru [10, 20], a na macOS-u u Instruments System Trace [11, 12], potražio trenutak kad je odgovarajuća nit spremna i trenutak kad je dobila procesor. Posebno bih proverio da li mogu da uparim iste događaje pri vraćanju i ponovnoj predaji USB zahteva.

Za proveru sadržaja potreban mi je očitan PCM na prijemniku. Za poređenje zvuka snimio bih analogni izlaz istog DAC-a pri istom nivou. Ako već imate uporedivo merenje, [stavite ga u temu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Uz rezultat napišite šta je računar radio, koliko dugo i između koja dva događaja ste merili vreme.

## Zašto ostaje Liquorix

Uporedili smo USB i sound direktorijume u izvornim stablima 7.3.9 i v7.3.9-lqx5. U pregledanim direktorijumima sadržaj se poklopio. Razlike koje su nas zanimale odnose se pre svega na raspoređivanje niti i konfiguraciju. To poređenje samo za sebe ne potvrđuje poreklo svakog bajta kompajliranog kernela.

PDS pojedine FIFO prioritete grupiše u isti red. Imali smo razlog da pogledamo da li se niti međusobno zadržavaju. U ovim probama nismo uspeli da izazovemo prekid koji bismo tako objasnili. Za prelazak na PREEMPT_RT trebalo bi ponovo proveriti i grafiku i HDMI. A ako jednom čujem klik pri pauziranju DSD-a, prvo ću probati da ga ponovim. Ovom PCM probom to pitanje ostaje otvoreno.

**Ostaju Liquorix 7.3.9-5 i proverena audio podešavanja.** Istraživanje zasebnog kernela ovde završavamo. Ako se pojavi ponovljiv problem, imaćemo od čega da krenemo.

USB i PipeWire smo merili 23. decembra 2026. na R5.1 sa lokalnim ispravkama. Na istom Dellu sam posle instalacije R5.4 slušao muziku pod maksimalnim opterećenjem bez prekida. Brojke u tabelama ostaju rezultati merenja na R5.1.

Redovne nadogradnje proveravamo na dva do tri meseca. Slede ispravke konkretnih grešaka i smanjenje ISO-a gde ima smisla. Uštedu merimo na konačnoj slici uz isti SquashFS XZ, blok i rečnik od 1 MiB i x86 BCJ. Proveravamo i Live i instalirani sistem. Posle svega, na tom istom računaru treba i film da se pogleda.

## Kako proveriti račun

[Zbirne raspodele u CSV formatu](merenja-2026-12-23.csv) sadrže broj opažanja za svaku celobrojnu mikrosekundu od 0 do 61. Rezolucija zapisa je 1 µs. Nula znači da obe vremenske oznake padaju u istu zabeleženu mikrosekundu. Brojevi u kolonama su učestalosti. Oznaka A je proba bez dodatnog tereta, B sa teretom.

Za kolone audio i feedback upareni su vraćanje i naredna predaja istog USB zahteva na istom endpointu. Za xhci, pipewire i pulse upareni su prvo zabeleženo buđenje niti i sledeći prelazak na njeno izvršavanje. Svaki par se broji jednom. Za proveru primera saberite prvih šest redova u koloni B_xhci, od 0 do 5 µs. Dobićete 6.234. Zbir cele kolone je 6.286. P99 je prvi red u kome zbir od početka dostigne 99% ukupnog broja.

Tako možete proveriti percentile i maksimume iz završne A/B tabele. Zbirna raspodela ne čuva redosled događaja, identifikatore procesa i uređaja ili sadržaj reprodukcije. Iz nje se ne može ponovo rekonstruisati red USB zahteva. Sirovi sistemski tragovi ostali su lokalno.

## Izvori i dalje čitanje

[1] [RME ADI-2 DAC User's Guide, Bit Test (31.15)](https://rme-audio.de/downloads/adi2dac_e.pdf#page=65), praktičan test očuvanja podataka.

[2] [ALSA library, PCM plugins](https://www.alsa-project.org/alsa-doc/alsa-lib/pcm_plugins.html), format/rate/channel konverzije i direktne putanje.

[3] [PipeWire, pw-top](https://pipewire.pages.freedesktop.org/pipewire/page_man_pw-top_1.html), RATE, QUANT, FORMAT, ERR i XRUN.

[4] [USB-IF, Audio Device Class 2.0, odeljak 3.11](https://www.usb.org/sites/default/files/Audio2_with_Errata_and_ECN_through_Apr_2_2025.pdf), sinhronizacija audio endpointa.

[5] [Microsoft, WASAPI: Device Formats](https://learn.microsoft.com/en-us/windows/win32/coreaudio/device-formats), shared/exclusive režimi.

[6] Bristot de Oliveira, Casini, de Oliveira, Cucinotta (2020), [Demystifying the Real-Time Linux Scheduling Latency](https://doi.org/10.4230/LIPIcs.ECRTS.2020.9), ECRTS. Rad o PREEMPT_RT analizi, ne direktno poređenje našeg audio toka.

[7] [OSADL, Long-term monitoring of apparent latency in PREEMPT_RT Linux real-time systems](https://www.osadl.org/Abstract-20-Long-term-monitoring-of-app.rtlws12-abstract20.0.html?no_cache=1), metodologija dugoročnih merenja.

[8] [Linux kernel, The Linux-USB Host Side API](https://docs.kernel.org/driver-api/usb/usb.html), URB i izohroni transferi.

[9] [Linux kernel, ftrace](https://docs.kernel.org/trace/ftrace.html), merenje wakeup/scheduling latencije.

[10] [Microsoft, URB_GET_ISOCH_PIPE_TRANSFER_PATH_DELAYS](https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/usb/ns-usb-_urb_get_isoch_pipe_transfer_path_delays), različita definicija kašnjenja.

[11] [Apple, Analyzing audio performance with Instruments](https://developer.apple.com/documentation/audiotoolbox/analyzing-audio-performance-with-instruments), analiza audio engine-a.

[12] [Apple, System Trace in Depth (WWDC16)](https://developer.apple.com/videos/play/wwdc2016/411/), runnable i running događaji.

[13] Ashihara i saradnici (2005), [Detection threshold for distortions due to jitter on digital audio](https://doi.org/10.1250/ast.26.50), Acoustical Science and Technology 26(1), 50-54. Kontrolisano slušno istraživanje simuliranog jittera, ne scheduler latencije. Nije univerzalna granica čujnosti.

[14] [piCorePlayer dokumentacija](https://docs.picoreplayer.org/components/picoreplayer/), primer usko namenskog sistema.

[15] [Volumio OS](https://volumio.com/get-started/), primer namenski pripremljene reprodukcijske slike.

[16] [Central Michigan University, brzina zvuka u različitim sredinama](https://people.se.cmich.edu/petko1vg/updated_l37.pdf#page=14), vazduh pri 20 °C.

[17] [NIST, brzina svetlosti u vakuumu](https://physics.nist.gov/cuu/Constants/Value/c.html).

[18] [AudioLinux, CPU latency test](https://www.audio-linux.com/), odeljak o testu na Ryzen 5800X.

[19] [Snakeoil OS, What is Snakeoil?](https://community.snakeoil-os.net/t/what-is-snakeoil/77), pregled sistema i funkcija.

[20] [Microsoft, Understand Critical Path and Wait Analysis](https://learn.microsoft.com/windows-hardware/test/wpt/optimizing-performance-and-responsiveness-exercise-3), prikaz CPU Usage (Precise).

O tome kako je sve počelo pisao sam u tekstu [Zašto sam napravio svoj Linux za audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/). U [Bolesti digititisa](https://mikorist.com/bolest-digititisa/) bavio sam se onim što sami ubacimo između snimka i zvučnika. [Audiofilija, zmijsko ulje i infrastruktura zvuka](https://mikorist.com/audiofilija-zmijsko-ulje-i-infrastruktura-zvuka/) i [Patkometrija](https://mikorist.com/patkometrija/) imaju veze i sa ovim brojevima. Čovek se lako zaljubi u spravu koju je sam napravio. Meni za to ne treba ni lemilica. Dovoljno je da sam podesio kernel.

[Urgentni centar za audiofile](https://mikorist.com/urgentni-centar-za-audiofile/) je već za slučaj kad je DAC otvoren na stolu.

[diyaudio.rs Linux](https://linux.diyaudio.rs/) · [Merenja i interaktivni grafikon](https://linux.diyaudio.rs/bit-perfect/#pet-mikrosekundi) · [Tema na forumu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/)
