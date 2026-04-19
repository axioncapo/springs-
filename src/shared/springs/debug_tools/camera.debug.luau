local camera_debug = {}

function camera_debug:pointTo(position:  Vector3)
    local camera = workspace.CurrentCamera
    camera.CameraType = Enum.CameraType.Scriptable

    camera.CFrame = CFrame.new(camera.CFrame.Position, position)
    camera.CameraType = Enum.CameraType.Custom
end

return camera_debug