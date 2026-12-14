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
  opts = {
    filesystem = {
      components = {
        name = function(config, node, state)
          local result = require('neo-tree.sources.common.components').name(config, node, state)
          if node:get_depth() == 1 and node.type == 'directory' then
            local branch = vim.system({ 'git', '-C', node.path, 'rev-parse', '--abbrev-ref', 'HEAD' }, { text = true }):wait()
            if branch.code == 0 then
              result.text = vim.fn.fnamemodify(node.path, ':t') .. ' (' .. vim.trim(branch.stdout) .. ')'
            end
          end
          return result
        end,
      },
    },
  },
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
