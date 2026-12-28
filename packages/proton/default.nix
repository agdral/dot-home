{
  pkgs,
  config,
  lib,
  ...
}:
with lib; let
  cfg = config.dotPack;
  proton-pass-new = pkgs.proton-pass.overrideAttrs (oldAttrs: {
    src = pkgs.fetchurl {
      url = "https://proton.me/download/pass/linux/x64/proton-pass_1.45.0_amd64.deb";
      sha256 = "0zcq69wkfcj8sx1v94h2brzpblbyd5bbblgb38zp6sh4gkgcszak";
    };
  });

  name = "proton";
in {
  options.dotPack.${name} = mkEnableOption "${name}";
  config = mkIf cfg.${name} {
    home.packages = [
      proton-pass-new
    ];
  };
}
