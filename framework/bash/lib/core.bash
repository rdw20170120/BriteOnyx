#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2154
# vim: set ft=bash:
set -euo pipefail

# TODO: Refactor to something like 'shell.bash'

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable configureShellForScripting && return 0

configureShellForInteracting() {
    reportShellOptions

    # Keep 'pipefail' enabled all the time
    set -o pipefail

    # NOTE: These are crucial to BriteOnyx design
    set +o errexit
    set +o nounset

    reportShellOptions
}

configureShellForScripting() {
    reportShellOptions

    # Keep 'pipefail' enabled all the time
    set -o pipefail

    # NOTE: These are crucial to BriteOnyx design
    set -o errexit
    set -o nounset

    reportShellOptions
}

reportShellOptions() {
    logDebug "Shell options: \$-='$-' and SHELLOPTS='${SHELLOPTS}'"
}

definedStable "${BASH_SOURCE[0]-}" configureShellForInteracting
definedStable "${BASH_SOURCE[0]-}" configureShellForScripting
definedStable "${BASH_SOURCE[0]-}" reportShellOptions

# Dependencies:
# import logging
