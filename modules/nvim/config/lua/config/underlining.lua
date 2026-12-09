local group = "@lsp.typemod.function.definition.python"

local function style_function_definitions()
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  hl.underline = true
  hl.bold = true
  vim.api.nvim_set_hl(0, group, hl)
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = style_function_definitions,
})

style_function_definitions()
