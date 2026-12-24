[SRP · Srpski](README.md)  |  **ENG · English**

# Release manifests

Name each manifest `TAG.sha256`. It must contain one SHA256 entry for each of these two files only.

- `diya-root-mx25.tar.zst`
- `diya-boot-template.iso`

The manifest is tracked in the Git repository. The build reads that copy instead of relying on a file fetched alongside the archive. Add it only after both release files have been reviewed and validated.
The `r5.4.sha256` manifest matches the verified files in [release R5.4](https://github.com/diyaOS/diyaudio-linux/releases/tag/r5.4).
