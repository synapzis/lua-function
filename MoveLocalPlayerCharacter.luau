local PathfindingService = game:GetService("PathfindingService")
local Players = game:GetService("Players")

function MoveLocalPlayerCharacter(targetPosition, agentConfig) 
    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local humanoid = character:WaitForChild("Humanoid")
    local rootPart = character:WaitForChild("HumanoidRootPart")

    local config = {
        AgentRadius = 2,
        AgentHeight = 5,
        AgentCanJump = true,
    }

    if agentConfig ~= nil then
        for key, value in pairs(agentConfig) do
            config[key] = value
        end
    end

    local path = PathfindingService:CreatePath(config)

    local success, errorMessage = pcall(function()
        path:ComputeAsync(rootPart.Position, targetPosition)
    end)

    if success and path.Status == Enum.PathStatus.Success then
        local waypoints = path:GetWaypoints()
        
        for _, waypoint in ipairs(waypoints) do
            humanoid:MoveTo(waypoint.Position)
            
            if waypoint.Action == Enum.PathWaypointAction.Jump then
                humanoid.Jump = true
            end
            
            local reached = false
            local connection
            connection = humanoid.MoveToFinished:Connect(function(isReached)
                reached = true
                connection:Disconnect()
            end)
            
            task.spawn(function()
                task.wait(2)
                if not reached then
                    connection:Disconnect()
                    reached = true
                end
            end)
            
            repeat task.wait() until reached
        end
        
        print("Successfully reached the target position!")
    else
        warn("Pathfinding failed: " .. tostring(errorMessage))
    end
end

--MoveLocalPlayerCharacter(Vector3.new(0, 5, -35), { AgentRadius = 3 })
