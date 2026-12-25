#!/usr/bin/env bash
# shellcheck disable=SC2004
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable gitStatusIsClean && return 0

gitStatusIsClean() {
    no_trace
    # Return whether status of Git working directory $1 is clean
    # $1 = Git working directory
    # Exit code 0 = clean
    # Exit code 1 = dirty
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Dir=$1

    requireCommand git
    requireCommand wc

    # TODO: changeDirectoryIn Dir
    changeDirectory "${Dir}"

    logDebug "Gathering status of Git repository '${Dir}'"
    # TODO: REFACTOR: to improve error handling
    # shellcheck disable=SC2312
    local -ir Count=${ git status --porcelain | wc -l;}

    ((${Count} == 0))
}

definedStable "${BASH_SOURCE[0]-}" gitStatusIsClean

# Dependencies:
import changeDirectory
import functionality
import logging
import requireCommand
