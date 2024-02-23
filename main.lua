local discordia = require("discordia")
local json = require("json")
local client = discordia.Client()

local botheart = require("./botheart")
local botbrain = require("./botbrain")
local boteyes = require("./boteyes")
local libbary = require("./libbary")

client:on("ready", function()
    libbary.client = client
    botheart.Start()
end)

client:on("messageCreate",function(message) 
	botheart.ChatWritten(message)
end)

client:on("messageUpdate",function(message) 
	botheart.ChatEdited(message)
end)

local file = io.open("./token.txt")
local token = file:read("*a")
file:close()

client:run("Bot "..token)