#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash
