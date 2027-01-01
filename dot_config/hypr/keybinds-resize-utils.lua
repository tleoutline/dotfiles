--- @param dir string
--- @param step integer
--- @return HL.Dispatcher
local function getScrollinResizeDsp(dir, step)
	if dir == "right" or dir == "r" then
		return hl.dsp.layout("colresize +conf")
	elseif dir == "left" or dir == "l" then
		return hl.dsp.layout("colresize -conf")
	elseif dir == "up" or dir == "u" then
		hl.dsp.window.resize({ x = 0, y = step, relative = true })
	elseif dir == "down" or dir == "d" then
		hl.dsp.window.resize({ x = 0, y = -step, relative = true })
	end
	return hl.dsp.no_op()
end

--- @param dir string
--- @param step integer
--- @return HL.Dispatcher
local function getNormalResizeDsp(dir, step)
	if dir == "right" or dir == "r" then
		return hl.dsp.window.resize({ x = step, y = 0, relative = true })
	elseif dir == "left" or dir == "l" then
		return hl.dsp.window.resize({ x = -step, y = 0, relative = true })
	elseif dir == "up" or dir == "u" then
		hl.dsp.window.resize({ x = 0, y = step, relative = true })
	elseif dir == "down" or dir == "d" then
		hl.dsp.window.resize({ x = 0, y = -step, relative = true })
	end
	return hl.dsp.no_op()
end

--- @param dir string
--- @param step integer
--- @return HL.Dispatcher | function
function GetResizeDsp(dir, step)
	return function()
		local ws = hl.get_active_workspace()
		if ws == nil then
			hl.dispatch(getNormalResizeDsp(dir, step))
			return
		end
		local layout = ws.tiled_layout
		if layout == nil then
			hl.dispatch(getNormalResizeDsp(dir, step))
			return
		elseif layout == "scrolling" then
			hl.dispatch(getScrollinResizeDsp(dir, step))
			return
		end
		hl.dispatch(getNormalResizeDsp(dir, step))
	end
end
