if type less &>/dev/null; then
    export PAGER=less
    if type lesspipe &>/dev/null; then
        # Make less more friendly for non-text input files, see lesspipe(1)
        # TODO: Consider installing `lesspipe`
        # TODO: Capture script, then `source` it
        eval "$(SHELL=/bin/sh lesspipe)"
    else
        logUnavailable lesspipe
    fi
else
    logUnavailable less
fi
