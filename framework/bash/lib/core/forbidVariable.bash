#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx

functionIsStable forbidVariable && return 0

forbidVariable() {
    # Forbid variable $1
    # $1 = variable name that is forbidden
    # TODO: Improve
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Name=$1

    local -r _Value=${!_Name:-undefined_variable}
    [[ "${_Value}" != "undefined_variable" ]] &&
        abortOnFail 1 "Forbidden variable '${_Name}' exists"

    return 0
}
defined "${BASH_SOURCE[0]}" forbidVariable r

# Dependencies:
# NONE
