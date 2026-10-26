#!/bin/sh
# Copy every map this repo carries into the store dp reads, then prove dp serves each one.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
store="${XDG_DATA_HOME:-$HOME/.local/share}/dp/maps"
mkdir -p "$store"
cp "$here"/maps/*.npz "$store"/
listing=$(cd / && dp map-list)
for f in "$here"/maps/*.npz; do
	name=$(basename "$f" .npz)
	printf '%s\n' "$listing" | grep -q "^$name	" || {
		echo "dp does not serve $name from $store" >&2
		exit 1
	}
done
echo ok
