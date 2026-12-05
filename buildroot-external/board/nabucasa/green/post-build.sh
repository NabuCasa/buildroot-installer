#!/bin/sh

BOARD_DIR="$(dirname $0)"

install -m 0644 -D $BOARD_DIR/extlinux.conf $BINARIES_DIR/extlinux/extlinux.conf
# The minimal installer (for refurbished units) installs the regular image
sed 's/^\(\s*append .*\)$/\1 haos.image=minimal/' $BOARD_DIR/extlinux.conf > $BINARIES_DIR/extlinux-minimal.conf
