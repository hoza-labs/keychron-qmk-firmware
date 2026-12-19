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

[Build K1 Max ANSI RGB](.github/workflows/k1-max.yml) runs on pushes to
`brads-2025q3-mods` that change the workflow, the
[QMK Dockerfile](.github/k1-max/Dockerfile), the K1 Max tree, or
`keyboards/keychron/common/`.
For changes elsewhere, use **Run workflow** once the workflow is on the
default branch. Select the branch containing the changes.

Check the run's commit and download `keychron_k1_max_ansi_rgb_keychron.bin`
from **Artifacts**. This is the same file the local build writes to the
repository root. Keep generated firmware out of version control.

### Workflow dependencies

- Pin external actions and reusable workflows to full commit SHAs from their
  source repositories. Add a version comment to each action pin. Pin job and
  service images by registry digest. Review dependency changes before merging
  and verify that the firmware build still succeeds.
- This fork adapts [the upstream Dependabot config](.github/dependabot.yml).
  The exclusion globs leave only `k1-max.yml` eligible for workflow version
  updates, even when upstream adds or renames workflows. Update the globs
  if this fork's workflow is renamed.
  Keep the config, K1 Max workflow, and Dockerfile on the fork's default
  branch for automatic version updates.
- Keep the QMK Dockerfile to a single `FROM` with a version tag and digest.
  The runner builds the image locally and runs the firmware build with the
  checkout mounted at `/qmk_firmware`. Dependabot's Docker entry proposes
  updates to the base image. Use **Run workflow** on the Dependabot branch
  to verify a proposed image update before merging it.

### Inherited workflows

The inherited workflows are archived in `.github/upstream-workflows/`.
GitHub discovers workflow definitions in `.github/workflows/`, which should
contain only `k1-max.yml` in this fork. When syncing upstream, check for new
or restored workflow files before pushing. Move them to the archive as part
of the sync.

Before enabling Actions in GitHub, push the archive change to both
`brads-2025q3-mods` and the default branch (`2025q3`). In the GitHub Code
tab, select each branch and verify that `.github/workflows/` contains only
`k1-max.yml`. Apply the same check to any other branch before pushing it
or using it as a pull request target.

| Inherited files | What disabling them gives up |
| --- | --- |
| `api.yml`, `auto_approve.yml`, `auto_tag.yml`, `develop_update.yml`, `feature_branch_update.yml` | QMK's API publishing, automated approvals, tagging, and branch sync. These jobs already check for the upstream QMK repository. |
| `ci_build_major_branch.yml`, `ci_build_major_branch_keymap.yml` | Mass builds, artifact publishing and cleanup, and Discord reporting. The caller's entry job is upstream-only. The keymap workflow runs when called. |
| `labeler.yml`, `stale.yml` | Automatic PR labels and stale issue or PR closure. Both request write permissions and lack an upstream-only guard. |
| `docs.yml`, `format_push.yml`, `regen_push.yml` | Docs builds and push-time formatting and regeneration checks. Deployment or PR creation is upstream-only, but the preceding work can run on the fork. |
| `lint.yml`, `format.yml`, `regen.yml` | PR checks for keyboard metadata, formatting, and generated files. |
| `cli.yml`, `unit_test.yml` | QMK CLI and C unit tests. Revisit these checks if the fork starts changing QMK core code. |
