vim.keymap.set("i", "||", "||<Left>", { buffer = true })

-- local function get_next_line()
-- 	local linenr = vim.api.nvim_win_get_cursor(0)[1]
-- 	local lines = vim.api.nvim_buf_get_lines(0, linenr, linenr + 1, false)
-- 	return lines[1]
-- end

-- 簡単なdo => end関数を作成
-- 色々課題が多い
-- 1. コメント行は除外
-- 2. def, class, moduleはdef (文字列)か
local function contains_keywords_to_end()
	local end_word = "end"
	local start_words = {
		"def",
		"class",
		"module",
		"if",
		-- "unless",
		"case",
		"begin",
		"while",
		"until",
		"for",
		"do",
	}
	local current_line_text = vim.api.nvim_get_current_line()
	-- local next_line_text = get_next_line()

	for _, word in ipairs(start_words) do
		-- find: 第3引数にtrueを指定して正規表現を無効化する
		-- if current_line_text:find(word, 1, true) and next_line_text:find(end_word, 1, true) then
		if current_line_text:find(word, 1, true) then
			return "<CR>end<Up><End><CR>"
		end
	end
	return "<CR>"
end

vim.keymap.set("i", "<CR>", contains_keywords_to_end, { expr = true, desc = "auto end prototype" })
