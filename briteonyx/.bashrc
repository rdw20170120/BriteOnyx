#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

>&2 echo "TRACE: Executing ${BASH_SOURCE[0]}"
>&2 echo -e "Current \$-='$-'\nCurrent SHELLOPTS='${SHELLOPTS}'"

###################################################################################################
# Kickstart Bash
_Script=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/bash/kickstart.bash
if [[ -r "${_Script}" ]]; then
    >&2 echo "TRACE: Sourcing script '${_Script}'"
    source "${_Script}"
else
    >&2 echo "ERROR: Missing script '${_Script}'"
    return 1
fi
sourced "$0" "${BASH_SOURCE[0]}"

###################################################################################################
# Establish project home directory
boProjectHome=$(parentOf "$(parentOf "${BASH_SOURCE[0]}")")

###################################################################################################
# Since this is BriteOnyx's project repository, use it as the framework for live development
boFramework=${boProjectHome}/framework
logDebug "boFramework=${boFramework}"

###################################################################################################
# Configure BriteOnyx framework
sourceRequiredScript "${XDG_CONFIG_HOME}"/briteonyx/bash/ALL.bash
sourceRequiredScript "${boProjectHome}"/briteonyx/bash/ALL.bash
sourceRequiredScript "${boFramework}"/bash/from_project_profile.bash
configureShellForInteracting

###################################################################################################
# Execute project scripts when testing BriteOnyx
if [[ -v boIsTesting ]]; then
    logInfo "boIsTesting is defined, executing project scripts"
    pwd
    project-clean
    project-commit
    project-compile
    project-ctags
    project-format
    project-generate
    project-lint
    project-pull
    project-push
    project-quality
    project-tag
    project-test
    # Don't forget to 'exit', for testing
    exit 0
fi
