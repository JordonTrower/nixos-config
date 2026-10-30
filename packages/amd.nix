{
  lib,
  pkgs,
  inputs,
  ...
}:

{
  hardware.graphics.extraPackages = with pkgs; [ rocmPackages.clr.icd ];

  environment.systemPackages = with pkgs; [
    clinfo
    rocmPackages.rocm-smi
    rocmPackages.rocminfo
    rocmPackages.llvm.clang
    rocmPackages.llvm.llvm
    rocmPackages.hipblas
    rocmPackages.rocm-comgr
    rocmPackages.rocm-cmake
    rocmPackages.rocm-runtime
    cmake
    rocmPackages.hipblas
    rocmPackages.hipcc
    rocmPackages.hipblas-common

  ];

  services.xserver.videoDrivers = [ "amdgpu" ];

  hardware.amdgpu.opencl.enable = true;
  systemd.tmpfiles.rules =
    let
      rocmEnv = pkgs.symlinkJoin {
        name = "rocm-combined";
        paths = with pkgs.rocmPackages; [
          rocblas
          hipblas
          hipblas-common
          hipcc
          clr
          llvm.llvm
          llvm.clang
          rocm-device-libs

        ];
      };
    in
    [
      "L+    /opt/rocm   -    -    -     -    ${rocmEnv}"
    ];

  hardware.amdgpu.overdrive.enable = true;

  services.lact.enable = true;
}
