Neovim Configuration

A personal, modular Neovim development environment built for productivity, simplicity, and a keyboard-driven workflow.

Designed primarily for Python, C++, and C#, with IDE-like features including LSP, autocomplete, syntax highlighting, code formatting, Git integration, and fuzzy finding.

<p align="center"> <img src="https://img.shields.io/badge/Editor-Neovim-57A143?style=for-the-badge&logo=neovim&logoColor=white" /> <img src="https://img.shields.io/badge/Platform-Ubuntu-E95420?style=for-the-badge&logo=ubuntu&logoColor=white" /> <img src="https://img.shields.io/badge/Language-Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white" /> </p>
Overview

The goal of this configuration is to transform Neovim into a lightweight yet powerful development environment without sacrificing performance or simplicity.

Instead of relying on a large IDE, this setup provides essential development tools directly inside the terminal.
Features

    Plugin Management: Lazy.nvim
    Colorscheme: Tokyo Night
    File Explorer: Neo-tree
    Fuzzy Finder: Telescope
    Syntax Highlighting: Treesitter
    Language Server Protocol: Native Neovim LSP
    Autocomplete: nvim-cmp
    Code Formatting: Conform.nvim
    Git Integration: Gitsigns
    Status Line: Lualine

Supported Languages
Language	LSP	Formatter	Main Toolchain
Python	Pyright	Ruff	Python
C	Clangd	Clang-format	GCC
C++	Clangd	Clang-format	G++
C#	OmniSharp	CSharpier	.NET SDK
Requirements

Before installing, make sure you have:

    Ubuntu Linux
    Neovim 0.12 or newer
    Git
    A C/C++ compiler
    Python 3
    .NET SDK
    Node.js (if required by your language servers)
    Tree-sitter CLI

Installation
1. Install Neovim

Install a recent version of Neovim.

Verify your installation:
bash

nvim --version

2. Back up your existing configuration
bash

mv ~/.config/nvim ~/.config/nvim.backup

Skip this step if you don't have an existing configuration.
3. Clone this repository
bash

git clone https://github.com/YOUR_USERNAME/nvim-config.git ~/.config/nvim

4. Launch Neovim
bash

nvim

Lazy.nvim will automatically install itself and load the plugins.

Synchronize plugins:
vim

:Lazy sync

5. Install language servers

Open Mason:
vim

:Mason

Install the following:

    pyright
    clangd
    omnisharp
    ruff
    csharpier

Make sure the required compilers, runtimes, and formatters are available on your system.
Keybindings

The leader key is set to Space.
File Navigation
Shortcut	Description
Space + e	Toggle file explorer
Space + ff	Find files
Space + fg	Search project contents
Space + fb	List open buffers
LSP & Code Navigation
Shortcut	Description
gd	Go to definition
gr	Find references
K	Show documentation
Space + rn	Rename symbol
Space + ca	Code actions
Editing
Shortcut	Description
i	Enter insert mode
Esc	Return to normal mode
u	Undo
Ctrl + r	Redo
dd	Delete line
yy	Copy line
p	Paste
Ctrl + s	Save file
Space + f	Format code
Window Management
Shortcut	Description
Ctrl + h	Move to left window
Ctrl + j	Move to lower window
Ctrl + k	Move to upper window
Ctrl + l	Move to right window
Plugin Overview
Plugin	Purpose
lazy.nvim	Plugin manager
tokyonight.nvim	Colorscheme
neo-tree.nvim	File explorer
telescope.nvim	Fuzzy finder
nvim-treesitter	Syntax highlighting
nvim-lspconfig	LSP configurations
mason.nvim	Language server installer
nvim-cmp	Autocomplete
conform.nvim	Code formatting
gitsigns.nvim	Git integration
lualine.nvim	Status line
Configuration Structure
text

nvim/
├── init.lua
├── lazy-lock.json
├── README.md
└── .gitignore

The configuration is currently maintained in a single init.lua file to keep things straightforward.

As the setup grows, it can be separated into modular Lua files.
Development Workflow

My typical workflow:

    Open a project using Neovim.
    Navigate files with Neo-tree.
    Search files and code using Telescope.
    Write code with LSP autocomplete.
    Navigate definitions and references.
    Format code using Conform.
    Run programs through the integrated terminal.
    Manage changes using Git.

Future Improvements

Planned additions:

    Debugging with nvim-dap
    Better terminal integration
    Improved snippets
    More advanced Git workflows
    Modular configuration structure
    Additional language support
    Improved project management

Philosophy

Keep it simple. Keep it fast. Stay productive.

This configuration is continuously evolving as I learn more about Neovim and improve my development workflow.

Feel free to explore, use, and adapt it.
License

MIT License.

Feel free to fork, modify, and use this configuration for your own development environment.

License

This configuration is available for anyone to use, modify, and improve.
