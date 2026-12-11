#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

# Project path consists
# of project root 'bin' directory (absolute path)
# overridden by
# potential subproject 'bin' directories (relative path)
boProjectPath=./bin:${boProjectHome}/bin
declare -gr boProjectPath

assembleAll

import filesystem/maybeCreateDirectoryTree
declare -gr boProjectDirTmp=${boProjectHome}/tmp
maybeCreateDirectoryTree "${boProjectDirTmp}"
