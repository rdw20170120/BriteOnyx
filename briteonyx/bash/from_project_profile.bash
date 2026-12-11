#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2034
# vim: set ft=bash:
set -euo pipefail

[[ -v boIsTesting ]] && declare -g boLogLevel=7
>&2 echo "TRACE: Running ${BASH_SOURCE[0]-}"

###################################################################################################
if [[ -v boNO ]]; then
    >&2 echo "WARN: Found boNO defined, BriteOnyx is explicitly disabled"
    return 0
fi

###################################################################################################
# shellcheck disable=SC2312
source "$(cd "$(dirname "${BASH_SOURCE[0]-}")" && pwd -P)"/kickstart-r2.bash

###################################################################################################
# Establish project home directory
boProjectHome="$(parentOf "${BASH_SOURCE[0]-}")"
boProjectHome="$(parentOf "${boProjectHome}")"
boProjectHome="$(parentOf "${boProjectHome}")"

###################################################################################################
# Since this is BriteOnyx's project repository, use it as the framework for development & testing
boFramework=${boProjectHome}/framework
logDebug "boFramework=${boFramework}"

###################################################################################################
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

if (($# > 0)); then
    # I was given some arguments, execute them as a command
    # For example,
    # 'exit' while testing
    # or a project script for one-off execution
    set -o verbose
    set -o xtrace
    "$@"
fi
