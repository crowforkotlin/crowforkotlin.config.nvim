-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
vim.filetype.add({
  extension = {
    uts = "typescript",
    utss = "typescript",
    uvue = "vue",
  },
})

vim.treesitter.language.register("typescript", "uts")

-- neo-tree: revealed dotfiles/gitignored entries use `NeoTreeDotfile`.
-- Base it on the theme's Comment color, nudged away from the background so it
-- stays dimmer than normal names but is clearly readable. Recomputed on
-- ColorScheme so it follows matugen's palette (base46 also reloads with
-- `hi clear`, after which neo-tree would otherwise rebuild the group as #626262).
local function neo_tree_filtered_hl()
  local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  if not (comment and comment.fg) then
    vim.api.nvim_set_hl(0, "NeoTreeDotfile", { link = "Comment" })
    return
  end
  local step = 0.15
  local target = vim.o.background == "light" and 0 or 255
  local function mix(c)
    return math.floor(c + (target - c) * step + 0.5)
  end
  local r = math.floor(comment.fg / 0x10000) % 0x100
  local g = math.floor(comment.fg / 0x100) % 0x100
  local b = comment.fg % 0x100
  vim.api.nvim_set_hl(0, "NeoTreeDotfile", {
    fg = string.format("#%02x%02x%02x", mix(r), mix(g), mix(b)),
  })
end
neo_tree_filtered_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("user_neo_tree_filtered_hl", { clear = true }),
  callback = neo_tree_filtered_hl,
})
