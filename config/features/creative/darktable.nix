{ self, inputs, ... }: {

  flake.nixosModules.darktable = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      darktable
    ];
  };
}
