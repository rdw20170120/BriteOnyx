#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable requireDirectoryIn && return 0

requireDirectoryIn() {
    # Require directory referenced in variable $1
    # $1 = variable holding reference to directory that is required
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Variable=$1

    requireValueIn "${_Variable}"
    requireDirectory "${!_Variable}"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireDirectoryIn

# Dependencies:
import core/requireValueIn
# NO: import filesystem/requireDirectory
