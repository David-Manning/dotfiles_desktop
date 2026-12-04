# My Dotfiles

These are my dotfiles for Fedora Linux with Sway window manager. 
They work for me and my workflow. 
They may not work for you and your workflow. 
Dotfiles are very personal. 
I recommend against copying anyone's dotfiles directly and in favour of looking at the screenshots, reading the files, and deciding what would work for you. 
I also recommend looking at other people's dotfiles and see how they solve the same problems.

## Details

* **OS**: [Fedora](https://www.fedoraproject.org)
* **Window manager**: [Sway](https://www.github.com/swaywm/sway)
* **Status bar**: [Waybar](https://www.github.com/Alexays/Waybar)
* **Notifications**: [Dunst](https://www.github.com/dunst-project/dunst)
* **Terminal**: [Alacritty](https://www.github.com/alacritty/alacritty)
* **Editor**: [Neovim](https://www.github.com/neovim/Neovim)
* **IDE**: None
* **File manager**: [Yazi](https://www.github.com/sxyyazi/yazi)
* **Spotify client**: [spotify_player](https://www.github.com/aome510/spotify-player)
* **Browser**: Firefox
* **DB Client**: [Rainfrog](https://github.com/achristmascarl/rainfrog)
* **CSV Reader**: [csvlens](https://www.github.com/YS-L/csvlens)

## Screenshots

Basic state:
<img src="assets/screenshots/desktop_default.png" alt="Desktop Default" width="800">


Status bar:
<img src="assets/screenshots/status_bar.png" alt="Status Bar" width="800">

The date is centred on screen but appears off-centre here to keep all elements readable.

## Installation

See the [Fedora installation notes](docs/installation_fedora.md).

## Common Problems

### Stan Syntax Highlighting

If Stan syntax highlighting is not working, run these:

* Clone `https://github.com/WardBrian/tree-sitter-stan` into `~/software/tree-sitter-stan/`.
* Run `tree-sitter build --output ~/.local/share/nvim/site/parser/stan.so ~/software/tree-sitter-stan/grammars/stan/`.
* Run `install_stan_queries.zsh` to pull the `.scm` files.

To install treesitter, run `npm install -g tree-sitter-cli`.

## Licence

This project is licensed under the MIT Licence - see the [LICENSE](LICENSE) file for details.




