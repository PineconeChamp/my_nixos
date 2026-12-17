{ self, inputs, ... }: {

  flake.nixosModules.quickshell = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      quickshell
    ];
  };
}
