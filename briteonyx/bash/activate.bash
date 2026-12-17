#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2154
# vim: set ft=bash:

alias configureForScripting='set +o history ; set -euo pipefail'
configureForScripting
echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

###################################################################################################
if [[ -v boNO ]]; then
    echo "WARN: Found boNO defined, BriteOnyx is explicitly disabled" >&2
    return 0
fi

###################################################################################################
# Establish project home directory
boProjectHome="$(cd "$(dirname "${BASH_SOURCE[0]-}")"/../.. && pwd -P)"

# Since this is BriteOnyx's project repository, use it as the framework for development & testing
boFramework=${boProjectHome}/framework
logDebug "boFramework=${boFramework}"

source "${boProjectHome}"/briteonyx/bash/bootstrap.bash
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

# Customize BriteOnyx for user account
import sourceOptionalScript
sourceOptionalScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash

# Customize BriteOnyx for this project
sourceOptionalScript "${boProjectHome}"/briteonyx/bash/customize.bash

import changeDirectory
changeDirectory "${boProjectHome}"

# MUST be last
reportShellOptions
checkShellOptionsForScripting
logDone "Activated BriteOnyx in project '${boProjectHome}'"
configureShellOptionsForInteracting
checkShellOptionsForInteracting
