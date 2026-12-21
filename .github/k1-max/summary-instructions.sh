#!/usr/bin/env bash
printf '## Flash the Keychron K1 Max ANSI RGB firmware\n\n'
printf '1. Export your keymap in [Keychron Launcher](https://launcher.keychron.com/) before flashing.\n'
printf '2. Download `%s` from the **Artifacts** section of this summay. (It might take a minute for the artifacts to be available).\n' "$1"
printf '3. Use the [QMK Toolbox](https://github.com/qmk/qmk_toolbox/releases) to put the K1 Max ANSI RGB in [DFU mode](https://www.keychron.com/pages/how-to-factory-reset-or-use-the-launcher-web-app-to-flash-firmware-for-your-keyboard)  (find the instructions for "firmware update without using the Launcher") and flash the downloaded local file.\n'
printf '4. Reconnect the keyboard and import your saved keymap in Launcher.\n'
