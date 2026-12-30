# Mountvia promotion notes

## Positioning

Mountvia turns Telegram into a normal drive letter on Windows. The default letter is **M:**.
It is a free, native Rust app with one small exe, QR code and phone sign-in, automatic mounting,
custom accent colors, encryption, multiple accounts and in-place updates.

Keep the message simple:

- Free to use; no subscription and no extra server.
- Files stay in a private channel of your own Telegram account.
- Phone or QR sign-in, no app key asked first when the package includes a key.
- Beta software: keep another copy of important files.
- Not affiliated with Telegram.

## Launch assets

- Short demo: sign in with QR code, choose **M:** or another letter, copy a file, open it from
  Explorer, and change the drive name and accent color in Options.
- Screenshots: Drive screen, QR/Phone login, Appearance options, Transfers, Options.
- Mention that the keyless Public package asks for your own free api_id / api_hash from
  my.telegram.org only when you try to connect, while a local Personal package can include
  `chave-api.dat` so sign-in starts directly with phone or QR code. Never show or share a real
  key.

## Publishing checklist

- Build Public release assets with `scripts/package-release.ps1` and upload only
  `Mountvia-Public-Portable.exe`, `Mountvia-Public.zip` and `SHA256SUMS.txt`. Do not upload
  `Mountvia-Personal.zip`, `dist/Mountvia-Personal/`, or `chave-api.dat`. Run
  `node build/check-secrets.js` before committing.
- Keep the beta warning and license files (`LICENSE`, `LICENCA.txt`, and the rclone/WinFsp license
  files in `vendor/`).
- Verify download links and `SHA256SUMS.txt` on the release page.
- Reply to bug reports with the log path (`registro.log` inside the data folder) and never ask for
  passwords or app keys.

## Community rules

- Follow each platform's self-promotion rules.
- Never use another project's name, logo or branding as your own.
- Disclose beta status, license terms and that Mountvia is not affiliated with Telegram.
