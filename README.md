# Neovim config

A minimal, keyboard-driven Neovim setup that looks like an IDE but starts in a few milliseconds.
Built for PHP/Laravel, Blade, Vue, React/Next, TypeScript and Tailwind.

**Principles**

- Always opens straight into the editor: no dashboard, no sidebar, no splash (`nvim .` included).
- The file explorer is a floating window that only appears on demand and closes when you open a file.
- Few plugins, lazy-loaded. Config cost at startup is ~18 ms.
- No `⌘`/`⌥` keymaps, so the terminal (Warp) never intercepts them. Everything starts with `Space`.
- Format on save only with the formatters a project actually uses (Prettier config, Laravel/Pint), so
  unrelated repos (e.g. WordPress) are never reformatted by surprise.

## Requirements

- Neovim 0.12+
- A Nerd Font (JetBrains Mono Nerd Font) set as the terminal font
- Git, Node.js, PHP + Composer (for Pint)
- `brew install ripgrep fd tree-sitter-cli`

## Install

```bash
git clone git@github.com:arturomsoberanes/nvim.git ~/.config/nvim
cd ~/.config/nvim && nvim --headless -c "luafile scripts/install.lua"
```

The script installs plugins, treesitter parsers, language servers and formatters, then exits.

## Keymaps

`Space` is the leader key. Press it and wait to see every available shortcut (which-key).

| Action | Keys | IntelliJ equivalent |
| --- | --- | --- |
| Search everywhere | `Space Space` | `⇧⇧` |
| Find file | `Space pp` / `Space ff` | `⌘⇧O` |
| Find text in project | `Space fg` | `⌘⇧F` |
| Find word under cursor | `Space fw` | |
| Recent files / open files | `Space fr` / `Space ob` | `⌘E` |
| File explorer (floating) | `Space nt` | `⌘1` |
| Symbols in file / project | `Space fs` / `Space fS` | `⌘F12` |
| Commands | `Space fc` | `⌘⇧A` |
| Go to definition / implementation / type | `gd` / `gi` / `gy` | `⌘B` / `⌥⌘B` |
| Find usages | `gr` | `⌥F7` |
| Documentation | `K` | `F1` |
| Rename symbol | `Space rn` | `⇧F6` |
| Quick fix / code action | `Space ca` | `⌥↵` |
| Format file / selection | `Space cf` (also on save) | `⌥⌘L` |
| Toggle format on save | `Space uf` | |
| Toggle comment | `gcc` / `Space cc` | `⌘/` |
| Problems in project / file | `Space xx` / `Space xb` | `⌘6` |
| Next / previous problem | `]g` / `[g` | `F2` |
| Problems on this line | `Space cd` | |
| Next / previous git change | `]h` / `[h` | |
| Preview / stage / undo change | `Space gp` / `Space ga` / `Space gr` | |
| Blame line / inline blame | `Space gb` / `Space gB` | Annotate |
| Changed files / git log / file history | `Space gs` / `Space gl` / `Space gL` | `⌘0` |
| Open on GitHub | `Space go` | |
| Jump anywhere on screen | `ss` | |
| Surround (add / change / delete) | `ys` / `cs` / `ds`, `S` in visual | |
| Move selection up / down | `K` / `J` in visual | `⌥⇧↑` / `⌥⇧↓` |
| Previous / next open file | `Shift h` / `Shift l` | `⌘⇧[` / `⌘⇧]` |
| Close file / close others | `Space bd` / `Space bo` | `⌘W` |
| Move between splits | `Ctrl h/j/k/l` | |
| Split vertically / resize | `Space v` / `Space >` `Space <` | |
| Save / close window | `Space w` / `Space q` | `⌘S` |
| Append `;` to line | `Space ;` | |
| Exit insert mode | `jj` | |
| Plugins / tools | `Space pi` / `Space pm` | |

Completion: `Tab` / `Shift Tab` to move, `Enter` to accept. Emmet abbreviations (`div.card>p`) appear in
the completion menu in HTML, CSS, JSX, Vue and Blade.

## Language support

| Language | Server | Formatter (on save) |
| --- | --- | --- |
| PHP / Laravel | intelephense | Pint, only in Laravel projects (`artisan` or `pint.json`) |
| Blade | emmet | blade-formatter, only in Laravel projects |
| TypeScript / JavaScript / React / Next | vtsls, eslint | Prettier, only with a Prettier config |
| Vue | vue_ls + vtsls | Prettier, only with a Prettier config |
| Tailwind | tailwindcss, only in projects that use it | |
| HTML / CSS / JSON | html, cssls, jsonls, emmet | Prettier, only with a Prettier config |
| Lua | lua_ls | stylua |

Add languages in [lua/config/tooling.lua](lua/config/tooling.lua), then run the install script again.
A project's `.editorconfig` always takes precedence over the indentation defaults.

## Warp setup

1. **Settings → Appearance → Text**: set the font to *JetBrainsMono Nerd Font*.
2. Copy the theme: `cp extras/warp/tokyonight_moon.yaml ~/.warp/themes/`, then pick
   **Settings → Appearance → Themes → Tokyo Night Moon**.

## Structure

```
init.lua                 entry point
lua/config/options.lua   editor options
lua/config/keymaps.lua   general keymaps
lua/config/autocmds.lua  autocommands (editor-first startup, yank highlight, ...)
lua/config/lazy.lua      plugin manager bootstrap
lua/config/tooling.lua   parsers, language servers and formatters to install
lua/plugins/*.lua        one file per area: ui, snacks, editor, treesitter, lsp, completion, format
scripts/install.lua      headless installer for a new machine
extras/warp/             Warp theme
```
