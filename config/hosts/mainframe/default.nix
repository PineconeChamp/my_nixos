{ self, inputs, ...}: {
  flake.nixosConfigurations.homeSys = inputs.nixpkgs.lib.nixosSystem {

    modules = [
      self.nixosModules.homeSysHardware
      self.nixosModules.desktop
      self.nixosModules.fonts
      inputs.nix-snapd.nixosModules.default
      self.nixosModules.defaultApps
      self.nixosModules.hyprland
      self.nixosModules.noctalia
      self.nixosModules.firefox
      self.nixosModules.spotify
      self.nixosModules.discord
      self.nixosModules.steam
      self.nixosModules.proton
      self.nixosModules.godot
      self.nixosModules.krita
      self.nixosModules.blender
      self.nixosModules.prismlauncher
      self.nixosModules.reaper
      self.nixosModules.wine
      self.nixosModules.bottles
      self.nixosModules.qpwgraph
      self.nixosModules.yabridge
      self.nixosModules.wine-yabridge
      self.nixosModules.audio-plugins
      self.nixosModules.obs-studio
      self.nixosModules.opentabletdriver
      self.nixosModules.lunar-client
      self.nixosModules.vscode
      self.nixosModules.osu
      self.nixosModules.orca-slicer
      self.nixosModules.vintagestory
      self.nixosModules.hytale-launcher
      self.nixosModules.quickshell
      self.nixosModules.arnis
      self.nixosModules.cargo
      self.nixosModules.pureref
      self.nixosModules.darktable
      self.nixosModules.polkit
      self.nixosModules.nix-ld
      self.nixosModules.python
      self.nixosModules.joycond
      self.nixosModules.direnv
      self.nixosModules.sunshine
      self.nixosModules.controllerhub
    ];

    system.stateVersion = "26.05"; # Did you read the comment?
  };
}
