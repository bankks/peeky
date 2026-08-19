# Contributing to Peeky

Thank you for your interest in contributing. Peeky is a small, focused tool — contributions that improve the core experience are warmly welcomed.

---

## Before You Start

- **Check existing issues and Discussions** before opening a new one. Your question or idea may already have an answer.
- **For feature requests**, post in [Discussions → Ideas](../../discussions/categories/ideas) first. This lets the community vote and gives the maintainer context before you write code.
- **For bug reports**, use the [bug report template](.github/ISSUE_TEMPLATE/bug_report.yml).
- **For small, obvious fixes** (typos, clear rendering bugs with known solutions), you can open a PR directly.

---

## Development Setup

### Prerequisites

- macOS 12 or later
- Xcode 15 or later
- An Apple Developer account (required for testing the Quick Look extension; a free account works for local development)

### Getting Started

```bash
git clone https://github.com/bankks/peeky.git
cd peeky
open Peeky.xcodeproj
```

Select the `Peeky` scheme and build with **⌘B**. The extension is bundled inside the app — run it once to install, then enable in System Settings → Privacy & Security → Extensions → Quick Look.

For active development, you may need to restart Quick Look's caching daemon after changes:

```bash
qlmanage -r
qlmanage -r cache
```

---

## Branching

- `main` is always releasable. Don't push directly to `main`.
- Feature branches: `feature/description-of-feature`
- Bug fix branches: `fix/issue-number-description`
- Documentation: `docs/what-was-changed`

---

## Making Changes

1. Fork the repository and create a branch from `main`
2. Make your changes
3. Test manually (see Testing section below)
4. Open a PR using the [pull request template](.github/PULL_REQUEST_TEMPLATE.md)

---

## Testing

There is no automated test suite yet (contributions welcome). All testing is manual.

**Minimum test checklist before opening a PR:**

- [ ] Test with a `.md` file containing: headings, bold/italic, a fenced code block, a table, an image, and a blockquote
- [ ] Test in **light mode**
- [ ] Test in **dark mode**
- [ ] Confirm file handles are released after closing Quick Look:
  ```bash
  lsof | grep -i peeky
  # Should show no open file handles after the Quick Look panel is closed
  ```
- [ ] Test on macOS Sonoma or Sequoia if possible

---

## Code Style

Peeky uses [`swift-format`](https://github.com/apple/swift-format) for Swift code formatting.

```bash
# Format all Swift files
swift-format format -i -r .
```

The configuration is in `.swift-format` at the repository root.

---

## Commit Messages

Use [Conventional Commits](https://www.conventionalcommits.org/):

```
feat: add syntax highlighting for Rust
fix: correct table border rendering in dark mode
docs: update installation instructions
chore: bump Highlight.js to 11.9.0
```

---

## Pull Request Process

1. Fill out the PR template completely
2. Link to the issue being fixed (`Closes #NNN`)
3. Include screenshots for any UI or rendering changes
4. A maintainer will review within a few days
5. Merged PRs are credited in the `CHANGELOG.md`

---

## Code of Conduct

Be kind. Be constructive. Assume good intent. Disagreements about technical decisions should be resolved with reasoning, not volume.

---

## Questions?

Ask in [GitHub Discussions → Q&A](../../discussions/categories/q-a). Issues are for bugs and feature requests — not questions.
