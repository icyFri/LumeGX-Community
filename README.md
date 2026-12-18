# LumeGX Community Builds

Community Builds are aimed to provide fast fixes and a space for compiling downstream codebases in a methodical manner. It can sometimes have incomplete fixes or regression. Each change can be individually toggled if you don't need it.
A release here only includes the changes to main release version shown. Compiled source available in this branch.

As Community Builds têm como objetivo oferecer correções rápidas e um espaço para reunir, de forma metódica, o código de projetos derivados. Elas podem, às vezes, trazer correções incompletas ou regressões. Cada alteração pode ser ativada ou desativada individualmente, caso você não precise dela.
Uma release aqui inclui apenas as alterações sobre a versão principal indicada. O código-fonte compilado está disponível neste branch.

## Builds · Builds

| Build | Based on · Baseado em | Changes · Mudanças | Release |
|---|---|---|---|
| **v1.1** (current · atual) | LumeGX 1.0.8 | lighting, SonicRaT's rdna-beta1, ray tracing switch fix · iluminação, rdna-beta1 do SonicRaT, correção da opção de ray tracing | [CommunityPatch-1.1](https://github.com/icyFri/LumeGX-Community/releases/tag/CommunityPatch-1.1) |
| v1.0 (superseded · substituída) | LumeGX 1.0.8 | lighting · iluminação | [CommunityPatch-1.0](https://github.com/icyFri/LumeGX-Community/releases/tag/CommunityPatch-1.0) |

To play, download the zip from the release; the source below is only needed to build it yourself.
Para jogar, baixe o zip da release; o código abaixo só é necessário para compilar você mesmo.

## What is in this branch · O que há neste branch

This branch holds no copy of the game's source. Each build names the LumeGX commit it starts from and the patches applied on top.
Este branch não guarda uma cópia do código do jogo. Cada build indica o commit do LumeGX de onde parte e os patches aplicados por cima.

```
builds/<version>/build.json    base repository and commit, patch folder, expected result
source/patches/<version>/      the changes, one patch per commit, applied in order
tools/build.ps1                puts a build's source together
```

A build that is not a patch set simply names its commit and has no patches.
Uma build que não é um conjunto de patches apenas indica seu commit e não tem patches.

`main` mirrors [gabztoo/LumeGX-RDNA1](https://github.com/gabztoo/LumeGX-RDNA1); development happens in topic branches.
O `main` espelha o [gabztoo/LumeGX-RDNA1](https://github.com/gabztoo/LumeGX-RDNA1); o desenvolvimento acontece em branches de tópico.

## Building from source · Compilar a partir do código

Requires Git and PowerShell, plus what LumeGX needs to build (Rust, Visual Studio 2022 C++ Build Tools, Windows SDK).
Requer Git e PowerShell, além do que o LumeGX precisa para compilar (Rust, Visual Studio 2022 C++ Build Tools, Windows SDK).

```powershell
powershell -ExecutionPolicy Bypass -File tools\build.ps1 v1.1
cd work\v1.1
cargo build --release -p larp
```

The script fetches LumeGX 1.0.8 from [gabztoo/LumeGX-RDNA1](https://github.com/gabztoo/LumeGX-RDNA1), applies the patches and checks the result is the same source as the release. `-Repo <url>` takes the base from a mirror instead.
O script baixa o LumeGX 1.0.8 de [gabztoo/LumeGX-RDNA1](https://github.com/gabztoo/LumeGX-RDNA1), aplica os patches e confere se o resultado é o mesmo código da release. `-Repo <url>` usa um espelho como base.

Without the script · Sem o script:

```powershell
git clone https://github.com/gabztoo/LumeGX-RDNA1 lumegx
cd lumegx
git checkout d9b9e5e787613f529fd77745aad0505a9972d2c5
git am --keep-cr ..\source\patches\v1.1\*.patch
```

## Credits and license · Créditos e licença

LumeGX by gabztoo and contributors · LumeGX por gabztoo e colaboradores. Patches keep their authors, including SonicRaT's RX 5700 XT work · Os patches mantêm seus autores, incluindo o trabalho do SonicRaT na RX 5700 XT. The lighting stand-in is derived from VIctory-RDNA1-Hybrid and beloooo's VIctory-Belobug-AMD · O substituto de iluminação deriva de VIctory-RDNA1-Hybrid e do VIctory-Belobug-AMD do beloooo.

GPL-3.0-or-later, as LumeGX · como o LumeGX. See [LICENSE](LICENSE).
