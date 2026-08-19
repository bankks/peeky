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
- Notarized DMG distribution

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
