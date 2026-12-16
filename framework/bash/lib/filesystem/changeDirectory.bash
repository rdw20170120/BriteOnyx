#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable changeDirectory && return 0

changeDirectory() {
    # no_tracing
    # Change current working directory to $1
    # $1 = target directory
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1

    requireDirectory "$1"
    requireCommand cd
    execute cd "$1"

    # TODO: Check against `${PWD}`
    # TODO: Check against `$(pwd)`
}
definedStable "${BASH_SOURCE[0]-}" changeDirectory

# Dependencies:
import core
import functionality
import requireCommand
import requireDirectory
