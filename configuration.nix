{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];


 # Networking & hostname
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "IRU-J2335"; 
    networking.wireless.enable = false;  
  networking.networkmanager.enable = true;

 # Locales & time zones

  time.timeZone = "Europe/Moscow";

    i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

 # WM's

  services.xserver.enable = false;

 
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

 
  services.xserver.xkb = {
    layout = "ru";
    variant = "";
  };

 
  services.printing.enable = true;


 # Audio management

   services.pulseaudio.enable = false;
   security.rtkit.enable = true;
   services.pipewire = {
     enable = true;
     alsa.enable = true;
     alsa.support32Bit = true;
     pulse.enable = true;
     extraConfig.pipewire = {
     context.properties = {
      default.clock.rate = 44100; 
       default.allowed-rates = [ 44100 48000 96000 192000 ];  
       default.clock.quantum = 32;
       default.clock.min-quantum = 32;
       default.clock.max-quantum = 32;
     };
   };   
  };



 # Profile

  users.users.pochuchka = {
    isNormalUser = true;
    description = "pochuchka";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      kdePackages.kate
    
    ];
  };




  # Experimental features

  nix.settings.experimental-features = [ "nix-command" "flakes" ];



 # All of the package settings

  services.redmine.components.git = true;

  programs.git.enable = true;

  virtualisation.waydroid.enable = true;

  programs.firefox.enable = true;

  programs.amnezia-vpn.enable = true;
  
  programs.steam.enable = true;  

  nixpkgs.config.allowUnfree = true;

  programs.direnv.enable = true;

  environment.systemPackages = with pkgs; [
  
    fastfetch
    amnezia-vpn
    ayugram-desktop
    brave
    vesktop
    olympus
    steam
    lunar-client
    vscode
    git
    handbrake
    libreoffice
    direnv
    
  ];

  system.stateVersion = "25.11"; 
}