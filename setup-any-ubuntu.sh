#!/usr/bin/env bash
# Temporary compatibility shim: permits Ubuntu releases other than 24.04.
# Use only when Ubuntu 24.04 cannot be provisioned; prefer setup.sh otherwise.
# Non-24.04 Ubuntu is not an Adobe-supported ColdFusion 2025 configuration.
# Other releases are untested; every update, lockdown and runtime check in
# setup.sh still applies unchanged, only the release check is relaxed.
#
# This file intentionally contains no installation logic of its own: an
# earlier version duplicated the entire installer, which let fixes land in
# setup.sh without ever reaching this fallback (see the --allow-unsupported-os
# flag added to setup.sh for the underlying mechanism this now delegates to).
set -Eeuo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec bash "${here}/setup.sh" --allow-unsupported-os "$@"
