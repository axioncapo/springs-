local ReplicatedStorage = game:GetService("ReplicatedStorage")

local spring_types = require(ReplicatedStorage.springs.types["spring.types"])

local spring_render = {}
type spring_render = typeof(spring_render)

function spring_render.generate(
	self: spring_render,
	point1: spring_types.verlet_point,
	point2: spring_types.verlet_point
): spring_types.spring_render
	local attachment1, attachment2 =
		Instance.new("Attachment", workspace.Terrain), Instance.new("Attachment", workspace.Terrain)
	local beam = Instance.new("Beam", workspace.Terrain)

	attachment1.WorldPosition = point1.position
	attachment2.WorldPosition = point2.position

	beam.Attachment0 = attachment1
	beam.Attachment1 = attachment2

	beam.FaceCamera = true
	beam.Color = ColorSequence.new(Color3.new(0, 0, 0))

	return {
		attachment1 = attachment1,
		attachment2 = attachment2,
		beam = beam,
	}
end

return spring_render
