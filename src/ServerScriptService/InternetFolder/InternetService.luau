--!strict 

local HttpService = game:GetService("HttpService")
local InternetTypes = require(script.Parent.InternetTypes)

local URL_FLASK_Data = "http://localhost:5000/Data"
local URL_FLASK_Receive = "http://localhost:5000/Receive"

local InternetService = {}

function InternetService.ReadServerData(): InternetTypes.JSON | nil

    local MaxAttempts = 3
    local Attempts = 0 

   while Attempts <= MaxAttempts do
        
        local Success, Response = pcall(function()
            return HttpService:GetAsync(URL_FLASK_Data)
        end)

        if Success then
            local Data: InternetTypes.JSON = HttpService:JSONDecode(Response)
            for Keys, Vals in Data do 
                print(`[InternetService]: DATA RECEIVED! DATA: {Keys}, {Vals}`)
            end
            return Data;   
        else
            
            Attempts += 1
            
            if Attempts <= MaxAttempts then
                local WaitTime = 2 + math.random(2, 4) 
                task.wait(WaitTime)
            else
                
                local DataError: InternetTypes.JSON = {
                    ["success"] = true, 
                    ["message"] = "ERROR",
                    ["origin"] = "Roblox",
                }
                
                print(`[InternetService]: FATAL ERROR, wasnt able to get data even after retries, attempting to warn Lain, ERROR: {Response}`)
                InternetService.SendServerData(DataError)

            end
        end 
    end
    return nil; 
end

function InternetService.SendServerData(DataToSend: {}): nil 

    local MaxAttempts = 3
    local Attempt = 1

    while Attempt <= MaxAttempts do

        local Success, Response = pcall(function()
            HttpService:PostAsync(URL_FLASK_Receive, HttpService:JSONEncode(DataToSend))
        end)

        if Success then 
            print(`[InternetService]: Data was sent {Response}`)
            break
        else

            Attempt += 1
            
            if Attempt <= MaxAttempts then 
                local WaitTime = 2 + math.random(2, 4)
                task.wait(WaitTime)
            else
                print(`[InternetService]: FATAL ERROR, wasn't able to send data even after retries, attempting to warn Lain, ERROR: {Response}`)
            end 
        end
    end
    return nil; 
end 

return InternetService 