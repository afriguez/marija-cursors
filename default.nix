{ lib, stdenvNoCC }:
let
  buildTheme = name: src:
    stdenvNoCC.mkDerivation {
      name = "marija-cursors";
      src = lib.fileset.toSource {
        root = ./.;
        fileset = lib.fileset.intersection (lib.fileset.fromSource (lib.sources.cleanSource ./.)) (
          lib.fileset.unions [
            ./src
          ]
        );
      };
      installPhase = ''
        mkdir -p $out/share/icons/${name}
        cp -rv ./src/* $out/share/icons/${name}/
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
