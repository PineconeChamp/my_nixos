{ self, inputs, ... }: {

  flake.nixosModules.orca-slicer = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      orca-slicer
    ];
  };
}
