#!/bin/bash

set -Eeufo pipefail

export PATH="${HOME}/.local/bin:${PATH}"

mise upgrade
mise bootstrap packages upgrade --yes
mise x -- sheldon lock --update
mise skills sync -g
if mise x -- gh auth token >/dev/null; then
  mise x -- gh extension upgrade --all
fi
