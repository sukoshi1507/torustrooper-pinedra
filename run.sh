#!/bin/sh
# Collection keeps imported data and saves on the selected drive.
# The separate legacy card still supplies its own data directory.
fail() { echo "torustrooper: $*" >&2; exit 1; }
cd "$(dirname "$0")" || fail "Cannot open the program folder."
PKG=$PWD
export LD_LIBRARY_PATH=/media/fat/pinedra/lib
[ -f /media/fat/pinedra/settings.sh ] && . /media/fat/pinedra/settings.sh "${PND_GAME:-torustrooper}"
[ "${pnd_data_ok-1}" ] || fail "Check the selected drive for the data folder."
D=${pnd_data:-/media/fat/games/pinedra/torustrooper}
mkdir -p "$D/replay" || fail "Cannot create the save folder under $D."
export TORUS_TROOPER_DATA="$D"
export PND_VSYNC="${PND_VSYNC:-1}"
export PND_MODE="${PND_MODE:-${pnd_w:-640}x${pnd_h:-480}}"
[ "${pnd_fps:-0}" = 1 ] && export PND_HUD="${PND_HUD-1}"
data="$D"
if [ ! -d "$D/images" ] && [ -d "$PKG/data" ]; then
    data="$PKG/data"
fi
for d in barrage images sounds; do
    [ -d "$data/$d" ] || fail "Missing $d/ in $data. Use Get the game in Pinedra Collection."
done
[ -x "$PKG/torustrooper" ] || fail "The program is missing or not executable."
cd "$data" || fail "Install the game files in $data."
exec "$PKG/torustrooper" "$@"
