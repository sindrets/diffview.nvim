local api = vim.api
local group = "DiffviewDiffAddAsDelete"

describe("enhanced diff highlights", function()
  local original_delete
  local original_add_as_delete

  before_each(function()
    original_delete = api.nvim_get_hl(0, { name = "DiffDelete" })
    original_add_as_delete = api.nvim_get_hl(0, { name = group })
    api.nvim_set_hl(0, group, {})
  end)

  after_each(function()
    api.nvim_set_hl(0, "DiffDelete", original_delete)
    api.nvim_set_hl(0, group, original_add_as_delete)
  end)

  it("preserves a colorscheme's definition when updating diff colors", function()
    api.nvim_set_hl(0, "DiffDelete", { bg = "#443322", fg = "#abcdef" })
    api.nvim_set_hl(0, group, { bg = "#112233" })
    require("diffview").update_colors()
    assert.same({ bg = 0x112233 }, api.nvim_get_hl(0, { name = group, link = false }))
  end)

  it("inherits DiffDelete colors when the colorscheme leaves it undefined", function()
    api.nvim_set_hl(0, "DiffDelete", { bg = "#443322", bold = true })
    require("diffview").update_colors()
    local opts = { name = group, link = false }
    local get_delete = { name = "DiffDelete", link = false }
    assert.same(api.nvim_get_hl(0, get_delete), api.nvim_get_hl(0, opts))
    api.nvim_set_hl(0, "DiffDelete", { bg = "#445566" })
    assert.same(api.nvim_get_hl(0, get_delete), api.nvim_get_hl(0, opts))
  end)
end)
