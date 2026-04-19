local ReplicatedStorage = game:GetService("ReplicatedStorage")

local camera_debug = require(ReplicatedStorage.springs.debug_tools["camera.debug"])
local spring_render = require(ReplicatedStorage.springs.render["spring.render"])
local spring_types = require(ReplicatedStorage.springs.types["spring.types"])
local utils = require(ReplicatedStorage.springs.utils)

local spring_provider = {}; type spring_provider = typeof(spring_provider)

function spring_provider.createSpring(self: spring_provider, point1: spring_types.verlet_point, point2: spring_types.verlet_point)
    --//generates visual and math spring const
    local rendered = spring_render:generate(point1, point2)
    local spring_object = {
        point1 = point1,
        point2 = point2,
        restLength = (point1.position - point2.position).Magnitude,
        stiffness = .5,
        damping = 1,
        beam = rendered.beam
    } :: spring_types.spring

    return spring_object
end

function spring_provider.getPoints(self: spring_provider, physical_points: spring_types.parts_map)
	local verlet_points = table.create(utils.hash_size(physical_points)) :: {["point_1" | "point_2"]: spring_types.verlet_point}
	local physical_point1, physical_point2 = physical_points.point_1, physical_points.point_2
    verlet_points.point_1 = {
        position = physical_point1.Position,
        previousPosition = physical_point1.Position,
        
        isPinned = true,
        mass = 10,
    }

    verlet_points.point_2 = {
        position = physical_point2.Position,
        previousPosition = physical_point2.Position,
        
        isPinned = true,
        mass = 10,
    }
    local spring = spring_provider:createSpring(verlet_points.point_1, verlet_points.point_2)
	--//verlet_poins = spring
    
    warn("Spring object", spring, "\n;", "Verlet Points:", verlet_points)
    camera_debug:pointTo(physical_point1.Position)

	return verlet_points
end

return spring_provider
