function fish_prompt -d "Write out the prompt"
    # This shows up as USER@HOST /home/user/ >, with the directory colored
    # $USER and $hostname are set by fish, so you can just use them
    # instead of using `whoami` and `hostname`
    printf '%s@%s %s%s%s > ' $USER $hostname \
        (set_color $fish_color_cwd) (prompt_pwd) (set_color normal)
end

# bun
export BUN_INSTALL="$HOME/.bun"
export NPM_GLOBAL="$HOME/.npm-global"
export MASON_NVIM="$HOME/.local/share/nvim/mason"
export PATH="$HOME/.cargo/bin:$MASON_NVIM/bin:$NPM_GLOBAL/bin:$BUN_INSTALL/bin:$PATH"

# eza
export EZA_CONFIG_DIR="$HOME/.config/eza"

if status is-interactive # Commands to run in interactive sessions can go here

    # No greeting
    set fish_greeting

    # Use starship
    starship init fish | source
    function starship_transient_prompt_func
        starship prompt --profile transient $argv
    end
    enable_transience
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # Pacman & yay aliases
    alias i "yay -S"
    alias s "yay -Ss"
    alias sq "yay -Qs"

    # Git aliases
    alias gs="git status -s"
    alias gd="git diff --output-indicator-new=' ' --output-indicator-old=' '"
    alias gds="git diff --staged"
    alias ga="git add"
    alias gap="git add -p"
    alias gc="git commit"
    alias gp="git push"
    alias gu="git pull"
    alias gl="git log --all --graph --pretty=format:'%C(yellow)%h%Creset -%C(auto)%d%Creset %Cgreen(%ar)%Creset %C(bold blue)<%an>%Creset%n %s%n'"
    alias gb="git branch"
    alias gco="git checkout"
    alias gi="git init"
    alias gcl="git clone"
    alias gt="git tag"
    alias gta="git tag -a"

    # Docker
    alias d="docker"
    alias dl="docker logs"
    alias dps="docker ps"
    alias dpsa="docker ps -a"
    alias dx="docker exec"
    alias dsa="docker stop"
    alias dso="docker stop"

    # Docker Compose
    alias c="docker compose"
    alias cl="docker compose logs"
    alias cps="docker compose ps"
    alias cpsa="docker compose ps -a"
    alias cx="docker compose exec"
    alias cu="docker compose up"
    alias cdn="docker compose down"
    alias cub="docker compose up --build"
    alias cud="docker compose up -d"
    alias cudb="docker compose up -d --build"
    alias csa="docker compose stop"
    alias cso="docker compose stop"

    # UV aliases
    alias ua="uv add"
    alias urm="uv remove"
    alias ur="uv run"
    alias urr="uv run -m"
    alias utree="uv tree"

    # Virtual environment aliases
    alias va=". .venv/bin/activate.fish"
    alias vx="deactivate"

    # NeoVim aliases
    alias n="nvim"
    alias nconfig="n ~/.config/nvim"

    # ASUS
    alias kbcolor="asusctl aura effect static --colour"

    # Misc aliases
    alias l="eza -T -L 1 --sort=type --git --icons=always --no-time --no-user --no-permissions"
    alias laa="l -a"
    alias cat="bat --theme gruvbox-dark"
    alias ff="fastfetch"
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias q 'qs -c ii'
end

# Theme
theme_gruvbox dark hard

export OLLAMA_API_KEY="ollama_api_key"

# Added by Antigravity CLI installer
set -gx PATH "/home/spacer/.local/bin" $PATH
