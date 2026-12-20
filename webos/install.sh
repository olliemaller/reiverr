#!/bin/sh
# Installs the package the image built on an LG TV in developer mode.
# Usage: install.sh <TV_IP> <PASSPHRASE>, the passphrase being the one the Developer Mode app on the TV shows
set -eu

if [ $# -lt 2 ]; then
	echo "Usage: $0 <TV_IP_ADDRESS> <PASSPHRASE>"
	exit 1
fi

ares-setup-device --add tv -i "host=$1" -i "port=9922" -i "username=prisoner"
echo "Getting the key from the TV. The Developer Mode app has to be open with Key Server on."
ares-novacom --device tv --getkey --passphrase "$2"

echo "Installing Reiverr.ipk on $1"
ares-install --device tv ./Reiverr.ipk
