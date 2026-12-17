{ self, inputs, ... }: {

  flake.nixosModules.networking = { pkgs, lib, ... }: {
    networking.hostName = "nixos";
    networking.networkmanager.enable = true;
    networking.nameservers = [ "1.1.1.1" "8.8.8.8"];
    networking.networkmanager.settings = {
      "device-wifi-p2p" = {
        "wifi.p2p-device-managed" = false;
      };
    };
    networking.firewall = {
      enable = true;
      #allowedTCPPorts = [ 42420 52525 ];
      #allowedUDPPorts = [ 42420 52525 ];
    };
  };
}
