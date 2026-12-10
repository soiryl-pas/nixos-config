{
  buildGhidraExtension,
  fetchFromGitHub,
  gradle,
  ghidra,
  zip,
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

  nativeBuildInputs = [
    zip
  ];

  mitmCache = gradle.fetchDeps {
    pkg = finalAttrs.finalPackage;
    data = ./deps.json;
  };

  postFixup = ''
    ${ghidra}/lib/ghidra/support/sleigh -a $out

    cd $out/lib/ghidra/Ghidra/Extensions
    zip -rv ${finalAttrs.pname}.zip ./*
    mkdir -p $out/lib/ghidra/Extensions/Ghidra
    mv -vt $out/lib/ghidra/Extensions/Ghidra ./*.zip
    cd -
  '';

  patches = [
    ./codewarrior-demangler-nullpointerexception.patch
    ./gradle-version-and-git.patch
  ];
})
