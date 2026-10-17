function current_branch --wraps='git rev-parse --abbrev-ref HEAD' --description 'alias current_branch=git rev-parse --abbrev-ref HEAD'
    git rev-parse --abbrev-ref HEAD $argv
end
