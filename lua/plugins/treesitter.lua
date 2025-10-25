return {
  {
    "nvim-treesitter/nvim-treesitter",
    version = "v0.9.2",  -- Last version that supports Neovim 0.9.x
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        -- Install parsers for languages you use
        ensure_installed = {
          "lua",
          "vim",
          "vimdoc",
          "javascript",
          "typescript",
          "python",
          "html",
          "css",
          "json",
          -- Add more languages as needed
        },
        
        -- Install parsers synchronously (only applied to ensure_installed)
        sync_install = false,
        
        -- Automatically install missing parsers when entering buffer
        auto_install = true,
        
        -- Enable syntax highlighting
        highlight = {
          enable = true,
          -- Disable for large files
          disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
              return true
            end
          end,
        },
        
        -- Enable indentation
        indent = {
          enable = true
        },
      })
    end
  }
}
