# Kernel i Live initrd

Distribucija koristi poslednji kompatibilni Liquorix kernel. U rootfs-u je predviđen jedan kernel sa pripadajućim modulima. Live `antiX/vmlinuz` i `antiX/initrd.gz` moraju poticati iz iste proverene generacije kao rootfs.

U prethodnom projektu `update_kernel.sh` koristio je antiX/MX alate `unpack-initrd` i `copy-initrd-modules` za prilagođavanje Live initrd-a. Redovan Debian initramfs nije automatska zamena za Live initrd.

Obnovljeni `update_kernel.sh` trenutno radi samo neinvazivnu proveru kernela i modula. Ne ažurira kernel niti prepisuje initrd. Prenos originalnog postupka na samostalni checkout zahteva zasebnu proveru u izdvojenom stablu, uključujući Live start, module za squashfs/overlay/ISO/loop i punu BIOS/UEFI matricu. Do tada build koristi već validirani kernel i initrd iz uparenog boot predloška.
