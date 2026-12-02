#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this project in this Bash session'

declare -grx boProjectHome
boProjectPath=./bin
declare -grx boProjectPath
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash
import filesystem/changeDirectory
changeDirectory "${boProjectHome}"

logDone "BriteOnyx successfully activated for project '${boProjectHome}'"
