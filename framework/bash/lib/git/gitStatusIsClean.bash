#!/usr/bin/env bash
# shellcheck disable=SC2004
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable gitStatusIsClean && return 0

gitStatusIsClean() {
    # Return whether status of Git working directory $1 is clean
    # $1 = Git working directory
    # Exit code 0 = clean
    # Exit code 1 = dirty
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Dir=$1

    requireCommand git
    requireCommand wc

    changeDirectory "${_Dir}"
    logDebug "Gathering status of Git repository '${_Dir}'"
    # TODO: REFACTOR: to improve error handling
    local -ir _Count=$(git status --porcelain | wc -l)

    ((${_Count} == 0))
}
definedStable "${BASH_SOURCE[0]-}" gitStatusIsClean

# Dependencies:
import filesystem/changeDirectory
import filesystem/requireCommand
