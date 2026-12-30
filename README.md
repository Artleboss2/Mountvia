<p align="center">
  <img src="assets/icon.png" width="128" alt="Tele2Drive-Rust icon">
</p>

<h1 align="center">Tele2Drive-Rust</h1>

<p align="center">
  <b>Turn Telegram into a drive letter on Windows.</b><br>
  A native Rust edition: one WebView2 window, one exe, and a clean drive in File Explorer.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.16.0%20beta-2AABEE?style=for-the-badge" alt="Version 0.16.0 beta">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-2B2B2B?style=for-the-badge&logo=windows" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/built%20with-Rust-orange?style=for-the-badge&logo=rust" alt="Built with Rust">
</p>

> [!IMPORTANT]
> **Unofficial community edition.** Tele2Drive-Rust is based on the English
> [Tele2Drive](https://github.com/dimzfrantic/Tele2Drive) fork by **dimzfrantic**, which is a
> modified copy of [Xerife TeleDisco](https://github.com/XerifeTech-code/xerife-teledisco) by
> **Xerife Tech**. All credit for the original program and the English fork goes to them. This
> project is not affiliated with Xerife Tech, dimzfrantic or Telegram.

> [!WARNING]
> **Beta: test it with files you can afford to lose.** The program may still have bugs nobody has
> found yet. Do not put family photos, personal documents or the only copy of anything in here.
> Keep anything irreplaceable somewhere else too.

---

## What it is

Tele2Drive-Rust mounts Telegram as a **disk drive** on Windows. After signing in, a drive letter
appears in File Explorer, just like a USB stick: you copy, open, rename and delete files normally.
Behind the scenes each file becomes a message in a private channel named **Tele2Drive**, created
automatically in your own account.

Telegram does not limit how much you store in total, only the size of a single message/file
(2 GB). Tele2Drive-Rust splits larger files into parts automatically, so large files work without
action from you. Telegram is not a backup service: keep another copy of important files.

The Rust edition replaces Electron with a native window (tao + wry/WebView2) and a Rust core. The
download is a single small exe instead of a bundled browser and Node runtime, and it uses much
less memory. It reuses the same UI as Tele2Drive and the same `Tele2Drive-dados` folder format.

## Download

| File | What it is |
|---|---|
| [**Tele2Drive-Rust-Public.zip**](../../releases/latest/download/Tele2Drive-Rust-Public.zip) | Public build, recommended: `Tele2Drive-Public-Portable.exe` with `vendor\` (`rclone.exe`, `winfsp.msi`). Extract the folder and run the exe |
| [**Tele2Drive-Public-Portable.exe**](../../releases/latest/download/Tele2Drive-Public-Portable.exe) | The exe alone. Put `vendor\rclone.exe` and `vendor\winfsp.msi` next to it or in a `vendor` folder beside the exe |

Both builds ship **without a Telegram app key**: on first run you paste your own `api_id` and
`api_hash` from [my.telegram.org](https://my.telegram.org) (*API development tools*). See
[Telegram app key](#telegram-app-key-api_id--api_hash) below.

Requirements:

- Windows 10 or Windows 11 (64-bit).
- A Telegram account.
- The Microsoft Edge WebView2 Runtime (included with Windows 11; free from Microsoft for Windows 10).
  Without it the window cannot open.
- WinFsp and rclone are required to mount the drive. Both are included in the zip. Without either
  one the app shows a clear error with the missing component and cannot mount the drive.

If Windows shows "Windows protected your PC", click **More info › Run anyway**. The program has no
paid code-signing certificate yet.

## Features

- **Easy sign-in:** QR code (default) or phone number, with two-step verification support.
- **Saved login:** signs in by itself on start and after a reboot; without internet it keeps
  retrying instead of losing the session.
- **Drive in File Explorer:** drive letter of your choice, mounted with rclone + WinFsp.
- **Direct upload, no filling up C:** files copied to the drive go straight to Telegram with no
  temporary copy and no disk cache. It can be slower, but it uses no local space. If you prefer
  the fast copy, turn on **Options › Cache on disk** and pick the cache size and folder.
- **Optional encryption:** enable it in Options and every file is encrypted on your PC with
  AES-256-GCM before it goes to Telegram. Only you can open it, through Tele2Drive, with your
  account and your password. Files encrypted by older versions (AES-256-CTR) still open. Off by
  default.
- **Custom drive name:** choose the name File Explorer shows for the drive.
- **Theme customization:** pick a preset accent color or a custom color under
  **Options › Appearance**. Buttons, highlights, the window icon, taskbar icon and title-bar icon
  change to match it, with a live preview before you save.
- **Humanized sending (on by default):** upload parts and file messages get small random pauses
  and respect Telegram's flood waits. Large copies take longer, but the account and app key stay
  safer. Choose Cautious, Balanced or Fast in **Options**.
- **Multiple accounts (optional):** connect up to 20 Telegram accounts in total (the main account
  counts as one). Tele2Drive adds every extra account to your private channel and shares uploads
  between them. Large files can be sent as part messages by different accounts. During a pool
  upload a temporary copy stays in the cache folder and is deleted when the upload ends.
- **Helper accounts without a phone number:** create Telegram bots with @BotFather from the app,
  or add existing helper bots, and use them like extra upload accounts. @BotFather usually allows
  only 5 new bots in 24 hours.
- **Sync schedule:** every 5 minutes up to once a day, or daily at a time you choose.
- **Files of any size:** split into parts without you noticing.
- **Move, rename and copy without re-uploading:** only the index changes.
- **Import what is already in Telegram:** import files from Saved Messages, groups and channels by
  reference. Imported files use no extra Telegram space. They stay in the drive only while the
  original message remains in its chat.
- **Several computers:** sign in with the same account on another PC and changes are merged.
- **Read cache:** stores only the start of each file for fast icons and thumbnails, with a size
  limit you choose.
- **Closing the window:** closing the app unmounts the drive and stops background uploads and sync.
- **Configurable update source and one-click update:** in **Options › Updates** enter a GitHub
  repository link, or use the default `Artleboss2/Tele2Drive-Rust`. **Download** fetches
  `Tele2Drive-Public-Portable.exe` from the latest release, verifies its SHA-256 digest from the
  GitHub API, replaces the running exe, restarts it and removes old version files.
- **Log file:** `registro.log` in the data folder, for troubleshooting.

## How it works

```
Windows Explorer ──► T: (WinFsp + rclone; direct upload or disk cache)
                          │ WebDAV on 127.0.0.1 (random port + token)
                          ▼
                 built-in Rust WebDAV server (src/webdav.rs)
                   │ index: folders/files → messages (src/index.rs)
                   ▼
                 Telegram — private channel "Tele2Drive" (grammers, MTProto)
```

- Every file becomes a document message in the private channel; files above the part limit are
  split into parts of 1800 MiB (about 1.8 GB) and joined again when read.
- The index of names, folders and message ids is stored locally (`indice.json`) and backed up in
  the channel, so the drive can be restored on another PC.
- **No telemetry and no server of its own:** your PC talks directly to Telegram.

## Telegram app key (api_id / api_hash)

Telegram requires every client program to have its own API credentials. Tele2Drive-Rust does not
ship a shared key in the public build. Create your own free key:

1. Open [my.telegram.org](https://my.telegram.org) and sign in with your Telegram account.
2. Open **API development tools** and create an app. Any name works.
3. Copy the `api_id` (numbers) and `api_hash` (32 letters and numbers).
4. Paste them into Tele2Drive-Rust on first start, or later under **Options › Telegram app key**.

Your key is stored in `config.json` in your data folder; `api_hash` is encrypted with Windows
DPAPI.

## Data folder

By default, data lives in `Tele2Drive-dados` next to the exe: config, encrypted session, index,
cache and log. Set the `T2D_DATA_DIR` environment variable to use another folder.

The folder is compatible with the Electron Tele2Drive build: settings, the Telegram app key and
the encryption key are read from the same format (Windows DPAPI / Electron `safeStorage`). The
login session uses its own DPAPI-encrypted format, so sign in again once after switching.

For a truly portable setup, keep the exe and its `vendor\` folder together, for example in a
folder on a USB stick or in `D:\Apps\Tele2Drive-Rust\`.

## Differences from the Electron edition

The drive, encryption, humanized sending, account pool, mount and updater are included. The Rust
edition is smaller and focused, so some Electron features are reduced or missing:

- Folder = private channel management is not included; folders live in the index only.
- Conversation sync imports files by reference and scans history, but tag handling is reduced.
- The icon pre-loader is reduced.
- The account pool, appearance themes and in-place updater are Rust-edition features.
- The login session has a new format; sign in again once when moving from Electron.

## Build from source

Requires Windows, a recent **Rust stable** toolchain with the MSVC target, the Windows SDK
(`rc.exe` is used to embed the exe icon) and the support binaries for the full drive.

```bash
git clone https://github.com/Artleboss2/Tele2Drive-Rust.git
cd Tele2Drive-Rust
```

1. Put the support binaries in `vendor/` (they are gitignored):
   - `vendor/rclone.exe` — [rclone for Windows 64-bit](https://rclone.org/downloads/) (MIT)
   - `vendor/winfsp.msi` — [WinFsp 2.x](https://github.com/winfsp/winfsp/releases) (GPLv3 with
     FLOSS exception)
2. Build, test and run:

   ```bash
   cargo test --release --locked
   cargo build --release --locked --features public
   ```

   `--features public` builds the public variant shipped in the releases (no embedded key). Without
   it, a personal build can read an embedded key from `TELEDISCO_API_ID` + `TELEDISCO_API_HASH`
   environment variables or an obfuscated `chave-api.dat` beside the exe. Do not publish a personal
   build.
3. The exe is `target\release\tele2drive.exe`. Rename it to `Tele2Drive-Public-Portable.exe` and
   put `vendor\` beside it, or run the packaging script:

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\package-release.ps1
   ```

   It builds the public exe, stages `Tele2Drive-Public-Portable.exe` + `vendor\` into `dist\`,
   creates `dist\Tele2Drive-Rust-Public.zip`, and writes `dist\SHA256SUMS.txt`.

### Checks

| Command | What it checks |
|---|---|
| `node build/check-ui.js` | every element id and API action used by the UI exists in the HTML and Rust bridge; versions match |
| `node --input-type=module --check < renderer/app.js` | renderer JavaScript parses as an ES module |
| `node build/check-secrets.js` | blocks tokens and private keys in tracked files (also runs in CI and the pre-commit hook) |
| `cargo test --release --locked` | Rust unit tests, offline |

Enable the local secret scan once per clone:

```bash
git config core.hooksPath .githooks
```

## Publishing a release

The download links above and the default update source use `Artleboss2/Tele2Drive-Rust`. They
work when this repository has a release with the exact asset names.

Before building, update the version in `Cargo.toml`, `src/config.rs`, `renderer/index.html` and
the README version badge, then refresh `Cargo.lock` with Cargo.

From the repository root:

```bash
powershell -ExecutionPolicy Bypass -File scripts\package-release.ps1
gh release create v0.17.0 dist/Tele2Drive-Public-Portable.exe dist/Tele2Drive-Rust-Public.zip dist/SHA256SUMS.txt --title "v0.17.0" --notes "Tele2Drive-Rust 0.17.0 (beta)"
```

Use the new version in place of `v0.17.0`. Keep the release as the latest release, not a draft
or prerelease, because the updater reads `/releases/latest`. The updater expects
`Tele2Drive-Public-Portable.exe` in the latest release and checks its SHA-256 digest from GitHub.
If you use a different owner or repository name, change `REPO_PADRAO` in `src/updater.rs` (and the
tests that use it) and the download links in this README.

## Project structure

| Path | What it is |
|---|---|
| `src/main.rs` | window, WebView2 host, `window.api` bridge and protocol handler |
| `src/engine.rs` | ties login, index, WebDAV server, mount, sync, pool and updates together |
| `src/telegram.rs` | grammers MTProto client, uploads/downloads, index backup |
| `src/pool.rs` | multiple accounts and helper bots |
| `src/index.rs`, `src/crypto.rs` | index format, encryption (AES-256-GCM / legacy CTR), DPAPI secrets |
| `src/webdav.rs` | local WebDAV server the drive talks to |
| `src/mount.rs` | rclone + WinFsp mount, drive label, cache cleanup |
| `src/pacing.rs`, `src/theme.rs` | humanized upload pacing and accent color/icon tinting |
| `src/updater.rs` | GitHub release check and SHA-256 verified in-place updates |
| `renderer/` | HTML, CSS and JS interface, embedded into the exe at build time |
| `assets/` | app icon (`icon.png`, `icon.ico`) |
| `build/` | UI wiring check, secret scanner |
| `scripts/` | release packaging script |
| `docs/` | promotion playbook and upstream Electron PR plan |

## Security and privacy

- **Everyone uses their own account.** Channel, index and session stay on your machine and account.
- **Sessions are encrypted by Windows** (DPAPI). Lost the PC? End the session on your phone under
  Settings › Devices.
- **Optional file encryption** with your own password: new uploads use AES-256-GCM and index
  snapshots are encrypted when encryption is on.
- **Local data and caches:** saved logins are DPAPI-encrypted; decrypted previews are encrypted at
  rest and cleared when you turn previews off or sign out; temporary upload files are removed on
  shutdown and the next start. With **Cache on disk**, waiting or edited files are stored
  unencrypted in the cache folder; keep that folder protected.
- **Config safety:** `config.json` is saved atomically with a backup copy. A damaged config is
  preserved and restored from backup instead of being silently reset.
- **The program never asks for your account password**, only the Telegram code or the two-step
  password if you have one.
- **No telemetry**, no third-party server in the middle: your PC talks straight to Telegram.
- **No secrets in Git:** enable the pre-commit hook above; CI also runs the secret scan.

## License and credits

Free to use personally and at work; see [LICENSE](LICENSE) (English) and the original
[LICENCA.txt](LICENCA.txt) (Portuguese, authoritative). Not affiliated with Telegram.

Original program **Xerife TeleDisco** © 2026 **Xerife Tech** ·
[youtube.com/@xerifetech](https://www.youtube.com/@xerifetech) ·
[github.com/XerifeTech-code/xerife-teledisco](https://github.com/XerifeTech-code/xerife-teledisco)

English fork **Tele2Drive** by **dimzfrantic** ·
[github.com/dimzfrantic/Tele2Drive](https://github.com/dimzfrantic/Tele2Drive)

Rust edition **Tele2Drive-Rust** by **Artleboss2**.

Built with [Rust](https://www.rust-lang.org/), [tao](https://github.com/tauri-apps/tao),
[wry](https://github.com/tauri-apps/wry), [grammers](https://github.com/Lonami/grammers) (MTProto),
[rclone](https://rclone.org/) (MIT) and [WinFsp](https://winfsp.dev/) (GPLv3 with FLOSS exception;
see `vendor/LICENSE-winfsp.txt`). Third-party components keep their own licenses.
