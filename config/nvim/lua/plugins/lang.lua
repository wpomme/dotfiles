-- 言語ごとのプラグイン
return {
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    config = function()
      require("lsp.jdtls").setup()
    end,
  },
}
