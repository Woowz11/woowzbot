local bh = {}
local bb = require("./botbrain")
local be = require("./boteyes")
local lib = require("./libbary")
local discordia = require("discordia")

function bh.Start()
   
end

function bh.ChatWritten(message)
    local author = message.author
    if author.tag ~= "Woowzbot#3670" then
        if not be.CheckItsCommand(message) then
            be.SaveMessage(message)
            bb.TrySayRandomSentence(message)
            if message.channel.type==1 then
                bb.WriteToWoowz(message)
            end
        end
    end
end

function bh.ChatEdited(message)
    local author = message.author
    if author.tag ~= "Woowzbot#3670" then
        be.SaveMessage(message)
    end
end

return bh