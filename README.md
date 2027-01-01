# nixos-configuration

```sh
nixos-rebuild switch --flake .#xenia --sudo   # first switch (nh isn't installed yet)
nh os switch                                  # afterwards, from anywhere
nix flake check                               # build every host, check formatting and lints
nix flake update                              # bump inputs
nix fmt                                       # nixfmt + deadnix + statix
```
