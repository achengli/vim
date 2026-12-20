# Yassin's neovim setup

---

Neovim dotfiles with majority of code written in vimscript 😋 
> neovim@v.0.13.0

## Platforms

This setup is used in macos and opensuse tumbleweed. For macos I'm using neovim version fetched from homebrew
and for opensuse the version that zipper offers.

## Setup

This config is based on Plug vim for plugins and native lsp neovim, still there some Coc vim config files because 
I was using it recently.

To install vim plug, you must first go to the vim plug repository in github [Plug.vim](https://github.com/junegunn/vim-plug)
and then install Plug with the provided shell script command.

First time you run this neovim configuration it will raise plenty of errors but don't worry, you must escape all 
of them and execute `:PlugInstall`, then exit and enter again, check if your OS is not missing some dependencies needed by 
telescope.nvim.

> * PlugInstall to install new plugins
> * PlugClean to remove deleted plugins from the plug directory
> * PlugUpdate to update installed plugins

## Worspace tree
- init.vim Is the starting point.
- vim/          This directory has the vim logic for the configuration.
    - plug/     This has the plugins used
    - map.vim   This vim file has the mappings
    - opt.vim   This vim file has the editor options as syntax coloring and so.
    - conf.vim  This vim file has vim configuration for file extension rules and automatic commands.
    - lsp.vim   This vim file has the lsp configuration.
    - util.vim  Is the holder of missing native functions I need for other vim scripts and files tasks.
- after/plugin  This directory has the rc files, files that runs with vim startup and commonly are 
                attached with the plugin that the script name follows.
* The rest is not very important.

## Contributions

Due it's a personal repository it doesn't cover the acceptance of PR or contributions. Any
PR will be ignored, however thank you for your goodwill.

I made this repository open to inspire more than be some kind of neovim universal setup or framework, or something else.
