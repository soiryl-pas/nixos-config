{ pkgs, ... }:
let
  ghidra-extensions = with pkgs.ghidra-extensions; [
    gamecube-loader
  ];

  ghidra-extension-to-configFile = ext: {
    name = "${ext.pname}";
    value = {
      #target = "ghidra/${pkgs.ghidra.distroPrefix}/Extensions/${ext.pname}";
      target = "ghidra/${pkgs.ghidra.distroPrefix}/Extensions/";
      source = ext;
    };
  };
in {
  xdg.configFile = builtins.listToAttrs (map ghidra-extension-to-configFile ghidra-extensions);
}
