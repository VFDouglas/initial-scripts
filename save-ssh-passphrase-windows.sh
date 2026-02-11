# Prompt SSH password once per login
SSH_ENV="$HOME/.ssh/agent.env"

if [ -f "$SSH_ENV" ]; then
    . "$SSH_ENV" >/dev/null
fi

if ! ssh-add -l >/dev/null 2>&1; then
    eval "$(ssh-agent -s)" >/dev/null
    ssh-add ~/.ssh/id_ed25519
    echo "export SSH_AUTH_SOCK=$SSH_AUTH_SOCK" > "$SSH_ENV"
    echo "export SSH_AGENT_PID=$SSH_AGENT_PID" >> "$SSH_ENV"
fi
