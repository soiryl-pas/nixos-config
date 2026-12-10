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

    /*
    ghidra-with-extensions = {
      ghidra,
      symlinkJoin,
      makeBinaryWrapper,
      #writeTextFile,
      python3,
      lib,
    }: extension-list: symlinkJoin {
      name = "ghidra-with-extensions";
      paths = [
        ghidra
        #(writeTextFile { name = ".dbDirLock"; text = ""; destination = "/lib/ghidra/Ghidra/.dbDirLock"; })
      ] ++ extension-list;
      nativeBuildInputs = [
        makeBinaryWrapper
        python3
      ];

      # Wrap lib/ghidra/support/launch.sh to have NIX_GHIDRAHOME set, as extensions then work
      # Also add python3
      postBuild = ''
        wrapProgram "$out/bin/ghidra" \
          --set NIX_GHIDRAHOME "$out/lib/ghidra/Ghidra" \
          --prefix PATH : ${lib.makeBinPath [ python3 ]}
        wrapProgram "$out/lib/ghidra/support/launch.sh" \
          --set NIX_GHIDRAHOME "$out/lib/ghidra/Ghidra" \
          --prefix PATH : ${lib.makeBinPath [ python3 ]}
      '';
    };
    */
    /*
    ghidra-with-extensions = {
      ghidra,
      symlinkJoin,
    }: extension-list: symlinkJoin {
      name = "ghidra-with-extensions";
      paths = [
        ghidra
      ] ++ extension-list;
    };
    */
    ghidra-with-extensions =
    let
      fixup-per-extension = extension: ''
        ln -s "${extension}/lib/ghidra/Ghidra/Extensions/${extension.pname}" "$out/lib/ghidra/Ghidra/Extensions/${extension.pname}"
      '';
    in {
      ghidra,
      lib,
    }: extension-list: ghidra.overrideAttrs (_final: prev: {
      pname = "ghidra-with-extensions";
      postFixup = prev.postFixup + (lib.strings.join "\n" (map fixup-per-extension extension-list));
    });
  in {
    packages.${system} = exts-attrs // { ghidra-with-extensions = pkgs.callPackage ghidra-with-extensions {} exts; };
    overlays.default = _final: prev: {
      ghidra-with-extensions = prev.callPackage ghidra-with-extensions {};
      ghidra-extensions = prev.ghidra-extensions // exts-attrs;
    };
  };
}
