{
  description = "Introduction";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  };

  outputs = { self, nixpkgs, ... } @inputs: {
    nixosConfigurations.adrian-vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./general-configuration.nix
        ./device-specific/adrian-vm.nix
      ];
    };

    nixosConfigurations.klewin-vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./general-configuration.nix
        ./device-specific/klewin-vm.nix
      ];
    };

    apps."x86_64-linux".adrian-vm = {
      type = "app";
      program = "${self.nixosConfigurations.adrian-vm.config.system.build.vm}/bin/run-adrian-vm-vm";
      meta.description = "Start adrian-vm";
    };

    apps."x86_64-linux".klewin-vm = {
      type = "app";
      program = "${self.nixosConfigurations.klewin-vm.config.system.build.vm}/bin/run-klewin-vm-vm";
      meta.description = "Start klewin-vm";
    };
  };
}