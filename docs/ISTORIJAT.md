**SRP · Srpski** | [ENG · English](ISTORIJAT.en.md)

# Od Linux.txt do R5.5

Ako ste došli po uputstvo, [ovde je put od fleša do prvog albuma](USB.md). Ovo je priča o tome kako smo do tog uputstva došli.

## Pre nego što sam napravio svoj Linux

Oko 2002. učestvovao sam u pravljenju malog Windowsa koji se podizao sa CD-a. Linux koristim od 2003. Godinama kasnije na audio forumu sam nabrajao Slax, MoviX i Puppy. U oktobru 2013. pišem kako da kreneš od minimalnog Ubuntua, dodaš šta ti treba i sačuvaš ga pomoću Remastersysa. Najduže mi je trajao jedan isti posao. Posle svake instalacije da se setim šta sam sve prošli put podesio.[^1]

Za rad na muzici koristio sam i Logic Pro na Macu. Kad je NIXIE tražio Linux za slušanje sa fleša, ploča je već bila snimljena. Trebalo je da ubodeš fleš, nađeš album i izabereš izlaz. Kad smo otvorili posebnu temu, već sam potrošio bar dvesta sati na sistem za sebe.[^2]

## Kako iz poruke iz 2023. preuzimamo R5.5

[Na sajtu](https://linux.diyaudio.rs/istorijat/#odluka)

U januaru 2023. sam napisao „Ima razbacano po forumu sve.“ U februaru sam otvorio temu i u prvu poruku stavio gde je ISO. Kad izađe nova verzija, menjam tu istu poruku. Čovek koji danas dođe po Linux teško da će krenuti od prve strane da čita osamsto odgovora da bi našao poslednji link.

Za istoriju je baš tu začkoljica. Ako gledate samo datum prve poruke, ispada da smo R5.5 imali još 2023. Za tadašnji spisak paketa otvorite treću poruku, a za postupak od 26. februara onu u kojoj sam okačio Linux.txt. Za ono što se danas instalira merodavni su oznaka izdanja, veličina slike i njen SHA256.[^3]

## Ugasim plejer, on se vrati. Šta je daemon?

[Na sajtu](https://linux.diyaudio.rs/sistem/#daemon)

Preko telefona ugasim APlayer. Prođu tri sekunde, evo ga opet. U jednoj minimalnoj postavci iz marta 2023. sam ga lično tako namestio. Da mi je tada neko uredno pobio sve „suvišne“ procese, morao bih da sednem da popravim ono što sam već napravio.

Daemon u Unixu je proces koji radi u pozadini. Naziv je stariji od Unixa. Fernando Korbato je objasnio da se njegova ekipa na projektu MAC na MIT-u setila Maksvelovog demona. Onaj iz fizike neumorno razvrstava molekule. Na računaru neko u pozadini čeka da mu stigne posao.

A ko je vratio plejer? To zavisi od toga ko ga nadgleda i šta mu je zadato kad se proces završi. Na R5.5 možeš da pogledaš komandom `systemctl show aplayer.service -p ActiveState -p Restart -p RestartUSec`. ActiveState kaže u kom je stanju servis, Restart pod kojim uslovima ga systemd ponovo pokreće, a RestartUSec koliko tada čeka. Tri sekunde su iz stare poruke. Za današnji sistem pročitaj šta piše na njemu.

Tada sam probao i bez grafičkog okruženja, samo sa telefonom. Na toj mašini nisam čuo razliku. Primetio sam nešto drugo. Servisi su se podizali za oko 25 milisekundi, a UPnP je još 15 do 20 sekundi tražio uređaje po kući. Štoperica zavisi od toga kad kažeš da je gotovo.[^4]

## Kutija za keks i ispravljač od pola kile

[Na sajtu](https://linux.diyaudio.rs/hardver/#adapter)

Ispravljač od 45 W se grejao, računar se povremeno gasio, čule su se smetnje. NIXIE mi predloži veći Dellov adapter. Stavim 240 W, procesor opet na 800 MHz. Posle prelaska na Libreboot video sam do 3,2 GHz. U poruci iz 2025. pominjem i7. U novijim logovima za merenja piše i5-7500T. Za običnu probu sa fleša ostavite fabrički firmver.[^5]

OptiPlex mi na stolu zauzima mesta koliko manja kutija za keks. Tih, brz, radi posao za sve pare. A kad sam hteo da ga sredim, najviše sam se bavio onim što stoji ispod stola.

Na nalepnici piše koliko adapter može da isporuči. Ostaje pitanje šta je Dell uspeo da pročita kad sam ga priključio. U tabeli za OptiPlex 3050, uz Micro sa procesorom od 35 W stoji spoljni adapter od 65 W. Onih 240 W u istoj tabeli je u koloni Tower. Moj adapter od 240 W sam nabavio naknadno.

Na GitHubu postoji čak i pločica za ovaj mali Dell. Autor projekta optiplower napaja 3050 Micro sa industrijskog izvora od 24 V i opisuje istih 800 MHz kad računar ne može da utvrdi raspoloživu snagu. Meni je pravljenje još jedne pločice bilo suviše komplikovano. Zato se u mojoj priči o Librebootu toliko provlači ispravljač.

Ako računar ostane na 800 MHz i pod opterećenjem, zapišite šta prijavljuje za adapter i probajte ispravan adapter predviđen za taj model. Sam takt u praznom hodu malo govori. Iz svoje probe ne mogu da zaključim koje serijske brojeve firmver prihvata, niti da li isto ograničenje postoji za Wi-Fi kartice.[^6]

## Koji je album nestao posle restarta?

[Na sajtu](https://linux.diyaudio.rs/zvuk/#biblioteka)

Asim je u aprilu 2026. hteo dve putanje u Album Playeru. Predložio sam po jednu u svaki red. Četiri dana kasnije javio je da to kod njega ne prolazi. Sledeća ideja je bila da plejer vidi jedan direktorijum, a ispod njega muziku sa oba diska.

Pustite po jednu pesmu sa svakog diska i zapišite obe putanje. Posle ponovnog pokretanja, pre osvežavanja biblioteke, otvorite ta ista dva fajla iz Thunara. Ako se prvi otvara, a drugog nema dok ne kliknete na disk, već znate šta da proverite. Da li je taj disk bio priključen na istu putanju kad je plejer popisivao muziku?

Ako oba fajla rade u Thunaru, pogledajte koji direktorijum Album Player čita i pod kojim korisnikom radi. Pristup vašeg naloga mrežnoj fascikli ne znači automatski da je vidi i servis. Tek kad su oba albuma dostupna plejeru, ponovite popis.[^7]

## Šta smo ono juče uradili oko pet?

[Na sajtu](https://linux.diyaudio.rs/razvoj/#juce)

Radio sam Android kernel. Znam šta tražim, znam da smo to radili juče oko pet, znam i da je u razgovoru. Dvadeset minuta vrtim sopstveni razgovor. Toliko o tome koliko mi je pomoglo što je sve sačuvano.

Na forumu sam u maju pisao o tome kako lokalnom modelu možeš da nađeš svoje stare tekstove pre nego što mu postaviš pitanje. U avgustu sam na blogu objasnio kako radim sa agentima. Evo zašto mi je bitno kojim redom nešto čitaju.

Četvrtog marta 2023. pišem šta mi se učinilo dok sam menjao kernele. Sedamnaest dana kasnije u drugoj temi ispravljam sebe oko grejanja procesora i pišem da više ne čujem neku bitnu razliku. Ako mi agent nađe samo prvu poruku, još će me ubediti da sam nešto dokazao.

Za R5.4 jedan posao je poređenje sadržaja dve slike. Drugi je da se iz čistog klona stigne do desktopa. Treći da se nađe slika mog DAC-a. Tu smo završili tako što smo po forumima tražili Nixija i mene. Našli smo i post u kome lepo piše ko je kome vratio plastičnu kutiju. Ko hoće da zna kako meni svira metalna, moraće još uvek mene da pita.[^8]

## Šta je provereno na prethodnim izdanjima

R5.4 sam instalirao na Dellu. Muziku sam slušao i pri maksimalnom opterećenju, bez prekida. [Brojevi iz USB proba](BIT-PERFECT.md) potiču sa R5.1 sa lokalnim izmenama. [Kako se prave i proveravaju nove slike](BUILD.md) i [koji DAC je na fotografijama](DAC.md) možete da proverite odvojeno.[^9]

## Fusnote i izvorne poruke

[^1]: [Mikorist #246](https://www.diyaudio.rs/topic/7632-it-razno/?comment=318650&do=findComment) · [Zašto sam napravio svoj Linux za audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/) · [Mikorist #36](https://www.diyaudio.rs/topic/55-linux-distribucija-za-audio-aplikacije/?comment=3461&do=findComment) · [Mikorist #95](https://www.diyaudio.rs/topic/591-linux/?comment=166615&do=findComment)

[^2]: [Mikorist #38](https://www.diyaudio.rs/topic/8185-koji-linux/?comment=303184&do=findComment) · [Mikorist #2037](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=438138&do=findComment) · [Nixijev fleš](https://linux.diyaudio.rs/istorijat/#nixie-usb)

[^3]: [Mikorist #1224](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=434946&do=findComment) · [Mikorist #3](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438142&do=findComment) · [Mikorist #130](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=438463&do=findComment) · [Mikorist #829](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480520&do=findComment)

[^4]: [Mikorist #1](https://www.diyaudio.rs/topic/10218-it-bele%C5%BEnica-mikumov-zabavnik/?comment=388406&do=findComment) · [Odgovor Fernanda Korbatoa](https://www.takeourword.com/TOW146/page4.html) · [MIT, CTSS, PSN 60](https://people.csail.mit.edu/saltzer/CTSS/CTSS-Documents/PSNs/psn-60.pdf) · [Mikorist #10](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441229&do=findComment) · [Mikorist #9](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441227&do=findComment) · [Mikorist #13](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441236&do=findComment) · [Mikorist #18](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/?comment=441246&do=findComment)

[^5]: [Mikorist #707](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=469795&do=findComment) · [Hardver i firmver](https://linux.diyaudio.rs/hardver/#libreboot)

[^6]: [Mikorist #707](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=469795&do=findComment) · [Dell, tabela napajanja na str. 3](https://i.dell.com/sites/csdocuments/shared-content_data-sheets_documents/en/optiplex-3050-towers-technical-specifications.pdf#page=3) · [jamwaffles/optiplower](https://github.com/jamwaffles/optiplower) · [Dva primerka sa i5-7500T](https://www.reddit.com/r/homelab/comments/11o0x5o)

[^7]: [Mikorist #803](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=475250&do=findComment) · [asimze #804](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=475322&do=findComment) · [Mikorist #805](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=475324&do=findComment)

[^8]: [Superinteligencija ne može da živi u chatu](https://mikorist.com/superinteligencija-ne-moze-da-zivi-u-chatu/) · [Mikorist #179](https://www.diyaudio.rs/topic/11186-informativne-objave-na-temu-ai/?comment=475961&do=findComment) · [Moj AI nema jedan prompt](https://mikorist.com/moj-ai-nema-jedan-prompt-ima-operativni-sistem/) · [Mikorist #249](https://www.diyaudio.rs/topic/11186-informativne-objave-na-temu-ai/?comment=477183&do=findComment) · [Mikorist #184](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=439095&do=findComment) · [Mikorist #2480](https://www.diyaudio.rs/topic/1044-pc-kao-izvor-zvuka-tema-mk-ii/?comment=440463&do=findComment) · [Mikorist #825](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480483&do=findComment) · [Mikorist #839](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480533&do=findComment) · [Nixie, Hi-Files #519](https://www.hi-files.com/forum/index.php?/topic/40702-ad1865-dac-blast-from-the-past/page/21/#comment-857534)

[^9]: [Mikorist #829](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480520&do=findComment) · [Zašto sam napravio svoj Linux za audio](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)
