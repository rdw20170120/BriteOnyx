#!/usr/bin/env bash
# vim: set ft=bash:
set -euo pipefail

# echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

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
    echo "WARN: Found boNO defined, BriteOnyx is explicitly disabled" >&2
    return 0
fi

###################################################################################################
# Launch a new interactive Bash shell, configured by the project's profile script
# If we don't, the project's configuration may collide with the account's configuration
_Script=$(cd "$(dirname "${BASH_SOURCE[0]-}")" && pwd -P)/briteonyx/bash/from_project_profile.bash
if [[ -f "${_Script}" ]]; then
    # Order of Bash options matters (long first, short last)
    _Cmd="bash --noprofile --rcfile ${_Script}"
    if (($# > 0)); then
        # Pass along any arguments provided, executing them as a command
        _Cmd+=" -c '$*'"
    else
        # Execute interactively, since no arguments were provided
        _Cmd+=" -i"
    fi
    if [[ -v boIsTesting ]]; then
        echo "DEBUG: boIsTesting is defined, skipping 'exec'" >&2
        echo "DEBUG: Launching subshell with script '${_Script}'" >&2
        echo "TRACE: Executing: ${_Cmd}" >&2
        ${_Cmd}
    else
        echo "WARN: 'exec'ing into new shell with script '${_Script}'" >&2
        echo "TRACE: Executing: exec ${_Cmd}" >&2
        exec ${_Cmd}
        # NOTE: In typical use, nothing past this line will execute due to 'exec'
    fi
else
    echo "ERROR: Missing script '${_Script}'" >&2
    return 1
fi
