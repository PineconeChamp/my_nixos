{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # Low latency kernal modules for music
    musnix.url = "github:musnix/musnix";
    
    # Nixify flatpak installs
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    
    # snappkgs
    nix-snapd = {
      url = "github:nix-community/nix-snapd";
    };

    # Hytale
    hytale-launcher = {
      url = "github:JPyke3/hytale-launcher-nix";
    };

  };

  outputs = inputs: 
	inputs.flake-parts.lib.mkFlake {inherit inputs;} 
	(inputs.import-tree ./config);
}
