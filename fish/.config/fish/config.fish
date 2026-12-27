fastfetch
alias fast='fastfetch'
alias cls='clear'
export ANI_CLI_DOWNLOAD_DIR="$HOME/Videos/Anime"
alias ls='eza -la'

if status is-interactive
    starship init fish | source
    fzf --fish | source
end

function fish_greeting
    set -l hour (date +%H)

    if test $hour -ge 5 -a $hour -lt 12
        set_color yellow
        echo "Good morning, $USER! 🌄"
    else if test $hour -ge 12 -a $hour -lt 17
        set_color brcyan
        echo "Good afternoon, $USER! ☀️"
    else if test $hour -ge 17 -a $hour -lt 21
        set_color magenta
        echo "Good evening, $USER! 🌇"
    else
        set_color blue
        echo "Good night, $USER! 🌆"
    end

    set_color normal
end
