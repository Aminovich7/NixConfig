{config, pkgs, ...}:{
    imports = [
        ./modules/default.nix
    ];

    home.username = "cxyengineer";
    home.homeDirectory = "/home/cxyengineer";
    home.stateVersion = "26.05";


}
