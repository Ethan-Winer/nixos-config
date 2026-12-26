{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];
	nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  # Bootloader.
  boot.loader = {
    efi.canTouchEfiVariables = true;
    systemd-boot.enable = false;
    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      useOSProber = true;
    };
  };


  # Graphics
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  services.xserver.videoDrivers = [ "nvidia" ];

	hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580; 
  };

  
  # Screensharing
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [ 
      xdg-desktop-portal-gnome
    ];
    
    config.common.default = [ "gnome" ];
  };

  services = {
    # USB stuff
    dbus.enable = true;
    udisks2.enable = true;
    gvfs.enable = true;
    devmon.enable = true;
    udev.packages = [ pkgs.libmtp ];
  };

  # Greeter
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [
      "ethan"
    ];

    cursorTheme = {
      package = pkgs.catppuccin-cursors.mochaDark;
      name = "catppuccin-mocha-dark-cursors";
    };

    settings = {
      cursor.size = 24;
      appearance = {
        hide_logo = true;
        scheme_selector_position = "hidden";
        wallpaper = {
          tint = 0.5;
          blur = 0.2;
        };
      };
    };
  };

  # Audio
  security.rtkit.enable = true;
  services.pipewire = { 
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };
  
  musnix = {
    enable = true;
    kernel.realtime = true;
    rtirq.enable = true;
  };

  # Networking
  networking.hostName = "desktop";
  networking.networkmanager.enable = true;

  # Other Hardware
  hardware.bluetooth.enable = true;
  

  # Locale
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # User
  users.users.ethan = {
    isNormalUser = true;
    description = "ethan";
    extraGroups = [ "networkmanager" "wheel" "audio" ];
    packages = with pkgs; [];
  };



  # Packages
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [
      "rider-2026.2.4"
    ];
  };
  
  programs.niri.enable = true;
  
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting # Disable greeting
    '';
  };

  programs.git.enable = true;
  programs.steam.enable = true;
  programs.steam.gamescopeSession.enable = true;
  programs.gamemode.enable = true;
  programs.dconf.enable = true;


  fonts =  {
    enableDefaultPackages = true;
    packages = with pkgs; [
      fira-sans
      nerd-fonts.fira-code
    ];

    fontconfig.defaultFonts = {
      serif = [ "Fira Sans" ];
      sansSerif = [ "Fira Sans" ];
      monospace = [ "Fira Code Nerd Font Mono" ];
    };
  };

  environment.systemPackages = with pkgs; [
    xwayland
    xwayland-satellite
    pipewire.jack
  ];


  environment.sessionVariables = {
    
  };

  environment.variables = {

  };

  fileSystems."/mnt/shared-drive" = {
    device = "/dev/disk/by-uuid/DA58D6E458D6BF07";
    fsType="ntfs";
    options = [
      "users"
      "nofail"
      "exec"
    ];

  };

  system.stateVersion = "26.05";
}
