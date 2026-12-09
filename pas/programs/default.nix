{ config, pkgs, inputs, system, ... }:

{
  imports = [
    ./kitty.nix
    ./vscodium.nix
    ./rider.nix
    ./nixvim
    ./fuzzel.nix
    ./hyfetch.nix
  ];

  home.packages = with pkgs; [
    nixfmt
    nixd
    onlyoffice-desktopeditors
    discord
    element-desktop
    mattermost-desktop
    geogebra6
    xournalpp
    seahorse
    pavucontrol
    unzip

    dolphin-emu
    melonds
    mgba
    mesen
    mdbook
    mangohud
    aseprite
    godot_4-mono
    okteta
    (pkgs.symlinkJoin {
      name = "ghidra-all";
      paths = [
        ghidra
        (ghidra.withExtensions (p: [
          #p.gamecube-loader
          pkgs.ghidra-extensions.gamecube-loader
          p.sleighdevtools
        ]))
      ];
    })
    /*
    (ghidra.withExtensions (p: [
      #p.gamecube-loader
      pkgs.ghidra-extensions.gamecube-loader
      p.sleighdevtools
    ]))
    #ghidra
    */
    rizin
    imhex
    /*
    (conan.overrideAttrs (final: prev: {
      version = "2.19.1";
      src = pkgs.fetchFromGitHub {
        owner = "conan-io";
        repo = "conan";
        tag = final.version;
        hash = "sha256-ojBw8SIZSzKT3j0nQw7ZEPOeGucdnwg4lpc4MG81K/I=";
      };
      disabledTestPaths = prev.disabledTestPaths ++ [ "test/functional/command/test_new.py" ];
    }))
    */

    prismlauncher
    yt-dlp
    clang-manpages
    kdePackages.kfind
    kdePackages.kmail
    haruna
    vlc
    fluidsynth
    #(callPackage ./musescore.nix {})
    musescore
    (callPackage ./lmms.nix {})
    rosegarden
    blender

    cdrtools
    kooha
    foliate
    gimp3
    #zotero
    tn5250
  ] ++ [
    inputs.zen-browser.packages."${system}".default
  ];

  programs = {
    git = {
      enable = true;
      settings = {
        advice.addIgnoredFile = false;
	pull.rebase = false;
      };
    };
    htop.enable = true;
    firefox = {
      enable = true;
      configPath = "${config.xdg.configHome}/mozilla/firefox";
    };
  };

  xdg.desktopEntries.musescore = {
    name = "MuseScore 4";
    comment = "Music Notation Application";
    icon = ./musescore.png;
    exec = "musescore %U";
    mimeType = [
      "application/x-musescore"
      "x-scheme-handler/musescore"
      "application/x-sf2"
      "application/x-sf3"
    ];
    categories = [
      "Audio" "Midi" "Qt"
    ];
  };

  xdg.desktopEntries.lmms = {
    name = "LMMS";
    comment = "Digital audio workstation";
    icon = ./lmms.png;
    exec = "lmms %U";
    mimeType = [
      "audio/midi"
    ];
    categories = [
      "Audio" "Midi"
    ];
  };
}
