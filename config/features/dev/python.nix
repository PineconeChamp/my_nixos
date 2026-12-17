{ self, inputs, ... }: {

  flake.nixosModules.python = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      python315
      python313Packages.pip
    ];
  };
}
