#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"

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
declare -gx boLogLevel=${boLogLevelGood}
