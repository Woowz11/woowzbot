local discordia = require("discordia")
local json = require("json")
local client = discordia.Client()

local botheart = require("./botheart")
local botbrain = require("./botbrain")

client:on("ready", function()
    client:setGame("Hello!!!! i am bot bitches!")
end)

client:on("messageCreate",function(message) 
	botheart.ChatWritten(message)
end)

local file = io.open("./token.txt")
local token = file:read("*a")
file:close()

client:run("Bot "..token)