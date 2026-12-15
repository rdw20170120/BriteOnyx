#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"

boFrameworkPath=${boFramework}/bin
declare -grx boFrameworkPath
declare -grx boFramework

[[ -v boProjectHome ]] && declare -grx boProjectHome

sourceRequiredScript "${boFramework}"/bash/import.bash
import core
import configureManpath
import configureXdg
import configurePath

logDone "BriteOnyx framework successfully activated in '${boFramework}'"
