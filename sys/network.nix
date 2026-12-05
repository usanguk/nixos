  { config, lib, pkgs, ... }:

{
	networking.hostName = "fish";
  	networking.networkmanager.enable = true;
  	networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];
  	networking.enableIPv6 = false;
}
