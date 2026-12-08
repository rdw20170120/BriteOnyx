#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this project in this Bash session'

# Freeze & export reference to project's home
declare -grx boProjectHome

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

# Customize for account
sourceRequiredScript "${HOME}"/.config/briteonyx/bash/customize.bash

# Customize for project
sourceRequiredScript "${boProjectHome}"/briteonyx/bash/customize.bash

import filesystem/changeDirectory
changeDirectory "${boProjectHome}"

logDone "BriteOnyx successfully activated for project '${boProjectHome}'"
