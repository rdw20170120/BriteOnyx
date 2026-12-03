#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx

functionIsStable maybeDeleteFile && return 0

maybeDeleteFile() {
    # Delete file $1, if it exists
    # $1 = file to maybe delete
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _File=$1

    if [[ -e "${_File}" ]]; then
        if [[ -f "${_File}" ]]; then
            logAction "Deleting file: ${_File}"
            requireCommand rm
            execute rm "${_File}"
        else
            abortOnFail 1 "Could not delete non-file: ${_File}"
        fi
    else
        logDebug "No filesystem entry exists: ${_File}"
    fi
    forbidPathname "${_File}"

    return 0
}
defined "${BASH_SOURCE[0]}" maybeDeleteFile r

# Dependencies:
import filesystem/forbidPathname
import filesystem/requireCommand
