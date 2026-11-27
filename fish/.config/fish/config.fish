source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
end

# Sudo expansions
for cmd in systemctl mount umount docker docker-compose
    abbr -a $cmd "sudo $cmd"
end

# System & Tool Shortcuts
abbr -a p 'sudo pacman'
abbr -a kys 'poweroff'
abbr -a v 'nvim'
abbr -a lg 'lazygit'
abbr -a ka 'killall'

# Custom editdotfiles command & alias
function editdotfiles
    cd ~/dotfiles && nvim .
end

abbr -a d 'editdotfiles'
