local utils = {}

function utils.hash_size<v>(hash: v)
	local count = 0
    
	for _, _ in hash do
		count += 1
	end

	return count
end

return utils
