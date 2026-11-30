--- @since 26.8.15
-- Code previews in the terminal's 16 ANSI colors (bat's "ansi" theme), so they
-- follow the pywal palette. Yazi's built-in "code" previewer uses a fixed
-- syntect theme instead. Falls back to it if bat isn't available.

local M = {}

function M:peek(job)
	local limit = job.area.h
	local output = Command("bat")
		:arg({
			"--color=always",
			"--theme=ansi",
			"--style=plain",
			"--paging=never",
			"--line-range=" .. (job.skip + 1) .. ":" .. (job.skip + limit),
			"--",
			tostring(job.file.path),
		})
		:stdout(Command.PIPED)
		:stderr(Command.NULL)
		:output()

	if not output or not output.status.success then
		return require("code"):peek(job)
	end

	local _, lines = output.stdout:gsub("\n", "")
	if job.skip > 0 and lines < limit then
		-- Scrolled past the end: snap back so the last page stays full
		ya.emit("peek", { math.max(0, job.skip + lines - limit), only_if = job.file.url, upper_bound = true })
		return
	end

	local s = output.stdout:gsub("\t", string.rep(" ", rt.preview.tab_size))
	ya.preview_widget(job, ui.Text.parse(s):area(job.area))
end

function M:seek(job) require("code"):seek(job) end

return M
