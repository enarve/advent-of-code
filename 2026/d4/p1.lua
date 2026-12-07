-- Day 4, Part 1
-- Restore barcodes

function read_input()
    local file = assert(io.open("test.txt", "r"))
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

function clone_table(t1)
    local t2 = {}
    for i, v in ipairs(t1) do
        t2[i] = v
    end
    return t2
end

-- function simplify(line)
--     local index = -1
--     for i = 1, #line do
--         if line[i] ~= "?" then
--             index = i
--         end
--     end
--     return line
-- end

function count_instructions(line)
    local count = 0
    print("line:", line)
    if #line > 0 then
        -- line = simplify()
        
        -- idea: strip longest ?-mark subsequence
        
        -- line = string.match(line, "^?*(.-)?*$")
        -- print("stripped", line)
        if #line == 0 then
	        return 1
        end
        
        local instructions = {}
        local buffer = {}
        local repeat_count = 0
        for _, c in ipairs(split_in_chars(line)) do
            -- if #buffer > 0 then
                -- print(table.concat(instructions), "buffer:", table.concat(buffer), repeat_count)
            -- end
            if #instructions == 0 then
                table.insert(instructions, c)
            else
                if #buffer >= #instructions then
                    -- clean buffer if found repeated pattern
                    buffer = {}
                    repeat_count = repeat_count + 1
                end
                -- if c == "?" then
	               --  table.insert(buffer, instructions[#buffer+1])
                -- else
                    table.insert(buffer, c)
                -- end
                if c ~= instructions[#buffer] and c ~= "?" and instructions[#buffer] ~= "?" then
                    -- print(#instructions, table.concat(instructions), #buffer, table.concat(buffer), "rep:", repeat_count, c)
                    -- write instruction pattern to instruction, if pattern failed on c
                    local old_instructions = clone_table(instructions)
                    while repeat_count > 0 do
                        for k = 1, #old_instructions do
                            instructions[#instructions + 1] = old_instructions[k]
                        end
                        repeat_count = repeat_count - 1
                    end
                    -- write buffer to instruction
                    for k = 1, #buffer do
                        instructions[#instructions + 1] = buffer[k]
                    end
                    -- clean buffer
                    buffer = {}
                    print("->", table.concat(instructions))
                end
            end
        end
        print("instruction:", table.concat(instructions))
        count = count + #instructions
    end
    print("count:", count)
    print()
    return count
end

local total_count = 0
local lines = split_in_lines(read_input())
for line in lines do
    total_count = total_count + count_instructions(line)
end
print(total_count)