{
  buildGhidraExtension,
  fetchFromGitHub,
  gradle,
  ghidra,
}:
let
in buildGhidraExtension (finalAttrs: {
  pname = "gamecube-loader";
  version = "1.3.1";

  src = fetchFromGitHub {
    owner = "Cuyler36";
    repo = "Ghidra-Gamecube-Loader";
    tag = finalAttrs.version;
    hash = "sha256-onzLJ1MwoWxyjHIHShJIcXnsua/794O5sFQo0Up9/cA=";
  };

  mitmCache = gradle.fetchDeps {
    pkg = finalAttrs.finalPackage;
    data = ./deps.json;
  };

  postFixup = ''
    ${ghidra}/lib/ghidra/Ghidra/Features/Decompiler/os/linux_x86_64/sleigh -a $out
  '';

  patches = [
    ./codewarrior-demangler-nullpointerexception.patch
    ./gradle-version-and-git.patch
  ];
})
