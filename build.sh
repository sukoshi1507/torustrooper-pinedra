#!/bin/bash
# build.sh WORKDIR - Torus Trooper (Kenta Cho, 2004) for the MiSTer, shown through the Pinedra GPU.
# WORKDIR has Pinedra Collection's runtime (its own build.sh WORKDIR puts it there) and the
# container image pinedra-arm exists. The Dockerfile here adds the D compiler to it (pinedra-arm-d).
#
# Torus Trooper: M-HT's version for D 2 and SDL2, github.com/M-HT/torus_trooper at 3926931, with
# torustrooper-pinedra.patch (see README.md). libBulletML: the sources in github.com/ledyba/noiz2sa at 15a7392,
# which the game calls through bulletml_d.cpp.
# Out: WORKDIR/torustrooper-card/, the files as they go onto the MiSTer's card.
# With COLLECTION=1: WORKDIR/torustrooper-mister/, the program alone for Pinedra Collection.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
W=$(cd "${1:?WORKDIR}" && pwd)
[ -f "$W/runtime/lib/libSDL2-2.0.so.0" ] || { echo "no runtime in $W: run Pinedra Collection's build.sh $W first"; exit 1; }
docker image inspect pinedra-arm-d > /dev/null 2>&1 || docker build -t pinedra-arm-d - < "$HERE/Dockerfile"
rm -rf "$W/torustrooper-src" "$W/torustrooper-obj" && git init -q "$W/torustrooper-src" && mkdir "$W/torustrooper-obj"
git -C "$W/torustrooper-src" config core.autocrlf false
git -C "$W/torustrooper-src" fetch -q --depth 1 https://github.com/M-HT/torus_trooper.git 39269318886571f0603d19482431630612add9cd
git -C "$W/torustrooper-src" checkout -q FETCH_HEAD
git -C "$W/torustrooper-src" apply --whitespace=nowarn "$HERE/torustrooper-pinedra.patch"
rm -rf "$W/torustrooper-bulletml" && git init -q "$W/torustrooper-bulletml"
git -C "$W/torustrooper-bulletml" config core.autocrlf false
git -C "$W/torustrooper-bulletml" fetch -q --depth 1 https://github.com/ledyba/noiz2sa.git 15a739226b3a3bda2639d99ce61b5f69afd9f178
git -C "$W/torustrooper-bulletml" checkout -q FETCH_HEAD
cp "$HERE/bulletml_d.cpp" "$W/torustrooper-bulletml/"

docker run --rm -u "$(id -u):$(id -g)" -v "$W:/w" -w /w/torustrooper-src/sources pinedra-arm-d bash -euo pipefail -c '
ARCH="-mcpu=cortex-a9 -mfpu=neon -mfloat-abi=hard" O=/w/torustrooper-obj
export FLAGS="-O2 -frelease -fdata-sections -ffunction-sections -fno-section-anchors $ARCH -Iimport -Isrc -fversion=BindSDL_Static -fversion=SDL_201 -fversion=SDL_Mixer_202"
find import src -name "*.d" | xargs -P "$(nproc)" -I{} sh -c "arm-linux-gnueabihf-gdc-10 \$FLAGS -c -o $O/\$(echo {} | tr / _).o {}"
B=/w/torustrooper-bulletml/src/bulletml
for f in /w/torustrooper-bulletml/bulletml_d.cpp $B/bulletmlparser-tinyxml.cpp $B/bulletmlparser.cpp $B/bulletmltree.cpp $B/calc.cpp \
    $B/formula-variables.cpp $B/bulletmlrunner.cpp $B/bulletmlrunnerimpl.cpp $B/tinyxml/tinyxml.cpp $B/tinyxml/tinyxmlparser.cpp \
    $B/tinyxml/tinyxmlerror.cpp; do
    arm-linux-gnueabihf-g++ -O2 $ARCH -fsigned-char -w -std=gnu++98 -include cstring -include cstdlib -include cstdio \
        -I$B -c -o $O/xx_$(basename $f .cpp).o $f
done
arm-linux-gnueabihf-gdc-10 $ARCH -o $O/torustrooper $O/*.o -Wl,--gc-sections -static-libphobos -static-libgcc \
    -L/w/runtime/lib -Wl,-rpath-link,/w/runtime/lib -lGLU -lGL -lSDL2_mixer -lSDL2 "$(arm-linux-gnueabihf-g++ -print-file-name=libstdc++.a)"
arm-linux-gnueabihf-strip $O/torustrooper
'
# Collection installs the player's assets separately and generates the menu entry.
if [[ ${COLLECTION:-0} == 1 ]]; then
    G="$W/torustrooper-mister"
    mkdir "$G"
    cp "$W/torustrooper-obj/torustrooper" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-Torus-Trooper.txt" "$HERE/LICENSES-libraries.txt" "$G/"
    chmod +x "$G/run.sh" "$G/torustrooper"
    exit 0
fi
C=$W/torustrooper-card G=$W/torustrooper-card/pinedra/torustrooper
rm -rf "$C"
mkdir -p "$G/data" "$C/pinedra/cores.d" "$C/_Pinedra Collection"
cp "$W/torustrooper-obj/torustrooper" "$HERE/run.sh" "$HERE/VERSION" "$HERE/LICENSE-Torus-Trooper.txt" "$HERE/LICENSES-libraries.txt" "$G/"
chmod +x "$G/run.sh" "$G/torustrooper"
for d in barrage images sounds; do cp -r "$W/torustrooper-src/$d" "$G/data/"; done
echo 'p_TORUSTROOPER|/media/fat/pinedra/torustrooper/run.sh' > "$C/pinedra/cores.d/torustrooper.txt"
printf '<mistergamedescription>\n  <rbf>%s</rbf>\n  <setname>p_TORUSTROOPER</setname>\n</mistergamedescription>\n' \
    'pinedra/config/Pinedra Collection' > "$C/_Pinedra Collection/Torus Trooper.mgl"
ls -l "$G"; du -sh "$C"
