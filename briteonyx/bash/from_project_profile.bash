#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2034
# vim: set ft=bash:
set -euo pipefail

>&2 echo "TRACE: Running ${BASH_SOURCE[0]-}"
source "$(cd "$(dirname "${BASH_SOURCE[0]-}")" && pwd -P)"/kickstart.bash

###################################################################################################
# Establish project home directory
boProjectHome="$(parentOf "$(parentOf "$(parentOf "${BASH_SOURCE[0]-}")")")"

###################################################################################################
# Since this is BriteOnyx's project repository, use it as the framework for development & testing
boFramework=${boProjectHome}/framework
logDebug "boFramework=${boFramework}"

###################################################################################################
sourceRequiredScript "${boFramework}"/bash/from_project_profile.bash
configureShellForInteracting

###################################################################################################
# Execute project scripts when testing BriteOnyx
if [[ -v boIsTesting ]]; then
    logInfo "boIsTesting is defined, executing project scripts"
    # project-clean
    # project-commit
    # project-compile
    # project-ctags
    # project-doctor
    # project-format
    # project-generate
    # project-lint
    # project-pull
    # project-push
    # project-quality
    # project-tag
    project-test

    # FIX: Troubleshoot 'bash: BASH_SOURCE[0]: unbound variable' error
    set -vx

    exit 0
fi
