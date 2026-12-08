#!/bin/sh

support/scripts/genimage.sh -c $(dirname $0)/genimage.cfg

xz -5 -z -f "${BINARIES_DIR}/boot.img" "${BINARIES_DIR}/boot-minimal.img"

exit $?
