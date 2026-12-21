{ pkgs, ... }:
{
  stylix = {
    enable = true;

    image = ../../assets/wallpapers/iceland.jpg;
    imageScalingMode = "fill";

    polarity = "dark";

    opacity = {
      applications = 0.9;
      desktop = 0.9;
      popups = 0.9;
      terminal = 0.9;
    };

    targets = {
      nixvim.enable = false;
    };

    fonts = {

      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };

      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };

      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";

      };

      emoji = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
    };
  };

  fonts.fontconfig.enable = true;
}
