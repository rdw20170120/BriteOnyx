#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2154
# vim: set ft=bash:
set -euo pipefail

echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

###################################################################################################
if [[ -v boNO ]]; then
    echo "WARN: Found boNO defined, BriteOnyx is explicitly disabled" >&2
    return 0
fi

###################################################################################################
[[ -v boIsTesting ]] && declare -gx boLogLevel=7

# Establish project home directory
boProjectHome="$(cd "$(dirname "${BASH_SOURCE[0]-}")"/../.. && pwd -P)"

# Since this is BriteOnyx's project repository, use it as the framework for development & testing
boFramework=${boProjectHome}/framework
logDebug "boFramework=${boFramework}"

source "${boProjectHome}"/briteonyx/bash/bootstrap.bash
sourceRequiredScript "${boFramework}"/bash/entry_point.bash
import configureXdg
import configurePath

# Customize BriteOnyx for user account
import sourceOptionalScript
sourceOptionalScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash
configurePath

# Customize BriteOnyx for this project
sourceOptionalScript "${boProjectHome}"/briteonyx/bash/customize.bash
configurePath

import changeDirectory
changeDirectory "${boProjectHome}"
logDone "Project successfully activated in '${boProjectHome}'"

# MUST be last
configureShellForInteracting
