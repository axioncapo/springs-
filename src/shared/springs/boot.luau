local ReplicatedStorage = game:GetService("ReplicatedStorage")

local create_render = require(ReplicatedStorage.springs.render["create.render"])
local points_render = require(ReplicatedStorage.springs.render["points.render"])
local spring_settings = require(ReplicatedStorage.springs.settings["spring.settings"])
local spring_provider = require(ReplicatedStorage.springs.vendor["spring.provider"])

--//setup
local spring_boot = {
    parent = create_render(Instance.new("Folder"), {
        Name = "Spring_Renders",
        Parent = workspace,
    })
}

function spring_boot:boot()
    local rendered_points = points_render:render(self.parent)
    local calculated_points = spring_provider:getPoints(rendered_points)

    warn("calculated", rendered_points, calculated_points)
end

return spring_boot
