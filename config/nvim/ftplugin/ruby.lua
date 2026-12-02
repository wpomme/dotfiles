vim.keymap.set("i", "||", "||<Left>", { buffer = true })

-- 簡単なdo => end関数を作成
-- 色々課題が多い
-- 1. コメント行は除外
-- 2. def, class, moduleはdef (文字列)か
local function contains_keywords_to_end()
	local keywords = {
		"def",
		"class",
		"module",
		"if",
		"unless",
		"case",
		"begin",
		"while",
		"until",
		"for",
		"do",
	}
	local line_text = vim.api.nvim_get_current_line()

	for _, word in ipairs(keywords) do
		-- 第4引数に true を指定して正規表現（パターン）を無効化し、高速な単純検索を行う
		if line_text:find(word, 1, true) then
			return "<CR><CR>end<Right><Up>"
		end
	end
	return "<CR>"
end

vim.keymap.set("i", "<CR>", contains_keywords_to_end, { expr = true, desc = "auto end prototype" })

print(contains_keywords_to_end())
