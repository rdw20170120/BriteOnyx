#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
sourceOptionalScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash

logActivity "Customizing BriteOnyx in project '${boProjectHome}'"

# NOTE: NEVER EVER put sensitive information in these files,
# e.g. security credentials like passwords, API keys, etc.
# If you do NOT want the information to be public, then do NOT put it anywhere in here.
# Handle those separately using appropriate tools and techniques,
# such as a password manager or vault.

# Project path consists of
# project root 'bin' directory (absolute path)
# overridden by
# potential subproject 'bin' directories (relative path)
export boProjectPath=./bin:${boProjectHome}/bin

customize TMPDIR
customize bash

# Miscellaneous customizations not (yet) placed in their own scripts
alias reactivate='clear ; source ${boProjectHome}/activate_for_project.bash'

logDone "Customized BriteOnyx in project '${boProjectHome}'"
