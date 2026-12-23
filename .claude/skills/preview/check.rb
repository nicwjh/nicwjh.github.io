#!/usr/bin/env ruby
# Pre-push checks for nicwong.com. Stands in for a local Jekyll build.
# Usage: ruby .claude/skills/preview/check.rb
# Exits 1 if any check fails.
require "yaml"

CONTENT = Dir["_{pages,posts,publications,teaching,talks}/*"] + ["_data/navigation.yml"]
problems = []

# 1. _config.yml, _data/*.yml, and all front matter must parse as YAML.
yaml_files = (["_config.yml"] + Dir["_data/*.yml"] + CONTENT).uniq
yaml_files.each do |f|
  src = File.read(f)
  yaml = f.end_with?(".yml") ? src : src[/\A---\s*\n(.*?)\n---\s*$/m, 1]
  next unless yaml
  begin
    YAML.load(yaml)
  rescue StandardError => e
    problems << "YAML error in #{f}: #{e.message}"
  end
end

# 2. No em dashes, 3. no leftover template text, in site copy.
CONTENT.each do |f|
  File.foreach(f).with_index(1) do |line, n|
    problems << "Em dash at #{f}:#{n}" if line.include?("\u2014")
    problems << "Template text at #{f}:#{n}" if line =~ /Your Name|academicpages|example\.org/
  end
end

# 4. Every /files/... link must point to a file that exists in files/.
CONTENT.each do |f|
  File.read(f).scan(%r{/files/[\w.\-/]+}).uniq.each do |link|
    problems << "Missing file for link #{link} in #{f}" unless File.exist?(link.sub(%r{\A/}, ""))
  end
end

puts "#{yaml_files.size} YAML sources and #{CONTENT.size} content files checked"
if problems.empty?
  puts "All checks passed"
else
  puts problems
  exit 1
end
