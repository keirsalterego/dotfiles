# dotfiles

Terminal configuration for security research on Kali Linux.

## Contents

| File | What |
|------|------|
| `.zshrc` | Zsh config — Kali prompt, syntax highlighting, autosuggestions |
| `.gitconfig` | Git config — aliases, credentials |
| `.tmux.conf` | Tmux config — vi keys, mouse, status bar |
| `.aliases` | Shell aliases — git, python, nmap, system, tmux |
| `.functions` | Shell functions — portscan, genpass, mkcd, tmux-sessionizer |
| `bin/` | Small scripts added to PATH |

## Security aliases

- `nmap-quick` — `nmap -sT -sV -T4`
- `nmap-full` — `nmap -sT -sV -sC -T4 -p-`
- `proxy-on/off` — toggle Tor SOCKS5 proxy
- `ipinfo` / `myip` — IP geolocation and public IP
- `ssh-into-lab` — quick connect to target VM

## Install

```bash
git clone https://github.com/keirsalterego/dotfiles ~/keroxlabs/dotfiles
cd ~/keroxlabs/dotfiles
./install.sh
source ~/.zshrc
```

## Related

- [nvim](https://github.com/keirsalterego/nvim) — Neovim config
