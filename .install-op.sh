#!/bin/bash

set -Eeufo pipefail

export PATH="${HOME}/.local/bin:/opt/homebrew/bin:${PATH}"

if ! type op >/dev/null 2>&1; then
  sudo -v
  mise bootstrap packages apply --yes brew-cask:1password brew-cask:1password-cli
fi
