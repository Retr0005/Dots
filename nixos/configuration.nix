{ inputs
, lib
, config
, pkgs
, ...
}: let 
  dankMono = pkgs.stdenvNoCC.mkDerivation {
    pname = "dank-mono";
    version = "1.0";
    src = ./fonts;
    phases = [ "installPhase" ];

    installPhase = ''
      mkdir -p $out/share/fonts/opentype
      cp $src/DankMono* $out/share/fonts/opentype/
      '';
  };
in{
  imports = [
    ../modules/nixos/niri.nix
    ./hardware.nix
  ];

  fonts = {
    packages = with pkgs; [
      dankMono
    ] ++ (builtins.filter lib.isDerivation (builtins.attrValues nerd-fonts));
    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "Dank Mono" ];
      };
    };
  };

  nixpkgs = {
    overlays = [
      inputs.fenix.overlays.default
    ];
    config = {
      allowUnfree = true;
    };
  };

  nix =
    let
      flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
    in
      {
      settings = {
        trusted-users = [ "root" "mao" ];
        experimental-features = "nix-command flakes";
        flake-registry = "";
        nix-path = config.nix.nixPath;
      };
      channel.enable = false;
      registry = lib.mapAttrs (_: flake: { inherit flake; }) flakeInputs;
      nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
      gc = {
        automatic = true; 
        dates = "weekly";
        options = "--delete-older-than-7d";
      };
    };

  boot = {
    loader = {
      systemd-boot = {
        enable = true; 
        configurationLimit = 10;
      };
      efi.canTouchEfiVariables = true;
    };
  };

  services = {
    power-profiles-daemon.enable = true;
    upower.enable = true;
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --greeting '★·.·´¯`·.·★·.·´¯`·.·★·.·´¯`·.·★·.·´¯`·.·★' --asterisks --remember --time --cmd niri-session";
          user = "greeter";
        };
      };
    };
  };

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Rome";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  networking.hostName = "Laptop";
  environment.shells = with pkgs; [ fish ];
  programs = {
    fish.enable = true;
    adb.enable = true;
    virt-manager.enable = true;
  };

  users = {
    groups.ubridge = {};
    defaultUserShell = pkgs.fish;
    users = {
      mao = {
        isNormalUser = true;
        description = "future mogger";
        extraGroups = [ 
          "adbusers" 
          "audio" 
          "docker" 
          "kvm"
          "libvirtd" 
          "networkmanager" 
          "ubridge"
          "wheel" 
          "wireshark"
        ];
      };
    };
  };

  hardware.bluetooth.enable = true;

  security = {
    rtkit.enable = true;
  };
  services = {
    pipewire = {
      enable = true;
      pulse.enable = true;
      jack.enable = true;
      wireplumber.enable = true;

      alsa.enable = true;
      alsa.support32Bit = true;
    };
    gns3-server = {
      enable = true;
      ubridge.enable = true;
    };
  };

  virtualisation = {
    docker = {
      enable = true;
      enableOnBoot = false;
      autoPrune = {
        enable = true;
        dates = "weekly";
      };
    };
    libvirtd.qemu = {
      swtpm.enable = true;
      ovmf.packages = [ pkgs.OVMFFull.fd ];
    };
    spiceUSBRedirection.enable = true;
  };

  environment.systemPackages = with pkgs; [
    alsa-utils
    app2unit
    bat
    blueman
    cmake
    curl
    delve
    docker-compose
    dynamips
    eza
    fd
    gcc
    git
    gns3-gui
    gns3-server
    gnumake
    go
    gopls
    imv
    inetutils
    inputs.ghostty.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    jq
    lazygit 
    light
    lua-language-server
    lua-language-server
    mpv
    neofetch
    neovim
    nil
    nixpkgs-fmt
    nodePackages.npm
    nodejs
    obsidian
    openjdk
    pavucontrol
    pkg-config
    pyright
    python3
    qemu
    quickemu
    ripgrep
    ripgrep
    rofi
    rust-analyzer-nightly
    tree-sitter
    tuigreet
    ubridge
    unzip
    vim
    vpcs
    wget
    wireplumber
    wireshark
    xterm
    yarn 
    zathura
    zoxide
    (fenix.complete.withComponents [
      "cargo"
      "clippy"
      "rust-src"
      "rustc"
      "rustfmt"
    ])
  ];

  system.stateVersion = "25.05";
}
