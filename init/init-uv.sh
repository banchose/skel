#!/usr/bin/env bash

# docker run -it -v ~/temp:/root/temp:ro -v ~/.bashrc:/root/.bashrc:ro -v ~/.inputrc:/root/.inputrc:ro  -v ~/gitdir/skel:/root/skel:ro bash bash
# mkdir gitdir;cd gitdir;git clone https://github.com/banchose/skel;cd ./skel;./disperse.sh

set -xuo pipefail

export PATH="$HOME/.local/cargo:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"

# For Alpine Linux
# if grep -q 'ID=alpine' /etc/os-release; then
#   apk update
#   apk add \
#     python3-dev py3-pip pipx \
#     rust cargo \
#     git make gcc musl-dev cmake ninja \
#     nmap gettext-dev curl tmux jq gawk sed grep iproute2
# fi
#
# # Amazon AWS
# if grep -q 'ID="amzn"' /etc/os-release; then
#   sudo yum update
#   sudo yum -y install \
#     git tmux jq bash-completion zip unzip \
#     ninja-build gcc cmake make gettext \
#     python3.13 python3.13-pip
# fi
#
# if [[ -n ${INST_RUST:-} ]]; then
#   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
#   # shellcheck source=/dev/null
#   source "$HOME/.cargo/env"
#   cargo install cargo-update fd-find ripgrep
# fi

## Install rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
# chargo installs
cargo install atac --locked # web tui
cargo install trippy --locked
cargo install dnsglobe --locked
cargo install nu --locked --features full
## Install uv
command -v uv >/dev/null 2>&1 || curl -LsSf https://astral.sh/uv/install.sh | sh
uv self update

# Simple tool installs
uv tool install jc
uv tool install yamllint
uv tool install mypy
uv tool install pyright
uv tool install httpie
uv tool install cfn-lint
uv tool install checkov
uv tool install pgcli
uv tool install mycli
uv tool install ftfy
uv tool install strip-tags
uv tool install psutils
uv tool install pycowsay
uv tool install html2text
uv tool install ruff
uv tool install black
uv tool install isort
uv tool install s3cmd
uv tool install speedtest-cli
uv tool install shell-functools
uv tool install posting
uv tool install litecli
uv tool install git-filter-repo
uv tool install cookiecutter
uv tool install sqlite-utils
uv tool install flake8
uv tool install twisted
uv tool install flask
uv tool install pylint
uv tool install django
uv tool install openai
uv tool install open-terminal
uv tool install csvkit
uv tool install visidata
uv tool install esptool
uv tool install ansible
uv tool install glances
uv tool install 'litellm[proxy]' --python 3.13

uv tool install ptpython \
  --with requests \
  --with httpx \
  --with flake8 \
  --with pyflakes \
  --with html2text \
  --with isort \
  --with posting \
  --with icecream \
  --with python-dateutil \
  --with cryptography \
  --with pendulum \
  --with httpx \
  --with networkx \
  --with uv \
  --with boto3

#
# uv tool install --upgrade --python 3.13 ipython \
uv tool install --upgrade ipython \
  --with boto3 \
  --with requests \
  --with sqlite-utils \
  --with boltons \
  --with psutils \
  --with pydantic \
  --with python-dateutil \
  --with cryptography \
  --with black \
  --with pendulum \
  --with ftfy \
  --with icecream \
  --with loguru \
  --with certifi \
  --with httpx \
  --with networkx \
  --with anthropic \
  --with esptool \
  --with numpy \
  --with ipython-extensions \
  --with httpie \
  --with uv \
  --with open-terminal
