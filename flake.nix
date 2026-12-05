{
	description = "fishes";
	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};
	outputs = { self, nixpkgs, home-manager,... }: {
	nixosConfigurations.fish = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";
	modules = [
		./configuration.nix
		home-manager.nixosModules.home-manager
		{
			home-manager = {
				useGlobalPkgs = true;
				useUserPackages = true;
				users.akemi =  import ./home/home.nix;
				backupFileExtension = "backup";
			};
		}
	];
       };
      };
}
