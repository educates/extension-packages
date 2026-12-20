#!/usr/bin/env bash

# Downloads the kagent release binary for each platform. The package
# script runs this with the package source as the working directory and
# its fetch helpers defined.

version=$(manifest_version)
release=https://github.com/kagent-dev/kagent/releases/download/v$version

download "$release/kagent-linux-amd64" \
  72f0a3554eab349298ea7214b6910767fcc9f94fcf9450168bd02697cf7ec036 \
  "$DOWNLOADS/kagent-linux-amd64"
install_file "$DOWNLOADS/kagent-linux-amd64" linux-amd64/bin/kagent 0755

download "$release/kagent-linux-arm64" \
  a509191fa43f3ddf7f3174829f4af7be2206685bb1594e20267e3b4f5f5dcec6 \
  "$DOWNLOADS/kagent-linux-arm64"
install_file "$DOWNLOADS/kagent-linux-arm64" linux-arm64/bin/kagent 0755
