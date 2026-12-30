{
  description = "Example Darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:LnL7/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    # nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";
    # hashicorp-tap = {
    #   url = "github:hashicorp/homebrew-tap";
    #   flake = false;
    # };
    # nikitabobko-tap = {
    #   url = "github:nikitabobko/homebrew-tap";
    #   flake = false;
    # };
    # felixkratz-tap = {
    #   url = "github:felixkratz/homebrew-formulae";
    #   flake = false;
    # };
    # homebrew-core = {
    #   url = "github:homebrew/homebrew-core";
    #   flake = false;
    # };
    # homebrew-cask = {
    #   url = "github:homebrew/homebrew-cask";
    #   flake = false;
    # };
    # homebrew-bundle = {
    #   url = "github:homebrew/homebrew-bundle";
    #   flake = false;
    # };

    catppuccin.url = "github:catppuccin/nix";
    #firefox-addons = {
    #  url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
    #  inputs.nixpkgs.follows = "nixpkgs";
    #};
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      home-manager,
      #nix-homebrew,
      #firefox-addons,
      catppuccin,
      #homebrew-core,
      #homebrew-cask,
      #homebrew-bundle,
      #hashicorp-tap,
      #nikitabobko-tap,
      #felixkratz-tap,
    }:
    let
      configuration =
        { pkgs, config, ... }:
        {
          # List packages installed in system profile. To search by name, run:
          # $ nix-env -qaP | grep wget
          nixpkgs.config.allowUnfree = true;

          environment.systemPackages = [
            pkgs.vim
            pkgs.mkalias
            pkgs.coreutils
            pkgs.vscode
          ];
          environment.systemPath = [
            "/opt/homebrew/bin"
          ];
          # nix.package = pkgs.nix;
          users.users.japaw = {
            name = "japaw";
            home = "/Users/japaw";
          };

          # Necessary for using flakes on this system.
          nix.settings.experimental-features = "nix-command flakes";

          system.primaryUser = "japaw";
          #homebrew = {
          #  enable = false;
          #  # caskArgs.no_quarantine = true;
          #  global.brewfile = true;
          #  global.autoUpdate = true;
          #  onActivation.upgrade = true;
          #  onActivation.autoUpdate = true;
          #  onActivation.cleanup = "none";
          #  masApps = { };
          #  taps = [
          #    "hashicorp/tap"
          #    "nikitabobko/tap"
          #    "FelixKratz/formulae"
          #    "homebrew/homebrew-core"
          #    "homebrew/homebrew-cask"
          #    "homebrew/homebrew-bundle"
          #    "tldev/tap"
          #  ];
          #  brews = [
          #    "mas"
          #    "terraform"
          #    "azure-cli"
          #    "docker"
          #    "docker-compose"
          #    "docker-buildx"
          #    "colima"
          #    "lima"
          #    "borders"
          #    "sketchybar"
          #    "node@24"
          #  ];
          #  casks = [
          #    "firefox"
          #    "maccy"
          #    "github"
          #    #"simplenote"
          #    #"prusaslicer"
          #    "whatsapp"
          #    "proton-drive"
          #    "proton-mail"
          #    "karabiner-elements"
          #    "hammerspoon"
          #    #"onlyoffice"
          #    #"libreoffice"
          #    "vlc"
          #    "obs"
          #    #"kdenlive"
          #    #"gimp"
          #    #"balenaetcher"
          #    "chromium"
          #    #"sol"
          #    "discord"
          #    "aerospace"
          #    "wezterm"
          #    "slack"
          #    "zed"
          #    "floorp"
#         #      "utm"
          #    #"nvidia-nsight-systems"
          #    "mullvad-vpn"
          #    #"gcloud-cli"
          #  #  "masscode"
          #    "localsend"
#         #     "raspberry-pi-imager"
          #    "posturr"
          #  ];
          #};
          fonts.packages = with pkgs; [
            nerd-fonts.jetbrains-mono
            nerd-fonts.caskaydia-cove
            nerd-fonts.hack
          ];
          # Enable alternative shell support in nix-darwin.
          # programs.fish.enable = true;
          system.defaults.WindowManager.EnableStandardClickToShowDesktop = false;
          system.defaults.WindowManager.StandardHideDesktopIcons = true;
          system.defaults.trackpad.FirstClickThreshold = 0;
          system.defaults.trackpad.ActuationStrength = 0;
          system.defaults.dock.autohide = true;
          system.defaults.dock.autohide-delay = 0.0;
          system.defaults.dock.autohide-time-modifier = 9999999.0;
          system.defaults.dock.wvous-bl-corner = 1;
          system.defaults.dock.wvous-br-corner = 1;
          system.defaults.dock.wvous-tl-corner = 1;
          system.defaults.dock.wvous-tr-corner = 1;
          system.defaults.dock.orientation = "left";
          system.defaults.dock.show-recents = false;
          system.defaults.dock.tilesize = 50;
          system.defaults.dock.mru-spaces = false;
          system.defaults.dock.dashboard-in-overlay = true;
          system.defaults.dock.mouse-over-hilite-stack = true;
          system.defaults.dock.persistent-apps = [
            #  "/System/Applications/Launchpad.app"
            #  "/System/Applications/System Settings.app"
            #  "/Applications/WezTerm.app"
            #  "/Applications/Firefox.app"
            #  "/Applications/Messenger.app"
            #  "${pkgs.vscode}/Applications/Visual Studio Code.app"
            #  "/Applications/Microsoft Teams.app"
            #  "/Applications/Slack.app"
            #  "/Applications/Simplenote.app"
          ];
          system.defaults.finder.CreateDesktop = false;
          system.defaults.finder.AppleShowAllExtensions = true;
          system.defaults.finder.AppleShowAllFiles = true;
          system.defaults.finder.ShowPathbar = true;
          system.defaults.finder.ShowStatusBar = true;
          system.defaults.finder._FXShowPosixPathInTitle = true;
          system.defaults.finder._FXSortFoldersFirst = true;
          system.defaults.loginwindow.GuestEnabled = false;
          system.defaults.spaces.spans-displays = true;
          system.defaults.NSGlobalDomain = {
            ApplePressAndHoldEnabled = false;
            InitialKeyRepeat = 14;
            KeyRepeat = 1;
            AppleTemperatureUnit = "Celsius";
            NSWindowShouldDragOnGesture = true;
            _HIHideMenuBar = false;
            "com.apple.mouse.tapBehavior" = 1;
            "com.apple.keyboard.fnState" = true;
            "com.apple.swipescrolldirection" = false;
            "com.apple.trackpad.scaling" = 2.0;
          };
          security.pam.services.sudo_local.touchIdAuth = true;
          # Set Git commit hash for darwin-version.
          system.configurationRevision = self.rev or self.dirtyRev or null;

          # Used for backwards compatibility, please read the changelog before changing.
          # $ darwin-rebuild changelog
          system.stateVersion = 5;

          # The platform the configuration will be used on.
          nixpkgs.hostPlatform = "aarch64-darwin";
          system.activationScripts.applications.text =
            let
              env = pkgs.buildEnv {
                name = "system-applications";
                paths = config.environment.systemPackages;
                pathsToLink = [ "/Applications" ];
              };
            in
            pkgs.lib.mkForce ''
                    # Set up applications.
                    echo "setting up /Applications..." >&2
                    rm -rf /Applications/Nix\ Apps
                    mkdir -p /Applications/Nix\ Apps
                    find ${env}/Applications -maxdepth 1 -type l -exec readlink '{}' + |
                    while read -r src; do
                    app_name=$(basename "$src")
                    echo "copying $src" >&2
                    ${pkgs.mkalias}/bin/mkalias "$src" "/Applications/Nix Apps/$app_name"
                    done
              '';

        };
    in
    {
      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#tn-macbook
      darwinConfigurations."tn-macbook" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        modules = [
          configuration
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "nix-backup";
            home-manager.users.japaw =
              { config, pkgs, ... }:
              {
                imports = [
                  catppuccin.homeModules.catppuccin
                ];
                catppuccin = {
                  autoEnable = true;
                  enable = true;
                  flavor = "mocha";
                  mako.enable = false;
                };
                home.username = "japaw";
                home.homeDirectory = "/Users/japaw";
                home.stateVersion = "24.05";
                programs.home-manager.enable = true;
                home.sessionPath = [
                  "$PYENV_ROOT/bin"
                  "$HOME/go/bin"
                  "$HOME/.mammouth/bin"
                ];
                home.sessionVariables = {
                  EDITOR = "nvim";
                  PYENV_ROOT = "$HOME/.pyenv";
                  # gcloud writes refresh tokens in plaintext into ~/.config/gcloud/logs;
                  # default retention is 30 days, keep it to 1.
                  CLOUDSDK_CORE_MAX_LOG_DAYS = "1";
                };
                home.packages = [
                  pkgs.bat
                  pkgs.ripgrep
                  pkgs.fzf
                  pkgs.wget
                  pkgs.btop
                  pkgs.pyenv
                  pkgs.eza
                  pkgs.vifm
                  pkgs.go
                  pkgs.lsd
                  pkgs.pandoc
                  pkgs.python312
                  pkgs.nnn
                  pkgs.gh
                  pkgs.imagemagick
                  pkgs.tldr
                  pkgs.yt-dlp
                  pkgs.sshpass
                  pkgs.signal-desktop
                  pkgs.rclone
                  pkgs.uv
                  pkgs.opencode
                  pkgs.tmux
                  pkgs.bitwarden-cli
                  pkgs.signal-desktop
                ];
                home.file = {
                  ".hammerspoon/init.lua".source = ./hammerspoon/init.lua;
                  ".config/aerospace/aerospace.toml".source = ./aerospace/aerospace.toml;
                  # Karabiner rewrites its config, so link the whole directory to this
                  # checkout instead of the read-only nix store.
                  ".config/karabiner".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nix-darwin/karabiner";
                  ".config/wezterm/wezterm.lua" = {
                    enable = true;
                    text = ''
                                            local wezterm = require 'wezterm'
                                            local config = wezterm.config_builder()
                                            config.font = wezterm.font("CaskaydiaCove Nerd Font")
                                            config.front_end = "WebGpu"
                                            config.window_close_confirmation = 'NeverPrompt'
                                            config.color_scheme = 'Catppuccin Mocha' 
                                            config.window_decorations = "RESIZE"
                                            config.hide_tab_bar_if_only_one_tab = true
                                            config.initial_cols = 160
                                            config.initial_rows = 48
                                            config.font_size = 18
                                            config.audible_bell = "Disabled"
                                            config.use_fancy_tab_bar = false
                                            config.scrollback_lines = 12000
                                            -- build your config according to
                                            -- https://wezfurlong.org/wezterm/config/lua/wezterm/config_builder.html

                                            -- the plugin is currently made for Catppuccin only

                                            -- then finally apply the plugin
                                            -- these are currently the defaults:
                                            wezterm.plugin.require("https://github.com/japawBlob/wezterm-bar").apply_to_config(config, {
                                              position = "top",
                                              max_width = 16,
                                              dividers = false, -- or "slant_right", "slant_left", "arrows", "rounded", false
                                              indicator = {
                                                leader = {
                                                  enabled = false,
                                                  off = " ",
                                                  on = " ",
                                                },
                                                mode = {
                                                  enabled = false,
                                                  names = {
                                                    resize_mode = "RESIZE",
                                                    copy_mode = "VISUAL",
                                                    search_mode = "SEARCH",
                                                  },
                                                },
                                              },
                                              tabs = {
                                                numerals = "arabic", -- or "roman"
                                                pane_count = "superscript", -- or "subscript", false
                                                brackets = {
                                                  active = { "", ":" },
                                                  inactive = { "", ":" },
                                                },
                                                colours = {
                                                    "#89b4fa",
                                                },
                                              },
                                              clock = { -- note that this overrides the whole set_right_status
                                                enabled = true,
                                                format = "%H:%M", -- use https://wezfurlong.org/wezterm/config/lua/wezterm.time/Time/format.html
                                              },
                                            })
                                            config.window_frame = {
                                                active_titlebar_bg = '#89b4fa'
                                            }
                                            return config
                          '';
                  };
                };

                programs.git = {
                  enable = true;
                  settings = {
                    init.defaultBranch = "main";
                    aliases = {
                      csm = "commit -s -m";
                      cm = "commit -m";
                    };
                    user = {
                      email = "jakub.jira@turbonext.ai";
                      name = "Jakub Jíra";
                    };
                  };
                };
                programs.ssh = {
                  enable = true;
                  enableDefaultConfig = false;
                  settings = {
                    "*" = {
                      AddKeysToAgent = "yes";
                    };
                    "kingsoft" = {
                      HostName = "192.168.25.56";
                      User = "jakubj_slurm";
                      ForwardAgent = true;
                      Port = 22;
                      IdentityFile = "~/.ssh/id_ed25519";
                    };
                    "ks-ci2" = {
                      HostName = "120.131.10.164";
                      User = "jakubj";
                      IdentityFile = "~/.ssh/id_ed25519";
                      ProxyJump = "kingsoft";
                      ForwardAgent = true;
                    };
                    "bastion" = {
                      HostName = "bastion.dev.turbonext.ai";
                      ForwardAgent = true;
                      User = "jakubj";
                      IdentityFile = "~/.ssh/bastion-jakubj";
                      IdentitiesOnly = true;
                    };
                    "bastion-gce" = {
                      HostName = "bastion.dev.turbonext.ai";
                      ForwardAgent = true;
                      User = "gce";
                      IdentityFile = "~/.ssh/bastion-gce-key";
                      IdentitiesOnly = true;
                    };
                    "mamba" = {
                      HostName = "192.168.1.228";
                      ForwardAgent = true;
                      User = "localadmin";
                      IdentityFile = "~/.ssh/id_ed25519";
                    };
                    "oren-ishii" = {
                      HostName = "192.168.1.226";
                      ForwardAgent = true;
                      User = "localadmin";
                      IdentityFile = "~/.ssh/id_ed25519";
                    };
                    "vernita" = {
                      HostName = "192.168.1.224";
                      ForwardAgent = true;
                      User = "localadmin";
                      IdentityFile = "~/.ssh/id_ed25519";
                    };
                    "scrap-box" = {
                      HostName = "100.99.163.109";
                      ForwardAgent = true;
                      User = "japaw";
                      IdentityFile = "~/.ssh/id_ed25519";
                    };
                  };
                };
                #programs.firefox = {
                #  enable = true;
                #  package = null;
                #  profiles.default.extensions.force = true;
                #  profiles.default.id = 1;
                #  profiles.japaw = {
                #    isDefault = true;
                #    extensions.force = true;
                #    extensions.packages = with inputs.firefox-addons.packages.${pkgs.system}; [
                #      ublock-origin
                #      bitwarden
                #      vimium
                #      darkreader
                #      simple-tab-groups
                #      youtube-nonstop
                #    ];
                #  };
                #};
                programs.lazygit = {
                  enable = true;
                };
                programs.zsh = {
                  enable = true;
                  initContent = ''
                    eval "$(/opt/homebrew/bin/brew shellenv)"
                    source ~/.venv/bin/activate

                    # Re-up gcloud CLI + application-default credentials, but only if
                    # they have actually expired. A single login covers both.
                    gcauth() {
                      if gcloud auth print-access-token >/dev/null 2>&1 &&
                         gcloud auth application-default print-access-token >/dev/null 2>&1; then
                        echo "gcloud: credentials valid ($(gcloud config get-value account 2>/dev/null))"
                      else
                        gcloud auth login --update-adc
                      fi
                    }
                  '';
                  shellAliases = {
                    dwrs = "sudo darwin-rebuild switch --flake ~/.config/nix-darwin#tn-macbook";
                    dwe = "nvim ~/.config/nix-darwin/";
                    claude = "~/.local/bin/claude";
                    ls = "eza --icons=always -x --sort type";
                    la = "eza --icons=always -x --sort type -la";
                    lst = "eza --icons=always -x --sort type --tree";
                    cd = "z";
                    vim = "nvim";
                    gcl = "gcloud auth login --update-adc";
                  };
                };
                programs.zoxide = {
                  enable = true;
                  enableZshIntegration = true;
                };
                programs.starship = {
                  enable = true;
                  enableZshIntegration = true;
                  settings = {
                    add_newline = false;
                    directory = {
                      truncation_length = 8;
                      truncate_to_repo = true;
                      truncation_symbol = "../";
                      style = "bold blue";
                    };
                  };
                };
                programs.neovim = {
                  enable = true;
                  withPython3 = true;
                  withRuby = false;
                  viAlias = true;
                  vimAlias = true;
                  vimdiffAlias = true;
                  initLua = ''
                    vim.opt.termguicolors = true
                    vim.opt.number = true
                    vim.opt.relativenumber = true

                    vim.cmd.colorscheme("catppuccin-mocha")

                    vim.opt.list = true

                    vim.opt.tabstop = 4
                    vim.opt.shiftwidth = 4
                    vim.opt.expandtab = true

                    -- What whitespace should look like
                    vim.opt.listchars = {
                      tab = "»·",
                      trail = "·",
                      nbsp = "␣",
                      extends = "⟩",
                      precedes = "⟨",
                    }

                    -- Optional: hide ~ at EOF
                    vim.opt.fillchars:append({ eob = " " })

                    -- Make whitespace color visible (Catppuccin-friendly)
                    vim.api.nvim_set_hl(0, "Whitespace", { fg = "#6c7086" })
                    vim.api.nvim_set_hl(0, "NonText", { fg = "#6c7086" })
                  '';
                };
              };
          }
          # nix-homebrew.darwinModules.nix-homebrew
          # {
          #  nix-homebrew = {
          #    enable = false;
          #    # Apple Silicon Only
          #    enableRosetta = true;
          #    # User owning the Homebrew prefix
          #    user = "japaw";

          #    autoMigrate = true;
          #    taps = {
          #      "homebrew/homebrew-core" = homebrew-core;
          #      "homebrew/homebrew-cask" = homebrew-cask;
          #      "homebrew/homebrew-bundle" = homebrew-bundle;
          #      "hashicorp/tap" = hashicorp-tap;
          #      "nikitabobko/tap" = nikitabobko-tap;
          #      "FelixKratz/formulae" = felixkratz-tap;
          #    };
          #    mutableTaps = true;
          #  };
          #}
        ];
      };

      # Expose the package set, including overlays, for convenience.
      darwinPackages = self.darwinConfigurations."tn-macbook".pkgs;
    };
}
