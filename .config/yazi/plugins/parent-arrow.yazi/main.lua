--- @sync entry
-- Like ranger's [ / ]: move to the previous/next directory in the parent,
-- skipping files. From https://yazi-rs.github.io/docs/tips#parent-arrow

local function entry(_, job)
	local parent = cx.active.parent
	if not parent then return end

	local offset = tonumber(job.args[1])
	if not offset then return ya.err(job.args[1], "is not a number") end

	local start = parent.cursor + 1 + offset
	local end_ = offset < 0 and 1 or #parent.files
	local step = offset < 0 and -1 or 1
	for i = start, end_, step do
		local target = parent.files[i]
		-- `cha` up to yazi 26.9; newer versions (and the docs) call it `stat`
		if target and (target.stat or target.cha).is_dir then
			return ya.emit("cd", { target.url })
		end
	end
end

return { entry = entry }
