{ pkgs, ... }:
{
  fceux = pkgs.fceux.overrideAttrs (prev: {
    postInstall = ''
      ${prev.postInstall or ""}

      substituteInPlace "$out/share/applications/fceux.desktop" \
        --replace-fail "/usr" "$out"
    '';
  });
}
