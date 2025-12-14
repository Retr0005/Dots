{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
in{
  imports = [
    inputs.zen-browser.homeModules.beta
    inputs.textfox.homeManagerModules.default
    inputs.vicinae.homeManagerModules.default
    inputs.nixcord.homeModules.nixcord
    inputs.spicetify-nix.homeManagerModules.spicetify
    inputs.stylix.homeModules.stylix

    ../modules/home-manager/config/tmux.nix
    ../modules/home-manager/config/kitty.nix
    
  ];

  nixpkgs = {
    overlays = [
      inputs.neovim-nightly-overlay.overlays.default
    ];
    config = {
      allowUnfree = true;
      allowUnfreePredicate = _: true;
    };
  };

  home = {
    username = "mao";
    homeDirectory = "/home/mao";
  };

  home.packages = with pkgs; [ 
    anki
    arc-icon-theme
    arc-theme
    devenv
    easyeffects
    inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.awww
    inputs.elephant.packages.${pkgs.system}.default
    inputs.walker.packages.${pkgs.system}.default
    love
    lsd
    mathematica
    obs-studio bruno ferdium thunderbird high-tide
    papirus-folders
    tldr fastfetch ncdu dig httpie vhs #dstask
    tmux starship
  ];

  programs = {
    # Spotify
    spicetify = lib.mkForce {
      enable = true;
      enabledExtensions = with spicePkgs.extensions; [
	adblockify 
	hidePodcasts 
	shuffle
      ];
      theme = spicePkgs.themes.text; 
    };
    # Discord
    nixcord = {
      enable = true;
      discord = {
	vencord.enable = true;  # Use Vencord (default)
      };
      vesktop.enable = true;  # Vesktop
      equibop.enable = true;  # Equibop
      config = {
	useQuickCss = true;   # use out quickCSS
	themeLinks = [        # or use an online theme
	  "/home/mao/.config/Vencord/themes/system24.theme.css"
	];
	frameless = true;
      };
    };
    neovim.enable = true;
    btop.enable = true;
    fzf.enable = true;
    zen-browser.enable = true;
    yazi.enable = true;
    distrobox.enable = true;

    home-manager.enable = true;
    git = {
      enable = true;
    };
    starship = {
      enable = true;
    };
    zoxide = {
      enable = true;
    };
  };

  textfox = {
  	enable = true;
	profile = "based profile";
  };
  services.mako.enable = true;

  services.vicinae = lib.mkForce {
    enable = true;
    autoStart = true;
    settings = {
      faviconService = "twenty"; # twenty | google | none
      font.size = 11;
      font.family = "Dank Mono";
      popToRootOnClose = false;
      rootSearch.searchFiles = false;
      theme.name = "rose-pine";
      window = {
	csd = true;
	opacity = 0.95;
	rounding = 10;
      };
    };
  };

  # Stylix 
  stylix = {
    enable = true;
    targets = {
      firefox.enable = false;
      zen-browser.enable = false;
      neovim.enable = false;
      vesktop.enable = false;
    };
    enableReleaseChecks = false;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/rose-pine-moon.yaml";
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };
    polarity = "dark";
    fonts = {
      serif = {
	name = "Dank Mono";
      };

      sansSerif = {
	name = "Dank Mono";
      };

      monospace = {
	name = "Dank Mono";
      };

      emoji = {
	package = pkgs.noto-fonts-color-emoji;
	name = "Noto Color Emoji";
      };
    };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  home.stateVersion = "25.05";
}
