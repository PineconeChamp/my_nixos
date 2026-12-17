{ self, inputs, ... }: {

  flake.nixosModules.direnv = { pkgs, lib, ... }: {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
