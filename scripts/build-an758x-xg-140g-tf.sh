#!/bin/sh

# Build the Nokia XG-140G-TF target without modifying the upstream
# scripts/build-an758x.sh. A temporary copy of the upstream script gets the
# xg-140g-tf case inserted and is executed with the same working directory.

set -eu

if [ "$#" -ne 0 ]; then
	echo "usage: $0" >&2
	exit 2
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
upstream="$script_dir/build-an758x.sh"

if grep -q '^xg-140g-tf)' "$upstream"; then
	exec sh "$upstream" xg-140g-tf
fi

tmp=$(mktemp "$script_dir/.build-an758x-xg140g.XXXXXX.sh")
trap 'rm -f "$tmp"' EXIT HUP INT TERM

awk '
	/^xg-040g-mf\)$/ {
		print "xg-140g-tf)"
		print "\tdefconfig=an7581_nokia_xg-140g-tf_defconfig"
		print "\tartifact_prefix=an7581-nokia-xg-140g-tf"
		print "\tsoc=EN7581"
		print "\tparallel_nand=0"
		print "\t;;"
	}
	{ print }
' "$upstream" > "$tmp"

if ! grep -q '^xg-140g-tf)' "$tmp"; then
	echo "build-an758x-xg-140g-tf.sh: could not locate the xg-040g-mf case in $upstream" >&2
	exit 1
fi

sh "$tmp" xg-140g-tf
