if status is-interactive
# Commands to run in interactive sessions can go here
end

set --global --export EDITOR "nvim"
set --global --export MANPAGER "nvim +Man!"

fish_add_path --move "$HOME/.bin"

alias v "nvim"
alias vi "nvim"
alias vim "nvim"
alias grep "rg --color=auto"

eval "$(ssh-add -c)"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"
