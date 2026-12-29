# The following lines were added by Docker Desktop to add commands to your PATH.
[ -d "$HOME/.docker/bin" ] && export PATH="$PATH:$HOME/.docker/bin"
# End of Docker Desktop section.

if [ -f ~/.bashrc ]; then
  source ~/.bashrc
fi
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

export PATH="$HOME/.local/bin:$PATH"
