{config, pkgs, ...}:
{
    environment.systemPackages = with pkgs; [
        btop
        htop
        screenfetch
        git
  ];
}