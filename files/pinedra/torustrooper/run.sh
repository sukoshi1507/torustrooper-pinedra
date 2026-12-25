#!/bin/sh
# Torus Trooper on the Pinedra GPU (the Pinedra core loaded). The game's files (image and sounds)
# come with the program, in data/. The scores (tt.prf) and the last game's replay go to the game's data
# folder, games/pinedra/torustrooper on the drive Pinedra Collection uses.
cd "$(dirname "$0")" || exit 1
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-torustrooper}"
[ "${pnd_data_ok-1}" ] || exit 1
D=${pnd_data:-/media/fat/games/pinedra/torustrooper}
mkdir -p "$D/replay" || exit 1
export TORUS_TROOPER_DATA="$D"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
cd "$PKG/data" || { echo "Torus Trooper's files are not in $PKG/data" >&2; exit 1; }
exec "$PKG/torustrooper" "$@"
