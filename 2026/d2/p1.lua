-- Day 2, Part 1
-- How far will robot go

function read_input()
    local file = assert(io.open("input.txt", "r"))
    local input = file:read()
    return input
end

function calculate_step(instruction, pointer, path)
    local step = 0
    if instruction == path[pointer] then
        step = #path
    else
        local step_pointer = pointer
        while path[step_pointer] ~= instruction do
            if step_pointer == #path then
                step_pointer = 1
                step = step + 1
            else
                step_pointer = step_pointer + 1
                step = step + 1
            end
        end
    end
    return step
end

function run_machine(program, path)
    local dist = 0
    local pointer
    for instruction in program:gmatch(".") do
        pointer = (dist+1) % (#path)
        dist = dist + calculate_step(instruction, pointer, path)
    end
    return dist
end

local path_string = "roygbv"
local path = {}
for i=1, #path_string do
	path[i] = string.sub(path_string, i, i)
end
local input_program = read_input()
local total_distance = run_machine(input_program, path)
print(total_distance)