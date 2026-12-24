# TODO: detect Neovim first, or not

export EDITOR=nvim
export VISUAL="${EDITOR}"
alias edit='${EDITOR}'

# LazyVim's default plugins recognize these special comments:
#
# FIX plus BUG, FIXME, FIXIT, ISSUE
# HACK
# NOTE plus INFO
# PERF plus OPTIM, OPTIMIZE, PERFORMANCE
# TEST plus FAILED, PASSED, TESTING
# TODO
# WARN plus WARNING, XXX
#
# I will use only the first variants of each.
