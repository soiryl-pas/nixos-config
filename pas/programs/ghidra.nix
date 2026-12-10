{ pkgs, ... }:
let
  ghidra-extensions = with pkgs.ghidra-extensions; [
    gamecube-loader
  ];

  ghidra-extension-to-configFile = ext: {
    name = "${ext.pname}";
    value = {
      target = "ghidra/${pkgs.ghidra.distroPrefix}/Extensions/${ext.pname}";
      source = "${ext}/lib/ghidra/Ghidra/Extensions/${ext.pname}";
    };
  };
in {
  #xdg.configFile = builtins.listToAttrs (map ghidra-extension-to-configFile ghidra-extensions);
}
