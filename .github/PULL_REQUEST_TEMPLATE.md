## What does this PR do?

<!-- A brief description of the change. What problem does it solve? -->

## Related issue

Closes #<!-- issue number -->

## Type of change

- [ ] Bug fix (non-breaking change that fixes an issue)
- [ ] New feature (non-breaking change that adds functionality)
- [ ] Breaking change (fix or feature that would cause existing behavior to change)
- [ ] Documentation or chore (no production code change)

## Testing done

- [ ] Tested on macOS **[version]** — Apple Silicon / Intel
- [ ] Tested with a variety of `.md` files (headings, code blocks, tables, images)
- [ ] Tested in **light mode** and **dark mode**
- [ ] Tested that file handles are released after the preview closes (`lsof | grep -i peeky` shows no open handles after closing Quick Look)
- [ ] No new network entitlements added to `.entitlements` files

## Screenshots (if UI or rendering changes)

<!-- Drag screenshots here. Before/after pairs are ideal. -->

## Checklist

- [ ] Code follows the project's Swift formatting style (`swift-format`)
- [ ] Commit messages follow conventional commits format (`feat:`, `fix:`, `docs:`, `chore:`)
- [ ] CHANGELOG updated under `[Unreleased]` (for non-trivial changes)
- [ ] Binary size impact considered — no large new assets or dependencies added without discussion
