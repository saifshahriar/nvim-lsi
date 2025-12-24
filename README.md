# Live Snippets Inserter (nvim-lsi)

**Live Snippets Inserter** is a lightweight Neovim plugin that allows you to
**insert algorithms and ready-made code snippets directly from within Neovim**,
perfect for competitive programming. With Telescope integration, you can quickly
browse and select snippets from a local snippets library and have them
automatically inserted into your templates under a predefined marker.

---

## Features

- Insert algorithms directly from within Neovim.
- Perfect for competitive programming workflows.
- Interactive selection via Telescope.
- Supports multiple languages: C++, C, Python, Lua, Java, Rust, Kotlin, Go.
- Customizable markers per language.
- Supports optional keybindings for quick snippet insertion.
- Fully configurable snippets folder.

---

## Installation

### Using lazy.nvim

```lua
require("lazy").setup({
    {
        "saifshahriar/nvim-lsi", -- GitHub repo
        ft = { "cpp" },          -- load for specific filetype or
        -- lazy = false,         -- always load on startup
        config = function()
            require("live-snippets-inserter").setup({
                snippet_dir = "~/code-library/", -- your snippets folder
                markers = {
                    cpp    = "// INSERT_LSI_SNIPPETS_HERE",
                    c      = "// INSERT_LSI_SNIPPETS_HERE",
                    py     = "# INSERT_LSI_SNIPPETS_HERE",
                    lua    = "-- INSERT_LSI_SNIPPETS_HERE",
                    java   = "// INSERT_LSI_SNIPPETS_HERE",
                    rust   = "// INSERT_LSI_SNIPPETS_HERE",
                    kotlin = "// INSERT_LSI_SNIPPETS_HERE",
                    go     = "// INSERT_LSI_SNIPPETS_HERE",
                },
            })
        end,
    },
})
```

---

## Usage

1. Add a **marker** in your competitive programming template. Example (C++):

```cpp
#include <bits/stdc++.h>
using namespace std;

// INSERT_LSI_SNIPPETS_HERE

int main() {
}
```

This inserts your selected boilerplate code under `// INSERT_LSI_SNIPPETS_HERE`

2. Inside Neovim run:

```vim
:InsertSnippet
```

3. Telescope will open your snippets folder. Navigate and select the snippet you
   want.
4. The snippet is automatically inserted **below the marker** in your buffer.

> Pro-tip: see below section ;)

---

## Keybindings (Optional)

You can create custom keybindings to insert snippets without typing the command:

```lua
vim.api.nvim_set_keymap(
    "n",
    "<leader>cs",
    ":InsertSnippet<CR>",
    { noremap = true, silent = true }
)
```

- `<leader>cs` will trigger snippet insertion via Telescope.
- Change the key combination to whatever works for you.

---

## Tips & Tricks for Competitive Programming

1. **Organize snippets per language** Keep your folder structured like:

```
~/code-library/
├── cpp/
│   ├── dsu.cpp
│   ├── segment_tree.cpp
```

2. **Use descriptive filenames** Helps you quickly find the right snippet in
   Telescope.

3. **Multi-snippet insertion** You can run `:InsertSnippet` multiple times to
   add several algorithms under the same marker.

4. **Custom markers per project** If you have multiple templates with different
   insertion points, define custom markers in your setup config:

```lua
markers = {
    cpp = "// ALGO_INSERT_HERE",
    py  = "# SNIPPET_INSERT_HERE",
}
```

5. **Combine with other CP tools** Works seamlessly with your favorite
   competitive programming template and fast input/output snippets.

---

## Supported Filetypes

- cpp, c, py, lua, java, rust, kotlin, go

> Markers are customizable per filetype.

---

## Pull Requests & Contributions

Contributions are welcome! If you have any suggestions, improvements, or bug
fixes, feel free to:

- Open a **Pull Request** on GitHub
- Submit **issues** or feature requests

---

## License

MIT License © Saif Shahriar <sh.saif at proton dot me>
