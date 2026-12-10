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
source "$(cd "$(dirname "${BASH_SOURCE[0]-}")" && pwd -P)"/kickstart-r1.bash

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

###################################################################################################
if [[ -v boIsTesting ]]; then
    logWarn "boIsTesting is defined, executing project scripts"
    # project-clean
    # project-compile
    # project-ctags
    # project-doctor
    # project-format
    # project-generate
    # project-lint
    # project-quality
    execute project-test

    # Note that some project scripts have side-effects unsuited for testing
    # NO: project-commit
    # NO: project-pull
    # NO: project-push
    # NO: project-tag

    exit 0
fi
