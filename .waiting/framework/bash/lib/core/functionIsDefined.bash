#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable functionIsDefined && return 0

functionIsDefined() {
    # Return whether function $1 is defined
    # $1 = function name
    requireArguments "${FUNCNAME[0]}" $# 1
    local _Name=$1

    # shellcheck disable=SC2086
    declare -F | grep -w ${_Name} >/dev/null
}
definedStable "${BASH_SOURCE[0]-}" functionIsDefined

# Dependencies:
# NONE
