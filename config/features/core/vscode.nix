{ self, inputs, ... }: {

  flake.nixosModules.vscode = { pkgs, lib, ... }: {
    environment.systemPackages = with pkgs; [
      vscode
    ];
  };
}
