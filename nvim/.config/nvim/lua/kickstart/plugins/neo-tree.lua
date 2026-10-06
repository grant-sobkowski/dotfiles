-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-tree/nvim-web-devicons', -- optional, but recommended
  },
  lazy = false, -- neo-tree will lazily load itself
  init = function()
    -- Called via `nvim -c NeotreeOnStartup` to show the sidebar on launch.
    -- Deferred past VimEnter so it doesn't race with the dashboard plugin
    -- for the initial window.
    vim.api.nvim_create_user_command('NeotreeOnStartup', function()
      vim.api.nvim_create_autocmd('VimEnter', {
        once = true,
        callback = function()
          vim.defer_fn(function()
            require('neo-tree.command').execute { action = 'show' }
          end, 50)
        end,
      })
    end, {})
  end,
}
