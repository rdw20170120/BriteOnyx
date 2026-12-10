#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this project'

# Freeze & export reference to project's home
declare -grx boProjectHome

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

import filesystem/changeDirectoryIn
changeDirectoryIn boProjectHome

logDone "Successfully activated BriteOnyx for project '${boProjectHome}'"
