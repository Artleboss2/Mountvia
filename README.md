<p align="center">
  <img src="assets/icon.png" width="128" alt="Mountvia icon">
</p>

<h1 align="center">Mountvia</h1>

<p align="center">
  <b>Turn Telegram into a drive letter on Windows.</b><br>
  A native Rust app: one WebView2 window, one exe, and a drive in File Explorer.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.0.0-2AABEE?style=for-the-badge" alt="Version 1.0">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-2B2B2B?style=for-the-badge&logo=windows" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/built%20with-Rust-orange?style=for-the-badge&logo=rust" alt="Built with Rust">
</p>

> [!WARNING]
> **Beta: test it with files you can afford to lose.** The program may still have bugs nobody has
> found yet. Do not put family photos, personal documents or the only copy of anything in here.
> Keep anything irreplaceable somewhere else too.

---

## What it is

Mountvia mounts Telegram as a **disk drive** on Windows. After signing in, the drive appears in
File Explorer, just like a USB stick: you copy, open, rename and delete files normally. The default
drive letter is **M:**. Behind the scenes each file becomes a message in a private channel named
**Mountvia**, created automatically in your own Telegram account.

Telegram does not limit how much you store in total, only the size of a single message/file
(2 GB). Mountvia splits larger files into parts automatically, so large files work without action
from you. Telegram is not a backup service: keep another copy of important files.

## Sign in

The login screen opens directly on **QR Code** and **Phone number**, with two-step verification
support. You do not need to enter an app key first when this copy includes one (see below). If no
app key is present, the login screen still opens on QR Code / Phone; Mountvia asks for the key only
when you try to connect, or when you click **Enter app key**.

### Telegram app key (api_id / api_hash)

Telegram requires every client program to have its own API credentials. There are three ways to
give Mountvia a key:

1. **Built into this copy:** `chave-api.dat` next to the exe. This is how a local personal package
   works: the app signs in with phone or QR without asking for the app key. The file is
   gitignored; **never share or publish a copy that contains your key**.
2. **Environment variables:** `MOUNTVIA_API_ID` and `MOUNTVIA_API_HASH`.
3. **Options › Telegram app key:** enter your own key (stored in `config.json`; `api_hash` is
   encrypted with Windows DPAPI). You can create a free key at
   [my.telegram.org](https://my.telegram.org) → *API development tools*.

`scripts/package-release.ps1` builds the keyless public package from source. When a local
`chave-api.dat` exists in the repository root, it also builds a separate local Personal package
(`dist/Mountvia-Personal/` and `dist/Mountvia-Personal.zip`) with the key next to its exe. The
public package and release assets never include `chave-api.dat`; do not publish the Personal
package.

## Download and packages

| File | What it is |
|---|---|
| [**Mountvia-Public.zip**](../../releases/latest/download/Mountvia-Public.zip) | Public portable package, **no app key**: `Mountvia-Public-Portable.exe` with `vendor\` (`rclone.exe`, `winfsp.msi`), `README.md`, `LICENSE` and `LICENCA.txt`. Login starts on QR Code / Phone; enter your own free app key when Mountvia asks for it |
| [**Mountvia-Public-Portable.exe**](../../releases/latest/download/Mountvia-Public-Portable.exe) | The public exe alone (no app key). Put `vendor\rclone.exe` and `vendor\winfsp.msi` next to it or in a `vendor` folder beside the exe |

If you have your own `chave-api.dat`, `scripts/package-release.ps1` also creates a local
**Personal** package in `dist\Mountvia-Personal\Mountvia-Personal-Portable.exe` (and
`dist\Mountvia-Personal.zip`). That copy signs in with QR Code or phone without asking for the
app key. Keep it private: anyone with the file can use your app key.

To install the Personal package for daily use and add a **Mountvia** shortcut on the desktop:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\install-desktop.ps1
```

It copies `dist\Mountvia-Personal\` to `%LOCALAPPDATA%\Programs\Mountvia` and creates
`Mountvia.lnk` on the desktop. Keep that folder private too, because it contains `chave-api.dat`.

Requirements:

- Windows 10 or Windows 11 (64-bit).
- A Telegram account.
- The Microsoft Edge WebView2 Runtime (included with Windows 11; free from Microsoft for Windows 10).
  Without it the window cannot open.
- WinFsp and rclone are required to mount the drive. Both are included in the zip. Without either
  one the app shows a clear error with the missing component and cannot mount the drive.

If Windows shows "Windows protected your PC", click **More info › Run anyway**. The program has no
paid code-signing certificate yet.

## Features and customization

- **Easy sign-in:** QR code (default) or phone number, straight from the login screen, with
  two-step verification support. If the copy has a built-in app key, the key is never asked first.
- **Saved login:** signs in by itself on start and after a reboot; without internet it keeps
  retrying instead of losing the session.
- **Drive in File Explorer:** default letter **M:**, or any free letter from the **Letter** selector.
  Mounts automatically with rclone + WinFsp.
- **Drive name:** choose the name File Explorer shows for the drive under **Options**.
- **Appearance:** pick one of eight accent colors or a custom color. Buttons, highlights, the
  window icon, taskbar icon and title-bar icon follow it, with a live preview before saving.
- **Direct upload, no filling up C::** files copied to the drive go straight to Telegram with no
  temporary copy and no disk cache. For the fast copy (and direct editing of files), turn on
  **Options › With disk cache**, then choose the maximum cache size (1–500 GB) and the cache
  folder, including another drive.
- **Humanized sending (on by default):** upload parts and file messages get small random pauses
  and respect Telegram's flood waits. Choose Cautious, Balanced or Fast under **Options**.
- **Read cache (icons and thumbnails):** off or 256 MB up to 10 GB; clear it at any time.
- **Icons and thumbnails:** preload them for the whole drive in the background. Windows keeps them
  so folders open ready, even after a restart.
- **Optional encryption:** enable it in Options and every uploaded file is encrypted on your PC
  with AES-256-GCM before it goes to Telegram. Only you can open it, through Mountvia, with your
  account and your password. Files encrypted with the older AES-256-CTR format still open. Off by
  default.
- **Multiple accounts (optional):** connect up to 20 Telegram accounts in total (the main account
  counts as one). Mountvia adds every extra account to your private channel and shares uploads
  between them. Large files can be sent as part messages by different accounts.
- **Helper accounts without a phone number:** create Telegram bots with @BotFather from the app,
  or add existing helper bots, and use them like extra upload accounts. @BotFather usually allows
  only 5 new bots in 24 hours.
- **Sync schedule:** every 5 minutes up to once a day, or daily at a time you choose.
- **Import what is already in Telegram:** import files from Saved Messages, groups and channels by
  reference. Imported files use no extra Telegram space. They stay in the drive only while the
  original message remains in Telegram.
- **Folders = private channels** (see Sync): folders and private channels stay in step, including
  renames.
- **Files of any size:** split into parts without you noticing.
- **Move, rename and copy without re-uploading:** only the index changes.
- **Several computers:** sign in with the same account on another PC and the drive looks the same;
  changes are merged instead of one PC overwriting the other.
- **Update notice and updater:** choose the GitHub repository under **Options › Updates**, check for
  updates, download and install a newer verified exe in place. Nothing installs without asking.
- **Account and data:** save the index to Telegram, open the data folder, and sign out from
  **Options › Account and data**.

## How it works

```
Windows Explorer ──► M: (WinFsp + rclone)
                          │ WebDAV on 127.0.0.1 (random port + token)
                          ▼
                 built-in server (src/webdav.rs)
                   │ index: folders/files → messages (src/index.rs)
                   ▼
                 Telegram — private channel "Mountvia" (src/telegram.rs, grammers/MTProto)
```

- Every file becomes a document message in the private channel; files above the part limit are
  split into parts and joined again when read.
- The index of names, folders and message ids is stored locally (`indice.json`) and backed up in
  the channel, so the drive can be restored on another PC.
- **No telemetry and no server of its own:** your PC talks directly to Telegram.

## Data folder

By default, data lives in `Mountvia-dados` next to the exe: config, encrypted session, index,
cache and log. Set the `MOUNTVIA_DATA_DIR` environment variable to use another folder. If
`Mountvia-dados` does not exist yet but another folder ending in `-dados` with a `config.json`
exists next to the exe, Mountvia adopts it so existing settings and the saved session stay in
place.

For a truly portable setup, keep the exe and its `vendor\` folder together, for example in a
folder on a USB stick or in `D:\Apps\Mountvia\`.

## Build from source

Requires Windows, a recent **Rust stable** toolchain with the MSVC target, the Windows SDK
(`rc.exe` is used to embed the exe icon) and the support binaries for the full drive.

```bash
git clone https://github.com/Artleboss2/Mountvia.git
cd Mountvia
```

1. Put the support binaries in `vendor/` (they are gitignored):
   - `vendor/rclone.exe` — [rclone for Windows 64-bit](https://rclone.org/downloads/)
   - `vendor/winfsp.msi` — [WinFsp 2.x](https://github.com/winfsp/winfsp/releases)
   - `vendor/LICENSE-rclone.txt` and `vendor/LICENSE-winfsp.txt` — keep the upstream license files
2. Optional local app key: place `chave-api.dat` in the repository root (obfuscated JSON with
   `apiId` and `apiHash` using the local key obfuscation in `src/config.rs`), or set
   `MOUNTVIA_API_ID` and `MOUNTVIA_API_HASH` when running.
3. Build and test:

   ```bash
   cargo test --release --locked
   cargo build --release --locked --features public
   ```

4. Package the portable build:

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\package-release.ps1
   ```

   It stages `Mountvia-Public-Portable.exe` + `vendor\` into `dist\Mountvia-Public\`, creates the
   keyless `dist\Mountvia-Public.zip`, and writes `dist\SHA256SUMS.txt`. If `chave-api.dat` exists
   in the repository root, it also creates the separate local `dist\Mountvia-Personal\` folder and
   `dist\Mountvia-Personal.zip` with the key beside `Mountvia-Personal-Portable.exe`.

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

The download links above and the default update source use `Artleboss2/Mountvia`. They work when
the latest release has the exact Mountvia asset names above.

Before building, update the version in `Cargo.toml`, `src/config.rs`, `renderer/index.html` and the
README version badge, then refresh `Cargo.lock` with Cargo.

From the repository root:

```bash
powershell -ExecutionPolicy Bypass -File scripts\package-release.ps1
gh release create v1.0.0 dist/Mountvia-Public-Portable.exe dist/Mountvia-Public.zip dist/SHA256SUMS.txt --title "Mountvia v1.0" --notes "Mountvia v1.0" --latest
```

Use the new `vX.Y.Z` version in place of `v1.0.0`; the updater requires three number parts in the
tag. Keep the release as the latest release, not a draft or prerelease, because the updater reads
`/releases/latest`. The updater expects
`Mountvia-Public-Portable.exe` in the latest release and checks its SHA-256 digest from GitHub. If
you use a different owner or repository name, change `REPO_PADRAO` in `src/updater.rs` (and the
tests that use it) and the download links in this README. Upload only the keyless public files
(`Mountvia-Public-Portable.exe`, `Mountvia-Public.zip`, `SHA256SUMS.txt`); never upload the local
Personal package or `chave-api.dat`.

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
| `docs/` | promotion notes |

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
- **No secrets in Git:** keep `chave-api.dat` local; enable the pre-commit hook above; CI also runs
  the secret scan.

## License

Free to use personally and at work; see [LICENSE](LICENSE) (English) and [LICENCA.txt](LICENCA.txt)
(Portuguese). Mountvia is not affiliated with Telegram.

Built with [Rust](https://www.rust-lang.org/), [tao](https://github.com/tauri-apps/tao),
[wry](https://github.com/tauri-apps/wry), [grammers](https://github.com/Lonami/grammers) (MTProto),
[rclone](https://rclone.org/) (MIT) and [WinFsp](https://winfsp.dev/) (GPLv3 with FLOSS exception;
see `vendor/LICENSE-winfsp.txt`). Third-party components keep their own licenses.
