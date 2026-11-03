self: super: {
  lens-desktop = super.lens-desktop.overrideAttrs (old: {
    version = "2026.1.161237";

    src = super.fetchurl {
      url = "https://api.k8slens.dev/binaries/Lens-2026.1.161237-latest.x86_64.AppImage";
      hash = "12wqibs652v9pdahn9nm0g1i296fy4qxn4cv186c6qa557k6jmcm";
    };
  });
}
