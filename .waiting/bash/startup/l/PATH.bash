# NO: I CANNOT safely use CoreUtils without breaking macOS
# NO: boManCoreUtils=${HOMEBREW_PREFIX}/opt/coreutils/libexec/gnuman
# NO: boPathCoreUtils=${HOMEBREW_PREFIX}/opt/coreutils/libexec/gnubin
# NO: I CANNOT safely use CoreUtils without breaking macOS
# NO: boPathSystem=${boPathCoreUtils}:${boPathHomebrew}:${boPathNative}
# NO: I CANNOT safely use CoreUtils without breaking macOS
# export boManCoreUtils=TODO
# GNU must be after macOS man pages, so both can be found by `man`
# MANPATH=${MANPATH}:${boManCoreUtils}
