#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx
logActivity 'Activating BriteOnyx for this user account'

# Configure framework
# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/entry_point.bash

import filesystem/changeDirectoryIn
changeDirectoryIn HOME

logDone "Successfully activated BriteOnyx for user account '${HOME}'"
