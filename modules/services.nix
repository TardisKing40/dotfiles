{ config, lib, pkgs, ... }:

{
    services.libinput.enable = true;
    services.greetd = {
        enable = true;
        settings = {
            default_session = {
                user = "greeter";
                command = "${pkgs.tuigreet}/bin/tuigreet --cmd startplasma-wayland";
            };
        };
    };
    security.pam = {
        services.greetd.u2fAuth = true;
        u2f.enable = true;
        u2f.control = "sufficient";
    };
    services.blueman.enable = true;
    services.yubikey-agent.enable = true;
    services.logind.settings.Login.HandlePowerKey = "ignore";
    services.cron = {
        enable = true;
        systemCronJobs = [
            "0 * * * * > /home/*/.zsh_history"
        ];
    };
    services.flatpak.enable = true;
    services.tailscale.enable = true;
}
