{ self, inputs, ... }: {
  flake.modules.nixos.wm_umbriel = { pkgs, ... }: {
    imports = [
      self.modules.nixos.wm
      self.modules.nixos.wm_noctalia
      inputs.umbriel.nixosModules.default
    ];

    programs.umbriel.enable = true;

    custom.sessionCommand = "start-umbriel";

    hm.xdg.configFile."umbriel/config.toml".text = ''
      ${builtins.readFile ./config.toml}
      [input.cursor]
      theme = "${self.cursor.theme}"
      size = ${toString self.cursor.size}
    '';

    environment.systemPackages = [ (self.cursor.package pkgs) ];
  };
}
