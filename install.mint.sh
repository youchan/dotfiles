if [ ! -d "$HOME/.rbenv" ]; then
  git clone https://github.com/sstephenson/rbenv.git ~/.rbenv
  git clone https://github.com/sstephenson/ruby-build.git ~/.rbenv/plugins/ruby-build
  git clone https://github.com/amatsuda/gem-src.git ~/.rbenv/plugins/gem-src
  eval "$(~/.rbenv/bin/rbenv init -)"
fi

apt update -y
apt install -y build-essential
apt install -y libssl-dev zlib1g-dev
apt install -y libbz2-dev libreadline-dev libsqlite3-dev wget curl llvm
apt install -y libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev
apt install -y zsh vim-gtk3 neovim tmux snapd
apt install -y fortune fortunes
apt install -y fd-find fzf ripgrep zoxide 7zip
curl -fsSL https://yazi-rs.github.io/builds/yazi-keyring.gpg | sudo tee /usr/share/keyrings/yazi-keyring.gpg >/dev/null
echo 'deb [signed-by=/usr/share/keyrings/yazi-keyring.gpg] https://yazi-rs.github.io/builds/ stable main' | sudo tee /etc/apt/sources.list.d/yazi.list >/dev/null
apt update -y && apt install -y yazi
