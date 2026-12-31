{
  flake.modules.nixos.programs_dev = { pkgs, ... }: {
    hj.packages = with pkgs; [
      beekeeper-studio
      bruno
      claude-code
      vscodium

      # Go
      delve
      go
      gopls

      # Java
      jdk
      visualvm

      # Google Cloud
      google-cloud-sql-proxy
      (google-cloud-sdk.withExtraComponents [
        google-cloud-sdk.components.gke-gcloud-auth-plugin
      ])
    ];
  };
}
