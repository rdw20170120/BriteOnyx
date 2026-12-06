#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this account in this Bash session'

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

# Customize for account
sourceRequiredScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash

import filesystem/changeDirectory
changeDirectory "${HOME}"

logDone "BriteOnyx successfully activated for account '${HOME}'"
