# source me
#
#

# curl -sI http://mirrors.kernel.org/archlinux/core/os/x86_64/core.db | grep -iE '^(HTTP|location)'

# for u in http://mirrors.kernel.org/archlinux https://mirrors.mit.edu/archlinux https://mirrors.rit.edu/archlinux; do
#   for i in 1 2 3; do
#     curl -s -o /dev/null -w "$u first_byte=%{time_starttransfer}s total=%{time_total}s\n" "$u/core/os/x86_64/core.db"
#   done
# done

pacview() {
  command fzf &>/dev/null || {
    echo "Cannot find fzf"; return 1
  }
  pacman -Slq | fzf --preview 'pacman -Si {}' --layout=reverse
}

pacorphan() {
  command pacman &>/dev/null || {
    echo "Cannot find pacman"; return 1
  }
  pacman -Qtdq
}

pacclean() {
  command pacman &>/dev/null || {
    echo "Cannot find pacman"; return 1
  }
  pacman -Rns $(pacman -Qtdq)
}
