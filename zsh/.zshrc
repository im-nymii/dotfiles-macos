#Alias for fastfetch
alias ffetch='fastfetch'

# Aliases for eza commands
alias ls='eza --icons'
alias la='eza -a'
alias lla='eza -la'
alias lt='eza -TL 2'

# Aliases for yt-dlp.configs
alias yt-dlp-fhd='yt-dlp --config-location ~/.config/yt-dlp/yt-dlp.conf'
alias yt-dlp-hd='yt-dlp --config-location ~/.config/yt-dlp/yt-dlp-720.conf'
alias yt-dlp-audio='yt-dlp --config-location ~/.config/yt-dlp/yt-dlp-audio.conf'

# Alias for yazi
alias yz='yazi'

# Path exports for custom packages
export PATH=$PATH:$HOME/.local/bin
export JAVA_HOME="/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home"
export PATH=$JAVA_HOME/bin:$PATH
HOMEBREW_PREFIX="$(brew --prefix)"
export PATH="$HOMEBREW_PREFIX/opt/python/libexec/bin:$PATH"

# source directories for custom plugins
if [[ -r "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" # This is added from brew
fi
if [[ -r "$HOMEBREW_PREFIX/opt/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" ]]; then
  source "$HOMEBREW_PREFIX/opt/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh" # This is addded from brew
fi
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh) # This is added from brew
fi

# Set default text edtior for terminal
export EDITOR='nvim'

# Disable brew update and hints (disable = 1)
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_ENV_HINTS=1

# LS_COLORS variable
if command -v vivid >/dev/null 2>&1; then
  export LS_COLORS="$(vivid generate catppuccin-mocha)"
fi

# Custom bat config path
export BAT_CONFIG_PATH="$HOME/.config/bat/config/bat.conf"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Special init commands for custom packages
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

ffetch
alias http="python3 -m http.server"
alias python="/opt/homebrew/bin/python3.13"
alias python3="/opt/homebrew/bin/python3.13"
alias pip="python3.13 -m pip"
alias htb="cd /Users/charlotte/Documents/ctf/htb"
alias proxy="proxychains4"
alias msfconsole="/opt/metasploit-framework/bin/msfconsole"
alias apt="brew"
# bun completions
[ -s "/Users/charlotte/.bun/_bun" ] && source "/Users/charlotte/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun/"
export PATH="$BUN_INSTALL/bin:$PATH"
export bun="$HOME/.bun/bin/bun"
eval "$(rbenv init - zsh)"
