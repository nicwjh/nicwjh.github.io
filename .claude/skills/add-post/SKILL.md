---
name: add-post
description: Draft and add a blog post to the Blog tab of nicwong.com.
---

1. Get the topic, title, and any draft text or notes from the user.
2. Create `_posts/YYYY-MM-DD-slug.md` (today's date unless told otherwise):

   ```yaml
   ---
   title: "<Title>"
   date: YYYY-MM-DD
   permalink: /posts/YYYY/MM/slug/
   tags:
     - <tag>
   ---
   ```

3. Write in Nick's voice: direct, concise, no em dashes. Math can use `$...$` (MathJax is enabled). Images go in `images/` and are referenced as `/images/<file>`.
4. Do not build locally (not available on this machine). Run `ruby .claude/skills/preview/check.rb` to parse the front matter and check for em dashes, and fix anything it reports.
5. Show the draft and wait for approval before committing and pushing.
6. After pushing, run `ruby .claude/skills/preview/verify-live.rb /blog/ <permalink> "<Title>"` to confirm the GitHub Actions run passed and the post is live.
