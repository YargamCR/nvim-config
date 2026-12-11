Neovim Configuration

A personal Neovim development environment designed for productivity, simplicity, and a keyboard-driven workflow.

Primarily focused on Python, C++, and C#, with essential IDE features such as LSP, autocomplete, syntax highlighting, formatting, and Git integration.

<p align="center"> <img src="https://img.shields.io/badge/Neovim-0.13-57A143?style=flat-square&logo=neovim&logoColor=white" /> <img src="https://img.shields.io/badge/Platform-Ubuntu-E95420?style=flat-square&logo=ubuntu&logoColor=white" /> <img src="https://img.shields.io/badge/Config-Lua-2C2D72?style=flat-square&logo=lua&logoColor=white" /> </p>
Contents

    Overview
    Features
    Supported Languages
    Requirements
    Installation
    Keybindings
    Plugins
    Project Structure
    Workflow
    Roadmap
    License

Overview

The purpose of this configuration is to transform Neovim into a lightweight but powerful development environment.

The setup focuses on providing essential IDE functionality without unnecessary complexity or excessive plugins.
Features
Feature	Plugin
Plugin management	lazy.nvim
Colorscheme	Tokyo Night
File explorer	Neo-tree
Fuzzy finder	Telescope
Syntax highlighting	Treesitter
Language support	Native LSP
Autocomplete	nvim-cmp
Code formatting	Conform.nvim
Git integration	Gitsigns
Status line	Lualine
Supported Languages
Language	Language Server	Formatter
Python	Pyright	Ruff
C	Clangd	Clang-format
C++	Clangd	Clang-format
C#	OmniSharp	CSharpier
Requirements

    Ubuntu Linux
    Neovim 0.12+
    Git
    Python 3
    GCC / G++
    .NET SDK
    Tree-sitter CLI

Additional dependencies may be required by individual language servers and plugins.
Installation
1. Clone the repository

Back up your existing configuration if necessary:
bash

mv ~/.config/nvim ~/.config/nvim.backup

Clone the repository:
bash

git clone https://github.com/YOUR_USERNAME/nvim-config.git ~/.config/nvim

2. Launch Neovim
bash

nvim

Lazy.nvim will automatically bootstrap and install the configured plugins.

Synchronize plugins:
vim

:Lazy sync

3. Install language servers

Open Mason:
vim

:Mason

Install:

    pyright
    clangd
    omnisharp
    ruff
    csharpier

Make sure the corresponding compilers and runtimes are installed separately.
Keybindings

The leader key is Space.
Navigation
Shortcut	Action
Space + e	Toggle file explorer
Space + ff	Find files
Space + fg	Search project
Space + fb	Find open buffers
gd	Go to definition
gr	Find references
K	Show documentation
Code Actions
Shortcut	Action
Space + rn	Rename symbol
Space + ca	Code actions
Space + f	Format code
Editing
Shortcut	Action
i	Insert mode
Esc	Normal mode
u	Undo
Ctrl + r	Redo
dd	Delete line
yy	Copy line
p	Paste
Ctrl + s	Save
Window Management
Shortcut	Action
Ctrl + h	Move left
Ctrl + j	Move down
Ctrl + k	Move up
Ctrl + l	Move right
Ctrl + w, then >	Increase width
Ctrl + w, then <	Decrease width
Ctrl + w, then =	Equalize windows
Plugins
Plugin	Description
lazy.nvim	Plugin manager
tokyonight.nvim	Colorscheme
neo-tree.nvim	File explorer
telescope.nvim	Fuzzy finder
nvim-treesitter	Syntax highlighting
nvim-lspconfig	LSP configurations
mason.nvim	Tool installer
nvim-cmp	Autocomplete
conform.nvim	Code formatting
gitsigns.nvim	Git integration
lualine.nvim	Status line
Project Structure
text

nvim/
├── init.lua
├── lazy-lock.json
├── README.md
└── .gitignore

The configuration currently uses a single init.lua file. Modularization is planned as the configuration grows.
Workflow

My typical development workflow:

    Open a project in Neovim.
    Navigate files using Neo-tree.
    Search files and code using Telescope.
    Write code with LSP autocomplete.
    Navigate definitions and references.
    Format code using Conform.
    Run programs using the integrated terminal.
    Track changes using Git.

Roadmap

Future improvements:

    Debugging with nvim-dap.
    Improved terminal integration.
    Better code snippets.
    Advanced Git integration.
    Modular Lua configuration.
    Additional language support.
    Improved project management.

License

MIT License.

Feel free to fork, modify, and adapt this configuration to your own workflow.

<p align="center"> <i>Keep it simple. Keep it fast. Stay productive.</i> </p>
