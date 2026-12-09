#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

import filesystem/changeDirectory
import filesystem/changeDirectoryIn
import filesystem/forbidPathname
import filesystem/getTemporaryFile
import filesystem/maybeCreateDirectoryTree
import filesystem/maybeDeleteDirectoryTree
import filesystem/maybeDeleteFile
import filesystem/requireCommand
import filesystem/requireDirectoryIn
import filesystem/requireFileIn
# TODO: import filesystem/requireUmask
# TODO: import filesystem/sourceOptionalScript
