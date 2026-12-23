---
name: preview
description: Check nicwong.com before pushing (YAML, em dashes, leftover template text, file links) and verify the live site after pushing. Local Jekyll builds are not available on this machine.
---

Local Jekyll builds are not available on this machine (system Ruby 2.6, no Homebrew or Docker). Do not run `bundle install` or `bundle exec jekyll build`. If Ruby 3.x is ever installed, `bundle exec jekyll serve` works for a local preview.

Before pushing:

1. Validate `_config.yml`, `_data/*.yml`, and all front matter by parsing them. Report any failure with the file and fix it:

   ```sh
   ruby -ryaml -e 'files = Dir["_config.yml", "_data/*.yml", "_{pages,posts,publications,teaching,talks}/*"]; bad = 0; files.each { |f| s = File.read(f); y = f.end_with?(".yml") ? s : s[/\A---\s*\n(.*?)\n---\s*$/m, 1]; next unless y; begin; YAML.load(y); rescue => e; bad += 1; puts "FAIL #{f}: #{e.message}"; end }; puts "#{files.size} files checked, #{bad} failed"'
   ```

2. Check for em dashes in site copy: `grep -rn "—" _pages _posts _publications _teaching _talks _data/navigation.yml`. There should be no matches.
3. Check for leftover template text: `grep -rIln "Your Name\|academicpages\|example.org" _pages _posts _publications _teaching _talks _data/navigation.yml`. There should be no matches.
4. Check that every `/files/...` link in the changed files points to a file that exists in `files/`.
5. Summarize what changed since the last commit (`git status`, `git diff --stat`) and whether it is ready to push.

After pushing:

6. Check that the GitHub Actions run for the pushed commit passed (`gh` is not installed, so use the public API):

   ```sh
   curl -s "https://api.github.com/repos/nicwjh/nicwjh.github.io/actions/runs?branch=main&per_page=4" | ruby -rjson -e 'JSON.parse(STDIN.read)["workflow_runs"].each { |r| puts [r["name"], r["head_sha"][0, 7], r["status"], r["conclusion"]].join(" | ") }'
   ```

   Wait for "pages build and deployment" on the new commit to show `completed | success`. If it failed, the old site stays up: report the failure and fix it.
7. Fetch each affected page on `https://nicwong.com` with `curl` and confirm it returns 200 and contains the change.
