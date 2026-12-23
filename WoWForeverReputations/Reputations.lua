local function showProgress()
    local name, standing, low, high, value
    if C_Reputation and C_Reputation.GetWatchedFactionData then
        local data = C_Reputation.GetWatchedFactionData()
        if data then
            name, standing = data.name, data.reaction
            low, high, value = data.currentReactionThreshold, data.nextReactionThreshold, data.currentStanding
        end
    elseif GetWatchedFactionInfo then
        name, standing, low, high, value = GetWatchedFactionInfo()
    else
        print("WFR: Watched reputation is unavailable on this client.")
        return
    end

    if not name then
        print("WFR: Choose a faction in Reputation and enable Show as Experience Bar.")
        return
    end

    local rank = standing and _G["FACTION_STANDING_LABEL" .. standing]
    local message = "WFR: " .. name .. (rank and " (" .. rank .. ")" or "")
    if low and high and value and high > low and standing ~= 8 then
        message = message .. string.format(" %d/%d, %d remaining", value - low, high - low, high - value)
    end
    print(message)
end

SLASH_WFR1 = "/wfr"
SlashCmdList.WFR = showProgress
