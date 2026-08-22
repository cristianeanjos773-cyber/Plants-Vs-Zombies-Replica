--[[
Purpose: To interpret the data coming from the LainATMega328P that will be in the flask server and "converted" it to a TimeOfDay value and then change it. 
]]

local Lighting = game:GetService("Lighting")
local InternetFolder = script.Parent.Parent
local InternetTypes = require(script.Parent.Parent.InternetTypes)

local InternetService = require(InternetFolder.InternetService)

local ReadInternetData = InternetService.ReadServerData

local LightDataInterpreter = {
    ["TOTALLY DARK"] = "00:00:00",
    ["DARK ROOM"] = "19:00:00", 
    ["MID ILUMINOSITY"] = "18:00:00", 
    ["BRIGHT ROOM"] = "15:00:00",
    ["TOTALLY BRIGHT ROOM"] = "12:00:00", 
}

function LightDataInterpreter.ReadLight() 
    local JSONData: InternetTypes.JSON = ReadInternetData()
    
    if JSONData["command"] ~= "LIGHT_COMMAND" then
        return
    end
    
    local LightStatus: string = JSONData["message"]
    print(JSONData["message"], LightStatus, "that print")

    if not LightDataInterpreter[LightStatus] then 
        print(`[InternetService]: Wasnt able to find light status in light interpreter, JSON: {JSONData}`)
        return
    end 

    local WishedTimeOfDay: string = LightDataInterpreter[LightStatus]

    Lighting.TimeOfDay = WishedTimeOfDay

end  

return LightDataInterpreter;