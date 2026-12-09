{ config, pkgs,... }:

{
	home.username = "usan";
	home.homeDirectory = "/home/usan";
	programs.git.enable = true;
	home.stateVersion = "26.05";
	programs.bash = {
		enable = true;
	};

	imports = [
		./modules/packages/default.nix
  		];

}
