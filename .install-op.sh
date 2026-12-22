#!/bin/bash

set -Eeufo pipefail

export PATH="${HOME}/.local/bin:/opt/homebrew/bin:${PATH}"

if ! type op >/dev/null 2>&1; then
  sudo -v
  mise bootstrap packages apply --yes brew-cask:1password brew-cask:1password-cli
fi

while [[ -z "$(op account list)" ]]; do
  open /Applications/1Password.app
  echo 'Turn on "Integrate with 1Password CLI" in 1Password > Settings > Developer and 1Password in System Settings > Files & Folders, then press Enter.' >&2
  read -r </dev/tty
done
