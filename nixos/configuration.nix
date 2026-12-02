# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # You can import other NixOS modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/nixos):
    # outputs.nixosModules.example

    # Or modules from other flakes (such as nixos-hardware):
    # inputs.hardware.nixosModules.common-cpu-amd
    # inputs.hardware.nixosModules.common-ssd

	# Cachix
	./cachix.nix

    # You can also split up your configuration and import pieces of it here:
    ./src/boot.nix
    ./src/specialisation.nix
    ./src/hardware.nix
    ./src/services.nix
    ./src/locale.nix
    ./src/networking.nix
    ./src/syspkgs.nix
    ./src/programs.nix
    ./src/virtualization.nix
    ./src/stylix.nix
    ./src/stylix-nixos.nix
    ./src/environment.nix
	./src/omen.nix

    # Import your generated (nixos-generate-config) hardware configuration
    ./hardware-configuration.nix
  ];

  nixpkgs = {
    # You can add overlays here
    overlays = [
      # Add overlays your own flake exports (from overlays and pkgs dir):
      outputs.overlays.additions
      outputs.overlays.modifications
      outputs.overlays.unstable-packages

      # You can also add overlays exported from other flakes:
      # neovim-nightly-overlay.overlays.default

      # Or define it inline, for example:
      # (final: prev: {
      #   hi = final.hello.overrideAttrs (oldAttrs: {
      #     patches = [ ./change-hello-to-hi.patch ];
      #   });
      # })
    ];
    # Configure your nixpkgs instance
    config = {
      # Disable if you don't want unfree packages
      allowUnfree = true;
    };
  };

  nix = let
    flakeInputs = lib.filterAttrs (_: lib.isType "flake") inputs;
  in {
    settings = {
      # Enable flakes and new 'nix' command
      experimental-features = [ "nix-command" "flakes" ];
      # Opinionated: disable global registry
      flake-registry = "";
      # Workaround for https://github.com/NixOS/nix/issues/9574
      nix-path = config.nix.nixPath;
      auto-optimise-store = true;
      trusted-users = [ "root" "airgeddon1337" ];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    # Opinionated: disable channels
    channel.enable = false;

    # Opinionated: make flake registry and nix path match flake inputs
    registry = lib.mapAttrs (_: flake: {inherit flake;}) flakeInputs;
    nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
  };

  # FIXME: Add the rest of your current configuration
  # Note: imported from ./src

  # TODO: Set your hostname
  # networking.hostName = "nixos";

  # TODO: Configure your system-wide user settings (groups, etc), add more users as needed.
  users.defaultUserShell=pkgs.zsh;
  users.groups = {
    realtime = {};
    audio = {};
    i2c = {};
	qemu = {};
  };
  users.groups.libvirtd.members = [
    "airgeddon1337"
  ];
  users.extraGroups.vboxusers.members = [
    "airgeddon1337"
  ];
  users.extraGroups.docker.members = [
    "airgeddon1337"
  ];
  users.users = {
    # FIXME: Replace with your username
    airgeddon1337 = {
      # TODO: You can set an initial password for your user.
      # If you do, you can skip setting a root password by passing '--no-root-passwd' to nixos-install.
      # Be sure to change it (using passwd) after rebooting!
      description = "admin user";
      initialPassword = "admin";
      isNormalUser = true;
      openssh.authorizedKeys.keys = [
        # TODO: Add your SSH public key(s) here, if you plan on using SSH to connect
      ];
      # TODO: Be sure to add any other groups you need (such as networkmanager, audio, docker, etc)
      extraGroups = [
	  	"networkmanager"
		"wheel"
		"libvirtd"
		"adbusers"
		"power"
		"input"
		"realtime"
		"audio"
		"video"
		"wireshark"
		"i2c"
		"qemu"
		"omen-rgb"
	  ];
    };
    guest = {
      # TODO: You can set an initial password for your user.
      # If you do, you can skip setting a root password by passing '--no-root-passwd' to nixos-install.
      # Be sure to change it (using passwd) after rebooting!
      description = "guest user";
      initialPassword = "guest";
      isNormalUser = true;
      openssh.authorizedKeys.keys = [
        # TODO: Add your SSH public key(s) here, if you plan on using SSH to connect
      ];
      # TODO: Be sure to add any other groups you need (such as networkmanager, audio, docker, etc)
      extraGroups = [
        "networkmanager"
        "libvirtd"
        "adbusers"
        "power"
        "input"
        "realtime"
        "audio"
        "i2c"
        "docker"
      ];
    };
  };

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  documentation.dev.enable = true;
  system.stateVersion = "25.05";
}
