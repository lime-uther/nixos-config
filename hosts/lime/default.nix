{ pkgs, ... }:

{
  imports = [

    ./hardware-configuration.nix
    ../common/global

    ../common/optional/hyprland.nix
    ../common/optional/waydroid.nix

  ];

  programs.virt-manager.enable = true;
  users.groups.libvirtd.members = ["uther"];

  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  networking.hostName = "lime-nixos";
  networking.firewall.allowedTCPPorts = [ 5900 ];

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

