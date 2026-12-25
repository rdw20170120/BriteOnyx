#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2154
# vim: set ft=bash:

echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

###################################################################################################
if [[ -v boNO ]]; then
    echo "WARN: Found boNO defined, BriteOnyx is explicitly disabled" >&2
    return 0
fi

###################################################################################################
# Establish reference to project home directory
boProjectHome="${ cd "${ dirname "${BASH_SOURCE[0]-}";}"/../.. && pwd -P;}"

###################################################################################################
source "${boProjectHome}"/briteonyx/bash/bootstrap.bash

###################################################################################################
# Establish reference to BriteOnyx framework
# Since this is BriteOnyx's project repository, use it as the framework for development & testing
boHome=${boProjectHome}
boFramework=${boHome}/framework

###################################################################################################
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

import sourceOptionalScript
sourceOptionalScript "${boProjectHome}"/briteonyx/bash/customize.bash
configureManpath
configurePath

import changeDirectory
changeDirectory "${boProjectHome}"

# MUST be last
reportShellOptions
checkShellOptionsForScripting
logDone "Activated BriteOnyx in project '${boProjectHome}'"
configureShellOptionsForInteracting
checkShellOptionsForInteracting
