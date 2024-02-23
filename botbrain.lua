local bb = {}
local lib = require("./libbary")

function bb.WriteToWoowz(m)
    local woowz = lib.GetUserFromString("495215150165524481"):getPrivateChannel()
    woowz:send("От пользователя ["..m.author.name.."] к боту")
    woowz:send(m)
end

function bb.TrySayRandomSentence(message)
    if message.referencedMessage~=nil then
        if message.referencedMessage.author.tag == "Woowzbot#3670" then
            bb.SayRandomSentence(message.channel)
        else
            if math.random(0,100)>90 then
                bb.SayRandomSentence(message.channel)
            end
        end
    else
        if message.mentionedUsers:find(function(x) if x.tag=="Woowzbot#3670" then return x end return nil end) then
            bb.SayRandomSentence(message.channel)
        else
            if math.random(0,100)>90 then
                bb.SayRandomSentence(message.channel)
            end
        end
    end
end

function bb.SayRandomSentence(c)
    local result = ""
    local file = io.open("./data/messages.txt","r")
    if file ~= nil then
        local words = lib.Split(file:read("*a")," ")
        file:close()
        if math.random(0,100)>90 then
            local rand = math.floor(math.random(1,100)*(math.random(1,100)/100)*(math.random(1,100)/100))
            for i=1, rand do
                local space = " "
                if i==rand then space="" else if math.random(0,100)>95 then space = ", " end end
                result = result .. words[math.random(1,#words)] .. space
            end
        else
            local function getrandsentence()
                local r = ""
                local randpos = math.random(1,#words)
                local rand = math.min(randpos+math.random(0,15),#words)
                for i=randpos, rand do
                    local space = " "
                    if i==rand then space="" else if math.random(0,100)>95 then space = ", " end end
                    local word = words[i]
                    if math.random(0,100)>75 then word = words[math.random(1,#words)] end
                    r = r..word..space
                end
                return r
            end
            result = getrandsentence()
            if math.random(0,100)>90 then
                result = result .. " " .. getrandsentence()
            end
        end
        local ends = {".","!","?",".","!","?",".","!","?","?!",")","(","!!!","...",".","!","?",".","!","?",".","!","?","?!",")","(","!!!","...","(((",")))"," >:(", " :)", " :(", " -_-", " ._.", " 0_0", " o_o", " -_o", " B)"}
        if math.random(0,100)>35 or utf8.len(result)==0 then
            result = result..ends[math.random(1,#ends)]
        end
        if math.random(0,100)>90 then
            result = lib.ToUpper(result)
        else
            if math.random(0,100)>50 then
                if math.random(0,100)>85 then
                    local result_ = ""
                    for c in lib.SplitWord(result) do
                           if math.random(0,100)>50 then
                             result_ = result_..lib.ToUpper(c)
                           else
                              result_ = result_..c                         
                           end
                    end
                    result = result_
                else
                    local result_ = ""
                    local started = false
                    for c in lib.SplitWord(result) do
                            if not started then
                                started = true
                                result_ = result_..lib.ToUpper(c)
                            else
                                result_ = result_..c                      
                            end
                    end
                    result = result_
                end
            end
        end
        if math.random(0,100)>98 then
            local result_ = ""
                    for c in lib.SplitWord(result) do
                        result_ = result_..c.." "
                    end
                    result = result_
        end
        if math.random(0,100)>75 then
            if math.random(0,100)>40 then
                if math.random(0,100)>50 then
                    result = "*"..result.."*"
                else
                    result = "**"..result.."*"
                end
            else
                if math.random(0,100)>50 then
                    result = "__"..result.."__"
                else
                    result = "||"..result.."||"
                end
            end
        end
        local emojis = {"😀","😬","😍","😂","😉","🙃","🤑","😜","🤓","😎","😑","😳","😡","🤔","🙄","😶","😔","😤","😭","😲","🤐","🤣","😥","🤡","🤢","🤠","🤬","🥴","🤮","🤯","🤫","🥵","🥶","🧐","🤨","😱","🥳","💩","🤖","👹","👍","🖕","👎","👌","👁","🧠","👀","💥","🔥","💦","⚡","🍆","❔","💢","💯","🛐","🔇","♿","💲","🏴‍☠️"}
        if math.random(0,100)>60 then
            c:getLastMessage():addReaction(emojis[math.random(1,#emojis)])
        end
        local content = {content = result}
        local message = c:send(content)
        if math.random(0,100)>70 then
            message:addReaction(emojis[math.random(1,#emojis)])
        end
    else
       error("Not found file './data/messages.txt'")
    end
end

return bb