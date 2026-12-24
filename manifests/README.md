**SRP · Srpski**  |  [ENG · English](README.en.md)

# Release manifesti

Manifest dobija naziv `TAG.sha256` i sadrži SHA256 za tačno:

- `diya-root-mx25.tar.zst`
- `diya-boot-template.iso`

Manifest je deo Git repozitorijuma, ne učitava se naslepo sa iste lokacije kao arhiva. Dodaje se tek kada su oba release fajla pregledana i validirana.

Klon već sadrži [r5.4.sha256](r5.4.sha256). Isti fajl je objavljen u izdanju za ručnu proveru. Komanda `./setup_root.sh r5.4` iz korena repozitorijuma preuzima arhivu i predložak i poredi ih sa manifestom iz klona. Za gotov ISO koristi sume na [stranici za preuzimanje](https://linux.diyaudio.rs/preuzimanje/).
