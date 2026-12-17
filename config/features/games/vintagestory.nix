{ self, inputs, ... }: {

  flake.nixosModules.vintagestory = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      vintagestory
    ];
  };
}
