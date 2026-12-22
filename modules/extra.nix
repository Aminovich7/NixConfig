{config,  lib, ...}: {
  imports = [];

  options = {
    muhammad.pc-name = lib.mkOption {
      type = with lib.types; nullOr str;
      example = "Dumbass";
      description = "Name this pc bro!";
    };
  };

  config = {
    networking.hostName = config.muhammad.pc-name;
  };
}
