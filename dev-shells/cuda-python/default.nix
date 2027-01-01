# The Python shell built against the CUDA-enabled package set, plus the CUDA shell itself.
{ pkgs, cuda }:
pkgs.mkShellNoCC {
  inputsFrom = [
    cuda
    (cuda.cudaPkgs.callPackage ../python {
      pythonVersion = "3.13";
      extraPackages = _ps: [
        # ps.vllm
      ];
    })
  ];
  meta.platforms = cuda.meta.platforms;
}
