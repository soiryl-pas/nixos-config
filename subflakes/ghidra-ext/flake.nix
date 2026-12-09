{
  description = "Additional extensions for ghidra";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = { nixpkgs, ... }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };

    ext-paths = [
      ./gamecube-loader
    ];

    exts = builtins.map (file: pkgs.callPackage file {
      inherit (pkgs.ghidra) buildGhidraExtension;
    }) ext-paths;
    exts-attrs = builtins.listToAttrs (builtins.map (drv: { name = drv.pname; value = drv; }) exts);
  in {
    packages.${system} = exts-attrs;
    overlays.default = _final: prev: {
      ghidra-extensions = prev.ghidra-extensions // exts-attrs;
    };
  };
}
