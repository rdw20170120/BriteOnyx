#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this project in this Bash session'

# Freeze reference to project's home
declare -gr boProjectHome
boProjectPath=./bin
# shellcheck disable=SC2034
declare -gr boProjectPath

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

# Customize for account
sourceRequiredScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash
# Customize for project
sourceRequiredScript "${boProjectHome}"/briteonyx/bash/customize.bash

import filesystem/changeDirectory
changeDirectory "${boProjectHome}"

logDone "BriteOnyx successfully activated for project '${boProjectHome}'"
