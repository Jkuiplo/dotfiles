local M = {}

function M.read()
  local path = os.getenv("HOME") .. "/.cache/wal/colors.sh"
  local colors = {}

  local file = io.open(path, "r")
  if not file then
    return colors
  end

  for line in file:lines() do
    local name, value = line:match("^([%w_]+)=['\"]?#?([%x]+)['\"]?")
    if name and value then
      colors[name] = "0xff" .. value
    end
  end

  file:close()
  return colors
end

return M.read