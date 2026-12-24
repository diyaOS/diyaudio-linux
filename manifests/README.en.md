[SRP · Srpski](README.md)  |  **ENG · English**

# Release manifests

Name each manifest `TAG.sha256`. It must contain one SHA256 entry for each of these two files only.

- `diya-root-mx25-mcp.tar.zst`
- `diya-boot-template.iso`

The manifest is tracked in the Git repository. The build reads that copy instead of relying on a file fetched alongside the archive. Add it only after both release files have been reviewed and validated.

The clone includes [r5.4.sha256](r5.4.sha256). The release contains an identical copy for manual checks under the name `r5.4-mcp.sha256`. The public release retains only the current archive and matching manifest. If using a pre-refresh checkout, get a fresh R5.4 clone. Run `./setup_root.sh r5.4` in the repository root to download the archive and template and verify them against the cloned manifest. For the ready-made ISO, use the [download page](https://linux.diyaudio.rs/en/download/).
