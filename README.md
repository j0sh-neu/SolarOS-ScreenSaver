# SolarOS ScreenSaver

A macOS screensaver inspired by the terminal in Tron: Legacy — the moment Sam Flynn wipes dust off his father's computer and reveals a counter ticking since Kevin Flynn's last login.

![Reference](references/clock.gif)

## Features

- Elapsed time counter in `YY:MM:DD:HH:MM:SS:CC` format
- Tron-blue glowing text on black background
- CRT bloom/glow effect
- Fast-ticking centisecond counter
- Monospaced terminal font

## Requirements

- macOS 14.0+
- Apple Silicon (arm64)
- Swift compiler (`swiftc`) — included with Xcode or Command Line Tools

## Build & Install

```bash
./build.sh
cp -R SolarOS.saver ~/Library/Screen\ Savers/
```

Then open **System Settings → Screen Saver** and select **SolarOS**.

## Configuration

The counter epoch is set to **October 28, 1989** (Flynn's last login). To change it, edit the `epoch` date in `SolarOSView.swift`.

## License

MIT
