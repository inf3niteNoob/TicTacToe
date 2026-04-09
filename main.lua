local board = {
   
    0,   0,   0,

    0,   0,   0,

    0,   0,   0
}

-- 0 = empty 1 = x 2= o

local currentPlayer = 1

local function overwriteboard(x,y,player)

    if board[(y-1)*3+x] ~= 0 then
        return false
    else
        board[(y-1)*3+x] = player
        return true
    end
end

local function checkwin(player)

    for i=1,3 do
        if board[(i-1)*3+1] == player and board[(i-1)*3+2] == player and board[(i-1)*3+3] == player then
            return true
        end
    end

    for i=1,3 do
        if board[i] == player and board[i+3] == player and board[i+6] == player then
            return true
        end
    end

    if board[1] == player and board[5] == player and board[9] == player then
        return true
    end

    if board[3] == player and board[5] == player and board[7] == player then
        return true
    end

    return false
end

local function printboard()

    for i=1,3 do
        for j=1,3 do
            if board[(i-1)*3+j] == 0 then
                io.write(". ")
            elseif board[(i-1)*3+j] == 1 then
                io.write("X ")
            else
                io.write("O ")
            end
        end
        print()
    end
end

local function reset()
    for i=1,9 do
        board[i] = 0
    end
end

local function main()
    reset()
    while true do
        printboard()
        print("Player " .. currentPlayer .. ", enter your move (x y): ")
        local input = io.read()
        local x, y = input:match("(%d+) (%d+)")
        x, y = tonumber(x), tonumber(y)
        if overwriteboard(x, y, currentPlayer) then
            if checkwin(currentPlayer) then
                printboard()
                print("Player " .. currentPlayer .. " wins!")
                break
            end
            currentPlayer = 3 - currentPlayer -- switch player
        else
            print("Invalid move, try again.")
        end
    end
end

main()