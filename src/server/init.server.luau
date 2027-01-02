--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local greet = require(ReplicatedStorage.Shared.Greeting)

print(greet("server"))
print(greet("server"))
