#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable execute && return 0

execute() {
    # no_tracing
    # Execute command-with-arguments $@, with error handling

    logAction "Executing: $*"
    "$@" || abortOnFail $? "from: $*"
}

definedStable "${BASH_SOURCE[0]-}" execute

# Declare these to be stable now, redefine them here as necessary
# TODO: What about the rest of the 'bootstrap.bash' functions?
definedStable "${BASH_SOURCE[0]-}" _requireToBeExecuted
definedStable "${BASH_SOURCE[0]-}" _requireToBeSourced
definedStable "${BASH_SOURCE[0]-}" abort
definedStable "${BASH_SOURCE[0]-}" abortOnFail
definedStable "${BASH_SOURCE[0]-}" configureShellForInteracting
definedStable "${BASH_SOURCE[0]-}" configureShellForScripting
# TODO: definedStable "${BASH_SOURCE[0]-}" define_no_tracing
definedStable "${BASH_SOURCE[0]-}" defined
definedStable "${BASH_SOURCE[0]-}" definedStable
definedStable "${BASH_SOURCE[0]-}" executed
definedStable "${BASH_SOURCE[0]-}" functionIsStable
definedStable "${BASH_SOURCE[0]-}" reportShellOptions
definedStable "${BASH_SOURCE[0]-}" sourced

# Dependencies:
import logging
