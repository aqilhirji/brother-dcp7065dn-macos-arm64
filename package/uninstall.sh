#!/bin/bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
    echo "Please run with sudo: sudo $0"
    exit 1
fi

rm -f /Library/Printers/Brother/Filters/rastertobrlaser
rm -f /Library/Printers/PPDs/Contents/Resources/Brother-DCP-7065DN.ppd

echo "Brother DCP-7065DN driver uninstalled."
