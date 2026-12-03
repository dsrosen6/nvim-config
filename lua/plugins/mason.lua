return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.PATH = "append"
      opts.ensure_installed = vim.tbl_filter(function(t)
        return t ~= "golangci-lint"
      end, opts.ensure_installed or {})
    end,
  },
}
