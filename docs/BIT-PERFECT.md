# Bit-perfect bez audiofilske magle

Mikorist, diyaudio.rs Linux | 23. decembar 2026.

Linux koristim od 2003. godine, a na forumu diyaudio.rs o ovoj distribuciji pričamo od 22. februara 2023. Počelo je od AV Linuxa na MX osnovi, pa od sopstvenih podešavanja. Mene nije zanimalo da pravim studio za snimanje muzike. Ploču je neko već snimio. Trebao mi je računar koji pušta muziku preko DAC-a, film preko televizora i na kome mogu normalno da radim.

U međuvremenu je nastao kompletan sistem zasnovan na Debianu 13, MX Linuxu 25.2, antiX Live sistemu, Xfce-u i Liquorix kernelu. Ima instalater, grafičko okruženje, browser, mrežne servise, plejere i podršku za različit hardver. Ne treba ga svesti na jedan plejer i jednu ploču samo da bismo u tabeli imali manju brojku.

## Šta je bit-perfect?

U digitalnom PCM snimku muzika je niz numeričkih vrednosti. Kada plejer dekodira FLAC, na primer, dobija uzorke koji odgovaraju originalnom PCM zapisu. Bit-perfect reprodukcija znači da su, do tačno određene tačke u digitalnom lancu, sačuvane iste vrednosti uzoraka, redosled i kanali, uz odgovarajuću frekvenciju uzorkovanja. Drugačije pakovanje bitova u širi format može sačuvati istu vrednost; ne treba porediti zaglavlja različitih formata fajlova kao da su zvuk.

Zamislite da ste sa jednog diska na drugi kopirali digitalnu fotografiju. Ako ste kopirali identičan fajl, njegova oštrina nije porasla. Slično je sa nizom digitalnih audio uzoraka. Računar koji sačuva podatke nije ih time poboljšao, već je uradio posao.

Ako je u snimku 44,1 kHz, na displeju DAC-a piše 44,1 kHz, a softver je u međuvremenu promenio glasnoću ili primenio ekvilajzer, frekvencija može ostati ista dok se vrednosti uzoraka promene. Sama oznaka frekvencije, direktan ALSA izlaz ili 0 dB nisu dokaz bit-perfect reprodukcije. Za to postoji zaseban test podataka: poređenje primljenih uzoraka sa referencom ili namenski prepoznatljiv bit-test na prijemniku, kao što ga dokumentuje RME [1].

To nije argument protiv DSP-a. Neko želi korekciju prostorije, neko digitalnu kontrolu glasnoće, neko upsampling. Ako je obrada namerna, njen rezultat može da bude poželjan. Naša osnovna filozofija je da korisniku ne menjamo digitalni zapis bez razloga, ne da mu zabranimo obradu koju sam želi.

## Kako muzika stiže do DAC-a

```mermaid
flowchart TD
 A["Muzički fajl ili stream"] --> B["Plejer: dekodirani PCM uzorci"]
 B --> C["Direktan ALSA hw: izlaz"]
 B --> D["PipeWire: miksovanje / konverzija ako je potrebna"]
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

USB DAC nije zvučnik koji operativni sistem uključuje i isključuje za svaki pojedinačni uzorak. Kod asinhronog USB audio uređaja brzina uzorkovanja prati takt koji nije vezan za USB SOF takt [4]. Host predaje blokove podataka, a uz povratnu informaciju prilagođava njihovu isporuku. U konkretnom uređaju baferi i konverzioni takt razdvajaju isporuku od konverzije.

Otuda tri odvojena pitanja:

1. **Integritet podataka:** da li je prijemnik dobio iste uzorke? To je bit-perfect.
2. **Vremenska pouzdanost:** da li operativni sistem stiže da obradi zahteve dok drugi programi rade, bez pražnjenja bafera i grešaka?
3. **Analogni rezultat:** kakav je signal posle DAC-a, uključujući šum, izobličenje i fizički jitter konverzionog takta?

Odgovor na jedno pitanje nije automatski odgovor na druga dva.

## Windows, macOS ili Linux?

Nijedan operativni sistem nema sopstveni muzički karakter. Windows preko WASAPI-ja može da otvori podržani izlaz u ekskluzivnom režimu [5], macOS ima Core Audio, a Linux ALSA direktne putanje. Svuda postoje i zajednički audio režimi u kojima se podaci mogu obrađivati. Ispravna konfiguracija zavisi od konkretne aplikacije, drajvera, formata i uređaja.

Ako do istog DAC-a stižu isti uzorci, bez prekida, uz isto konverziono vreme i iste ostale uslove, naziv operativnog sistema ne daje sam po sebi razlog za drugačiji analogni signal. To nije tvrdnja da ne mogu postojati konkretne razlike zbog DSP-a, drajvera, napajanja, električnog šuma, izolacije ili implementacije uređaja. Za takvu tvrdnju treba ustanoviti uzrok i izmeriti odgovarajuću veličinu.

Ljudi biraju Windows, macOS ili Linux i zbog navike, dostupnih programa, izgleda, praktičnosti i ličnog ukusa. Mi biramo Linux i zato što volimo otvoren kod i mogućnost da pregledamo implementaciju, ponovimo merenje i objavimo metod. To ne znači da je svaki program u našem ISO-u otvorenog koda. Niti znači da neko drugi mora da promeni operativni sistem da bi slušao muziku.

## Šta smo merili

23.12.2026. na fizički instaliranom R5.1 sistemu, uz lokalne korekcije za sledeću reviziju, merili smo postojeći Liquorix 7.3.9-5-liquorix-amd64 bez rekompajliranja i bez promene audio parametara tokom merenja. Referenca je Dell OptiPlex 3050 Micro, Intel Core i5-7500T (4 jezgra), 16 GB RAM, Intel HD 630, NVMe i Amanero Combo384 (asinhroni USB Audio).

Važno: konkretan tok bio je Chrome -> PipeWire -> ALSA -> Amanero, PCM stereo 48 kHz; Chrome F32LE, hardverski ALSA format S32_LE. Nismo testirali direktan APlayer bit-perfect put niti sve formate. Nije sniman sadržaj muzike. Rezultati fizičke probe nisu posledica QEMU emulacije.

Parametri aktivnog toka: ALSA period 512 frames (10,667 ms), kapacitet bafera 32768 frames (682,667 ms), PipeWire quantum 1024 frames (21,333 ms). Kapacitet nije stvarna ukupna latencija: u 120 uzoraka tokom 60 sekundi prijavljeni ALSA delay bio je 2157 do 3199 frames, približno 44,94 do 66,65 ms; medijana 56,26 ms. Svih 120 uzoraka pokazalo je RUNNING, sa istim triggerom. Posmatrani PipeWire čvorovi nisu prijavili greške.

### Prvo: sonda schedulera

Sonda u userspace-u sa CLOCK_MONOTONIC i planiranim periodom 1 ms (30.000 uzoraka po jezgru, ukupno 120.000 po glavnoj probi) merila je razliku između planiranog i stvarnog buđenja test niti. To nije merenje realne USB niti niti DAC-a. Raspon P99 je raspon po jezgrima; maksimum i prekoračenja su iz cele probe.

| Uslov | P99 po jezgrima (µs) | Max (µs) | Preko 100 µs | Preko 1 ms |
|---|---:|---:|---:|---:|
| Obična sonda | 18,620 do 59,162 | 2014,707 | 524 | 36 |
| FIFO 10 | 8,838 do 27,496 | 186,626 | 3 | 0 |
| FIFO 10 uz muziku | 9,253 do 19,707 | 142,253 | 3 | 0 |
| FIFO 10 uz kombinovani teret | 13,239 do 18,672 | 212,555 | 60 | 0 |
| FIFO 10 uz isti teret, nice +10 na testnom teretu | 13,035 do 15,423 | 245,992 | 73 | 0 |
| Zasebna I/O proba A, NVMe Kyber | 11,051 do 13,810 | 206,044 | 59 | 0 |

P99 je pod opterećenjem izgledao bolji u odnosu na najveći bazni P99, ali broj retkih kašnjenja preko 100 µs porastao je sa 3 na 60. Oba podatka su važna. Nice +10 nije dokazao korist. I/O proba A dala je P99 čitanja 151,512 µs, max 3984,298 µs, P99 pisanja 94,678 µs i max 405,301 µs; nije izvedena uporediva proba B sa drugim schedulerom, pa nema zaključka o njegovoj superiornosti. Ova sonda nije hard-real-time dokaz granice kašnjenja. Literatura o razlici između sintetičkog testa i analize kernel događaja: [6, 7].

U prvom punom 45-sekundnom kombinovanom testu: ukupni CPU max 49,62%, pojedinačno jezgro 54,08%, NVMe busy 33,18%, GPU izvan RC6 max 71,12%, render-engine prosečno 17,05%; NVMe 9,475 GB čitanja i 32 MiB pisanja, TCP loopback oko 220 Mbit/s u svakom smeru, temperatura max 63 °C. Svih 45 ALSA uzoraka RUNNING, ERR 0 pre i posle. Ruter je na običan ICMP odgovarao 44 puta, max 0,363 ms, ali nije bio fizički opterećen. Druga runda sa nice +10: CPU max 50,75%, jezgro 56,12%, disk 34,28%, GPU awake 70,12%, temperatura 65 °C, ERR 0. Prva jača runda zaustavljena je nakon 8,01 s pri GPU awake 77,9%. Nije predstavljena kao završena proba.

### Zatim: stvarni USB audio zahtevi

URB (USB Request Block) je struktura kojom drajver predaje posao USB podsistemu. Izohroni audio transferi koriste red zahteva, sa unapred pripremljenim blokovima, pa se nakon završetka bloka zahtev ponovo predaje. Linux USB dokumentacija opisuje taj mehanizam [8].

Merili smo xHCI enqueue/giveback za stvarni Amanero audio OUT i feedback IN, kao i sched_wakeup/sched_switch za stvarne niti. Vreme giveback -> resubmit je interval od zabeleženog vraćanja zahteva do njegove ponovne predaje, a ne vreme USB paketa na žici ili jitter takta DAC-a. Broj pending zahteva procenjen je iz sledova događaja, nije čitan direktno iz hardverskog registra.

Pasivna proba 29,024 s: 29/29 nepromenjenih ALSA formata, 30/30 aktivnih uzoraka oba PipeWire čvora, ERR 0. Prijavljena momentna frekvencija feedbacka bila je 48.000 Hz 21 put, 48.001 Hz 8 puta. To je indikacija drajvera, ne fizičko merenje oscilatora. Odvojeno kumulativno schedstat praćenje 20,023 s: xHCI srednje čekanje po timeslice 1,279 µs, PipeWire 1,161 µs, pipewire-pulse 1,276 µs, dve renderer niti 1,142 i 1,297 µs. To nisu percentili.

Prvi 10,003 s trace imao je premali prsten: 16.589 prepisanih događaja na jednom jezgru; analizirali smo samo zajednički sačuvani prozor od 4,837296 s. Audio 1815 predaja i 1815 završetaka, feedback 1210 i 1210; p50/P99/max resubmit audio 12/33/43 µs, feedback 5/25/58 µs. Posmatrano 5 audio i 4 feedback objekta, pending 4 do 5 i 3 do 4. xHCI P99/max 7/23 µs, PipeWire 17/41 µs. Niži rezultat nije razlog da prećutimo gubitak traga.

Ponovili smo merenje sa 4 MiB prostora po CPU-u. U konačnoj probi oba snimanja trajala su 10,003 s, bez prepisanih ili ispuštenih događaja. Analizirani zajednički intervali po CPU-ima bili su 9,997668 i 9,871891 s. Prvi pokušaj jačeg tereta zaustavljen je pri uzorkovanih 76,77% na jednom jezgru, pre loaded trace-a. Smanjen teret je zatim uspešno preklopljen sa čitavim snimanjem.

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
| Pipewire-pulse broj uparenih buđenja | 468 | 462 |
| Pipewire-pulse p50/P99/max čekanja (µs) | 1/5/22 | 1/3/3 |
| Uparena čekanja preko 100 µs | 0 | 0 |
| PipeWire ERR, oba aktivna čvora (11/11 uzoraka po čvoru) | 0 | 0 |
| Izgubljeni trace događaji | 0 | 0 |

Vreme čekanja mereno je između zabeleženog buđenja i prelaska na izvršavanje niti [9]. P50 je medijana; P99 je empirijski 99. percentil, nije prosek niti maksimum. Kod manje od 1000 uzoraka P99,9 slabo opisuje rep raspodele i praktično se približava maksimumu.

Tokom 20,013 s kombinovanog tereta: TCP loopback 300.220.416 B u svakom smeru (oko 120 Mbit/s), stvarno NVMe O_DIRECT čitanje 2.123.694.080 B, pisanje 8.388.608 B, Intel HD 630 GLES2 2015 frejmova za 19,962 s. Ukupni CPU max 43,15%, jezgro 46,94%, disk busy 20,09%, GPU vreme van RC6 max 72,22% (nije isto što i render-engine zauzeće; ono je prosečno bilo 14,53%), fizički mrežni interfejs samo 0,18% nominalnog 1 Gbit/s, temperatura max 64 °C. Svih 20 uzoraka USB ALSA stream-a Running. Ne tvrdimo da je cela mašina bila opterećena 80%. Loopback opterećuje TCP put u hostu, ne fizičku mrežnu vezu.

### Šta znači mikrosekunda?

| Vreme | U milisekundama | U sekundama |
|---|---:|---:|
| 2 µs | 0,002 ms | 0,000002 s |
| 5 µs | 0,005 ms | 0,000005 s |
| 6 µs | 0,006 ms | 0,000006 s |
| 18 µs | 0,018 ms | 0,000018 s |
| 55 µs | 0,055 ms | 0,000055 s |

U jednoj sekundi ima milion mikrosekundi. Pri 48 kHz jedan stereo audio frame (po jedan uzorak za svaki kanal) traje približno 20,833 µs. High-speed USB mikroframe na referentnom Amanero interfejsu ima interval 125 µs. 55 µs iz naše tabele je vreme između dva host događaja, manje od tog intervala, ali to **nije** dokaz da svaki pojedinačni USB paket ima upravo toliki rok ili da je taj rok ispunjen. Više pripremljenih zahteva i baferi rade unapred. Ne pretvarati kašnjenje host niti u broj izgubljenih audio uzoraka.

Svetlost u vakuumu za 5 µs pređe oko 1,5 km, a za 55 µs oko 16,5 km. To je samo ilustracija vremenske skale, ne putanja signala u DAC-u.

### Šta rezultati dokazuju, a šta ne

U konkretnom posmatranom PCM toku nije zabeleženo pražnjenje procenjenog reda; ukupne dužine zahteva se slažu, a aktivni PipeWire čvorovi nisu prijavili XRUN ili drugu grešku u zabeleženim uzorcima. Odsustvo izgubljenih trace događaja je kontrola samog mernog postupka. Ne znači da imamo sadržaj primljenih uzoraka ili pojedinačne USB ISO packet statuse. Ovo nije bit-perfect test, nije merenje jittera ili THD+N na analognom izlazu i nije dokaz da nikada neće nastati prekid.

Pored toga, opterećeni trace je imao niži trenutni CPU maksimum od baznog (22,19/28,12% ukupno/jezgro prema 29,12/30,93%). Spontane aktivnosti desktopa nisu identične. P99 feedbacka je porastao 15 na 21 µs; xHCI P99,9 16 na 21 µs. Ne tvrdimo da opterećenje ubrzava audio. Zaključak je da u završenom testu nismo reprodukovali problem koji bi zahtevao intervenciju.

## Kako se poredimo sa drugim sistemima?

Windows dokumentuje izohrone USB putanje i kašnjenja programiranja/završetka u milisekundama [10]. Apple Instruments prati raspoređivanje i ponašanje audio engine-a [11, 12]. Linux ftrace i OSADL-ova dugoročna RT merenja [7, 9] imaju različite tehnike i uslove. Postoje odlična istraživanja schedulera, a postoje i naučne studije slušne detekcije fizičkog vremenskog jittera [13]. Nećemo uzeti broj iz jednog takvog rada i staviti ga u našu tabelu samo zato što je izražen u mikrosekundama.

Nismo našli javnu seriju merenja sa dovoljno istom metodom, hardverom, konkretnom USB/PCM putanjom i teretom koja bi opravdala rangiranje Windowsa, macOS-a, drugih audio Linuxa i našeg sistema. To ne znači da drugi sistemi imaju lošije rezultate.

Pritom, namenski sistemi imaju druge prioritete. piCorePlayer na primer radi isključivo na Raspberry Pi-u, iz RAM-a, kao prvenstveno mrežni muzički plejer, sa vrlo malim operativnim sistemom [14]. Volumio nudi namenjene reprodukcijske slike za Raspberry Pi i x86 [15]. Takav appliance može biti odličan izbor. Nije korektno sve takve sisteme zvati firmware-om u strogom smislu: mnogi su Linux operativni sistemi, samo sa užim opsegom funkcija i hardvera. Manje procesa i usko definisan hardver mogu olakšati optimizaciju, ali veličina slike sama ne dokazuje bolju latenciju ili zvuk.

Naš zadatak je da računar ostane računar: muzika, film, desktop, različiti drajveri, servisi, mreža i normalna instalacija. Ne postavljamo ni tvrdnju da smo brži od svakog specijalizovanog uređaja, ni da je takav uređaj nepotreban.

## Zašto ne menjamo kernel?

Analiza postojećeg Liquorixa i javnih audio zakrpa, zajedno sa fizičkim merenjima, nije pokazala reprodukovan problem koji bi sada opravdao sopstveni kernel. U lokalnom auditu stabla 7.3.9 i v7.3.9-lqx5 pokazala su identične relevantne USB i sound direktorijume; Liquorix razlike od interesa su pre svega u scheduleru i konfiguraciji. PDS grupiše neke FIFO prioritete u iste redove, što je hipoteza o mogućem kontencionom problemu, ne dokaz da je nastao. PREEMPT_RT bi zahtevao posebnu proveru kompatibilnosti grafičkih drajvera i HDMI-ja. Izmena DSD tišine ima smisla samo ako postoji odgovarajući ponovljiv problem pri pauzi; ne dokazuje bolji kontinuirani zvuk. Izvorni audit je u projektnoj dokumentaciji, ne samostalan dokaz reproduktivnog builda binarnog kernela.

Mogli bismo još nedeljama da menjamo scheduler, bafer, IRQ prioritete i kompajliramo kernele. Ali bez problema koji možemo da reprodukujemo i koristi koju možemo da izmerimo, čemu to služi?

Zadržavamo Liquorix i proverena podešavanja. Plan zasebnog High-End kernela stavljen je na čekanje. Redovno održavanje ostaje na dva do tri meseca, po postojećim pravilima APT-a, uz proveru kompatibilnih nadogradnji i konkretnih bagova. R5.2 je korektivna revizija, ne nova audio arhitektura. U trenutku merenja potvrđena javna baza je R5.1; ne prikazujemo još nevalidirani R5.2 kao objavljenu sliku.

Dalji rad je pre svega ispravljanje anomalija u postojećem okruženju i povremeno smanjenje veličine ISO-a, ako možemo da sačuvamo sve što sada radi. Kešovi, privremeni ostaci i dokazivi duplikati se proveravaju u izdvojenoj radnoj kopiji. Ne uklanjamo aplikacije, servise, firmware, drajvere ili boot opcije radi brojke. Zadržavamo proverenu kompresiju (SquashFS XZ, blok i rečnik 1 MiB, x86 BCJ). Uštedu merimo na finalnoj slici, a ne samo na raspakovanom fajl sistemu. Očuvanje funkcionalnosti proveravamo Live i instalacionim probama.

Cilj je da korisnik pusti muziku, a ne da provede još jedan vikend prateći ko je šta obećao u nazivu kernela.

**Bit-perfect kao princip, otvoren kod i otvorena merenja kao metoda. Bez audiofilske magle, uključujući našu sopstvenu.**

## Izvori i dostupnost merenja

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

Projektni izvori: [istorijat i distribucija](https://linux.diyaudio.rs/), [tema na forumu od 2023.](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/), [Mikoristov autorski blog](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/), [GitHub](https://github.com/diyaOS/diyaudio-linux).

Rezultati su prepisani iz stvarne lokalne dokumentacije experiments/kernel-r52/README.md, analysis.json u baseline i loaded granama urb-ab-20261223-071521/, ranijih logova i ASTRA-LIQUORIX-REVIEW-20261223.md. Zajedno sa tabelama naveli smo uslove, vrstu događaja, broj uzoraka i izuzetke. Sirovi tragovi i recepti su u lokalnom masteru; javno deljenje tih podataka traži prethodni pregled privatnih identifikatora. Njihova javna dostupnost nije predstavljena kao već potvrđena.
