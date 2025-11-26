local M = {}

-- labels for your tabs
local tabs = {
  { id = "filesystem", label = "FILES", icon = " " },
  { id = "git_status", label = "GIT", icon = " " },
  { id = "buffers",    label = "BUFFERS", icon = "󰈙 " },
}

--- Render top bar
local function render_tabs(current)
  local line = ""
  for _, tab in ipairs(tabs) do
    if tab.id == current then
      line = line .. "%#NeoTreeTabActive#" .. " " .. tab.icon .. tab.label .. " "
    else
      line = line .. "%#NeoTreeTabInactive#" .. " " .. tab.icon .. tab.label .. " "
    end
  end
  return line
end

--- Setup the top bar with highlight groups
local function setup_highlights()
  vim.api.nvim_set_hl(0, "NeoTreeTabActive",   { fg = "#ffffff", bg = "#3b4261", bold = true })
  vim.api.nvim_set_hl(0, "NeoTreeTabInactive", { fg = "#c0caf5", bg = "#1f2335" })
end

--- Inject tabs into neo-tree window
function M.attach(window)
  setup_highlights()

  local source = window.state.name
  local buf = window.bufnr

  vim.api.nvim_buf_set_lines(buf, 0, 1, false, { render_tabs(source) })
  vim.api.nvim_buf_add_highlight(buf, -1, "NeoTreeTabActive", 0, 0, -1)
end

return M

