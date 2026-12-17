#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
# NO: logActivity "Activating BriteOnyx in framework '${boFramework}'"

declare -grx boHome
declare -grx boFramework
boFrameworkPath=${boFramework}/bin
declare -grx boFrameworkPath

[[ -v boProjectHome ]] && declare -grx boProjectHome

sourceRequiredScript "${boFramework}"/bash/import.bash
import logging
import core
import configureManpath
import configureXdg
import configurePath

logDone "Activated BriteOnyx in framework '${boFramework}'"
