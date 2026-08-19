# Changelog

All notable changes to Peeky are documented here.

Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

### Added
- Quick Look extension for `.md` files
- CommonMark rendering via cmark-gfm
- GitHub Flavored Markdown: tables, strikethrough, task lists
- Fenced code blocks with syntax highlighting (Highlight.js, 20+ languages)
- Inline code styling
- Blockquote rendering with left border accent
- Image rendering for relative paths (base64-encoded at render time)
- Automatic light/dark mode switching via CSS `prefers-color-scheme`
- Max-width constrained layout (720px) for comfortable reading
- Graceful error states for encoding failures and binary files
- First-run onboarding UI in the container app
- "Open System Settings" deep link to Quick Look extensions panel
- Setup state detection (shows "You're all set" after extension is enabled)
- Ad-hoc signed `.zip` distribution (`scripts/build-dist.sh`) — no Apple
  Developer Program membership required; not notarized yet, see README for
  the one-time Gatekeeper bypass step this implies

### Fixed
Three independent, stacked bugs had to be found and fixed before the preview
would render at all — each one masked the next:
- **Wrong UTI declared for `.md` files.** The extension declared
  `public.markdown`, but macOS actually resolves `.md` to
  `net.daringfireball.markdown`. Fixed by declaring the correct UTI via
  `UTImportedTypeDeclarations` in both the container app's and the
  extension's `Info.plist` — LaunchServices doesn't reliably trust a
  declaration that only lives in the nested `.appex`.
- **`QLPreviewReply(dataOfContentType: .html)` hung indefinitely.** Handing
  HTML to the generic Quick Look API and letting Apple host it caused an
  infinite spinner, reproduced identically on both Apple Silicon and Intel.
  Fixed by taking direct control of a `WKWebView` in the extension instead
  (`PreviewViewController`).
- **Sandbox silently blocked WebKit**, even with an owned `WKWebView` and
  zero real network activity. WebKit's out-of-process WebContent helper
  needs `com.apple.security.network.client` just to complete its internal
  XPC handshake, even for fully local/offline content — a known Apple/WebKit
  platform quirk (FB6993802 / webkit.org bug 219632). Fixed by adding that
  entitlement to the extension.

Validated end-to-end, visually, on 2 Macs (Apple Silicon macOS 26.6.2 and
Intel macOS 12.7.6).

---

<!-- Example format for a release entry:

## [1.0.1] - 2025-XX-XX

### Fixed
- Resolved blank preview panel on macOS 14.5 (#42)
- Corrected table column alignment for right-aligned columns (#38)

## [1.0.0] - 2025-XX-XX

### Added
- Initial release

-->

[Unreleased]: https://github.com/bankks/peeky/compare/HEAD...main
