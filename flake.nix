{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    comin.url = "github:nlewo/comin";
    comin.inputs.nixpkgs.follows = "nixpkgs";
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    nixos-facter-modules.url = "github:numtide/nixos-facter-modules";
    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, comin, nixos-facter-modules, sops-nix, disko, ... }@inputs: {
	nixosConfigurations.fu-node-1 = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = { inherit inputs; };
		modules = [
      comin.nixosModules.comin
          ({...}: {
            services.comin = {
              enable = true;
              hostname = "fu-node-1";
              remotes = [{
                name = "origin";
                url = "https://github.com/grendel71/fujitsu-openstack-infra.git";
                branches.main.name = "main";
              }];
            };
          })
			./controlplane/configuration.nix
      ./common
      sops-nix.nixosModules.sops
		];

 	};
	nixosConfigurations.k3s-node1 = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = { inherit inputs; };
		modules = [
      comin.nixosModules.comin
          ({...}: {
            services.comin = {
              enable = true;
              hostname = "k3s-node1";
              remotes = [{
                name = "origin";
                url = "https://github.com/grendel71/fujitsu-openstack-infra.git";
                branches.main.name = "main";
              }];
            };
          })
			./node1/configuration.nix
      ./common
      sops-nix.nixosModules.sops
		];

 	};
	nixosConfigurations.k3s-node2 = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = { inherit inputs; };
		modules = [
      comin.nixosModules.comin
          ({...}: {
            services.comin = {
              enable = true;
              hostname = "k3s-node2";
              remotes = [{
                name = "origin";
                url = "https://github.com/grendel71/fujitsu-openstack-infra.git";
                branches.main.name = "main";
              }];
            };
          })
			./node2/configuration.nix
      ./common
      sops-nix.nixosModules.sops
		];

 	};
  nixosConfigurations.nodeDell = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = { inherit inputs; };
		modules = [
      comin.nixosModules.comin
          ({...}: {
            services.comin = {
              enable = true;
              hostname = "nodeDell";
              remotes = [{
                name = "origin";
                url = "https://github.com/grendel71/fujitsu-openstack-infra.git";
                branches.main.name = "main";
              }];
            };
          })
			./nodeDell/configuration.nix
      ./nodeDell/hardware-configuration.nix
      ./common
      sops-nix.nixosModules.sops
      disko.nixosModules.disko

		];

 	};
  nixosConfigurations.computeNode1 = nixpkgs.lib.nixosSystem {
		system = "x86_64-linux";
		specialArgs = { inherit inputs; };
		modules = [
      comin.nixosModules.comin
          ({...}: {
            services.comin = {
              enable = true;
              hostname = "computeNode1";
              remotes = [{
                name = "origin";
                url = "https://github.com/grendel71/fujitsu-openstack-infra.git";
                branches.main.name = "main";
              }];
            };
          })
			./computeNode1/configuration.nix
      ./computeNode1/hardware-configuration.nix
      ./common
      sops-nix.nixosModules.sops
      disko.nixosModules.disko

		];

 	};
};
}
