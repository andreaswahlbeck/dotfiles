### ZSH stuff
export ZSH_PLUGINS="$HOME/.zsh_local_gitclones/plugins"
export ZSH_THEMES="$HOME/.zsh_local_gitclones/themes"

# Add zsh-completions to fpath before compinit runs
[ -d "$ZSH_PLUGINS/zsh-completions/src" ] && fpath=("$ZSH_PLUGINS/zsh-completions/src" $fpath)

# OPENSPEC:START
# OpenSpec shell completions configuration
fpath=("$HOME/.zsh/completions" $fpath)
autoload -Uz compinit
compinit
# OPENSPEC:END

export PATH="$HOME/bin:$HOME/.local/bin:$PATH"
[ -d "/opt/homebrew/bin" ] && export PATH="/opt/homebrew/bin:$PATH"
[ -d "/opt/homebrew/opt/libpq/bin" ] && export PATH="$PATH:/opt/homebrew/opt/libpq/bin"
[ -d "$HOME/Library/Android/sdk/platform-tools" ] && export PATH="$PATH:$HOME/Library/Android/sdk/platform-tools"

setopt SHARE_HISTORY
export HISTFILE=~/.zsh_history
# How many commands zsh will load to memory.
export HISTSIZE=10000
# How many commands history will save on file.
export SAVEHIST=10000
setopt HIST_EXPIRE_DUPS_FIRST

# History won't save duplicates.
setopt HIST_IGNORE_ALL_DUPS

# History won't show duplicates on search.
setopt HIST_FIND_NO_DUPS

# fzf history
command -v fzf &>/dev/null && source <(fzf --zsh)

### ---- PLUGINS & THEMES -----------------------------------
[ -f "$ZSH_THEMES/spaceship-prompt/spaceship.zsh-theme" ] && source "$ZSH_THEMES/spaceship-prompt/spaceship.zsh-theme"

[ -f "$ZSH_PLUGINS/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" ] && source "$ZSH_PLUGINS/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"
[ -f "$ZSH_PLUGINS/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && source "$ZSH_PLUGINS/zsh-autosuggestions/zsh-autosuggestions.zsh"

### --- Spaceship Config ------------------------------------

SPACESHIP_PROMPT_ORDER=(
  user          # Username section
  dir           # Current directory section
  host          # Hostname section
  git           # Git section (git_branch + git_status)
  exec_time     # Execution time
  line_sep      # Line break
  # if needed vi_mode install https://github.com/spaceship-prompt/spaceship-vi-mode
  # vi_mode       # Vi-mode indicator
  # jobs          # Background jobs indicator
  exit_code     # Exit code section
  char          # Prompt character
)
SPACESHIP_USER_SHOW=always
SPACESHIP_PROMPT_ADD_NEWLINE=false
SPACESHIP_CHAR_SYMBOL="❯"
SPACESHIP_CHAR_SUFFIX=" "

# aliases
[ -e "$HOME/dotfiles/.zsh_aliases" ] && source "$HOME/dotfiles/.zsh_aliases"
[ -e "$HOME/dotfiles/.zsh_git_aliases" ] && source "$HOME/dotfiles/.zsh_git_aliases"

# init tools
[ -e "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
[ -f '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc' ] && source '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc'
[ -f '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc' ] && source '/opt/homebrew/share/google-cloud-sdk/completion.zsh.inc'
export NVM_DIR="$HOME/.nvm"
if [ -s "/opt/homebrew/opt/nvm/nvm.sh" ]; then
  source "/opt/homebrew/opt/nvm/nvm.sh"
elif [ -s "$NVM_DIR/nvm.sh" ]; then
  source "$NVM_DIR/nvm.sh"
fi
# set JAVA_HOME to jvm in Android Studio (macOS)
if [ -x /usr/libexec/java_home ] && /usr/libexec/java_home -v 21.0.6 &>/dev/null; then
  export JAVA_HOME="$(/usr/libexec/java_home -v 21.0.6)"
fi
