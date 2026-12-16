#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable maybeDeleteDirectoryTree && return 0

maybeDeleteDirectoryTree() {
    # no_tracing
    # Delete directory tree $1, if it exists
    # $1 = directory tree to maybe delete
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Dir=$1

    if [[ -e "${Dir}" ]]; then
        if [[ -d "${Dir}" ]]; then
            logAction "Deleting directory tree: ${Dir}"
            requireCommand rm
            execute rm -fr "${Dir}"
        else
            fail 1 "Did NOT delete non-directory: ${Dir}"
        fi
    else
        logDebug "No pathname exists: ${Dir}"
    fi
    forbidPathname "${Dir}"
}
definedStable "${BASH_SOURCE[0]-}" maybeDeleteDirectoryTree

# Dependencies:
import core
import forbidPathname
import functionality
import logging
import requireCommand
