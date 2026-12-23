#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:
set +o history
set -euo pipefail

echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

###################################################################################################
# MUST be properly 'source'd, NOT executed
if [[ -z "${BASH_SOURCE[0]-}" ]]; then
    echo "ERROR: BASH_SOURCE[0] is empty in script '$0'" >&2
    return 1
fi
if [[ "${BASH_SOURCE[0]-}" == "$0" ]]; then
    echo "ERROR: Aborting, cannot execute, MUST source script '$0'" >&2
    exit 1
fi

###################################################################################################
if [[ -v boNO ]]; then
    echo "ERROR: Found boNO defined, BriteOnyx is explicitly disabled" >&2
    return 1
fi

###################################################################################################
# Launch a new interactive Bash shell, configured by the project's activation script
# This gives us a clean new session
Script="${ cd "${ dirname "${BASH_SOURCE[0]-}";}" && pwd -P;}"/briteonyx/bash/activate.bash
if [[ -f "${Script}" ]]; then
    # Order of Bash options matters (long first, short last)
    Cmd='bash'
    Cmd+=" --rcfile ${Script}"
    Cmd+=" -i"
    if (($# > 0)); then
        # Pass along any arguments provided, executing them as a command
        # shellcheck disable=SC2089
        Cmd+="c '$*'"
    fi
    if [[ -v boIsTesting ]]; then
        # Note that calling 'exec' hangs the test runner in 'test-regression'
        echo "DEBUG: boIsTesting is defined, skipping 'exec'" >&2
        echo "DEBUG: Launching subshell with script '${Script}'" >&2
        echo "TRACE: Executing: ${Cmd}" >&2
        # TODO: Cmd="boIsTesting=${boIsTesting} ${Cmd}"
        # shellcheck disable=SC2090
        ${Cmd}
    else
        echo "WARN: 'exec'ing into new shell with script '${Script}'" >&2
        echo "TRACE: Executing: exec ${Cmd}" >&2
        # shellcheck disable=SC2090
        exec ${Cmd}
        # NOTE: In typical use, nothing past this line will execute due to 'exec'
    fi
else
    echo "ERROR: Missing script '${Script}'" >&2
    return 1
fi
