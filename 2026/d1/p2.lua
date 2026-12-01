-- Day 1, Part 2
-- Find three least common ids and multiply them

function read_input()
    local input = {}
    local file = assert(io.open("input.txt", "r"))
    local lines = file:lines()
    for line in lines do
        input[#input + 1] = line
    end
    return input
end

function print_table(t)
    print(t[1])
    for i, v in ipairs(t) do
        print(v)
    end
end

function compare(a, b)
    return a[2] < b[2]
end

function count_occurencies(input)
    local occurencies = {}
    for _, line in ipairs(input) do
        local already_seen = false
        for _, occurency in ipairs(occurencies) do
            if occurency[1] == line then
                already_seen = true
                occurency[2] = occurency[2] + 1
            end
        end
        if not already_seen then
            occurencies[#occurencies + 1] = { line, 1 }
        end
    end
    table.sort(occurencies, compare)
    return occurencies
end

function compute_result(t)
    local res = 1
    for i, v in ipairs(t) do
        res = res * tonumber(v[1])
    end
    return res
end

local input = read_input()
local occurencies = count_occurencies(input)
local first_three = {table.unpack(occurencies, 1, 3)}
local res = compute_result(first_three)
print(res)


