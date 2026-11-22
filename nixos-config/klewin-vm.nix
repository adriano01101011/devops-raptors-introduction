{ config, pkgs, ... }:

{
  networking.hostName = "klewin-vm";

  environment.systemPackages = with pkgs; [
    fastfetch
  ];

  programs.zsh = {
    enable = true;
    shellAliases = {
      fast = "fastfetch";
    };
  };

  users.defaultUserShell = pkgs.zsh;
}