local ReplicatedStorage = game:GetService("ReplicatedStorage")

local spring_types = require(ReplicatedStorage.springs.types["spring.types"])

local spring_solver = {}

function spring_solver.step_physics(spring: spring_types.spring, delta: number, update_render: spring_types.update_render?)
    
end

--[[ render object
    local beam = spring.render_object

    if typeof(beam) == "Instance" then
        beam.Attachment0.WorldPosition = spring.point1.position
        beam.Attachment1.WorldPosition = spring.point2.position
    else
        print("not compatible, but not wrong soo")
    end
]]

return spring_solver