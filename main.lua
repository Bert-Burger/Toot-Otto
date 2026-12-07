local tableModule = require("tableModule")

local func = require("func")

local gridRows, gridColumns = tableModule.getDimensions()

local turn = 0
-- turn == 0, "Toot", turn == 1, "Toot"
local inProcess = 0
-- 

tableModule.place(1, "T")
tableModule.place(1, "O")


local function printGrid()
    print(tableModule.returnGrid())
end

local function mainLoop()
    inProcess = 1
    if turn == 0 then
        printGrid()
        print("Toot's Turn")
        io.write("Enter slot (from 1-5)")
        local output = io.read()
        local slot
        if tonumber(output) >= 1 and tonumber(output) <= 5 then
            slot = func.round(tonumber(output))
        end
        print(slot .. " with type: " .. type(slot))
        if type(slot) == "number" then
            tableModule.place(slot, "T")
            turn = 1
            inProcess = 0
        end
    elseif turn == 1 then
        printGrid()
        print("Otto's Turn")
        io.write("Enter slot (from 1-5)")
        local output = io.read()
        local slot
        if tonumber(output) >= 1 and tonumber(output) <= 5 then
            slot = func.round(tonumber(output))
        end
        print(slot .. " with type: " .. type(slot))
        if type(slot) == "number" then
            tableModule.place(slot, "O")
            turn = 0
            inProcess = 0
        end
    end
end


while true do
    mainLoop()
end
