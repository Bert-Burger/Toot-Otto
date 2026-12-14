
local module = {}

local gridRows = 5
local gridColumns = 5
local grid = {}

-- inserts nil into grid
for _ = 1, gridRows * gridColumns do
    table.insert(grid, nil)
end

-- checks if given rows and columns exist in grid
local function rowColumnErrorChecks(row, column)
    row = tonumber(row)
    column = tonumber(column)

    if not row or not column then
        return false
    end

    if type(row) ~= "number" or type(column) ~= "number" then
        return false
    end

    if row % 1 ~= 0 or column % 1 ~= 0 then
        return false
    end

    if row < 1 or row > gridRows then
        return false
    end

    if column < 1 or column > gridColumns then
        return false
    end

    return true
end

function module.getSquare(row, column)
    row = tonumber(row)
    column = tonumber(column)

    if not rowColumnErrorChecks(row, column) then
        return nil
    end

    return grid[(row - 1) * gridColumns + column]
end

function module.setSquare(row, column, input)
    row = tonumber(row)
    column = tonumber(column)

    if not rowColumnErrorChecks(row, column) then
        return false
    end

    if type(input) ~= "string" then
        return false
    end

    grid[(row - 1) * gridColumns + column] = input
    return true
end

function module.getDimensions()
    return gridRows, gridColumns
end

-- returns the current grid as a string
function module.returnGrid()
    local total = ""

    local horizontalLine = string.rep("+---", gridColumns) .. "+\n"

    for i = 1, gridRows do
        local temp = ""

        for x = 1, gridColumns do
            local square = module.getSquare(i, x)

            if not square then
                temp = temp .. "|   "
            else
                temp = temp .. "| " .. square .. " "
            end
        end

        temp = temp .. "|\n"

        total = total .. horizontalLine .. temp
    end

    total = total .. horizontalLine

    return total
end

-- returns true if worked, otherwise, false
function module.place(column, letter)
    column = tonumber(column)

    if not column or type(letter) ~= "string" then
        return false
    end

    if not rowColumnErrorChecks(1, column) then
        return false
    end

    for i = gridRows, 1, -1 do
        if not module.getSquare(i, column) then
            module.setSquare(i, column, letter)
            return true, i, column
        end
    end

    -- this runs when selected slot is full
    return false
end

-- 4 directional vectors to check for wins
local directions = {
    {0, 1},
    {1, 0},
    {1, 1},
    {1, -1}
}

-- checks for winning move
function module.checkWin(row, column)
    row = tonumber(row)
    column = tonumber(column)

    if not rowColumnErrorChecks(row, column) then
        return false
    end

    for _, direction in ipairs(directions) do
        for offset = -3, 0 do
            local sequence = ""

            for i = 0, 3 do
                local newRow = row + direction[1] * (offset + i)
                local newColumn = column + direction[2] * (offset + i)

                local square = module.getSquare(newRow, newColumn)

                if not square then
                    break
                end

                sequence = sequence .. square
            end

            if #sequence == 4 then
                if sequence == "TOOT" or sequence == "OTTO" then
                    return sequence
                end
            end
        end
    end

    return false
end

return module
