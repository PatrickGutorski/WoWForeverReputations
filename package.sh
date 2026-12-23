#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p dist
git archive --format=zip -o dist/WoWForeverReputations.zip HEAD WoWForeverReputations/
