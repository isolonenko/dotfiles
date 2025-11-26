  eval "$(/opt/homebrew/bin/brew shellenv)"

  plugins=(
    git
    z
    fzf
    macos
    sudo
    yarn
    node
    vscode
    brew
  )

  ZSH_THEME="catppuccin"
  CATPPUCCIN_FLAVOR="mocha"     # other options: latte, frappe, macchiato
  CATPPUCCIN_SHOW_TIME=true     # optional

  export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

  export ZSH="$HOME/.oh-my-zsh"
  export JAVA_HOME=$(/usr/libexec/java_home -v21.0)

  zstyle ':omz:plugins:alias-finder' autoload yes # disabled by default
  zstyle ':omz:plugins:alias-finder' longer yes # disabled by default
  zstyle ':omz:plugins:alias-finder' cheaper yes # disabled by default
  zstyle ':omz:plugins:nvm' autoload yes
  zstyle ':omz:plugins:nvm' silent-autoload yes
  zstyle ':completion:*' menu select

  source $ZSH/oh-my-zsh.sh
  source ~/.zsh/catppuccin_mocha-zsh-syntax-highlighting.zsh
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

  alias sshlist='sudo lsof -i -n | grep ssh'
  alias reload_zsh='source ~/.zshrc'

  yupiter_report_tunnels() {
    case "$1" in
      start)
        echo "Starting SSH tunnels..."
        ssh -l ivan -nNTL 8881:localhost:8881 ash.onomatics.com -p 10010 &
        ssh -l ivan -nNTL 8700:localhost:8700 ash.onomatics.com -p 10010 &
        ssh -l ivan -nNTL 7213:localhost:7213 mediaservice-dev.onomatics.com -p 10010 &
        ssh -l ivan -nNTL 7510:localhost:7510 meta-dev.onomatics.com -p 10010 &
        ssh -l ivan -nNTL 8833:localhost:8833 ash.onomatics.com -p 10010  &
        ssh -l ivan -nNTL 8410:localhost:8410 ash.onomatics.com -p 10010  &
        ssh -l ivan -nNTL 8600:localhost:8600 ash.onomatics.com -p 10010  &
        ssh -l ivan -nNTL 8100:localhost:8100 ash.onomatics.com -p 10010  &
        ssh -l ivan -nNTL 6379:localhost:6379 mediaservice-cache-dev.tmnow.net -p 10010 &
        ssh -l ivan -nNTL 5432:localhost:5432 ash.onomatics.com -p 10010  &
        echo "All tunnels started."
        ;;
      stop)
        echo "Stopping SSH tunnels..."
        ps aux | grep '[s]sh -l ivan -nNTL' | awk '{print $2}' | xargs -r kill
        echo "All tunnels stopped."
        ;;
      status)
        echo "Active SSH tunnels:"
        ps aux | grep '[s]sh -l ivan -nNTL' || echo "No active tunnels."
        ;;
      *)
        echo "Usage: tunnels {start|stop|status}"
        ;;
    esac
  }

  yupiter_review_tunnels() {
    case $1 in
    start)
      echo "Starting review SSH tunnel..."
      ssh -l ivan -nNTL 8833:localhost:8833 ash.onomatics.com &
      ssh -l ivan -nNTL 8600:localhost:8600 ash.onomatics.com &
      ssh -l ivan -nNTL 8700:localhost:8700 ash.onomatics.com &
      ssh -l ivan -nNTL 5432:localhost:5432 ash.onomatics.com &
      ssh -l ivan -nNTL 6379:localhost:6379 mediaservice-cache-dev.tmnow.net &
      echo "Review tunnel started."
      ;;
    stop)
      echo "Stopping review SSH tunnel..."
      ps aux | grep '[s]sh -l ivan -nNTL' | awk '{print $2}' | xargs -r kill
      echo "Review tunnel stopped."
      ;;
    status)
      echo "Active review SSH tunnels:"
      ps aux | grep '[s]sh -l ivan -nNTL' || echo "No active tunnels."
      ;;
    *)
      echo "Usage: review_tunnels {start|stop|status}"
      ;;
    esac
  }

  # Added by Antigravity
  export PATH="/Users/isolonenko/.antigravity/antigravity/bin:$PATH"
