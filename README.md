<p align="center">
  <img src="assets/mascota.webp" width="220" alt="diyaudio.rs Linux">
</p>

<h1 align="center">diyaudio.rs Linux</h1>

<p align="center"><strong>Linux za muziku, filmove i svakodnevnu upotrebu.</strong></p>

Distribucija nastala iz prakse i diskusija na forumu diyaudio.rs. Zasnovana je na Debianu, MX Linuxu i antiX Live sistemu, sa Xfce grafičkim okruženjem i Liquorix kernelom.

Cilj je brz i stabilan sistem za kvalitetnu reprodukciju zvuka i slike, prilagođen kućnim računarima, Intel NUC i sličnim mini PC uređajima. Posebna pažnja posvećena je USB DAC uređajima, HDMI reprodukciji, čitljivosti ekrana i odzivu sistema.

GRUB i instalater su na srpskom (latinica), dok su desktop i aplikacije na engleskom.

**Autor: Mikorist**

## Kako izgleda

![Xfce desktop sa maskotom](screenshots/desktop-maskota-site.webp)

![UEFI GRUB](screenshots/grub-uefi.png)

[BIOS GRUB](screenshots/grub-bios.png) · [Legacy boot](screenshots/boot-legacy.png) · [Jezik, tastatura i vremenska zona](screenshots/grub-jezik.png)

Ovo su stvarni snimci iz razvojne QEMU probe R5, a ne prikaz finalno objavljenog ISO-a. Desktop je snimljen u izolovanom R4/R5 probnom gostu sa novom pozadinom.

## Projekat

- [diyaudio.rs forum](https://www.diyaudio.rs/)
- [Kako je nastao ovaj Linux](https://mikorist.com/zasto-sam-napravio-svoj-linux-za-audio/)

Javna ISO izdanja i snapshot release biće dodavani nakon validacije.

## Izgradnja ISO-a

Obnovljen je postupak sa prethodnog repozitorijuma: poslednji Release, SHA256 provera, raspakivanje rootfs-a, SquashFS i bootabilni ISO. [Dokumentacija za build](docs/BUILD.md) opisuje tačan postupak. Skripte su prisutne, ali prvi javni snapshot još nije objavljen.

## English

A Debian-based desktop and live Linux distribution developed for the diyaudio.rs community, focused on music and video playback, responsiveness and usability. Built on Debian, MX Linux and antiX Live, with Xfce and the Liquorix kernel.

Boot menus and installer: Serbian (Latin script). Desktop and applications: English.

The screenshots show an R5 development preview in QEMU, not a final release. See [build documentation](docs/BUILD.md) for the restored build workflow and release prerequisites.
