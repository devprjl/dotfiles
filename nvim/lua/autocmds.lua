require "nvchad.autocmds"

-- Reload buffers changed on disk by other programs (e.g. Claude Code in another terminal),
-- even while nvim is unfocused. Gitsigns updates its signs when the buffer reloads.
-- Buffers with unsaved edits are not overwritten: nvim asks first.
vim.o.autoread = true
local reload_timer = vim.uv.new_timer()
reload_timer:start(1000, 1000, vim.schedule_wrap(function()
  -- :checktime is not allowed in the command-line window or while typing a command
  if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
    vim.cmd "checktime"
  end
end))

-- Quickfix / location lists: wrap long lines (wrap is off globally) so diagnostics read in full.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "qf",
  callback = function() vim.opt_local.wrap = true end,
})

-- Use the language server's folds when it has them: unlike indent folds, they include
-- the header line, so za works on the "function ..." line itself.
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not (client and client:supports_method("textDocument/foldingRange", args.buf)) then return end
    for _, win in ipairs(vim.fn.win_findbuf(args.buf)) do
      vim.wo[win][0].foldmethod = "expr"
      vim.wo[win][0].foldexpr = "v:lua.vim.lsp.foldexpr()"
    end
  end,
})
