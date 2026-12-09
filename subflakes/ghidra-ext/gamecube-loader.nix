{
  buildGhidraExtension,
  fetchFromGitHub,
}:
let
in buildGhidraExtension (final: {
  pname = "gamecube-loader";
  version = "1.3.1";

  src = fetchFromGitHub {
    owner = "Cuyler36";
    repo = "Ghidra-Gamecube-Loader";
    tag = final.version;
    hash = "sha256-onzLJ1MwoWxyjHIHShJIcXnsua/794O5sFQo0Up9/cA=";
  };

  patches = [
    ./codewarrior-demangler-nullpointerexception-fix.diff
  ];
})
