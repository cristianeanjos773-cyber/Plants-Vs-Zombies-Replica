--!strict 

local HttpService = game:GetService("HttpService")

local URL_FLASK = "http://localhost:5000/Receive"


local InternetService = {}


function InternetService.ReadServerData(): {} | nil
    local MaxAttempts = 3
    local Attempts = 0 

    for i = Attempts, MaxAttempts do 
        
        local Success, Response = pcall(function()
            return HttpService:GetAsync(URL_FLASK)
        end)

        if Success then
            local Data = HttpService:JSONDecode(Response)
            return Data  
        else
            Attempts += 1
            
            if Attempts < MaxAttempts then
                local WaitTime = 2 + math.random(2, 4) 
                task.wait(WaitTime)
            else
                
                local DataError = {
                    ["Message"] = "ERROR",
                    ["Origin"] = "Roblox", 
                }
                
                print(`[InternetService]: FATAL ERROR, wasnt able to get data even after retries, attempting to warn Lain, ERROR: {Response} `)
                InternetService.SendServerData(DataError)
            
            end

        end 

    end

    return

end

function InternetService.SendServerData(DataToSend: string | {}) 

    local MaxAttempts = 3
    local Attempts = 0

    for i = Attempts, MaxAttempts do 

        local Success, Response = pcall(function()
            HttpService:PostAsync(URL_FLASK, DataToSend)
        end)

        if Success then 
            break
        else
            if Attempts < MaxAttempts then 
                local WaitTime = 2 + math.random(2, 4)
                task.wait(WaitTime)
            else
                print(`[InternetService]: FATAL ERROR, wasnt able to send data even after retries, attempting to warn Lain, ERROR: {Response}`)
            end 
        end

    end 

end 

return InternetService 