#!/usr/bin/env sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
site_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
pages_dir=$(CDPATH= cd -- "$site_dir/../jakegibs617.github.io" && pwd)

cd "$site_dir"
hugo --cleanDestinationDir --ignoreCache --destination "$pages_dir"
