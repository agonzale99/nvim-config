# nvim-config
# Personal Neovim Configuration

A modular, lightweight and portable Neovim development environment built from scratch using Lua and lazy.nvim.

## Overview

The objective of this project is to build a personalised development environment capable of eventually replacing Visual Studio Code in my professional software development workflow.

Rather than relying on preconfigured Neovim distributions such as LazyVim or NvChad, this configuration is developed progressively to understand the underlying architecture, native functionality, plugin ecosystem and integration with external development tools.

The main design principles are:

- Modularity and separation of responsibilities.
- Preference for native Neovim functionality.
- Minimal and justified plugin dependencies.
- Consistent keyboard-driven workflow.
- Maintainability and reproducibility.
- Portability across Linux environments.
- Support for professional C development.

## Development Environment

The configuration is currently developed and tested in the following environment:

| Component | Environment |
|---|---|
| Operating system | CachyOS / Arch Linux |
| Desktop environment | KDE Plasma |
| Terminal emulator | Kitty |
| Shell | Fish |
| Editor | Neovim 0.13.0 |
| Configuration language | Lua |
| Plugin manager | lazy.nvim |
| Version control | Git and GitHub |
| Primary development language | C |

## Features

### Editor

- Relative and absolute line numbers.
- Persistent undo history.
- Configurable indentation.
- Case-sensitive and case-insensitive search.
- Window navigation and split management.
- Yank highlighting.
- Modular Lua configuration.
- Space-based leader key hierarchy.

### User Interface

- Catppuccin colour scheme.
- Lualine statusline.
- Nerd Font icons.
- Which-key shortcut discovery.

### File Management and Navigation

- Editable directory buffers through Oil.nvim.
- Fuzzy file searching.
- Project-wide text searching.
- Buffer navigation.
- Recent file navigation.
- Documentation searching.
- File previews through Telescope.

### Syntax Analysis

- Treesitter-based syntax highlighting.
- Automatic language parser installation.
- Structural code navigation.
- Syntax-aware text objects.
- Function and parameter selection.
- Treesitter-based code folding.

### Language Server Protocol

Native Neovim LSP integration without requiring Mason or nvim-lspconfig.

Currently configured for C and C++ development using clangd.

Supported functionality includes:

- Semantic code analysis.
- Go to definition and declaration.
- Find symbol references.
- Type navigation.
- Hover documentation.
- Function signature help.
- Project-wide symbol renaming.
- Automatic saving after semantic renaming.
- Code actions.
- Diagnostic navigation.
- Inline diagnostic messages.
- Document and workspace symbol searching.
- Telescope integration.

### Autocompletion

Autocompletion is provided by blink.cmp.

Available completion sources include:

- Language servers.
- Buffer contents.
- Filesystem paths.
- Snippets.

Additional features include fuzzy matching, automatic documentation previews and function signature help.

Custom snippets have not yet been implemented.

## Architecture

The configuration follows a modular architecture that separates native editor behaviour, language server configuration and plugin-specific functionality.

```text
~/.config/nvim/
├── init.lua
├── README.md
├── .gitignore
├── lazy-lock.json
│
├── lsp/
│   └── clangd.lua
│
└── lua/
    ├── core/
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── autocmds.lua
    │   └── lsp.lua
    │
    ├── config/
    │   └── lazy.lua
    │
    └── plugins/
        ├── colorscheme.lua
        ├── lualine.lua
        ├── which-key.lua
        ├── oil.lua
        ├── telescope.lua
        ├── treesitter.lua
        ├── treesitter-textobjects.lua
        └── blink.lua
```

### Configuration Responsibilities

| Path | Responsibility |
|---|---|
| `init.lua` | Configuration entry point |
| `lua/core/options.lua` | Native editor options |
| `lua/core/keymaps.lua` | General keyboard mappings |
| `lua/core/autocmds.lua` | General editor autocommands |
| `lua/core/lsp.lua` | Shared LSP behaviour, mappings and diagnostics |
| `lua/config/lazy.lua` | Plugin manager bootstrap and configuration |
| `lua/plugins/` | Independent plugin specifications |
| `lsp/` | Language-specific server configurations |
| `lazy-lock.json` | Plugin revision management |

### Configuration Loading

The configuration is loaded through the following entry point:

```lua
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("config.lazy")
require("core.lsp")

vim.lsp.enable("clangd")
```

The leader key is defined before loading mappings and plugins.

Plugin specifications are automatically discovered by lazy.nvim, while language server configurations are discovered through Neovim's native LSP configuration mechanism.

## Plugins

| Plugin | Responsibility |
|---|---|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin management |
| [Catppuccin](https://github.com/catppuccin/nvim) | Colour scheme |
| [Lualine](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [Which-key](https://github.com/folke/which-key.nvim) | Keyboard shortcut discovery |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | File icons |
| [Oil.nvim](https://github.com/stevearc/oil.nvim) | File and directory management |
| [Telescope](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy searching and navigation |
| [Plenary.nvim](https://github.com/nvim-lua/plenary.nvim) | Lua utility library |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Language parsers and syntax queries |
| [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) | Structural navigation and text objects |
| [blink.cmp](https://github.com/saghen/blink.cmp) | Autocompletion |

## External Dependencies

Some functionality relies on external executables rather than Neovim plugins.

| Dependency | Purpose |
|---|---|
| Git | Version control and plugin installation |
| curl | Downloading external resources |
| tar | Archive extraction |
| GCC | C compilation and parser compilation |
| Clang | C/C++ development tools |
| clangd | C/C++ language server |
| Tree-sitter CLI | Language parser generation |
| ripgrep | Project-wide text searching |
| fd | File searching |
| Bear | Compilation database generation |
| Make | Build automation |
| Nerd Font | Icon rendering |

### Arch Linux / CachyOS

Install the required system packages:

```bash
sudo pacman -S --needed \
    neovim \
    git \
    curl \
    tar \
    gcc \
    clang \
    tree-sitter-cli \
    ripgrep \
    fd \
    bear \
    make
```

A Nerd Font should also be installed and selected in the terminal emulator.

## Installation

### 1. Back up an existing configuration

If a Neovim configuration already exists:

```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

### 2. Clone the repository

Using SSH:

```bash
git clone git@github.com:agonzale99/nvim-config.git ~/.config/nvim
```

Alternatively, using HTTPS:

```bash
git clone https://github.com/agonzale99/nvim-config.git ~/.config/nvim
```

### 3. Start Neovim

```bash
nvim
```

The configuration automatically bootstraps lazy.nvim and installs the declared plugins.

Wait for plugin and Treesitter parser installation to complete.

To restore the plugin revisions recorded in `lazy-lock.json`, execute:

```vim
:Lazy restore
```

### 4. Verify the installation

```vim
:checkhealth
:checkhealth vim.lsp
:checkhealth nvim-treesitter
:checkhealth blink.cmp
```

## Keyboard Shortcuts

The leader key is `Space`.

### General

| Shortcut | Action |
|---|---|
| `Space w` | Save file |
| `Space q` | Quit window |
| `Esc` | Clear search highlighting |
| `Ctrl-h` | Move to left window |
| `Ctrl-j` | Move to lower window |
| `Ctrl-k` | Move to upper window |
| `Ctrl-l` | Move to right window |
| `Space sv` | Vertical split |
| `Space sh` | Horizontal split |

### File Management

| Shortcut | Action |
|---|---|
| `Space e` | Open Oil file explorer |
| `-` | Open parent directory |
| `Enter` | Open selected entry |
| `g.` | Toggle hidden files in Oil |
| `g?` | Display Oil shortcuts |

### Search and Navigation

| Shortcut | Action |
|---|---|
| `Space ff` | Find files |
| `Space fg` | Search project text |
| `Space fb` | Find buffers |
| `Space fh` | Search documentation |
| `Space fr` | Recent files |
| `Space fw` | Search word under cursor |
| `Space fs` | Find document symbols |
| `Space fS` | Find workspace symbols |
| `Space fl` | Find symbol references |
| `Space fd` | Find diagnostics |

### Treesitter

| Shortcut | Action |
|---|---|
| `]f` | Next function |
| `[f` | Previous function |
| `vaf` | Select entire function |
| `vif` | Select inner function |
| `yaf` | Copy entire function |
| `daf` | Delete entire function |
| `cif` | Change inner function |
| `via` | Select inner parameter |
| `vaa` | Select outer parameter |

### Code Folding

| Shortcut | Action |
|---|---|
| `za` | Toggle fold |
| `zc` | Close fold |
| `zo` | Open fold |
| `zM` | Close all folds |
| `zR` | Open all folds |
| `zj` | Next fold |
| `zk` | Previous fold |

### Language Server Protocol

| Shortcut | Action |
|---|---|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `grr` | Find references |
| `grn` | Rename symbol |
| `gri` | Go to implementation |
| `grt` | Go to type definition |
| `K` | Hover documentation |
| `Space cr` | Rename symbol |
| `Space ca` | Code actions |
| `Space ld` | Show diagnostic details |
| `Space ls` | Signature help |
| `]d` | Next diagnostic |
| `[d` | Previous diagnostic |
| `Ctrl-o` | Previous jump |
| `Ctrl-i` | Next jump |

### Autocompletion

| Shortcut | Action |
|---|---|
| `Ctrl-Space` | Show completion menu |
| `Ctrl-n` | Next suggestion |
| `Ctrl-p` | Previous suggestion |
| `Ctrl-y` | Accept suggestion |
| `Ctrl-e` | Dismiss completion |
| `Ctrl-b` | Scroll documentation up |
| `Ctrl-f` | Scroll documentation down |
| `Tab` | Next snippet placeholder |
| `Shift-Tab` | Previous snippet placeholder |

## C and C++ Development

Language intelligence is provided by clangd through Neovim's native LSP client.

For accurate project-wide analysis, clangd requires information about how each translation unit is compiled.

This information is provided through a compilation database:

```text
compile_commands.json
```

### Make-based Projects

Generate the compilation database using Bear:

```bash
make clean
bear -- make
```

Alternatively, force a complete build:

```bash
bear -- make -B
```

A complete build ensures that Bear can capture all compiler invocations.

### CMake-based Projects

CMake can generate a compilation database directly:

```bash
cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
```

With a supported CMake generator, the compilation database is generated inside the build directory.

It can be exposed at the project root using a symbolic link:

```bash
ln -s build/compile_commands.json compile_commands.json
```

### Troubleshooting clangd

Verify the language server installation:

```bash
clangd --version
```

Check the analysis of an individual source file:

```bash
clangd --check=main.c
```

Inspect active language servers inside Neovim:

```vim
:checkhealth vim.lsp
```

## Application Data and Portability

The configuration follows the XDG Base Directory conventions.

| Directory | Purpose |
|---|---|
| `~/.config/nvim/` | Version-controlled configuration |
| `~/.local/share/nvim/` | Installed plugins, parsers and application data |
| `~/.local/state/nvim/` | Persistent application state |
| `~/.cache/nvim/` | Regenerable cache data |

Only the configuration and plugin lockfile are version-controlled.

Downloaded plugins, compiled parsers, caches and application state are not included in the repository.

## Maintenance

### Plugin Management

```vim
:Lazy
:Lazy install
:Lazy update
:Lazy restore
:Lazy clean
```

### Treesitter

```vim
:TSInstall
:TSUpdate
:Inspect
:InspectTree
```

### General Troubleshooting

```vim
:checkhealth
:messages
```

Inspect the origin of a keyboard mapping:

```vim
:verbose nmap gd
```

### Version Control

Configuration changes should be committed incrementally using meaningful commit messages.

Conventional Commits are preferred:

```text
feat: add new functionality
fix: resolve a configuration issue
refactor: reorganise existing configuration
docs: update documentation
chore: perform maintenance
```

## Known Limitations

- Semantic rename autosave currently uses `:wall`, which saves all modified buffers, including unrelated changes.
- The rename handler depends on Neovim's LSP response handling implementation.
- Treesitter parser installation is asynchronous and may require waiting before opening supported files on a fresh installation.
- Treesitter folding configuration may require refinement for complex window and buffer workflows.
- Only clangd is currently configured as a language server.
- System dependencies must be installed manually.
- Compatibility with other Linux distributions and older Neovim versions has not been validated.
- Compatibility with the professional development environment has not yet been validated.

## Roadmap

### Core Configuration

- [x] Modular Lua configuration
- [x] Native editor options
- [x] Keyboard mappings
- [x] Autocommands
- [x] Plugin management
- [x] Plugin revision management
- [x] Colour scheme
- [x] Statusline
- [x] Shortcut discovery

### Navigation and File Management

- [x] Oil file explorer
- [x] Telescope fuzzy finder
- [x] Project-wide text searching
- [x] Buffer searching
- [x] Treesitter highlighting
- [x] Structural text objects
- [x] Structural code navigation
- [x] Code folding
- [ ] Advanced buffer management
- [ ] Project bookmarks and navigation
- [ ] Evaluate Harpoon

### Language Intelligence

- [x] Native LSP configuration
- [x] clangd integration
- [x] Compilation databases

