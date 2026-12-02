
{
  pkgs,
  ...
} : {
  #stylix.targets.grub.enable = false;
  stylix.targets.grub.useWallpaper = true;
  # Stylix master still targets 26.11 while nixpkgs unstable is 27.05.
  stylix.enableReleaseChecks = false;
  stylix.targets.plymouth.enable = false;
  # environment.sessionVariables = {
  #   QT_QPA_PLATFORMTHEME="qt5ct";
  # };
}
