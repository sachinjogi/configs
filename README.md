# Configs

This repository stores my dotfiles and configuration files.

## Files

All config files are stored in the `config_files/` directory:
- `.zshrc` - Zsh shell configuration
- `.vimrc` - Vim editor configuration
- `.tmux.conf` - Tmux terminal multiplexer configuration
- `.gitconfig` - Git configuration

## Usage

To deploy all config files to your home directory:

```bash
./deploy_configs.sh
```

The script will:
1. Show you which files will be updated
2. Ask for confirmation before deploying
3. Copy all files from `config_files/` to `~/`

