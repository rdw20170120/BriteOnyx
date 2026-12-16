#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable requireDirectory && return 0

requireDirectory() {
    # no_tracing
    # Require directory $1
    # $1 = pathname that is required to be a directory
    local Pathname=$1

    # Pathname=$(absolute "${Pathname}")
    requirePathname "${Pathname}"
    [[ -d "${Pathname}" ]] || abort "Missing directory '${Pathname}'"
}
definedStable "${BASH_SOURCE[0]-}" requireDirectory

# Dependencies
import requirePathname
