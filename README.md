## How to Install
**This erases the whole disk.** From a NixOS live ISO, generate the config for this machine. Don't mount the target disk:
```bash
sudo nixos-generate-config --root /mnt
```
Edit the files in `/mnt/etc/nixos` if you need to. Then replace `YOUR_HOST` and `/dev/YOUR_DISK` and run:
```bash
sudo nix --extra-experimental-features "nix-command flakes" \
  --accept-flake-config \
  run github:nix-community/disko/latest#disko-install -- \
  --write-efi-boot-entries \
  --extra-files /mnt/etc/nixos /etc/nixos \
  --flake github:ch3rrix/nixos-config#YOUR_HOST \
  --disk main /dev/YOUR_DISK
```
The generated files are combined with the host's config. Add `--dry-run` to build everything without touching the disk.

On the installed system, rebuild with `--impure`, otherwise the files in `/etc/nixos` are ignored:
```bash
sudo nixos-rebuild switch --impure --flake .#YOUR_HOST
```

## Credits
- [linusammon/nixos-config](https://github.com/linusammon/nixos-config) by Linus Ammon, which this config is based on.
- The Kvantum theme is by Bluskript, based on Catppuccin Frappe Mauve.

The [LICENSE](LICENSE) covers only my own changes, not their work.
