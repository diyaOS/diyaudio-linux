# From USB to your first album

[R5.4 screenshots](../screenshots/README.en.md) · [Srpski](USB.md) · [35-second video in Serbian](../assets/diyaudio-linux-r54-boot.mp4)

**If you can play an album from the live desktop, the USB stick has done its job.** To keep Linux on your computer after you remove the stick, go to step 4.

## 1. Prepare the stick

Download [diya.iso and its checksum](https://linux.diyaudio.rs/en/download/). In balenaEtcher, choose **Flash from file**, open **diya.iso**, then **Select target**. Check the stick’s name and capacity. Writing the image erases the stick. Back up its contents and disconnect external drives containing your music first. Select **Flash!** and wait for verification. Decline any Windows offer to format the stick.

On an existing Ventoy stick, copy the ISO to its data partition. Choose **diya.iso** when Ventoy starts. [Rufus and other options](https://linux.diyaudio.rs/en/installation/).

## 2. Boot from USB once

Connect the stick with the computer off. Turn it on. On a Dell OptiPlex 3050 Micro with factory firmware, start tapping **F12** about once a second as the Dell logo appears. Many Intel NUC models use **F10** at startup. Check the Boot Menu key for your model. A computer running Libreboot or other replacement firmware may have a different menu.

Use the arrow keys to highlight the stick by name. If a UEFI computer lists it twice, choose the **UEFI** entry and press **Enter**. The normal boot order stays in place.

| What you see | What to do |
|---|---|
| Windows starts again | Leave the stick in, restart and start tapping the key as soon as you see the manufacturer’s logo. |
| Menu opens but the stick is missing | Plug the stick directly into another USB port. Check that you wrote the image correctly and try booting the same stick on a second computer. |
| Still missing on a stock Dell 3050 Micro | Tap **F2** at startup. Check **System Configuration > USB Configuration > Enable Boot Support** and the relevant USB ports. Note the original settings. On your own machine, if USB boot is off, enable it, select **Apply**, exit and retry F12. If already enabled, exit without changes. |
| A security warning or an error | Record the exact message, model and imaging tool. Leave Secure Boot, TPM, storage controller mode and the installed system’s boot mode alone until you know the cause. |
| A language choice | The stick has booted. You have left the firmware menu. |

If the language menu is already on screen, continue here.[^1]

## 3. Try Linux

Choose **English (USA)** on the [first screen](../screenshots/bios-language.jpg) or wait for the countdown. Select **Start diyaudio.rs Linux** on the [next screen](../screenshots/bios-bootmenu.jpg). Check networking on the [desktop](../screenshots/bios-desktop.jpg), select your DAC and lower the volume before playing music. A standard live session without persistence loses changes at restart. You can stop here.

You can play an album now. Open **Apps → Multimedia → AP Web GUI** and follow the illustrated guide to select the output and music folder.

[APlayer, your USB DAC and albums](APLAYER.en.md) · [Phone remote](APLAYER.en.md#phone-remote) · [mconnect](APLAYER.en.md#mconnect)

## 4. Install to disk

Back up your files to a separate device, check that you can read the copies and disconnect the backup drive. Open **Installer** on the desktop. You should see [the installer window](../screenshots/bios-installer.jpg).

**The standard whole-disk option erases the selected disk**, including Windows, partitions and music. To keep an existing system, or if you cannot identify the disk, stop before confirming. The [example](../screenshots/bios-disk.jpg) shows a virtual 24 GiB disk. Check your own drive’s model and capacity.

For a standard R5.6 installation, leave **Generate host-specific initramfs image** unchecked on the GRUB screen. This keeps the generic initramfs. On the next screen, keep the 4096 MiB (4 GiB) swap file. **Enable zram swap** is optional and unchecked by default.

The default user is `diya`. Passwords are unchanged from the previous release. You can create another account after installation. On the first boot from disk, the system generates its own DKMS module signing key and a local test TLS certificate. Subsequent restarts keep them in place.

Follow the installer to completion. Remove the stick when prompted during restart and check that Linux starts without it. The Installer icon stays for MX Snapshot. Seeing it again is expected.

## 5. Add an application

[Install apps from the menu, in pictures](KORISCENJE.en.md#add-applications-without-the-terminal)

Web and Strawberry are already installed. Connect to the internet for optional programs. Choose the menu entry, confirm **Install**, enter an administrator password locally if prompted and wait for completion.

- **Apps > Internet > Choose Web Browser…** for Chrome or Firefox ESR. The chosen browser opens links.
- **Apps > Internet > Viber** uses the dedicated installer, which checks the package and extracts it into /opt/viber.
- **Apps > Office > Install LibreOffice…** adds Writer, Calc, Impress and the required Java packages.

[More applications and manual launch](KORISCENJE.en.md) · [Asim’s experience in Serbian](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=463080&do=findComment)[^2]

## Notes

[^1]: [Dell, F12 and F2](https://www.dell.com/support/kbdoc/en-us/000126121/access-uefi-bios-system-setup-from-windows-on-your-dell-system) · [OptiPlex 3050 Micro, USB Configuration](https://dl.dell.com/topicspdf/optiplex-3050-desktop_Owner%27s%20Manual_it-it.pdf#page=34) · [Intel NUC, F10 boot menu](https://dlcdnets.asus.com/pub/ASUS/NUC/Intel_NUC_Kit/ASUS-NUC-Visual-BIOS-Update.pdf#page=7)

[^2]: [Mikorist #680](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=463080&do=findComment) · [Mikorist #829](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/?comment=480520&do=findComment)

[How we got here](ISTORIJAT.en.md)
