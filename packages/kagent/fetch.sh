#!/usr/bin/env bash

# Downloads the kagent release binary for each platform. The package
# script runs this with the package source as the working directory and
# its fetch helpers defined.

version=$(manifest_version)
release=https://github.com/kagent-dev/kagent/releases/download/v$version

download "$release/kagent-linux-amd64" \
  48f647fbb50fe478a8eebf8ad3fb8d16af3f432480e08906144e013c24ae8c2b \
  "$DOWNLOADS/kagent-linux-amd64"
install_file "$DOWNLOADS/kagent-linux-amd64" linux-amd64/bin/kagent 0755

download "$release/kagent-linux-arm64" \
  22c85a900d37a4bfb9657ac6517a81d8dd157bb4ce5457ce00cf84b605161af4 \
  "$DOWNLOADS/kagent-linux-arm64"
install_file "$DOWNLOADS/kagent-linux-arm64" linux-arm64/bin/kagent 0755
