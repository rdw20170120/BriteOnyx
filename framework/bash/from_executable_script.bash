#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this executable script in this Bash session'

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

# Customize for account
sourceRequiredScript "${HOME}"/.config/briteonyx/bash/customize.bash

if [[ -v boProjectHome ]]; then
    # Customize for project
    sourceRequiredScript "${boProjectHome}"/briteonyx/bash/customize.bash
fi

logDone "BriteOnyx successfully activated for executable script '$0'"
