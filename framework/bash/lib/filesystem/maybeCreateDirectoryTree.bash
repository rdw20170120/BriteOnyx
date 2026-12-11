#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable maybeCreateDirectoryTree && return 0

maybeCreateDirectoryTree() {
    # Create directory tree $1, if it does not already exist
    # $1 = directory tree to maybe create
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Dir=$1

    if [[ -d "${_Dir}" ]]; then
        logDebug "Directory already exists: ${_Dir}"
    else
        logAction "Creating directory: ${_Dir}"
        requireCommand mkdir
        execute mkdir -p "${_Dir}"
    fi
    requireDirectory "${_Dir}"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" maybeCreateDirectoryTree

# Dependencies:
import filesystem/requireCommand
# NO: import filesystem/requireDirectory
