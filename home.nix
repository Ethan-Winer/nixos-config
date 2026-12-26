{config, pkgs, pkgs-unstable, lib, inputs, ...}:
let
    flavor = "mocha";
    accent = "lavender";
in {
    imports = [
        inputs.catppuccin.homeModules.catppuccin
        inputs.noctalia.homeModules.default
        inputs.luciole.homeModules.default
    ];

    home.username = "ethan";
    home.homeDirectory = "/home/ethan";


    programs.firefox = {
        enable = true;
        profiles.default = {
            extensions.force = true;
            settings = {
                "browser.newtabpage.activity-stream.showSponsored" = false;
                "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
                "browser.newtabpage.activity-stream.default.sites" = "";
                "browser.newtabpage.activity-stream.feeds.topsites" = false;
                "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
                "browser.newtabpage.activity-stream.section.highlights.includePocket" = false;
                "browser.newtabpage.activity-stream.section.highlights.includeBookmarks" = false;
                "browser.newtabpage.activity-stream.section.highlights.includeDownloads" = false;
                "browser.newtabpage.activity-stream.section.highlights.includeVisited" = false;
                "browser.newtabpage.activity-stream.showSearch" = true;
            };
        };
        policies = {
            ExtensionSettings = {
                "uBlock0@raymondhill.net" = {
                    default_area = "menupanel";
                    install_url = https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi;
                    installation_mode = "force_installed";
                };
            };
        };
    };
	
    programs.vscode = {
        enable = true;
        mutableExtensionsDir = false;
        # Extensions
        profiles.default.extensions = with pkgs.vscode-extensions; [

            bbenoist.nix
            tamasfe.even-better-toml
            ms-python.python
            redhat.java
            vscjava.vscode-java-debug

            angular.ng-template
        # Extensions From Marketplace
        ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
            {
                name = "kdl";
                publisher = "kdl-org";
                version = "2.1.3";
                sha256 = "sha256-Jssmb5owrgNWlmLFSKCgqMJKp3sPpOrlEUBwzZSSpbM=";
            }
        ];
        # Settings
        profiles.default.userSettings = {
            "editor.fontSize" = "14";
            "editor.fontFamily" = "Fira Code Nerd Font Mono";
            "chat.disableAIFeatures" = true;
            "window.zoomLevel" = 0.5;
            "update.mode" = "none";
            "telemetry.feedback.enabled" = false;
        };
    };

    programs.noctalia = {
        enable = true;
        settings = builtins.fromTOML (builtins.readFile ./configs/noctalia/settings.toml);
    };

    programs.fish.enable = true;
	programs.alacritty.enable = true;
	programs.vesktop.enable = true;
    programs.luciole.enable = true;

    home.packages = with pkgs; [

        
        # Command Line Apps & Utilities
        playerctl
        yt-dlp
        btop
        unzip
        quickemu
        ffmpeg
        cava
        asciiquarium

        # Desktop Apps
        gnome-clocks
        gnome-disk-utility
        gnome-text-editor
        celluloid
        imv
        calibre
        picard
        nicotine-plus
        strawberry
        davinci-resolve
        libreoffice-qt

        # Coding
        python315
        rider
        gh
        penpot-desktop
        android-tools

        # 3D Printing
        freecad
        orca-slicer

        # Music
        wineWow64Packages.yabridge
        yabridge
        yabridgectl
        reaper

        # Theming
        libsForQt5.qtstyleplugin-kvantum
        kdePackages.qtstyleplugin-kvantum
        kdePackages.qt6ct
        kdePackages.kde-cli-tools
        catppuccin-qt5ct
    ];


    catppuccin = {
        enable = true;
        autoEnable = true;
        flavor = "${flavor}";
        accent = "${accent}";
        alacritty.enable = false;
    };
    
    gtk = {
        enable = true;
        
        theme = {
            name = "catppuccin-mocha-lavender-compact+rimless"; 
            package = pkgs.catppuccin-gtk.override {
                accents = [ "lavender" ];
                size = "compact";
                tweaks = [ "rimless" ];
                variant = "mocha";
            };
        };
    };

    

    dconf.settings = {
        "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            gtk-theme = "catppuccin-mocha-lavender-compact+rimless";
            icon-theme = "Papirus-Dark";
        };
    };

    home.pointerCursor = {
        enable = true;
        gtk.enable = true;
        package = pkgs.catppuccin-cursors.mochaDark;
        name = "catppuccin-mocha-dark-cursors";
        size = 24;
    };

    # Symlinks
    xdg.configFile."niri/config.kdl".source = ./configs/niri/config.kdl;
    xdg.configFile."alacritty/alacritty.toml".source = ./configs/alacritty/alacritty.toml;
    home.stateVersion = "26.05";
}