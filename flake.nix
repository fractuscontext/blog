{
  description = "Floral Cities Hugo theme: dev shell, linters and GitHub Pages build";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      git-hooks,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (s: f nixpkgs.legacyPackages.${s});
    in
    {
      formatter = forAllSystems (pkgs: pkgs.nixfmt-tree);

      checks = forAllSystems (pkgs: {
        pre-commit-check = git-hooks.lib.${pkgs.stdenv.hostPlatform.system}.run {
          src = ./.;
          hooks = {
            nixfmt.enable = true;
            rumdl = {
              enable = true;
              entry = "${pkgs.rumdl}/bin/rumdl check";
              types = [ "markdown" ];
              pass_filenames = false;
            };
            reuse = {
              enable = true;
              entry = "${pkgs.reuse}/bin/reuse lint";
              pass_filenames = false;
            };
          };
        };
      });

      devShells = forAllSystems (
        pkgs:
        let
          run-local-server = pkgs.writeShellScriptBin "run-local-server" ''
            set -euo pipefail
            site="$(${pkgs.git}/bin/git rev-parse --show-toplevel)/test-site"
            exec ${pkgs.hugo}/bin/hugo server -DF --noHTTPCache --disableFastRender \
              -s "$site" --baseURL http://localhost/ "$@"
          '';

          build-github-pages = pkgs.writeShellScriptBin "build-github-pages" ''
            set -euo pipefail
            site="$(${pkgs.git}/bin/git rev-parse --show-toplevel)/test-site"
            exec ${pkgs.hugo}/bin/hugo -F --gc --minify -s "$site" -d "$site/output" "$@"
          '';
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [
              pkgs.hugo
              pkgs.prek
              pkgs.reuse
              pkgs.rumdl
              pkgs.nixfmt-tree
              run-local-server
              build-github-pages
            ];
            shellHook = ''
              ${self.checks.${pkgs.stdenv.hostPlatform.system}.pre-commit-check.shellHook}
              echo "Floral Cities shell ready: run-local-server, build-github-pages"
            '';
          };
        }
      );
    };
}
