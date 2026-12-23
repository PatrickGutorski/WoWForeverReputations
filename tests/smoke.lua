SlashCmdList = {}
FACTION_STANDING_LABEL5 = "Friendly"
local output
print = function(message) output = message end
dofile("WoWForeverReputations/Reputations.lua")
assert(SLASH_WFR1 == "/wfr")
local function check(expected)
    output = nil
    SlashCmdList.WFR()
    assert(output and output:find(expected, 1, true), tostring(output))
end
check("unavailable")
GetWatchedFactionInfo = function() end
check("Choose a faction")
GetWatchedFactionInfo = function() return "Test", 5, 3000, 9000, 4000 end
check("Test (Friendly) 1000/6000, 5000 remaining")
C_Reputation = { GetWatchedFactionData = function()
    return {name="Test", reaction=5, currentReactionThreshold=3000,
        nextReactionThreshold=9000, currentStanding=5000}
end }
check("Test (Friendly) 2000/6000, 4000 remaining")
C_Reputation.GetWatchedFactionData = function() return {name="Max", reaction=8} end
check("WFR: Max")
assert(output == "WFR: Max")
