#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx

functionIsStable forbidPathname && return 0

forbidPathname() {
    # Forbid pathname $1
    # $1 = pathname that must not exist
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Pathname=$1

    [[ -e "${_Pathname}" ]] &&
        abortOnFail 1 "Forbidden pathname '${_Pathname}' exists"

    return 0
}
defined "${BASH_SOURCE[0]}" forbidPathname r

# Dependencies:
# NONE
