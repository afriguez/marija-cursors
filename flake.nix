{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs =
   {nixpkgs, ...}:
   let
     systems = [ "x86_64-linux"];
     forAllSystems =
       function: nixpkgs.lib.genAttrs systems (system: function nixpkgs.legacyPackages.${system});
   in
   {
     packages = forAllSystems (pkgs: rec {
       marija-cursors = pkgs.callPackage ./default.nix { };

       default = marija-cursors.furina;
     });
   };
}
