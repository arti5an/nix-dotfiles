{
  pkgs,
  inputs,
  ...
}: {
  imports = with inputs.nixos-hardware.nixosModules; [
    # Official hardware specialisations
    common-cpu-amd-pstate
    common-gpu-amd
    common-pc-ssd

    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  boot = {
    binfmt.emulatedSystems = ["aarch64-linux"];
    initrd.luks.devices."luks-766b52d1-3750-4071-bc80-12062fad8cce".device = "/dev/disk/by-uuid/766b52d1-3750-4071-bc80-12062fad8cce";
    kernelPackages = pkgs.linuxPackages_latest;
  };

  hardware.bluetooth.enable = true;

  time.timeZone = "Europe/London";

  virtualisation.docker.enable = true;
}
