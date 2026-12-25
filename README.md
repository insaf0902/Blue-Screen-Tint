# Blue Screen Tint

A KernelSU Next module that makes the screen bluer (cooler) with one tap, in a liquid glass WebUI.

> **⚠️ Only for the Redmi Note 13 Pro+ 5G (zircon) on HyperOS.**
> The installer refuses any other phone. Tested on DeadZone GamingPlus (HyperOS 3, Android 16).

<p align="center"><img src="screenshots/page.png" width="640" alt="The module page in dark and light mode, with three buttons: A bit bluer, Bluest and Back to my blue"></p>

## The three blues

| Button | Red | Green | Blue | |
|---|---|---|---|---|
| **Back to my blue** | 79% | 84% | 100% | About the bluest spot on the colour wheel in Settings |
| **A bit bluer** | 78% | 81% | 100% | A small step further than the wheel goes |
| **Bluest** | 78% | 78% | 100% | The most this setting allows. White may look slightly purple |

If your screen is at the default colour, all three are a clear change. The steps between them are small.

## Features

- **No reboot needed**, not even after installing.
- Your choice stays after a restart.
- Doesn't modify system files, and runs nothing at startup.
- Light and dark mode.

## Install

1. Download the zip from [Releases](../../releases/latest).
2. Install it in KernelSU Next, then pull down to refresh the module list.
3. Tap the module and pick a blue.

## Go back to the normal colour

Open **Settings > Display > Colour scheme** and pick **Default** under colour temperature. Removing the module doesn't change the colour by itself.

## Good to know

- More blue makes the screen slightly dimmer, because it works by lowering red and green.
- The buttons do nothing while the expert colours in Colour scheme are on. The page tells you when that's the case.

## How it works

It changes `screen_color_level`, the same HyperOS setting as the colour wheel in Colour scheme. The wheel stops at about 104, 144, 255, but the display driver accepts values down to 100, 100, 255.

## Build

```
cd module && zip -r ../Blue-Screen-Tint-v1.0.zip .
```
