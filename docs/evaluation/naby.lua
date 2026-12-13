-- CodeCompanion v20.5.0. Pass a trusted, fixed workspace and script location.
-- For chat only, omit input and output. File tasks create a new output.
return function(options)
  assert(options.python and options.script and options.workspace, "Set python, script and workspace")
  local argv = { options.python, "-X", "utf8", "-I", options.script, "--workspace", options.workspace }
  for _, key in ipairs({ "model", "input", "output", "language" }) do
    if options[key] then
      vim.list_extend(argv, { "--" .. key, options[key] })
    end
  end
  return function()
    return require("codecompanion.adapters.acp").extend({
      name = "naby",
      formatted_name = "Naby",
      type = "acp",
      roles = { user = "user", llm = "assistant" },
      commands = { default = vim.deepcopy(argv) },
      opts = { vision = false },
      defaults = { mcpServers = {}, timeout = 150000 },
      env = {},
      parameters = {
        protocolVersion = 1,
        clientCapabilities = {},
        clientInfo = { name = "CodeCompanion.nvim", version = "20.5.0" },
      },
      handlers = {
        lifecycle = { setup = function() return true end },
        request = { build_messages = require("codecompanion.adapters.acp.helpers").build_messages },
      },
    })
  end
end
