function source_homebrew
  set --global --export HOMEBREW_NO_ENV_HINTS 1
  set --global --export HOMEBREW_NO_ANALYTICS 1
  set --global --export HOMEBREW_NO_INSTALL_UPGRADE 1

  switch (uname)
    case Linux
      /home/linuxbrew/.linuxbrew/bin/brew shellenv | source
    case Darwin
      /opt/homebrew/bin/brew shellenv | source
  end
end
