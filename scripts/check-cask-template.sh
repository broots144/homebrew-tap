#!/usr/bin/env bash
# Every cask must be exactly what its release process generates (D-005, D-007):
# a committed template of its own with only the version and sha256 filled in.
# Anything else (another URL, an extra stanza, a postflight hook, a cask this
# tap does not expect) fails, so the `tests` workflow and its alert job catch a
# hand-crafted cask pushed with a deploy key.
# Usage: scripts/check-cask-template.sh [cask] [template-dir]
# Without a cask (or with ""), every file in Casks/ is checked, and each must
# be named after its token.
set -euo pipefail
shopt -s nullglob
tmpl_dir=${2:-tests/fixtures}

release_url() { # the one download URL a cask token may use; empty for any other token
  case "$1" in
    claudeglance) echo 'https://github.com/workshop144/claudeglance/releases/download/v#{version}/ClaudeGlance.dmg' ;;
    mailbell) echo 'https://github.com/workshop144/mailbell-dist/releases/download/v#{version}/Mailbell-#{version}-arm64.dmg' ;;
  esac
}
token_of() { sed -nE '1s/^cask "([a-z][a-z0-9-]*)" do$/\1/p' "$1"; }

check_cask() {
  local cask=$1 token url normalised t
  [ -f "$cask" ] || { echo "cask-template: no cask at $cask"; return 1; }

  # Code-running stanzas and shell-outs are never part of a template. Checked
  # separately so the failure names the reason, not only a diff.
  if grep -nE '(^|[^[:alnum:]_])(preflight|postflight|uninstall_preflight|uninstall_postflight|installer|system|system_command|exec|eval|spawn|IO\.popen|Open3|Kernel|`|%x)' "$cask"; then
    echo "cask-template: $cask contains a code-running stanza or shell-out"; return 1
  fi

  token=$(token_of "$cask")
  url=$(release_url "$token")
  [ -n "$url" ] || { echo "cask-template: $cask is not a cask this tap expects"; return 1; }
  grep -qxF -- "  url \"$url\"" "$cask" || { echo "cask-template: $cask url is not exactly the workshop144 release URL"; return 1; }

  # Fill-ins must match the release process's own validation (tag rule, 64-hex sha).
  normalised=$(sed -E \
    -e 's/^  version "[0-9]+(\.[0-9]+){1,3}"$/  version "@VERSION@"/' \
    -e 's/^  sha256 "[0-9a-f]{64}"$/  sha256 "@SHA256@"/' "$cask")
  # Only the token's own templates count: <token>.rb.tmpl or <token>.<variant>.rb.tmpl.
  for t in "$tmpl_dir/$token.rb.tmpl" "$tmpl_dir/$token".*.rb.tmpl; do
    [ -f "$t" ] || continue
    if [ "$normalised" = "$(cat "$t")" ]; then echo "cask-template: $cask matches $(basename "$t")"; return 0; fi
  done
  echo "cask-template: $cask matches no template in $tmpl_dir. Diff against the closest:"
  for t in "$tmpl_dir/$token.rb.tmpl" "$tmpl_dir/$token".*.rb.tmpl; do
    [ -f "$t" ] || continue
    diff <(printf '%s\n' "$normalised") "$t" || true
    break
  done
  return 1
}

if [ -n "${1:-}" ]; then check_cask "$1"; exit; fi

casks=(Casks/*.rb)
[ ${#casks[@]} -gt 0 ] || { echo "cask-template: no casks in Casks"; exit 1; }
bad=0
for f in "${casks[@]}"; do
  if [ "$(token_of "$f")" != "$(basename "$f" .rb)" ]; then
    echo "cask-template: $f is not named after its token"; bad=1; continue
  fi
  check_cask "$f" || bad=1
done
exit $bad
