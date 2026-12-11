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

Keybindings

The leader key is <kbd>Space</kbd>.

Keybindings

The leader key is <kbd>Space</kbd>.

Navigation

<table> <thead> <tr><th>Shortcut</th><th>Description</th></tr> </thead> <tbody> <tr><td><kbd>Space</kbd> + <kbd>e</kbd></td><td>Toggle file explorer</td></tr> <tr><td><kbd>Space</kbd> + <kbd>ff</kbd></td><td>Find files</td></tr> <tr><td><kbd>Space</kbd> + <kbd>fg</kbd></td><td>Search project</td></tr> <tr><td><kbd>Space</kbd> + <kbd>fb</kbd></td><td>Find open buffers</td></tr> <tr><td><kbd>gd</kbd></td><td>Go to definition</td></tr> <tr><td><kbd>gr</kbd></td><td>Find references</td></tr> <tr><td><kbd>K</kbd></td><td>Show documentation</td></tr> </tbody> </table>

Code Actions

<table> <thead> <tr><th>Shortcut</th><th>Description</th></tr> </thead> <tbody> <tr><td><kbd>Space</kbd> + <kbd>rn</kbd></td><td>Rename symbol</td></tr> <tr><td><kbd>Space</kbd> + <kbd>ca</kbd></td><td>Code actions</td></tr> <tr><td><kbd>Space</kbd> + <kbd>f</kbd></td><td>Format code</td></tr> </tbody> </table>

Editing

<table> <thead> <tr><th>Shortcut</th><th>Description</th></tr> </thead> <tbody> <tr><td><kbd>i</kbd></td><td>Enter insert mode</td></tr> <tr><td><kbd>Esc</kbd></td><td>Return to normal mode</td></tr> <tr><td><kbd>u</kbd></td><td>Undo</td></tr> <tr><td><kbd>Ctrl + r</kbd></td><td>Redo</td></tr> <tr><td><kbd>dd</kbd></td><td>Delete line</td></tr> <tr><td><kbd>yy</kbd></td><td>Copy line</td></tr> <tr><td><kbd>p</kbd></td><td>Paste</td></tr> <tr><td><kbd>Ctrl + s</kbd></td><td>Save</td></tr> </tbody> </table>

Window Management

<table> <thead> <tr><th>Shortcut</th><th>Description</th></tr> </thead> <tbody> <tr><td><kbd>Ctrl + h</kbd></td><td>Move left</td></tr> <tr><td><kbd>Ctrl + j</kbd></td><td>Move down</td></tr> <tr><td><kbd>Ctrl + k</kbd></td><td>Move up</td></tr> <tr><td><kbd>Ctrl + l</kbd></td><td>Move right</td></tr> <tr><td><kbd>Ctrl + w</kbd>, then <kbd>&gt;</kbd></td><td>Increase width</td></tr> <tr><td><kbd>Ctrl + w</kbd>, then <kbd>&lt;</kbd></td><td>Decrease width</td></tr> <tr><td><kbd>Ctrl + w</kbd>, then <kbd>=</kbd></td><td>Equalize windows</td></tr> </tbody> </table>

Plugins
Plugin Manager

<table> <tr><th>Plugin</th><th>Description</th></tr> <tr><td><code>lazy.nvim</code></td><td>Plugin manager</td></tr> </table>

Interface

<table> <tr><th>Plugin</th><th>Description</th></tr> <tr><td><code>tokyonight.nvim</code></td><td>Colorscheme</td></tr> <tr><td><code>neo-tree.nvim</code></td><td>File explorer</td></tr> <tr><td><code>lualine.nvim</code></td><td>Status line</td></tr> </table>

Navigation

<table> <tr><th>Plugin</th><th>Description</th></tr> <tr><td><code>telescope.nvim</code></td><td>Fuzzy finder</td></tr> </table>

Development Tools

<table> <tr><th>Plugin</th><th>Description</th></tr> <tr><td><code>nvim-treesitter</code></td><td>Syntax highlighting</td></tr> <tr><td><code>nvim-lspconfig</code></td><td>LSP configuration</td></tr> <tr><td><code>mason.nvim</code></td><td>Language server and tool installer</td></tr> <tr><td><code>nvim-cmp</code></td><td>Autocomplete</td></tr> <tr><td><code>conform.nvim</code></td><td>Code formatting</td></tr> </table>

Git

<table> <tr><th>Plugin</th><th>Description</th></tr> <tr><td><code>gitsigns.nvim</code></td><td>Git integration</td></tr> </table>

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
