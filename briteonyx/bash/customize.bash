#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
logActivity "Customizing BriteOnyx in project '${boProjectHome}'"
[[ -v boIsTesting ]] || declare -gx boLogLevel=${boLogLevelGood}

# Project path consists
# of project root 'bin' directory (absolute path)
# overridden by
# potential subproject 'bin' directories (relative path)
boProjectPath=./bin:${boProjectHome}/bin
declare -grx boProjectPath

declare -grx boProjectDirTmp=${boProjectHome}/tmp
import maybeCreateDirectoryTree
maybeCreateDirectoryTree "${boProjectDirTmp}"

configureManpath
configurePath
logDone "Customized BriteOnyx in project '${boProjectHome}'"
