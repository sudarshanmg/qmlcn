#!/bin/sh
# Install every component into ./ui with the CLI (the same way you would),
# then open the gallery. Re-run after editing anything in registry/.
#   ./run.sh          plain Qt Quick (the qml runtime)
#   ./run.sh shell    Quickshell
# QT_QUICK_BACKEND=software ./run.sh   checks the no-GPU path.
set -e
cd "$(dirname "$0")"
../../bin/qmlcn init --overwrite >/dev/null
../../bin/qmlcn add --all --overwrite >/dev/null
# The bundled themes as a JS module, so the gallery's picker can swap them live.
python3 - <<'PY'
import json
names = {"neutral": "neutral", "editorialMono": "editorial-mono", "glass": "glass"}
with open("themes.mjs", "w") as out:
    for var, f in names.items():
        out.write(f"export const {var} = {json.dumps(json.load(open(f'../../themes/{f}.json')))};\n")
PY
if [ "$1" = shell ]; then exec qs -p shell.qml; fi
# `qml` is often Qt 5 on Linux distros; the Qt 6 runtime may be called qml6.
exec "$(command -v qml6 || echo qml)" main.qml
