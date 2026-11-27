if status is-interactive
    # Commands to run in interactive sessions can go here
    if command -v atuin
        atuin init fish | source
    end
end

set -g fish_user_abbreviations

# mise: shims for release binaries (kubectl, trivy, eza, ...). Managed by
# ~/repos/fedora-bootstrap (roles/mise). Guarded so a machine without mise
# still starts a clean shell.
if command -v mise >/dev/null
    mise activate fish | source
end

zoxide init fish | source
starship init fish | source

