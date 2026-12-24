{ lib, config, ... }:
with lib;
let
  homeDirectory = config.home.homeDirectory;
in
{

  options.uberOS = {
    username = mkOption {
      type = types.str;
      example = "non";
      description = "username for your machine";
    };
    gitUsername = mkOption {
      type = types.str;
      example = "saltnfat";
      description = "Git username for configuration.";
    };
    gitEmail = mkOption {
      type = types.str;
      example = "jwingy@gmail.com";
      description = "Git email for configuration.";
    };
    hostname = mkOption {
      type = types.str;
      description = "Machine hostname, can have .local suffix or a fqdn if needed";
      example = "ma-cool-computer";
    };

    gpgSigningKeyId = mkOption {
      type = types.str;
      example = "";
      description = "Used for letting git know to use your gpg key to sign commits";
      default = "";
    };

    # Set Display Manager
    # `tui` for Text login
    # `sddm` for graphical GUI (default)
    # SDDM background is set with stylixImage
    displayManager = mkOption {
      type = types.enum [
        "tui"
        "sddm"
      ];
      default = "sddm";
      description = "Display manager to use.";
    };

    gpuProfile = mkOption {
      type = types.enum [
        "amd"
        "nvidia"
        "nvidia-laptop"
        "amd-nvidia-hybrid"
        "intel"
        "vm"
      ];
      example = "nvidia";
      description = "GPU profile for drivers.";
    };

    securebootEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Whether to enable secureboot (using lanzaboote)";
    };

    powerprofilesEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Enable power profiles daemon";
    };

    nvmePowerFixEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Whether to enable certain modifications that may fix nvme power management issues";
    };

    pcieASPMDisable = mkOption {
      type = types.bool;
      default = false;
      description = "Whether to enable modifications that disable pcie aspm (may fix suspend issues)";
    };

    oled = mkOption {
      type = types.bool;
      default = false;
      description = "If true, certain oled burn-in protection features will be enabled";
    };

    gamingEnable = mkOption {
      type = types.bool;
      default = false;
      description = "If true, will install gaming related packages and features.  Can save substantial time during install if this is disabled";
    };

    steamOSExperience = mkOption {
      type = types.bool;
      default = false;
      description = "If true, will enable Jovian-NixOS options to allow a steam OS/Deck like experience including booting into steam big picture mode";
    };

    kdeEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Enable KDE";
    };

    logitechEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Enable logitech device support";
    };

    localHardwareClock = mkOption {
      type = types.bool;
      default = false;
      description = "Set hardware clock to local time for better interop with some dual boot or vm setups.";
    };

    # Enable/disable bundled applications
    tmuxEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable tmux.";
    };
    alacrittyEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable Alacritty.";
    };

    syncthingEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable Syncthing.";
    };

    obsStudioEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable OBS Studio.";
    };

    sopsEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable SOPS for secrets management.  New hosts need their pub key to be enrolled by an existing trusted host.";
    };

    # Hyprland Settings
    # You can configure multiple monitors.
    # Inside the quotes, create a new line for each monitor.
    extraMonitorSettings = mkOption {
      type = types.lines;
      default = "

    ";
      description = "Extra monitor settings for Hyprland.";
    };

    x11ScaleFactor = mkOption {
      type = types.str;
      default = "1.0";
      description = "Scale factor for x11 applications";
    };

    # Bar/Shell Settings
    # Choose between noctalia or waybar
    barChoice = mkOption {
      type = types.enum [
        "noctalia"
        "waybar"
        "dms"
      ];
      default = "dms";
      description = "Bar/Shell choice.";
    };

    # Waybar Settings (used when barChoice = "waybar")
    clock24h = mkOption {
      type = types.bool;
      default = false;
      description = "Use 24h clock in Waybar.";
    };

    # Program Options
    # Set Default Browser (google-chrome-stable for google-chrome)
    # This does NOT install your browser
    # You need to install it by adding it to the `packages.nix`
    # or as a flatpak
    #
    # refactor TODO: make the options we provide install
    browser = mkOption {
      type = types.str;
      default = "zen-beta";
      description = "Default browser.";
    };

    # Note: kitty, wezterm, alacritty have to be enabled in `variables.nix`
    # Setting it here does not enable it. Kitty is installed by default
    # refactor TODO: combine package insallation and default and options,
    # and make this a package argument so unstable can be given
    terminal = mkOption {
      type = types.str;
      default = "alacritty";
      description = "Default system terminal.";
    };

    shell = mkOption {
      type = types.str;
      default = "zsh";
      description = "Default terminal shell";
    };

    # locale
    timezone = mkOption {
      type = types.str;
      default = "America/New_York";
      description = "timezone";
    };
    locale = mkOption {
      type = types.str;
      default = "en_US.UTF-8";
      description = "locale";
    };
    LCVariables = mkOption {
      type = types.str;
      default = "en_US.UTF-8";
      description = "LC variables";
    };

    # Keyboard and Console
    keyboardLayout = mkOption {
      type = types.str;
      default = "us";
      description = "Keyboard layout.";
    };
    keyboardVariant = mkOption {
      type = types.str;
      default = "";
      description = "Keyboard variant.";
    };
    consoleKeyMap = mkOption {
      type = types.str;
      default = "us";
      description = "Console key map.";
    };

    # For hybrid support (Intel/NVIDIA Prime or AMD/NVIDIA)
    intelID = mkOption {
      type = types.str;
      default = "PCI:1:0:0";
      description = "Intel GPU Bus ID.";
    };
    amdgpuID = mkOption {
      type = types.str;
      default = "PCI:5:0:0";
      description = "AMD GPU Bus ID.";
    };
    nvidiaID = mkOption {
      type = types.str;
      default = "PCI:0:2:0";
      description = "Nvidia GPU Bus ID.";
    };

    # Enable Printing Support
    printEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Enable printing support.";
    };
    scannerEnable = mkOption {
      type = types.bool;
      default = false;
      description = "Enable scanning support.";
    };

    # Yazi is default File Manager.
    thunarEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Enable Thunar GUI File Manager.";
    };

    # Themes, waybar and animation

    # Set Stylix Image
    # This will set your color palette
    # Default background
    # Add new images to ~/uberOS/wallpapers
    stylixImage = mkOption {
      type = types.path;
      example = "../../wallpapers/mountainscapedark.jpg";
      description = "Wallpaper image for Stylix.";
    };
    waybarChoice = mkOption {
      type = types.path;
      example = "../../modules/home/waybar/waybar-curved.nix";
      description = "Path to Waybar configuration file.";
    };
    animChoice = mkOption {
      type = types.path;
      example = "../../modules/home/hyprland/animations-def.nix";
      description = "Path to animation configuration file.";
    };

    smartdEnable = mkOption {
      type = types.bool;
      default = true;
      description = "Can be disabled for hosts without real disks.";
    };

    hostIsVM = mkOption {
      type = types.bool;
      default = false;
      description = "Set to true if the host is a VM.  Will enable vm guest features";
    };

    # Set network hostId if required (needed for zfs)
    # Otherwise leave as-is
    hostId = mkOption {
      type = types.str;
      default = "5ab03f50";
      description = "Network hostId.";
    };

    # Default applications per MIME type (consumed by Home Manager xdg.mimeApps)
    # Example value:
    # {
    #   "application/pdf" = ["okular.desktop"];       # PDF handler
    #   "x-scheme-handler/http" = ["google-chrome.desktop"];  # Browser
    # }
    mimeDefaultApps = mkOption {
      type = types.attrsOf (types.listOf types.str);
      default = {
        # Web browser
        "x-scheme-handler/http" = [ "zen-beta.desktop" ]; # or brave-browser.desktop, firefox.desktop, etc.
        "x-scheme-handler/https" = [ "zen-beta.desktop" ];
        "text/html" = [ "zen-beta.desktop" ];
      };

      description = ''
        Attribute set mapping MIME types or URL schemes to lists of .desktop IDs.
        Applied to xdg.mimeApps.defaultApplications for the user on this host.
      '';
    };

    # Power management settings

    gracePeriod = mkOption {
      type = types.str;
      default = "180";
      description = "The period of time to wait until the screen is actually locked";
    };

    lockTimeout = mkOption {
      type = types.int;
      default = 120;
      description = "The period of time to wait until the screen is actually locked";
    };

    screenTimeout = mkOption {
      type = types.int;
      default = 300;
      description = "The period of time to wait until the screen is turned off";
    };

    suspendTimeout = mkOption {
      type = types.int;
      default = 3600; # 1 hr
      description = "The period of time to wait until the system suspends (sleeps)";
    };
  };
}
