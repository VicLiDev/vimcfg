" after/syntax/markdown.vim - 收窄 htmlTag 匹配范围，避免 `1 << 15`、`a < b`、`<=`
" 等正文中的裸 `<` 被 preservim/vim-markdown 加载的 html.vim 误判为 HTML 标签。
" 只把 `<字母...>` / `</字母...>` 当作标签，`<b>`、`<a href="...">` 等仍正常高亮。

syntax clear htmlTag
syntax clear htmlEndTag
syntax clear htmlTagError

syntax region htmlTag start=+<[A-Za-z][A-Za-z0-9:-]*+ end=+>+
      \ contains=htmlTagN,htmlString,htmlArg,htmlValue,htmlEvent,htmlCssDefinition,@htmlPreproc,@htmlArgCluster
syntax region htmlEndTag start=+</[A-Za-z][A-Za-z0-9:-]*+ end=+>+
      \ contains=htmlTagN
