#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"

_maybeSource() {
    # NO: no_trace
    # Maybe source (potential) script $1
    # $1 = pathname of (potential) script to source
    local Script=$1

    logTrace "Checking for script '${Script}'"
    [[ -e "${Script}" ]] && sourceRequiredScript "${Script}"
}

import() {
    # NO: no_trace
    # Import library script associated with name $1
    # $1 = (partial) name of library script
    local Name=$1

    if functionIsStable "${Name}"; then
        logTrace "Function '${Name}' is stable, NOT attempting to import a replacement"
        return 0
    fi

    define_tracing
    local -r Prefix=${boFramework}/bash/lib
    _maybeSource "${Prefix}"/"${Name}".bash ||
        _maybeSource "${Prefix}"/core/"${Name}".bash ||
        _maybeSource "${Prefix}"/filesystem/"${Name}".bash ||
        _maybeSource "${Prefix}"/git/"${Name}".bash ||
        _maybeSource "${Prefix}"/"${Name}"/MODULE.bash ||
        abortOnFail $? "Could NOT import for name '${Name}'"
}

definedStable "${BASH_SOURCE[0]-}" _maybeSource
definedStable "${BASH_SOURCE[0]-}" import

# Dependencies:
import core
import logging
