{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    cmake
    pkg-config
  ];

  buildInputs = with pkgs; [
    rocmPackages.rocm-runtime
    rocmPackages.clr # Often needed for common language runtime / HIP
  ];

  shellHook = ''
    export ROCM_PATH="${pkgs.rocmPackages.rocm-runtime}"
  '';
}
