#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"

_maybeSource() {
    # NO: no_tracing
    # Maybe source (potential) script $1
    # $1 = pathname of (potential) script to source
    local Script=$1

    logTrace "Checking for script '${Script}'"
    [[ -e "${Script}" ]] && sourceRequiredScript "${Script}"
}

import() {
    # NO: no_tracing
    # Import library script associated with name $1
    # $1 = (partial) name of library script
    local Name=$1

    if functionIsStable "${Name}"; then
        logTrace "Function '${Name}' is stable, NOT attempting to import a replacement"
        return 0
    fi
    define_no_tracing
    _maybeSource "${boFramework}"/bash/lib/"${Name}".bash ||
        _maybeSource "${boFramework}"/bash/lib/core/"${Name}".bash ||
        _maybeSource "${boFramework}"/bash/lib/filesystem/"${Name}".bash ||
        _maybeSource "${boFramework}"/bash/lib/git/"${Name}".bash ||
        _maybeSource "${boFramework}"/bash/lib/"${Name}"/MODULE.bash ||
        abortOnFail $? "Could not import for name '${Name}'"
}

definedStable "${BASH_SOURCE[0]-}" _maybeSource
definedStable "${BASH_SOURCE[0]-}" import

# Dependencies:
# import core
import logging
