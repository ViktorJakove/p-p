local M = {}

M.SMALL = vmath.vector3(120, 40, 0)
M.MAX_W = 320
M.BASE_Y = 60
M.PAD = 14
M.LINE_H = 17

M.UNDERLINE_H = 20
M.UNDERLINE_Y = 1

M.GROW_TIME = 0.2
M.STEP = 0.08

M.CHOICE_DELAY = 0.45
M.EVIL_DELAY = 0.7

M.MAX_CHOICES = 3
M.CHOICES_TOP = M.BASE_Y + M.PAD + M.LINE_H * M.MAX_CHOICES

M.IGNORE = {
	" ", ".", ",", "!", "?", ":", ";", "-", "*", "~", '"', "'", "(", ")",
}

return M