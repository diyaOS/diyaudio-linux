# diya-muzika 1.0.0

[Srpski](https://linux.diyaudio.rs/zvuk/#diya-muzika) · [English](https://linux.diyaudio.rs/en/audio/#diya-muzika)

## R5.6

Izaberi **Multimedija → Dodaj disk sa muzikom**. U engleskom meniju piše **Add a music drive**.
Dugme **Diskovi** prikazuje dodatne particije. Odaberi disk, pa fasciklu sa albumima.
Za muziku u ličnoj fascikli ili na već otvorenom disku koristi **Dodaj fasciklu**.
Ponovi za sledeći disk. **Kopiraj i otvori AP** kopira zajedničku putanju i otvara plejer.
U **AP Web GUI → General → Root folder** nalepi je i pritisni **Apply**.
Sklopi pa ponovo otvori fasciklu ili pokreni plejer ponovo ako vidiš prethodni spisak.

On the English desktop select **Multimedia → Add a music drive**. Use **Drives** to select a data volume, then pick your album folder.
Use **Add folder** for music in your home directory or on a mounted drive. Repeat as needed.
Click **Copy and open AP**, paste into **General → Root folder** and click **Apply**.
Collapse and expand the folder or reopen the player if the old list is still shown.

## Storage

Your files stay in place. This tool creates ordinary links in ~/Muzika-AP.
The installer adds /media/Muzika as a shortcut for the default diya account only if the name is unused.
The GUI shows the actual path for your user. The file ~/.config/diya-muzika/folders.json stores your selections.
Removing an entry removes the managed link. Editing files through links affects the originals.
When you remove the package, your preferences and music links remain in your home directory.

The session helper runs only for configured users. It tries to reopen known volumes read-only via UDisks.
Existing mounts are used as they are. An encrypted volume must first be unlocked by its owner.
If authorization is required, open the drive in Thunar and click Refresh.
Only local filesystems with a unique visible UUID and folders under your own home are supported.
Network shares and disks requiring other drivers are outside this tool. The application does not change fstab or the player's settings.

## Build on Debian 13

Run `sh build.sh` from a folder without an existing diya-muzika.deb. Install with `sudo apt install ./diya-muzika.deb`.
Remove with `sudo apt remove diya-muzika`. Change the player folder if it was using the optional /media/Muzika shortcut.
