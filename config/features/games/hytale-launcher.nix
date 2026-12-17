{ self, inputs, ... }: {

  flake.nixosModules.hytale-launcher = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      inputs.hytale-launcher.packages.x86_64-linux.default
    ];
  };
}
