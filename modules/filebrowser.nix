{
  den,
  inputs,
  ...
}: {
  flake-file.inputs = {
    luciole.url = "github:noctalia-dev/luciole";
    # nixpkgs.follows = "nixpkgs";
  };
  den.aspects.filebrowser = {
    host,
    user,
  }: {
    nixos = {pkgs, ...}: {
      imports = [inputs.luciole.nixosModules.default];

      programs.luciole.enable = true;
      services.gvfs.enable = true;
    };
    homeManager = {
      xdg.configFile."luciole/colors.toml".source = ../assets/config/luciole/colors.toml;
    };
  };
}
