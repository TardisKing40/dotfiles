{ config, lib, pkgs, ... }:

{
    time.timeZone = "Australia/Sydney";
    time.hardwareClockInLocalTime = true;
}