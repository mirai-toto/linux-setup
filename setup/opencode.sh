#!/bin/bash
set -e

for plugin in opencode-skills-tui github:mirai-toto/opencode-gitlab-pipelines github:mirai-toto/opencode-memos; do
  opencode plugin add "$plugin"
done
