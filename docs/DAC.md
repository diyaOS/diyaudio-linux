**SRP · Srpski**  |  [ENG · English](DAC.en.md)

# Moj Pavouk AD1865, od prve kutije do poslednjeg šrafa

Mikorist · 24. decembar 2026. · [Interaktivna verzija](https://linux.diyaudio.rs/dac/)

Kad utaknem USB kabl, Linux prijavi Amanero Combo384. E sad, možete da gledate u lsusb do sutra. AD1865 se neće pojaviti.

## Pet DAC-ova kod Nixija

Kod Nixija dva ulaza na pretpojačalu. Na stolu pet DAC-ova. Pustimo Patriciju Barber na jednom, prebacimo na drugi. Pa opet Dylan. Dok svi dođu na red, znaš već i šta će ko da kaže. Tu se otprilike i završi svako slaganje.

U avgustu 2022. ja sam doneo Miro sa PCM63P-Y. Đole je doneo Pavouk sa AD1865, otpornikom od 300 Ω i lampom 6N6P. Skrstic je doneo Miro AD1865 sa Sparkosom. Kod domaćina DDDAC sa PCM1794 i još jedan Pavouk AD1865. Taj je koristio naponski izlaz čipa. Ispalo je da smo tri puta imali AD1865 i svaki put slušali drugu spravu.

[NIXIE62 je sutradan napisao da mu je PCM63 bio prvi izbor](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7088099). [Skrstic je u poruci 4747](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092044) lepo objasnio kako je teklo slušanje. Tidal, mconnectLite, Album Player, dva ulaza, jedna pesma pa druga. Nije bilo merenja ni ocenjivanja. Kad kažem da mi je nešto leglo, sad bar znate kako smo došli do toga.

## Od delova preostalih na stolu

[Tema na domaćem forumu](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=419291&do=findComment) počela je još u maju 2022. Jedan od prvih predloga bio je JLSounds ispred Pavouka. Ako uzmete spisak sa prve strane i krenete da pravite moj DAC, već ste kupili pogrešnu USB karticu.

[NIXIE je 28. januara 2024. pokazao šta je sastavio](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment) od delova koji su mu ostali od eksperimenata. Sutradan sam mu [javio da je kupljeno](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453571&do=findComment). Istog dana na drugom forumu [NIXIE62 objašnjava šta je radio dok je jednim okom pratio Australian Open](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964). Ima i pet fotografija. [Ovde je nastavak](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7584118).

| Deo | Prvi primerak, januar 2024. | Šta tu radi |
|---|---|---|
| USB | [Amanero tip, kineska izvedba sa SiTime oscilatorima](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964) | Prima USB audio i daje I²S. Combo384 je ime koje vidi naš Linux. Samo ime ne identifikuje proizvođača pločice. |
| Pavouk | [Ploča sa pomeračkim registrima](https://www.next.gr/circuits/audio/ad1865-based-audio-dac-with-i2s-input-and-voltage-output-c48388) | Iz serijskog toka priprema reči za levi i desni kanal i trenutak kada ih čip preuzima. |
| Konverzija | [Analog Devices AD1865N-K](https://www.analog.com/media/en/technical-documentation/obsolete-data-sheets/AD1865.pdf), stereo, 18 bita po kanalu | Koristi se naponski izlaz sa internim pojačavačem. Ova NOS izvedba radi bez digitalnog naduzorkovanja na ploči. |
| Izlaz | [Četiri paralelna MKC kondenzatora od 1 µF po kanalu](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453545&do=findComment), ukupno 4 µF po kanalu | Sprežni kondenzatori između izlaza čipa i RCA priključaka. Bez dodatne spoljne I/V ploče ili lampe. |
| Napajanje | [Trafomatic 10 VA, elektrostatički i magnetni oklop](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment) | [NIXIE62 je odredio prigušenje na sekundarima pomoću Quasimoda](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964). U tako maloj kutiji trafo je komšija svima. |
| Kućište | Plastika, 160 × 160 × 65 mm, mali OLED | Prikazuje frekvenciju uzorkovanja. [Na kraju je utvrđeno da pri paljenju piše Ready](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453584&do=findComment). |

[Četvrtog februara sam ga slušao](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453726&do=findComment), a [šestog sam već pisao kako svira kod mene](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453847&do=findComment). [Jedanaestog sam poredio AD1862, PCM63 i AD1865](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=454141&do=findComment). Za elektroniku mi je naročito legao ovaj mali. [U septembru sam objasnio i zašto](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=461414&do=findComment). Više mi se dopalo kako je ovde rešen izlaz, a prijala mi je i kombinacija sa Amanerom. Mogao sam komotno da završim priču još kod PCM63. Srećom, niko na forumu ne vodi evidenciju koliko smo puta završili.

Tabela opisuje plastični primerak iz januara 2024. On je kasnije vraćen Nixiju. Danas slušam drugi, u metalnoj kutiji. Linux prepoznaje USB prijemnik. Da bismo videli šta je iza njega, morali smo da skinemo poklopac.

## Kako je ovaj Pavouk završio kod mene

Pogledajte čime je pričvršćen displej dok se sprava još pravila. Na jednoj slici se vidi i kotur kalaja na stolu. To mi je draže od fabričkog prospekta.

Prvih pet fotografija objavio je [Nixie na Hi-Filesu, #91, 28. januara 2024.](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/4/#comment-845743) i opisao sklop u [temi na diyAudio.rs, #6544](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment). U plastičnu kutiju od 160 × 160 × 65 mm stali su transformator od 10 VA, USB prijemnik, pretvarač sa AD1865N-K i displej. [Sedmog februara sam citirao svih pet slika, Mikorist #127](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/6/#comment-846164). Tada je kod mene bio taj primerak.

[![Pogled odozgo. Desno je osam žutih kondenzatora, pozadi USB ulaz i dva činča.](pavouk/02-pavouk.jpg)](pavouk/02-pavouk.jpg)

1. [Pogled odozgo. Desno je osam žutih kondenzatora, pozadi USB ulaz i dva činča.](pavouk/02-pavouk.jpg)
2. [Dok je kutija još otvorena. Napred su trafo i pločica displeja.](pavouk/01-sklapanje.jpg)
3. [Zadnja strana. Sleva USB, analogni izlazi, prekidač i mrežni priključak.](pavouk/03-panel.jpg)
4. [Proba na stolu. Na OLED-u se vidi PCM 384 kHz.](pavouk/04-oled.jpg)
5. [Povezan DAC u radu, pre zatvaranja kutije.](pavouk/05-proba.jpg)
6. [Kod mene na WHAMMY-ju. Na displeju PCM 44,1 kHz.](pavouk/06-whammy.jpg)

Na [mojoj slici od 7. jula 2024, Mikorist #277](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/12/#comment-855006), DAC je na pojačalu za slušalice WHAMMY. Između njih četiri centimetra interkonekta. Na displeju piše 44,1 kHz. Na ranijoj slici kod Nixija piše 384 kHz. Kad sam u decembru 2026. snimao događaje na Dellu, išlo je 48 kHz. Tri prilike. Da sam ostavio samo slike bez datuma, sad bih i sam morao da pogađam šta sam kad pustio.

Fotografije 1 do 5 © Nixie. Fotografija 6 © Mikorist. Objavljeno uz dozvolu autora. [Galerija i ZIP](https://linux.diyaudio.rs/dac/#moj-pavouk)

## Metalni Pavouk koji danas slušam

U julu mi na WHAMMY-ju stoji crna plastična kutija. U septembru na istom mestu srebrna. Čovek bi rekao da smo samo preselili elektroniku. Onda nađem šta je [Nixi napisao 26. avgusta 2024. na Hi-Filesu, #519](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857534). Plastični uzima nazad sebi, a ovaj u metalnoj kutiji ide meni. Ista zamisao, malo veći displej. Za kutiju kaže [da je kineska, #524](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857551).

[Trećeg septembra Nixie pokazuje završen DAC, #526](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858071). Leonardo je obradio prednju ploču za prekidač i displej i napravio prozorče od klirita. [Petog septembra kačim sliku kod mene, #528](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858168). A [31. oktobra, #584](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/24/#comment-861528), pored malenog Fosi V3 i ovaj moj DAC ispade grdosija.

[![Završeni Pavouk odozgo](pavouk/20-metal.jpg)](pavouk/20-metal.jpg)

- [Pre obrade prednje ploče](pavouk/13-metal.jpg)
- [Unutrašnjost metalne kutije u avgustu](pavouk/14-metal.jpg)
- [USB, činčevi i mrežni priključak](pavouk/15-metal.jpg)
- [Završena prednja ploča, 3. septembar](pavouk/16-metal.jpg)
- [Pogled spreda u otvorenu kutiju](pavouk/17-metal.jpg)
- [Pogled sa zadnje strane](pavouk/18-metal.jpg)
- [Izlazna pločica sa strane](pavouk/19-metal.jpg)
- [Završeni Pavouk odozgo](pavouk/20-metal.jpg)
- [Kod mene na WHAMMY-ju, 5. septembar](pavouk/21-metal.jpg)
- [Između Fosi V3 i WHAMMY-ja, 31. oktobar](pavouk/22-fosi.jpg)


Fotografije sa stola © Nixie. Fotografije na WHAMMY-ju © Mikorist. Objavljeno uz dozvolu.

Za starije serije Nichicona i ELNA elektrolita obično se raspitamo kod majstora na KupujemProdajem. Kad treba, naručujemo i sa Mousera i HiFi Collectivea. A oni svileni kondovi stvarno imaju svilu. Kod [ELNA SILMIC II](https://www.tech.juaneda.com/download/Elna_Silmic_II.pdf) svilena vlakna su u papiru separatora. Koja je tačno serija svakog elektrolita u ovoj kutiji ne bih pogađao sa slike.

### Šta zvoni kad muzika ne svira

Kad mi je Nixi pravio DAC, posebno sam ga zamolio da izmeri trafo. U ispravljaču su Schottky diode, elektroliti su ELNA. Za januarski primerak Nixi je zabeležio i snagu torusa motanog po narudžbini, 10 VA, i kako je odredio prigušenje. Onih osam žutih desno na prvoj pločici su sprežni kondenzatori na izlazu, po četiri za svaki kanal.

Kad dioda prestane da provodi, rasipna induktivnost trafoa i parazitne kapacitivnosti mogu da zazvone. Na osciloskopu lepo vidiš na kojoj frekvenciji i koliko traje dok se ne smiri. E sad, mogu ja da prepišem sa neke šeme 100 oma i 100 nanofarada. Samo što onaj čovek na šemi nije merio moj trafo. [NIXIE62 je 29. januara 2024. u poruci #7909](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964) napisao kako je odredio snubere za sekundare baš ovog torusa. Koristili smo [Quasimodo koji je napravio Mark Johnson](https://www.diyaudio.com/community/threads/simple-no-math-transformer-snubber-using-quasimodo-test-jig.243100/). Pobudiš namotaj i na osciloskopu pratiš šta se događa sa zvonjenjem dok podešavaš prigušenje.

U gotovom ispravljaču ulaze u račun i diode, filtracija, ESR elektrolita, raspored vodova, kuda se vraćaju struje i gde je vezana masa. Ako si to sklepao, džaba ti trafo od pola plate. [NIXIE u temi o GM70, #120 od 22. novembra 2023.](https://www.diyaudio.rs/topic/10786-gm70/?comment=450305&do=findComment), pominje PSUD2 za simulaciju napajanja. Za ovaj DAC imam opis merenja Quasimodom. Nemam sačuvanu simulaciju, konačne vrednosti R i C ni slike sekundara pre i posle prigušenja.

Čekaj, je l’ bruji kutija ili bruji iz zvučnika? Meni je to prvo pitanje, a mi se već raspravljamo kog je oblika gvožđe.

Kod metalne šasije gledam i kako je izvedeno zaštitno uzemljenje. Za prvu, plastičnu kutiju Nixi je dokumentovao kako je urađen trafo. Tu su uzemljen elektrostatički štit između primara i sekundara i poseban magnetni oklop. [EMI/RFI filter](https://www.mouser.com/pdfDocs/schaffner-engineers-guide-designing-emi-filters1-13-17.pdf) služi za smetnje koje se prenose vodovima. [DC blocker](https://sound-au.com/articles/xfmr-dc.htm) ima smisla kad jednosmerna komponenta u mreži tera jezgro prema zasićenju. Za ta dva dodatka nemam podatak da su ugrađena kod mene.

I napojni kabl ima otpor, kontakte i putanju kojom si ga provukao pored drugih vodova. Sve to može da se proveri. Lakše je, naravno, kupiti kabl od tri kvadrata nego ustanoviti šta se događa u kutiji. A kad mi neko pokaže oscilogram, zanima me i gde je zakačio masu sonde. [Tektronix objašnjava zašto se zaštitno uzemljenje osciloskopa ne prekida.](https://www.tek.com/en/documents/application-note/three-facets-floating-measurement-solutions)

## Linux kaže 32 bita. U kutiji ih je 18.

Oba podatka su tačna. U našoj probi Chrome je predao F32LE, a ALSA radila u S32_LE. Prvi je zapis sa pokretnim zarezom, drugi je celobrojni. [USB interfejs](https://www.amanero.com/site/combo384.html) ima svoje formate. Iza njega je [AD1865](https://www.analog.com/media/en/technical-documentation/obsolete-data-sheets/AD1865.pdf) sa po jednim 18-bitnim pretvaračem po kanalu. Mnogo je zanimljivije šta je ostalo od konkretnog uzorka dok je stigao do njega.

### Koliko različitih vrednosti stigne do čipa?

[Proba sa 16, 18 i 24 bita](https://linux.diyaudio.rs/dac/#word-lab)

Uzmimo dva susedna pozitivna 24-bitna broja, 0x123450 i 0x123451. Ako zadržimo gornjih 18 bita, oba daju 0x048D1. Na ulazu su različiti. Posle odbacivanja šest najnižih bitova su isti. Tako radi ovaj računski primer, bez zaokruživanja ili dithera. Na ploči još nismo snimili podatke ni latch signal.

Sa CD-a dolazi 16 bita po kanalu. Pri pravilnom poravnanju i dopuni nulama svih 16 mogu da stanu u 18. Da li su zaista ostali isti kroz plejer, mikser i USB proverava se poznatim nizom. Ni širina reči ni natpis na displeju ne daju taj odgovor. Isto važi za DSD. Interfejs može da ga prijavi, a za ovu ploču ovde opisujemo samo PCM.

U razgovoru se često sve to skrati na R-2R. U dokumentaciji za AD1865 piše da kombinuje segmentni dekoder i R-2R mrežu. I ono naše „direktno na RCA“ ima objašnjenje. I/V pretvaranje i pojačavač već postoje u čipu, a na izlazu su sprežni kondenzatori.

## Snimak sa osciloskopa i jedan račun

U istoj temi u kojoj smo prepričavali slušanje [NIXIE62 je u poruci 4750](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092199) stavio jedan do drugog snimke za Topping D10s i Pavouk AD1865. Zadato je 20 kHz, 24 bita, 96 kHz preko USB-a. U [poruci 6818](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368936) su još dva priloga, sada sa različitim frekvencijama tona i uzorkovanja. Obe objave prethode sklapanju mog malog DAC-a.

Ako je do pretvarača zaista stiglo 96 kHz, na jedan period tona od 20 kHz dolazi u proseku 4,8 uzoraka. Za pet perioda puna 24 uzorka. Na izlazu koji zadržava vrednost do sledećeg uzorka očekujemo i spektralnu sliku na 96 − 20 = 76 kHz. Treći harmonik istog tona bio bi na 60 kHz. Ako to dvoje strpamo zajedno pod izobličenja, upropastili smo merenje.

To je predviđanje iz [modela na slici 14 u MT-013](https://www.analog.com/media/cn/training-seminars/tutorials/mt-013.pdf). Za proveru nam trebaju poznat propusni opseg instrumenta i dovoljno brza akvizicija. ADC na 96 kHz pokriva samo do 48 kHz. Za 76 kHz treba nam veći opseg i odgovarajući antialias filter. Ni izgled krive ni ime slike ne govore koliki je THD+N ovog primerka.

### Šest slika sa osciloskopa. Prvo pogledaj skalu.

[NIXIE62, #4750, 9. avgust 2022.](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092199) Zadat je sinus od 20 kHz pri 24 bita i 96 kHz. Žuto je signal u vremenu, crveno spektar. Vremenska baza je na oba snimka 50 µs po podeljku. Za crvenu krivu jedan podeljak na drugoj slici vredi pet puta više nego na prvoj. Bez čitanja skale dobiješ poređenje dva crteža.

[![Topping D10s · 2,03 V RMS · FFT 100 mV/podeljak](pavouk/07-topping.jpg)](pavouk/07-topping.jpg)

Topping D10s · 2,03 V RMS · FFT 100 mV/podeljak

[![Pavouk AD1865 · 2,20 V RMS · FFT 500 mV/podeljak](pavouk/08-ad1865.jpg)](pavouk/08-ad1865.jpg)

Pavouk AD1865 · 2,20 V RMS · FFT 500 mV/podeljak

[NIXIE62, #6818, 5. jun 2023.](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368936) Ton i format prepisani su iz naziva priloga. Na prvom je zadato 10 kHz, na drugom 20 kHz. Brojač osciloskopa daje sopstvenu procenu. Ni pobuda ni vremenska baza nisu iste.

[![Pavouk AD1865 · 10 kHz, 24/96 · 50 µs/podeljak](pavouk/09-pavouk.jpg)](pavouk/09-pavouk.jpg)

Pavouk AD1865 · 10 kHz, 24/96 · 50 µs/podeljak

[![PCM63 · 20 kHz, 24/192 · 20 µs/podeljak](pavouk/10-pcm63.jpg)](pavouk/10-pcm63.jpg)

PCM63 · 20 kHz, 24/192 · 20 µs/podeljak

[NIXIE62, #4757](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092243) i [#4758](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092250), 9. avgust 2022. Isti DDDAC1794, prvo preko kondenzatora, zatim preko izlaznog transformatora. Sa ekrana čitam 1,15 i 2,10 V RMS. Račun 20 log₁₀(2,10/1,15) daje oko 5,23 dB razlike u naponu. Eto zašto bih pre slušanja izjednačio nivoe. Koliko je glasno sviralo kod Nixija tog dana ne možeš da pročitaš sa ovih slika.

[![DDDAC1794 · izlaz preko kondenzatora · 1,15 V RMS](pavouk/11-dddac.jpg)](pavouk/11-dddac.jpg)

DDDAC1794 · izlaz preko kondenzatora · 1,15 V RMS

[![DDDAC1794 · Cinemag 600:600 Ω · 2,10 V RMS](pavouk/12-cinemag.jpg)](pavouk/12-cinemag.jpg)

DDDAC1794 · Cinemag 600:600 Ω · 2,10 V RMS

Snimci © NIXIE62, uz dozvolu autora. Na svih šest je audio izlaz. Nijedan ne prikazuje zvonjenje sekundara mog trafoa.

U temi o Linuxu sam 24. decembra 2026. napisao da je DAC tehnički savršeno napravljen [Mikorist, #836](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480530&do=findComment). Trag koji sam snimio dan ranije pokazuje šta je radio računar. Na činčevima nisam merio ni šum ni izobličenje. Snimci iz 2022. i 2023. stariji su od oba primerka iz 2024.

[NIXIE, #837, istog dana](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480531&do=findComment), opisuje kako mu se slažu različite pločice i prijemnici. Njemu Amanero zvuči mekše. Kad pominje 16 bita i 96 kHz uz PCM56, govori o Mirovoj pločici. To je drugi sklop. U ovom Pavouku je AD1865N-K.

Na [diyAudio.com sam se umešao u priču u #4754](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092236) i [#4756](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092239). Godinu dana kasnije opet u [#6819](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368959). Na Hi-Filesu su ostale fotografije, na diyAudio.rs priča kako je sprava završila kod mene. Ne moramo Nixi i ja da se složimo oko toga šta lepše svira. Zato i kačimo slike, šeme i merenja da svako može da pogleda. Za mene je ovo haj-end ručni rad. A društvo je isto, ovde i napolju. Audio ludaci.

### Sto ljudi, dvesta ušiju

[Petog juna 2023. sam na diyAudio.com, #6819](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368959), podsetio Nixija da smo jednom nas trojica sedeli i slušali izlaz sa moje matične ploče i PCM63P. Nismo uspeli da ih razlikujemo. E sad, što bih tu poruku preskočio?

[Sedmog septembra 2024. na Hi-Filesu, #542](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858229), već pišem kako mi Pavouk svira na mom Linuxu. A [18. septembra, #552](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/23/#comment-858581), zašto sam se odlučio za njega. Dve godine sam slušao PCM63. Izmenjao sam na njemu najmanje deset operacionih pojačavača. Nixi mi je davao i AD1862 da slušam. Kod AD1865 mi je najviše legao bas. I na kraju mi se najviše dopalo ono što izlazi direktno iz samog čipa.

Slušao sam razne DAC-ove od 400 do 5.000 evra. Ovaj u metalnoj kutiji je meni priča za sebe. I posle svih ovih tabela i oscilograma pitaš me kako svira. Analogno. Sto ljudi, dvesta ušiju.

## Šta su merili u Nišu

[Ana Đorđević, Marko Jelenković i Marko Ličanin, IEEESTEC 2010](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=177). Pustili su sinusni signal promenljive frekvencije u trajanju od 20 sekundi. Merili su električnu vezu i odziv prostorije sa integrisanim karticama i eksternom M-Audio ProFire 610. Od 20 snimaka po postavci uzeli su najraniji za referencu i izračunali pomeraj preostalih 19. Na toj postavci eksterna kartica imala je manje pomeraje. Ako svih 20 zakasni isto, ovakva relativna mera biće nula iako ceo sistem kasni.

[Jelenković, Ćirić, Ličanin i Đorđević, ETRAN 2011](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=125). Poravnali su početke odziva i pogledali koliko se razlikuje talasni oblik. Razlika je ostala i posle poravnanja. Za našu probu to znači da se čuvaju i original i poravnata kopija. Ako sačuvamo samo drugu, izbrisali smo podatak koji smo došli da izmerimo.

[Marko Ličanin, Dejan Ćirić, Darko Mihajlov i Momir Praščević, ETRAN 2021, AK1.4](https://www.etran.rs/2021/zbornik/Papers/004_AK_1.4.pdf#page=3). Ekipa sa Elektronskog fakulteta i Fakulteta zaštite na radu Univerziteta u Nišu snimala je impulsni odziv prostorije na Raspberry Pi 4. Dve putanje, sa grafičkim okruženjem i bez njega, po deset snimaka u svakoj od četiri varijante. Ove četiri srednje vrednosti su sa slike 4, strane 3 i 4 rada.

| Putanja merenja | GUI uključen | GUI isključen | Razlika srednjih vrednosti |
|---|---|---|---|
| INMP441, MEMS preko I²S | 25,473 ms | 13,383 ms | 12,090 ms |
| BeyerDynamic, Tascam US-1x2 preko USB-a | 47,771 ms | 13,442 ms | 34,329 ms |

Prvo čitam tabelu po redovima. Za MEMS je srednji pomak manji za 12,090 ms, za putanju preko Tascama za 34,329 ms. Te razlike u poslednjoj koloni izračunali smo iz objavljenih proseka. U svakoj seriji od deset snimaka najraniji odziv je njena sopstvena nula. Kod Tascama preko istog interfejsa idu i reprodukcija i snimanje (odeljak II B, slika 2). Porede se dve cele postavke. Iz razlike zaokruženih proseka ne možemo izdvojiti kašnjenje USB-a.

Sad čitam kolonu „GUI isključen“ odozgo nadole. 13,442 ms − 13,383 ms = 0,059 ms = 59 µs. Na Dellu sa R5.1 je samo jedna od 3.749 ponovnih predaja USB audio zahteva trajala toliko. Bar polovina je završena za najviše 12 µs, a 99% za najviše 34 µs. Pod dodatnim opterećenjem maksimum je bio 55 µs u 3.702 predaje.

[![Niš i Dell. U Nišu je 59 µs razlika dva proseka, na Dellu najduža ponovna predaja USB zahteva.](https://linux.diyaudio.rs/media/59us-sr.png)](https://linux.diyaudio.rs/dac/#dva-merenja)

[Infografika sa stvarnim USB podacima i rezultatima iz Niša](https://linux.diyaudio.rs/dac/#dva-merenja) · [PNG](https://linux.diyaudio.rs/media/59us-sr.png) · [CSV](merenja-2026-12-23.csv)

U Nišu je to razlika dva proseka. Na Dellu je to najduži interval između dve xHCI oznake za isti zahtev, giveback i sledeće enqueue. Podudarile su se cifre. Da bismo saznali šta izlazi iz DAC-a, morali bismo da merimo i na njegovim analognim izlazima.

Kad su isključili grafičko okruženje, promenili su i način pokretanja skripte. Sa desktopa su prešli na SSH. Na Dellu bih u obe probe pokrenuo istu skriptu iz istog SSH terminala i menjao samo stanje grafičkog okruženja. To još nisam probao. Za brisanje Xfce-a iz distribucije trebaće malo više od tuđeg grafikona.

## ETF, FTN i ostali radovi iz Srbije

Kad se u radu pominje DAC, vredi pogledati blok šemu. Na jednoj slici DAC je predmet ispitivanja. Na sledećoj samo pobuđuje zvučnik preko kog neko meri salu.

- [Dragana Šumarac Pavlović, Praktikum iz elektroakustike, ETF Beograd, 2013](https://www.etf.bg.ac.rs/uploads/files/udzbenici/Praktikum_iz_elektroakustike.pdf#page=81). Na slici V7.7 vidi se šta tačno povezuje audio interfejs kad se meri impedansa zvučnika. Ako promenimo mesto na kom vraćamo signal, promenili smo i predmet merenja.
- [Dušica Lukić, Merenje koeficijenta difuznosti refleksija, ETF Beograd, INFOTEH 2010](https://infoteh.etf.ues.rs.ba/zbornik/2010/radovi/F/F-13.pdf). MLS pobuda i impulsni odziv fizičkog modela prostorije. Povratni signal sadrži i prostor kroz koji je prošao.
- [Jovana Protić, Miloš Bjelić i Miomir Mijić, ETF Beograd, INFOTEH 2018](https://infoteh.etf.ues.rs.ba/zbornik/2018/radovi/RSS-1/RSS-1-2.pdf). Softver za merenje pokrivanja direktnim zvukom u sistemima za ozvučavanje. Položaj mikrofona ulazi u rezultat. Za poređenje dve verzije kernela prvo bih zatvorio električnu petlju.
- [Đorđe Panin i saradnici, ETF Beograd, INFOTEH 2019](https://infoteh.etf.ues.rs.ba/zbornik/2019/radovi/SUP/SUP-3.pdf). Robotska ruka, pobuđivač, mikrofon i AD/DA interfejs za ispitivanje muzičkih instrumenata. Odavde bih pozajmio disciplinu ponovljivog položaja i automatizovan redosled proba.
- [Milan Vuletić, FTN Novi Sad, završni rad, 2018](https://www.rt-rk.uns.ac.rs/sites/default/files/%D0%B7%D0%B0%D0%B2%D1%80%D1%88%D0%BD%D0%B8-%D1%80%D0%B0%D0%B4-%D0%9C%D0%B8%D0%BB%D0%B0%D0%BD-%D0%92%D1%83%D0%BB%D0%B5%D1%82%D0%B8%D1%9B_0.pdf). U poglavlju o verifikaciji USB-C platforme Cirrus Logic CDB46L60-A1 menjaju se režimi, formati i sistemi Windows 7, Windows 10, Mac OS X i Linux. Na slici 8 vidi se i APx. Najbliže onome što nam treba za uporednu proveru podrške. Tu nema naše P99 raspodele.
- [Bogdan Todorović, FTN Novi Sad, 2026](https://zbornik.ftn.uns.ac.rs/index.php/zbornik/article/download/4447/4001/14838). Uređaj za snimanje zvuka sa STM32 mikrokontrolerom. Snimanje, WAV na kartici, reprodukcija, pojačavač LM4871. Zgodan primer koliko različitih sklopova učestvuje i kad preskočimo PC.
- [Dejan Ćirić, Audio sistemi, Elektronski fakultet u Nišu](https://cit2018.elfak.ni.ac.rs/files/2-course/IAA_02_Audio_sistemi_ppt.pdf) i [Digitalna obrada zvuka, RAF](https://raf.edu.rs/citaliste/clanci/multimedija/digitalna-obrada-zvuka/). Za početak o uzorkovanju, harmonijskim i intermodulacionim izobličenjima. Ovo je nastavni i uvodni materijal.

## Hrvatska i Bosna i Hercegovina

- [Hrvoje Domitrović, Kristian Jambrošić i Marko Horvat, Automatika 51(3), 2010, str. 284 do 292](https://hrcak.srce.hr/61551). Za sisteme sa redukcijom protoka podataka uvode složen signal i model sluha. To menja izbor testa za kodek. Za proveru jednakosti dve PCM reči ipak je dovoljno poređenje njihovih vrednosti.
- [Domitrović, Jambrošić i Antonio Petošić, Prijenos zvuka, FER Zagreb, 2018](https://www.fer.unizg.hr/_download/repository/Prijenos_zvuka_SKRIPTA_W9Antzapred.pdf). Kvantizacija, prenos i ocenjivanje kvaliteta prema originalu. Kome promakne razlika između bitova po uzorku i bitova u sekundi, ovde ima odakle da krene.
- [Ivan Kožar, FER Zagreb, diplomski rad, 2024, odeljak 5.4](https://repozitorij.fer.unizg.hr/theses/fer%3A12439/show-file/0). Uređaj sa koštanom provodljivošću koristi WM8994. U istom kolu su 24-bitni pretvarači, DSP i mikser. Sam podatak o broju bita ne otkriva kroz šta je signal prošao.
- [ARTA Handbook, Heinrich Weber i Ivo Mateljan](https://www.artalabs.hr/AppNotes/ARTA%20Handbook%20Version%202.4%20English.pdf#page=34). Pre merenja uređaja vratiti izlaz merne kartice na njen ulaz i proveriti nivoe. Tako saznajemo šta meri sama postavka. Ako je ulaz preopterećen, upravo smo izmerili kako klipuje naš instrument.
- [Almir Bešić, Grafitni klavir, ETF Sarajevo, 2016](https://people.etf.unsa.ba/~esokic/zavrsni/2016BESIC.pdf). Odabir nota, obrada uzoraka i 8-bitni PCF8591P. Broj mogućih izlaznih kodova je 256. Primer na kome se vidi zašto širi izvorni fajl sam po sebi ne daje više izlaznih nivoa.

## Šta može pošteno da se uporedi

Na papiru je lako pobediti. Uzmeš svojih pet mikrosekundi, nađeš nekome sedam milisekundi i podeliš. Pre deljenja bih ipak proverio gde je ko uključio štopericu.

| Izvor | Šta je mereno | Kako čitam rezultat |
|---|---|---|
| [diyaudio.rs Linux, Dell, 48 kHz](https://linux.diyaudio.rs/bit-perfect/#grafikon) | Od buđenja uparene xHCI niti do njenog izvršavanja. P99 pod opterećenjem 5 µs, maksimum 23 µs. | U 6.234 od 6.286 događaja čekanje je bilo do 5 µs. Preostala 52 su trajala duže. Snimanje pod teretom trajalo je 10,003 s. Račun obuhvata 9,871891 s. |
| [Isti Dell, USB zahtevi](merenja-2026-12-23.csv) | P99 ponovne predaje audio zahteva pao je sa 34 na 30 µs, a za povratne zahteve porastao sa 15 na 21 µs. | U jednom smeru kraće, u drugom duže. Iz jednog para proba ne proglašavam opterećenje korisnim za zvuk. |
| [Cucinotta, Faggioli i Bagnoli, LAC 2011, tabela 1](https://retis.santannapisa.it/~tommaso/publications/LAC-2011.pdf) | JACK bez klijenata, 128 uzoraka na 96 kHz. Nominalni period 1.333,33 µs. Objavljeni maksimumi za CFS i FIFO su 1.555 i 1.423 µs. | Gledaju razmak između ciklusa drajvera pri različitim politikama raspoređivanja. Štoperica im radi i dok se čeka naredni period. |
| [Linux-Sound, tabela 1](https://wiki.linuxaudio.org/wiki/jack_latency_results), [postupak](https://wiki.linuxaudio.org/wiki/jack_latency_tests) | Edirol UA-25, JACK u sinhronom režimu, dva perioda po 64 na 48 kHz. Dva rezultata su 7,88 i 7,87 ms. | Signal je otišao na izlaz i vratio se na ulaz. Za sličan broj kod nas moramo povezati izlaz i poznat ADC i izmeriti povratak. |
| [Dunn i Dennis, AES 1994](https://www.nanophon.com/audio/diagnose.pdf) | Kako vremenske greške pri konverziji menjaju spektar tona. Kod sinusne modulacije takta mogu se tražiti bočne komponente. | Za proveru na našem DAC-u treba izmeriti takt ili analogni izlaz uz poznat signal i odvojiti moguće uzroke bočnih komponenti. |
| [Ashihara i saradnici, Acoustical Science and Technology, 2005](https://www.jstage.jst.go.jp/article/ast/26/1/26_1_50/_article) | U testu sa prinudnim izborom između dve mogućnosti, za simulirani slučajni džiter na muzičkom materijalu prijavljuju prag reda nekoliko stotina ns kod uvežbanih slušalaca. | Taj prag važi za njihov eksperiment. Poređenje s čekanjem USB niti ne bi reklo da li iko čuje razliku. |

[USB Audio 2.0](https://usb.org/sites/default/files/Audio2_with_Errata_and_ECN_through_Sep_14_2026.pdf#page=39) opisuje kako asinhroni prijemnik javlja izvoru potreban tempo isporuke. Podaci stižu u paketima, dok pretvarač radi po svom taktu. U našem tragu vidimo audio OUT i feedback IN. Koliko se pomerila ivica takta u kutiji ostaje otvoreno pitanje.

[AudioLinux, Snakeoil OS, Windows i macOS](https://linux.diyaudio.rs/bit-perfect/#kako-se-poredimo-sa-drugim-sistemima) su u zasebnom pregledu. Ako neko već ima trag sa istog hardvera, istim krajnjim tačkama, opterećenjem i načinom računanja, takav rezultat može pored našeg. Za sada u pregledanim izvorima nisam našao takav par.

## Kako bih ponovio probu

Ovo je predlog naredne probe. Na stvarnom Dellu do sada smo snimali događaje u kernelu. Na analognom izlazu ove kutije još nemamo svoja merenja.

1. Kontrola. Isti Dell, port, kabl, DAC i nivo. Lokalni PCM poznatog sadržaja. Posebne serije na 44,1 i 48 kHz. Zapisati plejer, verziju sistema, način izlaza, format, period, broj perioda, glasnoću, DSP i opterećenje. U budućem testu dve verzije kernela zvaću K1 i K2. U objavljenom merenju A i B označavaju dve probe na istom kernelu, bez dodatnog posla i sa njim.

2. Ponavljanje. Za početak deset parova K1/K2 po 60 sekundi za svaki kernel, sa nasumičnim redosledom unutar para, zasebno u mirovanju i pod teretom. Ponoviti posle ponovnog pokretanja. Objaviti svaki par, broj događaja, P50, P99, P99,9, maksimum, XRUN i gubitke traga. Neispravan trag označiti i ponoviti.

3. Bitovi. Jedan poznat niz kroz direktan ALSA izlaz i kroz PipeWire. Snimiti I²S iza USB interfejsa i reči na ulazu AD1865 uz signal za upis. Proveriti kanale, poravnanje i svaki uzorak prema očekivanom formatu. Poseban niz menja samo šest najnižih bita 24-bitnog zapisa. Navesti na kojoj tački identičnost prestaje.

4. Analogni izlaz. Prvo izmeriti sopstveni šum i izobličenja merne petlje. Zatim isti signal kroz DAC, isto opterećenje i ulazni opseg. Snimiti nivo, odziv, šum, THD+N i spektar sa navedenim propusnim opsegom. Posebno prikazati audio opseg i širokopojasni snimak. Za kašnjenje koristiti sinhronizovanu referencu i uračunati ADC.

5. Slušanje. Izjednačiti nivoe na izlazu, sakriti koji sistem radi, nasumično menjati A i B i unapred odrediti broj pokušaja i kriterijum. Zapisati odvojeno da li sam pogodio šta svira i šta mi se više dopada.

## Ko je šta napisao na forumu

Broj uz nadimak vodi na poruku. Poseban link otvara stranu teme sa ostatkom razgovora. Navodnici označavaju kratke izvorne reči. Ostalo su sažeci. Nadimke sam ostavio kako ih koji forum prikazuje.

### Hi-Files · AD1865 DAC (blast from the past)

- [Nixie #91](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/4/#comment-845743) · 2024-01-28 · [strana 4](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/4/). Pet fotografija prvog primerka.
- [Mikorist #127](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/6/#comment-846164) · 2024-02-07 · [strana 6](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/6/). Citirao sam Nixijevih pet fotografija.
- [Mikorist #277](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/12/#comment-855006) · 2024-07-07 · [strana 12](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/12/). Plastični Pavouk na WHAMMY-ju.
- [Nixie #519](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857534) · 2024-08-26 · [strana 21](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/). Kome ide koji primerak.
- [Nixie #524](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857551) · 2024-08-26 · [strana 21](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/). Odakle je kućište.
- [Nixie #526](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858071) · 2024-09-03 · [strana 22](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/). Gotova metalna kutija i Leonardov rad na prednjoj ploči.
- [Mikorist #528](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858168) · 2024-09-05 · [strana 22](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/). Metalni Pavouk kod mene.
- [Mikorist #542](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/#comment-858229) · 2024-09-07 · [strana 22](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/22/). Kako mi svira na Linuxu.
- [Mikorist #552](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/23/#comment-858581) · 2024-09-18 · [strana 23](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/23/). Zašto mi se dopao AD1865.
- [Mikorist #584](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/24/#comment-861528) · 2024-10-31 · [strana 24](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/24/). Fosi V3, Pavouk i WHAMMY.

### diyAudio.rs · AD1865 / AD1862 / PCM63P NOS USB DAC (blast from the past)

- [NIXIE #1](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=419291&do=findComment) · 2022-05-24 · [tema](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/). Prva varijanta sa JLSounds karticom i Pavouk pločom.
- [NIXIE #6544](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453539&do=findComment) · 2024-01-28 · [str. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Sklapanje, AD1865N-K, trafo, ekran i mere kutije.
- [NIXIE #6547](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453545&do=findComment) · 2024-01-28 · [str. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Naponski izlaz i četiri paralelna sprežna kondenzatora po kanalu.
- [NIXIE #6548](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453546&do=findComment) · 2024-01-28 · [str. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Izvedba USB kartice i oscilatori.
- [Mikorist #6549](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453571&do=findComment) · 2024-01-29 · [str. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Na ponudu da se zatvori kutija odgovaram „ama kupljeno“.
- [NIXIE #6551](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453584&do=findComment) · 2024-01-30 · [str. 298](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/298/). Ispravka prve poruke o displeju. „Piše Ready“.
- [Mikorist #6559](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453726&do=findComment) · 2024-02-04 · [str. 299](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/299/). Prvi utisak o ovom primerku. „svira ovo bre sjajno.“
- [Mikorist #6580](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=453847&do=findComment) · 2024-02-06 · [str. 300](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/300/). Utisak o plastičnoj kutiji kod mene.
- [Mikorist #6597](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=454141&do=findComment) · 2024-02-11 · [str. 300](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/300/). Poređenje AD1862, PCM63 i AD1865. Za ovaj poslednji sam napisao „Više šećera“.
- [Mikorist #7062](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/?comment=461414&do=findComment) · 2024-09-18 · [str. 321](https://www.diyaudio.rs/topic/10517-ad1865-ad1862-pcm63p-nos-usb-dac-blast-from-the-past/page/321/). Zašto mi se dopala ova kombinacija USB ulaza i izlaza iz čipa.

### diyAudio.com · DAC AD1862: Almost THT, I2S input, NOS, R-2R

- [NIXIE62 #4675](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7088099) · 2022-08-04 · [str. 234](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-234). Pet uređaja, Mikin PCM63P-Y i lični izbor domaćina.
- [skrstic #4747](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092044) · 2022-08-09 · [str. 238](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-238). Ko je šta doneo, dve različite izvedbe Pavouka, pesme i način slušanja.
- [NIXIE62 #4750](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7092199) · 2022-08-09 · [str. 238](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-238). Topping D10s i Pavouk, signal 20 kHz pri 96 kHz.
- [mikorist #5815](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7196037) · 2022-12-07 · [str. 291](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-291). Zašto gledam šta je ispred čipa i šta je na analognom izlazu. Lični stav.
- [NIXIE62 #6818](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7368936) · 2023-06-05 · [str. 341](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-341). Prilozi za AD1865 i PCM63 sa različitim ispitnim signalima.
- [NIXIE62 #7909](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7582964) · 2024-01-29 · [str. 396](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-396). Pet fotografija, Pavouk, SiTime, oklop i Quasimodo.
- [mikorist #7923](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7584118) · 2024-01-30 · [str. 397](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-397). Odgovor na engleskom o novom domu za DAC.
- [mikorist #8001](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7591539) · 2024-02-06 · [str. 401](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/page-401). Komentar o Linuxu i zvuku. Tadašnji utisak, bez slepe probe.

### diyAudio.com · I2S to AD1865

- [Giordano #1](https://www.diyaudio.com/community/threads/i2s-to-ad1865.262991/post-4080571) · 2014-10-06 · [tema](https://www.diyaudio.com/community/threads/i2s-to-ad1865.262991/). Pitanje o dužini I²S reči za AD1865 na Raspberry Pi. Zasebna tema, drugi uređaj.

### diyAudio.rs · diyAudio.rs Linux OS

- [Mikorist #1](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438135&do=findComment) · 2023-02-22 · [tema](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Otvaranje teme. Prva poruka je kasnije ažurirana.
- [Mikorist #2](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438140&do=findComment) · 2023-02-22 · [tema](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Rani izbor kernela i PipeWire.
- [Mikorist #3](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438142&do=findComment) · 2023-02-22 · [tema](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/). Tadašnji spisak programa.
- [silentbob #199](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439172&do=findComment) · 2023-03-05 · [str. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). Raspberry Pi 4, RT i rtirq. Lični utisak.
- [Mikorist #216](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439282&do=findComment) · 2023-03-06 · [str. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). XanMod i spisak procesora.
- [asimze #219](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439291&do=findComment) · 2023-03-07 · [str. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). Pitanje o AMD K10.
- [Mikorist #220](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439294&do=findComment) · 2023-03-07 · [str. 10](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/10/). Odgovor o Debian RT i Liquorixu.
- [Mikorist #639](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461069&do=findComment) · 2024-09-04 · [str. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Ispravka i proba na dve mašine i u VM.
- [ajeto #642](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461076&do=findComment) · 2024-09-04 · [str. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Posle ispravke ista greška.
- [mutayu #646](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461083&do=findComment) · 2024-09-04 · [str. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Ponovljen pokušaj na drugom flešu.
- [Mikorist #647](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461096&do=findComment) · 2024-09-05 · [str. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). UEFI režim za tadašnju sliku.
- [mutayu #652](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=461107&do=findComment) · 2024-09-05 · [str. 30](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/30/). Rezultat ponovne probe.
- [Mikorist #718](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=469937&do=findComment) · 2025-09-11 · [str. 33](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/33/). Amanero, D10s i JLSound na Debianu 12.
- [Mikorist #726](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=470010&do=findComment) · 2025-09-17 · [str. 33](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/33/). Identifikacija USB uređaja.
- [Mikorist #727](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=470011&do=findComment) · 2025-09-17 · [str. 34](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/34/). ALSA i PipeWire sa WirePlumberom.
- [Mikorist #822](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=477589&do=findComment) · 2026-08-29 · [str. 38](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/38/). Amanero i direktan ALSA izlaz.

### diyAudio.rs · PC kao izvor zvuka - tema MK II

- [Mikorist #2409](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=440287&do=findComment) · 2023-03-19 · [str. 110](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/page/110/). XMOS i USB na Linuxu.

## Radovi i literatura po naslovu

Naslovi su navedeni u originalu ili latinicom. Uz rad na ćirilici ostavio sam vezu do izvornog dokumenta. Naziv ustanove ili sajta koristim tamo gde nisam mogao da proverim lični potpis.

- Ana Đorđević, Marko Jelenković, Marko Ličanin. [Ispitivanje latencije prilikom merenja impulsnog odziva prostorije kao akustičkog sistema](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=177). IEEESTEC, Niš, 2010, III i IV.
- Marko Jelenković, Dejan Ćirić, Marko Ličanin, Ana Đorđević. [Ponovljivost merenja impulsnog odziva prostorije](https://www.elfak.ni.ac.rs/downloads/nnv/202021-01/ana-licanin-zahtev-istrazivac-pripravnik.pdf#page=125). ETRAN, Banja Vrućica, 2011, sl. 5 i 6.
- Marko Ličanin, Dejan Ćirić, Darko Mihajlov, Momir Praščević. [Analiza upotrebljivosti ekonomičnog audio hardvera prilikom snimanja impulsnih odziva prostorije](https://www.etran.rs/2021/zbornik/Papers/004_AK_1.4.pdf#page=3). ETRAN 2021, AK1.4, sl. 4, str. 3 i 4.
- Dragana Šumarac Pavlović. [Praktikum iz elektroakustike](https://www.etf.bg.ac.rs/uploads/files/udzbenici/Praktikum_iz_elektroakustike.pdf#page=81). ETF Beograd, 2013, V7.7, ISBN 978-86-7225-053-4.
- Dušica Lukić. [Merenje koeficijenta difuznosti refleksija](https://infoteh.etf.ues.rs.ba/zbornik/2010/radovi/F/F-13.pdf). INFOTEH Jahorina, 2010, F-13, 1051-1055.
- Jovana Protić, Miloš Bjelić, Miomir Mijić. [Softver za merenje pokrivanja direktnim zvukom u sistemima za ozvučavanje](https://infoteh.etf.ues.rs.ba/zbornik/2018/radovi/RSS-1/RSS-1-2.pdf). INFOTEH Jahorina, 2018, RSS-1-2.
- Đorđe Panin, Aleksandar Jocić, Nikola Knežević, Miloš Bjelić, Kosta Jovanović, Dragana Šumarac Pavlović. [Realizacija automatizovanog sistema za snimanje akustičkih karakteristika muzičkih instrumenata sa rezonatorskom kutijom pomoću robotske ruke](https://infoteh.etf.ues.rs.ba/zbornik/2019/radovi/SUP/SUP-3.pdf). INFOTEH Jahorina, 2019, SUP-3, sl. 2.
- Milan Vuletić. [Realizacija upravljačke korisničke sprege za kontrolu softvera za snimanje i uređivanje zvuka](https://www.rt-rk.uns.ac.rs/sites/default/files/%D0%B7%D0%B0%D0%B2%D1%80%D1%88%D0%BD%D0%B8-%D1%80%D0%B0%D0%B4-%D0%9C%D0%B8%D0%BB%D0%B0%D0%BD-%D0%92%D1%83%D0%BB%D0%B5%D1%82%D0%B8%D1%9B_0.pdf). FTN Novi Sad, 2018, sl. 8.
- Bogdan Todorović. [Uređaj za snimanje zvuka sa STM32 mikrokontrolerom](https://zbornik.ftn.uns.ac.rs/index.php/zbornik/article/download/4447/4001/14838). Zbornik radova FTN Novi Sad, 2026, §3.5, DOI 10.24867/36BE15Todorovic.
- Dejan Ćirić. [Inteligentni audio algoritmi, 2. Audio sistemi](https://cit2018.elfak.ni.ac.rs/files/2-course/IAA_02_Audio_sistemi_ppt.pdf). Elektronski fakultet u Nišu.
- Računarski fakultet. [Digitalna obrada zvuka](https://raf.edu.rs/citaliste/clanci/multimedija/digitalna-obrada-zvuka/). RAF, Čitalište, Multimedija.
- Hrvoje Domitrović, Kristian Jambrošić, Marko Horvat. [Ocjena nelinearnih digitalnih audio sustava pomoću smanjenja transparentnosti uporabom složenog ispitnog signala](https://hrcak.srce.hr/61551). Automatika 51(3), 2010, 284-292, Hrčak ID 61551.
- Hrvoje Domitrović, Kristian Jambrošić, Antonio Petošić. [Prijenos zvuka](https://www.fer.unizg.hr/_download/repository/Prijenos_zvuka_SKRIPTA_W9Antzapred.pdf). FER Zagreb, 2018.
- Ivan Kožar. [Projektiranje naglavnog uređaja za reprodukciju zvuka tehnologijom koštane provodljivosti s aktivnim propuštanjem glasa](https://repozitorij.fer.unizg.hr/theses/fer%3A12439/show-file/0). FER Zagreb, 2024, §5.4.
- Almir Bešić. [Grafitni klavir](https://people.etf.unsa.ba/~esokic/zavrsni/2016BESIC.pdf). ETF Sarajevo, 2016, §5.
- Heinrich Weber, Ivo Mateljan. [ARTA Handbook](https://www.artalabs.hr/AppNotes/ARTA%20Handbook%20Version%202.4%20English.pdf#page=34). ARTA Labs, Prevod na engleski, Christopher J. Dunn.
- Tommaso Cucinotta, Dario Faggioli, Giacomo Bagnoli. [Low-Latency Audio on Linux by Means of Real-Time Scheduling](https://retis.santannapisa.it/~tommaso/publications/LAC-2011.pdf). Linux Audio Conference, 2011, tabela 1.
- Julian Dunn, Ian Dennis. [The Diagnosis and Solution of Jitter-Related Problems in Digital Audio Systems](https://www.nanophon.com/audio/diagnose.pdf). AES, 96th Convention, 1994.
- Kaoru Ashihara, Shogo Kiryu, Nobuo Koizumi, Akira Nishimura, Juro Ohga, Masaki Sawaguchi, Shokichiro Yoshikawa. [Detection threshold for distortions due to jitter on digital audio](https://www.jstage.jst.go.jp/article/ast/26/1/26_1_50/_article). Acoustical Science and Technology 26(1), 2005, 50-54, DOI 10.1250/ast.26.50.
- Linux-Sound. [JACK Latency tests](https://wiki.linuxaudio.org/wiki/jack_latency_tests). jack_delay, Fons Adriaensen.
- Linux-Sound. [Latency Measurement Results](https://wiki.linuxaudio.org/wiki/jack_latency_results). Tabela 1, USB 2 i USB 3.
- Analog Devices. [AD1865, Complete Dual 18-Bit Audio DAC](https://www.analog.com/media/en/technical-documentation/obsolete-data-sheets/AD1865.pdf). AD1865 Rev. 0.
- Amanero Technologies. [Combo384](https://www.amanero.com/site/combo384.html). USB, PCM, I²S, DSD.
- USB-IF. [Universal Serial Bus Device Class Definition for Audio Devices, Release 2.0](https://usb.org/sites/default/files/Audio2_with_Errata_and_ECN_through_Sep_14_2026.pdf#page=39). AudioStreaming, feedback endpoint.
- Next Electronics. [AD1865 based audio DAC with I2S input and voltage output](https://www.next.gr/circuits/audio/ad1865-based-audio-dac-with-i2s-input-and-voltage-output-c48388). Next.gr, C48388.
- Analog Devices. [MT-013, Evaluating High Speed DAC Performance](https://www.analog.com/media/cn/training-seminars/tutorials/mt-013.pdf). Sl. 14.
- mikorist. [Audiofilija, zmijsko ulje i infrastruktura zvuka](https://mikorist.com/audiofilija-zmijsko-ulje-i-infrastruktura-zvuka/). mikorist.com, 2026-05-14.
- mikorist. [Bolest digititisa](https://mikorist.com/bolest-digititisa/). mikorist.com, 2026-05-30.
- mikorist. [Zašto sam napravio svoj Linux za audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/). mikorist.com, 2026-09-05.

## Odakle je šta

Pregled izvora dopunjen 24. decembra 2026. Najpre su traženi radovi na srpskom, latinicom i ćirilicom, u zbirkama ETF-a, FTN-a, Elektronskog fakulteta u Nišu, ETRAN-a, IEEESTEC-a i INFOTEH-a. Zatim FER, Hrčak, ETF Sarajevo i međunarodni izvori za pitanja koja su ostala otvorena. Traženi su i D/A konverzija, USB audio, I²S, latencija, ponovljivost, impulsni odziv i džiter. Prednost imaju radovi sa opisanom postavkom i rezultatom. Nastavni materijali, tehnička dokumentacija i forumski zapisi imaju svoje mesto uz tvrdnju koju potkrepljuju.

Ovo je izbor javno dostupnih izvora koje sam mogao da proverim. Zaključci su ograničeni na opisane postavke. Deo priloga na forumima traži prijavu. Opis Pavouk logike potiče iz dostupnog opisa sklopa i [razgovora o I²S ulazu](https://www.diyaudio.com/community/threads/i2s-to-ad1865.262991/post-4080571). Originalna stranica sa šemom nije bila dostupna za proveru revizije ploče.

[Bolest digititisa](https://mikorist.com/bolest-digititisa/) · [Zašto sam napravio svoj Linux za audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) · [Audiofilija, zmijsko ulje i infrastruktura zvuka](https://mikorist.com/audiofilija-zmijsko-ulje-i-infrastruktura-zvuka/) · [Moj komentar na diyAudio.com](https://www.diyaudio.com/community/threads/dac-ad1862-almost-tht-i2s-input-nos-r-2r.354078/post-7591539) · [Kompletno merenje sa Della](BIT-PERFECT.md)
