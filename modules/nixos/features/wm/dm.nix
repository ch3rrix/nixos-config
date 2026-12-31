{
  flake.modules.nixos.wm =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      exe = lib.getExe pkgs.tuigreet;
    in
    {
      options.custom.sessionCommand = lib.mkOption {
        type = lib.types.str;
        description = "Command tuigreet runs to start the desktop session.";
      };

      config.environment.systemPackages = [ pkgs.tuigreet ];
      config.services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings = {
          default_session = {
            command = "${exe} -r --cmd ${config.custom.sessionCommand}";
            user = "greeter";
          };
        };
      };
    };
}
