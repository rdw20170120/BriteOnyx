#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"

_maybeSource() {
    # Maybe source (potential) script $1
    # $1 = pathname of (potential) script to source
    local Script=$1

    logTrace "Checking for script '${Script}'"
    [[ -e "${Script}" ]] && sourceRequiredScript "${Script}"
}

import() {
    # Import library script associated with name $1
    # $1 = (partial) name of library script
    local Name=$1

    if functionIsStable "${Name}"; then
        logTrace "Function '${Name}' is stable, NOT attempting to import a replacement"
    else
        _maybeSource "${boFramework}"/bash/lib/"${Name}".bash ||
            _maybeSource "${boFramework}"/bash/lib/filesystem/"${Name}".bash ||
            _maybeSource "${boFramework}"/bash/lib/git/"${Name}".bash ||
            abortOnFail $? "Could not import for name '${Name}'"
    fi
}

definedStable "${BASH_SOURCE[0]-}" _maybeSource
definedStable "${BASH_SOURCE[0]-}" import

# Dependencies:
# import core
import logging
