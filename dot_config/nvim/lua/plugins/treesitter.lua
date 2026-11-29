return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master", -- main is the incompatible rewrite; this config uses the legacy API
        build = function()
            require("nvim-treesitter.install").update({ with_sync = true })
        end,
        init = function()
            -- nvim 0.12 dropped `all = false`, so handlers now get lists of nodes, but
            -- nvim-treesitter's frozen master branch still expects single nodes.
            -- Remove this after migrating to the main branch.
            local query = require("vim.treesitter.query")
            for _, name in ipairs({ "add_directive", "add_predicate" }) do
                local add = query[name]
                query[name] = function(id, handler, opts)
                    if type(opts) == "table" and opts.all == false then
                        local legacy = handler
                        handler = function(match, ...)
                            local single = {}
                            for capture, nodes in pairs(match) do
                                single[capture] = type(nodes) == "table" and nodes[#nodes] or nodes
                            end
                            return legacy(single, ...)
                        end
                    end
                    return add(id, handler, opts)
                end
            end
        end,
        event = { "BufEnter" },
        dependencies = {
            -- Additional text objects for treesitter
            { "nvim-treesitter/nvim-treesitter-textobjects", branch = "master" },
        },
        config = function()
            ---@diagnostic disable: missing-fields
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "bash",
                    "c",
                    "css",
                    "gleam",
                    "graphql",
                    "html",
                    "javascript",
                    "json",
                    "lua",
                    "markdown",
                    "ocaml",
                    "ocaml_interface",
                    "prisma",
                    "tsx",
                    "typescript",
                    "vim",
                    -- "yaml", This is currently borked see: https://github.com/ikatyang/tree-sitter-yaml/issues/53
                },
                sync_install = false,
                highlight = {
                    enable = true,
                },
                indent = {
                    enable = true,
                    disable = { "ocaml", "ocaml_interface" },
                },
                autopairs = {
                    enable = true,
                },
                autotag = {
                    enable = true,
                },
                incremental_selection = {
                    enable = true,
                    keymaps = {
                        init_selection = "<c-space>",
                        node_incremental = "<c-space>",
                        scope_incremental = "<c-s>",
                        node_decremental = "<c-backspace>",
                    },
                },
                textobjects = {
                    select = {
                        enable = true,
                        lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
                        keymaps = {
                            -- You can use the capture groups defined in textobjects.scm
                            ["aa"] = "@parameter.outer",
                            ["ia"] = "@parameter.inner",
                            ["af"] = "@function.outer",
                            ["if"] = "@function.inner",
                            ["ac"] = "@class.outer",
                            ["ic"] = "@class.inner",
                        },
                    },
                    move = {
                        enable = true,
                        set_jumps = true, -- whether to set jumps in the jumplist
                        goto_next_start = {
                            ["]m"] = "@function.outer",
                            ["]]"] = "@class.outer",
                        },
                        goto_next_end = {
                            ["]M"] = "@function.outer",
                            ["]["] = "@class.outer",
                        },
                        goto_previous_start = {
                            ["[m"] = "@function.outer",
                            ["[["] = "@class.outer",
                        },
                        goto_previous_end = {
                            ["[M"] = "@function.outer",
                            ["[]"] = "@class.outer",
                        },
                    },
                },
            })
        end,
    },
}
