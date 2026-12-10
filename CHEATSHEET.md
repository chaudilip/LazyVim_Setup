# Neovim Cheatsheet - Devaslife Config

> Leader key = `Space`

---

## Modes

| Key | Action |
|-----|--------|
| `i` | Enter Insert mode (before cursor) |
| `a` | Enter Insert mode (after cursor) |
| `I` | Insert at beginning of line |
| `A` | Insert at end of line |
| `o` | New line below + Insert mode |
| `O` | New line above + Insert mode |
| `v` | Visual mode (character select) |
| `V` | Visual Line mode (select whole lines) |
| `Ctrl+v` | Visual Block mode (column select) |
| `Esc` | Back to Normal mode |
| `:` | Command mode |
| `R` | Replace mode |

---

## Cursor Movement

### Basic

| Key | Action |
|-----|--------|
| `h` | Left |
| `j` | Down |
| `k` | Up |
| `l` | Right |
| `0` | Beginning of line |
| `^` | First non-blank character |
| `$` | End of line |
| `gg` | Top of file |
| `G` | Bottom of file |
| `{number}G` | Go to line number |
| `%` | Jump to matching bracket `(){}[]` |
| `Ctrl+m` | Jumplist forward |

### Word Movement

| Key | Action |
|-----|--------|
| `w` | Next word start |
| `b` | Previous word start |
| `e` | Next word end |
| `ge` | Previous word end |
| `W` | Next WORD start (skips punctuation) |
| `B` | Previous WORD start |
| `E` | Next WORD end |

### Find on Line

| Key | Action |
|-----|--------|
| `f{char}` | Jump **to** next `char` |
| `F{char}` | Jump **to** previous `char` |
| `t{char}` | Jump **before** next `char` |
| `T{char}` | Jump **after** previous `char` |
| `;` | Repeat last f/t forward |
| `,` | Repeat last f/t backward |

### Scrolling

| Key | Action |
|-----|--------|
| `Ctrl+d` | Scroll half page down |
| `Ctrl+u` | Scroll half page up |
| `Ctrl+f` | Scroll full page down |
| `Ctrl+b` | Scroll full page up |
| `zz` | Center cursor on screen |
| `zt` | Cursor to top of screen |
| `zb` | Cursor to bottom of screen |

---

## Selection (Visual Mode)

| Key | Action |
|-----|--------|
| `v` | Start character selection |
| `V` | Start line selection |
| `Ctrl+v` | Start block/column selection |
| `viw` | Select inner word |
| `viW` | Select inner WORD |
| `vi"` | Select inside `"..."` |
| `vi'` | Select inside `'...'` |
| `vi(` | Select inside `(...)` |
| `vi{` | Select inside `{...}` |
| `vi[` | Select inside `[...]` |
| `vit` | Select inside HTML tag |
| `vap` | Select paragraph (with blank lines) |
| `vip` | Select inner paragraph |
| `Ctrl+a` | **Select all** (entire file) |
| `gv` | Re-select last visual selection |
| `o` | Jump to other end of selection (in visual) |

### Expand Selection Trick

```
viw   ->  select word
         press v again to deselect, or
         use o to jump to other end
```

---

## Multi-Cursor (vim-visual-multi)

Works like VS Code multi-cursor: make several cursors or selections, then every
key you press runs at all of them at once. Same keys in HTML, JSX/TSX, Rust, Go,
Python, anything.

### Start: create cursors

| Key | VS Code equivalent | Action |
|-----|--------------------|--------|
| `Ctrl+n` | `Ctrl+D` | Select word under cursor; press again to add the next occurrence |
| `\\A` | `Ctrl+Shift+L` | Select **all** occurrences of the word in the file |
| `Ctrl+Down` / `Ctrl+Up` | `Ctrl+Alt+Down/Up` | Add a cursor on the line below / above |
| `Ctrl+LeftClick` | `Alt+Click` | Add a cursor where you click |
| `Ctrl+RightClick` | - | Select the clicked word |
| `Shift+Right` / `Shift+Left` | `Shift+Arrow` | Start selecting character by character |
| `v` select text, then `Ctrl+n` | `Ctrl+D` on a selection | Use the selection as the pattern, add next match |
| `v` select text, then `\\A` | - | Select all occurrences of the selected text |
| `Ctrl+v` select a column, then `\\c` | Column selection | One cursor per line of the block |

> `\\` means press backslash twice (the plugin's leader key).

### While multi-cursor is active

| Key | Action |
|-----|--------|
| `n` / `N` | Add next / previous occurrence |
| `q` | Skip this occurrence and jump to the next |
| `Q` | Remove the cursor/selection you are on |
| `]` / `[` | Jump to next / previous cursor (to review them) |
| `Tab` | Switch between **cursor mode** (thin cursors) and **extend mode** (selections) |
| `u` / `Ctrl+r` | Undo / redo at all cursors |
| `Esc` | Exit multi-cursor |

### Move all cursors where you want them

In **cursor mode** every normal motion moves all cursors together:

| Key | Moves every cursor to |
|-----|-----------------------|
| `0` / `^` / `$` | Start / first character / end of its line |
| `w` `b` `e` | Next word / previous word / end of word |
| `f{char}` / `t{char}` | The next `char` on its line (for example `f>` or `f"`) |
| `h` `j` `k` `l` | One step left / down / up / right |

In **extend mode** the same motions grow or shrink every selection, and `o`
jumps to the other end of the selections.

### Type, change, copy, paste at every cursor

| Key | Action |
|-----|--------|
| `i` / `a` | Insert before / after each cursor (in extend mode: at the start / end of each selection) |
| `I` / `A` | Insert at the start / end of each line |
| `o` / `O` | Open a new line below / above each cursor |
| `c` | Change: replace each selection and type the new text |
| `d` / `x` | Delete each selection / character |
| `y` | Copy each selection separately |
| `p` / `P` | Paste; each cursor gets back its own copied text |
| `r{char}` `~` `J` | Replace character, toggle case, join lines |
| `S{char}` | Surround every selection (or the word under each cursor): `S"`, `S'`, `S)`, `S]` |
| `ciw` `ci"` `dw` `yiw` | Operators with text objects work in cursor mode |

Everything you type in Insert mode appears at all cursors live. Press `Esc` once
to leave Insert mode (cursors stay), and `Esc` again to exit multi-cursor.

### Examples

```
Rename a word in a few places (VS Code Ctrl+D)
  cursor on the word -> Ctrl+n, Ctrl+n, Ctrl+n ... (q to skip one)
  c -> type new name -> Esc Esc

Rename every occurrence in the file
  cursor on the word -> \\A -> c -> type new name -> Esc Esc

Add text at the end of several lines
  Ctrl+Down, Ctrl+Down -> A -> type -> Esc Esc

Add text in the middle of several lines (after the first ">")
  Ctrl+Down, Ctrl+Down -> f> -> a -> type -> Esc Esc

Add a prefix or suffix to a word everywhere
  Ctrl+n (repeat) -> i type prefix   or   a type suffix -> Esc Esc

Copy one piece of each line and paste it somewhere else on that line
  Ctrl+Down, Ctrl+Down -> move to the word (w / f{char})
  Tab (extend mode) -> e to select it -> y
  $ (or any motion) -> p

HTML / JSX: add the same attribute to several tags
  cursor on the first <li -> Ctrl+Down (repeat) -> e -> a -> type ' className="item"' -> Esc Esc

Rust / Go / Python: turn a column of names into struct fields or dict keys
  Ctrl+v select the column -> \\c -> A -> type ': String,' -> Esc Esc
```

### Wrap several words in quotes or brackets at once

With multi-cursor active, press `S` then the character to wrap with: `S"` gives
`"word"`, `S'` gives `'word'`, `S)` gives `(word)`, `S]` gives `[word]`,
`S}` gives `{word}`, `` S` `` gives `` `word` ``. If you only have thin cursors
(no highlighted selections), `S` wraps the word under each cursor.

How you select the words depends on where they are:

| Situation | Keys | Result |
|-----------|------|--------|
| The **same word** in several places | cursor on the word, `Ctrl+n` once per occurrence (or `\\A` for all), then `S"` | `foo + foo` -> `"foo" + "foo"` |
| **Different words on consecutive lines** | cursor on the first word, `Ctrl+Down` once per extra line, then `S"` | each line's word gets quoted |
| **Different words on one line**, e.g. `[foo, bar, baz, qux]` | cursor inside the brackets, `vi[`, then `\\/`, type `\w\+`, `Enter`, then `S"` | `["foo", "bar", "baz", "qux"]` |
| **Different words anywhere** | `Ctrl+LeftClick` on each word, then `S"` | each clicked word gets quoted |

```
Step by step for a list on one line:  [foo, bar, baz, qux]
  vi[        select everything inside the brackets  (vi( for parentheses, or v + motions)
  \\/        "find a pattern inside this selection"
  \w\+       the pattern: every word
  Enter      now each word is its own selection
  S"         wrap them all in quotes
  Esc        exit multi-cursor
```

Things that make it fail:

- Selecting with plain Visual mode (`v`): that is one selection, so `S"` wraps the whole stretch once.
- Pressing `Ctrl+n` on different words: it only adds more occurrences of the **first** word.
- `Ctrl+Down` skips lines shorter than the cursor's column; start from a column every line reaches.
- A Neovim session opened before the multi-cursor keys were added; quit and reopen it.

To edit the words instead of wrapping them, use `c` (retype), `i` (add at the start) or `a` (add at the end) while they are selected.

### Often faster than multi-cursor

| Keys | What it does |
|------|--------------|
| `*` then `cgn`, type, `Esc`, then `.` | Change the next match; `.` repeats on the following one, `n` skips |
| `Space cr` | LSP rename: renames the symbol correctly across all files |
| `Ctrl+v`, select column, `I` or `A`, type, `Esc` | Plain Vim column insert, no plugin |
| `:%s/old/new/gc` | Replace in the whole file with confirmation |
| `Space sr` | Search and replace across the project |

---

## Developer Navigation & Power Features

### Jump around code

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `Ctrl+o` | Jump **back** to where you were (use after `gd`) |
| `Ctrl+m` | Jump forward again |
| `gD` / `gI` / `gy` | Go to declaration / implementation / type definition |
| `gr` | List references |
| `]]` / `[[` | Next / previous reference of the symbol under the cursor |
| `]f` / `[f` | Next / previous function start |
| `]a` | Next parameter |
| `K` / `gK` | Hover docs / signature help |
| `Space ss` | Jump to a symbol in this file |
| `Space sS` | Jump to a symbol in the workspace |
| `gf` | Open the file path under the cursor (imports, includes) |
| `gx` | Open the URL or path under the cursor in the system app |
| `%` | Jump between matching brackets, and between opening and closing HTML/JSX tags |
| `g;` / `g,` | Go to previous / next place you edited |
| `` `. `` | Go to the last change |
| `Ctrl+^` | Switch to the previous file |

### Marks (bookmarks)

| Key | Action |
|-----|--------|
| `ma` | Set mark `a` at the cursor (lowercase = this file) |
| `mA` | Set global mark `A` (uppercase = works across files) |
| `'a` / `` `a `` | Jump to the line / exact position of mark `a` |
| `Space sm` | Pick a mark from a list |

### Files, buffers, project search

| Key | Action |
|-----|--------|
| `Space ff` or `;f` | Find files |
| `Space /` or `;r` | Grep the project |
| `Space sw` | Grep the word under the cursor (or the visual selection) |
| `Space fr` | Recent files |
| `Space ,` | Switch buffer |
| `H` / `L` | Previous / next buffer |
| `Space bd` / `Space bo` | Close this buffer / close all other buffers |
| `Space sr` | Search and replace across the project |
| `Space sk` | Search all keymaps (when you forget a shortcut) |
| `Ctrl+h` / `Ctrl+k` / `Ctrl+l` | Move to the left / upper / right window |
| `Ctrl+s` | Save |
| `Ctrl+/` | Toggle a floating terminal |
| `Space gg` | Lazygit |

### Code-aware text objects (treesitter)

Use after `d`, `c`, `y`, `v`, or `gc`:

| Text object | Meaning |
|-------------|---------|
| `af` / `if` | A whole function / its body |
| `ac` / `ic` | A whole class (struct, impl) / its body |
| `aa` / `ia` | An argument with its comma / just the argument |
| `ao` / `io` | A block, loop or `if` / its inside |
| `at` / `it` | An HTML/JSX tag with / without the tags |
| `ii` / `ai` | Same indentation level (good for Python) |
| `ag` | The whole file |

```
daf    delete the function you are in
yif    copy a function body
cia    change the argument under the cursor
dat    delete an HTML/JSX element
vat    select an element; press at again to grow to the parent
gcaf   comment out a whole function
```

### Editing tricks worth learning

| Key | Action |
|-----|--------|
| `.` | Repeat the last change (the single most useful key) |
| `qa` ... `q`, then `@a` | Record a macro into `a`, replay it (`10@a` = ten times, `@@` = again) |
| `V` select lines, `:norm @a` | Run a macro (or any keys) on every selected line |
| `:g/pattern/d` | Delete every line matching a pattern |
| `:g/pattern/norm A;` | Run keys on every matching line |
| `>` / `<` (visual), `>>` / `<<` | Indent / outdent |
| `=ap` / `gg=G` | Re-indent a paragraph / the whole file |
| `gcc` / `gc` (visual) | Toggle comment; understands JSX and embedded languages |
| `gUiw` / `guiw` | Uppercase / lowercase a word |
| `Alt+j` / `Alt+k` | Move the line or selection down / up |
| `"ayy`, `"ap` | Yank into / paste from a named register `a` |
| `:reg` | Show what is in every register |
| `p` then `[y` / `]y` | Cycle the paste through your yank history |
| `Ctrl+r "` (Insert mode) | Paste without leaving Insert mode |
| `Ctrl+w` (Insert mode) | Delete the word before the cursor |
| `Ctrl+o` + command (Insert mode) | Run one normal-mode command, stay in Insert |

### Errors, TODOs, quickfix

| Key | Action |
|-----|--------|
| `]d` / `[d` | Next / previous diagnostic |
| `]e` / `[e` | Next / previous error |
| `]w` / `[w` | Next / previous warning |
| `Space cd` | Show the diagnostic on this line |
| `]t` / `[t` | Next / previous TODO comment |
| `]q` / `[q` | Next / previous quickfix item (grep results, references) |
| `]x` / `[x` | Next / previous git merge conflict |

### HTML / React

| Key | Action |
|-----|--------|
| `cit` / `dit` / `yit` | Change / delete / copy the content of a tag |
| `dat` | Delete the whole element |
| `cst` | Rename a tag (opening and closing together), keeps attributes |
| `dst` | Remove the surrounding tag, keep its content |
| `ysiwt` | Wrap a word in a tag (asks for the tag name) |
| `V` select lines, `St` | Wrap the selected lines in a tag |
| `%` | Jump between `<div>` and its `</div>` |
| `ci"` | Change an attribute value |

---

## Text Objects (the `i` and `a` system)

Use with any operator: `d` (delete), `c` (change), `y` (yank), `v` (select)

| Text Object | Inner `i` (inside) | Around `a` (includes delimiters) |
|-------------|---------------------|----------------------------------|
| Word | `diw` delete word | `daw` delete word + space |
| WORD | `diW` | `daW` |
| Sentence | `dis` | `das` |
| Paragraph | `dip` | `dap` |
| `"double quotes"` | `di"` | `da"` |
| `'single quotes'` | `di'` | `da'` |
| `` `backticks` `` | `` di` `` | `` da` `` |
| `(parentheses)` | `di(` or `dib` | `da(` or `dab` |
| `{curly braces}` | `di{` or `diB` | `da{` or `daB` |
| `[brackets]` | `di[` | `da[` |
| `<angle>` | `di<` | `da<` |
| HTML tag | `dit` | `dat` |

### Examples

```
"hello world"     cursor inside ->  di"  ->  ""
"hello world"     cursor inside ->  da"  ->  (deleted entirely)
(foo, bar, baz)   cursor inside ->  di(  ->  ()
<div>content</div> cursor inside -> dit  ->  <div></div>
```

---

## Editing

### Basic Operations

| Key | Action |
|-----|--------|
| `x` | Delete character (doesn't affect register) |
| `r{char}` | Replace character under cursor |
| `~` | Toggle case of character |
| `J` | Join line below to current |
| `u` | Undo |
| `Ctrl+r` | Redo |
| `.` | Repeat last command |

### Delete

| Key | Action |
|-----|--------|
| `dd` | Delete entire line |
| `D` | Delete to end of line |
| `dw` | Delete word backwards (custom, preserves register) |
| `diw` | Delete inner word |
| `di"` | Delete inside quotes |
| `di(` | Delete inside parentheses |
| `dt{char}` | Delete until `char` |
| `d$` | Delete to end of line |
| `d0` | Delete to beginning of line |
| `Space d` | Delete without yanking (custom) |
| `Space D` | Delete to end without yanking (custom) |

### Change (delete + enter Insert mode)

| Key | Action |
|-----|--------|
| `S` | Change entire line (`cc` is remapped to comment in this config) |
| `C` | Change to end of line |
| `ciw` | Change inner word |
| `ci"` | Change inside quotes |
| `ci(` | Change inside parentheses |
| `ci{` | Change inside braces |
| `cit` | Change inside HTML tag |
| `ct{char}` | Change until `char` |
| `Space c` | Change without yanking (custom) |
| `Space C` | Change to end without yanking (custom) |

### Copy (Yank) & Paste

| Key | Action |
|-----|--------|
| `yy` | Yank (copy) line |
| `yiw` | Yank inner word |
| `yi"` | Yank inside quotes |
| `y$` | Yank to end of line |
| `p` | Paste after cursor |
| `P` | Paste before cursor |
| `Space p` | Paste from yank register (custom, after) |
| `Space P` | Paste from yank register (custom, before) |

> **Tip:** `Space p` always pastes what you *yanked*, even after deleting something. Normal `p` pastes whatever was last deleted/changed.

### Increment / Decrement

| Key | Action |
|-----|--------|
| `+` | Increment number under cursor (custom) |
| `-` | Decrement number under cursor (custom) |
| `Ctrl+x` | Decrement (dial.nvim: numbers, booleans, dates, let/const) |
| `Ctrl+a` (visual) | Increment the selection (dial.nvim) |

> In normal mode `Ctrl+a` is **select all** in this config, so use `+` to increment.

### Move Lines

| Key | Action |
|-----|--------|
| `Alt+Up` | Move current line up |
| `Alt+Down` | Move current line down |

---

## Surround (nvim-surround)

### Add Surround

| Keys | Before | After |
|------|--------|-------|
| `ysiw"` | `hello` | `"hello"` |
| `ysiw'` | `hello` | `'hello'` |
| `ysiw)` | `hello` | `(hello)` |
| `ysiw(` | `hello` | `( hello )` |
| `ysiw]` | `hello` | `[hello]` |
| `ysiw}` | `hello` | `{hello}` |
| `ysiw`` ` | `hello` | `` `hello` `` |
| `yss"` | `hello world` | `"hello world"` (entire line) |

> Closing bracket `)]}` = no spaces. Opening bracket `([{` = spaces inside.

### Change Surround

| Keys | Before | After |
|------|--------|-------|
| `cs"'` | `"hello"` | `'hello'` |
| `cs'(` | `'hello'` | `( hello )` |
| `cs({` | `(hello)` | `{ hello }` |
| `cs"<div>` | `"hello"` | `<div>hello</div>` |

### Delete Surround

| Keys | Before | After |
|------|--------|-------|
| `ds"` | `"hello"` | `hello` |
| `ds(` | `(hello)` | `hello` |
| `ds{` | `{hello}` | `hello` |
| `dst` | `<div>hello</div>` | `hello` |

### Visual Mode Surround

```
1. viw         (select word)
2. S"          (surround with quotes)

1. V           (select line)
2. S{          (surround with braces)
```

---

## Search & Replace

| Key | Action |
|-----|--------|
| `/pattern` | Search forward |
| `?pattern` | Search backward |
| `n` | Next match |
| `N` | Previous match |
| `*` | Search word under cursor (forward) |
| `#` | Search word under cursor (backward) |
| `:%s/old/new/g` | Replace all in file |
| `:%s/old/new/gc` | Replace all with confirmation |
| `:s/old/new/g` | Replace all in current line |
| `:IncRename` | Incremental rename (inc-rename.nvim) |

---

## Comments (NERDCommenter)

| Key | Action |
|-----|--------|
| `cc` | Comment current line / selection |
| `cu` | Uncomment current line / selection |

In visual mode, select lines first then `cc` / `cu`.

---

## Tabs

| Key | Action |
|-----|--------|
| `te` | New tab |
| `tc` | Close tab |
| `Tab` | Next tab |
| `Shift+Tab` | Previous tab |

---

## Windows / Splits

### Create

| Key | Action |
|-----|--------|
| `ss` | Horizontal split |
| `sv` | Vertical split |
| `Space t` | Open terminal |

### Navigate

| Key | Action |
|-----|--------|
| `sh` | Move to left window |
| `sj` | Move to down window |
| `sk` | Move to up window |
| `sl` | Move to right window |

### Resize

| Key | Action |
|-----|--------|
| `Ctrl+w <Left>` | Decrease width |
| `Ctrl+w <Right>` | Increase width |
| `Ctrl+w <Up>` | Increase height |
| `Ctrl+w <Down>` | Decrease height |
| `Ctrl+w =` | Equal size all windows |

---

## Telescope (Fuzzy Finder)

| Key | Action |
|-----|--------|
| `;f` | Find files (respects .gitignore) |
| `;r` | Live grep (search text in all files) |
| `\\` | List open buffers |
| `;t` | Help tags |
| `;;` | Resume last picker |
| `;e` | List diagnostics |
| `;s` | List Treesitter symbols |
| `;c` | LSP incoming calls |
| `sb` | File browser (current buffer dir) |
| `Space fP` | Find plugin files |

### Inside Telescope

| Key | Action |
|-----|--------|
| `Ctrl+n` / `Ctrl+p` | Next / Previous item |
| `Ctrl+u` | Scroll up 10 items (file browser) |
| `Ctrl+d` | Scroll down 10 items (file browser) |
| `Enter` | Open selected |
| `Esc` | Close telescope |
| `/` | Start typing (file browser, normal mode) |
| `N` | Create new file (file browser) |
| `h` | Go to parent dir (file browser) |

---

## LSP (Language Server)

### Navigation

| Key | Action |
|-----|--------|
| `gd` | Go to definition (Telescope) |
| `gr` | Go to references (Telescope) |
| `gi` / `gI` | Go to implementations |
| `gt` | Go to type definitions (Telescope) |
| `K` | Hover documentation |
| `Ctrl+j` | Go to next diagnostic |
| `Alt+e` | Open diagnostic float |

### Actions

| Key | Action |
|-----|--------|
| `Space ca` | Code action |
| `Space cr` | Rename symbol |
| `Space cf` | Format document |
| `Space i` | Toggle inlay hints |
| `:ToggleAutoformat` | Toggle auto-format on save |

---

## Git (gitsigns.nvim + git.nvim)

### Navigation

| Key | Action |
|-----|--------|
| `]c` | Next git hunk |
| `[c` | Previous git hunk |

### Hunk Actions

| Key | Action |
|-----|--------|
| `Space hs` | Stage hunk |
| `Space hr` | Reset hunk |
| `Space hS` | Stage entire buffer |
| `Space hR` | Reset entire buffer |
| `Space hp` | Preview hunk (popup) |
| `Space hi` | Preview hunk inline |
| `Space hb` | Blame line (full) |
| `Space hd` | Diff this file |
| `Space hD` | Diff against `~` (last commit) |
| `Space hq` | Send hunks to quickfix |
| `Space hQ` | Send ALL hunks to quickfix |

### Toggles

| Key | Action |
|-----|--------|
| `Space tb` | Toggle line blame |
| `Space tw` | Toggle word diff |

### Git Browser

| Key | Action |
|-----|--------|
| `Space gb` | Git blame window |
| `Space go` | Open in git repository (browser) |

### Text Object

| Key | Action |
|-----|--------|
| `ih` | Select git hunk (works with `d`, `y`, `v`) |

---

## Copilot

| Key | Action |
|-----|--------|
| `Ctrl+l` | Accept suggestion |
| `Alt+l` | Accept word |
| `Alt+Shift+l` | Accept line |
| `Alt+]` | Next suggestion |
| `Alt+[` | Previous suggestion |
| `Ctrl+]` | Dismiss suggestion |

---

## Completion (nvim-cmp / blink.cmp)

| Key | Action |
|-----|--------|
| `Ctrl+Space` | Trigger completion manually |
| `Tab` | Next completion item / expand snippet |
| `Shift+Tab` | Previous completion item |
| `Enter` | Confirm selection |
| `Ctrl+e` | Close completion menu |

---

## Buffers

| Key | Action |
|-----|--------|
| `Space th` | Close hidden buffers |
| `Space tu` | Close unnamed buffers |
| `Space bd` | Delete current buffer |

---

## File Explorer (Neo-tree / LazyVim default)

| Key | Action |
|-----|--------|
| `Space e` | Toggle file explorer |
| `Space E` | Toggle file explorer (cwd) |
| `sf` | Oil: floating explorer you edit like a buffer (`h` parent, `q` close, `:w` applies renames/deletes) |

---

## Zen Mode

| Key | Action |
|-----|--------|
| `Space z` | Toggle Zen Mode (distraction-free) |

---

## Refactoring

| Key | Action |
|-----|--------|
| `Space r` | Replace hex with HSL (normal mode) |
| `Space r` | Refactoring menu (visual mode, select code first) |
| `:Neogen` | Generate annotation/docstring |
| `:IncRename {new}` | Incremental rename |

---

## Diagnostics & Trouble

| Key | Action |
|-----|--------|
| `Space xx` | Toggle Trouble (diagnostics list) |
| `Space xw` | Workspace diagnostics |
| `Space xd` | Document diagnostics |
| `Space xl` | Location list |
| `Space xq` | Quickfix list |

---

## Mini.Bracketed (Jump with `[` and `]`)

| Key | Action |
|-----|--------|
| `[n` / `]n` | Previous / Next treesitter node |
| `[b` / `]b` | Previous / Next buffer |
| `[c` / `]c` | Previous / Next comment (or git hunk) |
| `[d` / `]d` | Previous / Next diagnostic |
| `[i` / `]i` | Previous / Next indent change |
| `[j` / `]j` | Previous / Next jump |
| `[l` / `]l` | Previous / Next location |
| `[o` / `]o` | Previous / Next oldfile |
| `[t` / `]t` | Previous / Next treesitter |
| `[u` / `]u` | Previous / Next undo |

---

## Common Workflows

### Rename a variable across the file

```
Option 1: Multi-cursor
  Ctrl+n  ->  Ctrl+n (repeat, or \\A for all)  ->  c  ->  type new name  ->  Esc Esc

Option 2: LSP rename
  Space cr  ->  type new name  ->  Enter

Option 3: Search & replace
  :%s/oldName/newName/g  ->  Enter
```

### Wrap a word in quotes/brackets

```
ysiw"       ->  word  ->  "word"
ysiw(       ->  word  ->  ( word )
ysiw)       ->  word  ->  (word)
```

### Change quotes type

```
cs"'        ->  "word"  ->  'word'
cs'`        ->  'word'  ->  `word`
```

### Delete surrounding brackets

```
ds(         ->  (word)  ->  word
ds"         ->  "word"  ->  word
```

### Change content inside brackets/quotes

```
ci"         ->  "old text"  ->  ""  (now in insert mode, type new text)
ci(         ->  (old text)  ->  ()  (now in insert mode)
ci{         ->  {old text}  ->  {}  (now in insert mode)
```

### Select and operate on a function call

```
vib         ->  select inside parentheses  foo(|this part|)
dib         ->  delete inside parentheses  foo()
cib         ->  change inside parentheses  foo(|cursor|)
```

### Move a block of code

```
V           ->  select lines with j/k
Alt+Up      ->  move block up
Alt+Down    ->  move block down
```

### Comment multiple lines

```
V           ->  select lines with j/k
cc          ->  comment them all
cu          ->  uncomment them all
```

### Quick find and open a file

```
;f          ->  type filename  ->  Enter
```

### Search text across all files

```
;r          ->  type search term  ->  select result  ->  Enter
```

### Stage specific git changes

```
]c / [c     ->  navigate to hunk
Space hp    ->  preview what changed
Space hs    ->  stage this hunk
```

---

## Code Folding

Your config uses Treesitter-based folding (`foldmethod=expr`), so folds follow code structure (functions, classes, blocks, etc.).

### Basic Folding

| Key | Action |
|-----|--------|
| `za` | **Toggle** fold under cursor (open/close) |
| `zo` | Open fold under cursor |
| `zc` | Close fold under cursor |
| `zO` | Open fold recursively (all nested folds too) |
| `zC` | Close fold recursively |
| `zR` | **Open ALL** folds in file |
| `zM` | **Close ALL** folds in file |
| `zA` | Toggle fold recursively |

### Fold Navigation

| Key | Action |
|-----|--------|
| `zj` | Move to next fold |
| `zk` | Move to previous fold |
| `[z` | Go to start of current fold |
| `]z` | Go to end of current fold |

### Fold Levels

| Key | Action |
|-----|--------|
| `zm` | Fold more (reduce fold level by 1) |
| `zr` | Fold less (increase fold level by 1) |
| `zM` | Close everything (level 0) |
| `zR` | Open everything (max level) |

### Fold Creation (manual)

| Key | Action |
|-----|--------|
| `zf{motion}` | Create fold over motion |
| `zf` (visual) | Fold selected lines |
| `zd` | Delete fold under cursor |
| `zE` | Delete all folds in file |

### Common Workflows

```
-- Collapse everything then expand what you need:
zM              close all folds
zo              open the one you need
zO              open it and all its children

-- Quick peek inside a function:
zc              close the function fold
za              toggle it back open

-- Working on a big file, hide everything except your section:
zM              close all
zr              open one level (shows top-level items)
zo              open the specific block you want

-- Fold a visual selection:
V (select lines) -> zf    creates a manual fold
```

---

## Save & Quit

| Key | Action |
|-----|--------|
| `:w` | Save |
| `:q` | Quit |
| `:wq` | Save and quit |
| `:q!` | Quit without saving |
| `:qa` | Quit all |
| `ZZ` | Save and quit (shortcut) |
| `ZQ` | Quit without saving (shortcut) |

---

## Useful Commands

| Command | Action |
|---------|--------|
| `:Lazy` | Open plugin manager |
| `:Mason` | Open LSP/tool installer |
| `:LspInfo` | Show active LSP servers |
| `:checkhealth` | Check Neovim health |
| `:ToggleAutoformat` | Toggle format on save |
| `:ZenMode` | Toggle distraction-free mode |
| `:IncRename {name}` | Rename symbol incrementally |
| `:Noice` | View message history |

---

## Key Reference: What Each Key Does

A plain description of every key, in Normal mode unless noted. Keys marked
*(custom)* behave differently in this config than in stock Vim.

### How shortcuts are built

Most shortcuts are small pieces joined together, so you rarely need to memorise them whole:

```
operator  +  [count]  +  motion or text object
   d            2            w              ->  d2w   delete two words
   c                         i"             ->  ci"   change inside quotes
   y                         af             ->  yaf   copy a whole function
```

- **Operator** = what to do (`d` delete, `c` change, `y` copy, `>` indent, `gc` comment, `gU` uppercase).
- **Motion** = where to go (`w`, `$`, `f,`, `G`). An operator acts from the cursor to where the motion lands.
- **Text object** = a thing around the cursor (`iw` word, `i"` inside quotes, `af` function). `i` = inside, `a` = around (includes the quotes/brackets/space).
- **Count** = repeat (`3j` three lines down, `5dd` delete five lines).
- Pressing an operator twice applies it to the line (`dd`, `yy`, `>>`).

### Modifier and prefix keys

| Key | What it means |
|-----|---------------|
| `Space` | The **leader** key. Starts most plugin shortcuts; pause after it and a menu shows what comes next |
| `Ctrl+x` | Hold Ctrl and press x |
| `Alt+x` | Hold Alt and press x |
| `g` | Prefix for "go to" and extra commands (`gd`, `gg`, `gc`, `gU`) |
| `z` | Prefix for folds and screen position (`za`, `zz`) |
| `[` / `]` | Prefix for "previous" / "next" something (`]d` next diagnostic) |
| `s` | *(custom)* Prefix for splits and windows (`ss`, `sv`, `sh`, `sf`) |
| `;` | *(custom)* Prefix for Telescope pickers (`;f`, `;r`); alone it still repeats `f`/`t` after a short pause |
| `t` | Jump before a character (`t,`); also *(custom)* `te` new tab, `tc` close tab |
| `\\` | Backslash twice: multi-cursor prefix (`\\A`); alone it lists open buffers |
| `"` | Choose a register (clipboard slot) for the next copy/paste: `"ayy` |
| `:` | Open the command line |

### Lowercase letters

| Key | What it does |
|-----|--------------|
| `a` | Insert **after** the cursor. Also "around" in text objects (`daw`) |
| `b` | Back to the start of the previous word |
| `c` | Change operator: delete, then enter Insert mode (`ciw`, `c$`) |
| `cc` | *(custom)* Comment the line or selection |
| `cu` | *(custom)* Uncomment the line or selection |
| `d` | Delete operator (`dd` line, `diw` word, `d$` to end of line). Deleted text is kept for pasting |
| `dw` | *(custom)* Delete the word **before** the cursor, without overwriting what you copied |
| `e` | Forward to the end of the word |
| `f{char}` | Jump onto the next `char` on this line |
| `g` | Prefix, see the `g` table below |
| `h` `j` `k` `l` | Left, down, up, right |
| `i` | Insert **before** the cursor. Also "inside" in text objects (`ci"`) |
| `m{a-z}` | Set a mark (bookmark) named with that letter |
| `n` | Next search match |
| `o` | Open a new line below and enter Insert mode. In Visual mode: jump to the other end of the selection |
| `p` | Paste after the cursor (or below, for whole lines) |
| `q{a-z}` | Start recording a macro into that letter; `q` again stops |
| `r{char}` | Replace the one character under the cursor |
| `s` | *(custom)* Window prefix: `ss` split, `sv` vertical split, `sh/j/k/l` move between windows, `sf` Oil, `sb` file browser |
| `t{char}` | Jump to just **before** the next `char` on this line |
| `u` | Undo |
| `v` | Start Visual mode (select characters) |
| `w` | Forward to the start of the next word |
| `x` | *(custom)* Delete the character under the cursor without touching what you copied |
| `y` | Yank (copy) operator (`yy` line, `yiw` word) |
| `z` | Prefix, see the `z` table below |

### Uppercase letters

| Key | What it does |
|-----|--------------|
| `A` | Insert at the **end** of the line |
| `B` / `W` / `E` | Like `b` / `w` / `e` but only whitespace separates words (skips punctuation) |
| `C` | Change from the cursor to the end of the line |
| `D` | Delete from the cursor to the end of the line |
| `F{char}` / `T{char}` | Like `f` / `t` but searching backwards |
| `G` | Go to the last line (`42G` goes to line 42) |
| `H` / `L` | *(custom)* Previous / next buffer (open file) |
| `I` | Insert at the first non-blank character of the line |
| `J` | Join the line below onto this one |
| `K` | Show documentation for the symbol under the cursor |
| `M` | Move the cursor to the middle of the screen |
| `N` | Previous search match |
| `O` | Open a new line above and enter Insert mode |
| `P` | Paste before the cursor (or above, for whole lines) |
| `R` | Replace mode: typing overwrites existing text |
| `S` | Clear the line and enter Insert mode. In Visual mode: surround the selection (`S"`) |
| `U` | In Visual mode: make the selection uppercase |
| `V` | Start Visual Line mode (select whole lines) |
| `X` | Delete the character before the cursor |
| `Y` | Yank from the cursor to the end of the line |
| `ZZ` / `ZQ` | Save and quit / quit without saving |

### Symbols and numbers

| Key | What it does |
|-----|--------------|
| `0` | Go to the very start of the line |
| `1`-`9` | A count for the next command (`3w`, `5j`) |
| `^` | Go to the first non-blank character of the line |
| `$` | Go to the end of the line |
| `%` | Jump to the matching bracket or HTML tag |
| `*` / `#` | Search forward / backward for the word under the cursor |
| `/` / `?` | Search forward / backward for text you type |
| `.` | Repeat the last change |
| `,` | Repeat the last `f`/`t` in the opposite direction |
| `+` / `-` | *(custom)* Increase / decrease the number under the cursor |
| `~` | Toggle upper/lower case of the character |
| `>` / `<` | Indent / outdent operator (`>>` line, `>ap` paragraph) |
| `=` | Auto-indent operator (`==` line, `gg=G` file) |
| `{` / `}` | Jump to the previous / next blank line (paragraph) |
| `(` / `)` | Jump to the previous / next sentence |
| `'a` / `` `a `` | Jump to mark `a` (line / exact position) |
| `@a` | Run the macro stored in `a` (`@@` repeats it) |
| `&` | Repeat the last `:s` substitution on this line |
| `Tab` / `Shift+Tab` | *(custom)* Next / previous tab in the top bar |
| `Enter` | Move down one line; confirms in menus and pickers |
| `Esc` | Back to Normal mode; cancels whatever is in progress |

### Ctrl and Alt keys

| Key | What it does |
|-----|--------------|
| `Ctrl+a` | *(custom)* Select the whole file. In Visual mode: increment |
| `Ctrl+x` | Decrement the number/boolean/date under the cursor |
| `Ctrl+n` | Start multi-cursor on the word under the cursor / add next occurrence |
| `Ctrl+Down` / `Ctrl+Up` | *(custom)* Add a cursor below / above |
| `Ctrl+v` | Visual Block mode (select a column) |
| `Ctrl+d` / `Ctrl+u` | Scroll half a page down / up |
| `Ctrl+f` / `Ctrl+b` | Scroll a full page down / up |
| `Ctrl+o` | Jump back to the previous location |
| `Ctrl+m` | *(custom)* Jump forward again |
| `Ctrl+r` | Redo |
| `Ctrl+s` | Save the file |
| `Ctrl+h` / `Ctrl+k` / `Ctrl+l` | Move to the window on the left / above / right |
| `Ctrl+j` | *(custom)* Go to the next diagnostic (error/warning) |
| `Ctrl+w` | Window command prefix (`Ctrl+w` + arrows resize, `Ctrl+w =` equalise, `Ctrl+w q` close) |
| `Ctrl+/` | Toggle a floating terminal |
| `Ctrl+^` | Switch to the previously edited file |
| `Ctrl+l` (Insert) | Accept the Copilot suggestion |
| `Ctrl+Space` (Insert) | Open the completion menu |
| `Alt+Up` / `Alt+Down`, `Alt+k` / `Alt+j` | Move the current line up / down |
| `Alt+e` | Show the diagnostic message under the cursor in a popup |

### `g` commands

| Key | What it does |
|-----|--------------|
| `gg` | Go to the first line |
| `gd` / `gD` | Go to definition / declaration |
| `gr` | List references |
| `gi` / `gI` | Go to implementation |
| `gt` / `gy` | Go to type definition |
| `gK` | Show the function signature |
| `gf` | Open the file whose path is under the cursor |
| `gx` | Open the URL or path under the cursor in the system app |
| `gv` | Reselect the last visual selection |
| `gc` + motion, `gcc` | Toggle comment (`gcap` paragraph, `gcc` line) |
| `gco` / `gcO` | Add a comment on a new line below / above |
| `gU` / `gu` + motion | Uppercase / lowercase (`gUiw`) |
| `g;` / `g,` | Go to the previous / next place you edited |
| `ge` | Back to the end of the previous word |
| `gsa` / `gsd` / `gsr` | Add / delete / replace surrounding (mini.surround; same job as `ys` / `ds` / `cs`) |

### `z` commands

| Key | What it does |
|-----|--------------|
| `zz` / `zt` / `zb` | Put the cursor line at the centre / top / bottom of the screen |
| `za` | Toggle the fold under the cursor |
| `zo` / `zc` | Open / close the fold |
| `zR` / `zM` | Open / close all folds |
| `zj` / `zk` | Move to the next / previous fold |

### `Space` (leader) groups

| Prefix | Group | Examples |
|--------|-------|----------|
| `Space f` | Files | `ff` find file, `fr` recent, `fn` new file |
| `Space s` | Search | `sg` grep, `sw` word under cursor, `ss` symbols, `sr` replace, `sk` keymaps |
| `Space b` | Buffers | `bd` close, `bo` close others, `bp` pin |
| `Space c` | Code | `ca` code action, `cr` rename, `cf` format, `cd` line diagnostic |
| `Space g` | Git | `gg` Lazygit, `gb` blame, `gd` diff, `gh` file history |
| `Space h` | Git hunks | `hs` stage, `hr` reset, `hp` preview |
| `Space x` | Lists | `xx` diagnostics, `xq` quickfix, `xt` TODOs |
| `Space u` | Toggles | `uw` wrap, `ul` line numbers, `uh` inlay hints, `uf` autoformat |
| `Space q` | Session | `qq` quit all, `qs` restore session |
| `Space w` | Windows | `wd` close window, `wm` zoom |
| `Space e` / `Space E` | Explorer | File tree at project root / current directory |
| `Space t` | Terminal | Open a terminal in the current window |
| `Space z` | Zen | Distraction-free mode |
| `Space p` / `Space P` | Paste | Paste what you last **copied** (ignores deletes) |
| `Space d` / `Space c` | No-copy | Delete / change without overwriting what you copied |
| `Space o` / `Space O` | New line | Blank line below / above without continuing a comment |
| `Space l` | Lazy | Plugin manager |
| `Space ,` / `Space /` | Quick | Switch buffer / grep the project |

### Insert mode keys

| Key | What it does |
|-----|--------------|
| `Esc` | Back to Normal mode |
| `Ctrl+w` | Delete the word before the cursor |
| `Ctrl+u` | Delete everything before the cursor on this line |
| `Ctrl+r` then a register | Paste from that register (`Ctrl+r "` = last copy) |
| `Ctrl+o` then a command | Run one Normal-mode command and return to Insert |
| `Tab` / `Shift+Tab` | Next / previous completion item |
| `Enter` | Confirm the selected completion |
| `Ctrl+e` | Close the completion menu |
| `Ctrl+Space` | Open the completion menu |
| `Ctrl+l` | Accept the Copilot suggestion |

### Visual mode keys

| Key | What it does |
|-----|--------------|
| `d` / `c` / `y` | Delete / change / copy the selection |
| `p` | Replace the selection with what you copied |
| `>` / `<` | Indent / outdent the selection |
| `o` | Jump to the other end of the selection |
| `iw`, `i"`, `af`, `at` ... | Grow the selection to that text object |
| `U` / `u` / `~` | Uppercase / lowercase / toggle case |
| `S{char}` | Surround the selection with quotes, brackets or a tag |
| `cc` / `cu` or `gc` | Comment / uncomment the selection |
| `Ctrl+n` | Multi-cursor: use the selection as the pattern |
| `I` / `A` (block mode) | Insert at the start / end of every selected line |
| `:` | Run a command on the selected lines only |
