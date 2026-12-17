{ self, inputs, ... }: {

  flake.nixosModules.lunar-client = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      lunar-client
    ];
  };
}
