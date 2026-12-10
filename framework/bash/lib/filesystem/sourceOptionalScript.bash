#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable sourceOptionalScript && return 0

sourceOptionalScript() {
    # 'source' optional script $1, with remaining arguments
    # $1 = script that is optional (but argument is NOT)
    requireArguments "${FUNCNAME[0]}" $# 1 -1
    local Script=$1
    shift 1

    Script=$(absolute "${Script}")
    if [[ -e "${Script}" ]]; then
        requireScript "${Script}"
        logWarn "Sourcing optional script '${Script}'"
        source "${Script}" "$@"
    else
        logDebug "Optional script does NOT exist: '${Script}'"
    fi

    return 0
}
definedStable "${BASH_SOURCE[0]-}" sourceOptionalScript

# Dependencies:
# NONE
