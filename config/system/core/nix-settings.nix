{ self, inputs, ... }: {
  flake.nixosModules.nix = { pkgs, lib, ... }: {
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nixpkgs.config.allowUnfree = true;
    security.polkit.enable = true;
    xdg.mime.defaultApplications = {
      "inode/directory" = [ "org.kde.dolphin.desktop" ];
    };
    services.dbus.enable = true;
    services.snap.enable = true;       

    hardware.opentabletdriver.enable = true;
    hardware.uinput.enable = true;
    boot.kernelModules = [ "uinput" ];
    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
      ];
      config = {
        common = {
          # Use xdg-desktop-portal-hyprland for screen sharing
          "org.freedesktop.impl.portal.ScreenCast" = [ "hyprland" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "hyprland" ];
          # Use gtk for file pickers/etc
          default = [ "hyprland" "gtk" ];
        };
      };
    };
    programs.obs-studio = {
      enable = true;
      package = pkgs.obs-studio.override {
        ffmpeg = pkgs.ffmpeg_7-full; # Ensures full NVENC support hooks
      };
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-pipewire-audio-capture
        obs-backgroundremoval
      ];
    };
    programs.bash.interactiveShellInit = ''
      eval "$(direnv hook bash)"
    '';
    programs.bash.promptInit = ''
      PS1='\n\[\033[1;32m\][\u@\h:\w]\$\[\033[0m\] '
    '';
  };
}

