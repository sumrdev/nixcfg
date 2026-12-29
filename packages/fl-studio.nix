{
  coreutils,
  curl,
  findutils,
  makeDesktopItem,
  symlinkJoin,
  wineWow64Packages,
  writeShellApplication,
}: let
  installerName = "flstudio_win64_26.2.3.5893.exe";
  installerSha256 = "eb52a634e17ada9d982f5b0f202494e1b12702b811a186ab50e1e43761d062fa";
  launcher = writeShellApplication {
    name = "fl-studio";
    runtimeInputs = [coreutils curl findutils wineWow64Packages.staging];
    text = ''
      usage() {
        echo "Usage: fl-studio [install [/path/to/FL-Studio-installer.exe]]"
        echo "Install without a path to download the installer from Image-Line."
        echo "Without arguments, launch the installed copy of FL Studio."
        echo "Set FL_STUDIO_PREFIX to use a custom Wine prefix."
      }

      find_fl_studio() {
        local program_files="$1/drive_c/Program Files/Image-Line"
        if [[ -d "$program_files" ]]; then
          find "$program_files" -mindepth 2 -maxdepth 2 -type f \
            -path '*/FL Studio */FL64.exe' -print | sort -V | tail -n 1
        fi
      }

      data_home="''${XDG_DATA_HOME:-$HOME/.local/share}"
      export WINEPREFIX="''${FL_STUDIO_PREFIX:-$data_home/fl-studio/prefix}"

      case "''${1:-}" in
        install)
          if [[ $# -eq 1 ]]; then
            cache_dir="''${XDG_CACHE_HOME:-$HOME/.cache}/fl-studio"
            mkdir -p -- "$cache_dir"
            download_dir="$(mktemp -d "$cache_dir/installer.XXXXXX")"
            trap 'rm -f -- "$download_dir/${installerName}"; rmdir -- "$download_dir"' EXIT
            installer="$download_dir/${installerName}"
            curl --disable --fail --location --retry 3 \
              --proto '=https' --proto-redir '=https' \
              --output "$installer" "https://install.image-line.com/flstudio/${installerName}"
            printf '%s  %s\n' '${installerSha256}' "$installer" | sha256sum --check --quiet
          elif [[ $# -eq 2 && -f "$2" ]]; then
            installer="$(realpath -- "$2")"
          else
            usage >&2
            exit 2
          fi
          mkdir -p -- "$(dirname -- "$WINEPREFIX")"
          wine "$installer"
          exit 0
          ;;
        -h|--help)
          usage
          exit 0
          ;;
        "")
          ;;
        *)
          usage >&2
          exit 2
          ;;
      esac

      executable="$(find_fl_studio "$WINEPREFIX")"
      if [[ -z "$executable" && -z "''${FL_STUDIO_PREFIX:-}" ]]; then
        bottles_prefix="$data_home/bottles/bottles/FL-Studio"
        executable="$(find_fl_studio "$bottles_prefix")"
        if [[ -n "$executable" ]]; then
          export WINEPREFIX="$bottles_prefix"
        fi
      fi

      if [[ -z "$executable" ]]; then
        echo "FL Studio is not installed. Run 'fl-studio install' to download and install it." >&2
        exit 1
      fi

      cd -- "$(dirname -- "$executable")"
      exec wine ./FL64.exe
    '';
  };
in
  symlinkJoin {
    name = "fl-studio";
    paths = [
      launcher
      (makeDesktopItem {
        name = "fl-studio-nix";
        desktopName = "FL Studio";
        exec = "fl-studio";
        icon = "applications-multimedia";
        categories = ["AudioVideo" "Audio"];
        startupWMClass = "fl64.exe";
      })
    ];
    meta = {
      description = "Install and launch FL Studio using Wine Staging";
      mainProgram = "fl-studio";
    };
  }
