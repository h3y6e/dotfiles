#!/bin/bash

set -Eeufo pipefail

export PATH="${HOME}/.local/bin:${PATH}"

extensions=(
  github/gh-actions-lock
  github/gh-pr-artifact
  github/gh-stack
)

for ext in "${extensions[@]}"; do
  mise x -- gh extension install "$ext" --force
done

comm -13 <(printf '%s\n' "${extensions[@]}" | sort) <(mise x -- gh extension list | cut -f2 | sed '/^$/d' | sort) |
  while read -r ext; do mise x -- gh extension remove "${ext##*/}"; done
