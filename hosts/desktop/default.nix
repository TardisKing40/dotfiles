{
    imports = [
        ./hardware-configuration.nix
    ];

    networking.hostName = "twodis-master";
    
    fileSystems."/mnt/gamedrive" = {
        device = "/dev/disk/by-uuid/A01E4C1C1E4BEA3C";
        fsType = "ntfs";
    };
}
