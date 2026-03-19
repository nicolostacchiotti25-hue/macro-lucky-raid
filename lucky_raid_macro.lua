-- Pet Simulator 99 Lucky Raid Macro Script

local petSimulator = require('petSimulator')  -- Assuming there's a module for Pet Simulator

function startLuckyRaid()
    local players = petSimulator.getPlayers()
    local luckyRaid = petSimulator.getLuckyRaid()  -- Get the current lucky raid

    if not luckyRaid then
        print('No lucky raid available.')
        return
    end

    for _, player in ipairs(players) do
        petSimulator.joinRaid(player, luckyRaid)  -- Join the raid
        print(player .. ' has joined the lucky raid!')
    end

    while luckyRaid:isActive() do  -- While the raid is active
        for _, player in ipairs(players) do
            petSimulator.attack(player, luckyRaid)  -- Attack the lucky raid boss
        end
        sleep(1)  -- Delay to prevent spamming
    end

    print('Lucky raid is over!')
end

startLuckyRaid()