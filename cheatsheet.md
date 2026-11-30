# Neovim Keymap Board

Leader = `Space`.  `⌘` = Cmd, `⌥` = Option.  Press `Space` and wait for the which-key menu.
In this window: `/` search · `n` next match · `s` full list of ALL keymaps · `q` / `Esc` close

## VS Code-style ⌘ shortcuts

| Keys            | Action                                   |
|-----------------|------------------------------------------|
| `⌘S` / `Ctrl-S` | Save                                     |
| `⌘P`            | Go to file                               |
| `⌘⇧P`           | Command palette                          |
| `⌘⇧F`           | Search in project                        |
| `⌘⇧O`           | Go to symbol in file                     |
| `⌘/`            | Toggle comment                           |
| `⌘.`            | Quick fix / code action                  |
| `⌘B`            | Toggle sidebar file tree                 |
| `⌘J`            | Toggle terminal                          |
| `⌘⇧L`           | Select all occurrences (multi-cursor)    |
| `⌥⌘↓` / `⌥⌘↑`   | Add cursor below / above                 |

## Help

| Keys              | Action                                   |
|-------------------|------------------------------------------|
| `Space ?` / `Space f k` | Full list of every keymap (VS Code-style) |
| `:Cheatsheet`     | This keymap board                        |
| `Space f h`       | Search Neovim help                       |

## Files & Search

| Keys                     | Action                                |
|--------------------------|---------------------------------------|
| `Space f f`              | Find files                            |
| `Space f g`              | Grep text in project                  |
| `Space f w`              | Grep word under cursor                |
| `Space Space` / `Space f r` | Recent files                       |
| `Space f b` / `Space b b`| Open buffers                          |
| `Space f G`              | Git-tracked files                     |
| `Space f d`              | Diagnostics (problems)                |
| `Space /`                | Fuzzy search in current file          |
| `Space f /`              | Grep in open files                    |
| `Space s r`              | Resume last picker                    |
| `Space s s`              | All Telescope pickers                 |
| `Space s n`              | Search Neovim config files            |

Inside a picker: `Ctrl-n`/`Ctrl-p` move · `Enter` open · `Ctrl-v` vsplit · `Ctrl-x` split · `Ctrl-q` → quickfix

## File Explorers

| Keys                | Action                                      |
|---------------------|---------------------------------------------|
| `⌘B` / `Space E`    | Toggle sidebar tree (neo-tree)              |
| `Space g E`         | Sidebar: git changed files                  |
| `-`                 | Oil: open parent folder as editable buffer  |

Neo-tree: `a` add · `r` rename · `d` delete · `c` copy · `m` move · `P` preview · `H` hidden files · `l`/`h` open/close · `?` help
Oil: `Enter` open · `-` up · `g.` hidden files · `Ctrl-p` preview · edit text + `:w` to rename/create/delete

## Tabs / Buffers / Windows

| Keys                  | Action                                  |
|-----------------------|-----------------------------------------|
| `Shift-L` / `Shift-H` | Next / previous tab                     |
| `Space b j`           | Jump to tab by letter                   |
| `Space b d`           | Close buffer (keep window)              |
| `Space b o`           | Close other tabs                        |
| `Space b l` / `Space b r` | Close tabs left / right             |
| `Space b p`           | Pin tab                                 |
| `Space b <` / `Space b >` | Move tab left / right               |
| `Space b f`           | Format buffer                           |
| `Space b y`           | Copy file path                          |
| `Ctrl-h/j/k/l`        | Move between splits                     |
| `:vsplit` / `:split`  | Split vertically / horizontally         |

## Code (LSP)

| Keys                 | Action                                   |
|----------------------|------------------------------------------|
| `g d`                | Go to definition                         |
| `g D`                | Go to declaration                        |
| `g r`                | References                               |
| `g I`                | Implementation                           |
| `Space D`            | Type definition                          |
| `K`                  | Hover docs                               |
| `Ctrl-S` (insert)    | Signature help                           |
| `Space r n`          | Rename symbol                            |
| `Space c a` / `⌘.`   | Code action / quick fix                  |
| `Space d s`          | Document symbols                         |
| `Space w s`          | Workspace symbols                        |
| `Space e`            | Line diagnostics popup                   |
| `[d` / `]d`          | Previous / next diagnostic               |
| `Space q`            | Diagnostics → location list              |
| `Space t i`          | Toggle inlay hints                       |
| `Ctrl-o` / `Ctrl-i`  | Jump back / forward                      |
| `:FormatToggle`      | Toggle format-on-save (`!` = buffer)     |
| `:LspEslintFixAll`   | Fix all ESLint problems                  |
| `:Mason`             | Manage language servers & tools          |

## Completion (insert mode)

| Keys                   | Action                                   |
|------------------------|------------------------------------------|
| `Tab` / `Shift-Tab`    | Next / prev item (Tab accepts Copilot when menu closed) |
| `Enter` / `Ctrl-y`     | Accept                                   |
| `Ctrl-Space`           | Trigger completion                       |
| `Ctrl-b` / `Ctrl-f`    | Scroll docs                              |
| `Ctrl-l` / `Ctrl-h`    | Snippet: next / previous field           |

## AI

| Keys                  | Action                                   |
|-----------------------|------------------------------------------|
| `Space a c`           | Toggle Claude Code                       |
| `Ctrl-,`              | Focus Claude                             |
| `Space a s` (visual)  | Send selection to Claude                 |
| `Space a s` (tree/oil)| Add file to Claude                       |
| `Space a b`           | Add current buffer to Claude             |
| `Space a a` / `Space a d` | Accept / deny Claude's diff          |
| `Space a r` / `Space a C` | Resume / continue Claude session     |
| `Space a m`           | Select Claude model                      |
| `⌥l`                  | Copilot: accept suggestion               |
| `⌥w` / `⌥j`           | Copilot: accept word / line              |
| `⌥]` / `⌥[`           | Copilot: next / previous suggestion      |
| `Ctrl-]`              | Copilot: dismiss                         |
| `Space t c`           | Toggle Copilot auto-suggestions          |

## Git

| Keys                  | Action                                   |
|-----------------------|------------------------------------------|
| `Space g g`           | LazyGit                                  |
| `Space g f`           | LazyGit (current file's repo)            |
| `Space g l`           | LazyGit current file log                 |
| `Space g s`           | Changed files                            |
| `Space g c` / `Space g C` | Commits / buffer commits             |
| `Space g b`           | Branches (checkout)                      |
| `Space g S`           | Stash                                    |
| `Space g d`           | Diffview: working tree                   |
| `Space g m`           | Diffview: branch vs main (PR review)     |
| `Space g h` / `Space g H` | File history / branch history        |
| `Space g q`           | Close Diffview                           |
| `Space g x`           | Merge conflicts → quickfix               |
| `]c` / `[c`           | Next / previous hunk                     |
| `Space h s` / `Space h r` | Stage / reset hunk (also visual)     |
| `Space h S` / `Space h R` | Stage / reset buffer                 |
| `Space h p` / `Space h i` | Preview hunk (popup / inline)        |
| `Space h b` / `Space h B` | Blame line / blame file              |
| `Space h d` / `Space h D` | Diff vs index / vs last commit       |
| `Space h q`           | Hunks → quickfix                         |
| `Space t b`           | Toggle inline blame                      |
| `ih`                  | Text object: hunk (`vih`, `dih`)         |
| `co` `ct` `cb` `c0`   | Conflict: ours / theirs / both / none    |
| `]x` / `[x`           | Next / previous conflict                 |

## Debugging

| Keys                     | Action                               |
|--------------------------|--------------------------------------|
| `F5` / `Space d c`       | Start / continue                     |
| `⇧F5` / `Space d t`      | Stop                                 |
| `F9` / `Space d b`       | Toggle breakpoint                    |
| `Space d B`              | Conditional breakpoint               |
| `F10` / `Space d n`      | Step over                            |
| `F11` / `Space d i`      | Step into                            |
| `⇧F11` / `Space d o`     | Step out                             |
| `Space d l`              | Run last                             |
| `Space d u`              | Toggle debug UI                      |
| `Space d e`              | Evaluate expression                  |
| `Space d r`              | Toggle REPL                          |

## Terminal

| Keys                    | Action                                 |
|-------------------------|----------------------------------------|
| `⌘J` / `Ctrl-T` / `Space t t` | Toggle floating terminal         |
| `Space t 1/2/3`         | Terminal 1 / 2 / 3                     |
| `Space t f/h/v`         | Float / horizontal / vertical terminal |
| `Esc`                   | Terminal → normal mode                 |
| `Ctrl-h/j/k/l`          | Leave terminal to another window       |

## Editing

| Keys                     | Action                                 |
|--------------------------|----------------------------------------|
| `gcc` / `gc` (visual)    | Comment line / selection               |
| `Ctrl-N`                 | Multi-cursor: add next match           |
| `q` / `Q` (multi-cursor) | Skip match / remove cursor             |
| `⌥j` / `⌥k` (visual)     | Move lines down / up                   |
| `<` / `>` (visual)       | Indent, keep selection                 |
| `saiw"`                  | Surround word with `"`                 |
| `sd"` / `sr"'`           | Delete / replace surrounding           |
| `ci"` `da(` `yif` `vaa`  | Inside/around quotes, parens, functions, args |
| `*` then `cgn` then `.`  | Change word, repeat on next matches    |
| `Esc`                    | Clear search highlight                 |
| `u` / `Ctrl-r`           | Undo / redo                            |
