{
  nixpkgs.overlays = [
    (final: prev: {
      # Backport Vue 3.4.4 until nixos-unstable drops its insecure pnpm pin.
      vue-language-server = if prev.vue-language-server.version != "3.3.14" then prev.vue-language-server else (prev.vue-language-server.override {
        pnpm_11_27_0 = final.pnpm_11;
      }).overrideAttrs (attrs: _: {
        version = "3.4.4";
        src = final.fetchFromGitHub {
          owner = "vuejs";
          repo = "language-tools";
          rev = "v${attrs.version}";
          hash = "sha256-6B85Z10sqq7cdFg3WObweolqvWD9WRx9sI92tGXKJ/I=";
        };
        pnpmDeps = final.fetchPnpmDeps {
          inherit (attrs) pname version src;
          pnpm = final.pnpm_11;
          fetcherVersion = 4;
          hash = "sha256-Yvgu0VuZLx5jgG6DgFwPMmki2MjlWHTS5I+XFkiceVM=";
        };
        preInstall = ''
          CI=true pnpm prune --prod
          find -type f \( -name "*.ts" ! -name "*.d.ts" -o -name "*.map" \) -exec rm -rf {} +
          find node_modules packages/language-server/node_modules -xtype l -delete
        '';
      });
    })
  ];
}
