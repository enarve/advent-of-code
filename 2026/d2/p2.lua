-- Day 2, Part 2
-- Longer path for robot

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
    for _, instruction in ipairs(program) do
        pointer = (dist + 1) % (#path)
        dist = dist + calculate_step(instruction, pointer, path)
    end
    return dist
end

function rearrange(program)
    table.sort(program, compare)
    return program
end

function value(point)
    local value = 0
    if point == "r" then
        value = 6
    elseif point == "v" then
        value = 5
    elseif point == "b" then
        value = 4
    elseif point == "g" then
        value = 3
    elseif point == "y" then
        value = 2
    elseif point == "o" then
        value = 1
    end
    return value
end

function compare(a, b)
    return value(a) > value(b)
end

function make_array(string)
    local arr = {}
    for i = 1, #string do
        arr[i] = string.sub(string, i, i)
    end
    return arr
end

local path_string = "roygbv"
local path = make_array(path_string)

local program_string = read_input()
local program = make_array(program_string)

local rearranged_program = rearrange(program)
local total_distance = run_machine(rearranged_program, path)
print(total_distance)