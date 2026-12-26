#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
FILTER_DIR="/Library/Printers/Brother/Filters"
PPD_DIR="/Library/Printers/PPDs/Contents/Resources"

if [[ $EUID -ne 0 ]]; then
    echo "Please run with sudo: sudo $0"
    exit 1
fi

echo "Installing native Apple Silicon (arm64) Brother DCP-7065DN CUPS driver..."

mkdir -p "$FILTER_DIR" "$PPD_DIR"

install -o root -g wheel -m 0755 "$SCRIPT_DIR/rastertobrlaser" "$FILTER_DIR/rastertobrlaser"
install -o root -g wheel -m 0644 "$SCRIPT_DIR/Brother-DCP-7065DN.ppd" "$PPD_DIR/Brother-DCP-7065DN.ppd"

echo "Validating installed PPD file with cupstestppd..."
cupstestppd "$PPD_DIR/Brother-DCP-7065DN.ppd"

echo ""
echo "Installation complete!"
echo "Next steps:"
echo "  1. Connect your Brother DCP-7065DN via Network (Ethernet) or USB."
echo "  2. Open System Settings > Printers & Scanners > Add Printer, Scanner, or Fax..."
echo "  3. Select your Brother DCP-7065DN (Bonjour/Network or USB), click 'Use:' > 'Select Software...' and choose 'Brother DCP-7065DN, using brlaser v6'."
