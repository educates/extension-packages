#!/usr/bin/env bash

# Extracts helm from the Helm release archive for each platform, which
# get.helm.sh serves. Each archive holds helm under a directory named after
# the platform. The package script runs this with the package source as the
# working directory and its fetch helpers defined.

version=$(manifest_version)
release=https://get.helm.sh

download "$release/helm-v$version-linux-amd64.tar.gz" \
  6cdf79e68da335e67f615c89c9ff090ff4733dbfef5ee8fd5f93ffbdd7460656 \
  "$DOWNLOADS/helm-linux-amd64.tar.gz"
extract_tar "$DOWNLOADS/helm-linux-amd64.tar.gz" \
  linux-amd64/helm linux-amd64/bin/helm 0755

download "$release/helm-v$version-linux-arm64.tar.gz" \
  4df87b2eb63600185b960efb3eb16524e4cc50a0165555943639fae4ca462637 \
  "$DOWNLOADS/helm-linux-arm64.tar.gz"
extract_tar "$DOWNLOADS/helm-linux-arm64.tar.gz" \
  linux-arm64/helm linux-arm64/bin/helm 0755
