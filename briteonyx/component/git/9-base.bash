#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"

# Dependencies:
# NO: import requireFile
import requireDirectory
import requireVariable

# TODO: reportCommand git
if type git &>/dev/null; then
    true
else
    logUnavailable git
fi

# Remember my template
[[ -v boGitCommitTemplateFile ]] || {
    requireVariable boProjectHome
    requireDirectory "${boProjectHome}/cfg"
    requireFile "${boProjectHome}/cfg/git_commit_template.txt"
    export boGitFileTemplate=${boProjectHome}/cfg/git_commit_template.txt
}
