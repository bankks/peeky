# Peeky

<!-- DEMO GIF — replace this placeholder with the actual demo before launch -->
<!-- ![Peeky demo: pressing Space on a .md file shows beautiful rendered Markdown](docs/assets/demo.gif) -->

> **Press Space. See beautiful Markdown.**

![macOS 12+](https://img.shields.io/badge/macOS-12%2B-blue)
![License MIT](https://img.shields.io/badge/license-MIT-green)
![Version](https://img.shields.io/github/v/release/bankks/peeky?label=version)

---

## What is Peeky?

Peeky is a macOS Quick Look extension that renders `.md` files beautifully when you press Space in Finder. Instead of seeing raw text filled with `##` and `**` symbols, you see formatted Markdown — headings, code blocks, tables, everything.

Install once. Works everywhere in Finder. No app to open.

---

## Features

- **CommonMark + GitHub Flavored Markdown** — headings, bold, italic, blockquotes, task lists, strikethrough
- **Tables** — pipe tables with proper borders and alignment
- **Code blocks with syntax highlighting** — Swift, Python, JavaScript, TypeScript, Bash, JSON, YAML, and more
- **Images** — relative image paths render from the same directory as the `.md` file
- **Dark mode** — automatically follows your system appearance
- **Zero configuration** — works out of the box with sensible defaults
- **Zero telemetry** — no data collection, no network connections, ever
- **Open source** — MIT licensed; read every line of code

---

## Installation

> **Not notarized yet.** Peeky is currently distributed ad-hoc signed, without
> an Apple Developer Program membership (that costs $99/yr). This means macOS
> Gatekeeper will flag the app as being from an "unidentified developer" the
> first time you open it. That's expected — follow Step 2 below to bypass it.
> This is a one-time step per download.

### Step 1: Download & unzip

[**Download Peeky.zip →**](https://github.com/bankks/peeky/releases/latest)

Unzip it and drag `Peeky.app` to your Applications folder.

### Step 2: Open it past Gatekeeper (first launch only)

Double-clicking will show *"Peeky can't be opened because Apple cannot check
it for malicious software."* This is normal for ad-hoc signed apps — do this
instead:

1. **Right-click (or Control-click) `Peeky.app`** in Applications → **Open**.
2. A dialog appears with an **Open** button this time (instead of just
   "Move to Trash") — click it.

If you don't see that option, go to **System Settings → Privacy & Security**,
scroll down, and click **Open Anyway** next to the Peeky warning, then confirm.

### Step 3: Enable in System Settings

Launch Peeky. It will guide you to:

**System Settings → Privacy & Security → Extensions → Quick Look → check "Peeky"**

### Step 4: Press Space

Open Finder, navigate to any `.md` file, and press Space.

---

## Why Peeky?

The obvious solution was **QLMarkdown** — a great tool that powered Markdown Quick Look for years. But it was deprecated from Homebrew in 2024 and is now effectively uninstallable for most people.

**PreviewMarkdown** exists and works, but the render quality doesn't match what developers expect in 2025.

Peeky fills the gap: easy DMG installation, excellent rendering, actively maintained on modern macOS.

---

## Supported Markdown

| Element | Supported |
|---|---|
| Headings (H1–H6) | ✅ |
| Bold / Italic | ✅ |
| Code blocks + syntax highlighting | ✅ |
| Inline code | ✅ |
| Tables (GFM) | ✅ |
| Task lists | ✅ |
| Strikethrough | ✅ |
| Blockquotes | ✅ |
| Images (relative paths) | ✅ |
| Horizontal rules | ✅ |
| Ordered / unordered lists | ✅ |
| Nested lists (up to 3 levels) | ✅ |
| Links (styled, not clickable) | ✅ |
| Math / LaTeX | ❌ (planned for V2) |
| Mermaid diagrams | ❌ (planned for V1) |
| `.mdx` files | ❌ (planned for V2) |

---

## Roadmap

**MVP (current):** Core rendering, syntax highlighting, tables, images, dark mode.
**V1 (next):** Mermaid diagrams, `.markdown` extension, themes.
**V2 (later):** `.mdx`, math rendering, TOC sidebar.

---

## Requirements

- macOS 12 Monterey or later
- Apple Silicon or Intel

---

## Contributing

Contributions are welcome. Please read [`CONTRIBUTING.md`](CONTRIBUTING.md) before opening a PR.

To report a bug, use the [bug report template](.github/ISSUE_TEMPLATE/bug_report.yml).
To request a feature, check [Discussions → Ideas](../../discussions/categories/ideas) first.
For rendering issues, use the [rendering issue template](.github/ISSUE_TEMPLATE/rendering_issue.yml).

---

## License

MIT — see [`LICENSE`](LICENSE).
