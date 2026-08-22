export type JSON = {
    ["success"]: boolean, 
    ["message"]: string,
    ["origin"]: string, 
    ["payload"]: {} | nil, 
    ["command"]: string | nil, 
}

local InternetTypes = {}

return InternetTypes