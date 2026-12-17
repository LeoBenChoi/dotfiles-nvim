-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- 字体设置：默认使用 Maple Mono NF CN；未安装时保留默认字体，不报错
local function font_installed(name)
  local ok, found = pcall(function()
    local needle = name:lower()
    if vim.fn.executable("fc-list") == 1 then
      local out = vim.fn.system({ "fc-list", ":", "family" })
      return vim.v.shell_error == 0 and out:lower():find(needle, 1, true) ~= nil
    end
    local key = needle:gsub("[^a-z0-9]", "")
    local dirs
    if vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1 then
      dirs = { (vim.env.WINDIR or "C:\\Windows") .. "\\Fonts", vim.fn.expand("~/AppData/Local/Microsoft/Windows/Fonts") }
    else
      dirs = {
        "~/Library/Fonts",
        "/Library/Fonts",
        "/System/Library/Fonts",
        "/usr/share/fonts",
        "/usr/local/share/fonts",
        "~/.local/share/fonts",
        "~/.fonts",
      }
    end
    local files = vim.fn.globpath(table.concat(dirs, ","), "{*.ttf,*.otf,*.ttc}", false, true)
    for _, file in ipairs(files) do
      local base = vim.fn.fnamemodify(file, ":t"):lower():gsub("[^a-z0-9]", "")
      if base:find(key, 1, true) then
        return true
      end
    end
    return false
  end)
  return ok and found
end

if vim.fn.exists("+guifont") == 1 and font_installed("Maple Mono NF CN") then
  vim.opt.guifont = "Maple Mono NF CN"
end
