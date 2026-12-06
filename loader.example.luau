local RequestedFunction = {
    "MoveLocalPlayerCharacter.luau"
}

for _, i in pairs(RequestedFunction) do
    local url = "https://raw.githubusercontent.com/synapzis/lua-function/refs/heads/main/" .. i
    
    local httpSuccess, response = pcall(function()
        return game:HttpGet(url)
    end)
    
    if httpSuccess then
        local fn, syntaxError = loadstring(response)
        
        if fn then
            local runSuccess, runError = pcall(fn)
            if not runSuccess then
                warn("Runtime error -> " .. tostring(runError))
            else
                print("Successfully loaded and executed: " .. i)
            end
        else
            warn("Syntax error -> " .. tostring(syntaxError))
        end
    else
        warn("HTTP request failed -> " .. tostring(response))
    end
end
