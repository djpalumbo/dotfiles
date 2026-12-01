--- @sync entry
-- l: enter a directory, or open a file (like o), as in ranger.
-- From yazi-rs/plugins' smart-enter.yazi (MIT).

local function entry()
	local h = cx.active.current.hovered
	-- `cha` up to yazi 26.9; newer versions call it `stat`
	local is_dir = h and (h.cha or h.stat).is_dir
	ya.emit(is_dir and "enter" or "open", { hovered = true })
end

return { entry = entry }
