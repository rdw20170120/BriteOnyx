if type gdircolors &>/dev/null; then
    # NOTE: I manually copied and edited `dircolors-database-custom.out`
    >"$(parentOf "${BASH_SOURCE[0]}")"/dircolors-LS_COLORS-custom.out gdircolors \
        --bourne-shell \
        "$(parentOf "${BASH_SOURCE[0]}")"/dircolors-database-custom.out

    _Script="$(parentOf "${BASH_SOURCE[0]}")"/dircolors-LS_COLORS-custom.out
    prepareToSourceOptional "${_Script}" && source "${_Script}"

    # Valid `$LS_COLORS` syntax for `gls` is invalid syntax for Apple macOS `ls`
    # NO: export LSCOLORS="${LS_COLORS}"
else
    logUnavailable gdircolors
fi
