{
  flake.modules.homeManager.desktop-plasma =
    { lib, pkgs, ... }:
    let
      themes = {
        dark = {
          scheme = "MyDark";
          schemeName = "My Dark";
          base = "BreezeDark";
          icons = "breeze-dark";
          globalTheme = "my-dark";
          globalThemeName = "My Dark Global Theme";
        };
        light = {
          scheme = "MyBreezeLight";
          schemeName = "My Breeze Light";
          base = "BreezeLight";
          icons = "breeze";
          globalTheme = "my-light";
          globalThemeName = "My Light Global Theme";
        };
      };

      schemeCommands = t: ''
        f=$out/share/color-schemes/${t.scheme}.colors
        sed '/^Name\[/d' ${pkgs.kdePackages.breeze}/share/color-schemes/${t.base}.colors > $f
        kw() { kwriteconfig6 --file "$f" --group "$1" --key "$2" "$3"; }
        kw General Name ${lib.escapeShellArg t.schemeName}
        kw General TintFactor 0.15
        kw General TitlebarIsAccentColored true
        kw KDE contrast 2
        kw KDE frameContrast 0.15
      '';

      globalThemeFiles =
        t:
        let
          metadata = builtins.toJSON {
            KPackageStructure = "Plasma/LookAndFeel";
            KPlugin = {
              Id = t.globalTheme;
              Name = t.globalThemeName;
            };
            X-Plasma-APIVersion = "2";
            X-Plasma-MainScript = "default";
          };
          defaults = ''
            [kcminputrc][Mouse]
            cursorTheme=breeze_cursors

            [kdeglobals][General]
            ColorScheme=${t.scheme}

            [kdeglobals][Icons]
            Theme=${t.icons}

            [kdeglobals][KDE]
            widgetStyle=Breeze

            [kwinrc][DesktopSwitcher]
            LayoutName=org.kde.breeze.desktop

            [kwinrc][WindowSwitcher]
            LayoutName=org.kde.breeze.desktop

            [kwinrc][org.kde.kdecoration2]
            library=org.kde.breeze
            theme=Breeze

            [plasmarc][Theme]
            name=default
          '';
        in
        ''
          d="$out/share/plasma/look-and-feel/${t.globalTheme}"
          mkdir -p "$d/contents"
          cp ${pkgs.writeText "metadata.json" metadata} "$d/metadata.json"
          cp ${pkgs.writeText "defaults" defaults} "$d/contents/defaults"
        '';

      plasmaThemes =
        pkgs.runCommand "plasma-themes" { nativeBuildInputs = [ pkgs.kdePackages.kconfig ]; }
          ''
            export HOME=$TMPDIR
            mkdir -p $out/share/color-schemes
            ${lib.concatMapStrings (t: schemeCommands t + globalThemeFiles t) (lib.attrValues themes)}
          '';
    in
    {
      home.packages = [ plasmaThemes ];

      programs.plasma.workspace.lookAndFeel = themes.dark.globalTheme;
    };
}
