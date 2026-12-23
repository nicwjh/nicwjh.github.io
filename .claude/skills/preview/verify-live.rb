#!/usr/bin/env ruby
# Post-push verification for nicwong.com.
# Usage: ruby .claude/skills/preview/verify-live.rb /blog/ /posts/2026/12/slug/ "Text to find"
# Arguments starting with "/" are pages to fetch; any other argument is text
# that is looked for in each fetched page.
# Waits for the GitHub Pages run on the current HEAD commit, then fetches the pages.
# Exits 1 if the run did not succeed or a page is not 200.
require "json"
require "net/http"
require "uri"

REPO = "nicwjh/nicwjh.github.io"
SITE = "https://nicwong.com"

paths, texts = ARGV.partition { |a| a.start_with?("/") }
paths = ["/"] if paths.empty?
sha = `git rev-parse HEAD`.strip
ok = true

def get(url)
  Net::HTTP.get_response(URI(url))
end

# 1. GitHub Actions run for HEAD (wait up to about 5 minutes).
run = nil
20.times do
  body = get("https://api.github.com/repos/#{REPO}/actions/runs?head_sha=#{sha}").body
  run = (JSON.parse(body)["workflow_runs"] || []).find { |r| r["name"] == "pages build and deployment" }
  break if run && run["status"] == "completed"
  sleep 15
end
if run
  puts "Actions: #{run['name']} | #{sha[0, 7]} | #{run['status']} | #{run['conclusion']}"
  ok = false unless run["conclusion"] == "success"
else
  puts "Actions: no run found for #{sha[0, 7]} (is the commit pushed?)"
  ok = false
end

# 2. Fetch the affected pages (cache-busted).
paths.each do |path|
  res = get("#{SITE}#{path}?t=#{Time.now.to_i}")
  puts "#{res.code} #{SITE}#{path}"
  ok = false unless res.code == "200"
  html = res.body.to_s.force_encoding("UTF-8")
  texts.each { |t| puts "  #{html.include?(t) ? 'found  ' : 'MISSING'} #{t.inspect}" }
end

exit 1 unless ok
