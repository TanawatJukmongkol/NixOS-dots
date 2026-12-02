{
  lib,
  pkgs,
  config,
  ...
} : {
  services.xserver = {
    enable = true;
    excludePackages = with pkgs; [
      xterm
    ];
    videoDrivers = [
      "modesetting"
      "nvidia"
      "intel"
    ];
    xkb = {
      variant = "";
      layout = "us";
    };
  };
  services.displayManager = {
    defaultSession = "hyprland";
    sddm = {
      enable = true;
      wayland.enable = true;
      # theme = "sddm_theme_qt5";
    };
    autoLogin = {
      enable = true;
      user = "airgeddon1337";
    };
  };
  services.desktopManager.plasma6 = {
    enable = true;
    enableQt5Integration = true;
  };
  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
    HandleLidSwitch = "suspend-then-hibernate";
    HandleLidSwitchExternalPower = "hybrid-sleep";
  };
  # services.upower.enable = true;
  services.usbmuxd = {
    enable = true;
    package = pkgs.usbmuxd2;
  };
  services.thermald.enable = true;
  # services.auto-cpufreq.enable = true;
  #services.auto-cpufreq.settings = {
  #  battery = {
  #    governor = "powersave";
  #    turbo = "never";
  #  };
  #  charger = {
  #    governor = "powersave";
  #    turbo = "never";
  #  };
  #};
  # sound.enable = true;
  services.pipewire = {
    enable = true;
    package = pkgs.pipewire;
    wireplumber.enable = true;
    alsa.enable = true;
    pulse.enable = true;
    # jack.enable is deprecated (global LD_LIBRARY_PATH); run JACK apps via `pw-jack <app>`.
  };
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.fstrim.enable = true;
  services.udev.packages = with pkgs; [
    maschine-mikro-mk3-driver
    via
  ];
  services.udev.extraRules = ''
    KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"
    KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
    SUBSYSTEM=="usbmon", GROUP="wireshark", MODE="0640"
    ACTION=="add", SUBSYSTEM=="pci", ATTR{power/control}="auto"
	SUBSYSTEM=="usb", KERNELS=="1-2", MODE="0660", GROUP="qemu"
  '';
  services.openssh = {
    enable = true;
    ports = [ 6969 ];
    allowSFTP = true;
    settings = {
      PermitRootLogin = "no";
      # PasswordAuthentication = false;
    };
  };
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    nssmdns6 = true;
    wideArea = false;
    settings.publish = {
      disable-publishing = false;
      publish-addresses = true;
      publish-workstation = true;
      publish-domain = true;
    };
  };
  services.blueman.enable = true;
  services.geoclue2.enable = true;
  services.dbus = {
    enable = true;
    packages = [ pkgs.kdePackages.kpmcore ];
  };
  services.samba = {
    enable = true;
    settings.global.security = "user";
    openFirewall = true;
  };
  services.printing.enable = true;
  # services.hardware.openrgb.enable = true;
  services.ratbagd.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;
  services.tor = {
  	enable = true;
  	openFirewall = true;
  };
  services.mosquitto.enable = true;
}
