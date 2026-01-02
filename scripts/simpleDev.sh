#!/bin/sh

set -e

# If Packages aren't installed, install them.
# if [ ! -d "Packages" ]; then
#     sh scripts/install-packages.sh
# fi
rojo serve ../build.project.json