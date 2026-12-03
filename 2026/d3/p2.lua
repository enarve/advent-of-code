-- Day 3, Part 2
-- Count the tree squares, rotating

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

function max(a, b)
    local min = a
    if b > a then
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
                    local radius = max(height, width)
                    for r = 1, radius do
                        -- rotation
                        for alpha = 0, r-1 do
                            local x1 = i + r
                            local y1 = j
                            local x2 = i
                            local y2 = j + r
                            local x3 = i + r
                            local y3 = j + r
                            -- correct by top left point (x0+alpha, y0) rotation offset
                            x1 = x1 - alpha
                            x2 = x2 - alpha
                            x3 = x3 - alpha
                            -- rotation
                            y1 = y1 + alpha
                            y2 = y2 - alpha
                            x3 = x3 - alpha
                            -- check if inside borders
                            if x1 > 0 and x2 > 0 and x3 > 0 and y1 > 0 and y2 > 0 and y3 > 0
                                and x1 <= height and x2 <= height and x3 <= height
                                and y1 <= width and y2 <= width and y3 <= width then
                                -- check if trees
                                if arr[x1][y1] == "#" and arr[x2][y2] == "#" and arr[x3][y3] == "#" then
                                    squares = squares + 1
                                end
                            end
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


