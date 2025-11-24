{ lib, stdenvNoCC }:
let
  buildTheme = name: src:
    stdenvNoCC.mkDerivation {
      pname = "marija-cursors-${name}";
      version = "1.0";

      src = src;

      installPhase = ''
        mkdir -p $out/share/icons/${name}
        cp -rv $src/* $out/share/icons/${name}/
      '';

      meta = {
        homepage = "https://github.com/afriguez/marija-cursors";
        description = "Cursor Themes";
        license = lib.licenses.mit;
      };
    };
in
{
  furina = buildTheme "furina" ./src/furina;
}
