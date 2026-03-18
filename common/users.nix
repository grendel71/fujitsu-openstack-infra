{config, pkgs, inputs, ...}:
{
  sops.age.keyFile = "/etc/nixos/age.agekey";

  sops.secrets.blau-password = {
    sopsFile = ../secrets/secret.yaml;
    neededForUsers = true;
  };

  users.users.blau = {
    isNormalUser = true;
    description = "blau";
    extraGroups = [ "networkmanager" "wheel" "docker"];
    packages = with pkgs; [];
    hashedPasswordFile = config.sops.secrets.blau-password.path;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFnx/ZGyG6ED/Pe1SUWEDeGhuAl5PV6thdet6Pu9p55z blau@blau-pc"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH+gzK8xwCY7/YsF1TeJjMrjwCjNjzRUTHB5ILNIqCL1 blau@blau-laptop"
    ];
  };

  users.users.root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFnx/ZGyG6ED/Pe1SUWEDeGhuAl5PV6thdet6Pu9p55z blau@blau-pc"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH+gzK8xwCY7/YsF1TeJjMrjwCjNjzRUTHB5ILNIqCL1 blau@blau-laptop"
    
  ];

  services.openssh.enable = true;
}