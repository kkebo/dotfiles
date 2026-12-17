umask 022
set -x LANG en_US.UTF-8
set -x LESS 'FRX --mouse'

set -g fish_greeting

function fish_user_key_bindings
    bind ctrl-right forward-token
    bind ctrl-left backward-token
    bind alt-right nextd-or-forward-word
    bind \e\[1\;9C nextd-or-forward-word
    bind alt-left prevd-or-backward-word
    bind \e\[1\;9D prevd-or-backward-word
    bind alt-backspace backward-kill-word
    bind ctrl-alt-h backward-kill-word
    bind ctrl-backspace backward-kill-token
    bind alt-delete kill-word
    bind ctrl-delete kill-token

    bind \cd delete-char
end

fish_add_path -maP /usr/local/bin /usr/local/sbin /usr/bin /usr/sbin /bin /sbin

# Swift Package Manager
fish_add_path -mP $HOME/.swiftpm/bin

# Homebrew
fish_add_path -mP /opt/homebrew/bin /opt/homebrew/sbin

# Visual Studio Code
fish_add_path -mP /Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin

# Go
set -x GOPATH $HOME/go
fish_add_path -maP $GOPATH/bin

# oh-my-posh
if status is-interactive; and string match -q -r '^(.*256col.*|alacritty|xterm-ghostty|xterm-rex)$' $TERM; and type -q oh-my-posh
    if not test -e $HOME/.cache/oh-my-posh/init.fish
        oh-my-posh init fish --config $HOME/.config/omp/theme.omp.json > $HOME/.cache/oh-my-posh/init.fish
    end
    source $HOME/.cache/oh-my-posh/init.fish
end

# done
set -g __done_min_cmd_duration 5000

# Preferences
if type -q vim
    set -x EDITOR vim
    if uname -r | string match -q -r -- '-ish$'
        alias vim="vim -N -u $HOME/.vimrc"
    end
    alias view="vim -RM"
    alias vi="vim"
end
if type -q bat
    alias cat="bat"
    set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"
    set -x MANROFFOPT "-c"
else if type -q batcat  # For Debian
    alias cat="batcat"
    set -x MANPAGER "sh -c 'col -bx | batcat -l man -p'"
    set -x MANROFFOPT "-c"
end
if type -q rg
    alias grep="rg"
end
if type -q lsd
    alias ls="lsd"
    alias ll="ls -l"
    alias la="ls -la"
    alias lt="ls --tree"
end
