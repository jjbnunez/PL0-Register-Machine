--[[ disk_local_data_source.lua ]]

local InstructionImplementation = require("domain.entities.instruction.instruction_implementation")

local M = {}

function M.get_instructions()
    local ifp = assert(io.open("input_file.txt", "r"))
    local ofp = assert(io.open("op_printout.txt", "w"))
    local ofp2 = assert(io.open("stack_trace.txt", "w"))

    local lines = {}
    for line in ifp:lines() do
        table.insert(lines, line)
    end

    ifp:close()
    ofp:close()
    ofp2:close()

    local instructions = {}

    for i = 0, #lines - 1 do
        local numbers = {}
        for number in string.gmatch(lines[i + 1], "%d+") do
            numbers[#numbers + 1] = number
        end
        local instruction = InstructionImplementation:new()
        local op = tonumber(numbers[1])
        local r = tonumber(numbers[2])
        local l = tonumber(numbers[3])
        local m = tonumber(numbers[4])
        instruction:setOp(op)
        instruction:setR(r)
        instruction:setL(l)
        instruction:setM(m)
        instructions[i] = instruction
    end

    return instructions
end

return M
