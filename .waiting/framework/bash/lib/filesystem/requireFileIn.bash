#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable requireFileIn && return 0

requireFileIn() {
    # Require file referenced in variable $1
    # $1 = variable holding reference to file that is required
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Variable=$1

    requireValueIn "${_Variable}"
    requireFile "${!_Variable}"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireFileIn

# Dependencies:
import core/requireValueIn
# NO: import filesystem/requireFile
