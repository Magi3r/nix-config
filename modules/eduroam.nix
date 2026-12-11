{
  den.aspects.eduroam = {
    user,
    host,
    ...
  }: {
    nixos = {
      pkgs,
      lib,
      config,
      ...
    }: {
      sops.secrets.eduroam_env = {};
      networking.networkmanager.ensureProfiles = {
        environmentFiles = [config.sops.secrets.eduroam_env.path];
        profiles = let
          genConnection = ssid: {
            connection = {
              id = ssid;
              type = "802-11-wireless";
              permissions = "user:random:;";
            };
            "802-11-wireless" = {
              inherit ssid;
              mode = "infrastructure";
            };
            "802-11-wireless-security" = {
              key-mgmt = "wpa-eap";
            };
            "802-1x" = {
              eap = "ttls";
              phase2-auth = "mschapv2";
              ca-cert =
                "file://"
                + pkgs.fetchurl {
                  url = "https://repo.harica.gr/certs/HARICA-TLS-Root-2021-ECC.der";
                  hash = "sha256-P5nMR0rPzk3+1YeUZl5HjRVHc58ueA8btMqbEzCX1AE=";
                };
              anonymous-identity = "\${EDUROAM_ANON_ID}";
              identity = "\${EDUROAM_ID}";
              password = "\${EDUROAM_PASSWORD}";
              domain-suffix-match = "\${EDUROAM_DOMAIN_SUFFIX}";
            };
          };
        in {
          eduroam = genConnection "eduroam";
        };
      };
    };
  };
}
