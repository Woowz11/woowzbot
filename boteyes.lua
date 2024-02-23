local be = {}
local lib = require("./libbary")
local bb = require("./botbrain")

local commands = {
    ["say"] = function(m,v,vs)
        if lib.IsEmpty(v) then return nil end
        be.SaveMessage(m[1],"w!"..m[2])
        return {tostring(v)}
    end,
    ["say-private"] = function(m,v,vs)
        if lib.IsEmpty(v) then return nil end
        local message = ""
        for _, s in pairs(vs) do
            if _~=1 then
                message = message..s.." "
            end
        end
        be.SaveMessage(message,"w!"..m[2])
        local user = lib.GetUserFromString(vs[1])
        if user == nil then
            return {"Не найден пользователь кому отправлять сообщение!"}
        end
        return {tostring(message or "nil"),{["Private"] = {user,"Отправлено пользователю ["..user.name.."]!"}}}
    end
}

function be.CheckItsCommand(m)
    local itscommand = false
    local text = m.content
    local texttable = lib.SplitWordArray(text)
    if (texttable[1] == "w" or texttable[1] == "W") and texttable[2] == "!" then
        table.remove(texttable,1) table.remove(texttable,1)
        text = ""
        for _, c in pairs(texttable) do
            text = text..c
        end
        local text_ = lib.Split(text," ")
        local val = ""
        for _, c in pairs(text_) do
            if _~= 1 then
                val = val..c.." "
            end
        end
        val = string.gsub(val,"@everyone","[Запрещено!]")
        val = string.gsub(val,"@here","[Запрещено!]")
        itscommand = true
        local command = lib.ToLower(text_[1])
        table.remove(text_,1)
        local func = commands[command]
        local result = {"Команды ["..command.."] не существует!"}
        if func ~= nil then
            result = func({m,command},val,text_)
            if result == nil then result = {"[Пустота!]"} end
        end
        
        if m.author.id == "495215150165524481" then 
            
            local channel = m.channel
            if result[2]~=nil then
                if result[2]["Private"]~=nil then channel:send(result[2]["Private"][2]) channel = result[2]["Private"][1]:getPrivateChannel() end
            end
            channel:send(result[1])

        end
    end
    return itscommand
end

function be.SaveMessage(m,removethis)
    local content = m
    if type(m)=="table" then content = m.content end

    if utf8.len(content) == 0 then return end
    if utf8.len(content) > 75 then
        return
    end
    local message = lib.ToLower(content)
    if string.find(message,"https://") or string.find(message,"http://") or string.find(message,"ftp://") or string.find(message,"pop3://") or string.find(message,"smtp://") or string.find(message,"telnet://") or string.find(message,"rtmp://") or string.find(message,"rtsp://") or string.find(message,"file://") or string.find(message,"steam://") or string.find(message,"tg://") or string.find(message,"dtn://") or string.find(message,"media.discordapp.net") or string.find(message,"discord.com/channels") then
        return
    end
    message = string.gsub(message,"[\n\r]"," ")
    if removethis~=nil then
        message = string.gsub(message,removethis,"")
    end
    message = string.gsub(message,"<@1210334058693791806>","")
    message = string.gsub(message,"<@&1210334736166166561>","")
    message = string.gsub(message,"@everyone","")
    message = string.gsub(message,"@here","")
    message = string.gsub(message,"[%,%.%!%?%(%)%[%]%-%+%*%/%|%_%#%\\]"," ")
    local words = nil
    words = lib.Split(message," ",function(str)
        if utf8.len(str) > 30 or utf8.len(str) <= 0 then
            return nil
        end
        return str
    end)
    local str = ""
    if words ~= nil then
         for _, word in pairs(words) do
             str = str.." "..word
         end

         local file = io.open("./data/messages.txt","a")
         if file ~= nil then
            file:write(str)
            file:close()
         else
            error("Not found file './data/messages.txt'")
         end
    end
end


return be