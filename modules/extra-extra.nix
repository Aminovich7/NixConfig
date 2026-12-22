{...}: {
  imports = [./extra.nix];

  options = {
    muhammad.pc-extra-name = lib.mkOption {
      default = config.muhammad.pc-name;
      description = "XZuynya";
    };
  };

  config = {
    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

  };
}
