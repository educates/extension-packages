#!/bin/sh

# Turns off goose's telemetry in the session, by setting
# GOOSE_TELEMETRY_ENABLED=false in the session's environment, which every
# terminal inherits. It overrides goose's configuration file, so it holds
# for a workshop that supplies a file of its own. Running it again sets it
# again.

set -e

echo "GOOSE_TELEMETRY_ENABLED=false" >> "$WORKSHOP_ENV"
