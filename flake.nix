{
  description = "Keeps a directory of Obsidian notes in sync with your saved Linkwarden links";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        version = if (self ? shortRev) then self.shortRev else "dev";

        # nixpkgs' default `go` can trail go.mod's, and Nix's sandbox can't
        # fetch a newer toolchain. .github/workflows/go-version.yml moves
        # nixpkgs along with go.mod.
        buildGoModule = pkgs.buildGoModule.override { go = pkgs.go_1_27; };
      in
      {
        packages.default = buildGoModule {
          pname = "linkwarden-obsidian-sync";
          inherit version;
          src = ./.;
          # Derived from go.sum, so any go.mod/go.sum change invalidates it.
          # CI refreshes it on Dependabot Go PRs (vendor-hash-update.yml);
          # for any other change run scripts/update-vendor-hash.sh, which
          # builds, reads the "got:" hash Nix reports, and writes it here.
          vendorHash = "sha256-Ope8C/QBuc1vRmxzhEHL7nn/Ey7KB81r1Us+9qpDiwY=";
          subPackages = [ "cmd/linkwarden-obsidian-sync" ];
          # Matches goreleaser's own ldflags in .goreleaser.yaml, other
          # than the version source: goreleaser reads it off the tag,
          # this reads it off the flake's own revision.
          ldflags = [
            "-s"
            "-w"
            "-X main.version=${version}"
          ];

          meta = {
            description = "Keeps a directory of Obsidian notes in sync with your saved Linkwarden links";
            homepage = "https://github.com/alrayyes/linkwarden-obsidian-sync";
            license = pkgs.lib.licenses.gpl3Only;
            mainProgram = "linkwarden-obsidian-sync";
            maintainers = [
              {
                name = "Ryan Kes";
                email = "alias+nix@ryankes.eu";
              }
            ];
          };
        };

        apps.default = flake-utils.lib.mkApp {
          drv = self.packages.${system}.default;
        };

        devShells.default = pkgs.mkShell {
          buildInputs = [ pkgs.go_1_27 ];
        };
      }
    );
}
