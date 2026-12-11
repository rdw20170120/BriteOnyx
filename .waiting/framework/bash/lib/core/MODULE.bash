#!/usr/bin/env bash
# shellcheck disable=SC1090
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

# NO: _requireToBeExecuted
# NO: _requireToBeSourced
# NO: abortOnFail
# NO: absolute
# NO: assembleAll
# NO: baseOf
# NO: called
# NO: defined
# NO: dirOf
# NO: execute
# NO: executed
# NO: fail
# NO: import
# NO: installBriteOnyx
# NO: parentOf
# NO: requireArguments
# NO: requireBriteOnyx
# NO: sourceRequiredScript
# NO: sourced
# TODO: _checkForLibrary
# TODO: applySetLongOption
# TODO: applySetShortOption
# TODO: applyShoptOption
# TODO: checkSetLongOption
# TODO: checkSetShortOption
# TODO: checkShoptOption
# TODO: configureShellForInteracting
# TODO: configureShellForScripting
# TODO: maybeDisableSetLongOption
# TODO: maybeDisableSetShortOption
# TODO: maybeDisableShoptOption
# TODO: maybeEnableSetLongOption
# TODO: maybeEnableSetShortOption
# TODO: maybeEnableShoptOption
# TODO: reportSetLongOption
# TODO: reportSetShortOption
# TODO: reportShoptOption

# TODO: import core/arrayFromString
# TODO: import core/arrayIntoString
# TODO: import core/assembleManpath
# TODO: import core/assemblePath
# TODO: import core/assembleXdg
import core/forbidVariable
import core/functionIsDefined
import core/requireValue
import core/requireValueIn
import core/requireVariable
