#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2154
# vim: set ft=bash:
set -euo pipefail

# shellcheck disable=SC2034
[[ -v boIsTesting ]] && declare -g boLogLevel=7

>&2 echo "TRACE: Running ${BASH_SOURCE[0]-}"
source "${boProjectHome}"/briteonyx/bash/kickstart.bash
sourceRequiredScript "${boFramework}"/bash/from_executable_script.bash
