{ config, pkgs, inputs, ... }:

{

  imports = [
    ./global
    ./features/hyprland.nix
    ./features/kitty.nix
    ./features/pokefetch.nix
    ./features/obs.nix
    ./features/zen-browser.nix
    ./features/quickshell.nix
    ./features/neovim.nix
    ./features/dolphin.nix
  ];

  dotfiles = "${config.home.homeDirectory}/Projects/nixos-dotfiles/config";

  programs.bash = {
    enable = true;
    profileExtra = ''
      export GTK_USE_PORTAL="1"

      if uwsm check may-start && [ "$XDG_VTNR" = 1 ]; then
        exec uwsm start hyprland-uwsm.desktop
      fi
    '';
  };

  programs.tmux = {
    enable = true;
    clock24 = true;
  };

  programs.vscodium = {
    enable = true;

    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        vscodevim.vim
        esbenp.prettier-vscode
        dbaeumer.vscode-eslint
        bradlc.vscode-tailwindcss
        jnoortheen.nix-ide
        catppuccin.catppuccin-vsc-icons
        catppuccin.catppuccin-vsc
      ];

      userSettings = {
        "editor.formatOnSave" = true;
        "editor.defaultFormatter" = "esbenp.prettier-vscode";
        "editor.tabSize" = 2;
        "editor.lineNumbers" = "relative";
        "editor.cursorSurroundingLines" = 8;

        # vim settings
        "vim.leader" = "<space>";
        "vim.useSystemClipboard" = true;
        "vim.hlsearch" = true;
        "vim.incsearch" = true;
        "vim.useCtrlKeys" = true;
        "vim.handleKeys" = {
          "<C-p>" = false;  # keep VSCodium's quick open
          "<C-b>" = false;  # keep sidebar toggle
        };

        "vim.normalModeKeyBindingsNonRecursive" = [
          { before = [ "<leader>" "e" ]; commands = [ "workbench.action.toggleSidebarVisibility" ]; }
          { before = [ "<leader>" "f" "f" ]; commands = [ "workbench.action.quickOpen" ]; }
          { before = [ "<leader>" "f" "g" ]; commands = [ "workbench.action.findInFiles" ]; }
          { before = [ "<leader>" "w" ]; commands = [ "workbench.action.files.save" ]; }
          { before = [ "H" ]; commands = [ "workbench.action.previousEditor" ]; }
          { before = [ "L" ]; commands = [ "workbench.action.nextEditor" ]; }
        ];

        "vim.insertModeKeyBindings" = [
          { before = [ "j" "k" ]; after = [ "<Esc>" ]; }
        ];

        "workbench.colorTheme" = "Catppuccin Mocha";
        "workbench.iconTheme" = "catppuccin-mocha";
      };
    };
  };

  home.packages = with pkgs; [
    gimp
    azahar
    gowall
    spotify
    obsidian

    inputs.prismlauncher.packages.${stdenv.hostPlatform.system}.default
    jdk25

    kdePackages.kamoso
    kdePackages.okular

    discord

    arduino-cli
    python3

    osu-lazer-bin
    geogebra

    heroic
  ];

}
