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
boProjectHome="${ cd "${ dirname "${BASH_SOURCE[0]-}";}"/.. && pwd -P;}"

###################################################################################################
# Since this is BriteOnyx's project repository, use it as the framework for development & testing
boHome=${boProjectHome}
boFramework=${boHome}/framework

###################################################################################################
source "${boHome}"/briteonyx/bootstrap.bash
sourceRequiredScript "${boFramework}"/entry_point.bash

import changeDirectory
import configureManpath
import configurePath
import sourceOptionalScript

sourceOptionalScript "${boProjectHome}"/briteonyx/customize.bash
configureManpath
configurePath
changeDirectory "${boProjectHome}"

###################################################################################################
# MUST be last
reportShellOptions
checkShellOptionsForScripting
logDone "Activated BriteOnyx in project '${boProjectHome}'"
configureShellOptionsForInteracting
checkShellOptionsForInteracting
