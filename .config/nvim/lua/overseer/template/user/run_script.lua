---@type overseer.TemplateFileDefinition
return {
  name = "Run current file",
  builder = function()
    local file = vim.fn.expand("%:p")
    local ft = vim.bo.filetype
    local cmd = { file }

    if ft == "java" then
      cmd = { "java", file }
    elseif ft == "python" then
      cmd = { "python3", file }
    elseif ft == "sh" or ft == "bash" then
      cmd = { "bash", file }
    elseif ft == "javascript" then
      cmd = { "node", file }
    end

    return {
      cmd = cmd,
      cwd = vim.fn.expand("%:p:h"),
      components = {
        { "open_output", on_start = "always", direction = "float", focus = true },
        "default",
      },
    }
  end,
  condition = {
    filetype = { "java", "python", "sh", "bash", "javascript" },
  },
}
