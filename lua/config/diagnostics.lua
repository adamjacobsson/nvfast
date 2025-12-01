vim.diagnostic.config({
  underline = false,
  virtual_text = false,
  severity_sort = true,
})

-- Dim "unused" diagnostics
vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", { link = "Comment" })
vim.api.nvim_set_hl(0, "DiagnosticUnused", { link = "Comment" })

local float_buf, float_win

local function close_diag()
  if float_win and vim.api.nvim_win_is_valid(float_win) then
    vim.api.nvim_win_close(float_win, true)
  end
  float_win = nil
end

local function show_single_diag()
  -- Only show in normal mode
  local mode = vim.api.nvim_get_mode().mode
  if mode:sub(1, 1) ~= "n" then
    close_diag()
    return
  end

  local bufnr = vim.api.nvim_get_current_buf()
  local pos = vim.api.nvim_win_get_cursor(0)
  local diags = vim.diagnostic.get(bufnr, { lnum = pos[1] - 1 })
  if not diags or #diags == 0 then
    close_diag()
    return
  end

  table.sort(diags, function(a, b)
    return a.severity < b.severity
  end)
  local msg = diags[1].message or ""
  local lines = vim.split(msg, "\n", { plain = true })

  if not float_buf or not vim.api.nvim_buf_is_valid(float_buf) then
    float_buf = vim.api.nvim_create_buf(false, true)
  end
  vim.api.nvim_buf_set_option(float_buf, "modifiable", true)
  vim.api.nvim_buf_set_lines(float_buf, 0, -1, false, lines)
  vim.api.nvim_buf_set_option(float_buf, "modifiable", false)

  local width = 0
  for _, l in ipairs(lines) do
    width = math.max(width, vim.fn.strdisplaywidth(l))
  end

  close_diag()
  float_win = vim.api.nvim_open_win(float_buf, false, {
    relative = "cursor",
    row = 1,
    col = 1,
    width = width,
    height = #lines,
    style = "minimal",
    border = "rounded",
    focusable = false,
  })
end

-- Show only the top diagnostic for the current line after CursorHold
vim.api.nvim_create_autocmd({ "CursorHold" }, {
  callback = show_single_diag,
})

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "InsertEnter", "BufLeave" }, {
  callback = close_diag,
})
