--!strict
-- Shared code, not shared state: the server and every client each run their own copy.
local greetingCount = 0

local function greet(side: string): string
	greetingCount += 1
	return `Hello from the {side}, greeting {greetingCount}`
end

return greet
