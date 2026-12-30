{ config, lib, pkgs, ... }:

{
    imports = [
        ./hardware-configuration.nix
	./modules
    ];
    networking.hostName = "twodis-portable";
    services.logind.settings.Login.HandlePowerKey = "ignore";

    environment.systemPackages = with pkgs; [
        brightnessctl
    ];
}
