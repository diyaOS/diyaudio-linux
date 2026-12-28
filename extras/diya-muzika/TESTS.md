# Provera na R5.6 / Testing on R5.6

Pokrenite `python3 -IB test_muzika.py` u ovoj fascikli za provere bez diskova. Testovi koriste izmišljene opise uređaja i privremene fascikle. Za probu gradnje pokrenite `sh build.sh` u čistoj kopiji na Debianu 13.

U zasebnoj QEMU mašini sa sistemom R5.6 provereni su instalacija preko APT-a, oba jezika, uklanjanje i ponovna instalacija. Album Player 2.18 učitao je probni FLAC kroz 14 veza. Dve veze po disku vodile su do fascikli na NVMe, SATA i USB disku, na tri particije četvrtog diska i u ličnoj fascikli. Praćenje je uklonilo dve veze posle odvajanja USB diska i vratilo ih kad je isti disk montiran na drugo mesto samo za čitanje.

Provereni su ext2/3/4, NTFS (ntfs3 i ntfs-3g), exFAT, FAT32, XFS, Btrfs, F2FS, HFS+ i čitanje slike ISO 9660/UDF. Za F2FS i HFS+ u probu su dodati alati za pravljenje fajl sistema. Provereni su i otključani LUKS, dva ista imena, isti UUID na dva diska, ćirilica i razmaci. Ako prijavljeni korisnik nema dozvolu za automatsko montiranje, otvori disk u Thunaru i klikni **Osveži**. Ovo su softverske probe u virtuelnoj mašini. Fizički uređaji, zvuk na DAC-u i pravila pristupa na vašem računaru traže zasebnu proveru.

## English

Run `python3 -IB test_muzika.py` here. The offline tests use simulated device records and temporary directories. To test packaging, run `sh build.sh` in a clean checkout on Debian 13.

A separate R5.6 QEMU guest covered APT installation, both languages, removal and reinstallation. Album Player 2.18 loaded a test FLAC through 14 links, two per location. Locations included NVMe, SATA, USB, three partitions on a fourth drive and the home folder. The session helper removed two links when USB storage was unmounted and restored them after a read-only mount elsewhere.

Tests covered ext2/3/4, NTFS (ntfs3 and ntfs-3g), exFAT, FAT32, XFS, Btrfs, F2FS, HFS+ and a read-only ISO 9660/UDF image. Extra tools created F2FS and HFS+ volumes in the guest. Other cases included unlocked LUKS, duplicate labels, duplicate UUIDs, Cyrillic text and spaces. If automatic mounting needs authorization, open the drive in Thunar and select **Refresh**. Physical hardware, audio output and local desktop permissions require separate checks.
