function source_homebrew
  set -gx HOMEBREW_NO_ENV_HINTS 1

  switch (uname)
    case Linux
      /home/linuxbrew/.linuxbrew/bin/brew shellenv | source
    case Darwin
      /opt/homebrew/bin/brew shellenv | source
  end
end
