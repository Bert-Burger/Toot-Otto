local module = {}

local gridRows = 5
local gridColumns = 5
local grid = {}
for i=1, gridRows*gridColumns do
    table.insert(grid, "X")
end
local function rowColumnErrorChecks(r, c)
    assert(r <= gridRows or r < 0, "wrong number of rows")
    assert(c <= gridColumns or c < 0, "wrong number of columns")
end
function module.getSquare(row, column)
    rowColumnErrorChecks(row, column)

    return grid[(row-1)*gridRows+column]
end
function module.setSquare(row, column, input)
    rowColumnErrorChecks(row, column)
    assert(type(input) == "string", "its not a string kid")
    table.insert(grid, (row-1)*gridRows+column+1, input)
    table.remove(grid, (row-1)*gridRows+column)
end
function module.getDimensions()
    return gridRows, gridColumns
end
function module.returnGrid()
    local total = ""
    for i=1, gridColumns do
        local temp = ""
        for x=1, gridRows do
            temp = temp .. module.getSquare(i, x) .. " "
        end
        total = total .. temp .. "\n"
    end
    return total
end
function module.place(column, letter)
    for i=gridColumns, 0, -1 do
        if module.getSquare(i, column) == "X" then
            module.setSquare(i, column, letter)
            return
        end
    end
end
return module