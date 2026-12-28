[SRP · Srpski](APLAYER.md) | **ENG · English**

# APlayer, your USB DAC and albums · R5.6

[Choose the DAC](#usb-dac) · [Albums on disk](#albums-on-disk) · [Music on multiple drives](#music-on-multiple-drives) · [Phone remote](#phone-remote) · [mconnect](#mconnect)

**Apps → Multimedia → AP Web GUI** opens the player in a browser. On the music PC you can also type `http://localhost:7778/d` in the address bar. The service starts with the system. The built-in Web browser is enough.

![Apps → Multimedia → AP Web GUI](../screenshots/ap/en/meni-web.webp)

Two other entries have similar names. **APlayer** opens the separate desktop application. **AP Renderer** receives music over UPnP from an app such as mconnect. For an album stored on the PC, stay in **AP Web GUI**.

![Album Player in the browser with gears and a folder at the top right.](../screenshots/ap/en/pocetak.webp)

At the top right the gears open settings and the folder opens your library. Click any screenshot in this guide to enlarge it.

## USB DAC

Connect your DAC, power it on and turn the amplifier down before the first test. Open **gears → Card**. If the correct output is already playing, skip to [choosing an album](#albums-on-disk).

1. Scroll inside **Available cards** until you see your DAC or USB interface. I use an Amanero Combo384. The virtual device in the screenshots is **QEMU USB Audio**.
2. Type the number at the start of the matching entry into **Select card**. In this test Linux reported card 1, while the player listed `Audio,DEV=0` as **2**. Use the number from your own player list.
3. Click **Apply** and give it a few seconds. Check the output in the `/etc/asound.conf` box above. The **Select card** field clears after the change.

| Before Apply | After Apply |
|---|---|
| ![QEMU USB Audio is entry 2 here. Select card contains the same number.](../screenshots/ap/en/kartica.webp) | ![Saved output card Audio with an empty Select card field.](../screenshots/ap/en/sacuvana.webp) |

## Albums on disk

In Thunar, open the folder that contains your albums. Press `Ctrl` + `L` then `Ctrl` + `C` to copy the path. If the files are on another drive, open the drive in Thunar first.

In the player, open **General → Root folder** and paste the path. If you use another drive, your path will differ from the example. **Cover folders** is for artwork. Leave **Select card** empty and click **Apply** again. The output and the music folder are saved separately. Click **Close** if the panel is still open.

![Root folder for albums in Music](../screenshots/ap/en/folder.webp)

Click the **folder** at the top right. In **Music Library**, select a folder name to open it. If you see a list from `bin` to `var`, as I did on the first run, open **home**, choose your user directory and then open your music folder.

![The plus adds an album and the triangle starts playback.](../screenshots/ap/en/album.webp)

**▶** beside an album starts the first track. **+** adds the album to the list. Click a track name to play that particular song. Use the path above the list to go back up a level.

![The first of two test FLAC tracks is active.](../screenshots/ap/en/pesma.webp)

To check what is playing, open **Settings → Status** and look for **Playing file**.

The **floppy disk** saves a playlist. Enter a name in **Save playlist** and click **Save**. Click the **Music Library** heading to switch to **Playlists**. In a live session without persistence, settings and playlists are lost after a reboot.

## Music on multiple drives

On the [installation page](https://linux.diyaudio.rs/en/audio/#diya-muzika), click **Copy command**. Open a terminal and paste with **Ctrl+Shift+V**. Press **Enter** and enter your password if prompted. The app opens after installation.

1. Click **Add folder** and choose the folder containing your albums. Repeat for your second drive. Include your original music folder to keep it visible in the player.
2. Click **Copy and open AP**.
3. Click the **gears → General → Root folder**. In that field press **Ctrl+A**, then **Ctrl+V** and click **Apply**. Leave **Select card** blank. You only need to enter this path once.

To reopen the app, select **Multimedia → Add a music drive**. If a drive is missing, select **Drives** or open it in Thunar, then click **Refresh**. The usual path is `/media/Muzika`. If that name is taken the app copies an alternative path. Wait for all drives before rescanning your library.

**Remove** drops the folder link. Deleting a song through that link in Thunar deletes the original. Network shares and volumes without a unique visible UUID are unsupported.

To install manually, download [diya-muzika.deb](https://github.com/diyaOS/diyaudio-linux/releases/download/diya-muzika-1.0.0/diya-muzika.deb) and run `sudo apt install ./diya-muzika.deb` in the same folder. To uninstall, restore the previous path in the player and run `sudo apt remove diya-muzika`.

[Source and tests](../extras/diya-muzika/) · [SHA-256](https://github.com/diyaOS/diyaudio-linux/releases/download/diya-muzika-1.0.0/diya-muzika.deb.sha256) `3ac9a4c648b37b2a27bc154556e5b2dfa55922b2fb39e2474d5be1bd485116fa`

## Phone remote

I like to turn the monitor off when I sit down to listen. First look at **Conky** in the top right corner of the desktop. Find **Local IP**. In this screenshot it reads `192.168.50.16`. Skip the **Public IP** line.

![The virtual music PC has the local address 192.168.50.16](../screenshots/ap/en/conky-ip.webp)

Connect your phone to your home Wi-Fi. A wired PC is fine if the devices can reach each other on the same network. In the phone browser use the following address with your own local IP.

`http://192.168.50.16:7778/d`

Replace just **192.168.50.16** with the address from your Conky display. On the phone, `localhost` would point to the phone itself. Bookmark the page.

Choose an album, skip a track or pause from your phone. The PC still plays the music through the DAC. You can turn off the monitor. Keep the computer awake and the player running. If the bookmark stops working, check whether your router assigned a new address. If the local address reads **N/A**, check the network connection first.

## mconnect

For FLAC files on the phone or a streaming service, open **Apps → Multimedia → AP Renderer**. You can also open its settings on the music PC at `http://localhost:7779/`.

![Apps → Multimedia → AP Renderer](../screenshots/ap/en/meni-ap.webp)

Check the DAC under **Card**. If the right one is selected, leave it alone. Otherwise copy its number from **Available cards** to **Select card** and click **Apply**. **Exit Renderer** stops the renderer. To put the settings away, simply close the browser tab.[^1]

My Amanero was entry **0** in the 2025 screenshot. The virtual USB device in the R5.4 test is entry **2**. Look for the device name first.

| Amanero on the forum, 21 October 2025 | Virtual output in R5.4 |
|---|---|
| ![0 · Amanero,DEV=0 · Combo384 Amanero](../screenshots/ap/amanero-2025.webp) | ![AP Renderer with entry 2 selected in QEMU](../screenshots/ap/sr/r-izbor.webp) |

**mconnect Player** for [Android](https://play.google.com/store/apps/details?id=com.conversdigitalpaid) and [iPhone](https://apps.apple.com/us/app/mconnect-player/id503760460) has two key controls.

1. Open **mconnect Player** on a phone connected to the same network.
2. Under **Play to → UPnP Devices**, choose **APlayer Media Renderer** or the name you assigned to it. This sets the destination.
3. Use **Browser** to pick the source. Open local files on the phone or choose **TIDAL** or **Qobuz** if available in your version. Sign in to the service and play a track.[^2]

If sound still comes from the phone, check **Play to**. If the renderer is missing, check the network and the service. If it appears but stays silent, stop any other player using the DAC.

## What we tested

We tested the virtual USB output and remote control between two QEMU live systems on an isolated network. After skipping a track in the second browser, **Playing file** on the music PC showed `02.flac`. Refresh the first browser if it still shows the previous track. Both FLAC files contained silence at 48 kHz, 16 bits. This run did not test a physical DAC, a phone or sign-in to a music service. The mconnect instructions draw on earlier forum experience.

[APlayer, your USB DAC and albums](https://linux.diyaudio.rs/en/audio/#aplayer) · [Install apps from the menu, in pictures](KORISCENJE.en.md#add-applications-without-the-terminal) · [Bit-perfect playback and measurements](BIT-PERFECT.en.md)

[^1]: [Mikorist #752 · 21. 10. 2025.](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/35/#comment-470806) · [Album Player guide](https://albumplayer.ru/linux/guide_en.txt)

[^2]: [Mikorist #4 · 30. 3. 2023.](https://www.diyaudio.rs/topic/10676-aplayer-linux-instalacija-minimal-edition/#comment-441219) · [Mikorist #503 · 6. 4. 2023.](https://www.diyaudio.rs/topic/10654-diyaudiors-linux-os/page/23/#comment-441655) · [mconnect menu example (PDF)](https://silentangel.com/files/Interim-Tidal-Support-for-SilentAngel.pdf#page=6)
