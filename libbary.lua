local lib = {}
lib.Cyrillic = {"А","а","Б","б","В","в","Г","г","Д","д","Е","е","Ё","ё","Ж","ж","З","з","И","и","Й","й","К","к","Л","л","М","м","Н","н","О","о","П","п","Р","р","С","с","Т","т","У","у","Ф","ф","Х","х","Ц","ц","Ч","ч","Ш","ш","Щ","щ","Ъ","ъ","Ы","ы","Ь","ь","Э","э","Ю","ю","Я","я"}
lib.client = nil

function lib.GetUserFromString(str)
    local id = string.gsub(str,"[%<%@%>]","")
    if id == "1210334058693791806" then return nil end
    return lib.client:getUser(id)
end

function lib.Split(str,pat,func)
    if pat == nil then pat = "%S+" end
    if func == nil then func = function(s) return s end end

    local result = {}
    for i in string.gmatch(str, "([^"..pat.."]+)") do
        i = func(i)
        if i ~= nil then
            table.insert(result,i)
        end
     end
     return result
end

function lib.IsEmpty(str)
    return (str==nil or str=="" or str==" ")
end

function lib.Print(message)
    print(tostring(message))
end

function lib.SplitWord(str) --Превращает строку в список символов (с поддержкой utf8)
    return str:gmatch("[%z\1-\127\192-\253][\128-\191]*")
end

function lib.SplitWordArray(str) --Работает как lib.SplitWord но возвращает таблицу
    local result = {}
    for c in lib.SplitWord(str) do
        table.insert(result,c)
    end
    return result
end

function lib.ToLower(str) --В нижний регистр
    if str == nil then return nil end
    str = string.lower(str)
    local ToSmall = {}
    for _, c in pairs(lib.Cyrillic) do
        if (_/2)-(math.floor(_/2))~=0 then
            ToSmall[c] = lib.Cyrillic[_+1]
        end
    end
    local result = ""
    for c in lib.SplitWord(str) do
        local newc = ToSmall[c]
        if newc == nil then
            result = result..c 
         else
             result = result..newc
         end
     end

    return result
end

function lib.ToUpper(str) --В верхний регистр
    if str == nil then return nil end
    str = string.upper(str)
    local ToBig = {}
    for _, c in pairs(lib.Cyrillic) do
        if (_/2)-(math.floor(_/2))==0 then
            ToBig[c] = lib.Cyrillic[_-1]
        end
    end
    local result = ""
    for c in lib.SplitWord(str) do
        local newc = ToBig[c]
        if newc == nil then
            result = result..c 
         else
             result = result..newc
         end
     end

    return result
end

function lib.wait(a) 
    local sec = tonumber(os.clock() + a); 
    while (os.clock() < sec) do 
    end 
    return true
end

return lib