**SRP · Srpski**  |  [ENG · English](KERNEL.en.md)

# Kernel i Live initrd

R5.6 koristi `7.3.9-5-liquorix-amd64`. U rootfs-u je predviđen jedan kernel sa pripadajućim modulima. Live `antiX/vmlinuz` i `antiX/initrd.gz` moraju poticati iz iste proverene generacije kao rootfs.

U prethodnom projektu `update_kernel.sh` koristio je antiX/MX alate `unpack-initrd` i `copy-initrd-modules` za prilagođavanje Live initrd-a. Redovan Debian initramfs nije automatska zamena za Live initrd.

Skripta `update_kernel.sh` proverava postoji li tačno jedan fajl kernela i odgovarajući direktorijum modula. Ne učitava pojedinačne module. Ne ažurira kernel niti prepisuje initrd. Prenos originalnog postupka na samostalni checkout zahteva zasebnu proveru u izdvojenom stablu, uključujući Live start, module za squashfs/overlay/ISO/loop i punu BIOS/UEFI matricu. Do tada build koristi već validirani kernel i initrd iz uparenog boot predloška.

## Šta je odlučeno posle merenja 23. decembra 2026.

Zadržavamo Liquorix 7.3.9-5 i proverena audio podešavanja. Na R5.1 sa lokalnim ispravkama, na Dellu OptiPlex 3050 Micro sa Amanerom Combo384 tokom PCM reprodukcije nismo ustanovili ponovljiv kvar koji bi opravdao poseban kernel. Ovim je eksperiment završen.

[Izveštaj sa metodom i ograničenjima](BIT-PERFECT.md) · [Raspodele pojedinačnih vremena](merenja-2026-12-23.csv) · [Šta znači 5 µs](https://linux.diyaudio.rs/bit-perfect/#pet-mikrosekundi)

Ako dođe do prekida, uz prijavu treba navesti tačan uređaj, putanju zvuka, frekvenciju, bafer i kako se kvar ponavlja. Promenu proveravamo pod istim uslovima sa postojećim i izmenjenim podešavanjima.
