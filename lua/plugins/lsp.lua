return {
  "neovim/nvim-lspconfig",
  opts = {
    setup = {
      -- This function runs specifically for the pyright server
      pyright = function(_, opts)
        -- Intercept the diagnostic handler
        local base_handler = vim.lsp.handlers["textDocument/publishDiagnostics"]
        vim.lsp.handlers["textDocument/publishDiagnostics"] = function(err, result, ctx, config)
          -- Tag 1 is the 'Unnecessary' tag which causes the dimming
          if result and result.diagnostics then
            for _, diagnostic in ipairs(result.diagnostics) do
              if diagnostic.tags then
                diagnostic.tags = vim.tbl_filter(function(tag)
                  return tag ~= 1 -- 1 corresponds to 'Unnecessary'
                end, diagnostic.tags)
              end
            end
          end
          -- Pass the cleaned diagnostics back to the original handler
          base_handler(err, result, ctx, config)
        end
      end,
    },
    -- Ensure pyright is configured
    servers = {
      pyright = {
        settings = {
          python = {
            analysis = {
              -- Keep these as warnings so you know they are unused,
              -- but the filter above will stop the dimming effect.
              reportUnusedVariable = "warning",
              reportUnusedParameter = "warning",
            },
          },
        },
      },
    },
  },
}
