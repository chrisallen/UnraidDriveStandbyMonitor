#!/bin/bash

set -euo pipefail

SCRIPT="DriveStandbyMonitor"
DATE=$(date +%Y.%m.%d)

if [ -n "${1:-}" ]; then
	VER="$1"

else
	for VER in {001..999}; do
		if [ ! -e $SCRIPT.$DATE-$VER.txz ]; then
			break;
		fi
	done

fi


FILE="$SCRIPT.$DATE-$VER.txz"

cd src
tar --no-xattrs -vcJf "../$FILE" usr
cd ..

if command -v md5sum >/dev/null 2>&1; then
	MD5=$(md5sum "$FILE" | awk '{print $1}')
else
	MD5=$(md5 -q "$FILE")
fi

perl -pi -e 's/(<!ENTITY version\s+")[^"]+(">)/${1}'"$DATE-$VER"'${2}/' "$SCRIPT.plg"
perl -pi -e 's/(<!ENTITY md5\s+")[^"]+(">)/${1}'"$MD5"'${2}/' "$SCRIPT.plg"
