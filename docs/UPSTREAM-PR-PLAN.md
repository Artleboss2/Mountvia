# Mountvia development notes

Mountvia is a standalone Rust Windows app. Keep changes inside this repository and its own
branding.

## Code map

- `src/main.rs` — native window, WebView2 host, local `mountvia://` protocol, `window.api` bridge.
- `src/engine.rs` — app state, login, options, mounting, sync, pool and updates.
- `src/telegram.rs` — MTProto client, uploads/downloads, channel and index backups.
- `src/index.rs`, `src/crypto.rs` — drive index, encryption and DPAPI secrets.
- `src/webdav.rs`, `src/mount.rs` — local WebDAV server and rclone/WinFsp mounting.
- `renderer/` — HTML, CSS and JavaScript interface embedded into the exe.
- `scripts/package-release.ps1` — portable package, zip and SHA-256 checksums.

## Before a release

1. Update the version in `Cargo.toml`, `src/config.rs`, `renderer/index.html` and the README badge.
2. Run `cargo test --release --locked`.
3. Run `node build/check-ui.js`, `node build/check-secrets.js` and
   `node --input-type=module --check < renderer/app.js`.
4. Build and package with `scripts/package-release.ps1`.
5. Never include a personal `chave-api.dat` in a public release.
