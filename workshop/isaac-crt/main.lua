local mod = RegisterMod("Isaac CRT", 1)

-- 1.0.3 migration only. Remove everything below RegisterMod next release.
-- Older DLLs expose no version to Lua. Announce availability, never status.
local game = Game()
local start
local shown

local function line(text, y, alpha)
    local x = (Isaac.GetScreenWidth() - Isaac.GetTextWidth(text)) / 2
    Isaac.RenderText(text, x + 1, y + 1, 0, 0, 0, alpha)
    Isaac.RenderText(text, x, y, 1, 1, 1, alpha)
end

local function render()
    if game:IsPaused() then return end
    local elapsed = game:GetFrameCount() - start
    if elapsed < 0 then return end
    if elapsed >= 90 then
        mod:RemoveCallback(ModCallbacks.MC_POST_RENDER, render)
        start = nil
        return
    end

    local y = Isaac.GetScreenHeight() - 43
    local alpha = math.min(0.9, (90 - elapsed) / 15)
    line("Isaac CRT 1.0.3 is available!", y, alpha)
    line("Download the latest DLL from GitHub.", y + 12, alpha)
    if not shown then
        shown = true
        mod:SaveData("1.0.3")
    end
end

mod:AddCallback(ModCallbacks.MC_POST_GAME_STARTED, function()
    if start then
        mod:RemoveCallback(ModCallbacks.MC_POST_RENDER, render)
        start = nil
    end
    if mod:HasData() then return end
    shown = false
    start = game:GetFrameCount() + 60
    mod:AddCallback(ModCallbacks.MC_POST_RENDER, render)
end)
