#!/bin/sh
# Build the components as a CMake QML module (`qmlcn init --cmake`), fail on
# any qmllint warning, then start a small app that imports the module.
set -e
cd "$(dirname "$0")/cmake"
rm -rf ui build
QMLCN_REGISTRY=../.. ../../bin/qmlcn init --cmake >/dev/null
QMLCN_REGISTRY=../.. ../../bin/qmlcn add --all >/dev/null
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
cmake --build build --target qmlcn_ui_qmllint 2>&1 | tee build/qmllint.log
if grep -q "^Warning" build/qmllint.log; then
    echo "qmllint reported warnings" >&2
    exit 1
fi
# Variants are enums so that typos fail lint instead of silently falling back.
QMLLINT=$(command -v qmllint6 || command -v /usr/lib/qt6/bin/qmllint || command -v qmllint)
printf 'import QtQuick\nimport App.Ui\nButton { variant: Button.Primray }\n' > build/typo.qml
# qmllint exits 0 on warnings, so check what it reports.
"$QMLLINT" -I build build/typo.qml >build/typo.log 2>&1 || true
if ! grep -q 'Member "Primray" not found' build/typo.log; then
    cat build/typo.log >&2
    echo "qmllint missed a misspelled variant" >&2
    exit 1
fi

QT_QPA_PLATFORM=${QT_QPA_PLATFORM:-offscreen} ./build/app
echo "cmake module: built, lint-clean, runs"
