{
  den,
  pkgs,
  ...
}: {
  den.aspects.steam = {
    nixos = {
      pkgs,
      lib,
      ...
    }: {
      nixpkgs.config.allowUnfree = true;

      programs.steam = {
        enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = false;
      };
    };
  };
}
