-- Avante (AI assistant). The plugin itself comes from the LazyVim `ai.avante`
-- extra in lazyvim.json; this just points it at Claude instead of Copilot.
-- Needs ANTHROPIC_API_KEY in the environment.
return {
  {
    "yetone/avante.nvim",
    opts = {
      provider = "claude",
      providers = {
        claude = {
          endpoint = "https://api.anthropic.com",
          model = "claude-sonnet-4-5-20250929",
          extra_request_body = {
            temperature = 0,
            max_tokens = 4096,
          },
        },
      },
    },
  },
}
