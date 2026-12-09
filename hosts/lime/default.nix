{ pkgs, ... }:

{
  imports = [

    ./hardware-configuration.nix
    ../common/global

    ../common/optional/hyprland.nix
    ../common/optional/waydroid.nix
    ../common/optional/claoudflare-warp.nix

  ];

  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = ["uther"];

  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  networking = {
    hostName = "lime-nixos";
    firewall.allowedTCPPorts = [ 5900 ];
    nameservers = [ "1.1.1.1" "1.0.0.1" ];

    networkmanager = {
      insertNameservers = ["1.1.1.1" "1.0.0.1"];
      wifi.powersave = false;
    };
  };

  services.getty = {
    autologinUser = "uther";
  };

  services.logind = {
    lidSwitch = "ignore";
    lidSwitchExternalPower = "ignore";
    lidSwitchDocked = "ignore";
  };

  users.users.uther = {
    isNormalUser = true;
    extraGroups = [ "wheel" "dialout" ];
  };

  environment.systemPackages = with pkgs; [
    kitty just wayvnc android-tools
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      vulkan-loader
      vulkan-validation-layers
      vulkan-extension-layer
    ];
  };
  services.xserver.videoDrivers = [ "amdgpu" ];
}

