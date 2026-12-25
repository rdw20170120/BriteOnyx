#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable requirePathname && return 0

requirePathname() {
    no_trace
    # Require pathname $1
    # $1 = pathname that is required to exist
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local Pathname=$1

    # Pathname=${ absolute "${Pathname}";}
    [[ -e "${Pathname}" ]] || abort "Missing pathname '${Pathname}'"
}

definedStable "${BASH_SOURCE[0]-}" requirePathname

# Dependencies
import functionality
