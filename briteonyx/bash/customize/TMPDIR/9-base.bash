#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"

# Dependencies:
import maybeCreateDirectoryTree
import requireVariable
requireVariable boProjectHome

# Create private temporary directory to replace TMPDIR
# TODO: Consider adding session process id as a subdirectory
export boProjectDirTmp=${boProjectHome}/tmp
maybeCreateDirectoryTree "${boProjectDirTmp}"
export TMPDIR=${boProjectDirTmp}
