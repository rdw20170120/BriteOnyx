#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx

functionIsStable requireVariable && return 0

requireVariable() {
    # Require variable $1
    # $1 = name of variable that is required
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Name=$1

    local -r _Value=${!_Name:-something_unexpected}
    [[ ${_Value} == something_unexpected ]] &&
        abortOnFail 1 "Undefined variable '${_Name}'"

    return 0
}
defined "${BASH_SOURCE[0]}" requireVariable r

# Dependencies:
# NONE
