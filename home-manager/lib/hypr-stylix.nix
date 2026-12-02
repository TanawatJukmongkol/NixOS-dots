# Stylix colours for Hyprland's Lua config, shared by both users.
# Stylix's own Lua output uses dotted keys ("col.active_border"); this keeps
# the nested `col = { ... }` form used by Hyprland's example config.
# Usage: wayland.windowManager.hyprland.extraLuaFiles.stylix = import ./hypr-stylix.nix config.lib.stylix.colors;
colors: with colors; ''
	hl.config({
	    general = {
	        col = {
	            active_border   = "rgb(${base0D})",
	            inactive_border = "rgb(${base03})",
	        },
	    },
	    decoration = {
	        shadow = {
	            color = "rgba(${base00}99)",
	        },
	    },
	    group = {
	        col = {
	            border_active        = "rgb(${base0D})",
	            border_inactive      = "rgb(${base03})",
	            border_locked_active = "rgb(${base0C})",
	        },
	        groupbar = {
	            text_color = "rgb(${base05})",
	            col = {
	                active   = "rgb(${base0D})",
	                inactive = "rgb(${base03})",
	            },
	        },
	    },
	    misc = {
	        background_color = "rgb(${base00})",
	    },
	})
''
