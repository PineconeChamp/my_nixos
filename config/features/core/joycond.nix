{ self, inputs, ... }: {

  flake.nixosModules.joycond = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      joycond
    ];
    services.joycond.enable = true;
  };
}
