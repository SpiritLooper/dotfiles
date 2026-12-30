{ pkgs ? import <nixpkgs> { }
, version ? "latest"
, sha256 ? null
, rustPlatform ? pkgs.rustPlatform
}:

let
  isLatest = version == "latest";

  url =
    if isLatest then
      "https://github.com/superultrainc/pods/archive/refs/heads/main.tar.gz"
    else
      "https://github.com/superultrainc/pods/archive/refs/tags/v${version}.tar.gz";

  src =
    if sha256 == null then
      builtins.fetchTarball url
    else
      builtins.fetchTarball {
        inherit url sha256;
      };

  # Convertir les chemins obtenus par fetchTarball en chemins absolus Nix.
  packageFile = src + "/packaging/nix/package.nix";
  moduleFile = src + "/packaging/nix/home-manager.nix";

  # Réutilise la recette officielle en lui fournissant explicitement rustPlatform.
  # makeWrapper, pipewire et lib sont fournis automatiquement par callPackage.
  package = pkgs.callPackage packageFile {
    inherit rustPlatform;
  };
in
{
  inherit src version package;

  # Module importé depuis la même version que le paquet.
  homeManagerModule = import moduleFile;
}
