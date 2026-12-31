{
  config,
  pkgs,
  lib,
  ...
}:

{

  config = lib.mkIf (config.uberOS.gamingEnable == true) {
    ####################
    # Gaming Packages  #
    ####################
    environment.systemPackages = with pkgs; [
      # Launchers
      heroic
      # lutris (optional)

      # Emulators
      # TODO: try retroarch-free to see if it at least skips lengthy compiling requirement
      # if not, select specific cores as shown here: https://nixos.wiki/wiki/RetroArch
      retroarch-full
      retroarch-assets

      # Steam / Proton helpers
      protonup-qt
      protontricks
      cabextract # dependency for Winetricks/Protontricks

      # Graphics | Vulkan/Direct3D translation for Proton / Wine / games
      dxvk
      vkd3d

      # Wine & helpers
      wineWow64Packages.full
      winetricks
      faudio

      # Performance tools
      gamemode
      #mangohud
      gamescope
    ];

    ####################
    # Environment Vars #
    ####################
    environment.sessionVariables = {
      # Default 64-bit Wine prefix for modern games
      WINEPREFIX = "$HOME/.wine";
      WINEARCH = "win64";

      # Vulkan / gaming tweaks
      MANGOHUD = "1";
      OBS_VKCAPTURE = "1";
      RADV_TEX_ANISO = "16";

      # Explicit Wine paths for Winetricks / Protontricks (avoids unknown arch)
      WINE = "/run/current-system/sw/bin/wine";
      WINESERVER = "/run/current-system/sw/bin/wineserver";
    };

    ####################
    # Steam Setup      #
    ####################
    hardware.steam-hardware.enable = true;

    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      protontricks.enable = true;
      extest.enable = true; # Wayland support

      # Optional Steam features
      # remotePlay.openFirewall = true;
      # dedicatedServer.openFirewall = true;

      package = pkgs.steam.override {
        extraEnv = {
          MANGOHUD = "1";
          USEMANGOHUD = "1";
          OBS_VKCAPTURE = "1";
          RADV_TEX_ANISO = "16";
          GAMEMODERUN = "1";
          PROTON_ENABLE_WAYLAND = "1";
          PROTON_DLSS_UPGRADE = "1";
          PROTON_ENABLE_HDR = "1";
          DXVK_HDR = "1";
          ENABLE_HDR_WSI = "1";
          LD_PRELOAD = ""; # Fix stuttering caused by Steam game recorder feature
          __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1"; # let shader cache go past limit (for nvidia)
        };
      };

      extraPackages = with pkgs; [
        gamescope
        mangohud
        gamemode
      ];

      extraCompatPackages = with pkgs; [
        #steamtinkerlaunch # Proton configuration tool
        proton-ge-bin
      ];
    };

    ####################
    # Gamemode Config  #
    ####################
    programs.gamemode.enable = true;

    programs.gamescope = {
      enable = true;
      args = [
        "--adaptive-sync"
        "--hdr-enabled"
        "--mangoapp"
        "--rt"
        "--steam"
        "--expose-wayland"
      ];

    };
  };
}
