# Od fleša do prvog albuma

[R5.4 na slikama](../screenshots/README.md) · [English](USB.en.md) · [Video, 35 sekundi](../assets/diyaudio-linux-r54-boot.mp4)

**Ako već vidiš radnu površinu i muzika svira sa fleša, računar se uspešno podigao.** Za probu je to dovoljno. Da sistem ostane na računaru posle vađenja fleša, idi na korak 4.

## 1. Fleš

Preuzmi [diya.iso i kontrolnu sumu](https://linux.diyaudio.rs/preuzimanje/). Običan fleš upiši pomoću programa balenaEtcher. Izaberi **Flash from file**, otvori **diya.iso**, pa **Select target**. Po nazivu i kapacitetu proveri da je odabran baš fleš. Upis briše sve na njemu. Pre toga sačuvaj podatke i isključi spoljne diskove sa muzikom. Pritisni **Flash!** i sačekaj proveru. Ako Windows ponudi formatiranje, odbij.

Ako već imaš pripremljen Ventoy, kopiraj ISO na njegovu particiju za slike. U Ventoy meniju ćeš posle izbora fleša otvoriti **diya.iso**. [Rufus i ostali načini upisa](https://linux.diyaudio.rs/instalacija/).

## 2. Kako da računar jednom krene sa USB-a

Uključi fleš dok je računar ugašen. Uključi računar. Na fabričkom Dell OptiPlex 3050 Micro, čim se pojavi Dell logo, pritiskaj **F12** otprilike jednom u sekundi. Na mnogim Intel NUC modelima na početku se pritiska **F10**. Na drugim mašinama potraži **Boot Menu** uz oznaku modela. Sa Librebootom ili drugim firmverom meni može da bude sasvim drugačiji.

Sada treba da vidiš spisak uređaja. Strelicama nađi naziv svog fleša. Ako je na UEFI računaru prikazan dvaput, odaberi **UEFI** uz ime fleša i pritisni **Enter**. Za ovu probu redosled pokretanja ostaje sačuvan kao i ranije.

| Šta vidiš | Šta dalje |
|---|---|
| Opet Windows | Fleš ostavi priključen. Uradi restart i počni da pritiskaš taster čim se pojavi znak proizvođača. |
| Meni se otvara, fleša nema | Priključi ga direktno u drugi USB priključak. Proveri da li je upisana slika i da li isti fleš podiže drugi računar. |
| Dell vidi disk, ali USB i dalje izostaje | Na fabričkom 3050 Micro pritisni **F2** pri uključenju. U **System Configuration > USB Configuration** pogledaj **Enable Boot Support** i da li je priključak omogućen. Zapiši prvobitno stanje. Na sopstvenoj mašini ako je podrška isključena, uključi je, sačuvaj sa **Apply**, izađi i ponovi F12. Ako je već uključena, izađi bez izmena. |
| Pojavi se greška ili poruka o zaštiti | Zapiši tačan tekst, model i način upisa fleša. Ne menjaj naslepo Secure Boot, režim kontrolera diska, TPM ili način podizanja postojećeg sistema. |
| Vidiš izbor jezika | Fleš je pokrenut. Izašao si iz menija firmvera. |

Ako vidiš meni za jezik, preskoči BIOS i nastavi odavde.[^1]

## 3. Hoću samo da probam

Na [prvom ekranu](../screenshots/uefi-language.jpg) izaberi **Srpski (latinica)**. Ako ga pustiš da odbroji, podići će se na engleskom. Na [drugom ekranu](../screenshots/uefi-bootmenu.jpg) izaberi **Pokreni diyaudio.rs Linux**. Na [radnoj površini](../screenshots/uefi-desktop.jpg) proveri mrežu, izaberi svoj DAC i smanji glasnoću pre prve pesme. Ako ti je proba dovoljna, stani ovde. U običnom Live režimu bez trajnog čuvanja izmene nestaju pri restartu.

Već sada možeš da pustiš album. Otvori **Programi → Multimedija → AP Web GUI**. Za izbor izlaza i fascikle pogledaj slike u vodiču.

[APlayer, USB DAC i izbor albuma](APLAYER.md) · [Telefon kao daljinski](APLAYER.md#telefon-kao-daljinski) · [mconnect](APLAYER.md#mconnect)

## 4. Hoću da ostane na disku

Prvo sačuvaj važne podatke na drugom uređaju, proveri kopiju i isključi disk sa kopijom. Otvori **Instalacija** na desktopu. Pojaviće se [instalater](../screenshots/uefi-installer.jpg).

**Standardna instalacija na ceo disk briše sve sa izabranog diska**, uključujući Windows, particije i muziku. Ako čuvaš postojeći sistem ili nisi siguran koji je disk, zatvori instalater pre potvrde. Na [slici izbora diska](../screenshots/uefi-disk.jpg) je virtuelni disk od 24 GiB. Proveri model i kapacitet svog diska.

Ako želiš uobičajenu instalaciju R5.6, na ekranu za GRUB ostavi praznu kućicu za izradu initramfs-a samo za taj računar. Tako ostaje opšti initramfs. Na sledećem ekranu ostavi swap fajl od 4096 MiB (4 GiB). ZRAM je dodatna opcija i podrazumevano je isključen.

Podrazumevani korisnik ostaje `diya`. Lozinke su iste kao u prethodnom izdanju. Ako želiš drugi nalog, napravi ga posle instalacije. Pri prvom pokretanju sa diska sistem sam pravi ključ za potpisivanje DKMS modula i lokalni testni TLS sertifikat. Oni ostaju isti pri svakom sledećem pokretanju te instalacije.

Prati korake instalatera do potvrde završetka. Pri restartu izvadi fleš kad dobiješ poziv. Sistem treba da se podigne i bez njega. Ikonica Instalacija ostaje zbog MX Snapshota. Zbog te ikonice ne pokreći instalaciju ponovo.

## 5. Hoću program

[Programi na klik, sa slikama](KORISCENJE.md#dodatni-programi-bez-konzole)

Web i Strawberry već rade. Za ostalo se poveži na internet. U meniju otvori odgovarajuću stavku, potvrdi **Instaliraj** i sačekaj završetak. Ako se traži administratorska lozinka, unesi je na računaru.

- **Programi > Mreža > Izaberi veb pregledač…** za Chrome ili Firefox ESR. Izabrani pregledač posle otvara linkove.
- **Programi > Mreža > Viber**. Ikonica je u meniju. Skripta sama proverava paket i raspakuje ga u /opt/viber.
- **Programi > Kancelarija > Instaliraj LibreOffice…** za Writer, Calc i Impress sa potrebnom Javom.

[Ostale aplikacije i ručno pokretanje](KORISCENJE.md) · [Šta se dogodilo Asimu](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=463080&do=findComment)[^2]

## Fusnote

[^1]: [Dell, F12 i F2](https://www.dell.com/support/kbdoc/en-us/000126121/access-uefi-bios-system-setup-from-windows-on-your-dell-system) · [OptiPlex 3050 Micro, USB Configuration](https://dl.dell.com/topicspdf/optiplex-3050-desktop_Owner%27s%20Manual_it-it.pdf#page=34) · [Intel NUC, meni F10](https://dlcdnets.asus.com/pub/ASUS/NUC/Intel_NUC_Kit/ASUS-NUC-Visual-BIOS-Update.pdf#page=7)

[^2]: [Mikorist #680](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=463080&do=findComment) · [Mikorist #829](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480520&do=findComment)

[Kako smo došli do ove verzije](ISTORIJAT.md)
