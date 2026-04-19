local ReplicatedStorage = game:GetService("ReplicatedStorage")
local render_types = require(ReplicatedStorage.springs.types["render.types"])
local spring_types = require(ReplicatedStorage.springs.types["spring.types"])
local points = {
	parts_to_render = {
		point_1 = {
			Position = Vector3.new(0, 0, 0),
			Size = Vector3.one * .7,
			Anchored = true,
			CanCollide = false,
			CanTouch = false,
			CanQuery = false,
			BrickColor = BrickColor.Red(),
		} :: render_types.propertyMap<BasePart>,

		point_2 = {
			Position = Vector3.new(0, 8, 0),
			Size = Vector3.one * .7,
			Anchored = true,
			CanCollide = false,
			CanTouch = false,
			CanQuery = false,
			BrickColor = BrickColor.Red(),
		} :: render_types.propertyMap<BasePart>,
	},
}

local parts_to_render = points.parts_to_render

function points:render(owner: Folder)
	assert(owner, `expected a parent for parts`)
	local parts = {} :: spring_types.parts_map
	
    for index, map in parts_to_render do
        local new_one = Instance.new("Part", owner)

        for key, value in map do
            new_one[key] = value
        end

		new_one.Name = index
		new_one.Parent = owner

		print("rendered", new_one)
        parts[index] = new_one
	end
    
    return parts
end

return points
