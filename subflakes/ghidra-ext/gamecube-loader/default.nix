{
  buildGhidraExtension,
  fetchFromGitHub,
  gradle,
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

  # Patch the gradle hooks to use local gradlew with new version
  # https://github.com/NixOS/nixpkgs/blob/nixos-26.11/pkgs/development/tools/build-managers/gradle/setup-hook.sh
  /*
  buildPhase = ''
    runHook preBuild
    ./gradlew ${enableParallelBuilding:+--parallel} ${gradleBuildTask:-assemble}
    runHook postBuild
  '';

  gradleUpdateScript = ''
    runHook preBuild
    runHook preGradleUpdate
    ./gradlew ${enableParallelBuilding:+--parallel} ${gradleUpdateTask:-nixDownloadDeps}
    runHook postGradleUpdate
  '';
  */

  patches = [
    ./codewarrior-demangler-nullpointerexception.patch
    ./gradle-version-and-git.patch
  ];
})
