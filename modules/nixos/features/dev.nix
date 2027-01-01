{
  flake.modules.nixos.programs_dev = { pkgs, ... }: {
    hm.home.packages = with pkgs; [
      beekeeper-studio
      bruno
      claude-code
      vscodium
      delve
      go
      gopls
      jdk
      visualvm
      google-cloud-sql-proxy
      (google-cloud-sdk.withExtraComponents [
        google-cloud-sdk.components.gke-gcloud-auth-plugin
      ])
    ];
  };
}
