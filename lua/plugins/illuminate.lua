return {
    {
        "RRethy/vim-illuminate",
        config = function()
            require("illuminate").configure({
                under_cursor = true,
            })
            vim.api.nvim_set_hl(0, "IlluminatedWordText", { bg = "#3d4d6a" })
            vim.api.nvim_set_hl(0, "IlluminatedWordRead", { bg = "#3d4d6a" })
            vim.api.nvim_set_hl(0, "IlluminatedWordWrite", { bg = "#3d4d6a" })
        end
    }
}
