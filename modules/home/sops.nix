{
  uberOS,
  host,
  inputs,
  lib,
  ...
}:
let
  inherit (uberOS) username hostname sopsEnable;
in
{
  sops = lib.mkIf (sopsEnable == true) {
    defaultSopsFile = ./../../secrets/secrets.yaml;
    age.sshKeyPaths = [ "/home/${username}/.ssh/id_ed25519" ];

    # Some secrets are available only to specific hosts
    secrets."syncthing/${hostname}/cert.pem" = {
      sopsFile = ./../../secrets/${hostname}/secrets.yaml;
    };
    secrets."syncthing/${hostname}/key.pem" = {
      sopsFile = ./../../secrets/${hostname}/secrets.yaml;
    };
    secrets."gpg/${username}/signing" = {
      sopsFile = ./../../secrets/${hostname}/secrets.yaml;
    };
    secrets.git = { };
  };

  systemd.user.services.mbsync.Unit.After = [ "sops-nix.service" ];
}
