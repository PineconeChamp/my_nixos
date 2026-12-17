{ self, inputs, ... }: {

  flake.nixosModules.steam = { pkgs, lib, ... }: {
    programs.steam.enable = true;
    programs.steam.gamescopeSession.enable = true;

    environment.systemPackages = with pkgs; [
      mangohud
      steam-run
    ];
    
    programs.gamemode.enable = true;
  };
}
