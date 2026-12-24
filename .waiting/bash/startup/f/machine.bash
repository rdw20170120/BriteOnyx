[[ -v boARCH ]] || export boARCH=$(uname -m)

[[ -v boOS ]] || export boOS=$(uname)
# Change reference to Apple macOS for readability
[[ "${boOS}" = 'Darwin' ]] && export boOS=macOS

if [[ "${boOS}" = macOS ]]; then
    # Tell Apple macOS to shut up about `zsh` already!
    export BASH_SILENCE_DEPRECATION_WARNING=1
fi
