#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable maybeCreateDirectoryTree && return 0

maybeCreateDirectoryTree() {
    # no_tracing
    # Create directory tree $1, if it does not already exist
    # $1 = directory tree to maybe create
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Dir=$1

    if [[ -d "${Dir}" ]]; then
        logDebug "Directory already exists: ${Dir}"
    else
        forbidPathname "${Dir}"
        requireCommand mkdir
        execute mkdir -p "${Dir}"
    fi
    requireDirectory "${Dir}"
}
definedStable "${BASH_SOURCE[0]-}" maybeCreateDirectoryTree

# Dependencies:
import core
import forbidPathname
import functionality
import logging
import requireCommand
import requireDirectory
