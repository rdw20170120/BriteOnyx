#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

# Always activate the BriteOnyx framework
sourceRequiredScript "${boFramework}"/bash/bootstrap.bash
import logging
import core
boFrameworkPath=${boFramework}/bin
declare -gr boFrameworkPath
declare -grx boFramework
logDone "Successfully activated BriteOnyx for framework '${boFramework}'"

# Always customize BriteOnyx for the user account
import filesystem/sourceOptionalScript
sourceOptionalScript "${HOME}"/.config/briteonyx/bash/customize.bash

if [[ -v boProjectHome ]]; then
    # Customize BriteOnyx for a project, but only if declared
    sourceOptionalScript "${boProjectHome}"/briteonyx/bash/customize.bash
fi

logDebug "\$0 = '$0'"
if [[ "$0" == 'bash' ]]; then
    # We are sourcing rather than executing a Bash script
    if [[ -v boProjectHome ]]; then
        # A project has been declared, so activate for it
        declare -grx boProjectHome
        import filesystem/changeDirectoryIn
        changeDirectoryIn boProjectHome
        configureShellForInteracting
        logDone "Successfully activated BriteOnyx for project '${boProjectHome}'"
    else
        # No project has been declared, so activate for the user account instead
        import filesystem/changeDirectoryIn
        changeDirectoryIn HOME
        configureShellForInteracting
        logDone "Successfully activated BriteOnyx for user account '${HOME}'"
    fi
else
    # We are executing a Bash script, so activate only for it
    logDone "BriteOnyx successfully activated for executable script '$0'"
fi
