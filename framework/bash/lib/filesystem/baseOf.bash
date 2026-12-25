#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable baseOf && return 0

baseOf() {
    no_trace
    # Return base of pathname $1
    # $1 = pathname of a file system entry
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local Result=$1

    Result=$(basename -- "${Result}")

    echo "${Result}"
}

definedStable "${BASH_SOURCE[0]-}" baseOf

# Dependencies:
import functionality
