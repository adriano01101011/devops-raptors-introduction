{ config, pkgs, ... }:

{
  networking.hostName = "adrian-vm";

  environment.systemPackages = with pkgs; [
    btop
  ];

  services.openssh.settings.PermitRootLogin = "yes";
}