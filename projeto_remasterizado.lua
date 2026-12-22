local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

_G.Settings = _G.Settings or {}

local DEFAULT_SETTINGS = {
    Auto_Farm_Level = false,
    Auto_Buso = true,
    Above_Dis = 7,
    Behind_Dis = 7,
}

for key, value in pairs(DEFAULT_SETTINGS) do
    if _G.Settings[key] == nil then
        _G.Settings[key] = value
    end
end

firstsea = true

local QUEST_TIERS = {
    { maxLevel = 9, mon = "Bandit [Lv. 5]", qn = "BanditQuest1", qc = 1, title = "Bandit", cmon = CFrame.new(1036.70374, 81.010025, 1595.24316, 0.86694622, -6.96012e-08, -0.498401672, 5.63759e-08, 1, -4.15856e-08, 0.498401672, 7.95467e-09, 0.86694622) },
    { maxLevel = 14, mon = "Monkey [Lv. 14]", qn = "JungleQuest", qc = 1, title = "Monkey", cmon = CFrame.new(-1766.48645, 61.1783829, 45.2352715, 0.756809533, -2.02976e-08, -0.65363574, 4.24679e-08, 1, 1.81179e-08, 0.65363574, -4.14704e-08, 0.756809533) },
    { maxLevel = 29, mon = "Gorilla [Lv. 20]", qn = "JungleQuest", qc = 2, title = "Gorilla", cmon = CFrame.new(-1133.13049, 40.8067093, -525.448364, 0.899749458, 1.02658e-07, 0.436406821, -9.67617e-08, 1, -3.57389e-08, -0.436406821, -1.00715e-08, 0.899749458) },
    { maxLevel = 39, mon = "Shanda [Lv. 475]", qn = "BuggyQuest1", qc = 1, title = "Pirate", cmon = CFrame.new(-1184.51367, 56.888401, 4016.8396, -0.459794283, -6.09783e-08, -0.888025463, 5.4677e-10, 1, -6.89504e-08, 0.888025463, -3.21885e-08, -0.459794283) },
    { maxLevel = 59, mon = "Royal Squad [Lv. 525]", qn = "BuggyQuest1", qc = 2, title = "Brute", cmon = CFrame.new(-1184.51367, 56.888401, 4016.8396, -0.459794283, -6.09783e-08, -0.888025463, 5.4677e-10, 1, -6.89504e-08, 0.888025463, -3.21885e-08, -0.459794283) },
    { maxLevel = 74, mon = "Desert Bandit [Lv. 60]", qn = "DesertQuest", qc = 1, title = "Desert Bandit", cmon = CFrame.new(1517.31165, 14.7953005, 4393.42822, -0.290638596, 3.15129e-08, -0.956832886, 8.90123e-09, 1, 3.02309e-08, 0.956832886, 2.69265e-10, -0.290638596) },
    { maxLevel = 89, mon = "Desert Officer [Lv. 70]", qn = "DesertQuest", qc = 2, title = "Desert Officer", cmon = CFrame.new(1517.31165, 14.7953005, 4393.42822, -0.290638596, 3.15129e-08, -0.956832886, 8.90123e-09, 1, 3.02309e-08, 0.956832886, 2.69265e-10, -0.290638596) },
    { maxLevel = 99, mon = "Snow Bandit [Lv. 90]", qn = "SnowQuest", qc = 1, title = "Snow Bandit", cmon = CFrame.new(1410.25354, 126.530884, -1513.59827, -0.618696988, -5.69031e-10, 0.78562969, -6.95173e-10, 1, 1.76839e-10, -0.78562969, -4.36739e-10, -0.618696988) },
    { maxLevel = 119, mon = "Snowman [Lv. 100]", qn = "SnowQuest", qc = 2, title = "Snowman", cmon = CFrame.new(1218.8634, 142.375412, -1485.21155, 0.329565495, 3.47959e-08, -0.944132805, 5.52242e-08, 1, 5.61318e-08, 0.944132805, -7.06381e-08, 0.329565495) },
    { maxLevel = 149, mon = "Chief Petty Officer [Lv. 120]", qn = "MarineQuest2", qc = 1, title = "Chief Petty Officer", cmon = CFrame.new(-4604.7334, 55.2706528, 4411.19922, -0.165601104, -0.00443460373, 0.98618257, -2.12489e-10, 0.999989867, 0.00449669221, -0.986192644, 0.000744656834, -0.16559957) },
    { maxLevel = 174, mon = "Sky Bandit [Lv. 150]", qn = "SkyQuest", qc = 1, title = "Sky Bandit", cmon = CFrame.new(-4956.18701, 296.087555, -2905.59302, -0.999946296, -1.56687e-08, -0.0103730513, -1.50774e-08, 1, -5.70826e-08, 0.0103730513, -5.69232e-08, -0.999946296) },
    { maxLevel = 249, mon = "Dark Master [Lv. 175]", qn = "SkyQuest", qc = 2, title = "Dark Master", cmon = CFrame.new(-5224.76172, 430.11087, -2279.73486, -0.875366688, 0.0112008806, -0.48333016, -2.15239324e-05, 0.999730706, 0.023207128, 0.48345992, 0.0203251429, -0.875130594) },
    { maxLevel = 299, mon = "Toga Warrior [Lv. 250]", qn = "ColosseumQuest", qc = 1, title = "Toga Warrior", cmon = CFrame.new(-1830.43762, 48.944252, -2743.79077, 0.9984622, -0.00192281546, 0.0554001257, -1.7921e-09, 0.999398232, 0.0346868336, -0.0554336607, -0.0346334875, 0.997861564) },
    { maxLevel = 324, mon = "Military Soldier [Lv. 300]", qn = "MagmaQuest", qc = 1, title = "Military Soldier", cmon = CFrame.new(-5366.47705, 61.3768997, 8556.12012, 0.141619563, -2.26717e-08, -0.989921093, -4.05928e-08, 1, -2.87098e-08, 0.989921093, 4.42496e-08, 0.141619563) },
    { maxLevel = 374, mon = "Military Spy [Lv. 325]", qn = "MagmaQuest", qc = 2, title = "Military Spy", cmon = CFrame.new(-5805.02734, 99.7940063, 8784.0459, -0.0944378451, -5.72376e-10, 0.995530784, -1.8104e-09, 1, 4.03208e-10, -0.995530784, -1.76423e-09, -0.0944378451) },
    { maxLevel = 399, mon = "Fishman Warrior [Lv. 375]", qn = "FishmanQuest", qc = 1, title = "Fishman Warrior", cmon = CFrame.new(61070.1211, 66.9227676, 1525.00977, -0.614753902, 4.80548e-08, 0.788718998, 1.06642e-07, 1, 2.21926e-08, -0.788718998, 9.77536e-08, -0.614753902) },
    { maxLevel = 449, mon = "Fishman Commando [Lv. 400]", qn = "FishmanQuest", qc = 2, title = "Fishman Commando", cmon = CFrame.new(61891.9961, 75.8156433, 1393.4491, -0.319826603, 0, -0.947476268, 0, 1.00000012, 0, 0.947476268, 0, -0.319826603) },
    { maxLevel = 474, mon = "God's Guard [Lv. 450]", qn = "SkyExp1Quest", qc = 1, title = "God's Guard", cmon = CFrame.new(-4722.36279, 853.782532, -1939.90576, 0.965356886, -1.61061e-08, 0.260933161, 9.01603e-09, 1, 2.8369e-08, -0.260933161, -2.50336e-08, 0.965356886) },
    { maxLevel = 524, mon = "Shanda [Lv. 475]", qn = "SkyExp1Quest", qc = 2, title = "Shanda", cmon = CFrame.new(-7750.50391, 5577.92236, -488.500214, 0.999135256, 9.21269e-08, 0.0415787585, -9.31971e-08, 1, 2.3802e-08, -0.0415787585, -2.76564e-08, 0.999135256) },
    { maxLevel = 549, mon = "Royal Squad [Lv. 525]", qn = "SkyExp2Quest", qc = 1, title = "Royal Squad", cmon = CFrame.new(-7646.66504, 5637.42529, -1421.20361, 0.827447474, 0, 0.561543405, 0, 1, 0, -0.561543465, 0, 0.827447414) },
    { maxLevel = 624, mon = "Royal Soldier [Lv. 550]", qn = "SkyExp2Quest", qc = 2, title = "Royal Soldier", cmon = CFrame.new(-7943.40625, 5637.42529, -1766.35815, 0.745582879, -7.29154e-07, -0.666412115, 2.66789e-13, 1, -1.09415e-06, 0.666412115, 8.15779e-07, 0.745582879) },
    { maxLevel = 649, mon = "Galley Pirate [Lv. 625]", qn = "FountainQuest", qc = 1, title = "Galley Pirate", cmon = CFrame.new(5539.56641, 112.785339, 4069.04102, 0.964313209, 4.53156e-08, 0.264764071, -2.57879e-08, 1, -7.72308e-08, -0.264764071, 6.7647e-08, 0.964313209) },
    { maxLevel = math.huge, mon = "Galley Captain [Lv. 650]", qn = "FountainQuest", qc = 2, title = "Galley Captain", cmon = CFrame.new(5533.67285, 89.4192734, 4854.56348, -0.953377187, 2.04073e-08, 0.301781297, 1.89821e-08, 1, -7.65524e-09, -0.301781297, -1.5699e-09, -0.953377187) },
}

local cachedLevel = nil

function CheckLevel()
    if not firstsea then
        return
    end

    local level = LocalPlayer.Level.Value
    if level == cachedLevel and CMON ~= nil then
        return
    end

    for _, tier in ipairs(QUEST_TIERS) do
        if level <= tier.maxLevel then
            cachedLevel = level
            Mon = tier.mon
            QN = tier.qn
            QC = tier.qc
            TITLE = tier.title
            CMON = tier.cmon
            return
        end
    end
end

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

toggles = {}
dropdowns = {}
slides = {}
inputs = {}

local Window = WindUI:CreateWindow({
    Title = "immortals - Projeto Remasterizado",
    Author = "by kenh4x",
    Folder = "Winnable_Official",
    Size = UDim2.fromOffset(580, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    Transparent = true,
    Theme = "Dark",
    Resizable = true,
    SideBarWidth = 200,
    BackgroundImageTransparency = 0.42,
    HideSearchBar = true,
    ScrollBarEnabled = false,
    User = {
        Enabled = false,
        Anonymous = true,
        Callback = function()
            print("clicked")
        end,
    },
})

Window:SetBackgroundImage("rbxassetid://86949082023913")

WindUI:AddTheme({
    Name = "AxelSunset",
    Accent = Color3.fromHex("#ff8800"),
    Background = Color3.fromHex("#161109"),
    BackgroundTransparency = 0,
    Outline = Color3.fromHex("#ffaa00"),
    Text = Color3.fromHex("#fff8e7"),
    Placeholder = Color3.fromHex("#e6a845"),
    Button = Color3.fromHex("#2c1d09"),
    ButtonHover = Color3.fromHex("#3d270b"),
    Icon = Color3.fromHex("#ffcc00"),
    Hover = Color3.fromHex("#ffbe33"),
    WindowBackground = Color3.fromHex("#140f08"),
    WindowShadow = Color3.fromHex("#000000"),
    WindowTopbarButtonIcon = Color3.fromHex("#ffd000"),
    WindowTopbarTitle = Color3.fromHex("#fff8e7"),
    WindowTopbarAuthor = Color3.fromHex("#ffaa00"),
    WindowTopbarIcon = Color3.fromHex("#ffbb00"),
    TabBackground = Color3.fromHex("#241808"),
    TabTitle = Color3.fromHex("#f5e6c8"),
    TabIcon = Color3.fromHex("#ffbb00"),
    ElementBackground = Color3.fromHex("#241707"),
    ElementBackgroundHover = Color3.fromHex("#332009"),
    ElementTitle = Color3.fromHex("#fff8e7"),
    ElementDesc = Color3.fromHex("#ffbe4d"),
    ElementIcon = Color3.fromHex("#ffaa00"),
    PopupBackground = Color3.fromHex("#1a1208"),
    PopupBackgroundTransparency = 0,
    PopupTitle = Color3.fromHex("#fff8e7"),
    PopupContent = Color3.fromHex("#ffd275"),
    PopupIcon = Color3.fromHex("#ffcc00"),
    DialogBackground = Color3.fromHex("#1a1208"),
    DialogBackgroundTransparency = 0,
    DialogTitle = Color3.fromHex("#fff8e7"),
    DialogContent = Color3.fromHex("#ffd275"),
    DialogIcon = Color3.fromHex("#ffcc00"),
    Toggle = Color3.fromHex("#2c1d09"),
    ToggleBar = Color3.fromHex("#ff9d00"),
    Checkbox = Color3.fromHex("#2c1d09"),
    CheckboxIcon = Color3.fromHex("#ffd000"),
    Slider = Color3.fromHex("#2c1d09"),
    SliderThumb = Color3.fromHex("#ffaa00"),
})

WindUI:SetTheme("AxelSunset")

local MainSection = Window:Section({
    Title = "Main",
    Opened = true,
})

local MainTab = MainSection:Tab({
    Title = "Main",
    Icon = "sword",
    Locked = false,
})

local StatsTab = MainSection:Tab({
    Title = "Stats",
    Icon = "dna",
    Locked = false,
})

local ShopTab = MainSection:Tab({
    Title = "Shop",
    Icon = "shopping-bag",
    Locked = false,
})

local MiscTab = MainSection:Tab({
    Title = "Misc",
    Icon = "ellipsis",
    Locked = false,
})

if Premiums then
    Window:Tag({
        Title = "Premium",
        Icon = "crown",
        Color = Color3.fromHex("#4ef57b"),
        Radius = 6,
    })
end

Window:Tag({
    Title = "K",
    Icon = "settings",
    Color = Color3.fromHex("#ffaa00"),
    Radius = 6,
})

if no_ui then
    Window:EditOpenButton({
        Title = "Open Winnable UI",
        CornerRadius = UDim.new(0, 16),
        StrokeThickness = 2,
        Color = ColorSequence.new(Color3.fromHex("FF0F7B"), Color3.fromHex("F89B29")),
        OnlyMobile = true,
        Enabled = true,
        Draggable = true,
    })
end

Window:SetToggleKey(Enum.KeyCode.K)

local function addToggle(tab, key, title, desc)
    toggles[key] = tab:Toggle({
        Title = title,
        Desc = desc,
        Icon = "circle-check-big",
        Type = "Checkbox",
        Value = _G.Settings[key] or false,
        Callback = function(value)
            _G.Settings[key] = value
        end,
    })
end

MainTab:Section({ Title = "Main Menu" })
MainTab:Divider()

addToggle(MainTab, "Auto_Farm_Level", "Auto Farm Level", "Auto Farm Your Level Until MAX.")

slides.Above_Dis = MainTab:Slider({
    Title = "Height",
    Desc = "Auto Farm Height",
    Step = 1,
    Value = {
        Min = -10,
        Max = 10,
        Default = _G.Settings.Above_Dis,
    },
    Callback = function(value)
        _G.Settings.Above_Dis = value
    end,
})

slides.Behind_Dis = MainTab:Slider({
    Title = "Distance",
    Desc = "Auto Farm Distance",
    Step = 1,
    Value = {
        Min = -10,
        Max = 10,
        Default = _G.Settings.Behind_Dis,
    },
    Callback = function(value)
        _G.Settings.Behind_Dis = tonumber(value)
    end,
})

MainTab:Select()

addToggle(MainTab, "Auto_Buso", "Auto Buso", "Auto Buy Buso And Turn It For You.")
addToggle(MainTab, "Auto_Accessories", "Auto Equip Accessories", "Auto Equip Your Accessories.")
addToggle(MainTab, "Auto_Buy_x2", "Auto Buy x2 XP (Candy)", "Auto Buy x2 XP Thought The Candy Event Shop.")

addToggle(StatsTab, "Auto_Add_Melee", "Melee", "Auto Add Melee Stats By 3 Every 30 ms.")
addToggle(StatsTab, "Auto_Add_Defense", "Defense", "Auto Add Defense Stats By 3 Every 30 ms.")
addToggle(StatsTab, "Auto_Add_Sword", "Sword", "Auto Add Sword Stats By 3 Every 30 ms.")
addToggle(StatsTab, "Auto_Add_Gun", "Gun", "Auto Add Gun Stats By 3 Every 30 ms.")
addToggle(StatsTab, "Auto_Add_Fruit", "Blox Fruit", "Auto Add Blox Fruit Stats By 3 Every 30 ms.")

local function notify(title, content)
    pcall(function()
        if type(WindUI.Notify) == "function" then
            WindUI:Notify({
                Title = title,
                Content = content,
                Duration = 4,
            })
        end
    end)
end

local function formatBeli(amount)
    if type(amount) ~= "number" or amount <= 0 then
        return "Drop / Quest"
    elseif amount == math.huge then
        return "Gamepass / Not Sold"
    end
    local formatted = tostring(math.floor(amount)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
    return "$" .. formatted
end

local function hasToolInHandOrBag(toolName)
    local character = LocalPlayer.Character
    if character and character:FindFirstChild(toolName) then
        return true
    end
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    return backpack ~= nil and backpack:FindFirstChild(toolName) ~= nil
end

local function buyAndEquipWeapon(itemName, dealerRemoteName)
    if hasToolInHandOrBag(itemName) then
        notify("Shop", itemName .. " is already in your backpack.")
        return
    end

    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then
        notify("Shop", "Remotes folder not found.")
        return
    end

    local invRemote = remotes:FindFirstChild("InventoryRequest1")
    if invRemote then
        local isStored = false
        local okOpen, inv = pcall(function()
            return invRemote:InvokeServer("Open", nil)
        end)
        if okOpen and type(inv) == "table" then
            if inv.Current == itemName then
                pcall(function() invRemote:InvokeServer("Exit", nil) end)
                notify("Shop", itemName .. " is already equipped.")
                return
            end
            if type(inv.Stored) == "table" then
                for _, item in ipairs(inv.Stored) do
                    if item == itemName then
                        isStored = true
                        break
                    end
                end
            end
            if isStored then
                pcall(function() invRemote:InvokeServer("Load", itemName) end)
                pcall(function() invRemote:InvokeServer("Exit", nil) end)
                notify("Shop", "Equipped " .. itemName .. " from storage.")
                return
            end
        end
        pcall(function() invRemote:InvokeServer("Exit", nil) end)
    end

    local dealer = remotes:FindFirstChild(dealerRemoteName)
    if not dealer then
        notify("Shop", dealerRemoteName .. " remote not found.")
        return
    end

    local okBuy, res = pcall(function()
        return dealer:InvokeServer("Buy", itemName)
    end)
    if not okBuy then
        notify("Shop", "Purchase failed: " .. tostring(res))
        return
    end

    local status = type(res) == "table" and res.Status or tostring(res)
    if status == "Success" or status == "Already" then
        task.wait(0.25)
        if not hasToolInHandOrBag(itemName) and invRemote then
            pcall(function() invRemote:InvokeServer("Open", nil) end)
            pcall(function() invRemote:InvokeServer("Load", itemName) end)
            pcall(function() invRemote:InvokeServer("Exit", nil) end)
        end
        notify("Shop", status == "Success" and ("Purchased " .. itemName .. "!") or ("You already own " .. itemName .. "."))
    elseif status == "NoMoney" then
        notify("Shop", "Not enough Beli to buy " .. itemName .. ".")
    else
        notify("Shop", itemName .. ": " .. tostring(status))
    end
end

local FALLBACK_SWORD_PRICES = {
    Cutlass = 1000,
    Katana = 1000,
    ["Dual Katana"] = 12000,
    ["Iron Mace"] = 25000,
    ["Triple Katana"] = 60000,
    Pipe = 100000,
    ["Dual-Headed Blade"] = 400000,
    ["Soul Cane"] = 750000,
    Bisento = 1200000,
    ["Dark Blade"] = math.huge,
}

local function getSwordList()
    local names = {}
    local ok, swordData = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("SwordData"))
    end)
    if ok and type(swordData) == "table" and type(swordData.Swords) == "table" then
        for name in pairs(swordData.Swords) do
            table.insert(names, name)
        end
        table.sort(names)
    end
    if #names == 0 then
        names = {
            "Bisento", "Cutlass", "Dark Blade", "Dual Katana",
            "Dual-Headed Blade", "Iron Mace", "Katana", "Pipe",
            "Pole (1st Form)", "Saber", "Shark Saw", "Shisui",
            "Soul Cane", "Trident", "Triple Dark Blade",
            "Triple Katana", "True Triple Katana", "Wardens Sword",
        }
    end

    local shopItems = nil
    local okShop, shopMod = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Shop"))
    end)
    if okShop and type(shopMod) == "table" and type(shopMod.Items) == "table" then
        shopItems = shopMod.Items
    end

    local labels = {}
    local labelToSword = {}
    local swordToLabel = {}
    for _, name in ipairs(names) do
        local entry = shopItems and shopItems[name]
        local price = (type(entry) == "table" and entry.Price) or FALLBACK_SWORD_PRICES[name]
        local label = string.format("%s (%s)", name, formatBeli(price))
        table.insert(labels, label)
        labelToSword[label] = name
        swordToLabel[name] = label
    end
    return labels, labelToSword, swordToLabel
end

local swordLabels, labelToSword, swordToLabel = getSwordList()
local selectedSword = "Iron Mace"
pcall(function()
    dropdowns.Selected_Sword = ShopTab:Dropdown({
        Title = "Select Sword",
        Values = swordLabels,
        Value = swordToLabel[selectedSword] or swordLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" then
                selectedSword = labelToSword[chosen] or chosen:gsub("%s*%([^()]*%)$", "")
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy / Equip Sword",
        Desc = "Checks storage first, then buys and equips the selected sword.",
        Callback = function()
            buyAndEquipWeapon(selectedSword, "SwordDealerRequest")
        end,
    })
end)

ShopTab:Divider()

local ABILITY_OPTIONS = {
    { label = "Skyjump ($10K)", key = "Geppo", flag = "HasGeppo", name = "Skyjump" },
    { label = "Enhancement ($25K)", key = "Buso", flag = "HasBuso", name = "Enhancement" },
    { label = "Flash Step ($100K)", key = "FlashStep", flag = "HasFlashStep", name = "Flash Step" },
}
local abilityLabels = {}
local labelToAbility = {}
for _, info in ipairs(ABILITY_OPTIONS) do
    table.insert(abilityLabels, info.label)
    labelToAbility[info.label] = info
end
local selectedAbility = ABILITY_OPTIONS[1]

local function buyAbility(info)
    if not info then
        return
    end
    local owned = LocalPlayer:FindFirstChild(info.flag)
    if owned and owned.Value == true then
        notify("Shop", info.name .. " is already learned.")
        return
    end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local abilityRemote = remotes and remotes:FindFirstChild("AbilityTeacherRequest")
    if not abilityRemote then
        notify("Shop", "AbilityTeacherRequest remote not found.")
        return
    end
    local ok, res = pcall(function()
        return abilityRemote:InvokeServer("Buy", info.key)
    end)
    if not ok then
        notify("Shop", "Purchase failed: " .. tostring(res))
        return
    end
    local status = type(res) == "table" and res.Status or tostring(res)
    if status == "Success" then
        notify("Shop", "Learned " .. info.name .. "!")
    elseif status == "Already" then
        notify("Shop", info.name .. " is already learned.")
    elseif status == "NoMoney" then
        notify("Shop", "Not enough Beli for " .. info.label .. ".")
    else
        notify("Shop", info.name .. ": " .. tostring(status))
    end
end

pcall(function()
    dropdowns.Selected_Ability = ShopTab:Dropdown({
        Title = "Select Ability",
        Values = abilityLabels,
        Value = abilityLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" and labelToAbility[chosen] then
                selectedAbility = labelToAbility[chosen]
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy Ability",
        Desc = "Learns the selected ability from Ability Teacher.",
        Callback = function()
            buyAbility(selectedAbility)
        end,
    })
end)

ShopTab:Divider()

local FIGHT_STYLES = {
    { label = "Black Leg ($150K)", key = "Black Leg", name = "Black Leg" },
    { label = "Electric ($500K)", key = "Electric", name = "Electric" },
    { label = "Water Kung-fu ($750K)", key = "Water Kung Fu", name = "Water Kung-fu" },
}
local styleLabels = {}
local labelToStyle = {}
for _, info in ipairs(FIGHT_STYLES) do
    table.insert(styleLabels, info.label)
    labelToStyle[info.label] = info
end
local selectedStyle = FIGHT_STYLES[1]

local function buyOrEquipStyle(info)
    if not info then
        return
    end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local fsRemote = remotes and remotes:FindFirstChild("FightStyleRequest")
    if not fsRemote then
        notify("Shop", "FightStyleRequest remote not found.")
        return
    end
    local okInfo, infoRes = pcall(function()
        return fsRemote:InvokeServer("Info", info.key)
    end)
    if okInfo and type(infoRes) == "table" then
        if infoRes.Equipped then
            notify("Shop", info.name .. " is already equipped.")
            return
        elseif infoRes.Owned then
            local okEq, eqRes = pcall(function()
                return fsRemote:InvokeServer("Equip", info.key)
            end)
            local eqStatus = type(eqRes) == "table" and eqRes.Status or tostring(eqRes)
            if okEq and (eqStatus == "EquippedAgain" or eqStatus == "Equipped") then
                notify("Shop", "Equipped " .. info.name .. "!")
            else
                notify("Shop", info.name .. ": " .. tostring(eqStatus))
            end
            return
        end
    end

    local okBuy, buyRes = pcall(function()
        return fsRemote:InvokeServer("Buy", info.key)
    end)
    if not okBuy then
        notify("Shop", "Purchase failed: " .. tostring(buyRes))
        return
    end
    local status = type(buyRes) == "table" and buyRes.Status or tostring(buyRes)
    if status == "Success" then
        notify("Shop", "Learned " .. info.name .. "!")
    elseif status == "NoMoney" then
        notify("Shop", "Not enough Beli for " .. info.label .. ".")
    elseif status == "Already" then
        notify("Shop", info.name .. " is already learned.")
    else
        notify("Shop", info.name .. ": " .. tostring(status))
    end
end

pcall(function()
    dropdowns.Selected_Style = ShopTab:Dropdown({
        Title = "Select Fighting Style",
        Values = styleLabels,
        Value = styleLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" and labelToStyle[chosen] then
                selectedStyle = labelToStyle[chosen]
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy / Equip Style",
        Desc = "Equips if owned, or buys the selected fighting style.",
        Callback = function()
            buyOrEquipStyle(selectedStyle)
        end,
    })
end)

ShopTab:Divider()

local GUN_PRICES = {
    { "Slingshot", 5000 },
    { "Musket", 8000 },
    { "Flintlock", 10500 },
    { "Refined Slingshot", 30000 },
    { "Refined Flintlock", 65000 },
    { "Cannon", 100000 },
}
local gunLabels = {}
local labelToGun = {}
for _, pair in ipairs(GUN_PRICES) do
    local lbl = string.format("%s (%s)", pair[1], formatBeli(pair[2]))
    table.insert(gunLabels, lbl)
    labelToGun[lbl] = pair[1]
end
local selectedGun = GUN_PRICES[1][1]

pcall(function()
    dropdowns.Selected_Gun = ShopTab:Dropdown({
        Title = "Select Gun",
        Values = gunLabels,
        Value = gunLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" then
                selectedGun = labelToGun[chosen] or chosen:gsub("%s*%([^()]*%)$", "")
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy / Equip Gun",
        Desc = "Checks storage first, then buys and equips the selected gun.",
        Callback = function()
            buyAndEquipWeapon(selectedGun, "GunDealerRequest")
        end,
    })
end)

ShopTab:Divider()

local FALLBACK_FRUITS = {
    { "Bomb-Bomb", 5000 },
    { "Spike-Spike", 7500 },
    { "Chop-Chop", 30000 },
    { "Spring-Spring", 60000 },
    { "Smoke-Smoke", 100000 },
    { "Flame-Flame", 250000 },
    { "Ice-Ice", 350000 },
    { "Sand-Sand", 420000 },
    { "Dark-Dark", 500000 },
    { "Light-Light", 650000 },
    { "Rubber-Rubber", 750000 },
    { "Magma-Magma", 850000 },
    { "Quake-Quake", 1000000 },
    { "Buddha-Buddha", 1200000 },
    { "String-String", 1500000 },
    { "Phoenix-Phoenix", 1800000 },
    { "Rumble-Rumble", 2100000 },
    { "Paw-Paw", 2300000 },
    { "Gravity-Gravity", 2500000 },
    { "Dragon-Dragon", 3500000 },
}

local labelToFruit = {}
local selectedFruit = "Bomb-Bomb"

local function buildFruitList()
    local entries = {}
    local stockNames = {}
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local fsr = remotes and remotes:FindFirstChild("FruitStockRequest")
    local ok, res = false, nil
    if fsr then
        ok, res = pcall(function()
            return fsr:InvokeServer("Info")
        end)
    end
    if ok and type(res) == "table" and type(res.Fruits) == "table" then
        local stockMap = type(res.Stock) == "table" and res.Stock or {}
        for key, data in pairs(res.Fruits) do
            local price = type(data) == "table" and tonumber(data.Price) or 0
            local inStock = stockMap[key] == true
            table.insert(entries, { key = key, price = price, stock = inStock })
            if inStock then
                table.insert(stockNames, key)
            end
        end
    else
        for _, pair in ipairs(FALLBACK_FRUITS) do
            table.insert(entries, { key = pair[1], price = pair[2], stock = false })
        end
    end

    table.sort(entries, function(a, b)
        if a.stock ~= b.stock then
            return a.stock
        end
        if a.price ~= b.price then
            return a.price < b.price
        end
        return a.key < b.key
    end)

    local labels = {}
    labelToFruit = {}
    for _, entry in ipairs(entries) do
        local prefix = entry.stock and "* " or ""
        local lbl = string.format("%s%s (%s)", prefix, entry.key, formatBeli(entry.price))
        table.insert(labels, lbl)
        labelToFruit[lbl] = entry.key
    end
    return labels, stockNames
end

local function rollRandomFruit()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local bfr = remotes and remotes:FindFirstChild("BFRandom")
    if not bfr then
        notify("Fruit Gacha", "BFRandom remote not found.")
        return
    end
    local okInfo, infoRes = pcall(function()
        return bfr:InvokeServer("Info")
    end)
    local costStr = (okInfo and type(infoRes) == "table" and infoRes.Cost) and (" ($" .. tostring(infoRes.Cost) .. ")") or ""

    local okBuy, buyRes = pcall(function()
        return bfr:InvokeServer("Buy")
    end)
    if not okBuy then
        notify("Fruit Gacha", "Roll failed: " .. tostring(buyRes))
        return
    end
    local status = type(buyRes) == "table" and buyRes.Status or tostring(buyRes)
    if status == "Success" then
        notify("Fruit Gacha", "Rolled a Random Fruit" .. costStr .. "! Check your backpack.")
    elseif status == "Cooldown" then
        notify("Fruit Gacha", "On cooldown (" .. tostring(buyRes.Time or "?") .. "h left).")
    elseif status == "NoMoney" then
        notify("Fruit Gacha", "Not enough Beli" .. costStr .. ".")
    else
        notify("Fruit Gacha", "Result: " .. tostring(status))
    end
end

local function buyStockFruit(fruitKey)
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local fsr = remotes and remotes:FindFirstChild("FruitStockRequest")
    if not fsr then
        notify("Fruit Shop", "FruitStockRequest remote not found.")
        return
    end
    local okBuy, buyRes = pcall(function()
        return fsr:InvokeServer("BuyBeli", { Fruit = fruitKey })
    end)
    if not okBuy then
        notify("Fruit Shop", "Purchase failed: " .. tostring(buyRes))
        return
    end
    local status = type(buyRes) == "table" and buyRes.Status or tostring(buyRes)
    if status == "Success" then
        notify("Fruit Shop", "Bought & equipped " .. fruitKey .. "!")
    elseif status == "NoMoney" then
        notify("Fruit Shop", "Not enough Beli for " .. fruitKey .. ".")
    elseif status == "Busy" then
        notify("Fruit Shop", "Cannot buy fruits while busy.")
    elseif status == "OutOfStock" or status == "NotInStock" then
        notify("Fruit Shop", fruitKey .. " is not in stock.")
    else
        notify("Fruit Shop", fruitKey .. ": " .. tostring(status))
    end
end

pcall(function()
    ShopTab:Button({
        Title = "Roll Random Fruit",
        Desc = "Buys 1 random physical fruit from Cousin (2h cooldown).",
        Callback = rollRandomFruit,
    })
end)

local fruitLabels = buildFruitList()
selectedFruit = labelToFruit[fruitLabels[1]] or "Bomb-Bomb"

pcall(function()
    dropdowns.Selected_Fruit = ShopTab:Dropdown({
        Title = "Select Fruit (* = In Stock)",
        Values = fruitLabels,
        Value = fruitLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" then
                selectedFruit = labelToFruit[chosen] or chosen:gsub("^%*%s*", ""):gsub("%s*%([^()]*%)$", "")
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy Fruit (Stock)",
        Desc = "Buys & equips the selected fruit if currently in stock.",
        Callback = function()
            buyStockFruit(selectedFruit)
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Refresh Fruit Stock",
        Desc = "Updates live fruit stock (* marks fruits currently in stock).",
        Callback = function()
            local newLabels, stockNames = buildFruitList()
            if dropdowns.Selected_Fruit and type(dropdowns.Selected_Fruit.Refresh) == "function" then
                pcall(function() dropdowns.Selected_Fruit:Refresh(newLabels) end)
            end
            if #stockNames > 0 then
                table.sort(stockNames)
                notify("Fruit Stock", "In Stock: " .. table.concat(stockNames, ", "))
            else
                notify("Fruit Stock", "Stock refreshed.")
            end
        end,
    })
end)

ShopTab:Divider()

local GEAR_OPTIONS = {
    { label = "Black Cape ($50K)", remote = "AccessoryRequest1", hasArg = true, key = "Black Cape" },
    { label = "Swordsman Hat ($150K)", remote = "SwordsmanHatRequest", hasArg = false, key = "Swordsman Hat" },
    { label = "Tomoe Ring ($500K)", remote = "AccessoryRequest", hasArg = false, key = "Tomoe Ring" },
    { label = "Observation ($750K)", kind = "ken", key = "Observation" },
}
local gearLabels = {}
local labelToGear = {}
for _, g in ipairs(GEAR_OPTIONS) do
    table.insert(gearLabels, g.label)
    labelToGear[g.label] = g
end
local selectedGear = GEAR_OPTIONS[1]

local function buyGear(info)
    if not info then
        return
    end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then
        notify("Shop", "Remotes folder not found.")
        return
    end
    if info.kind == "ken" then
        local kenRemote = remotes:FindFirstChild("COMMMMMM")
        if not kenRemote then
            notify("Shop", "COMMMMMM remote not found.")
            return
        end
        local okStart, state = pcall(function()
            return kenRemote:InvokeServer("KenTalk", "Start")
        end)
        if okStart and state == 0 then
            local okExp, expVal = pcall(function()
                return kenRemote:InvokeServer("KenTalk", "Status")
            end)
            notify("Observation", "Already learned! Mastery EXP: " .. tostring(okExp and expVal or 0))
            return
        elseif okStart and state ~= 1 then
            notify("Observation", "Requires Lv. 300+ & Saber Expert defeated.")
            return
        end
        local okBuy, res = pcall(function()
            return kenRemote:InvokeServer("KenTalk", "Buy")
        end)
        if okBuy and res == 0 then
            notify("Observation", "Observation Haki learned! Press E or K.")
        else
            notify("Observation", "Not enough Beli ($750K required).")
        end
        return
    end

    local r = remotes:FindFirstChild(info.remote)
    if not r then
        notify("Shop", info.remote .. " remote not found.")
        return
    end
    local ok, res = pcall(function()
        if info.hasArg then
            return r:InvokeServer("Buy", info.key)
        end
        return r:InvokeServer("Buy")
    end)
    if not ok then
        notify("Shop", "Purchase failed: " .. tostring(res))
        return
    end
    if res == "Success" then
        notify("Shop", "Purchased " .. info.key .. "!")
    elseif res == "Already" then
        notify("Shop", "You already own " .. info.key .. ".")
    elseif res == "NoMoney" then
        notify("Shop", "Not enough Beli for " .. info.label .. ".")
    elseif res == "NeedLevel" then
        notify("Shop", "Level or stat requirement not met for " .. info.key .. ".")
    else
        notify("Shop", info.key .. ": " .. tostring(res))
    end
end

pcall(function()
    dropdowns.Selected_Gear = ShopTab:Dropdown({
        Title = "Select Haki / Gear",
        Values = gearLabels,
        Value = gearLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" and labelToGear[chosen] then
                selectedGear = labelToGear[chosen]
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy Haki / Gear",
        Desc = "Buys Observation Haki or accessories.",
        Callback = function()
            buyGear(selectedGear)
        end,
    })
end)

ShopTab:Divider()

local EVENT_ITEMS = {
    { label = "2x EXP 20m (50 Candy)", cat = "Candy", grp = 1, idx = 1 },
    { label = "Refund Stats (75 Candy)", cat = "Candy", grp = 1, idx = 2 },
    { label = "Race Reroll (100 Candy)", cat = "Candy", grp = 1, idx = 3 },
    { label = "Random Fruit (100 Candy)", cat = "CandyFruit", grp = 1, idx = 1 },
    { label = "Elf Hat (250 Candy)", cat = "CandyHats", grp = 1, idx = 2 },
    { label = "Santa Hat (500 Candy)", cat = "CandyHats", grp = 1, idx = 1 },
    { label = "Random Surprise (50 Bone)", cat = "Bones", grp = 1, idx = 1 },
    { label = "Refund Stats (150 Bone)", cat = "Bones", grp = 1, idx = 2 },
    { label = "Race Reroll (300 Bone)", cat = "Bones", grp = 1, idx = 3 },
}
local eventLabels = {}
local labelToEvent = {}
for _, ev in ipairs(EVENT_ITEMS) do
    table.insert(eventLabels, ev.label)
    labelToEvent[ev.label] = ev
end
local selectedEventItem = EVENT_ITEMS[1]

local function buyEventItem(ev)
    if not ev then
        return
    end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local te = remotes and remotes:FindFirstChild("TestingEvent")
    if not te then
        notify("Event Shop", "TestingEvent remote not found.")
        return
    end
    local ok, res = pcall(function()
        return te:InvokeServer(ev.cat, "Buy", ev.grp, ev.idx)
    end)
    if not ok then
        notify("Event Shop", "Trade failed: " .. tostring(res))
        return
    end
    if res == 1 then
        notify("Event Shop", "Purchased: " .. ev.label)
    elseif res == 2 then
        notify("Event Shop", "Not enough Candy / Bones for " .. ev.label)
    elseif res == 3 then
        notify("Event Shop", "You already own this item.")
    else
        notify("Event Shop", "Result: " .. tostring(res))
    end
end

pcall(function()
    dropdowns.Selected_Event = ShopTab:Dropdown({
        Title = "Select Event Item",
        Values = eventLabels,
        Value = eventLabels[1],
        Callback = function(value)
            local chosen = type(value) == "table" and value[1] or value
            if type(chosen) == "string" and labelToEvent[chosen] then
                selectedEventItem = labelToEvent[chosen]
            end
        end,
    })
end)

pcall(function()
    ShopTab:Button({
        Title = "Buy Event Item",
        Desc = "Trades Candy or Bones at the Event Shop.",
        Callback = function()
            buyEventItem(selectedEventItem)
        end,
    })
end)

addToggle(MiscTab, "Auto_Chest", "Auto Chest", "Auto Teleport You To The Chest. (Money Farm + Risk)")
addToggle(MiscTab, "Auto_Bring_Fruit", "Auto Bring Fruit", "Auto Teleport Fruit To You.")

local function rejoinServer()
    notify("Misc", "Rejoining current server...")
    local ok = pcall(function()
        if game.JobId and game.JobId ~= "" then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        else
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end
    end)
    if not ok then
        pcall(function()
            TeleportService:Teleport(game.PlaceId, LocalPlayer)
        end)
    end
end

local function serverHop()
    notify("Misc", "Searching for another server...")
    local req = request or http_request or (syn and syn.request)
    local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
    local body = nil
    if req then
        local okReq, res = pcall(function()
            return req({ Url = url, Method = "GET" })
        end)
        if okReq and type(res) == "table" and tonumber(res.StatusCode) == 200 then
            body = res.Body
        end
    end
    if not body then
        local okGet, raw = pcall(function()
            return game:HttpGet(url)
        end)
        if okGet then
            body = raw
        end
    end
    if not body or body == "" then
        notify("Misc", "Failed to fetch server list.")
        return
    end
    local okJson, decoded = pcall(function()
        return HttpService:JSONDecode(body)
    end)
    if not okJson or type(decoded) ~= "table" or type(decoded.data) ~= "table" then
        notify("Misc", "Invalid server list response.")
        return
    end

    local servers = {}
    for _, srv in ipairs(decoded.data) do
        if type(srv) == "table" and type(srv.id) == "string" and srv.id ~= game.JobId then
            local playing = tonumber(srv.playing) or 0
            local maxPlayers = tonumber(srv.maxPlayers) or 0
            if playing > 0 and playing < maxPlayers then
                table.insert(servers, srv.id)
            end
        end
    end
    if #servers == 0 then
        notify("Misc", "No available servers found to hop.")
        return
    end

    local targetJobId = servers[math.random(1, #servers)]
    notify("Misc", "Joining new server...")
    local okTp, errTp = pcall(function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, targetJobId, LocalPlayer)
    end)
    if not okTp then
        notify("Misc", "Server Hop failed: " .. tostring(errTp))
    end
end

MiscTab:Divider()

pcall(function()
    MiscTab:Button({
        Title = "Rejoin Server",
        Desc = "Rejoins the current server instance.",
        Callback = rejoinServer,
    })
end)

pcall(function()
    MiscTab:Button({
        Title = "Server Hop",
        Desc = "Joins a different active public server.",
        Callback = serverHop,
    })
end)

function checkaccessories()
    local character = LocalPlayer.Character
    if not character then
        return false
    end

    for _, child in ipairs(character:GetChildren()) do
        if child:FindFirstChild("IsAccessory") then
            return true
        end
    end
    return false
end

local function equipAndTriggerTools(matchWear)
    local character = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if not character then
        return
    end

    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and ((tool.ToolTip == "Wear") == matchWear) then
                tool.Parent = character
            end
        end
    end

    for _, tool in ipairs(character:GetChildren()) do
        if tool:IsA("Tool") and ((tool.ToolTip == "Wear") == matchWear) then
            local remote = tool:FindFirstChild("Remote")
            if remote then
                remote:FireServer(1)
            end
        end
    end
end

local STAT_ALLOCATIONS = {
    { setting = "Auto_Add_Melee", statName = "Melee" },
    { setting = "Auto_Add_Defense", statName = "Defense" },
    { setting = "Auto_Add_Fruit", statName = "Blox Fruit" },
    { setting = "Auto_Add_Gun", statName = "Gun" },
    { setting = "Auto_Add_Sword", statName = "Sword" },
}

task.spawn(function()
    while task.wait(0.3) do
        local settings = _G.Settings
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")

        if remotes then
            for _, entry in ipairs(STAT_ALLOCATIONS) do
                if settings[entry.setting] then
                    pcall(function()
                        remotes.RequestAddStat:FireServer(entry.statName, 3)
                    end)
                end
            end
        end

        if settings.Auto_Bring_Fruit then
            pcall(function()
                local rootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not rootPart then
                    return
                end
                local targetCFrame = rootPart.CFrame
                for _, item in ipairs(Workspace:GetChildren()) do
                    if item:IsA("Tool") and item:FindFirstChild("Handle") then
                        item.Handle.CFrame = targetCFrame
                    end
                end
            end)
        end

        if settings.Auto_Chest then
            pcall(function()
                local rootPart = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local chests = Workspace:FindFirstChild("Chests")
                if not (rootPart and chests) then
                    return
                end
                for _, chest in ipairs(chests:GetChildren()) do
                    rootPart.CFrame = chest.CFrame
                end
            end)
        end

        if settings.Auto_Buso and remotes then
            pcall(function()
                if LocalPlayer.HasBuso.Value == false and tonumber(LocalPlayer.Data.Beli) > 25000 then
                    remotes.AbilityTeacherRequest:InvokeServer("Buy", "Buso")
                elseif LocalPlayer.HasBuso.Value == true and LocalPlayer.Buso.Value == false then
                    remotes.EquipBuso:FireServer()
                end
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(1) do
        if _G.Settings.Auto_Buy_x2 then
            pcall(function()
                ReplicatedStorage.Remotes.TestingEvent:InvokeServer("Candy", "Buy", 1, 1)
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(120) do
        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
        end)
    end
end)

task.spawn(function()
    while true do
        local settings = _G.Settings
        local anyActive = settings.Auto_Accessories or settings.Auto_Farm_Level

        if settings.Auto_Accessories then
            pcall(function()
                if not checkaccessories() then
                    equipAndTriggerTools(true)
                end
            end)
        end

        if settings.Auto_Farm_Level then
            pcall(function()
                equipAndTriggerTools(false)
            end)
        end

        task.wait(anyActive and 0.1 or 0.25)
    end
end)

task.spawn(function()
    while true do
        local active = _G.Settings.Auto_Farm_Level
        if active then
            pcall(function()
                CheckLevel()

                local questGui = LocalPlayer.PlayerGui.Main.Quest
                if questGui.Visible == false or not string.find(questGui.Container.QuestTitle.Title.Text, TITLE) then
                    ReplicatedStorage.Remotes.QuestRequest:InvokeServer("StartQuest", {
                        Number = QC,
                        Table = QN,
                    })
                else
                    local character = LocalPlayer.Character
                    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
                    local enemies = Workspace:FindFirstChild("Enemies")
                    if not (rootPart and enemies) then
                        return
                    end

                    if not enemies:FindFirstChild(TITLE) then
                        rootPart.CFrame = CMON
                        return
                    end

                    local farmOffset = CFrame.new(0, _G.Settings.Above_Dis, _G.Settings.Behind_Dis)
                    for _, enemy in ipairs(enemies:GetChildren()) do
                        if enemy.Name == TITLE then
                            local enemyRoot = enemy:FindFirstChild("HumanoidRootPart")
                            local humanoid = enemy:FindFirstChildOfClass("Humanoid")
                            if enemyRoot and humanoid and humanoid.Health > 0 then
                                rootPart.CFrame = enemyRoot.CFrame * farmOffset
                                break
                            end
                        end
                    end
                end
            end)
        end

        if active then
            task.wait()
        else
            task.wait(0.25)
        end
    end
end)
