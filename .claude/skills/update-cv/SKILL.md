---
name: update-cv
description: Replace the CV PDF on nicwong.com with a new version.
---

1. Ask for the new CV PDF if it was not provided.
2. Copy it to `files/cv.pdf`, overwriting the old one (keep the filename so existing links keep working).
3. If the user wants the CV shown inline, uncomment the `<object>` embed in `_pages/cv.md`.
4. Do not build locally (not available on this machine). Run `ruby .claude/skills/preview/check.rb` to parse the front matter and check for em dashes, and fix anything it reports.
5. Commit (`Update CV`) and push after the user confirms.
6. After pushing, run `ruby .claude/skills/preview/verify-live.rb /cv/ /files/cv.pdf` to confirm the GitHub Actions run passed and both the CV page and the PDF return 200.
