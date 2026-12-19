-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Editor
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = false
vim.cmd("colorscheme habamax")
vim.opt.scrolloff = 8
vim.opt.mouse = "a"

-- Syntax highlighting
vim.cmd("syntax enable")

-- Veryl Language Server
vim.lsp.config("veryl", {
    cmd = { "/usr/local/bin/veryl-ls" },
    filetypes = { "veryl" },
    root_markers = { "Veryl.toml", ".git" },
})

vim.lsp.enable("veryl")

-- LSP diagnostics
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
})

-- LSP keymaps and completion
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local opts = { buffer = args.buf }
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)

        if client and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(
                true, client.id, args.buf,
                { autotrigger = true }
            )
        end
    end,
})
