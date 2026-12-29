vim.cmd.colorscheme("habamax")
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.shiftround = true
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.autowriteall = true
vim.opt.clipboard = "unnamedplus"
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
    callback = function(args)
        local buf = args.buf
        local bo = vim.bo[buf]

        if bo.modified
            and bo.modifiable
            and not bo.readonly
            and bo.buftype == ""
            and vim.api.nvim_buf_get_name(buf) ~= ""
        then
            vim.api.nvim_buf_call(buf, function()
                vim.cmd("silent update")
            end)
        end
    end,
})
