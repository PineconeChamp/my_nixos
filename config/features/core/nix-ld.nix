{ self, inputs, ... }: {

  flake.nixosModules.nix-ld = { pkgs, lib, ... }: {
    programs.nix-ld = {
      enable=true;
      libraries = with pkgs; [
        stdenv.cc.cc
        zlib
        libusb1
        udev
        systemd
        dbus
        libGL
        vulkan-loader
        webkitgtk_4_1
        libsoup_3
        gtk3
        gdk-pixbuf
        cairo
        glib
        pipewire
        SDL2
        wayland
        xorg.libX11
        xorg.libxcb
      ];
    };
    services.udev.extraRules = ''
      # Oculus USB devices, including Rift S HMD/cameras and hidraw interfaces.
      SUBSYSTEM=="usb", ATTRS{idVendor}=="2833", MODE="0666", GROUP="video", TAG+="uaccess"
      KERNEL=="hidraw*", ATTRS{idVendor}=="2833", MODE="0666", GROUP="video", TAG+="uaccess"

      # Keep the Rift S camera's USB device awake while tracking is in use.
      ACTION=="add|bind", SUBSYSTEM=="usb", ATTR{idVendor}=="2833", ATTR{idProduct}=="4051", TEST=="power/control", ATTR{power/control}="on"
    '';
  };
}
