#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable getTemporaryFile && return 0

getTemporaryFile() {
    # Return a temporary file absolute pathname
    requireArguments "${FUNCNAME[0]}" $# 0

    # FIX: Reimplement without 'mktemp'
    # FIX: Reimplement to make filename capture explicit
    # TODO: Use account or project temporary directory, as appropriate
    requireCommand mktemp
    requireDirectoryIn boDirTemp
    # shellcheck disable=SC2154
    if mktemp "${boDirTemp}"/XXXXXXXX; then
        true
    else
        abortOnFail $? "from: mktemp ${boDirTemp}/XXXXXXXX"
    fi

    return 0
}
definedStable "${BASH_SOURCE[0]-}" getTemporaryFile

# Dependencies:
import filesystem/requireCommand
import filesystem/requireDirectoryIn
