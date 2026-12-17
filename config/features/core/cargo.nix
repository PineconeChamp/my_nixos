{ self, inputs, ... }: {

  flake.nixosModules.cargo = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      cargo
    ];
  };
}
