{
  inputs,
  ...
}: {
  additions = final: _prev: import ../pkgs final.pkgs;

  modifications = final: prev: {
    intel-vaapi-driver = prev.intel-vaapi-driver.override {
      enableHybridCodec = true;
    };

    hyprland-flake = inputs.hyprland.packages.${final.stdenv.hostPlatform.system};
    hyprland-pkgs = inputs.hyprland.inputs.nixpkgs.legacyPackages.${final.stdenv.hostPlatform.system};
    hyprland-plugins = inputs.hyprland-plugins.packages.${final.stdenv.hostPlatform.system};
    hyprspace-flake = inputs.Hyprspace.packages.${final.stdenv.hostPlatform.system};
    prismlauncher-quacked = inputs.prismlauncher.packages.${final.stdenv.hostPlatform.system}.prismlauncher;
    # Built here from the flake source: upstream's package lacks a build format,
    # which current buildPythonPackage rejects.
    envyctrl = final.python3Packages.buildPythonApplication {
      pname = "envycontrol";
      version = "3.5.2";
      src = inputs.envycontrol;
      pyproject = true;
      build-system = [final.python3Packages.setuptools];
    };
    nix-vscode-extensions = inputs.nix-vscode-extensions.extensions.${final.stdenv.hostPlatform.system};
  };

  unstable-packages = final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      system = final.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  };
}
