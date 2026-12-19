{ config, lib, pkgs, ... }:

{
    boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
    };
    boot.consoleLogLevel = 3;
    boot.kernelParams = [
        "quiet"
        "rd.udev.log_level=3"
        "rd.system.show_status=auto"
    ];
    boot.plymouth = {
        enable = true;
	theme = "solar";
    };
}
