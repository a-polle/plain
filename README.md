# Plain

![Plain editing hypr/bindings.lua, its folder's files beside it](docs/plain.png)

Plain is Omarchy's text editor for config files: the editor you don't have to learn. Ctrl+S saves, Ctrl+Z undoes, Ctrl+F finds, and the window closes like any other. It follows Omarchy's theme, font and language, colors config, scripts, code and Markdown in the theme's palette, and keeps to one window and one file, with the folder's files beside it when you want them.

<table>
  <tr>
    <td><img src="docs/replace.png" alt="Find and replace"></td>
    <td><img src="docs/menu.png" alt="Rename, Duplicate and Delete for a file"></td>
  </tr>
  <tr>
    <td><img src="docs/rename.png" alt="Renaming a file"></td>
    <td><img src="docs/shortcuts.png" alt="Every shortcut, on F1"></td>
  </tr>
</table>

## Careful with files

A config file is read by a program that won't forgive a surprise, so Plain:

- **Saves atomically**, through a temporary file and a rename: a crash mid-save leaves the old file whole.
- **Never saves over a version you haven't seen.** It checks the file right before every save and asks if something else changed or deleted it.
- **Follows symlinks**, so linked configs stay linked, and asks if a link starts pointing somewhere else.
- **Gives back the same bytes** when you save without edits: line endings, byte-order mark and final newline as they were. The one exception, a file that mixes line endings, is pointed out when it opens.
- **Asks before writing in place** when replacing the file would lose hard links, its owner, special permission bits or extended attributes.
- **Opens only UTF-8 text**, so nothing is saved back damaged. Files that belong to root open read-only; edit them with `sudoedit`.

## Use

```sh
plain ~/.config/hypr/bindings.lua
plain +42 /etc/pacman.conf     # at line 42
plain ~/.config/hypr           # a folder, with its files beside the text
plain --tui /etc/pacman.conf   # in the terminal, as it is over SSH
EDITOR=plain git commit        # waits until the window closes
```

Plain runs in the foreground until its window closes, so it works as `$EDITOR`, `$VISUAL` and `$SUDO_EDITOR`.

## In a terminal

![Plain over SSH, with a word selected and the menu a right click opens](docs/terminal.png)

Over SSH, or without a display, Plain opens in the terminal it was started in: the same files, find bar and dialogs, the same keys and the same care with files. It takes its colors from the terminal, so it looks like the desktop you connect from, with nothing to set up on the server.

The mouse works as it does in the window: click, double-click and drag in the text, right-click for a menu, scroll, and drag files into folders. Copying puts the text on your own desktop's clipboard. Pasting takes it from there where the terminal lets it; if yours doesn't, use its own paste key. In tmux, `set -s get-clipboard request` lets it.

Some terminals send Ctrl+Shift+S as Ctrl+S, and tmux keeps Ctrl+B for itself, so there are other keys for those. F1 lists the ones that work where you are.

| Key | Action |
| --- | --- |
| F12 | Save as |
| Ctrl+Y | Redo |
| F6 | Move between files and text |
| F7 | New folder |
| F9 | Show or hide the files |
| Alt+Enter | Replace all, in the find bar |
| Alt and the underlined letter | Press a button in the bar about the file |

## Languages

Plain tells a language by the file's name, its extension or its first line, and colors it with the theme:

- **Config:** hyprlang, INI and other `key = value` files, TOML, JSON, YAML, KDL, Nix, Terraform.
- **Scripts:** shell, fish, PowerShell, Python, Ruby, Perl, Lua, Vim, Makefiles, CMake, Dockerfiles.
- **Code:** C, C++, C#, Java, Kotlin, Groovy, Scala, Dart, Swift, Go, Rust, Zig, JavaScript, TypeScript, JSX, QML, PHP, SQL, GraphQL, Protocol Buffers, GLSL, Haskell, Elixir, R, Julia, Lisp.
- **Text:** Markdown, MDX, HTML, ERB, Vue, Svelte, Astro, XML, CSS, SCSS, LaTeX, diffs, and git's commit messages and rebases.

What's inside of something else is colored as what it is: the script in a page, the Ruby in ERB, the shell in a Markdown fence or a GitHub workflow. Ctrl+/ comments it that way too.

A language is an entry in `src/language.cpp` and a sample in `tests/languages.txt`, with no library behind it.

## Vim keys

Alt+V turns Vim's keys on, in the window and in the terminal, and off again. They're off until you do, and Plain remembers. The footer says which mode you're in, and a click on that turns them off too.

They do what Neovim's do:

- **Moving:** `h` `j` `k` `l`, `w` `b` `e` `ge` and `W` `B` `E`, `0` `^` `$`, `gg` `G` `42G`, `f` `F` `t` `T` with `;` and `,`, `{` `}` `%`, `H` `M` `L`, `zz` `zt` `zb`, Ctrl+D and Ctrl+U, `/` `?` `n` `N` `*` `#`.
- **Changing:** `d` `c` `y` `>` `<` `gu` `gU` `g~`, and `gc` for comments, with any of those or twice for the line. `x` `s` `r` `~` `J` `D` `C` `Y`, `p` `P`, `u` and Ctrl+R, and `.` to do it again.
- **What the cursor is in:** `iw` `aw` `iW` `aW` `ip` `ap`, `i"` `a"` and the other quotes, `i(` `a(` and the other brackets.
- **Typing and selecting:** `i` `a` `I` `A` `o` `O`, `v` `V`.
- **Commands:** `:w` `:q` `:wq` `:x` `:q!` `:42`, `ZZ` `ZQ`.

Plain's own keys work in every mode, so Ctrl+S still saves and Ctrl+V still pastes. What you yank goes on the clipboard. What you delete doesn't, so it can't take the place of what you were about to paste.

Not here: selecting a block, macros, marks, named registers and `:s`. Ctrl+H finds and replaces.

## Files

Ctrl+B shows the files of the open file's folder, with the keys in them, and hides them again; opening Plain on a folder starts with them shown. Ctrl+Tab moves between the files and the text.

In the files, Enter opens a file, asking first about unsaved changes. F2 renames, Delete moves to the trash after asking, and right-click or Alt+Enter offers Rename, Duplicate and Delete. Ctrl+N and Ctrl+Shift+N make a new file or folder, and dragging onto a folder moves there; the open file follows a rename or move, edits and all. Ctrl+H shows hidden files, which show from the start inside a hidden folder like `~/.config/hypr`.

## Keyboard

| Key | Action |
| --- | --- |
| Ctrl+S / Ctrl+Shift+S | Save / save as |
| Ctrl+O / Ctrl+W | Open / close |
| Ctrl+N | New file in the files, or a new window without them (in a terminal, a new file) |
| Ctrl+Z / Ctrl+Shift+Z | Undo / redo |
| Ctrl+F / Ctrl+H | Find / find and replace, again to close |
| Enter / Shift+Enter, F3 / Shift+F3 | Next / previous match |
| Ctrl+G | Go to line |
| Page Up / Page Down | A screenful, with Shift selecting |
| Ctrl+/ | Comment or uncomment |
| Tab / Shift+Tab | Indent / outdent |
| Alt+Z | Word wrap |
| Alt+V | Vim keys on / off |
| Ctrl+Plus / Ctrl+Minus / Ctrl+0 | Text size |
| Ctrl+B / Ctrl+Tab | Show or hide the files / move between files and text |
| F1 | Every shortcut |

Text starts at the desktop's text size and follows it. The size you set with Ctrl+Plus and Ctrl+Minus, word wrap, on to start with, and Vim's keys, off to start with, are remembered in `~/.config/plain/settings.conf`. Nothing else is a setting.

## Install

Omarchy installs Plain as the `plain` package: `omarchy-pkg-add plain`.

## Build

Plain is C++ and Qt Quick, built with CMake.

```sh
bin/build      # build/plain
bin/test       # the tests, offscreen and in a terminal of their own
```

## License

MIT.
