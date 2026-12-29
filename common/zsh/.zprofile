# Sourced at login, so the desktop session and its apps (KeePassXC) see it.
# Keeps a forwarded agent when you log in over SSH.
if [ -z "$SSH_CONNECTION" ] && [ -S "$XDG_RUNTIME_DIR/ssh-agent.socket" ]; then
  export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
fi
