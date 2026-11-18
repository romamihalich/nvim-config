return {
    "vimwiki/vimwiki",
    init = function()
        vim.cmd [[
            let g:vimwiki_url_maxsave=0
            let g:vimwiki_list = [{
              \ 'auto_diary_index': 1
              \ }]
            let g:vimwiki_diary_months = {
              \ 1: 'Январь', 2: 'Февраль', 3: 'Март',
              \ 4: 'Апрель', 5: 'Май', 6: 'Июнь',
              \ 7: 'Июль', 8: 'Август', 9: 'Сентябрь',
              \ 10: 'Октябрь', 11: 'Ноябрь', 12: 'Декабрь'
              \ }
        ]]

        require("which-key").add(
            {"<leader>w", group = "VimWiki" }
        )
    end
}
