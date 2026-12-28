return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            inlay_hints = { enabled = false },
            servers = {
                clangd = {
                    cmd = {
                        "clangd",
                        "--background-index",
                        "--clang-tidy",
                        "--header-insertion=iwyu",
                        "--completion-style=detailed",
                        "--function-arg-placeholders",
                        "--fallback-style=llvm",
                        "--header-insertion=never",
                    },
                },
                pyright = {
                    handlers = {
                        ["$/progress"] = function() end,
                    },
                    settings = {
                        python = {
                            analysis = {
                                typeCheckingMode = "off",
                            },
                        },
                    },
                },
                jdtls = {
                    settings = {
                        java = {
                            format = {
                                settings = {
                                    url = "https://raw.githubusercontent.com/google/styleguide/gh-pages/eclipse-java-google-style.xml",
                                    profile = "GoogleStyle",
                                },
                            },
                        },
                    },
                },
            },
        },
    },
    {
        "mfussenegger/nvim-lint",
        opts = {
            linters_by_ft = {
                markdown = false,
            },
        },
    },
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                cssls = {
                    on_attach = function(client, bufnr)
                        client.server_capabilities.hoverProvider = false
                    end,
                },
                css_variables = {
                    settings = {
                        cssVariables = {
                            lookupFiles = {
                                "**/*.css",
                                "**/*.scss",
                                "**/*.sass",
                                "**/*.less",
                            },
                        },
                    },
                },
            },
        },
    },
    {
        "folke/noice.nvim",
        optional = true,
        opts = function(_, opts)
            opts.routes = opts.routes or {}
            vim.list_extend(opts.routes, {
                {
                    filter = {
                        event = "lsp",
                        kind = "progress",
                        cond = function(message)
                            local client = vim.tbl_get(message.opts, "progress", "client")
                            local title = vim.tbl_get(message.opts, "progress", "title") or ""
                            return client == "jdtls"
                                and (
                                    title:find("Validate documents", 1, true) ~= nil
                                    or title:find("Publish Diagnostics", 1, true) ~= nil
                                    or title:find("Refresh Diagnostics", 1, true) ~= nil
                                )
                        end,
                    },
                    opts = { skip = true },
                },
                {
                    filter = {
                        event = "lsp",
                        kind = "progress",
                        find = "Validate documents",
                    },
                    opts = { skip = true },
                },
            })
        end,
    },
}
