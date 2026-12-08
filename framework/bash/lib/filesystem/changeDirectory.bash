#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable changeDirectory && return 0

changeDirectory() {
    # Change current working directory to $1
    # $1 = target directory
    requireArguments "${FUNCNAME[0]}" $# 1

    requireDirectory "$1"
    logDebug "Changing to directory $1"
    requireCommand cd
    execute cd "$1"

    # TODO: Check against `${PWD}`
    # TODO: Check against `$(pwd)`

    return 0
}
definedStable "${BASH_SOURCE[0]-}" changeDirectory

# Dependencies:
import filesystem/requireCommand
# NO: import filesystem/requireDirectory
