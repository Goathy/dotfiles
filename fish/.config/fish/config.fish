if status is-interactive
# Commands to run in interactive sessions can go here
end

set --global --export EDITOR "nvim"
set --global --export MANPAGER "nvim +Man!"

alias v "nvim"
alias vi "nvim"
alias vim "nvim"
alias grep "rg --color=auto"

eval "$(ssh-add -c)"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"

set --global --export N_PREFIX "$HOME/.local/share"
fish_add_path --append "$HOME/.local/share/bin"
