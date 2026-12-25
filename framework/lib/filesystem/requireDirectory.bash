#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable requireDirectory && return 0

requireDirectory() {
    no_trace
    # Require directory $1
    # $1 = pathname that is required to be a directory
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local Pathname=$1

    # Pathname=${ absolute "${Pathname}";}
    requirePathname "${Pathname}"
    [[ -d "${Pathname}" ]] || abort "Missing directory '${Pathname}'"
}

definedStable "${BASH_SOURCE[0]-}" requireDirectory

# Dependencies
import functionality
import requirePathname
