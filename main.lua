local socket = require("socket")
local tableModule = require("tableModule")
local func = require("func")

local gridRows, gridColumns = tableModule.getDimensions()
local turn = 0 -- 0 = Toot (Host), 1 = Otto (Client)
local gameOver = false

-- network setup
local function get_local_ip()
    local udp = socket.udp()
    udp:setpeername("8.8.8.8", 80)
    local ip = udp:getsockname()
    udp:close()
    return ip or "127.0.0.1"
end

io.write("Host (1) or Join (2)? ")
local choice = io.read()
local myRole = (choice == "1") and 0 or 1
local peer = nil
local port = 12345

if myRole == 0 then
    local server = assert(socket.bind("*", port))
    print("Waiting for Otto to connect on port " .. port .. "...")
    print("Tell Otto to connect to ip address: " .. get_local_ip())
    peer = assert(server:accept())
    print("Otto connected! You are Toot")
else
    io.write("Enter host's local ip address (example: 192.168.1.42): ")
    local ip = io.read()
    peer = assert(socket.tcp())
    assert(peer:connect(ip, port))
    print("Connected to Toot! You are Otto")
end

local function printGrid()
    print(tableModule.returnGrid())
end

-- applies pre-validated slot move to the board
local function applyMove(slot, player)
    local piece = (player == 0) and "T" or "O"
    local success, row, column = tableModule.place(slot, piece)
    if success then
        turn = (player == 0) and 1 or 0
        return row, column, true
    end
    return nil, nil, false
end

-- handles local input OR waits for the remote player's move over internet
local function turnFunc(currentTurn)
    printGrid()

    if currentTurn == myRole then
        print((currentTurn == 0 and "Toot's" or "Otto's") .. " Turn (You)")
        io.write("Enter slot (from 1-" .. gridColumns .. "): ")
        local number = tonumber(io.read())

        if number and number % 1 == 0 and number >= 1 and number <= gridColumns then
            local row, column, success = applyMove(number, currentTurn)
            if success then
                -- Send the valid slot to the other player
                peer:send(tostring(number) .. "\n")
                return row, column, true
            else
                print("Selected slot is full")
            end
        else
            print("Given number is not a real slot")
        end
        return nil, nil, false
    else
        print("Waiting for " .. (currentTurn == 0 and "Toot" or "Otto") .. "'s move...")
        local data, err = peer:receive()
        if not data then
            print("Connection lost: " .. tostring(err))
            gameOver = true
            return nil, nil, false
        end

        local slot = tonumber(data)
        if slot then
            local row, column, success = applyMove(slot, currentTurn)
            if success then
                return row, column, true
            end
        end
        return nil, nil, false
    end
end

local function mainLoop()
    local row, column, success = turnFunc(turn)
    if not success then return end

    local startTurn = turn
    local sequence = tableModule.checkWin(row, column)
    if sequence then print("sequence is: " .. sequence) end

    if sequence == "TOOT" and startTurn == 1 then
        printGrid()
        print("TOOT WINS!")
        gameOver = true
    elseif sequence == "OTTO" and startTurn == 0 then
        printGrid()
        print("OTTO WINS!")
        gameOver = true
    end
end

while not gameOver do
    mainLoop()
end

if peer then peer:close() end
