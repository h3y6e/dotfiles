#!/bin/bash

set -Eeufo pipefail

export PATH="${HOME}/.local/bin:/opt/homebrew/bin:${PATH}"

if ! type op >/dev/null 2>&1; then
  sudo -v
  mise bootstrap packages apply --yes brew-cask:1password brew-cask:1password-cli
fi

while [[ -z "$(op account list)" ]]; do
  open /Applications/1Password.app
  cat >&2 <<'EOF'
1. Sign in to 1Password and turn on Settings > Developer > Integrate with 1Password CLI.
2. Allow this terminal to access 1Password data in System Settings > Privacy & Security > Files & Folders.
Then press Enter.
EOF
  read -r </dev/tty
done
