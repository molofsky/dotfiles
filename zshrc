export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
export EDITOR="cursor --wait"
export VISUAL="cursor --wait"

bindkey -e

HISTFILE=~/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000
setopt AUTO_PUSHD HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_VERIFY INTERACTIVE_COMMENTS PUSHD_IGNORE_DUPS PUSHD_SILENT SHARE_HISTORY

autoload -Uz compinit
compinit -u
source <(carapace _carapace)

source <(atuin init zsh --disable-up-arrow)
source <(fzf --zsh)
source <(starship init zsh)
source <(zoxide init zsh)

source /opt/homebrew/opt/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

zle_highlight=('paste:none')

source "${HOME}/.iterm2_shell_integration.zsh"

# Stop forward word jumps at the end of the word.
autoload -Uz forward-word-match
zle -N forward-word-match
zstyle ':zle:forward-word-match' skip-whitespace-first true
bindkey -M emacs '^[f' forward-word-match
bindkey -M emacs '^[[1;3C' forward-word-match
