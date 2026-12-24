[SRP · Srpski](AGENTS.md)  |  **ENG · English**

# Working on diyaudio.rs Linux

English translation of the project's [AGENTS.md](AGENTS.md). The Serbian file is the source for project instructions.

Mikorist develops this distribution for music and video playback and everyday desktop use.

## Building and testing

- Start from the latest confirmed base. Leave the source ISO and installed system unchanged during the build.
- Keep Debian, MX and antiX, the APT rules and the latest compatible Liquorix kernel. Test the kernel and Live initrd as a pair.
- Default to US English; offer Serbian Latin script from the first boot menu through the installed GUI. Shell and TTY stay US English. Keep Installer on the installed desktop unless the user removes it. Preserve every boot option and feature.
- Keep the custom appearance, mascot, fonts and legibility, with the existing Xfce desktop.
- Base changes to responsiveness and playback on measurements and stability tests. Simulated results cannot establish physical hardware compatibility.
- The ISO uses SquashFS with XZ, a 1 MiB block and dictionary and x86 BCJ. The size limit is 2039099392 bytes.
- Put the transfer snapshot in a release with a SHA256 manifest. Keep it out of the regular Git tree.
- Before publishing, test boot, installation, networking, applications, audio and video. Distinguish QEMU from physical hardware. A candidate still needs release validation.
- Plan regular upgrades and validation every two to three months. Document exceptions.

## Public repository and private master

The public repository is a portable copy of the development project with reviewed recipes, translations, theme, instructions, public results and releases. The private master and backup stay local.

Exclude keys, tokens, passwords, local pairings, personal sessions, private configuration, unfiltered logs and private network details. AI instructions may be included if they contain only public project rules. Before publishing a root filesystem and boot template, review redistribution rights for each component and confirm that required metadata is preserved.

Record new decisions in the documentation. Distinguish historical recipes from active scripts and confirmed results from planned changes.
