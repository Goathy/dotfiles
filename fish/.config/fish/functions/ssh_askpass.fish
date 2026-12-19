function ssh_askpass
  set --global --export SSH_ASKPASS "$HOME/.config/fish/utils/ssh-askpass"
  set --global --export SSH_ASKPASS_REQUIRE "prefer"
end
