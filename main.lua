local tableModule = require("tableModule")

local gridRows, gridColumns = tableModule.getDimensions()

tableModule.place(1, "T")
tableModule.place(1, "O")


print(tableModule.returnGrid())
