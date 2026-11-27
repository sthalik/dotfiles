SAVEHIST=100000
HISTSIZE=120000
HISTFILE=~/.zhistfile

# Wrappers in /c/opt export PATH then exec zsh, which reads this file afterwards.
# Only build a PATH when no wrapper did.
if [[ -z $__msys_env ]]; then
    export __msys_env=none
    export PATH="/opt/bin:/usr/bin:/c/opt:/home/sthalik/.local/bin:/c/Windows/System32:/c/Windows:/c/Windows/System32/Wbem:/c/Windows/System32/WindowsPowerShell/v1.0/:/usr/bin/site_perl:/usr/bin/vendor_perl:/usr/bin/core_perl:$HOME/opt:$HOME/node_modules/.bin:/c/Python310:/c/Python310/Scripts"
fi
export MANPATH=/c/opt/manpages:/clang64/share/man:/mingw64/share/man:/usr/share/man
export LANG=C

fpath=(~/opt/zsh-site-functions $fpath)
if test -z "$_comp_dumpfile"; then
    autoload -Uz compinit && compinit
fi
compdef _ninja all.sh

export BAT_THEME=OneHalfDark
