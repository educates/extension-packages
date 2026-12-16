#!/bin/sh

# Copies the package's config.yaml to ~/.config/goose/config.yaml, unless
# the session already has one. Without a configuration file, goose run with
# no command starts its first-time setup, which asks whether to share usage
# data even when GOOSE_TELEMETRY_ENABLED is set. Running it again leaves the
# file as it is, with whatever goose configure saved there.

set -e

PACKAGE_DIR=$(cd "$(dirname "$0")/.." && pwd)

CONFIG=$HOME/.config/goose/config.yaml

if [ ! -e "$CONFIG" ]; then
  mkdir -p "$(dirname "$CONFIG")"
  cp "$PACKAGE_DIR/config.yaml" "$CONFIG"
  chmod 0600 "$CONFIG"
fi
