#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx

functionIsStable maybeDeleteDirectoryTree && return 0

maybeDeleteDirectoryTree() {
    # Delete directory tree $1, if it exists
    # $1 = directory tree to maybe delete
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Dir=$1

    if [[ -e "${_Dir}" ]]; then
        if [[ -d "${_Dir}" ]]; then
            logAction "Deleting directory tree: ${_Dir}"
            requireCommand rm
            execute rm -fr "${_Dir}"
        else
            abortOnFail 1 "Did NOT delete non-directory: ${_Dir}"
        fi
    else
        logDebug "No pathname exists: ${_Dir}"
    fi
    forbidPathname "${_Dir}"

    return 0
}
defined "${BASH_SOURCE[0]}" maybeDeleteDirectoryTree r

# Dependencies:
import filesystem/forbidPathname
import filesystem/requireCommand
