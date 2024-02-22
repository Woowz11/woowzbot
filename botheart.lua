local bh = {}
local bb = require("./botbrain")

function bh.ChatWritten(message)
    local author = message.author
    if not author.bot then
        bb.Print(message.content)
    end
end

return bh