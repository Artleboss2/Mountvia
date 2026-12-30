# Electron-side changes from PR #34: small upstream PR plan

PR #34 on `dimzfrantic/Tele2Drive` was closed unmerged on 2026-12-30. Its base commit was
`4dc2b73a3426addabc7f0a7f5c1bb016c4d7e364`, and it mixed the Rust edition with changes to the
Electron app (`main.js`, `renderer/*`, `src/*`, `test/*`). The maintainer asked for the Rust edition
to live in its own repository and for useful Electron fixes to come back as small, focused PRs with
tests.

This note checks every Electron-side change in that PR and separates what is worth sending from
what should stay in the Rust repository or be skipped. Do not open these PRs until the standalone
`Tele2Drive-Rust` repository exists, so the two projects are clearly separate.

## How this was checked

- Diffed `4dc2b73a3426addabc7f0a7f5c1bb016c4d7e364..315a57f` limited to Electron-side files.
- Ran the matching offline tests in the current fork; all passed on Windows:
  `test-cache-cleanup.js`, `test-drive-name.js`, `test-flood-wait.js`, `test-humanize.js`,
  `test-humanize-send.js`, `test-index-recovery.js`, `test-pastas-retry.js`,
  `test-pastas-scan.js`, `test-webdav-misc.js`, `test-autostart.js`.
- No upstream PR was opened or pushed from here.

## Recommended PRs, in priority order

| # | Proposed PR title | Files to take from PR #34 | Test(s) to include | Why it is worth it | Notes |
|---|---|---|---|---|---|
| 1 | `fix(autostart): use a Run-key entry so portable builds start after reboot` | `src/autostart.js` (new), only the autostart parts of `main.js` (`getAutostart`/`setAutostart`, `AUTOSTART`, `autoStartEnabled`, `setAutoStart`) | `test/test-autostart.js` | Real bug fix: Electron's login item API points at the temporary extracted exe of the portable build, so "Start with Windows" breaks after a reboot. The Run key points at the real exe. | The test uses a throw-away key under `HKCU\Software` and cleans it up. Drop the unrelated `driveName`/`humanizar` option lines from `main.js`. |
| 2 | `fix(mount): fail closed when cleaning old VFS cache folders` | `limparCacheAntigo` in `src/mount.js`; the `incertas` log line in `src/engine.js` if wanted | `test/test-cache-cleanup.js` | Prevents data loss: the old cleanup deleted folders with missing, corrupt or mismatched metadata and did not reject symlinked roots. The new code deletes only fully paired, clean, non-symlink namespaces. | Self-contained and small; the `incertas` counter in `engine.js` is optional (the safety fix is in `mount.js`). |
| 3 | `fix(folders): save relocated parts before deleting old messages and retry failures` | `src/pastas.js` changes (`_pastasComPartesFora`, `_agendar(delay)`, `processarPendentes`, `realocar`) | `test/test-pastas-retry.js`, `test/test-pastas-scan.js` | Fixes a real failure mode: old Telegram messages could be deleted before the new index was saved, and failed relocations were lost after restart. Retries are bounded (30 s) and persisted state is rebuilt from the index. | The two tests are independent and currently pass. |
| 4 | `fix(index): restore a missing, empty or corrupt local index from indice-base.json` | `_restaurarIndiceDaBase` and `_loadIndex` changes in `src/engine.js` | `test/test-index-recovery.js` | Prevents losing real folder/file names when `indice.json` is missing, empty or corrupt next to a valid local base; keeps the damaged file as `.corrupt-*`. | Small and isolated; no UI changes needed. |
| 5 | `fix(webdav): trim split part size margin and ignore TeraCopy probes` | `src/webdav.js` changes (`PART_SIZE = 1800 * 1024 * 1024`, `TEST_FILE`, PUT filter) | `test/test-webdav-misc.js` | TeraCopy probes are a real small fix: write-test probes were stored as real files. The split change reduces 1900 MiB (3,800 parts) to 1800 MiB (3,600 parts); 1900 MiB was already under Telegram's 4,000-part and 2 GB limits, so this is extra safety margin, not an active bug. | Low-priority hardening. Both changes are in the same PUT path and fit one small PR; if the maintainer prefers, split into two PRs with separate tests. |
| 6 | `fix(telegram): respect FloodWait and add request timeouts` | `src/flood-wait.js` (new), the `withTimeout` helper and FloodWait/timeout integration in `src/telegram.js` | `test/test-flood-wait.js`; add a small mocked timeout test if missing; include the one-line `tgStub.floodWait` stub from `test/test-sync.js` | Fixes hangs (GramJS has no request timeout) and repeated short FloodWait sleeps capped at 30–60 s; one shared gate waits the server-requested delay and cancels cleanly. | Extract only the flood-wait/timeout parts of the `telegram.js` diff; leave humanized pacing out so the PR stays focused. `test-humanize-send.js` belongs to the separate feature PR below. |
| 7 | `chore(security): add tracked-file and staged secret scanning` | `build/check-secrets.js`, `.githooks/pre-commit`, `package.json` `check:secrets`, a Windows CI workflow limited to the Electron checks and tests | `node build/check-secrets.js --self-test`; existing JS test suite | Stops tokens/private keys and `flaws.md` from entering the repo; tested self-test covers the staged-blob bypass. | Do not copy the Rust steps from the PR's `ci.yml`; make an Electron-only workflow (or add the scan to an existing one). Keep the hook opt-in via `git config core.hooksPath .githooks`. The PR's `node --check renderer/app.js` fails on Node when `package.json` has no `"type": "module"`; use `node --input-type=module --check < renderer/app.js` instead. |
| 8 | `fix(ui): harden the renderer content security policy` | `renderer/index.html` CSP directives + CSP-safe activity progress markup; `renderer/app.js` activity progress element only; `renderer/style.css` `.barra-prog`; matching CSP checks in `build/check-wiring.js` | `node build/check-wiring.js`, existing Electron UI checks | Fixes the inline-style CSP violation (`style=` on progress bars) and adds `object-src`, `base-uri` and `form-action` restrictions. | CSP/progress-markup hunks only. Do NOT include the `renderSync` change (`p.feito`/`p.total`): Electron `src/sync.js` still emits `{ conversa, novos, vistos }`, so that hunk would show wrong progress in Electron. Leave theme/pool/update-source UI out. |
| 9 | `fix(thumbnails): run the PowerShell helper from memory` | `src/miniaturas.js` (`-EncodedCommand`, `T2D_MINI_LISTA`, delete old `miniaturas.ps1`) | No automated test exists in PR #34; add one by extracting the argument builder and testing it, or include manual antivirus verification | Stops antivirus tools flagging a dropped `.ps1` file. | Medium priority. Without a test, the maintainer may reasonably ask for one; keep the change small. |
| 10 | `fix(ui): add timeouts and error handling for IPC actions` | `renderer/app.js` `IPC_TIMEOUTS`, `chamarApi`, `mensagemErro`, `mostrarErro` and call-site changes | `node --input-type=module --check < renderer/app.js` + existing UI tests; a small helper test if extracted | Prevents buttons from staying disabled forever when a main-process IPC call never resolves. | Broad but mechanical. Do not include theme/update/pool hunks in the same PR. |
| 11 | `fix(telegram): report the real package version to Telegram` | `src/telegram.js` `APP_VERSION` from `package.json` | Existing Telegram tests | Replaces hard-coded `appVersion: '0.11.1'` with the package version. | Tiny; can be folded into PR #6 if the maintainer accepts, or skipped. |

## Optional feature PRs (only after the fixes, only if wanted)

These are real features, not small fixes. They are larger and touch UI plus main/engine:

- **Humanized sending** (`src/humanize.js`, `src/telegram.js` pacing/parallel changes, `src/engine.js`
  options, `main.js`, `renderer/*` options section, `test/test-humanize.js`,
  `test/test-humanize-send.js`). Sizeable feature; separate PR if the maintainer wants it upstream.
- **Custom drive name** (`src/mount.js` `cleanDriveName`, `src/engine.js` `setDriveName`, `main.js`,
  `renderer/*`, `test/test-drive-name.js`). Small feature, but not a bug fix; ask first.
- **Transfer speed/ETA display** (`started` timestamp in `src/engine.js`, `renderer/app.js`
  `medir`/`fmtTempo`, progress bar changes). UI feature; separate PR.
- **Appearance theme** (`renderer/*` theme controls plus `renderer/theme.css`/`theme-icon.png`).
  NOT ready for Electron: the Electron main/preload protocol does not serve `theme.css?cor=...` or
  recolor icons. It would need a full Electron implementation (protocol handler, config key, icon
  tinting, native icon update), not just the renderer PR.
- **Update source + in-place updater** (`optUpdateRepo`, `instalarAtualizacao`). NOT ready for
  Electron: `preload.js` has no `instalarAtualizacao`, `main.js` ignores `updateRepo`, and
  `src/atualizacao.js` still uses a fixed repository. The renderer falls back to opening the release
  page, but the "Update source" field would be a dead control. Omit unless Electron gets the full
  backend.
- **Account pool UI** (`cartaoPool` and `renderPool`). Hidden in Electron because `estado` has no
  `pool`; dead code for Electron. Keep it in Tele2Drive-Rust.

## Other small changes in the PR (send or skip)

| Change | Decision | Reason |
|---|---|---|
| `renderer/app.js`: `renderSync` uses `p.feito` / `p.total` | **Skip** unless Electron backend changes too | Electron `src/sync.js` still emits `{ conversa, novos, vistos }`; porting the renderer hunk alone shows blank/wrong progress. If wanted, update `src/sync.js`/`src/engine.js` to emit `feito`/`total` and add a real test in a separate PR. |
| `renderer/app.js`: `configRecovery` toast | **Skip** | Electron engine/state never sets `configRecovery`; it is dead code in Electron. |
| `renderer/app.js` + `index.html`: encryption password minimum 6 → 8 (renderer only) | **Skip as-is** (or do backend + renderer + test in one security PR) | Electron `src/cifra.js` still enforces/accepts 6 characters; changing only the renderer makes the two layers disagree. |
| `test/test-sync.js`: `tgStub.floodWait = ...` | **Include with PR #6** | Required by the FloodWait integration; not a standalone change. |
| `build/check-wiring.js`: extra checks (version 0.16.0, theme/pool/Rust docs) | **Adapt per PR; do not copy wholesale** | Many checks assert fork-specific Rust/theme/update UI that Electron does not have. Keep only checks relevant to an extracted PR. |
| `renderer/index.html` copy/labels: import wording, unencrypted cache warning, Start with Windows label, close behavior | **Include only accurate Electron hunks** with the related PR or a small docs PR | Useful honest wording; drop Rust-only/theme/pool text and version bumps. |
| `main.js`: `driveName` / `humanizar` option lines | **Leave out of PR #1** | They belong to optional feature PRs, not the autostart fix. |
| `scripts/audit-index.js` | **Skip** (optional dev-tool PR only if asked) | Local diagnostic for the old folder=channel index; not needed in main. |
| `README.md` mixed Electron/Rust changes | **Skip**; write small docs PRs separately | Too broad and mixes the Rust edition docs; a separate README link to the community edition is enough. |
| `package-lock.json` churn, `renderer/theme.css`, `renderer/theme-icon.png` | **Skip** | Lockfile churn and Rust-theme fallback files unrelated to the fixes. |

## Do not send upstream

- `rust/`, `plan.md`, `README.md` Rust sections, fork-specific `src/atualizacao.js` repo switch
  (`Artleboss2/Tele2Drive`), `renderer/theme.css` / `theme-icon.png` static fallbacks, and the
  package-lock churn.
- `src/index-store.js` `mode: 0o600`: Node ignores file modes on Windows (the target platform), so
  it adds no real protection there.
- Mixed renderer changes that add dead controls for Electron (theme, update source, pool).
- Any PR that describes the project as OSI open source or claims Telegram approves it; keep the
  credits and beta warning.

## Suggested sending order

1. Autostart fix.
2. VFS cache cleanup safety.
3. Index recovery from base.
4. Folder relocation persistence/retry.
5. WebDAV split size + TeraCopy probes.
6. FloodWait + timeouts.
7. Secret scan + Electron-only CI.
8. CSP + sync progress UI fix.
9. Smaller optional fixes.

One topic per PR, one or two tests attached, and a short description that says what user-visible bug
it fixes. Do not push branches to the maintainer's repository; use your fork and open PRs from there.
