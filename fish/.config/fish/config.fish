fastfetch
alias fast='fastfetch'
alias cls='clear'
export ANI_CLI_DOWNLOAD_DIR="$HOME/Videos/Anime"
alias ls='eza -la'

if status is-interactive
    starship init fish | source
    fzf --fish | source
end
