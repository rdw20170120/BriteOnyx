#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2034,SC2154
# vim: set ft=bash:
set -euo pipefail

[[ -v boIsTesting ]] && declare -g boLogLevel=7

>&2 echo "TRACE: Running ${BASH_SOURCE[0]-}"
source "${boProjectHome}"/briteonyx/bash/kickstart-r1.bash
sourceRequiredScript "${boFramework}"/bash/entry_point.bash
