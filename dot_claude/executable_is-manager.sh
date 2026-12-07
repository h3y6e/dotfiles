#!/bin/sh
set -eu
cd "${1:-.}"
[ "$(git config core.bare)" = true ]
[ "$(git rev-parse --is-inside-work-tree)" = true ]
[ "$(git symbolic-ref -q HEAD)" = "$(git -C "$(git rev-parse --git-common-dir)" symbolic-ref HEAD)" ]
