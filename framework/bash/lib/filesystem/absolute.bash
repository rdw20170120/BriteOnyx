#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable absolute && return 0

absolute() {
    no_trace
    # Return absolute pathname of file system entry $1
    # $1 = (maybe relative) pathname of file system entry
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Pathname=$1

    local Result
    if [[ -d "${Pathname}" ]]; then
        Result=${Pathname}
        if cd -- "${Result}"; then
            Result=$(pwd -P)
        else
            abort "Could not 'cd' to '${Result}'"
        fi
    else
        Result=${Pathname}
        Result=$(dirname -- "${Result}")
        if cd -- "${Result}"; then
            Result=$(pwd -P)
            Result=${Result}/$(basename -- "${Pathname}")
        else
            abort "Could not 'cd' to '${Result}'"
        fi
    fi

    echo "${Result}"
}

definedStable "${BASH_SOURCE[0]-}" absolute

# Dependencies:
import functionality
