{
  description = "Yalın — fast, minimal Linux application and game launcher";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      inherit (pkgs) lib;

      version = "0.1.19";
      pname = "yalin";

      # Bundle Flutter précompilé publié dans la release GitHub v0.1.19.
      # Pour une nouvelle version : change version et le hash (nix-prefetch-url
      # ou `nix hash convert --hash-algo sha256 --to sri`).
      src = pkgs.fetchurl {
        url = "https://github.com/davidharputoglu/yalin/releases/download/v${version}/yalin-linux-x64.tar.gz";
        hash = "sha256-9JUsR0GTVtyq8bER2f9keLcU5kzanssuM8TQidPMdMM=";
      };

      runtimeLibs = with pkgs; [
        gtk3
        glib
        gdk-pixbuf
        pango
        cairo
        libepoxy
        libGL
        at-spi2-atk
        at-spi2-core
        harfbuzz
        gsettings-desktop-schemas
        shared-mime-info
      ];

      yalin = pkgs.stdenv.mkDerivation {
        inherit pname version src;

        # Le binaire Flutter et ses bibliothèques sont déjà compilés :
        # autoPatchelf remplace l'éditeur de liens /lib64 par celui de NixOS.
        nativeBuildInputs = [
          pkgs.autoPatchelfHook
          pkgs.makeWrapper
        ];
        buildInputs = runtimeLibs;

        dontConfigure = true;
        dontBuild = true;
        # Le bundle contient ses propres bibliothèques (libflutter_linux_gtk.so,
        # libsqlite3.so) : ne pas les supprimer.
        dontStrip = true;

        installPhase = ''
          runHook preInstall

          mkdir -p $out/opt/yalin $out/bin \
            $out/share/applications \
            $out/share/icons/hicolor/256x256/apps

          cp -a yalin lib data $out/opt/yalin/
          chmod 755 $out/opt/yalin/yalin

          install -Dm644 ${./yalin.desktop} $out/share/applications/yalin.desktop
          sed -i "s|^Exec=.*|Exec=$out/bin/yalin %F|" $out/share/applications/yalin.desktop

          install -Dm644 ${./assets/icons/app_icon.png} \
            $out/share/icons/hicolor/256x256/apps/yalin.png

          # XDG_DATA_DIRS permet à GTK de trouver ses schémas et ses modules
          # (gsettings-desktop-schemas, shared-mime-info, gdk-pixbuf).
          makeWrapper $out/opt/yalin/yalin $out/bin/yalin \
            --prefix LD_LIBRARY_PATH : "$out/opt/yalin/lib:${lib.makeLibraryPath runtimeLibs}" \
            --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ pkgs.gtk3 pkgs.gsettings-desktop-schemas pkgs.shared-mime-info ]}"

          runHook postInstall
        '';

        meta = with lib; {
          description = "Fast, minimal Linux application and game launcher";
          homepage = "https://github.com/davidharputoglu/yalin";
          license = licenses.gpl3Plus;
          mainProgram = "yalin";
          platforms = [ "x86_64-linux" ];
        };
      };
    in
    {
      packages.x86_64-linux = {
        default = yalin;
        yalin = yalin;
      };

      apps.x86_64-linux.default = {
        type = "app";
        program = "${yalin}/bin/yalin";
      };

      overlays.default = final: prev: {
        yalin = self.packages.x86_64-linux.yalin;
      };
    };
}
