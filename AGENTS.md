# Working in this fork

Keep changes small and specific to the Keychron K1 Max ANSI RGB. Preserve
upstream READMEs and workflows where possible. Record fork-specific findings
here. Check the impact on other boards before editing shared Keychron code.

## Firmware

- The board lives in `keyboards/keychron/k1_max/ansi/rgb/`. Keychron's
  [build instructions](keyboards/keychron/k1_max/readme.md) use the
  `keychron` keymap. Its `keymaps/keychron/rules.mk` enables VIA.
- For key changes, start with `keymaps/keychron/keymap.c` under that board.
  The parent `k1_max/` directory holds settings shared across variants.
- In a QMK build environment, run these commands from the repository root.
  Use the submodule revisions recorded in this fork, including Keychron's
  ChibiOS and ChibiOS-Contrib.

```sh
git submodule update --init --recursive
make keychron/k1_max/ansi/rgb:keychron
```

## GitHub Actions

[Build K1 Max ANSI RGB](.github/workflows/k1-max.yml) runs on pushes that
change the workflow, the K1 Max tree, or `keyboards/keychron/common/`.
For changes elsewhere, use **Run workflow** once the workflow is on the
default branch. Select the branch containing the changes.

Check the run's commit and download `keychron_k1_max_ansi_rgb_keychron.bin`
from **Artifacts**. This is the same file the local build writes to the
repository root. Keep generated firmware out of version control.
