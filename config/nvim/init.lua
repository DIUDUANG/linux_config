-- ===================================================================
-- => 插件列表 (保留 vim-plug 兼容，无需重装插件)
-- ===================================================================
local Plug = vim.fn['plug#']
vim.call('plug#begin')

Plug('neovim/nvim-lspconfig')            -- 语言服务器
Plug('preservim/nerdtree')               -- 文件栏
Plug('jiangmiao/auto-pairs')             -- 括号匹配
Plug('vim-airline/vim-airline')          -- 底部状态栏
Plug('preservim/nerdcommenter')          -- 代码注释
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline')
Plug('hrsh7th/nvim-cmp')
-- Plug('jackguo380/vim-lsp-cxx-highlight') -- 语法高亮
Plug('preservim/tagbar')                 -- 类和函数视图
Plug('luochen1990/rainbow')              -- 彩色括号匹配
Plug('ryanoasis/vim-devicons')           -- icon小图标 (建议终端安装 Nerd Font 解决乱码)
Plug('terryma/vim-expand-region')        -- K,J快速选择区域
Plug('voldikss/vim-translator')          -- 翻译
Plug('nvim-treesitter/nvim-treesitter')

-- markdown支持
Plug('godlygeek/tabular')
Plug('preservim/vim-markdown')

-- For vsnip users.
-- Plug('hrsh7th/cmp-vsnip')
-- Plug('hrsh7th/vim-vsnip')

-- For luasnip users.
Plug('L3MON4D3/LuaSnip')
Plug('saadparwaiz1/cmp_luasnip')

vim.call('plug#end')

-- ===================================================================
-- => 全局配置
-- ===================================================================
local opt = vim.opt
local g = vim.g
local keymap = vim.keymap

opt.history = 1000                       -- 设置历史记录步数
opt.autoread = true                      -- 当文件在外部被修改时，自动更新该文件
opt.mouse = 'a'                          -- 激活鼠标的使用
opt.selection = 'exclusive'
opt.selectmode = { 'mouse', 'key' }
opt.viminfo:append('!')                  -- 保存全局变量
opt.iskeyword:append({ '_', '$', '@', '%', '#', '-' }) -- 带有如下符号的单词不要被换行分割
opt.report = 0                           -- 告诉我们文件的哪一行被改变过

-- 开启文件类型侦测与语法高亮
vim.cmd('filetype plugin indent on')
vim.cmd('syntax enable')

-- 背景透明设置
local transparent_groups = { 'Normal', 'NonText', 'LineNr', 'Folded', 'EndOfBuffer' }
for _, group in ipairs(transparent_groups) do
  vim.api.nvim_set_hl(0, group, { ctermbg = 'none', bg = 'none' })
end

-- 折叠设置
opt.foldmethod = 'manual'                -- 手工定义折叠
opt.foldcolumn = '0'                     -- 折叠区域宽度
opt.foldlevel = 3                        -- 折叠层数为3
opt.foldclose = 'all'                    -- 自动关闭折叠

-- ===================================================================
-- => 文字处理与缩进
-- ===================================================================
opt.expandtab = true                     -- 使用空格来替换Tab
opt.tabstop = 2                          -- Tab 宽度为 2
opt.shiftwidth = 4                       -- << 和 >> 移动时的宽度为 4
opt.softtabstop = 2                      -- 退格键删除空格数
opt.smarttab = true
opt.autoindent = true                    -- 自动缩进
opt.cindent = true                       -- C风格缩进
opt.smartindent = true                   -- 智能缩进
opt.wrap = true                          -- 自动换行
opt.gdefault = true                      -- 行内替换默认全局

-- ===================================================================
-- => Vim 界面与编码
-- ===================================================================
opt.wildmenu = true                      -- 命令行自动完成增强
opt.number = true                        -- 显示行号
opt.lazyredraw = true                    -- 执行宏时不重绘，提高性能
opt.backspace = { 'eol', 'start', 'indent' }
opt.whichwrap:append('<,>,h,l')          -- 允许光标键跨越行边界
opt.scrolloff = 3                        -- 光标距离顶部和底部保持3行距离
opt.hlsearch = true                      -- 搜索逐字符高亮
opt.incsearch = true                     -- 增量搜索
opt.ignorecase = true                    -- 搜索时不区分大小写
opt.showcmd = true                       -- 显示输入的命令
opt.showmatch = true                     -- 显示括号匹配

-- 编码与中文环境设置
opt.encoding = 'utf-8'
opt.fileencodings = { 'utf-8', 'ucs-bom', 'shift-jis', 'gb18030', 'gbk', 'gb2312', 'cp936' }
opt.langmenu = 'zh_CN.UTF-8'
opt.helplang = 'cn'

-- 文件备份与保存
opt.confirm = true                       -- 未保存或只读时弹出确认
opt.backup = false                       -- 从不备份
opt.swapfile = false                     -- 不生成 swap 文件
opt.autowrite = true                     -- 自动保存
opt.completeopt = { 'menu', 'menuone', 'noselect' } -- 自动完成选项

-- ===================================================================
-- => 插件配置
-- ===================================================================

-- 1. NERDTree 智能切换函数 (Lua 重写)
local function smart_toggle_nerdtree()
  if vim.bo.filetype == 'nerdtree' then
    vim.cmd('NERDTreeClose')
  else
    local old_winnr = vim.fn.winnr()
    vim.cmd('silent! NERDTreeFocus')
    if old_winnr == vim.fn.winnr() then
      vim.cmd('silent! NERDTreeMirror')
      if vim.bo.filetype ~= 'nerdtree' then
        vim.cmd('NERDTree')
      else
        vim.cmd('NERDTreeFocus')
      end
    end
  end
end

keymap.set('n', '<C-n>', smart_toggle_nerdtree, { silent = true, desc = '智能切换 NERDTree' })

vim.api.nvim_create_autocmd('StdinReadPre', {
  callback = function()
    vim.g.std_in = 1
  end
})

-- 2. NERDCommenter 代码注释
g.NERDCreateDefaultMappings = 1
g.NERDSpaceDelims = 1
g.NERDCompactSexyComs = 1
g.NERDDefaultAlign = 'left'
g.NERDAltDelims_java = 1
g.NERDCustomDelimiters = { c = { left = '/**', right = '*/' } }
g.NERDTrimTrailingWhitespace = 1
g.NERDToggleCheckAllLines = 1

-- 3. nvim-cmp 自动补全配置
local cmp = require('cmp')

cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
  })
})

cmp.setup.filetype('gitcommit', {
  sources = cmp.config.sources({
    { name = 'cmp_git' },
  }, {
    { name = 'buffer' },
  })
})

cmp.setup.cmdline('/', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = 'buffer' }
  }
})

cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' }
  }, {
    { name = 'cmdline' }
  })
})

-- 4. 其他插件变量与快捷键
-- vim-lsp-cxx-highlight
g.cpp_class_scope_highlight = 1
g.cpp_member_variable_highlight = 1
g.cpp_class_decl_highlight = 1

-- tagbar 类和函数视图
keymap.set('n', '<F8>', ':TagbarToggle<CR>', { desc = '开关 Tagbar' })

-- rainbow 彩色括号匹配
g.rainbow_active = 1

-- vim-expand-region K,J快速选择区域
keymap.set('', 'K', '<Plug>(expand_region_expand)')
keymap.set('', 'J', '<Plug>(expand_region_shrink)')

-- vim-translator 翻译
keymap.set('n', '<Leader>t', '<Plug>Translate', { silent = true })
keymap.set('v', '<Leader>t', '<Plug>TranslateV', { silent = true })
keymap.set('n', '<Leader>w', '<Plug>TranslateW', { silent = true })
keymap.set('v', '<Leader>w', '<Plug>TranslateWV', { silent = true })
keymap.set('n', '<Leader>r', '<Plug>TranslateR', { silent = true })
keymap.set('v', '<Leader>r', '<Plug>TranslateRV', { silent = true })
keymap.set('n', '<Leader>x', '<Plug>TranslateX', { silent = true })

-- ===================================================================
-- => 5. LSP 多语言支持配置 (适配 Neovim 0.11+ & nvim-cmp)
-- ===================================================================

-- 获取 nvim-cmp 的补全能力，使 LSP 支持自动补全
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- 1. 全局 LSP 快捷键绑定（仅在成功挂载 LSP 的缓冲区生效）
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    local opts = { buffer = ev.buf, silent = true }
    -- 常用跳转与查询
    keymap.set('n', 'gd', vim.lsp.buf.definition, opts)          -- 跳转到定义
    keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)         -- 跳转到声明
    keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)      -- 跳转到实现
    keymap.set('n', 'gr', vim.lsp.buf.references, opts)          -- 查找所有引用
    keymap.set('n', 'gh', vim.lsp.buf.hover, opts)               -- 悬浮文档 (避开你绑定的 K 键)
    -- 代码操作与诊断
    keymap.set('n', '<Leader>rn', vim.lsp.buf.rename, opts)      -- 变量/函数重命名
    keymap.set('n', '<Leader>ca', vim.lsp.buf.code_action, opts) -- 代码修复建议
    keymap.set('n', '<Leader>f', function()
      vim.lsp.buf.format({ async = true })
    end, opts)                                                   -- 代码格式化
    keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)        -- 上一个报错
    keymap.set('n', ']d', vim.diagnostic.goto_next, opts)        -- 下一个报错
  end,
})

-- 2. 定义需要启用的语言服务器列表
-- 提示：确保你的系统环境中已安装对应的语言服务器二进制文件
local servers = {
  'clangd',        -- C / C++
  'pyright',       -- Python
  'lua_ls',        -- Lua
  'ts_ls',         -- JavaScript / TypeScript
  'rust_analyzer', -- Rust
  'gopls',         -- Go
  'bashls',        -- Bash / Shell
  'jsonls',        -- JSON
}

-- 3. 批量注入补全能力并启用
for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    capabilities = capabilities,
  })
  vim.lsp.enable(server)
end

-- (可选) 针对 Lua 的特殊优化：消除 "Undefined global 'vim'" 警告
vim.lsp.config('lua_ls', {
  capabilities = capabilities,
  settings = {
    Lua = {
      diagnostics = { globals = { 'vim' } },
    },
  },
})

