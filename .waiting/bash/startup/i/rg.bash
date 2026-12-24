if type rg &>/dev/null; then
    RIPGREP_CONFIG_PATH=${XDG_CONFIG_HOME}/rg/.ripgreprc
    export RIPGREP_CONFIG_PATH

    # My overrides
    # TODO: Remove unneeded types
    # TODO: Add desired but missing types

    alias ra='rg -.LS --one-file-system'

    # Regular expression patterns to use with `rg`
    export rgpFix='\bFIX\b'
    export rgpFunction='^\w+\(\)'
    export rgpNote='\bNOTE\b'
    export rgpToDo='\bTODO\b'

    export rgpSooner="'${rgpFix}|${rgpToDo}'"

    # shellcheck disable=SC2139
    alias sooner="clear; rg --one-file-system ${rgpSooner}"
fi
