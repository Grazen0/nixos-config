{
  config,
  lib,
  pkgs,
  ...
}:
let
  kotlin-server = builtins.fetchTarball {
    url = "https://download.jetbrains.com/language-server/kotlin-server/271.4960.0/kotlin-server-271.4960.0.tar.gz";
    sha256 = "sha256-Z7R5PKPcSXOhRgegfg4WAi2qgCNxeDeNsuMjCAvnO4s=";
  };
in
# lua
''
  local M = {}

  M.lombok_path = '${pkgs.lombok}/share/java/lombok.jar'
  M.browser = '${config.meta.mainPrograms.browser}'
  M.kotlin_server = '${kotlin-server}/bin/intellij-server'

  return M
''
