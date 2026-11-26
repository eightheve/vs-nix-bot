{
  lib,
  stdenv,
  makeWrapper,
  python3,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "vintagestory-bot";
  version = "0.1.0";

  src = ./bot;

  nativeBuildInputs = [ makeWrapper ];

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/vintagestory-bot
    install -Dm644 $src/bot.py $out/share/vintagestory-bot/bot.py

    makeWrapper ${python3.withPackages (p: [ p.discordpy p.python-dotenv p.aiohttp ])}/bin/python3 $out/bin/vintagestory-bot \
      --add-flags $out/share/vintagestory-bot/bot.py

    runHook postInstall
  '';

  meta = {
    description = "Discord bot frontend for the Vintage Story dedicated server";
    homepage = "https://www.vintagestory.at/";
    mainProgram = "vintagestory-bot";
    platforms = [ "x86_64-linux" ];
  };
})
