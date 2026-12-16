#!/usr/bin/env bash

# Extracts goose from the goose release archive for each platform, the
# standard glibc build rather than the Vulkan or musl one. The package
# script runs this with the package source as the working directory and its
# fetch helpers defined.

version=$(manifest_version)
release=https://github.com/aaif-goose/goose/releases/download/v$version

download "$release/goose-x86_64-unknown-linux-gnu.tar.gz" \
  8d193e48ebb5deb9fe8f1f151b49127d04c7cfa8d174beb9084ab0c7e7f0842e \
  "$DOWNLOADS/goose-x86_64.tar.gz"
extract_tar "$DOWNLOADS/goose-x86_64.tar.gz" ./goose \
  linux-amd64/bin/goose 0755

download "$release/goose-aarch64-unknown-linux-gnu.tar.gz" \
  7b86555205552bd91c17d5e27c57adff5b4202b88194a177500ab57c5d363958 \
  "$DOWNLOADS/goose-aarch64.tar.gz"
extract_tar "$DOWNLOADS/goose-aarch64.tar.gz" ./goose \
  linux-arm64/bin/goose 0755
