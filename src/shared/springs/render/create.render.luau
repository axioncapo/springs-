local ReplicatedStorage = game:GetService("ReplicatedStorage")
local render_types = require(ReplicatedStorage.springs.types["render.types"])

return function<V>(Instance: V, propertys: render_types.propertyMap<V>): V
    for key, value in propertys do Instance[key] =value end
    return Instance
end
