# Tele2Drive-Rust: free promotion playbook

This playbook lists free ways to promote the project and a free video workflow that looks
professional. **Verification note:** live web lookup was unavailable while this playbook was
prepared. Rules, free limits and submission pages change often. Items marked **Verify** use the
official URL given; confirm them before posting, submitting or choosing a tool. Do not promise
"unlimited backup" without the beta and Telegram-terms caveats.

## First: honest positioning

Promote Tele2Drive-Rust as:

> A free, source-available, native Rust app that shows a private Telegram channel as a drive letter
> in Windows File Explorer. One portable exe, optional AES-256 encryption, humanized uploads, and
> account pool support. Beta software; not affiliated with Telegram; based on Tele2Drive/Xerife
> TeleDisco with credit to Xerife Tech.

Keep these points visible everywhere:

- **Beta.** Test with files you can afford to lose. Keep another copy of important files.
- **Unofficial.** Not affiliated with Telegram, Xerife Tech or dimzfrantic. Keep the credits to
  Xerife TeleDisco and dimzfrantic in the README, footer and release notes.
- **License.** The inherited license is free to use/share but not an OSI-approved open-source
  license (it forbids selling and distributing modified versions as the original). Describe the
  project as "free and source-available", not "open source" unless the license is changed. Some
  directories and awesome lists require an OSI license and may reject a listing; do not
  misrepresent it.
- **No "unlimited backup" claims.** Telegram has no total quota, but it is not a backup service,
  has file-size/part limits, and accounts can hit flood waits or bans. Say "no total quota" and
  "beta", not "unlimited forever".
- **No affiliation with Telegram.** Follow Telegram's API and brand terms; never imply Telegram
  endorses the app.

## Pre-launch checklist (free)

1. Create the public `Artleboss2/Tele2Drive-Rust` repository and push the standalone tree.
2. Add repository topics (up to 20): `telegram`, `telegram-drive`, `windows`, `rust`, `rclone`,
   `winfsp`, `webdav`, `cloud-storage`, `portable-app`, `desktop-app`, `fuse`, `encryption`.
3. Pin the repository on your GitHub profile.
4. Replace the README first screen with a **15–30 second muted autoplay GIF or a short video link**:
   drag a file onto `T:`, the file appears, theme/icon changes color. Use an invented demo account
   and synthetic files; blur personal data.
5. Upload a release with both fixed asset names:
   `Tele2Drive-Public-Portable.exe` and `Tele2Drive-Rust-Public.zip`, plus SHA-256 sums. Check the
   download table links on the repository page.
6. Enable GitHub Issues and Discussions (or a pinned FAQ issue) for bug reports. A "new version"
   issue template is useful.
7. Add a short `SECURITY.md` or security section in README: where to report a vulnerability
   privately, no secrets in issues/logs.
8. **Verify** free code signing eligibility before applying: SignPath Foundation (`signpath.org`)
   and Certum's open-source signing program (`certum.pl`). Such programs usually require an
   OSI-approved license and CI signing, so this custom license may not qualify. Do not promise a
   signed binary until signed. Publish SHA-256 hashes now.
9. Verify the license/attribution chain with the inherited `LICENCA.txt` before any paid or
   commercial-adjacent promotion. This is a legal review, not a marketing step.
10. Write the demo video script and record the demo (workflow below) before posting anywhere.

## Free promotion channels

### 1. GitHub and your existing fork

- **Standalone repo README + topics + releases** (highest return; free).
- **Fork README link:** add one line in `Artleboss2/Tele2Drive` linking to the new standalone
  repository, and say the Rust edition moved there. Keep the Electron fork untouched otherwise.
- **Upstream community-alternative link:** the maintainer explicitly suggested linking the Rust
  edition as a community alternative. Open one small, polite docs PR to `dimzfrantic/Tele2Drive`
  adding a "Community alternatives" section with your repo URL, after the new repo is public and
  has a release. Do not mix code changes into it.
- **GitHub Discussions / Releases** for updates and changelogs.

### 2. Package managers (high-value, free, moderated)

- **winget** (best single distribution target): PR to `github.com/microsoft/winget-pkgs` with a
  `Portable` manifest (publisher, version, license, SHA-256, description, PackageUrl, tags).
  Use `wingetcreate` (`github.com/microsoft/winget-create`). Must install silently and update
  cleanly. Read `CONTRIBUTING.md` and the Windows Package Manager docs first.
- **Scoop**: easiest is your own bucket (`scoop bucket add tele2drive <owner>/scoop-bucket`).
  Main/Extras acceptance is strict for a new app; start with your own bucket, then propose to
  `ScoopInstaller/Extras` later if criteria fit. Read the Scoop wiki for manifests and `autoupdate`.
- **Chocolatey Community Repository**: free account, nuspec + `chocolateyInstall.ps1` + checksums;
  volunteer moderation can take weeks. Check current terms and unsigned-package policy first.
- **UniGetUI** (`marticliment.com/unigetui`) automatically surfaces winget/Scoop/Chocolatey packages.

### 3. Software directories (free listings, moderated)

**Verify** each current submission page, eligibility rule and free-listing policy before
submitting. Submit only where the app fits and the license is described honestly. Expect days to
weeks and possible rejections. Never pay for "guaranteed features" and never buy reviews.

- **AlternativeTo** (`alternativeto.net`) — consumer discovery; add/claim the listing.
- **Softpedia** (`softpedia.com`) — free submission; they rescan/mirror the binary.
- **MajorGeeks** (`majorgeeks.com`) — free submission; moderated, no bundlers.
- **FossHub** (`fosshub.com`) — free hosting/listing for free software; verify eligibility.
- **SnapFiles** (`snapfiles.com`) and **LO4D** (`lo4d.com`) — free Windows software directories.
- **PortableFreeware** (`portablefreeware.com`) — strong fit for the single portable exe; strict
  portability rules, submission via forum. Read the rules first.
- **OpenAlternative** (`openalternative.co`) — open-source alternatives directory; may require an
  OSI license; check before submitting.
- **LibHunt** (`libhunt.com`) — auto-indexes GitHub repos; claim/edit the listing.
- **SourceForge** (`sourceforge.net`) — optional free mirror for releases; keep GitHub primary.
- **Slant** (`slant.co`) — community "best X" lists; add only if genuinely relevant.
- **Do not submit to random download portals** (Softonic, FileHorse, Uptodown, etc.). They may
  mirror old builds or bundle offers. Publish checksums and watch for copies.

### 4. Awesome lists and curated links (free PRs, strict rules)

Read the contribution guide before each PR; one well-formed PR per list, only if eligible:

- `rust-unofficial/awesome-rust` (Applications section)
- `Awesome-Windows/Awesome`
- `awesome-selfhosted/awesome-selfhosted` (likely rejected: Windows desktop app, custom license;
  check its criteria first)
- `awesome-telegram` (check whether the list is maintained and accepts clients)
- Any "awesome self-hosted / privacy / Windows tools" list that permits non-OSI source-available
  freeware; be honest about the license.

### 5. Developer and launch communities

- **Hacker News — Show HN** (`news.ycombinator.com/showhn.html` and `newsguidelines.html`): post
  `Show HN: Tele2Drive-Rust – mount Telegram as a Windows drive`. Free, high variance, no
  upvote requests. Post when the repo, release and demo work immediately. Put details and
  limitations in the first comment; answer technical questions honestly.
- **Product Hunt** (`producthunt.com/launch`): free launch, paid promotion optional and not
  required. **Verify** current launch rules at `producthunt.com/launch` and `producthunt.com/legal`.
  Rules forbid incentivized upvotes, upvote pods and fake accounts. Prepare a 60–90 s demo and a
  clear first comment. Expect modest results for a Windows utility; still useful for a backlink
  and badge.
- **Reddit** (check sitewide self-promotion rules at `reddit.com/wiki/selfpromotion` and each
  subreddit's rules page; message moderators first):
  - Receptive showcase subs: `r/SideProject`, `r/coolgithubprojects`, `r/opensource`,
    `r/rust` (show-and-tell, high quality bar), `r/selfhosted` (often confines promo to weekly
    threads), `r/DataHoarder` (read rules), `r/Windows`/`r/Windows11` (often restrict promo).
  - `r/Telegram` is usually hostile to third-party clients; do not post there.
  - Build real comment history before posting; low-karma link drops get filtered. Never ask for
    upvotes or use alt accounts.
- **DEV Community** (`dev.to`) and **Hashnode** (`hashnode.com`): free technical posts, with a
  canonical link to your blog/repo. Good topic: "How I mounted Telegram as a Windows drive letter
  with Rust, rclone and WinFsp". No link-only spam.
- **Indie Hackers** (`indiehackers.com`): free launch/retrospective posts with real numbers; pure
  link drops do poorly.
- **Lobsters** (`lobste.rs/about`): invite-only, strong anti-marketing culture; only if you
  already have an account and a genuinely technical write-up.

### 6. Social, video and chat

- **YouTube**: long-form demo + Shorts (`youtube.com`). Create a channel, link the repo, upload
  the 60–90 s demo and native vertical Shorts. No watermarks, no fake benchmarks.
- **TikTok / Instagram Reels**: post clean 9:16 vertical clips natively. Link-in-bio eligibility
  changes; verify current rules. Expect low conversion for a Windows desktop utility; treat it as
  repurposing, not the main channel.
- **Bluesky** (`bsky.app`), **Mastodon/Fosstodon** (`joinmastodon.org`, `fosstodon.org`), **X**
  (`x.com`): dev-log threads with 15–30 s clips, hashtags `#Rust #Windows #FOSS #Telegram
  #selfhosted #rclone #WinFsp`. X link posts have weak organic reach; mirror, don't rely on it.
- **Your own Telegram channel**: create an announcement channel for releases and link it from
  GitHub. Do not spam Telegram user groups; post only in groups whose admins allow promotion.
  Avoid modded-client channels and pay-to-post channels: they can redistribute your exe or damage
  your reputation.
- **Discord / forums**: Rust, Windows, self-hosting and rclone communities often have
  `#showcase` or showcase categories. Ask moderators first. The rclone forum
  (`forum.rclone.org`) and WinFsp project (`winfsp.dev`, `github.com/winfsp/winfsp`) are exact
  audiences because the app depends on them; politely ask about their project showcase/listing.

### 7. Press, newsletters and creators (free to pitch)

- **This Week in Rust** (`this-week-in-rust.org`) — free submission for Rust project updates;
  follow its current submission instructions.
- **TLDR** (`tldr.tech`) and **Hacker Newsletter** (`hackernewsletter.com`) — free submission
  forms; pick the relevant newsletter/topic.
- **Windows/FOSS tips sites**: ghacks.net, Neowin, Windows Central, XDA, BetaNews. Use their
  contact/tip form. Pitch with a 5-sentence factual email: what it is, who it is for, key
  difference (native Rust, one portable exe, open source-available), GitHub link, demo GIF, beta +
  license disclosure. No attachments; they can download from the release.
- **Small YouTube channels** (1k–50k subscribers) covering FOSS, Windows tips, Rust, self-hosting
  and rclone. Personalized short emails with a demo clip get far more replies than mass mail. Never
  pay for reviews or promise payment; never use fake accounts.
- **Newsletters/creators to avoid:** any "guaranteed coverage" or "100 directories" offer, paid
  review farms, upvote groups.

### 8. Free web presence and SEO

- GitHub Pages or Cloudflare Pages landing page (free) with a YouTube embed, screenshots, download
  button, honest FAQ and credits. Link to GitHub releases so checksums and version history stay in
  one place.
- Put the architecture and honest limits in the README and a blog post. Search-friendly topics:
  "Telegram as a drive", "mount Telegram as Windows drive", "Telegram drive letter with rclone and
  WinFsp", "native Rust WebView2 app".
- Never use another project's name as your app name; credit Xerife TeleDisco and Tele2Drive clearly.

## 4-week launch sequence (free)

**Week 0 — assets and repo**

- Push `Tele2Drive-Rust`, verify CI, upload release assets, add topics, pin repo.
- Record demo with a clean demo account; edit 60–90 s video + three 20–35 s vertical clips.
- Add telemetry-free download checksums; enable Issues/Discussions; test download links and
  SmartScreen behavior.
- Ask the Tele2Drive maintainer for one small README link PR as a community alternative (docs only).

**Week 1 — distribution compounding**

- Open the winget manifest PR (highest long-term value).
- Create a Scoop bucket and add the manifest; later propose Extras if criteria fit.
- Submit to Chocolatey if the current unsigned-package policy accepts it.
- Submit to AlternativeTo, Softpedia, MajorGeeks, PortableFreeware and LibHunt claim.

**Week 2 — developer launch**

- Publish a technical article (dev.to and/or your blog) about building the native Rust edition.
- Post Show HN on a Tuesday–Thursday morning US time; answer every technical comment.
- Post to r/SideProject, r/coolgithubprojects, r/opensource and relevant showcase threads;
  ask mods before posting in restricted subs.
- Send a short update to This Week in Rust.

**Week 3 — Product Hunt and repurposing**

- Launch on Product Hunt with the long demo + first comment; ask people to check it out, never to
  upvote.
- Post the three vertical clips natively on Shorts/Reels/TikTok; post dev-log threads on
  Bluesky/Mastodon/X.
- Pitch 10–20 small relevant YouTubers and 3–5 tips sites with personalized factual emails.

**Week 4 — follow-up and measure**

- Fix the top bug reports; release a small update and post a changelog.
- Thank and credit anyone who covered it; update README FAQ with new questions.
- Track downloads via GitHub release asset download counts, issues opened, star growth and referral
  sources. Double down on the channel with real replies; drop the rest.

## Free video workflow (professional look, no watermark)

### Recommended free stack

| Job | Free tool | Notes |
|---|---|---|
| Screen recording | **OBS Studio** (`obsproject.com`) | Record 1920×1080, 60 fps (or 30 for UI), constant frame rate, MKV, high quality; mic and desktop audio on separate tracks. Free, no watermark. |
| Quick clips | **ShareX** (`getsharex.com`) | Windows region capture, GIF export, quick UI shots. |
| Main editor | **DaVinci Resolve free** (`blackmagicdesign.com/products/davinciresolve`) | **Verify** current free-vs-Studio limits, no-watermark export and 4K cap on the official page; strong cutting, color, titles, Fairlight audio and subtitles; needs a decent GPU. |
| Backup editors | **Shotcut** (`shotcut.org`), **Kdenlive** (`kdenlive.org`) | GPL, no watermark, lighter hardware; use if Resolve runs poorly. |
| Motion graphics | **Blender VSE** (`blender.org`) | Only for animated callouts/3D if needed; output is yours. |
| Audio cleanup | **Audacity** (`audacityteam.org`) | Capture 2 s noise profile → Noise Reduction → 80 Hz high-pass → Loudness Normalization to −14 LUFS → compressor; export WAV. |
| Captions | **Whisper** (`github.com/openai/whisper`) + **Subtitle Edit** (`github.com/SubtitleEdit/subtitleedit`) | Run locally, fix product names, export `.srt`; burn into vertical clips. |
| Graphics | **GIMP** (`gimp.org`), **Inkscape** (`inkscape.org`), **Krita** (`krita.org`) | Thumbnails, arrows/callout badges, simple diagrams; no Pro upsell. |
| Encode/compress | **FFmpeg** (`ffmpeg.org`), **HandBrake** (`handbrake.fr`) | Batch conversion, constant frame rate, compression. |
| Hosting | YouTube (`youtube.com`), GitHub Pages / Cloudflare Pages | Free embedding; GitHub Pages/Cloudflare Pages for a landing page. **Verify** current free limits before depending on them. |

**Verify** the current free-tier limits, watermarks and license terms at every official URL above
before picking the stack or promising a delivery date.

### Music and sound effects (check each track's license)

- **YouTube Audio Library** (inside YouTube Studio): filter "attribution not required"; terms are
  YouTube-oriented, so don't assume use in ads/other platforms.
- **Pixabay** (`pixabay.com/service/license-summary`): free content license, commercial use OK,
  no attribution, do not redistribute the track itself. Verify current license text.
- **Free Music Archive** (`freemusicarchive.org`): per-track Creative Commons; check NC/attribution.
- **Incompetech** (`incompetech.com`): CC BY 4.0; credit required unless you pay.
- **Freesound** (`freesound.org`): per-sound CC0/CC BY; filter for CC0/CC BY.
- Keep a `licenses.txt` with title, author, license name/link, and source URL for every track.

### What to avoid

- Watermarked free tiers: most browser editors (FlexClip, VEED, Kapwing, Filmora free/trial, etc.)
  watermark exports. Frame-check an export before committing.
- CapCut's built-in asset library: music/SFX/effects may be licensed only inside CapCut/TikTok;
  don't assume use in YouTube or your site is allowed. Verify terms.
- Canva Pro elements/templates on the free plan: often watermarked/blocked on export.
- "Trending" TikTok sounds on a product video: muted or copyright-struck.
- "Royalty-free" tracks with no written license. No license file, no use.
- Auto-captions without editing: they will misspell Tele2Drive, Tele2Drive-Rust, WinFsp, rclone.
- 720p upscales, variable frame rate captures, or GIFs as the main demo. Use 1080p MP4.
- Leaking personal data: notifications, email addresses, phone numbers, API keys, real Telegram
  chats, other people's names. Use a fresh demo account and invented files.
- Cloning a real voice with AI or using undisclosed realistic AI footage; YouTube requires
  disclosure of realistic synthetic media. Don't.

### Recording settings

- **Long-form:** 1920×1080, 60 fps for motion / 30 fps for UI-only, CFR, H.264/MP4, 12–16 Mbps,
  AAC 192–320 kbps, 48 kHz.
- **Vertical:** 1080×1920, 30 fps, H.264/MP4, 10–14 Mbps, AAC 192 kbps, `yuv420p`.
- **Loudness:** target −14 LUFS integrated, true peak around −1 dBTP. Duck music to about −18 to
  −22 dB under voice.
- Confirm current platform limits before exporting; use `support.google.com/youtube/answer/1722171`
  for YouTube's current encoding guide.

### 60–90 second demo storyboard

Write the voiceover first (6 beats, about 150–180 spoken words):

1. **0–4 s — Hook.** File Explorer opens with a drive letter `T:`. "Telegram can be a drive letter
   in Windows File Explorer. Here is how it works."
2. **4–10 s — Reveal.** Show the app window, drive letter and a private Telegram channel side by
   side. Say it is a native Rust app, one small exe, not Electron.
3. **10–25 s — Action 1: copy.** Drag two or three medium files onto `T:`. Show Windows copy
   progress, then the files in the drive and the messages in Telegram. Show real behavior and
   speed; do not cut to imply fake speed.
4. **25–40 s — Action 2: theme.** Open Options → Appearance, pick green, click Save. Show title bar
   icon, taskbar icon and buttons turning green. This is a visual highlight; hold on it.
5. **40–55 s — Action 3: encryption.** Turn on encryption, upload a small file, show the scrambled
   file in Telegram and the normal file back in Explorer. Add a one-line honest warning: "Write
   your password down; if you forget it, nobody can open the files."
6. **55–70 s — Extra context.** Briefly show Sync (import from Telegram by reference, no extra
   space) and mention the optional account pool/helper bots in one sentence, no deep dive.
7. **70–80 s — Honest close.** "Free, source-available, beta. Windows 10/11. Link below. Test it
   with files you can afford to lose." End card: repo URL, logo, "Not affiliated with Telegram".

### Three short vertical clips (20–35 s)

Make each one a different moment, with burned-in captions and a 3-second hook title:

1. **Theme recolor:** "Change the color, even the taskbar icon changes." Show blue → green/purple
   with a close-up on the taskbar.
2. **Drag and drop:** "Drag a file to `T:`. It lands in a private Telegram channel." Show copy +
   Telegram message.
3. **Encryption:** "Encrypt files before Telegram sees them." Show password + scrambled message +
   open in Explorer.

Keep key text/captions in the middle safe area: leave the top ~10% and bottom ~20% clear for
platform UI. Export clean 1080×1920 from Resolve; don't download a watermarked clip from another
platform.

### Quality checklist before publishing

- Voiceover recorded in a quiet room, noise-reduced, normalized; no clipping.
- Every cut is tight; no long dead time; one clear idea per beat.
- 3–4 tasteful moves only (1.3–1.6× punch-in on clicks, a callout badge, lower-third, logo end
  card). Cursor visible and easy to follow.
- No PII, tokens, phone numbers or real chats visible. Fresh demo account.
- Captions proofread (Tele2Drive, WinFsp, rclone, API terms). Upload `.srt` to YouTube; burn in on
  verticals.
- Thumbnail 1280×720: one idea, 3–6 large words, high contrast, consistent branding. Vertical
  covers 1080×1920.
- Export one frame from the final video and check there is no watermark, no black frames and no
  wrong resolution.
- Have a license file for every music/SFX item.
- Disclose beta, license and lack of Telegram affiliation in the description and pinned comment.

## Verify before launch (live web lookup was unavailable)

- **Hacker News:** current Show HN and site guidelines (`news.ycombinator.com/showhn.html`, `news.ycombinator.com/newsguidelines.html`).
- **Product Hunt:** current launch flow, free launch rules and upvote policy (`producthunt.com/launch`, `producthunt.com/legal`).
- **Reddit:** sitewide self-promotion rules (`reddit.com/wiki/selfpromotion`) and each subreddit's current rules page.
- **SignPath / Certum:** whether this custom license qualifies for free code signing (`signpath.org`, `certum.pl`).
- **Package managers:** winget manifest requirements (`learn.microsoft.com/windows/package-manager/package/`), Scoop inclusion rules (`github.com/ScoopInstaller/Scoop/wiki`), Chocolatey Community Repository terms (`docs.chocolatey.org`).
- **Directories:** current submission pages and free-listing rules for AlternativeTo, Softpedia, MajorGeeks, FossHub, SnapFiles, LO4D, PortableFreeware, OpenAlternative and LibHunt.
- **Video tools:** DaVinci Resolve free-vs-Studio limits and no-watermark export; OBS current OS requirements; Canva free-plan watermark rules; Audacity privacy/telemetry status (`blackmagicdesign.com/products/davinciresolve`, `obsproject.com`, `canva.com/pricing`, `audacityteam.org`).
- **Platforms:** YouTube recommended encoding (`support.google.com/youtube/answer/1722171`), Shorts/Reels/TikTok length limits, and any free hosting caps.

## Metrics and follow-up

Use free GitHub release download counts, stars, issues, and referral stats from each platform.
Do not measure success by one viral day; a winget listing, a working README GIF and a clear demo
video keep bringing users for months. Reply to every real bug report and ship small releases.
