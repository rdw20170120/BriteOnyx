#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable changeDirectoryIn && return 0

changeDirectoryIn() {
    # Require directory referenced in variable $1
    # $1 = variable holding reference to directory that is required
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Name=$1

    requireValueIn "$1"
    changeDirectory "${!Name}"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" changeDirectoryIn r

# Dependencies:
import core/requireValueIn
import filesystem/changeDirectory
