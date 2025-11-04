# 🌲 NvChad + Everforest + GitHub Copilot + Kitty Config

This repository contains my personal development setup:

- **Neovim** with **NvChad**
- **Everforest** color scheme
- **GitHub Copilot** enabled and integrated into completion
- **TypeScript (tsserver) LSP** already configured
- **Kitty terminal configuration** with matching theme

Clone this config on Linux *or* macOS and you're ready to code immediately.

---

## 🧰 Requirements

### Linux (Fedora)
```bash
sudo dnf install -y git neovim nodejs npm kitty
```

### macOS
```bash
brew install git neovim node kitty
```

## 🚀 Install

To install nvim run

```bash
git clone https://github.com/rahul-bharati/nvim ~/.config/nvim
```

### Sync plugin
```bash
nvim --headless "+Lazy! sync" +qa
```

### Login to copilot
```bash
nvim +"Copilot auth"
```

## Kitty Theme Setup

Link this repo's Kitty config to your system

```bash
mkdir -p ~/.config
ln -sf ~/.config/nvim/kitty ~/.config/kitty
```

Reload

```bash
Ctrl + Shift + F5
```


## 🫶 Credits

- [NvChad](https://github.com/NvChad/NvChadv)
- [Everforest](https://github.com/sainnhe/everforest)
- [GitHub Copilot](https://github.com/zbirenbaum/copilot.lua)
- [Kitty Terminal](https://sw.kovidgoyal.net/kitty/)


