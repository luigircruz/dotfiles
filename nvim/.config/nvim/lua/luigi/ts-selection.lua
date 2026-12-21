-- Incremental selection. nvim-treesitter dropped this in its rewrite for Neovim 0.12+
local M = {}

---@type TSNode[]
local history = {}

local function select_node(node)
  local start_row, start_col, end_row, end_col = node:range()
  -- Node ends are exclusive, so column 0 means the node ends on the previous line
  if end_col == 0 and end_row > start_row then
    end_row = end_row - 1
    end_col = #vim.api.nvim_buf_get_lines(0, end_row, end_row + 1, true)[1]
  end

  if vim.fn.mode() ~= 'n' then
    vim.cmd.normal { '\27', bang = true }
  end
  vim.api.nvim_win_set_cursor(0, { start_row + 1, start_col })
  vim.cmd.normal { 'v', bang = true }
  vim.api.nvim_win_set_cursor(0, { end_row + 1, math.max(end_col - 1, 0) })
end

local function is_larger(node, other)
  return node:byte_length() > other:byte_length()
end

-- Select the closest parent that is larger than the current node and passes the filter
local function grow(filter)
  local current = history[#history]
  if not current then
    return M.init()
  end

  local node = current:parent()
  while node and not (is_larger(node, current) and filter(node)) do
    node = node:parent()
  end
  if node then
    table.insert(history, node)
  end
  select_node(node or current)
end

function M.init()
  history = {}
  local ok, parser = pcall(vim.treesitter.get_parser, 0)
  if not ok or not parser then
    return
  end
  parser:parse()

  local node = vim.treesitter.get_node()
  if node then
    history = { node }
    select_node(node)
  end
end

function M.node_incremental()
  grow(function()
    return true
  end)
end

function M.scope_incremental()
  local scopes = {}
  local ok, parser = pcall(vim.treesitter.get_parser, 0)
  local query = ok and parser and vim.treesitter.query.get(parser:lang(), 'locals')
  if query then
    for id, node in query:iter_captures(parser:parse()[1]:root(), 0) do
      if query.captures[id] == 'local.scope' then
        scopes[node:id()] = true
      end
    end
  end

  grow(function(node)
    return scopes[node:id()]
  end)
end

function M.node_decremental()
  if #history > 1 then
    table.remove(history)
  end
  if history[#history] then
    select_node(history[#history])
  end
end

return M
