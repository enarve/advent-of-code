-- Day 3, Part 1
-- Count the tree squares

function read_input()
    local file = assert(io.open("input.txt", "r"))
    local input = file:read("a")
    return input
end

function split_in_lines(s)
    return string.gmatch(s, "[^\r\n]+")
end

function split_in_chars(s)
    local arr = {}
    for c in string.gmatch(s, ".") do
        table.insert(arr, c)
    end
    return arr
end

function min(a, b)
    local min = a
    if b < a then
        min = b
    end
    return min
end

function make_array(input)
    local arr = {}
    for line in split_in_lines(input) do
        local line_arr = split_in_chars(line)
        table.insert(arr, line_arr)
    end
    return arr
end

function count_squares(arr)
    local squares = 0
    local height = #arr
    if height > 0 then
        local width = #arr[1]
        for i=1, height do
            for j=1, width do
    	        if arr[i][j] == "#" then
                    -- found possible top right corner
                    -- look for squares
                    local radius = min(height - i, width - j)
					for l=1, radius do
						if arr[i+l][j] == "#" and arr[i][j+l] == "#" and arr[i+l][j+l] == "#" then
							squares = squares + 1
						end
					end
                end
            end
        end
    end
    return squares
end

local input = read_input()
local arr = make_array(input)
local squares = count_squares(arr)
print(squares)


