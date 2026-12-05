{ config, pkgs,... }:

{
	home.username = "akemi";
	home.homeDirectory = "/home/akemi";
	programs.git.enable = true;
	home.stateVersion = "26.05";
	programs.bash = {
		enable = true;
	};

	imports = [
		./modules/packages/default.nix
  		];

}
