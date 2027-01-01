{
  description = "Blood Book: pinned Blood compiler and native development shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      version = "0.0.30";
      clang = pkgs.clang.override { bintools = pkgs.llvmPackages.bintools; };
      llvmTools = [ pkgs.llvmPackages.llvm pkgs.llvmPackages.lld ];
      blood = pkgs.stdenvNoCC.mkDerivation {
        pname = "blood";
        inherit version;

        src = pkgs.fetchurl {
          url = "https://github.com/anomalyco/blood/releases/download/v${version}/blood-${version}-linux-x86_64.tar.gz";
          hash = "sha256-Y0cJpd89zqC2kirW1IxCbP6SmH8UV8ShPmeKtJFc8as=";
        };

        bloodSource = pkgs.fetchurl {
          url = "https://github.com/anomalyco/blood/archive/refs/tags/v${version}.tar.gz";
          hash = "sha256-KeDztA9u8JDrM08ZCaJclccZQGWmQneyo2fot0IECyY=";
        };

        sourceRoot = ".";
        nativeBuildInputs = [ pkgs.patchelf pkgs.makeWrapper clang ] ++ llvmTools;
        dontConfigure = true;
        dontBuild = true;

        # Changing the compiler bytes invalidates the shipped std-store.
        # Patch before rebuilding it; never strip or patch the final compiler.
        dontFixup = true;

        installPhase = ''
          runHook preInstall

          mkdir -p "$out/libexec/blood" "$out/bin"
          cp -r blood blood-dev share *LICENSE* THIRD-PARTY-NOTICES.md "$out/libexec/blood/"

          for tool in blood blood-dev; do
            patchelf \
              --set-interpreter "${pkgs.stdenv.cc.bintools.dynamicLinker}" \
              --set-rpath "${pkgs.glibc}/lib" \
              "$out/libexec/blood/$tool"
            makeWrapper "$out/libexec/blood/$tool" "$out/bin/$tool" \
              --prefix PATH : "${pkgs.lib.makeBinPath ([ clang pkgs.git ] ++ llvmTools)}" \
              --set BLOOD_CC "${clang}/bin/clang" \
              --set BLOOD_TOOLCHAIN local
          done

          export HOME="$TMPDIR"
          export XDG_CACHE_HOME="$TMPDIR/cache"
          export BLOOD_CPU=generic
          mkdir -p "$TMPDIR/blood-source"
          tar -xzf "$bloodSource" -C "$TMPDIR/blood-source" --strip-components=1
          (
            cd "$TMPDIR/blood-source"
            "$out/bin/blood" build --std-store "$out/libexec/blood/std-store"
          )

          runHook postInstall
        '';

        meta = {
          description = "Blood language compiler with a Nix-compatible standard library";
          homepage = "https://github.com/anomalyco/blood";
          license = pkgs.lib.licenses.mit;
          platforms = [ system ];
          mainProgram = "blood";
        };
      };
    in {
      packages.${system} = { inherit blood; default = blood; };

      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = [ blood clang pkgs.git ] ++ llvmTools;
        BLOOD_CC = "${clang}/bin/clang";
        BLOOD_TOOLCHAIN = "local";
      };
    };
}
