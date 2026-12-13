local ids = {
	"test","zkurf"
}

local names = {}

for _, id in ipairs(ids) do
	names[hash(id)] = id
end

return names