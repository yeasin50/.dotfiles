local M = {}

local registry = vim.fn.stdpath("state") .. "/flutter-devtools.json"

local function read_registry()
	local file = io.open(registry, "r")
	if not file then
		return {}
	end

	local content = file:read("*a")
	file:close()

	local ok, data = pcall(vim.json.decode, content)
	return ok and type(data) == "table" and data or {}
end

function M.capture_devtools(term, _, data)
	if not data then
		return
	end

	term._devtools_buffer = (term._devtools_buffer or "") .. table.concat(data, "\n")

	if #term._devtools_buffer > 8192 then
		term._devtools_buffer = term._devtools_buffer:sub(-8192)
	end

	local url = term._devtools_buffer:match("[Dd]ev[Tt]ools[%s%S]-available at:%s*(https?://[^%s\"'<>]+)")

	if not url or term._last_devtools_url == url then
		return
	end

	url = url:gsub("[.,%)]+$", "")
	term._last_devtools_url = url

	local path = vim.fn.resolve(vim.fn.fnamemodify(term.dir or vim.fn.getcwd(), ":p"))
	path = path:gsub("/+$", "")

	local data = read_registry()
	data[path] = url

	local tmp = registry .. ".tmp"
	local file = io.open(tmp, "w")
	if not file then
		return
	end

	file:write(vim.json.encode(data))
	file:close()
	os.rename(tmp, registry)

	vim.schedule(function()
		vim.notify("DevTools captured!", vim.log.levels.INFO)
	end)
end

function M.open_devtools()
	local path = vim.fn.resolve(vim.fn.fnamemodify(vim.fn.getcwd(), ":p"))
	path = path:gsub("/+$", "")

	local url = read_registry()[path]

	if not url then
		vim.notify("No DevTools URL for this project", vim.log.levels.WARN)
		return
	end

	vim.ui.open(url)
end

return M
