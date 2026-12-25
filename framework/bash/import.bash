#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"

_maybeSource() {
    # NO: no_trace
    # Maybe source (potential) script $1
    # $1 = pathname of (potential) script to source
    local -r Script=$1

    logTrace "Checking for script '${Script}'"
    [[ -e "${Script}" ]] && sourceRequiredScript "${Script}"
}

import() {
    # NO: no_trace
    # Import library script associated with name $1
    # $1 = (partial) name of library script
    local -r Name=$1

    functionIsStable "${Name}" && {
        logTrace "Function '${Name}' is stable, NOT attempting to import a replacement"
        return 0
    }

    define_tracing
    local -r Prefix=${boFramework}/bash/lib
    # Using 'false' just to make '_maybeSource' calls align neatly
    false ||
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
# NO: import functionality
import core
import logging
