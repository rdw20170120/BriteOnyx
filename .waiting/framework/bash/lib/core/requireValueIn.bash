#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable requireValueIn && return 0

requireValueIn() {
    # Require value referenced in variable $1
    # $1 = variable holding reference to value that is required
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Name=$1

    requireVariable "${_Name}"
    requireValue "${!_Name}"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireValueIn

# Dependencies:
import core/requireValue
import core/requireVariable
