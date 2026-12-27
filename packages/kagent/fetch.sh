#!/usr/bin/env bash

# Downloads the kagent release binary for each platform. The package
# script runs this with the package source as the working directory and
# its fetch helpers defined.

version=$(manifest_version)
release=https://github.com/kagent-dev/kagent/releases/download/v$version

download "$release/kagent-linux-amd64" \
  62390a7f92d5bcb7ac4f803dfe2fa71753a27879702845c1b37b09757d7e5829 \
  "$DOWNLOADS/kagent-linux-amd64"
install_file "$DOWNLOADS/kagent-linux-amd64" linux-amd64/bin/kagent 0755

download "$release/kagent-linux-arm64" \
  b79e22070963a4d802422e72c3cac191682e389ab446a5582d3906e626cb7415 \
  "$DOWNLOADS/kagent-linux-arm64"
install_file "$DOWNLOADS/kagent-linux-arm64" linux-arm64/bin/kagent 0755
