##All `get` commands update the local config with the config from the repo. We first backup the original files into the `backups` directory of this repository. The idea is to not commit these backups
##All `put` commands do the opposite: copy the local config here, so we can add the changes to the repo
##All `diff` commands show the diff between the local (first arg) and repo (second arg) configs
##
help:          ## Show this help.
	@fgrep -h "##" $(MAKEFILE_LIST) | fgrep -v fgrep | sed -e 's/\\$$//' | sed -e 's/##//'

get-all: get-atuin get-git get-karabiner get-ghostty get-kitty get-rex get-skhd get-starship get-tmux get-vim get-yabai get-zsh ##

get-linux: get-atuin get-git get-mise get-rex get-starship get-vim get-zsh ## Set up a Linux machine without sudo: portable configs, their tools, antigen, zsh as login shell
	[ -f ~/.local/share/antigen/antigen.zsh ] || curl -fsSL --create-dirs -o ~/.local/share/antigen/antigen.zsh https://raw.githubusercontent.com/zsh-users/antigen/v2.2.3/bin/antigen.zsh
	@zsh=$$(command -v zsh) || { echo "zsh is not installed, keeping the current login shell"; exit 0; }; \
	[ "$$(getent passwd $$(id -un) | cut -d: -f7)" = "$$zsh" ] || chsh -s "$$zsh"

get-atuin: ##
	mkdir -p ~/.config/atuin
	[ -f ~/.config/atuin/config.toml ] && mv --backup=numbered ~/.config/atuin/config.toml backups/ || true
	cp atuin/config.toml ~/.config/atuin/config.toml
put-atuin: ##
	cp ~/.config/atuin/config.toml atuin/config.toml
diff-atuin: ##
	-diff ~/.config/atuin/config.toml atuin/config.toml

get-git: ##
	[ -f ~/.gitconfig ] && mv --backup=numbered ~/.gitconfig backups/ || true
	[ -f ~/.gitignore ] && mv --backup=numbered ~/.gitignore backups/ || true
	cp git/gitconfig ~/.gitconfig
	cp git/gitignore ~/.gitignore
put-git: ##
	cp ~/.gitconfig git/gitconfig
	cp ~/.gitignore git/gitignore
diff-git: ##
	-diff ~/.gitconfig git/gitconfig
	-diff ~/.gitignore git/gitignore

get-karabiner: ##
	mkdir -p ~/.config/karabiner
	[ -f ~/.config/karabiner.edn ] && mv --backup=numbered ~/.config/karabiner.edn backups/ || true
	cp karabiner/karabiner-seed.json ~/.config/karabiner/karabiner.json
	cp karabiner/karabiner.edn ~/.config/karabiner.edn
	goku
put-karabiner: ##
	cp ~/.config/karabiner.edn karabiner/karabiner.edn
diff-karabiner: ##
	-diff ~/.config/karabiner.edn karabiner/karabiner.edn

get-ghostty: ##
	mkdir -p ~/.config/ghostty
	[ -f ~/.config/ghostty/config ] && mv --backup=numbered ~/.config/ghostty/config backups/ || true
	cp ghostty/config ~/.config/ghostty/config
put-ghostty: ##
	cp ~/.config/ghostty/config ghostty/config
diff-ghostty: ##
	-diff ~/.config/ghostty/config ghostty/config

get-kitty:     ##
	mkdir -p ~/.config/kitty
	[ -f ~/.config/kitty/kitty.conf ] && mv --backup=numbered ~/.config/kitty/kitty.conf backups/ || true
	cp kitty/kitty.conf ~/.config/kitty/kitty.conf
	cp kitty/current-theme.conf ~/.config/kitty/current-theme.conf
	cp -r kitty/themes ~/.config/kitty/themes
put-kitty:     ##
	cp ~/.config/kitty/kitty.conf kitty/kitty.conf
	cp ~/.config/kitty/current-theme.conf kitty/current-theme.conf
	cp -r ~/.config/kitty/themes kitty/
diff-kitty:    ##
	-diff ~/.config/kitty/kitty.conf kitty/kitty.conf
	-diff ~/.config/kitty/current-theme.conf kitty/current-theme.conf

get-mise: ## Linux only: CLI tools that Homebrew installs on macOS, for machines without Homebrew or sudo
	mkdir -p ~/.config/mise
	[ -f ~/.config/mise/config.toml ] && mv --backup=numbered ~/.config/mise/config.toml backups/ || true
	cp mise/config.toml ~/.config/mise/config.toml
	command -v mise >/dev/null || curl -fsSL https://mise.run | sh
	PATH="$$HOME/.local/bin:$$PATH" mise install --yes
put-mise: ##
	cp ~/.config/mise/config.toml mise/config.toml
diff-mise: ##
	-diff ~/.config/mise/config.toml mise/config.toml

get-rex: ##
	mkdir -p ~/.config/rex
	[ -f ~/.config/rex/init.lua ] && mv --backup=numbered ~/.config/rex/init.lua backups/ || true
	[ -f ~/.config/rex/workspace.lua ] && mv --backup=numbered ~/.config/rex/workspace.lua backups/ || true
	[ -f ~/.config/rex/tab_picker.lua ] && mv --backup=numbered ~/.config/rex/tab_picker.lua backups/ || true
	[ -f ~/.config/rex/open_link.lua ] && mv --backup=numbered ~/.config/rex/open_link.lua backups/ || true
	cp rex/init.lua ~/.config/rex/init.lua
	cp rex/workspace.lua ~/.config/rex/
	cp rex/tab_picker.lua ~/.config/rex/
	cp rex/open_link.lua ~/.config/rex/
put-rex: ##
	cp ~/.config/rex/init.lua rex/init.lua
	cp ~/.config/rex/workspace.lua rex/
	cp ~/.config/rex/tab_picker.lua rex/
	cp ~/.config/rex/open_link.lua rex/
diff-rex: ##
	-diff ~/.config/rex/init.lua rex/init.lua
	-diff ~/.config/rex/workspace.lua rex/workspace.lua
	-diff ~/.config/rex/tab_picker.lua rex/tab_picker.lua
	-diff ~/.config/rex/open_link.lua rex/open_link.lua

get-skhd: ##
	mkdir -p ~/.config/skhd
	[ -f ~/.config/skhd/skhdrc ] && mv --backup=numbered ~/.config/skhd/skhdrc backups/ || true
	cp skhd/skhdrc ~/.config/skhd/skhdrc
put-skhd: ##
	cp ~/.config/skhd/skhdrc skhd/skhdrc
diff-skhd: ##
	-diff ~/.config/skhd/skhdrc skhd/skhdrc

get-starship:  ##
	[ -f ~/.config/starship.toml ] && mv --backup=numbered ~/.config/starship.toml backups/ || true
	cp starship/starship.toml ~/.config/starship.toml
put-starship:  ##
	cp ~/.config/starship.toml starship/starship.toml
diff-starship:  ##
	-diff ~/.config/starship.toml starship/starship.toml

get-tmux: ##
	mkdir -p ~/.config/tmux
	[ -f ~/.config/tmux/tmux.conf ] && mv --backup=numbered ~/.config/tmux/tmux.conf backups/ || true
	cp tmux/tmux.conf ~/.config/tmux/tmux.conf
	[ -d ~/.tmux/plugins/tpm ] || git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
	~/.tmux/plugins/tpm/bin/install_plugins
put-tmux: ##
	cp ~/.config/tmux/tmux.conf tmux/tmux.conf
diff-tmux: ##
	-diff ~/.config/tmux/tmux.conf tmux/tmux.conf

get-vim: ##
	[ -f ~/.vimrc ] && mv --backup=numbered ~/.vimrc backups/ || true
	cp vim/vimrc ~/.vimrc
put-vim: ##
	cp ~/.vimrc vim/vimrc
diff-vim: ##
	-diff ~/.vimrc vim/vimrc

get-yabai: ##
	mkdir -p ~/.config/yabai
	[ -f ~/.config/yabai/yabairc ] && mv --backup=numbered ~/.config/yabai/yabairc backups/ || true
	cp yabai/yabairc ~/.config/yabai/yabairc
put-yabai: ##
	cp ~/.config/yabai/yabairc yabai/yabairc
diff-yabai: ##
	-diff ~/.config/yabai/yabairc yabai/yabairc

get-zsh: ##
	[ -f ~/.zshrc ] && mv --backup=numbered ~/.zshrc backups/ || true
	cp zsh/zshrc ~/.zshrc
put-zsh: ##
	cp ~/.zshrc zsh/zshrc
diff-zsh: ##
	-diff ~/.zshrc zsh/zshrc
