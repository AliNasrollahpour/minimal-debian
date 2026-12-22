# Start Zsh for interactive logins.
if [ -t 0 ] && [ -x /usr/bin/zsh ]; then
    exec /usr/bin/zsh -l
fi
