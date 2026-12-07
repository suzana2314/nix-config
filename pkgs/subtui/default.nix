{
  lib,
  pkgs,
  buildGoModule,
  fetchFromGitHub,
  versionCheckHook,
}:
buildGoModule (finalAttrs: {
  pname = "subtui";
  version = "2.15.0";

  src = fetchFromGitHub {
    owner = "MattiaPun";
    repo = "subtui";
    tag = "v${finalAttrs.version}";
    hash = "sha256-nTu8ucld8rDa3WP4eqkkOe3diNzs7MY90QRKl3Kmm0E=";
  };

  vendorHash = "sha256-ZI6K3EupgqPvE1ixd7VpJ9cvND0rwcrvRcPfbdjjK+U=";

  nativeBuildInputs = [ pkgs.makeWrapper ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=v${finalAttrs.version}"
    "-X main.commit=${finalAttrs.src.rev}"
  ];

  postInstall = ''
    mv $out/bin/SubTUI $out/bin/subtui
  '';

  postFixup = ''
    wrapProgram $out/bin/subtui \
      --prefix PATH : ${lib.makeBinPath [ pkgs.mpv-unwrapped ]}
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "-v";
  doInstallCheck = true;

  meta = {
    description = "Lightweight Subsonic TUI music player with scrobbling support";
    homepage = "https://github.com/MattiaPun/SubTUI";
    license = lib.licenses.mit;
    mainProgram = "subtui";
  };
})
