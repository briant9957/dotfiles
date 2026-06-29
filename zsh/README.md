# Zsh setup

The shell setup in this repo is optional. The dotfiles installer adds guarded source blocks to `~/.zshrc`, but it does not install plugins, download files, or require Oh My Zsh.

## Prompt

Starship is supported as an optional prompt. It is not a zsh plugin, and it is only activated when the `starship` command is already installed.

Use this when Homebrew is available on the machine:

```sh
brew install starship
```

Run `./install.sh` from the repo once. It wires `~/.zshrc` to source `zsh/prompt.zsh`, which starts Starship only when the command exists.

If Starship is not installed, shell startup continues normally.

## Plugins

Recommended plugins:

- `zsh-autosuggestions`: suggests commands from history and completions as you type.
- `zsh-syntax-highlighting`: highlights valid and invalid shell input while typing.

`zsh-syntax-highlighting` should be sourced after other zsh plugins.

### Homebrew install

Use this when Homebrew is available on the machine:

```sh
brew install zsh-autosuggestions zsh-syntax-highlighting
```

Run `./install.sh` from the repo once. It wires `~/.zshrc` to source `zsh/plugins.zsh`, which loads these plugins only when the files exist.

### Manual Git install

Use this when Homebrew is unavailable but GitHub access is allowed:

```sh
mkdir -p ~/.zsh/plugins

git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/plugins/zsh-syntax-highlighting
```

Run `./install.sh` from the repo once. It wires `~/.zshrc` to source `zsh/plugins.zsh`, which loads these plugins only when the files exist.

## Shell setup

The installer adds these managed blocks to `~/.zshrc`:

```sh
# >>> dotfiles zsh plugins >>>
if [ -r "/Users/brianta/projects/dotfiles/zsh/plugins.zsh" ]; then
  source "/Users/brianta/projects/dotfiles/zsh/plugins.zsh"
fi
# <<< dotfiles zsh plugins <<<

# >>> dotfiles zsh prompt >>>
if [ -r "/Users/brianta/projects/dotfiles/zsh/prompt.zsh" ]; then
  source "/Users/brianta/projects/dotfiles/zsh/prompt.zsh"
fi
# <<< dotfiles zsh prompt <<<
```

If neither the plugins nor Starship are installed, the blocks do nothing and shell startup continues normally.

## Oh My Zsh

Oh My Zsh is optional. If you already use it, install custom plugins into `${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins` and enable them in the `plugins=(...)` list. Do not add Oh My Zsh only to use the two plugins above; direct sourcing is simpler and works with fewer dependencies.
