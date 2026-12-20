{
  lib,
  fetchFromGitHub,
  ffmpeg-headless,
  python313Packages,
  ...
}:
python313Packages.buildPythonApplication (finalAttrs: {
  pname = "tidal-dl-ng";
  version = "0.32.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Radexito";
    repo = "tidal-dl-ng-For-DJ";
    rev = finalAttrs.version;
    hash = "sha256-CK+j9rwTQAoWDwF8oOs6nbKmZ4obCG4/BGmjItMlgGw=";
  };

  build-system = [ python313Packages.poetry-core ];

  pythonRelaxDeps = [ "requests" "rich" "typer" ];

  dependencies = with python313Packages; [
    ansi2html
    coloredlogs
    dataclasses-json
    m3u8
    mutagen
    pathvalidate
    pycryptodome
    python-ffmpeg
    requests
    rich
    tidalapi
    toml
    typer
  ];

  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [ ffmpeg-headless ])
  ];

  postInstall = ''
    		rm "$out/bin/tidal-dl-ng-gui" "$out/bin/tdng"
    	'';

  pythonImportsCheck = [ "tidal_dl_ng.cli" ];

  meta = {
    description = "TIDAL downloader with DJ-oriented metadata support";
    homepage = "https://github.com/Radexito/tidal-dl-ng-For-DJ";
    license = lib.licenses.agpl3Only;
    mainProgram = "tidal-dl-ng";
  };
})
