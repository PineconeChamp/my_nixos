{ self, inputs, ... }: {

  flake.nixosModules.pureref = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      pureref
    ];
  };
}
