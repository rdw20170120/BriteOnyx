#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable sourceOptionalScript && return 0

sourceOptionalScript() {
    # 'source' optional script $1, with remaining arguments
    # $1 = script that is optional (but argument is NOT)
    requireArguments "${FUNCNAME[0]}" $# 1 -1
    local _Script=$1
    shift 1

    _Script=$(absolute "${_Script}")
    if [[ -e "${_Script}" ]]; then
        requireScript "${_Script}"
        logTrace "Sourcing optional script '${_Script}'"
        # shellcheck disable=SC1090
        source "${_Script}" "$@"
    else
        logDebug "No pathname exists: ${_Script}"
    fi

    return 0
}
definedStable "${BASH_SOURCE[0]-}" sourceOptionalScript

# Dependencies:
# NONE
