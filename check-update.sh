#!/usr/bin/env bash
# Check whether Cato has published a newer Linux client than the PKGBUILD's pkgver.
# Exit codes: 0 = up to date, 1 = update available, 2 = error.
set -euo pipefail

LATEST_URL='https://clientdownload.catonetworks.com/public/clients/cato-client-install.deb'
cd "$(dirname "$0")"

current=$(sed -n 's/^pkgver=//p' PKGBUILD)
location=$(curl -fsSI "$LATEST_URL" | tr -d '\r' | sed -n 's/^location: *//Ip' | head -n1) || true
latest=$(sed -nE 's|.*/linux/([0-9][0-9.]*)/.*|\1|p' <<<"$location")

if [[ -z $current || -z $latest ]]; then
	echo "error: could not determine versions (PKGBUILD: '${current}', redirect: '${location}')" >&2
	exit 2
fi

echo "PKGBUILD: $current"
echo "Upstream: $latest"

if [[ $current == "$latest" ]]; then
	echo "Up to date."
	exit 0
elif [[ $(printf '%s\n' "$current" "$latest" | sort -V | tail -n1) == "$latest" ]]; then
	echo "Update available: $current -> $latest"
	echo "Source: https://clients.catonetworks.com/linux/${latest}/cato-client-install.deb"
	exit 1
else
	echo "PKGBUILD is newer than upstream's latest redirect."
	exit 0
fi
