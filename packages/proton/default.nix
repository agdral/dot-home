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
      url = "https://proton.me/download/pass/linux/x64/proton-pass_1.46.0_amd64.deb";
      sha256 = "0x96i4hp86hsa0kk21815j1bxn93z11gv57wqf4pxzgdyjfz40ha";
    };
  });

  name = "proton";
in {
  options.dotPack.${name} = mkEnableOption "${name}";
  config = mkIf cfg.${name} {
    home.packages = [
      pkgs.proton-pass
    ];
  };
}
