local tableModule = require("tableModule")

local func = require("func")

local gridRows, gridColumns = tableModule.getDimensions()

local turn = 0
-- turn == 0, "Toot", turn == 1, "Otto"

local gameOver

local function printGrid()
    print(tableModule.returnGrid())
end

-- runs turn system, with input of who is up, x = 0, toot, x = 1, otto
-- returns slot that the player placed tile in and if it worked successfully, (row, column, success)
local function turnFunc(x)
    printGrid()
    if x == 0 then
        print("Toot's Turn")
    elseif x == 1 then
        print("Otto's Turn")
    end
    io.write("Enter slot (from 1-5)")
    local output = io.read()
    local slot
    local number = tonumber(output)

    if number and number % 1 == 0 and number >= 1 and number <= gridColumns then
        slot = number
        print("selected slot is: " .. slot .. " and it is a: " .. type(slot))
        if type(slot) == "number" then
            if x == 0 then
                local success, row, column = tableModule.place(slot, "T")
                if success then
                    turn = 1
                    return row, column, true
                else
                    print("selected slot is full")
                end
            elseif x == 1 then
                local success, row, column = tableModule.place(slot, "O")
                if success then
                    turn = 0
                    return row, column, true
                else
                    print("selected slot is full")
                end
            end
            
        end
    else
        print('given number is not a real slot')
        return nil, nil, false
    end
end

local function mainLoop()
    local row, column, success = turnFunc(turn)
    local startTurn = turn
    if success == false then return end

    local sequence = tableModule.checkWin(row, column)
    if sequence then print("sequence is: " .. sequence) end
    if sequence == "TOOT" and startTurn == 1 then
        print("TOOT WINS!")
        gameOver = true
    elseif sequence == "OTTO" and startTurn == 0 then
        print("OTTO WINS!")
        gameOver = true
    end
end


while true do
    if gameOver then return end
    mainLoop()
end