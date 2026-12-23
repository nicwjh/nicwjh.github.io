---
name: preview
description: Check nicwong.com before pushing (YAML, em dashes, leftover template text, file links) and verify the live site after pushing. Local Jekyll builds are not available on this machine.
---

Local Jekyll builds are not available on this machine (system Ruby 2.6, no Homebrew or Docker). Do not run `bundle install` or `bundle exec jekyll build`. If Ruby 3.x is ever installed, `bundle exec jekyll serve` works for a local preview.

Run both commands from the repo root, exactly as written (no `cd` prefix), so they match the allowlist in `.claude/settings.json`.

Before pushing:

1. Run `ruby .claude/skills/preview/check.rb`. It parses `_config.yml`, `_data/*.yml`, and all front matter as YAML, and checks site copy for em dashes, leftover template text, and `/files/...` links that do not exist in `files/`. Report any failure with the file and fix it.
2. Summarize what changed since the last commit (`git status`, `git diff --stat`) and whether it is ready to push.

After pushing:

3. Run `ruby .claude/skills/preview/verify-live.rb <path> [<path> ...] ["<text>" ...]`, for example `ruby .claude/skills/preview/verify-live.rb /blog/ "Post title"`. It waits for the "pages build and deployment" GitHub Actions run on the pushed commit, then fetches each path on `https://nicwong.com` and reports its status and whether each text appears.
4. If the run failed, the old site stays up: report the failure and fix it. If a page is not 200 or the expected text is missing, say so.
