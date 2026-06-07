local map = vim.keymap.set

map("n", "<Esc>",      "<cmd>nohlsearch<CR>",         { desc = "検索ハイライト消去" })
map("i", "jk",         "<Esc>",                        { desc = "ノーマルモードへ" })
map("n", "<leader>w",  "<cmd>w<CR>",                   { desc = "保存" })
map("n", "<leader>q",  "<cmd>q<CR>",                   { desc = "閉じる" })
map("n", "<leader>Q",  "<cmd>qa!<CR>",                 { desc = "全て強制終了" })

map("n", "<C-h>", "<C-w>h", { desc = "左ウィンドウへ" })
map("n", "<C-j>", "<C-w>j", { desc = "下ウィンドウへ" })
map("n", "<C-k>", "<C-w>k", { desc = "上ウィンドウへ" })
map("n", "<C-l>", "<C-w>l", { desc = "右ウィンドウへ" })

map("n", "<C-Up>",    "<cmd>resize +2<CR>",           { desc = "高さ増加" })
map("n", "<C-Down>",  "<cmd>resize -2<CR>",           { desc = "高さ減少" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<CR>",  { desc = "幅縮小" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>",  { desc = "幅拡大" })

map("n", "<S-l>",      "<cmd>bnext<CR>",               { desc = "次のバッファ" })
map("n", "<S-h>",      "<cmd>bprevious<CR>",           { desc = "前のバッファ" })
map("n", "<leader>bd", "<cmd>bdelete<CR>",             { desc = "バッファ削除" })

map("v", "<", "<gv", { desc = "インデント減" })
map("v", ">", ">gv", { desc = "インデント増" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "選択行を下に移動" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "選択行を上に移動" })

map("n", "<leader>e",  "<cmd>Neotree toggle<CR>",      { desc = "ファイルツリー" })

map("n", "<leader>ff", "<cmd>Telescope find_files<CR>",   { desc = "ファイル検索" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",    { desc = "文字列 grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<CR>",      { desc = "バッファ一覧" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>",    { desc = "ヘルプ検索" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>",     { desc = "最近使ったファイル" })

map("n", "<leader>ld", vim.diagnostic.open_float,         { desc = "診断詳細" })
map("n", "[d",         vim.diagnostic.goto_prev,          { desc = "前の診断" })
map("n", "]d",         vim.diagnostic.goto_next,          { desc = "次の診断" })

map("n", "<leader>gg", "<cmd>LazyGit<CR>",            { desc = "LazyGit 起動" })
map("n", "<leader>L",  "<cmd>Lazy<CR>",               { desc = "Lazy プラグイン管理" })
map("n", "<leader>M",  "<cmd>Mason<CR>",              { desc = "Mason LSP管理" })
