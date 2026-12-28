[SRP · Srpski](KORISCENJE.md) | **ENG · English**

# Using diyaudio.rs Linux R5.6

[From USB to your first album, in pictures](USB.en.md) · [Why Linux, the Dell, daemons and working with AI](ISTORIJAT.en.md)

[APlayer, your USB DAC and albums](APLAYER.en.md) · [Phone remote](APLAYER.en.md#phone-remote) · [mconnect](APLAYER.en.md#mconnect)

The system is ready for music, video, browsing and everyday work. Not everyone needs Chrome, Viber or an office suite. That is why those applications do not take up space on every USB stick.

## Getting started

Select English (USA), the default, or Serbian Latin on the first boot screen. The second screen offers normal boot, media verification and safe graphics. Try your display, sound, network and DAC in the live session. To install on disk, open the Installer icon after backing up important files. [Installation](USB.en.md) · [Release notes](R5.6.en.md).

## What is included

- [Add a music drive](APLAYER.en.md#add-a-music-drive) is in **Multimedia**. Album Player can use a single path for several drives.

- GNOME Web (Epiphany), the default web browser, is included even on the live USB. It opens local HTML files offline; remote sites require a connection.
- Strawberry Music Player, Album Player, VLC and the existing audio outputs are available for music and movies. Check your selected audio device and volume before playback.
- Thunar handles files with picture and video thumbnails. Ristretto opens pictures and Mousepad opens text. Your home folder includes the blue Projects folder.
- FileZilla, qBittorrent, Flameshot and the other included tools are in their respective Apps menu categories.

## Add applications without the terminal

Open **Apps** at the top left. The icons are already in the menu. You can look at the choices and click **Cancel** without installing anything. The download starts when you choose **Install** and requires internet access. Click a screenshot to enlarge it.

| Where to click | What you get |
|---|---|
| Apps > Internet > Choose Web Browser… | Web (Epiphany), Firefox ESR or Google Chrome |
| Apps > Internet > Viber | Messaging and calls |
| Internet > WhatsApp Web | Opens in the default browser |
| Apps > Graphics > GIMP | Image editing |
| Apps > Multimedia > MKVToolNix GUI | MKV remuxing, tracks, subtitles and command-line tools |
| Apps > Multimedia > TIDAL Hi-Fi | Unofficial TIDAL client |
| Apps > Multimedia > fooyin | Player for your local music library |
| Apps > Multimedia > Spotify | Spotify desktop player |
| Apps > Multimedia > JRiver Media Center 36 | Media library and player |
| Apps > Office > Install LibreOffice… | The standard MX LibreOffice suite with Java |

### Chrome or Firefox?

**Web Browser** near the top opens your current browser. For a different browser, open **Internet**.

![Choose Web Browser highlighted under Internet. Viber is near the bottom of the same menu.](../screenshots/apps/en/meni-pregledac.webp)

1. Connect the computer to the internet.
2. Open Apps > Internet > Choose Web Browser…
3. Select Google Chrome (install) or Firefox ESR (install). An already installed browser does not need to be downloaded again.
4. Confirm with Install. Enter your administrator password locally if prompted and wait for completion.
5. The selected browser opens and becomes the default for web links and local HTML files. To switch back, open the same chooser and select Web or another installed browser. Use Xfce Settings for any other installed browser.

![Built-in Web with the option to install Firefox ESR or Google Chrome](../screenshots/apps/en/pregledac.webp)

| Google Chrome | Firefox ESR |
|---|---|
| ![Install Google Chrome? Cancel and Install buttons.](../screenshots/apps/en/potvrda-chrome.webp) | ![Install Firefox ESR? Cancel and Install buttons.](../screenshots/apps/en/potvrda-firefox.webp) |

If the window extends off the right edge, hold **Alt** and drag it to the left with the left mouse button.

Changing the default does not uninstall your previous browser. Web is already available.

Chrome uses the balanced Memory Saver setting. A tab left idle for a long time may reload when you return to it. Chrome limits built-in generative features. Firefox ESR disables built-in AI features, including page translation. These settings apply from the first launch of browsers installed from the menu.

### Viber, GIMP, MKVToolNix and LibreOffice

If another package manager is running, wait for it to finish before starting an installation.

#### Apps → Internet → Viber

Viber is in the menu, not on the bottom panel. On first launch its dedicated installer downloads the verified DEB release and extracts it into `/opt/viber`, retaining the existing launcher and settings. It is not installed as an ordinary apt package. If the vendor changes the package and its checksum no longer matches, installation stops until the new package has been reviewed. Do not bypass that check.

| Menu | Confirmation |
|---|---|
| ![Apps → Internet → Viber](../screenshots/apps/en/meni-viber.webp) | ![Install Viber?](../screenshots/apps/en/potvrda-viber.webp) |

#### Apps → Office → Install LibreOffice…

LibreOffice uses the standard MX package selection. It includes Writer, Calc and Impress, along with the required Java runtime. You do not need to select Java separately. This is a larger download. Avoid mixing office packages from unrelated repositories.

| Menu | Confirmation |
|---|---|
| ![Apps → Office → Install LibreOffice…](../screenshots/apps/en/meni-office.webp) | ![Install LibreOffice?](../screenshots/apps/en/potvrda-office.webp) |

#### Apps → Graphics → GIMP

The installer fetches GIMP from the configured repositories. Once installed, the same entry opens the image editor.

| Menu | Confirmation |
|---|---|
| ![Apps → Graphics → GIMP](../screenshots/apps/en/meni-gimp.webp) | ![Install GIMP?](../screenshots/apps/en/potvrda-gimp.webp) |

#### Apps → Multimedia → MKVToolNix GUI

The MKVToolNix GUI installer uses the configured repositories and includes `mkvmerge`, `mkvinfo`, `mkvextract` and `mkvpropedit`. Use them for editing tracks and subtitles. VLC already plays MKV movies.

| Menu | Confirmation |
|---|---|
| ![Apps → Multimedia → MKVToolNix GUI](../screenshots/apps/en/meni-mkv.webp) | ![Install MKVToolNix GUI?](../screenshots/apps/en/potvrda-mkv.webp) |

After successful installation, launch each application normally from the menu. The temporary GIMP, MKVToolNix and LibreOffice installer entries give way to their normal package launchers.

### TIDAL Hi-Fi and fooyin

In **Apps → Multimedia** you will find **TIDAL Hi-Fi** (an unofficial TIDAL client) and **fooyin** (a foobar2000-inspired local music player with library management, playlists, gapless playback and a customisable layout). The first click downloads and installs the app. Subsequent clicks open it. TIDAL requires an appropriate account. See the [official fooyin screenshots](https://fooyin.org/screenshots). You can also stream from your phone using [mconnect and AP Renderer](APLAYER.en.md#mconnect).

### Spotify and JRiver Media Center 36

Open **Apps → Multimedia** and select **Spotify** or **JRiver Media Center 36**. The ISO includes only the launchers. Choose **Cancel** to close the prompt without downloading anything.

Select **Install**. A terminal will open. If it asks for your administrator password, type it and press Enter. You will not see the characters as you type. The installer downloads the selected package from the vendor, checks it and adds the required libraries. The player opens when installation finishes. Use the same icon next time.

Sign in to [Spotify](https://www.spotify.com/download/linux/) with your own account. You can try [JRiver](https://jriver.com/purchase.html) first. To keep using MC36, you need an MC36 Linux licence or an MC36 Master License. If you own a Windows-only licence, check the upgrade options first.

If the download or package check fails, save the terminal message, check your connection and try again. If the vendor has changed the package, report the application name and ISO date on the forum.

### WhatsApp Web

Open **Internet** and select **WhatsApp Web**. The shortcut is in the same group as Viber. It opens [web.whatsapp.com](https://web.whatsapp.com/) in your default browser. No extra installation is needed.

Open WhatsApp on your phone. Tap the three dots on Android or open Settings on iPhone. Choose **Linked devices → Link a device** and scan the QR code on the computer screen. If the browser is already linked, your chats open immediately.

On a shared computer, log out when you finish. You can also disconnect the computer from **Linked devices** on your phone. [How to link a device](https://faq.whatsapp.com/1317564962315842/)

## Available space and persistence

The 1.37 GiB ISO is a compressed image, not the installed disk footprint. Check available space on the system drive in Thunar. Leave several GiB of headroom, especially for LibreOffice, Chrome, updates and temporary files. Exact requirements depend on the versions and package dependencies.

In a standard live session without persistence, additions consume temporary overlay space backed by memory. A large installation may not fit even on a large USB stick. Changes disappear after reboot. Properly configured persistence can retain changes if enough persistent space remains. For permanent use and larger applications, install the system on disk first and add applications afterward. On an installed system, the added applications and settings survive restarts.

If installation fails, check the connection, free space and whether another package manager is open. Wait for it to finish and try again. Do not bypass package checks or change repositories at random.

## Language and maintenance

The Serbian desktop uses the Latin alphabet. When a Serbian translation is unavailable, some applications use Montenegrin, Croatian or English. Chrome and Firefox ESR use English rather than a Cyrillic interface. qBittorrent uses Croatian where needed; Strawberry uses English. Bash and text consoles stay in US English; the terminal application's menus follow the graphical language.

Other Debian/MX applications can be added using the existing MX Package Installer when needed. There is no need to install everything in the repositories. Back up before major upgrades or system changes. The Installer icon remains on the installed desktop for the MX Snapshot workflow and may be removed manually. MX Snapshot does not replace a separate backup of personal files.

## Starting the installers manually

Open a terminal as your regular user in Xfce. Run one command from the table and confirm the graphical prompt. Leave out sudo. These commands open the same dialogs as the Apps menu. Enter your password in the authentication window if prompted.

| Application | Command |
|---|---|
| Web, Firefox ESR, Google Chrome | `/usr/local/bin/diya-app browser` |
| Viber | `/usr/local/bin/viber.sh` |
| LibreOffice | `/usr/local/bin/diya-app office` |
| GIMP | `/usr/local/bin/diya-app gimp` |
| MKVToolNix | `/usr/local/bin/diya-app mkv` |
| TIDAL Hi-Fi | `/usr/local/bin/diya-media-install tidal-hifi` |
| fooyin | `/usr/local/bin/diya-media-install fooyin` |
| Spotify | `/usr/local/bin/diya-player spotify` |
| JRiver Media Center 36 | `/usr/local/bin/diya-player jriver` |
| WhatsApp Web | `/usr/bin/xdg-open https://web.whatsapp.com/` |

Web is already installed. Select Firefox ESR or Google Chrome in the chooser and click Install. The chosen browser handles links and HTML files. Select Web again to switch back. Use `viber.sh` to launch Viber. The command `viber` manages backup and restore. For LibreOffice, wait for MX to install Java and the suite, then open Writer, Calc or Impress from Office.

[Installing the system and applications](https://linux.diyaudio.rs/en/installation/#dodatni-programi) · [Building the ISO and testing in QEMU](BUILD.en.md)
