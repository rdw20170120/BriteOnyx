#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this executable script in this Bash session'

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

# Customize for account
sourceRequiredScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash

# TODO: Customize for project, if boProjectHome is defined?
# NO: Most executable scripts should stand alone,
# but project scripts should be required to do the extra work of customizing for the project

logDone "BriteOnyx successfully activated for executable script '$0'"
