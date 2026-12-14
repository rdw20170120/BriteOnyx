#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable sourceOptionalScript && return 0

sourceOptionalScript() {
    # 'source' optional script $1, with remaining arguments
    # $1 = script that is optional (but argument is NOT)
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1 -1
    local Script=$1
    shift 1

    # Script=$(absolute "${Script}")
    if [[ -e "${Script}" ]]; then
        requireScript "${Script}"
        logTrace "Sourcing optional script '${Script}'"
        source "${Script}" "$@"
    else
        logWarn "Optional script does NOT exist: '${Script}'"
    fi

    return 0
}

definedStable "${BASH_SOURCE[0]-}" sourceOptionalScript

# Dependencies:
import functionality
# import logging
