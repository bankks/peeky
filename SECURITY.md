# Security Policy

## Privacy Guarantees

Peeky is designed to be a completely private, local tool.

- **No network connections** — Peeky makes zero outbound connections. No analytics, no telemetry, no update checks, no external requests of any kind. All assets (CSS, syntax highlighting library) are bundled inside the app.
- **No data collection** — Peeky does not collect, store, or transmit any information about your files, usage patterns, or system.
- **Read-only file access** — Peeky reads `.md` files to render them. It does not write to, modify, or cache your files in any persistent way.
- **File handles released** — All file handles are released when the Quick Look preview closes.

You can verify all of the above by reading the source code.

## Reporting a Vulnerability

If you discover a security vulnerability in Peeky — for example, a specially crafted `.md` file that could cause a crash, arbitrary code execution, or access to files outside the previewed file's directory — please report it privately.

**Do not open a public GitHub Issue for security vulnerabilities.**

Instead, use [GitHub's private Security Advisory feature](https://github.com/OWNER/peeky/security/advisories/new) to report it confidentially.

Please include:
- A description of the vulnerability
- Steps to reproduce
- A sample `.md` file that triggers the issue (if applicable)
- Your assessment of severity and impact

I will acknowledge your report within 72 hours and work to release a patch as quickly as possible. You will be credited in the release notes unless you prefer to remain anonymous.

## Supported Versions

Only the latest release is actively maintained. Security fixes are released as patch versions (e.g., `1.0.0` → `1.0.1`).
