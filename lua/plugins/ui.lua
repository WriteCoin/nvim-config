return {
	-- подсказка привязок, команд
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
	-- Строка состояния (дополнительная информация)
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup()
		end,
	},
	-- Проводник файлов на боковой панели (neo-tree)
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false, -- neo-tree will lazily load itself
		keys = {
			-- { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree" },
			{ "<leader>e", "<cmd>Neotree filesystem reveal left<CR>", desc = "Toggle Neo-tree" },
			{ "<leader>ef", "<cmd>Neotree reveal<CR>", desc = "Reveal current file" },
		},
		config = function()
			require("neo-tree").setup({
				close_if_last_window = true, -- закрывать, если это последнее окно
				popup_border_style = "rounded",
				enable_git_status = true,
				enable_diagnostics = true,

				-- Файловая система
				filesystem = {
					filtered_items = {
						visible = true, -- скрытые файлы показаны
						hide_dotfiles = true, -- .gitignore и т.п. видны
					},
					follow_current_file = {
						enabled = true, -- автофокус на текущем файле
					},
					use_libuv_file_watcher = true, -- автообновление через uv
					-- Отключить следование Neo-tree за `cwd`
					bind_to_cwd = false,
				},
			})
		end,
	},

	-- Проводник файлов на боковой панели (nvim-tree)
	-- {
	--     "nvim-tree/nvim-tree.lua",
	--     dependencies = {
	--         "nvim-tree/nvim-web-devicons",
	--     },
	--     config = function()
	--         require("nvim-tree").setup({
	--             filesystem_watchers = {
	--                 enable = true,
	--                 debounce_delay = 50,
	--             }
	--         })

	--         vim.keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFile<CR>",
	--             { desc = "Показать текущий файл в дереве" })
	--         -- Перейти в проводник Nvim-tree
	--         vim.keymap.set('n', '<leader>e', ':NvimTreeOpen<CR>', { desc = 'Toggle Nvim-tree' })

	--     end,
	-- }
	-- Новый интерфейс для вкладок буферов
	-- Ошибка несовместимости с ночной версией
	-- {
	-- 	"romgrk/barbar.nvim",
	-- 	dependencies = {
	-- 		"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
	-- 		"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
	-- 	},
	-- 	init = function()
	-- 		vim.g.barbar_auto_setup = false
	-- 	end,
	-- 	opts = {
	-- 		-- lazy.nvim will automatically call setup for you. put your options here, anything missing will use the default:
	-- 		-- animation = true,
	-- 		-- insert_at_start = true,
	-- 		-- …etc.
	-- 	},
	-- 	version = "^1.0.0", -- optional: only update when a new 1.x version is released
	-- },
	-- Плагин для нового интерфейса вкладок
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("bufferline").setup({})

			-- Пример: использование Alt+h/l для переключения буферов
			vim.keymap.set("n", "<A-h>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Предыдущий буфер" })
			vim.keymap.set("n", "<A-l>", "<cmd>BufferLineCycleNext<CR>", { desc = "Следующий буфер" })
			vim.keymap.set(
				"n",
				"<leader>bp",
				"<cmd>BufferLineTogglePin<CR>",
				{ desc = "Закрепить/открепить буфер" }
			)
			vim.keymap.set(
				"n",
				"<leader>bo",
				"<cmd>BufferLineCloseOthers<CR>",
				{ desc = "Закрыть все буферы, кроме текущего" }
			)
			vim.keymap.set(
				"n",
				"<leader>br",
				"<cmd>BufferLineCloseRight<CR>",
				{ desc = "Закрыть буферы справа" }
			)
			vim.keymap.set(
				"n",
				"<leader>bl",
				"<cmd>BufferLineCloseLeft<CR>",
				{ desc = "Закрыть буферы слева" }
			)
			vim.keymap.set(
				"n",
				"<leader>bc",
				"<cmd>BufferLinePick<CR>",
				{ desc = "Переключать буферы по подсказке" }
			)
		end,
	},
	-- Плагин к bufferline для дополнительных привязок по закрытию вкладок
	{
		"ojroques/nvim-bufdel",
		config = function()
			require("bufdel").setup({
				next = "tabs",
				quit = true, -- quit Neovim when last buffer is closed
			})

			vim.keymap.set("n", "<leader>bd", "<cmd>BufDel<CR>", { desc = "Закрыть буфер" })
			vim.keymap.set(
				"n",
				"<leader>baq",
				"<cmd>BufDel!<CR>",
				{ noremap = true, desc = "Закрыть буфер без сохранения изменений" }
			)
		end,
	},
	-- {
	-- 	"folke/noice.nvim",
	-- 	event = "VeryLazy",
	-- 	opts = {
	-- 		-- ваши настройки noice
	-- 	},
	-- 	dependencies = {
	-- 		"MunifTanjim/nui.nvim",
	-- 		-- nvim-notify нужен только если вы хотите использовать вид "notify"
	-- 		"rcarriga/nvim-notify",
	-- 	},
	-- 	config = function()
	-- 		require("noice").setup({
	-- 			cmdline = { enabled = false },
	-- 			messages = { enabled = false },
	-- 			notify = { enabled = true },
	-- 		})
	-- 	end,
	-- },
	{
		"mjmjm0101/quickui.nvim",
		lazy = false,
		config = function()
			local m_navigation = {
				name = "&N Навигация",
				items = {
					{ name = "&j Переместить курсор вниз", cmd = "j", key = "<Down>" },
					{ name = "&k Переместить курсор вверх", cmd = "k", key = "<Up>" },
					{ name = "&h Переместить курсор влево", cmd = "h", key = "<Left>" },
					{ name = "&l Переместить курсор вправо", cmd = "l", key = "<Right>" },
					{ name = "separator" },
					{ name = "&w Следующее слово", cmd = "w", key = "w" },
					{ name = "Следующее большое слово", cmd = "W", key = "W" },
					{ name = "&b Предыдущее слово", cmd = "b", key = "b" },
					{ name = "Предыдущее большое слово", cmd = "B", key = "B" },
					{ name = "&e Конец слова", cmd = "e", key = "e" },
					{ name = "Конец большого слова", cmd = "E", key = "E" },
					{ name = "&ge Конец предыдущего слова", cmd = "ge", key = "ge" },
					{ name = "Конец предыдущего большого слова", cmd = "gE", key = "gE" },
					{ name = "separator" },
					{ name = "Начало строки", cmd = "0", key = "0" },
					{ name = "Первый непустой символ", cmd = "^", key = "^" },
					{ name = "Конец строки", cmd = "$", key = "$" },
					{ name = "Последний непустой символ", cmd = "g_", key = "g_" },
					{ name = "separator" },
					{ name = "Предыдущий абзац", cmd = "{", key = "{" },
					{ name = "Следующий абзац", cmd = "}", key = "}" },
				},
			}
			local m_edit = {
				name = "&E Правка",
				items = {
					{
						name = "&U Отмена",
						cmd = "u",
						key = "u" --[[ key = "<C-z>" ]],
					},
					{ name = "&R Повтор", cmd = "<C-r>", key = "<C-r>", rtxt = "Ctrl-R" },
					{ name = "separator" },
					{
						name = "Режим вставки перед курсором",
						cmd = "i",
						key = "i",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Режим вставки после курсора",
						cmd = "a",
						key = "a",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Режим вставки в начало строки",
						cmd = "I",
						key = "I",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Режим вставки в конец строки",
						cmd = "A",
						key = "A",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Режим вставки после курсора",
						cmd = "a",
						key = "a",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Режим замены символов",
						cmd = "R",
						key = "R",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{ name = "separator" },
					{
						name = "Вырезать символ",
						cmd = "x",
						key = "x",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Заменить символ(-ы)",
						cmd = "r",
						key = "r",
					},
					{
						name = "Удалить символ и войти в режим вставки",
						cmd = "s",
						key = "s",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Удалить строку и войти в режим вставки",
						cmd = "S",
						key = "S",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Удалить до конца строки и войти в режим вставки",
						cmd = "C",
						key = "C",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{
						name = "Удалить до конца строки",
						cmd = "D",
						key = "D",
						conditions = function(opt)
							return vim.fn.mode() == "n"
						end,
					},
					{ name = "separator" },
					{
						name = "&T Вырезать",
						cmd = "d",
						key = "d",
						conditions = function(opt)
							return vim.fn.mode() == "v"
						end,
					},
					{
						name = "Выделить все",
						cmd = "ggVG",
						key = "ggVG",
					},
					{
						name = "Вырезать все",
						cmd = "ggVGd",
						key = "ggVGd",
					},
					{
						name = "Копировать буфер",
						cmd = 'ggVG"+y',
						key = "ggVGy",
					},
					{
						name = "&C Копировать",
						cmd = '"+y',
						key = "y" --[[ key = "<C-c>" ]],
						conditions = function(opt)
							return vim.fn.mode() == "v"
						end,
					},
					{
						name = "&U Вставить перед курсором",
						cmd = '"+p',
						key = "p" --[[ key = "<C-v>" ]],
					},
					{
						name = "&P Вставить после курсора",
						cmd = '"+P',
						key = "P",
					},
				},
			}
			require("quickui").setup({
				-- Переключение панели меню
				keymap = ",",
				-- Стиль границы (линия, двойная линия, круг, точки, пунктир и т.п.)
				border = "single",

				-- Устранить прозрачность окон
				-- Прозрачность от 0 до 100, число - как для панели, так и для меню, таблица - индивидуально
				-- По умолчанию 0 для панели, 40 - для меню
				winblend = { bar = 0, menu = 0 },

				-- Подавить все привязки, кроме тех, что определены для управления меню
				suppress_all_keys = true,

				-- Таблица различных меню
				menus = {
					{
						name = "&F Файл",
						items = {
							{
								name = "&N Новый файл",
								cmd = ":enew<CR>",
								key = ":enew" --[[ "<C-n>"  ]],
							},
							{
								name = "&O Открыть",
								cmd = ":e ",
								key = ":e", --[[ "<C-o>"  ]]
							},
							{ name = "&S Сохранить", cmd = ":w<CR>", key = ":w" },
							{ name = "separator" },
							{
								name = "&Q Выйти",
								cmd = ":qa<CR>",
								key = ":qa" --[[ key = "<C-q>", rtxt = "Ctrl-q" ]],
							},
							{
								name = "&X Сохранить и выйти",
								cmd = ":x<CR>",
								key = ":x",
								-- key = "<C-x>",
								-- rtxt = "Ctrl-x",
							},
							{
								name = "Выйти без сохранения",
								cmd = ":qa!<CR>",
								key = ":qa",
								-- key = "<C-M-q>",
								-- rtxt = "Ctrl-Alt-q",
							},
							{
								name = "Сохранить как",
								cmd = ":saveas ",
								key = ":saveas",
								-- key = "<C-Shift-s>",
								-- rtxt = "Ctrl-Shift-s",
							},
							{
								name = "Сохранить все буферы",
								cmd = ":wa",
								key = ":wa",
							},
							{
								name = "Сохранить все буферы и выйти",
								cmd = ":wqa",
								key = ":wqa",
							},
							{
								name = "Сохранить файлы в текущих окнах",
								cmd = ":windo w",
								key = ":windo w",
							},
							{ name = "separator" },
							{
								name = "Закрыть вкладку",
								cmd = ":q<CR>",
								key = ":q" --[[ key = "q", rtxt = "q" ]],
							},
							{
								name = "Закрыть вкладку без сохранения",
								cmd = ":q!<CR>",
								key = ":q!",
								-- key = "Q",
								-- rtxt = "Q",
							},
							{
								name = "К предыдущей вкладке",
								cmd = ":gt<CR>",
								key = ":gt",
								-- key = "e",
							},
							{
								name = "К следующей вкладке",
								cmd = ":gT<CR>",
								key = ":gT",
								-- key = "r",
							},
							{
								name = "Закрыть буфер",
								cmd = ":bd<CR>",
								key = ":bd" --[[ key = "<C-w>" ]],
							},
							{
								name = "Дополнительные команды",
								items = {},
							},
						},
					},
					m_edit,
					m_navigation,
				},
			})
		end,
	},
	{
		"roobert/hoversplit.nvim",
		config = function()
			require("hoversplit").setup({
				key_bindings = {
					split = "<localleader>hS",
					vsplit = "<localleader>hV",
					split_remain_focused = "<localleader>hs",
					vsplit_remain_focused = "<localleader>hv",
				},
			})
		end,
	},
}
