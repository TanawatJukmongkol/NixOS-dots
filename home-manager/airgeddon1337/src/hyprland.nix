{
	config,
	pkgs,
	lib,
	# inputs,
	...
} : {
	wayland.windowManager.hyprland = {
		enable = true;
		package = pkgs.hyprland-flake.hyprland;
		# Portal is provided by the NixOS programs.hyprland module; the flake's
		# xdg-desktop-portal-hyprland no longer accepts HM's `hyprland` override.
		portalPackage = null;
		configType = "lua";
		# Main config lives in a real .lua file for editor tooling; HM wraps it
		# with plugin loading, the stylix colour module and the systemd hook.
		extraConfig = builtins.readFile ../../../assets/config/hypr/hyprland.lua;
		extraLuaFiles.stylix = import ../../lib/hypr-stylix.nix config.lib.stylix.colors;
		# hyprwinwrap was removed upstream from hyprland-plugins and nixpkgs.
		plugins = [ ];
	};
	# Colours come from extraLuaFiles.stylix above (nested `col` tables);
	# hyprpaper from stylix stays enabled.
	stylix.targets.hyprland.colors.enable = false;
	programs.hyprlock = {
		enable = true;
		settings = {
			general = {
				disable_loading_bar = true;
				grace = 3;
				hide_cursor = true;
				no_fade_in = false;
			};

			background = lib.mkForce [
				{
					path = "screenshot";
					blur_passes = 3;
					blur_size = 8;
				}
			];

			image = {
				path = "/home/airgeddon1337/.face";
				# monitor = "eDP-1";
				position = "0, 60";
				rounding = -1;
				border_size = 4;
				border_color = "rgb(221, 221, 221)";
				halign = "center";
				valign = "center";
			};

			input-field = lib.mkForce [
				{
					size = "200, 50";
					position = "0, -80";
					# monitor = "eDP-1";
					dots_center = true;
					fade_on_empty = false;
					font_color = "rgb(202, 211, 245)";
					inner_color = "rgb(91, 96, 120)";
					outer_color = "rgb(24, 25, 38)";
					outline_thickness = 5;
					placeholder_text = ''<span foreground="##cad3f5">Password...</span>'';
					shadow_passes = 2;
				}
			];
		};
	};
	services.hypridle = {
		enable = true;
		settings = {
			general = {
				lock_cmd = "pidof hyprlock || hyprlock";
				before_sleep_cmd = "loginctl lock-session";
				after_sleep_cmd = "hyprctl dispatch dpms on";
				ignore_systemd_inhibit = false;
				ignore_dbus_inhibit = false;
			};
			listener = [
				{
					timeout = "80";
					on-timeout = "loginctl lock-session";
				}
				# {
				# 	timeout = "120";
				# 	on-timeout = "systemctl suspend";
				# }
			];
		};
	};
	services.mako = {
		enable = true;
		settings = {
			backgroundColor = "#282a36af";
			textColor = "#f4f7fa";
				borderColor = "#282a36";
				progressColor = "#00ffff3a";
				borderRadius = 5;
				margin = "5, 20";
				width = 375;
				height = 175;
				layer = "overlay";
			"urgency=low" = {
				border-color = "#879a9c";
				default-timeout = 7000;
			};
			"urgency=normal" = {
				border-color = "#b0cfd1";
				default-timeout = 10000;
			};
			"urgency=high" = {
				border-color = "#d1a8f0";
			};
		};
	};
	services.xembed-sni-proxy.enable = true;
}
