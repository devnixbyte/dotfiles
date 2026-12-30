require("full-border"):setup({
	-- Available values: ui.Border.PLAIN, ui.Border.ROUNDED
	type = ui.Border.ROUNDED,
})

-- require("no-status"):setup()

-- Path at the top looks like the starship folder pill:
-- dark icon cap, green body, house icon in ~
function Header:cwd()
	local max = self._area.w - self._right_width - 7 -- 7 = everything around the path
	if max <= 0 then
		return ""
	end

	local cwd = tostring(self._current.cwd)
	local icon = cwd == os.getenv("HOME") and "\u{F02DC}" or "\u{F0770}"
	local path = ui.truncate(ya.readable_path(cwd) .. self:flags(), { max = max, rtl = true })
	local body, cap = th.mgr.cwd:bg(true), "#475258"

	return ui.Line {
		ui.Span("\u{E0B6}"):fg(cap),
		ui.Span(icon .. " "):fg(body):bg(cap),
		ui.Span(" " .. path):style(th.mgr.cwd),
		ui.Span("\u{E0B4}"):fg(body),
	}
end

-- Icons keep their own hue (python yellow, css purple, ...), snapped to the
-- nearest theme accent. Grey icons take the colour of the file name.
local accents = {
	{ 359, "#e67e80" }, { 19, "#e69875" }, { 40, "#dbbc7f" }, { 83, "#a7c080" },
	{ 143, "#83c092" }, { 172, "#7fbbb3" }, { 206, "#6e94b2" }, { 240, "#aeaed1" }, { 331, "#d699b6" },
}
local snapped = {}

local function snap(color)
	if snapped[color] ~= nil then
		return snapped[color]
	end
	snapped[color] = false -- false = no usable hue

	local r, g, b = color:match("^#(%x%x)(%x%x)(%x%x)$")
	if not r then
		return false
	end
	r, g, b = tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)
	local max, min = math.max(r, g, b), math.min(r, g, b)
	local d = max - min
	if d < 30 then
		return false
	end

	local hue
	if max == r then
		hue = (g - b) / d % 6
	elseif max == g then
		hue = (b - r) / d + 2
	else
		hue = (r - g) / d + 4
	end
	hue = hue * 60

	local best = 360
	for _, a in ipairs(accents) do
		local dist = math.abs(hue - a[1])
		dist = math.min(dist, 360 - dist)
		if dist < best then
			best, snapped[color] = dist, a[2]
		end
	end
	return snapped[color]
end

function Entity:icon()
	local icon = th.icon:match(self._file, { hovered = self._file.is_hovered })
	if not icon then
		return ""
	end
	local fg = icon.style and icon.style:raw().fg
	if fg and fg:upper() == "#03A9F4" and self._file.cha.is_dir then
		fg = nil -- plain folder: same green as the name
	end
	local color = fg and snap(fg)
	local span = ui.Span(icon.text .. " ")
	return color and span:fg(color) or span
end
