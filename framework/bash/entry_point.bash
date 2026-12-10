#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx
logActivity 'Activating BriteOnyx framework'

# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/bootstrap.bash
import logging
import core
import filesystem/sourceOptionalScript

boFrameworkPath=${boFramework}/bin
# shellcheck disable=SC2034
declare -gr boFrameworkPath

# Freeze & export reference to BriteOnyx framework for this Bash session
declare -grx boFramework

logActivity 'Customizing BriteOnyx for this user account'
logDebug "\$0 = '$0'"
sourceOptionalScript "${HOME}"/.config/briteonyx/bash/customize.bash
logDone "Successfully customized BriteOnyx for this user account"

# Customize for project
if [[ -v boProjectHome ]]; then
    logActivity 'Customizing BriteOnyx for this project'
    logDebug "\$0 = '$0'"
    sourceOptionalScript "${boProjectHome}"/briteonyx/bash/customize.bash
    logDone "Successfully customized BriteOnyx for this project"
fi

logDone "Successfully activated BriteOnyx for framework '${boFramework}'"
