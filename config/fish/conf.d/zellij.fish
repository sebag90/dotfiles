# The following snippet is meant to be used like this in your fish config:
#
# if status is-interactive
#     # Configure auto-attach/exit to your likings (default is off).
#     # set ZELLIJ_AUTO_ATTACH true
#     # set ZELLIJ_AUTO_EXIT true
#     eval (zellij setup --generate-auto-start fish | string collect)
# end
# Only in interactive shells with a terminal.
# ponytail: SSH_TTY is set by sshd whenever a pty is allocated
if not set -q ZELLIJ; and not set -q SSH_TTY; and not set -q PAGURO_SHELL; and status is-interactive; and isatty stdin
    if test "$ZELLIJ_AUTO_ATTACH" = "true"
        zellij attach -c
    else
        zellij
    end

    if test "$ZELLIJ_AUTO_EXIT" = "true"
        kill $fish_pid
    end
end
