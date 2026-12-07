{ config, osConfig, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    themeFile = "Dracula";
    font = {
      #name = "CozetteCrossedSevenVector";
      name = "Unifont";
      size = osConfig.custom.kitty-font-size;
    };
    settings = {
      modify_font = "cell_width 50%";
      cursor = "#c981ef";
    };
  };

  /*
  fonts.fontconfig.configFile = {
    cozette-crossed-seven-vector-add-spacing = {
      enable = true;
      priority = 5;
      # From the kitty documentation
      text = ''
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
<match target="scan">
    <test name="family">
        <string>CozetteCrossedSevenVector</string>
    </test>
    <edit name="spacing">
        <int>100</int>
    </edit>
</match>
</fontconfig> 
      '';
    };
  };
  */

  /*
  programs.alacritty = {
    enable = true;
    settings = {
      colors.cursor.cursor = "#c981ef";
      font = {
        normal = {
          family = "Unifont";
          style = "Regular";
        };
        size = 12.0;
      };
    };
    theme = "dracula";
  };
  */
}
