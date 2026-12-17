{ self, inputs, ... }: {

  flake.nixosModules.arnis = { pkgs, lib, ... }: {
    environment.systemPackages = [
      (pkgs.arnis.overrideAttrs (oldAttrs: {
        makeWrapperArgs = (oldAttrs.makeWrapperArgs or [ ]) ++ [
          "--prefix" "GIO_EXTRA_MODULES" ":" "${pkgs.glib-networking}/lib/gio/modules/"
          "--set" "WEBKIT_DISABLE_COMPOSITING_MODE" "1"
        ];
      }))
    ];
  };
}
