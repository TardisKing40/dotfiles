{
    description = "Twodis NixOS";

    inputs = {
        nixpkgs.url = "nixpkgs/nixos-unstable";
        home-manager.url = "github:nix-community/home-manager";
    };

    outputs = { self, nixpkgs, home-manager, ... }: {
        nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = [
                ./configuration.nix
		./hosts/laptop
                home-manager.nixosModules.home-manager
                {
                    home-manager = {
                        useGlobalPkgs = true;
                        useUserPackages = true;
                        users.twodis = import ./home;
                        backupFileExtension = "backup";
                    };
                }
            ];
        };
        nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = [
                ./configuration.nix
		./hosts/desktop
		home-manager.nixosModules.home-manager
                {
		    home-manager = {
                        useGlobalPkgs = true;
                        useUserPackages = true;
                        users.twodis = import ./home;
                        backupFileExtension = "backup";
                    };
                }
            ];
        };
    };
}
