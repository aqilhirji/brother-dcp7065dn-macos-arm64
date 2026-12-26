# Brother DCP-7065DN Native Apple Silicon (arm64) Driver for macOS

A native Apple Silicon (`arm64`) CUPS printer driver for the **Brother DCP-7065DN** monochrome laser printer over **Network (Ethernet)** and **USB**, compiled from [pdewacht/brlaser](https://github.com/pdewacht/brlaser) (v6).

## What Makes This Different?

- **vs. Brother's Official macOS Driver:** Brother discontinued macOS driver support for the DCP-7065DN years ago. Their old packages are Intel (`x86_64`) only, require Rosetta 2, and frequently break on modern macOS (Ventura, Sonoma, Sequoia, and newer). This driver is compiled natively for Apple Silicon (`arm64`).
- **vs. Generic PCL / AirPrint:** Generic PCL drivers often miss model-specific features like reliable automatic duplexing, proper margins, or media/tray controls—and the DCP-7065DN doesn't natively support AirPrint. `brlaser` speaks Brother's native monochrome laser protocol directly.
- **vs. Installing `brlaser` via MacPorts / Building from Source:** Normally, getting `brlaser` on macOS requires installing Xcode Command Line Tools, MacPorts (or CMake), compiling the filter yourself, generating the PPD, and dealing with SIP-protected `/usr/libexec/cups/filter/` paths. This repo gives you a pre-built, ad-hoc signed, SIP-safe binary and validated PPD ready to install in one command.

## Why Use This Driver?

- **100% Native Apple Silicon (`arm64`)** — Runs natively on M1/M2/M3/M4/M5 Macs without Rosetta 2 or broken legacy Intel (`x86_64`) Brother CUPS filters.
- **Zero External Dependencies** — Links only against standard macOS system libraries (`libcups`, `libcupsimage`, `libc++`, `libSystem`). No Homebrew, MacPorts, Xcode, or manual compilation required.
- **Works Over Network & USB** — Supports both Ethernet/LAN printing (Bonjour, IPP, LPD, HP JetDirect/Socket) and direct USB connections, including automatic duplex printing.
- **macOS SIP-Compatible** — Installs cleanly into `/Library/Printers/` rather than SIP-protected `/usr/libexec/cups/filter/`, so you never need to disable System Integrity Protection.
- **Ready-to-Install** — Includes both a `.pkg` installer and a simple CLI `install.sh` (with automatic `cupstestppd` validation) plus a clean `uninstall.sh`.

> **Note:** `brlaser` is a **print-only** CUPS driver (it does not include scanner drivers). For scanning on Apple Silicon Macs, try macOS **Image Capture** or [VueScan](https://www.hamrick.com/).

## Contents

- `package/rastertobrlaser` — Native `arm64` CUPS filter (`Mach-O 64-bit executable arm64`)
- `package/Brother-DCP-7065DN.ppd` — CUPS PPD for Brother DCP-7065DN
- `package/install.sh` — CLI installer script
- `package/uninstall.sh` — CLI uninstaller script
- `Brother-DCP7065DN-AppleSilicon.pkg` — macOS installer package

## Installation

### Option 1: Terminal script (recommended)
```bash
sudo ./package/install.sh
```

### Option 2: `.pkg` installer
```bash
sudo installer -pkg Brother-DCP7065DN-AppleSilicon.pkg -target /
```

## Setup (Network or USB)

1. Connect your Brother DCP-7065DN to your network via Ethernet (or directly to your Mac via USB) and power it on.
2. Open **System Settings → Printers & Scanners → Add Printer, Scanner, or Fax...**.
3. Select **Brother DCP-7065DN** from the list (or use the **IP** tab with the printer's IP address and protocol **HP JetDirect - Socket** or **Line Printer Daemon - LPD**).
4. Under **Use:**, click **Select Software...** and choose **Brother DCP-7065DN, using brlaser v6**.
5. Click **Add**.

## Uninstall

```bash
sudo ./package/uninstall.sh
```

## License

Built from [pdewacht/brlaser](https://github.com/pdewacht/brlaser) (GPLv2).
