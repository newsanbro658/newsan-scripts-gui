local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/library",true))()

-- Main Window Title
local tab = library:CreateWindow("🔥 Newsan Scripts 🔥")

-- ========================
-- 💸 Money Giver Folder
-- ========================
local moneyFolder = tab:AddFolder("💸 Money Giver 💸")

-- Money Input (TextBox style)
moneyFolder:AddBox({
    text = "Enter Money (1 → 9e925)",
    flag = "money_input",
    callback = function(value)
        _G.moneyAmount = tonumber(value) or 20000
    end
})

-- Give Money Button
moneyFolder:AddButton({
    text = "💰 Get Money",
    flag = "give_money",
    callback = function()
        local amount = _G.moneyAmount or 20000
        local args = {amount}
        local moneyRemote = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("moneyRemote")
        pcall(function()
            moneyRemote:FireServer(unpack(args))
        end)
    end
})

-- ========================
-- 🎰 Auto Spin Folder
-- ========================
local spinFolder = tab:AddFolder("🎰 Auto Spin")

spinFolder:AddToggle({
    text = "Enable Auto Spin",
    flag = "auto_spin",
    callback = function(state)
        _G.autoSpin = state
        if state then
            spawn(function()
                while _G.autoSpin do
                    pcall(function()
                        game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Spin"):FireServer()
                    end)
                    task.wait(0.1)
                end
            end)
        end
    end
})

-- ========================
-- 📦 Auto Crate Folder
-- ========================
local crateFolder = tab:AddFolder("📦 Auto Crate Opener")

crateFolder:AddToggle({
    text = "Fast Auto Crate (Epic)",
    flag = "auto_crate",
    callback = function(state)
        _G.autoCrate = state
        if state then
            spawn(function()
                while _G.autoCrate do
                    local args = {"Epic",1}
                    local crateRemote = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CrateEvent")
                    pcall(function()
                        crateRemote:FireServer(unpack(args))
                    end)
                    task.wait(0.1)
                end
            end)
        end
    end
})

-- ========================
-- Close / Init
-- ========================
library:Close()
library:Init()
