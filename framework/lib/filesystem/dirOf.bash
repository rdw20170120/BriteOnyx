#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable dirOf && return 0

dirOf() {
    no_trace
    # Return directory of pathname $1, self if it is a directory
    # $1 = pathname of a file system entry
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local Result=$1

    if [[ ! -d "${Result}" ]]; then
        Result=$(dirname -- "${Result}")
    fi
    Result=$(absolute "${Result}")

    echo "${Result}"
}

definedStable "${BASH_SOURCE[0]-}" dirOf

# Dependencies:
import absolute
import functionality
