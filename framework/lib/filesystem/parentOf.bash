#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable parentOf && return 0

parentOf() {
    no_trace
    # Return parent directory of pathname $1
    # $1 = pathname of a file system entry
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local Result=$1

    Result=$(dirname -- "${Result}")
    Result=$(absolute "${Result}")

    echo "${Result}"
}

definedStable "${BASH_SOURCE[0]-}" parentOf

# Dependencies:
import absolute
import functionality
