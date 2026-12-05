# Validation matrix

| Test | Status / proof |
|---|---|
| Shell syntax | Checked by GitHub Actions before the build |
| Debian Trixie live-build toolchain | Exact package versions and SHA-256 verified before build |
| ISO creation | Pending successful workflow |
| ISO image format | Checked with `file` |
| BIOS boot catalog | El Torito report saved as `BOOT-REPORT.txt` |
| UEFI boot loader | EFI file check saved as `EFI-FILES.txt` |
| SHA-256 | Verified with `sha256sum -c` |
| BIOS boot in VM | Not yet tested |
| UEFI boot in VM | Not yet tested |
| Toshiba Wi-Fi, audio, Fn keys, suspend | Requires physical device |
| Radeon acceleration | Requires physical device |
| Installation to disk | Must be tested on a disposable VM disk first |
| Idle RAM and boot time | Not measured; targets are not guarantees |
