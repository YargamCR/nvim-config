Neovim Configuration

My personal Neovim configuration for a productive development environment on Ubuntu Linux.

Built primarily for Python, C++, and C#, with IDE-like features, code navigation, autocomplete, formatting, and syntax highlighting.

Features
Plugin Manager: Lazy.nvim
Colorscheme: Tokyo Night
File Explorer: Neo-tree
Fuzzy Finder: Telescope
Syntax Highlighting: Treesitter
Language Server Protocol: LSP
Autocomplete: nvim-cmp
Formatting: Conform.nvim
Git Integration: Gitsigns
Status Line: Lualine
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
A C compiler/build environment
Python 3
.NET SDK (for C#)
Node.js (if required by language servers)
Tree-sitter CLI
Installation
1. Install Neovim

Install a recent version of Neovim.

Check your version:

bash
nvim --version

2. Clone this repository

Back up your existing configuration first if necessary.

bash
git clone https://github.com/YOUR_USERNAME/nvim-config.git ~/.config/nvim

3. Open Neovim
bash
nvim


Lazy.nvim will bootstrap automatically.

Install the plugins:

vim
:Lazy sync

4. Install language servers

Open Mason:

vim
:Mason


Install:

pyright
clangd
omnisharp
ruff
csharpier

Make sure the corresponding language runtimes and compilers are installed on your system.

Keybindings

The leader key is Space.

File Navigation
Shortcut	Action
Space + e	Toggle Neo-tree
Space + ff	Find files
Space + fg	Search project
Space + fb	Find open buffers
Code Navigation
Shortcut	Action
gd	Go to definition
gr	Find references
K	Show documentation
Space + rn	Rename symbol
Space + ca	Code actions
Editing
Shortcut	Action
i	Insert mode
Esc	Normal mode
u	Undo
Ctrl + r	Redo
dd	Delete line
yy	Copy line
p	Paste
Ctrl + S	Save
Space + f	Format code
Window Management
Shortcut	Action
Ctrl + h	Move left
Ctrl + j	Move down
Ctrl + k	Move up
Ctrl + l	Move right
Project Structure
text
nvim/
├── init.lua
├── lazy-lock.json
├── .gitignore
└── README.md

Philosophy

The goal of this configuration is to keep Neovim lightweight, efficient, and comfortable for everyday programming.

Rather than recreating every feature of a traditional IDE, this setup focuses on essential development tools and a keyboard-driven workflow.

More improvements and features will be added over time.

License

This configuration is available for anyone to use, modify, and improve.
