# fish completion for n

complete -c n -f

function __n_versions
    command n ls 2>/dev/null
end

function __n_needs_command
    set -l tokens (commandline -opc)
    set -e tokens[1]
    set -l skip_next

    for t in $tokens
        if set -q skip_next
            set -e skip_next
            continue
        end

        switch $t
            case '-'
                return 1
            case -a --arch
                set skip_next 1
            case '-*'
                continue
            case '*'
                return 1
        end
    end

    return 0
end

function __n_has_positional_after
    set -l tokens (commandline -opc)
    set -l seen 0

    for t in $tokens
        if test $seen -eq 0
            if contains -- $t $argv
                set seen 1
            end
            continue
        end

        switch $t
            case '-*'
                continue
            case '*'
                return 0
        end
    end

    return 1
end

# Commands
complete -c n -n '__n_needs_command' -a latest     -d 'Install the latest Node.js release'
complete -c n -n '__n_needs_command' -a lts        -d 'Install the latest LTS Node.js release'
complete -c n -n '__n_needs_command' -a 'install i' -d 'Install Node.js version'
complete -c n -n '__n_needs_command' -a 'run use as' -d 'Execute downloaded Node.js version'
complete -c n -n '__n_needs_command' -a 'which bin' -d 'Output path for downloaded Node.js version'
complete -c n -n '__n_needs_command' -a exec       -d 'Execute command with modified PATH'
complete -c n -n '__n_needs_command' -a 'rm -'     -d 'Remove downloaded Node.js version(s)'
complete -c n -n '__n_needs_command' -a prune      -d 'Remove all downloaded versions except installed'
complete -c n -n '__n_needs_command' -a 'ls list'  -d 'Output downloaded versions'
complete -c n -n '__n_needs_command' -a 'ls-remote lsr' -d 'Output matching versions available for download'
complete -c n -n '__n_needs_command' -a uninstall  -d 'Remove the installed Node.js'
complete -c n -n '__n_needs_command' -a download   -d 'Download Node.js version into cache'

# First positional version
complete -c n -n '__n_needs_command' -a '(__n_versions)' -d 'Downloaded Node.js version'
complete -c n -n '__n_needs_command' -a 'current auto engine' -d 'Node.js version label'

# install / download / ls-remote
complete -c n -n '__fish_seen_subcommand_from install i; and not __n_has_positional_after install i' \
    -a 'latest lts current auto engine' -d 'Node.js version'

complete -c n -n '__fish_seen_subcommand_from download; and not __n_has_positional_after download' \
    -a 'latest lts current auto engine' -d 'Node.js version'

complete -c n -n '__fish_seen_subcommand_from ls-remote lsr; and not __n_has_positional_after ls-remote lsr' \
    -a 'latest lts current auto engine' -d 'Version filter'

# run / which
complete -c n -n '__fish_seen_subcommand_from run use as; and not __n_has_positional_after run use as' \
    -a '(__n_versions)' -d 'Downloaded Node.js version'

complete -c n -n '__fish_seen_subcommand_from which bin; and not __n_has_positional_after which bin' \
    -a '(__n_versions)' -d 'Downloaded Node.js version'

# exec: version first, then command
complete -c n -n '__fish_seen_subcommand_from exec; and not __n_has_positional_after exec' \
    -a '(__n_versions)' -d 'Downloaded Node.js version'

complete -c n -n '__fish_seen_subcommand_from exec; and __n_has_positional_after exec' \
    -a '(__fish_complete_subcommand)'

complete -c n -n '__fish_seen_subcommand_from exec; and __n_has_positional_after exec' -F

# rm accepts multiple versions
complete -c n -n '__fish_seen_subcommand_from rm' \
    -a '(__n_versions)' -d 'Downloaded Node.js version'

# run args
complete -c n -n '__fish_seen_subcommand_from run use as; and __n_has_positional_after run use as' -F

# Options
complete -c n -s V -l version   -d 'Output version of n'
complete -c n -s h -l help      -d 'Display help information'
complete -c n -s p -l preserve  -d 'Preserve npm and npx during install of Node.js'
complete -c n -s q -l quiet     -d 'Disable curl output and log messages'
complete -c n -s d -l download  -d 'Download if necessary (run/exec/which)'
complete -c n -l cleanup        -d 'Remove cached version after install'
complete -c n -s a -l arch -x \
    -a 'x64 x86 arm64 armv7l armv6l ppc64le s390x' \
    -d 'Override system architecture'
complete -c n -l offline        -d 'Resolve version against cached downloads'
complete -c n -l all            -d 'ls-remote shows all matches'
complete -c n -l insecure       -d 'Turn off certificate checking for https requests'
complete -c n -l use-xz         -d 'Use xz compressed node downloads'
complete -c n -l no-use-xz      -d 'Do not use xz compressed node downloads'
complete -c n -l latest         -d 'Output the latest Node.js version available'
complete -c n -l lts            -d 'Output the latest LTS Node.js version available'
