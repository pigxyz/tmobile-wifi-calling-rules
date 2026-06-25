#!/usr/bin/env bash
set -euo pipefail

repo="${1:-mobile-edge-cache}"

if ! gh auth status >/dev/null 2>&1; then
  echo "GitHub CLI is not logged in. Run: gh auth login"
  exit 1
fi

owner="$(gh api user --jq '.login')"
remote_url="https://github.com/${owner}/${repo}.git"
raw_url="https://raw.githubusercontent.com/${owner}/${repo}/main/rule/Surge/MobileEdge/MobileEdge.list"

perl -0pi -e "s#https://raw\\.githubusercontent\\.com/OWNER/REPO/main/rules/tmobile-wifi-calling\\.yaml#${raw_url}#g; s#OWNER/REPO#${owner}/${repo}#g" README.md snippets/mihomo-rule-provider.yaml
perl -0pi -e "s#https://raw\\.githubusercontent\\.com/[^/]+/[^/]+/main/rules/tmobile-wifi-calling\\.yaml#${raw_url}#g; s#https://raw\\.githubusercontent\\.com/[^/]+/[^/]+/main/rule/Surge/TMobileWiFiCalling/TMobileWiFiCalling\\.list#${raw_url}#g; s#https://raw\\.githubusercontent\\.com/[^/]+/[^/]+/main/rule/Surge/MobileEdge/MobileEdge\\.list#${raw_url}#g" README.md snippets/mihomo-rule-provider.yaml

if ! gh repo view "${owner}/${repo}" >/dev/null 2>&1; then
  gh repo create "${owner}/${repo}" --public --source=. --remote=origin --description "Mobile edge routing rules"
else
  git remote remove origin >/dev/null 2>&1 || true
  git remote add origin "${remote_url}"
fi

git add README.md snippets/mihomo-rule-provider.yaml
if ! git diff --cached --quiet; then
  git commit -m "Use published GitHub raw URL"
fi

git push -u origin main

echo
echo "Published:"
echo "  repo: https://github.com/${owner}/${repo}"
echo "  raw:  ${raw_url}"
