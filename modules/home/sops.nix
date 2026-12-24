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
    secrets."syncthing/${hostname}/cert.pem" = { };
    secrets."syncthing/${hostname}/key.pem" = { };
    secrets.git = { };
    secrets."gpg/${username}/signing" = { };
  };

  systemd.user.services.mbsync.Unit.After = [ "sops-nix.service" ];
}
