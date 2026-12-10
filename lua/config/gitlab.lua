local assignee = vim.env.GITLAB_ASSIGNEE or "rizqy.dev"
local reviewer = vim.env.GITLAB_REVIEWER or "padepokan79_fahreza"
local target = vim.env.GITLAB_TARGET or "development-microfrontend"
local host = vim.env.GITLAB_HOST

require("gitlab").setup({
  host = host,
  target = target,
  assignees = { assignee },
  default_assignee = assignee,
  reviewers = { reviewer },
  default_reviewer = reviewer,

  labels = {},
  draft = false,
  squash = false,
  remove_source_branch = false,
  open_in_browser = true,
})

vim.keymap.set("n", "<leader>gm", "<cmd>GitlabMR<cr>", { desc = "GitLab: create merge request" })
vim.keymap.set("n", "<leader>gt", "<cmd>GitlabTag<cr>", { desc = "GitLab: create tag" })
