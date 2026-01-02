#!/bin/sh

set -e

# If Packages aren't installed, install them.
# if [ ! -d "Packages" ]; then
#     sh scripts/install-packages.sh
# fi

if [ -d "../dist" ]; then
    rm -rf ../dist
fi

rojo sourcemap ../default.project.json -o ../sourcemap.json
ROBLOX_DEV=false darklua process --config ../.darklua.json ../src/ ../dist/

rojo serve ../build.project.json \
    & rojo sourcemap ../default.project.json -o ../sourcemap.json --watch \
    & ROBLOX_DEV=true darklua process --config ../.darklua.json --watch ../src/ ../dist/
    