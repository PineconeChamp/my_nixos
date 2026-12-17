
{ self, inputs, ... }: {

  flake.nixosModules.controllerhub = { pkgs, ... }:

    let
      controllerHubPython = pkgs.python313.withPackages (ps: [
        ps.evdev
      ]);

      controllerHubDirectory =
        "/home/pine/Documents/Projects/Programming/Services/C-Hub-Client";

    in {
      systemd.services.controllerhub = {
        description = "ControllerHub UDP Gamepad Bridge";

        wantedBy = [ "multi-user.target" ];

        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];

        serviceConfig = {
          Type = "simple";

          User = "pine";
          SupplementaryGroups = [ "uinput" ];

          WorkingDirectory = controllerHubDirectory;

          ExecStart =
            "${controllerHubPython}/bin/python ${controllerHubDirectory}/controllerhub.py";

          Restart = "on-failure";
          RestartSec = "2s";
        };
      };

      networking.firewall.interfaces.enp59s0.allowedUDPPorts = [
        26760
      ];

      services.udev.extraRules = ''
        SUBSYSTEM=="input", KERNEL=="event*", ATTRS{name}=="ControllerHub Joy-Con*", OWNER="pine", MODE="0600"
      '';
    };
}

