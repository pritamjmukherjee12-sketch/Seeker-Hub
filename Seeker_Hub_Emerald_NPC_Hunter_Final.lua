loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/scriptpastebin/Blox-Fruits/refs/heads/main/core.luau"))()
local window = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/bloxfruitsnokey/Redz/refs/heads/main/Emerald/ui.luau"))():MakeWindow(
	{
	Title = "Seeker Hub : Blox Fruits",
	SubTitle = " ",
	SaveFolder = "oknaiget.json"
})

window:NewMinimizer({ KeyCode = Enum.KeyCode.LeftControl }):CreateMobileMinimizer({
	Image = "rbxassetid://132684424743910",
	BackgroundColor3 = Color3.fromRGB(4, 14, 7),
})

local tbl = {
	Info = window:MakeTab({ Title = "Info And Status", Icon = "Info" }),
	Christmas = window:MakeTab({ Title = "Christmas Event", Icon = "gift" }),
	Main = window:MakeTab({ Title = "Farming", Icon = "rbxassetid://7733960981" }),
	Settings = window:MakeTab({ Title = "Setting", Icon = "rbxassetid://7734053495" }),
	Fish = window:MakeTab({ Title = "Fishing", Icon = "rbxassetid://127664059821666" }),
	Quests = window:MakeTab({ Title = "Quest And Item", Icon = "rbxassetid://13075622619" }),
	SeaEvent = window:MakeTab({ Title = "Sea Event", Icon = "waves" }),
	Prehistoric = window:MakeTab({ Title = "Volcano Event", Icon = "tent" }),
	Race = window:MakeTab({ Title = "Mirage And Race", Icon = "rbxassetid://11162889532" }),
	Esp = window:MakeTab({ Title = "Stats And Esp", Icon = "rbxassetid://7040410130" }),
	Raids = window:MakeTab({ Title = "Fruit And Raid", Icon = "rbxassetid://11155986081" }),
	Combat = window:MakeTab({ Title = "Local Player", Icon = "rbxassetid://13075651575" }),
	Travel = window:MakeTab({ Title = "Teleport", Icon = "locate" }),
	Shop = window:MakeTab({ Title = "Shopping", Icon = "rbxassetid://6031265976" }),
	Misc = window:MakeTab({ Title = "Miscellaneous", Icon = "rbxassetid://10709783577" }),
}

tbl.Info:AddSection("Status Server")

local function callback2()
	setclipboard("https://discord.gg/SE3Fg6nfWD")
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "Discord Community",
		Text = "Link discord copied successfully!",
		Duration = 5
	})
end

tbl.Info:AddButton({
	Name = "Discord Community",
	Description = "Copy link discord community",
	Callback = callback2
})
local paragraph = tbl.Info:AddParagraph("Game Time", "")

UpdateGameTime = function()
	local n = math.floor(workspace.DistributedGameTime + 0.5)
	paragraph:SetDesc(math.floor(n / 3600) % 24 .. " Hour (h) " .. math.floor(n / 60) % 60
		.. " Minute (m) " .. math.floor(n / 1) % 60 .. " Second (s)")
end

spawn(function()
	while true do
		UpdateGameTime()
		wait(1)
	end
end)

local paragraph2 = tbl.Info:AddParagraph("Mirage Island", "Status: ")
local str = ""

spawn(function()
	pcall(function()
		while true do
			wait(1)
			local status

			if game.Workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") == nil then
				status = "L"
			else
				status = ""
			end

			if status ~= str then
				paragraph2:SetDesc("Status: " .. status)
				str = status
			end
		end
	end)
end)

local paragraph3 = tbl.Info:AddParagraph("Kitsune Island", "Status: ")
local str2 = ""

spawn(function()
	while task.wait(1) do
		pcall(function()
			local status

			if game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") then
				status = ""
			else
				status = "L"
			end

			if status ~= str2 then
				paragraph3:SetDesc("Status: " .. status)
				str2 = status
			end
		end)
	end
end)

local paragraph4 = tbl.Info:AddParagraph("Prehistoric Island", "Status: ")
local str3 = ""

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local status

			if game.Workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
				status = ""
			else
				status = "L"
			end

			if status ~= str3 then
				paragraph4:SetDesc("Status: " .. status)
				str3 = status
			end
		end)
	end
end)

local paragraph5 = tbl.Info:AddParagraph("Frozen Dimension", "Status: ")
local str4 = ""

spawn(function()
	while wait(1) do
		pcall(function()
			local status

			if game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
				status = ""
			else
				status = "L"
			end

			if status ~= str4 then
				paragraph5:SetDesc("Status: " .. status)
				str4 = status
			end
		end)
	end
end)

local paragraph6 = tbl.Info:AddParagraph("Rip Indra", "Status: ")
local str5 = ""

spawn(function()
	while wait(1) do
		pcall(function()
			local status

			if game:GetService("ReplicatedStorage"):FindFirstChild("rip_indra True Form") then
				status = ""
			elseif game:GetService("Workspace").Enemies:FindFirstChild("rip_indra") then
				status = ""
			else
				status = "L"
			end

			if status ~= str5 then
				paragraph6:SetDesc("Status: " .. status)
				str5 = status
			end
		end)
	end
end)

local paragraph7 = tbl.Info:AddParagraph("Dough King", "Status: ")
local str6 = ""

spawn(function()
	while wait(1) do
		pcall(function()
			local status

			if game:GetService("ReplicatedStorage"):FindFirstChild("Dough King") then
				status = ""
			elseif game:GetService("Workspace").Enemies:FindFirstChild("Dough King") then
				status = ""
			else
				status = "L"
			end

			if status ~= str6 then
				paragraph7:SetDesc("Status: " .. status)
				str6 = status
			end
		end)
	end
end)

local paragraph8 = tbl.Info:AddParagraph("Full Moon", "")

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local moonTextureId = game:GetService("Lighting").Sky.MoonTextureId
			local str7

			if moonTextureId == "http://www.roblox.com/asset/?id=9709149431" then
				str7 = "Moon: 5/5 (Full Moon) "
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709149052" then
				str7 = "Moon: 4/5"
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709143733" then
				str7 = "Moon: 3/5"
			elseif moonTextureId == "http://www.roblox.com/asset/?id=9709150401" then
				str7 = "Moon: 2/5"
			else
				str7 = "Moon: 0/5"

				if moonTextureId == "http://www.roblox.com/asset/?id=9709149680" then
					str7 = "Moon: 1/5"
				end
			end

			paragraph8:SetDesc(str7)
		end)
	end
end)

local paragraph9 = tbl.Info:AddParagraph("Legendary Sword", "Status: ")

spawn(function()
	while wait(5) do
		pcall(function()
			local list = {}

			for _, item in ipairs({ "Shizu", "Saishi", "Oroshi" }) do
				if GetWP(item) then
					table.insert(list, item .. " ")
				end
			end

			local v = paragraph9
			local setDesc = paragraph9.SetDesc
			local str7

			if #list > 0 then
				str7 = table.concat(list, ", ")
			else
				str7 = "Not Found"
			end

			setDesc(v, str7)
		end)
	end
end)

local paragraph10 = tbl.Info:AddParagraph("Cake Prince", "")

spawn(function()
	while wait(1) do
		local ok, result = pcall(function()
			return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CakePrinceSpawner")
		end)

		local str7 = "Cake Prince: "

		if ok then
			str7 = "Cake Prince: "

			if type(result) == "string" then
				str7 = "Cake Prince: "

				if string.len(result) >= 86 then
					str7 = "Killed: " .. string.sub(result, 39, 41)
				end
			end
		end

		paragraph10:SetDesc(str7)
	end
end)

local paragraph11 = tbl.Info:AddParagraph("Bone", "")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
			paragraph11:SetDesc("You Have: " .. tostring(response) .. " Bones")
		end)
	end
end)

WeaponDropdown = tbl.Main:AddDropdown({
	Name = "Select Weapon",
	Options = { "Melee", "Sword", "Blox Fruit", "Gun" },
	Default = "Melee",
	Callback = function(chooseWP)
		_G.ChooseWP = chooseWP
	end,
})

tbl.Main:AddDropdown({
	Name = "UI Scale",
	Options = { "Small", "Normal", "Big" },
	Default = "Normal",
	Callback = function(key)
		window:SetUIScale(({ Small = 0.8, Normal = 1, Big = 1.2 })[key])
	end,
})

tbl.Main:AddSection("Farming")

FarmLevel = tbl.Main:AddToggle({
	Name = "Auto Farm Level",
	Description = "",
	Default = false,
	Callback = function(level)
		_G.Level = level
		if level then
			return
		end
		alreadyTeleported = false
		teleporting = false
	end,
})

ClosetMons = tbl.Main:AddToggle({
	Name = "Auto Farm Nearest",
	Description = "",
	Default = false,
	Callback = function(autoFarmNear)
		_G.AutoFarmNear = autoFarmNear
	end,
})

FactoryRaids = tbl.Main:AddToggle({
	Name = "Auto Factory Raid",
	Description = "",
	Default = false,
	Callback = function(autoFactory)
		_G.AutoFactory = autoFactory
	end,
})

local function callback3(autoRaidCastle)
	_G.AutoRaidCastle = autoRaidCastle
end

CastleRaids = tbl.Main:AddToggle({
	Name = "Auto Pirate Raid",
	Description = "",
	Default = false,
	Callback = callback3
})

Ecto = tbl.Main:AddToggle({
	Name = "Auto Farm Ectoplasm",
	Description = "",
	Default = false,
	Callback = function(autoEctoplasm)
		_G.AutoEctoplasm = autoEctoplasm
	end,
})

tbl.Main:AddSection("Chest")

ChestTW = tbl.Main:AddToggle({
	Name = "Auto Farm Chest",
	Description = "",
	Default = false,
	Callback = function(autoFarmChest)
		_G.AutoFarmChest = autoFarmChest
	end,
})

ChestBP = tbl.Main:AddToggle({
	Name = "Auto Chest Bypass",
	Description = "",
	Default = false,
	Callback = function(autoChestBP)
		_G.AutoChestBP = autoChestBP

		if autoChestBP then
			local localPlayer = game:GetService("Players").LocalPlayer
			local flag = false
			local list = {}
			local flag2 = true

			local function fn()
				if not localPlayer.Character then
					localPlayer.CharacterAdded:Wait()
				end

				localPlayer.Character:WaitForChild("HumanoidRootPart")
				return localPlayer.Character
			end

			local function fn2()
				if flag2 then
					flag2 = false

					for _, descendant in pairs(game:GetDescendants()) do
						if descendant.Name:find("Chest") and descendant.ClassName == "Part" then
							table.insert(list, descendant)
						end
					end
				end

				local list2 = {}

				for _, value in pairs(list) do
					if value:FindFirstChild("TouchInterest") then
						table.insert(list2, value)
					end
				end

				local lowerTorso = fn().LowerTorso

				table.sort(list2, function(a, b)
					return (lowerTorso.Position - a.Position).Magnitude < (lowerTorso.Position - b.Position).Magnitude
				end)

				return list2
			end

			local function fn3()
				if flag then
					return
				end
				flag = true

				task.spawn(function()
					while _G.AutoChestBP and localPlayer.Character and localPlayer.Character.Parent do
						local v = fn2()

						if #v > 0 then
							fn().HumanoidRootPart.CFrame = v[1].CFrame
						end

						task.wait(0.1)
					end

					flag = false
				end)
			end

			localPlayer.CharacterAdded:Connect(function()
				fn()
				task.wait(0.5)

				if _G.AutoChestBP then
					fn3()
				end
			end)

			fn3()
		end
	end,
})

StopI = tbl.Main:AddToggle({
	Name = "Stop Farm for FOD & Chalice",
	Description = "",
	Default = true,
	Callback = function(stopWhenChalice)
		_G.StopWhenChalice = stopWhenChalice
	end,
})

tbl.Main:AddSection("Berry")

Berry = tbl.Main:AddToggle({
	Name = "Auto Farm Berry",
	Description = "",
	Default = false,
	Callback = function(autoBerry)
		_G.AutoBerry = autoBerry
	end,
})

BerryH = tbl.Main:AddToggle({
	Name = "Auto Farm Berry + Hop",
	Description = "",
	Default = false,
	Callback = function(autoBerryH)
		_G.AutoBerryH = autoBerryH
	end,
})

tbl.Main:AddSection("Farm Mob")

tbl.Main:AddDropdown({
	Name = "Select Mob",
	Default = "Bandit",
	Options = {
		"Bandit",
		"Monkey",
		"Gorilla",
		"Pirate",
		"Brute",
		"Desert Bandit",
		"Desert Officer",
		"Snow Bandit",
		"Snowman",
		"Chief Petty Officer",
		"Sky Bandit",
		"Dark Master",
		"Toga Warrior",
		"Gladiator",
		"Military Soldier",
		"Military Spy",
		"Fishman Warrior",
		"Fishman Commando",
		"God's Guard",
		"Shanda",
		"Royal Squad",
		"Royal Soldier",
		"Galley Pirate",
		"Galley Captain",
	},
	Callback = function(selectMob)
		getgenv().SelectMob = selectMob
	end,
})

tbl.Main:AddDropdown({
	Name = "Select Mob",
	Default = "Raider",
	Options = {
		"Raider",
		"Mercenary",
		"Swan Pirate",
		"Factory Staff",
		"Marine Lieutenant",
		"Marine Captain",
		"Zombie",
		"Vampire",
		"Snow Trooper",
		"Winter Warrior",
		"Lab Subordinate",
		"Horned Warrior",
		"Magma Ninja",
		"Lava Pirate",
		"Ship Deckhand",
		"Ship Engineer",
		"Ship Steward",
		"Ship Officer",
		"Arctic Warrior",
		"Snow Lurker",
		"Sea Soldier",
		"Water Fighter",
	},
	Callback = function(selectMob)
		getgenv().SelectMob = selectMob
	end,
})

tbl.Main:AddDropdown({
	Name = "Select Mob",
	Options = {
		"Pirate Millionaire",
		"Dragon Crew Warrior",
		"Dragon Crew Archer",
		"Female Islander",
		"Giant Islander",
		"Marine Commodore",
		"Marine Rear Admiral",
		"Fishman Raider",
		"Fishman Captain",
		"Forest Pirate",
		"Mythological Pirate",
		"Jungle Pirate",
		"Musketeer Pirate",
		"Reborn Skeleton",
		"Living Zombie",
		"Demonic Soul",
		"Posessed Mummy",
		"Peanut Scout",
		"Peanut President",
		"Ice Cream Chef",
		"Ice Cream Commander",
		"Cookie Crafter",
		"Cake Guard",
		"Baking Staff",
		"Head Baker",
		"Cocoa Warrior",
		"Chocolate Bar Battler",
		"Sweet Thief",
		"Candy Rebel",
		"Candy Pirate",
		"Snow Demon",
		"Isle Outlaw",
		"Island Boy",
		"Sun-kissed Warrior",
		"Isle Champion",
	},
	Callback = function(selectMob)
		getgenv().SelectMob = selectMob
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Farm Mob",
	Default = false,
	Callback = function(autoKillMob)
		_G.AutoKillMob = autoKillMob
	end,
})

tbl.Main:AddSection("Farm Island")

local function fn()
	local list = {}
	local v = pairs
	local island = Core.Island
	island = island or {}

	for k in v(island) do
		table.insert(list, k)
	end

	table.sort(list)
	return list
end

tbl.Main:AddDropdown({
	Name = "Select Island",
	Options = fn(),
	Callback = function(selectIsland)
		_G.SelectIsland = selectIsland
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Farm Island",
	Default = false,
	Callback = function(autoFarmIsland)
		_G.AutoFarmIsland = autoFarmIsland
	end,
})

tbl.Main:AddSection("Elite Hunter")
local paragraph12 = tbl.Main:AddParagraph("Elite Hunter", "Status: L | Killed: 0")

spawn(function()
	while wait(1) do
		local str7

		if game:GetService("ReplicatedStorage"):FindFirstChild("Diablo") then
			str7 = ""
		elseif game:GetService("ReplicatedStorage"):FindFirstChild("Deandre") then
			str7 = ""
		elseif game:GetService("ReplicatedStorage"):FindFirstChild("Urban") then
			str7 = ""
		elseif game:GetService("Workspace").Enemies:FindFirstChild("Diablo") then
			str7 = ""
		elseif game:GetService("Workspace").Enemies:FindFirstChild("Deandre") then
			str7 = ""
		elseif game:GetService("Workspace").Enemies:FindFirstChild("Urban") then
			str7 = ""
		else
			str7 = "L"
		end

		local function invokeServer()
			return replicated.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
		end

		local ok, result = pcall(invokeServer)
		local v = tostring

		if ok then
			result = result or 0
		else
			result = 0
		end

		local v2 = v(result)
		paragraph12:SetDesc("Status: " .. str7 .. " | Killed: " .. v2)
	end
end)

EliteQ = tbl.Main:AddToggle({
	Name = "Auto Farm Elite Hunter",
	Description = "",
	Default = false,
	Callback = function(farmEliteHunt)
		_G.FarmEliteHunt = farmEliteHunt
	end,
})

EliteH = tbl.Main:AddToggle({
	Name = "Auto Farm Elite Hunter + Hop",
	Description = "",
	Default = false,
	Callback = function(farmEliteH)
		_G.FarmEliteH = farmEliteH
	end,
})

tbl.Main:AddSection("Rip Indra")

tbl.Main:AddToggle({
	Name = "Auto Farm Rip Indra",
	Description = "",
	Default = false,
	Callback = function(autoRipIngay)
		_G.AutoRipIngay = autoRipIngay
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Unlocked Haki",
	Description = "",
	Default = false,
	Callback = function(autoUnHaki)
		_G.AutoUnHaki = autoUnHaki
	end,
})

tbl.Main:AddSection("Cake Prince")
local paragraph13 = tbl.Main:AddParagraph("Cake Princes", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			local v = string.match(replicated.Remotes.CommF_:InvokeServer("CakePrinceSpawner"), "%d+")

			if v then
				paragraph13:SetDesc("Killed : " .. 500 - tonumber(v))
			end
		end)
	end
end)

Cake = tbl.Main:AddToggle({
	Name = "Auto Farm Cake Prince",
	Description = "",
	Default = false,
	Callback = function(autoCakePrince)
		_G.Auto_Cake_Prince = autoCakePrince
	end,
})

CakeQ = tbl.Main:AddToggle({
	Name = "Accept Quests",
	Description = "",
	Default = false,
	Callback = function(acceptQuestC)
		_G.AcceptQuestC = acceptQuestC
	end,
})

CakeSM = tbl.Main:AddToggle({
	Name = "Auto Summon Cake Prince",
	Description = "",
	Default = false,
	Callback = function(autoSpawnCP)
		_G.AutoSpawnCP = autoSpawnCP
	end,
})

local function callback4(autoAttackDoughKing)
	_G.AutoAttackDoughKing = autoAttackDoughKing
end

tbl.Main:AddToggle({ Name = "Auto Farm Dough King", Default = false, Callback = callback4 })

tbl.Main:AddToggle({
	Name = "Auto Farm Dough King Fully",
	Default = false,
	Callback = function(autoDoughKing)
		_G.AutoDoughKing = autoDoughKing
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Farm Dough King + Hop",
	Default = false,
	Callback = function(autoHopDough)
		_G.AutoHop_Dough = autoHopDough
	end,
})

tbl.Main:AddSection("Bone")
local paragraph14 = tbl.Main:AddParagraph("Bones", "")

spawn(function()
	while wait(1) do
		pcall(function()
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Bones", "Check")
			paragraph14:SetDesc("Bones : " .. tostring(response))
		end)
	end
end)

tbl.Main:AddToggle({
	Name = "Auto Farm Bone",
	Description = "",
	Default = false,
	Callback = function(autoFarmBone)
		_G.AutoFarm_Bone = autoFarmBone
	end,
})

BoneQ = tbl.Main:AddToggle({
	Name = "Accept Quests",
	Description = "",
	Default = false,
	Callback = function(acceptQuestB)
		_G.AcceptQuestB = acceptQuestB
	end,
})

RanBone = tbl.Main:AddToggle({
	Name = "Auto Random Bones",
	Description = "",
	Default = false,
	Callback = function(autoRandomBone)
		_G.Auto_Random_Bone = autoRandomBone
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Soul Reaper",
	Description = "",
	Default = false,
	Callback = function(autoHytHallow)
		_G.AutoHytHallow = autoHytHallow
	end,
})

Lucky = tbl.Main:AddToggle({
	Name = "Auto Try Luck Gravestone",
	Description = "",
	Default = false,
	Callback = function(tryLucky)
		_G.TryLucky = tryLucky
	end,
})

Pray = tbl.Main:AddToggle({
	Name = "Auto Pray Gravestone",
	Description = "",
	Default = false,
	Callback = function(praying)
		_G.Praying = praying
	end,
})

tbl.Main:AddSection("Tyrant of the Skies")
local paragraph15 = tbl.Main:AddParagraph("Boss Spawn", "")

spawn(function()
	pcall(function()
		while wait(1) do
			if workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
				paragraph15:SetDesc("")
			else
				paragraph15:SetDesc("L")
			end
		end
	end)
end)

local paragraph16 = tbl.Main:AddParagraph("Check Status Eyes", "")

task.spawn(function()
	local flag = false

	while task.wait(1) do
		local ok, result, result2 = pcall(Check_Eye)

		if ok then
			paragraph16:SetDesc("Eyes: " .. result .. "/4")

			if result2 then
				flag = flag or true
			else
				flag = false
			end
		end
	end
end)

local function callback5(farmTyrant)
	_G.FarmTyrant = farmTyrant
end

FarmTyrant = tbl.Main:AddToggle({
	Name = "Auto Farm Tyrant of the Skies",
	Description = "",
	Default = false,
	Callback = callback5
})

FarmPhaBinh = tbl.Main:AddToggle({
	Name = "Auto Summon Tyrant of the Skies",
	Description = "",
	Default = false,
	Callback = function(farmPhaBinh)
		_G.FarmPhaBinh = farmPhaBinh
	end,
})

tbl.Main:AddSection("Material")

Test = tbl.Main:AddDropdown({
	Name = "Select Material",
	Description = "",
	Options = MaterialList,
	Callback = function(selectMaterial)
		getgenv().SelectMaterial = selectMaterial
	end,
})

local function callback6(autoMaterial)
	getgenv().AutoMaterial = autoMaterial
end

Toggle = tbl.Main:AddToggle({
	Name = "Auto Farm Material",
	Description = "",
	Default = false,
	Callback = callback6
})
tbl.Main:AddSection("Boss")

BossDropdown = tbl.Main:AddDropdown({
	Name = "Select Boss",
	Description = "",
	Options = BossList,
	Callback = function(findBoss)
		_G.FindBoss = findBoss
	end,
})

FarmBoss = tbl.Main:AddToggle({
	Name = "Auto Farm Boss",
	Description = "",
	Default = false,
	Callback = function(farmBoss)
		_G.FarmBoss = farmBoss
	end,
})

BossQ = tbl.Main:AddToggle({
	Name = "Accept Quests",
	Description = "",
	Default = true,
	Callback = function(acceptQuestBoss)
		_G.AcceptQuestBoss = acceptQuestBoss
	end,
})

FarmAllBoss = tbl.Main:AddToggle({
	Name = "Auto Farm All Boss",
	Default = false,
	Callback = function(autoFarmAllBoss)
		_G.AutoFarmAllBoss = autoFarmAllBoss
	end,
})

tbl.Main:AddSection("Mastery")

tbl.Main:AddDropdown({
	Name = "Choose Island",
	Description = "",
	Options = { "Cake", "Bone" },
	Default = "Bone",
	Callback = function(arg)
		SelectIsland = arg
	end,
})

tbl.Main:AddSlider({
	Title = "NPC Health % Switch to Weapon",
	Description = "Switches to mastery weapon moves when NPC HP drops below this percent",
	Min = 10,
	Max = 95,
	Default = 70,
	Callback = function(masteryHealthPct)
		_G.MasteryHealthPct = masteryHealthPct
	end,
})

tbl.Main:AddDropdown({
	Name = "Select Skills",
	Description = "Select which skills to spam (locked skills are auto-skipped)",
	Options = { "Z", "X", "C", "V", "F", "Y" },
	Default = { "Z", "X", "C", "V", "F" },
	MultiSelect = true,
	Callback = function(selectedMasterySkills)
		_G.SelectedMasterySkills = selectedMasterySkills
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Mastery Fruits",
	Description = "",
	Default = false,
	Callback = function(farmMasteryDev)
		_G.FarmMastery_Dev = farmMasteryDev
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Mastery Gun",
	Description = "",
	Default = false,
	Callback = function(farmMasteryG)
		_G.FarmMastery_G = farmMasteryG
	end,
})

tbl.Main:AddToggle({
	Name = "Auto Mastery All Sword",
	Description = "",
	Default = false,
	Callback = function(farmMasteryS)
		_G.FarmMastery_S = farmMasteryS
	end,
})

tbl.Settings:AddSection("Setting")

Initialize = tbl.Settings:AddToggle({
	Name = "Fast Attack",
	Description = "",
	Default = true,
	Callback = function(seriality)
		_G.Seriality = seriality
	end,
})

Bringmob = tbl.Settings:AddToggle({
	Name = "Bring Mobs",
	Description = "",
	Default = true,
	Callback = function(arg)
		_B = arg
	end,
})

tbl.Settings:AddToggle({
	Name = "Auto Hop Server with time",
	Default = false,
	Callback = function(autoHopServer)
		_G.AutoHopServer = autoHopServer
		if autoHopServer then
			return
		end
		_G.HopTimer = nil
	end,
})

tbl.Settings:AddSlider({
	Name = "Hop Delay (Minutes)",
	Min = 5,
	Max = 120,
	Default = 30,
	Increment = 1,
	Callback = function(arg)
		_G.HopDelay = arg * 60
	end,
})

tbl.Settings:AddToggle({
	Name = "Auto Set Spawn Point",
	Default = false,
	Callback = function(set)
		getgenv().Set = set

		if set then
			pcall(function()
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
			end)
		end
	end,
})

BusuAura = tbl.Settings:AddToggle({
	Name = "Auto Turn on Buso",
	Description = "",
	Default = true,
	Callback = function(arg)
		Boud = arg
	end,
})

tbl.Settings:AddToggle({
	Name = "Auto Haki Observation",
	Default = false,
	Callback = function(observation)
		getgenv().Observation = observation
	end,
})

RaceV3Aura = tbl.Settings:AddToggle({
	Name = "Auto Turn on Race V3",
	Description = "",
	Default = false,
	Flag = "AutoTurnonRaceV3",
	Callback = function(raceClickAutov3)
		_G.RaceClickAutov3 = raceClickAutov3
	end,
})

RaceV4Aura = tbl.Settings:AddToggle({
	Name = "Auto Turn on Race V4",
	Description = "",
	Default = false,
	Callback = function(raceClickAutov4)
		_G.RaceClickAutov4 = raceClickAutov4
	end,
})

RandomAround = tbl.Settings:AddToggle({
	Name = "Auto Turn on Spin  xyz",
	Description = "",
	Default = false,
	Callback = function(arg)
		RandomCFrame = arg
	end,
})

SafeModes = tbl.Settings:AddToggle({
	Name = "Safe Mode",
	Description = "",
	Default = false,
	Callback = function(safemode)
		_G.Safemode = safemode
	end,
})

DisableHitVFX = tbl.Settings:AddToggle({
	Name = "Remove Hit VFX",
	Description = "Removes slash and sword visual effects for better visibility",
	Default = false,
	Callback = function(destroyHit)
		_G.DestroyHit = destroyHit
	end,
})

RmvVFX = tbl.Settings:AddToggle({
	Name = "Remove Death & Respawned VFX",
	Description = "",
	Default = false,
	Callback = function(arg)
		RDeath = arg
	end,
})

DisblesNotify = tbl.Settings:AddToggle({
	Name = "Disable Notify",
	Description = "",
	Default = false,
	Callback = function(arg)
		RemoveDamage = arg
	end,
})

local function callback7(arg)
	if arg then
		local VirtualUser = game:GetService("VirtualUser")

		repeat
			wait()
		until game:IsLoaded()

		game:GetService("Players").LocalPlayer.Idled:Connect(function()
			VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
			wait(1)
			VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
		end)
	end
end

tbl.Settings:AddToggle({ Name = "Anti AFK", Default = true, Callback = callback7 })

tbl.Settings:AddToggle({
	Name = "Auto Anti - Admin Join Server",
	Description = "",
	Default = true,
	Callback = function(hopServerAdmin)
		getgenv().HopServerAdmin = hopServerAdmin
	end,
})

tbl.Settings:AddToggle({
	Name = "No Clip",
	Default = false,
	Callback = function(noClip)
		getgenv().NoClip = noClip
	end,
})

tbl.Fish:AddSection("Fishing")

tbl.Fish:AddDropdown({
	Name = "Select Fishing Rod",
	Description = "",
	Options = { "Fishing Rod", "Gold Rod", "Shark Rod", "Shell Rod", "Treasure Rod" },
	Default = "Fishing Rod",
	Callback = function(selectedRod)
		_G.SelectedRod = selectedRod
	end,
})

local function callback8(selectedBait)
	_G.SelectedBait = selectedBait

	if _G.AutoBuyBait then
		pcall(function()
			Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
		end)
	end
end

BaitDropdown = tbl.Fish:AddDropdown({
	Name = "Select Bait",
	Description = "",
	Options = {
		"Basic Bait",
		"Kelp Bait",
		"Good Bait",
		"Abyssal Bait",
		"Frozen Bait",
		"Epic Bait",
		"Carnivore Bait",
	},
	Default = "Basic Bait",
	Callback = callback8,
})

BuyBaitToggle = tbl.Fish:AddToggle({
	Name = "Auto Buy Bait",
	Description = "",
	Default = false,
	Callback = function(autoBuyBait)
		_G.AutoBuyBait = autoBuyBait

		if autoBuyBait then
			pcall(function()
				Remotes.RFCraft:InvokeServer("Craft", _G.SelectedBait, {})
			end)
		end
	end,
})

FishingToggle = tbl.Fish:AddToggle({
	Name = "Auto Fishing",
	Description = "",
	Default = false,
	Callback = function(autoFishing)
		_G.AutoFishing = autoFishing
	end,
})

SellFishToggle = tbl.Fish:AddToggle({
	Name = "Auto Sell Fish",
	Description = "",
	Default = false,
	Callback = function(autoSellFish)
		_G.AutoSellFish = autoSellFish

		if autoSellFish then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "SellFish")
			end)
		end
	end,
})

local function callback9(autoFishingQuest)
	_G.AutoFishingQuest = autoFishingQuest
end

FishingQ = tbl.Fish:AddToggle({
	Name = "Auto Quest Fishing",
	Description = "",
	Default = false,
	Callback = callback9
})

QuestToggle = tbl.Fish:AddToggle({
	Name = "Auto Complete Quest",
	Description = "",
	Default = false,
	Callback = function(autoQuestComplete)
		_G.AutoQuestComplete = autoQuestComplete

		if autoQuestComplete then
			pcall(function()
				Remotes.RFJobsRemoteFunction:InvokeServer("FishingNPC", "FinishQuest")
			end)
		end
	end,
})

SpamSkillZ = tbl.Fish:AddToggle({
	Name = "Auto Spam Skill Z",
	Description = "",
	Default = false,
	Callback = function(autoSkillZ)
		_G.AutoSkillZ = autoSkillZ
	end,
})

TravelDress = tbl.Quests:AddToggle({
	Name = "Auto Quest Sea 2",
	Description = "",
	Default = false,
	Callback = function(travelDres)
		_G.TravelDres = travelDres
	end,
})

Zou = tbl.Quests:AddToggle({
	Name = "Auto Quest Sea 3",
	Description = "",
	Default = false,
	Callback = function(autoZou)
		_G.AutoZou = autoZou
	end,
})

tbl.Quests:AddSection("Tushita + Yama")

Q = tbl.Quests:AddToggle({
	Name = "Auto Tushita Sword",
	Description = "",
	Default = false,
	Callback = function(autoTushita)
		_G.Auto_Tushita = autoTushita
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Yama Sword",
	Description = "",
	Default = false,
	Callback = function(autoYama)
		_G.Auto_Yama = autoYama
	end,
})

tbl.Quests:AddSection("Skull Guitar")
local paragraph17 = tbl.Quests:AddParagraph("Skull Guitar Quests", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			if Quest1 == true then
				paragraph17:SetDesc("Quest Number : Quest1")
				return
			end

			if Quest2 ~= true then
				if Quest3 == true then
					paragraph17:SetDesc("Quest Number : Quest3")
				elseif Quest4 == true then
					paragraph17:SetDesc("Quest Number : Quest4")
				elseif GetWP("Skull Guitar") then
					paragraph17:SetDesc("Quest Number : Collect!!")
				else
					paragraph17:SetDesc("Quest Number : No Quest!!")
				end

				return
			end

			paragraph17:SetDesc("Quest Number : Quest2")
		end)
	end
end)

tbl.Quests:AddToggle({
	Name = "Auto Skull Guitar",
	Description = "",
	Default = false,
	Callback = function(autoSoulGuitar)
		_G.Auto_Soul_Guitar = autoSoulGuitar
	end,
})

tbl.Quests:AddToggle({
	Name = "Auto Farm Material Skull Guitar",
	Description = "",
	Default = false,
	Callback = function(autoMatSoul)
		_G.AutoMatSoul = autoMatSoul
	end,
})

tbl.Quests:AddSection("Cursed Dual Katana")
local paragraph18 = tbl.Quests:AddParagraph("Number Cursed Dual Katana quests", "Quest Numbers :")

spawn(function()
	while wait(0.2) do
		if QuestYama_1 == true then
			paragraph18:SetDesc("Quest Numbers : yama quest 1")
		elseif QuestYama_2 == true then
			paragraph18:SetDesc("Quest Numbers : yama quest 2")
		elseif QuestYama_3 == true then
			paragraph18:SetDesc("Quest Numbers : yama quest 3")
		elseif QuestTushita_1 == true then
			paragraph18:SetDesc("Quest Numbers : tushita quest 1")
		elseif QuestTushita_2 == true then
			paragraph18:SetDesc("Quest Numbers : tushita quest 2")
		elseif GetWP("Cursed Dual Katana") then
			paragraph18:SetDesc("Quest Numbers : CDK done!!")
		end
	end
end)

Q = tbl.Quests:AddToggle({
	Name = "Auto Get CDK Last Quest",
	Description = "",
	Default = false,
	Callback = function(cdk)
		_G.CDK = cdk
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Yama CDK",
	Description = "",
	Default = false,
	Callback = function(cdkYm)
		_G.CDK_YM = cdkYm
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Tushita CDK",
	Description = "",
	Default = false,
	Callback = function(cdkTs)
		_G.CDK_TS = cdkTs
	end,
})

tbl.Quests:AddSection("True Triple Katana")

tbl.Quests:AddButton({
	Name = "Buy Legendary Sword",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
		replicated.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "3")
	end,
})

tbl.Quests:AddButton({
	Name = "Buy True Triple Katana Sword",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("MysteriousMan", "2")
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Tween to Legendary Sword Dealer",
	Description = "",
	Default = false,
	Callback = function(tpLgS)
		_G.Tp_LgS = tpLgS
	end,
})

tbl.Quests:AddSection("Rengoku")

Q = tbl.Quests:AddToggle({
	Name = "Auto Rengoku Sword",
	Description = "",
	Default = false,
	Callback = function(iceBossRen)
		_G.IceBossRen = iceBossRen
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Key Rengoku",
	Description = "",
	Default = false,
	Callback = function(keysRen)
		_G.KeysRen = keysRen
	end,
})

tbl.Quests:AddSection("Sword")

Q = tbl.Quests:AddToggle({
	Name = "Auto Pole V1",
	Description = "",
	Default = false,
	Callback = function(autoPole)
		_G.AutoPole = autoPole
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Pole V2",
	Description = "",
	Default = false,
	Callback = function(autoPoleV2)
		_G.AutoPoleV2 = autoPoleV2
	end,
})

tbl.Quests:AddToggle({
	Name = "Auto Saw Sword",
	Description = "",
	Default = false,
	Callback = function(autoSaw)
		_G.AutoSaw = autoSaw
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Saber Sword",
	Description = "",
	Default = false,
	Callback = function(autoSaber)
		_G.AutoSaber = autoSaber
	end,
})

local function callback10(wardenBoss)
	_G.WardenBoss = wardenBoss
end

Q = tbl.Quests:AddToggle({
	Name = "Auto Warden Sword",
	Description = "",
	Default = false,
	Callback = callback10
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Long Sword",
	Description = "",
	Default = false,
	Callback = function(longsWord)
		_G.LongsWord = longsWord
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Canvendish Sword",
	Description = "",
	Default = false,
	Callback = function(autoCavender)
		_G.Auto_Cavender = autoCavender
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Twin Hooks",
	Description = "",
	Default = false,
	Callback = function(twinHook)
		_G.TwinHook = twinHook
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Bigmom",
	Description = "",
	Default = false,
	Callback = function(autoBigmom)
		_G.AutoBigmom = autoBigmom
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Midnight Blade",
	Description = "",
	Default = false,
	Callback = function(autoEcBoss)
		_G.AutoEcBoss = autoEcBoss
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Black Spikey",
	Description = "",
	Default = false,
	Callback = function(blackSpikey)
		_G.BlackSpikey = blackSpikey
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Dragon Trident",
	Description = "",
	Default = false,
	Callback = function(autoTridentW2)
		_G.AutoTridentW2 = autoTridentW2
	end,
})

local function callback11(greybeard)
	_G.Greybeard = greybeard
end

Q = tbl.Quests:AddToggle({
	Name = "Auto Bisento V2",
	Description = "",
	Default = false,
	Callback = callback11
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Dark Blade V3",
	Description = "",
	Default = false,
	Callback = function(darkBladev3)
		_G.DarkBladev3 = darkBladev3
	end,
})

tbl.Quests:AddSection("Accessories")

Q = tbl.Quests:AddToggle({
	Name = "Auto Usoap's Hat",
	Description = "",
	Default = false,
	Callback = function(autoGetUsoap)
		_G.AutoGetUsoap = autoGetUsoap
	end,
})

local function callback12(marinesCoat)
	_G.MarinesCoat = marinesCoat
end

Q = tbl.Quests:AddToggle({
	Name = "Auto Marine Coat",
	Description = "",
	Default = false,
	Callback = callback12
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Swan Coat",
	Description = "",
	Default = false,
	Callback = function(swanCoat)
		_G.SwanCoat = swanCoat
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Swan Glasses",
	Description = "",
	Default = false,
	Callback = function(autoSwanGG)
		_G.Auto_SwanGG = autoSwanGG
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Lei Accessory",
	Description = "",
	Default = false,
	Callback = function(autoKilo)
		_G.AutoKilo = autoKilo
	end,
})

tbl.Quests:AddSection("Gun")

Q = tbl.Quests:AddToggle({
	Name = "Auto Serpent Bow",
	Description = "",
	Default = false,
	Callback = function(autoSerpentBow)
		_G.AutoSerpentBow = autoSerpentBow
	end,
})

tbl.Quests:AddSection("Other")

Q = tbl.Quests:AddToggle({
	Name = "Auto Cybrog",
	Description = "",
	Default = false,
	Callback = function(autoColShad)
		_G.AutoColShad = autoColShad
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Darkbeard",
	Description = "",
	Default = false,
	Callback = function(autoDefDarkCoat)
		_G.Auto_Def_DarkCoat = autoDefDarkCoat
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Unlocked DonSwan",
	Description = "",
	Default = false,
	Callback = function(autoDonAcces)
		_G.Auto_DonAcces = autoDonAcces
	end,
})

Bartilo = tbl.Quests:AddToggle({
	Name = "Auto Done Bartilo Quest",
	Description = "",
	Default = false,
	Callback = function(bartiloQuest)
		_G.Bartilo_Quest = bartiloQuest
	end,
})

CitizenQ = tbl.Quests:AddToggle({
	Name = "Auto Done Citizen Quest",
	Description = "",
	Default = false,
	Callback = function(citizenQuest)
		_G.CitizenQuest = citizenQuest
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Training Dummy",
	Description = "",
	Default = false,
	Callback = function(dummyMan)
		_G.DummyMan = dummyMan
	end,
})

tbl.Quests:AddSection("Seeker Hub - NPC Hunter")

-- Server-local NPC scanner. It only reads NPC models and text/attributes replicated
-- to this client; it never reads player inventories or claims to inspect other servers.
local HunterTargets = {
    Sword = "Shisui",
    Aura = "Pure Red",
    SwordEnabled = true,
    AuraEnabled = false,
    AutoSearch = false,
    ScanInterval = 8,
    HopInterval = 18,
    Busy = false,
    LastHop = 0,
    Visited = {},
}

local HunterServices = {
    Players = game:GetService("Players"),
    HttpService = game:GetService("HttpService"),
    TeleportService = game:GetService("TeleportService"),
}
local HunterPlayer = HunterServices.Players.LocalPlayer
local hunterStatus = tbl.Quests:AddParagraph("NPC Hunter Status", "Ready - scan this server")
local hunterLastResult = tbl.Quests:AddParagraph("Last Scan", "No scan performed yet")

local function hunterLower(value)
    return string.lower(tostring(value or ""))
end

local function hunterContains(haystack, needle)
    return string.find(hunterLower(haystack), hunterLower(needle), 1, true) ~= nil
end

local function hunterReadText(root, target)
    if not root then return false end
    local ok, descendants = pcall(function() return root:GetDescendants() end)
    if not ok or not descendants then return false end

    for _, item in ipairs(descendants) do
        local value
        if item:IsA("StringValue") then
            value = item.Value
        elseif item:IsA("TextLabel") or item:IsA("TextButton") or item:IsA("TextBox") then
            value = item.Text
        end
        if type(value) == "string" and hunterContains(value, target) then
            return true
        end

        for _, attributeName in ipairs({"Stock", "ItemName", "Weapon", "Color", "Colour", "Name"}) do
            local attributeValue = item:GetAttribute(attributeName)
            if type(attributeValue) == "string" and hunterContains(attributeValue, target) then
                return true
            end
        end
    end
    return false
end

local function hunterFindNPC(npcName)
    local candidates = {}
    local npcFolder = workspace:FindFirstChild("NPCs")
    if npcFolder then table.insert(candidates, npcFolder) end
    table.insert(candidates, workspace)

    for _, root in ipairs(candidates) do
        for _, item in ipairs(root:GetDescendants()) do
            if item:IsA("Model") and hunterContains(item.Name, npcName) then
                return item
            end
        end
    end
    return nil
end

local function hunterScanOne(npcName, target)
    local npc = hunterFindNPC(npcName)
    if not npc then
        return {present = false, stock = false, message = npcName .. " not found in this server"}
    end

    -- Some games expose stock in a dialogue/UI tree rather than on the NPC model.
    local playerGui = HunterPlayer and HunterPlayer:FindFirstChildOfClass("PlayerGui")
    local stockVisible = hunterReadText(npc, target)
        or (playerGui and hunterReadText(playerGui, target))

    if stockVisible then
        return {present = true, stock = true, message = npcName .. " found; visible match: " .. target}
    end
    return {present = true, stock = false, message = npcName .. " found; stock data for " .. target .. " is not exposed to this client"}
end

local function hunterScan()
    local results = {}
    local matched = false
    local enabled = false

    if HunterTargets.SwordEnabled then
        enabled = true
        local result = hunterScanOne("Legendary Sword Dealer", HunterTargets.Sword)
        table.insert(results, result.message)
        matched = matched or result.stock
    end
    if HunterTargets.AuraEnabled then
        enabled = true
        local result = hunterScanOne("Barista Cousin", HunterTargets.Aura)
        table.insert(results, result.message)
        matched = matched or result.stock
    end

    if not enabled then
        hunterStatus:SetDesc("Select at least one NPC target before scanning")
        return false
    end

    local summary = table.concat(results, " | ")
    hunterLastResult:SetDesc(summary)
    hunterStatus:SetDesc(matched and "TARGET MATCH FOUND in current server" or "No visible target match in current server")
    return matched
end

local function hunterFetchServer(cursor)
    local base = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId)
        .. "/servers/Public?sortOrder=Asc&limit=100"
    if cursor and cursor ~= "" then
        base = base .. "&cursor=" .. HunterServices.HttpService:UrlEncode(cursor)
    end
    local response = HunterServices.HttpService:GetAsync(base)
    return HunterServices.HttpService:JSONDecode(response)
end

local function hunterHop()
    if HunterTargets.Busy then return false end
    HunterTargets.Busy = true
    hunterStatus:SetDesc("Searching public servers...")

    local success, err = pcall(function()
        local cursor = nil
        local candidate = nil
        local pages = 0
        repeat
            local data = hunterFetchServer(cursor)
            pages = pages + 1
            for _, server in ipairs(data.data or {}) do
                if server.id ~= game.JobId
                    and (server.playing or 0) < (server.maxPlayers or 0)
                    and not HunterTargets.Visited[server.id] then
                    candidate = server.id
                    break
                end
            end
            cursor = data.nextPageCursor
        until candidate or not cursor or pages >= 4

        if not candidate then
            error("No unvisited public server with an open slot was found")
        end

        HunterTargets.Visited[game.JobId] = true
        HunterTargets.Visited[candidate] = true
        hunterStatus:SetDesc("Joining another public server...")
        HunterServices.TeleportService:TeleportToPlaceInstance(game.PlaceId, candidate, HunterPlayer)
    end)

    if not success then
        hunterStatus:SetDesc("Server hop failed: " .. tostring(err))
    end
    HunterTargets.Busy = false
    return success
end

Q = tbl.Quests:AddDropdown({
    Name = "Target Legendary Sword",
    Options = {"Shisui", "Saddi", "Wando"},
    Default = "Shisui",
    Callback = function(value) HunterTargets.Sword = value end,
})

Q = tbl.Quests:AddDropdown({
    Name = "Target Aura Colour",
    Options = {"Pure Red", "Snow White", "Winter Sky"},
    Default = "Pure Red",
    Callback = function(value) HunterTargets.Aura = value end,
})

Q = tbl.Quests:AddToggle({
    Name = "Hunt Legendary Sword Dealer",
    Description = "Searches only the current server's replicated NPC data",
    Default = true,
    Callback = function(value) HunterTargets.SwordEnabled = value end,
})

Q = tbl.Quests:AddToggle({
    Name = "Hunt Barista Cousin",
    Description = "Searches only the current server's replicated NPC data",
    Default = false,
    Callback = function(value) HunterTargets.AuraEnabled = value end,
})

tbl.Quests:AddButton({
    Name = "Scan Current Server",
    Description = "Checks NPC presence and any stock text visible to this client",
    Callback = function() hunterScan() end,
})

Q = tbl.Quests:AddToggle({
    Name = "Auto Search Public Servers",
    Description = "Scans this server, then hops if no target match is visible",
    Default = false,
    Callback = function(value)
        HunterTargets.AutoSearch = value
        if value then
            hunterStatus:SetDesc("Automatic search enabled")
        else
            hunterStatus:SetDesc("Automatic search stopped")
        end
    end,
})

-- One controlled loop avoids spawning duplicate scan/hop workers when toggled.
task.spawn(function()
    while task.wait(HunterTargets.ScanInterval) do
        if HunterTargets.AutoSearch and not HunterTargets.Busy then
            local matched = hunterScan()
            if not matched and os.clock() - HunterTargets.LastHop >= HunterTargets.HopInterval then
                HunterTargets.LastHop = os.clock()
                hunterHop()
            end
        end
    end
end)

tbl.Quests:AddSection("Haki Color")

tbl.Quests:AddButton({
	Name = "Buy Buso Colors",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Rainbow Haki",
	Description = "",
	Default = false,
	Callback = function(autoRainbowHaki)
		_G.Auto_Rainbow_Haki = autoRainbowHaki
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Accept Rainbow Haki Quest",
	Description = "",
	Default = false,
	Callback = function(getQFast)
		_G.GetQFast = getQFast
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Teleport Barista Cousin",
	Description = "",
	Default = false,
	Callback = function(tpMasterA)
		_G.Tp_MasterA = tpMasterA
	end,
})

tbl.Quests:AddSection("Observation")

Q = tbl.Quests:AddToggle({
	Name = "Auto Farm Observation",
	Description = "",
	Default = false,
	Callback = function(obsFarm)
		_G.obsFarm = obsFarm
	end,
})

Q = tbl.Quests:AddToggle({
	Name = "Auto Observation V2",
	Description = "",
	Default = false,
	Callback = function(autoKenVTWO)
		_G.AutoKenVTWO = autoKenVTWO
	end,
})

tbl.Quests:AddSection("Fighting Style")

local function callback13(autoSuperHuman)
	_G.Auto_SuperHuman = autoSuperHuman
end

SuperHuman = tbl.Quests:AddToggle({
	Name = "Auto Superhuman",
	Description = "",
	Default = false,
	Callback = callback13
})

DeathStep = tbl.Quests:AddToggle({
	Name = "Auto DeathStep",
	Description = "",
	Default = false,
	Callback = function(autoDeathStep)
		_G.AutoDeathStep = autoDeathStep
	end,
})

SharkManV2 = tbl.Quests:AddToggle({
	Name = "Auto Sharkman Karate",
	Description = "",
	Default = false,
	Callback = function(autoSharkManKarate)
		_G.Auto_SharkMan_Karate = autoSharkManKarate
	end,
})

local function callback14(autoElectricClaw)
	_G.Auto_Electric_Claw = autoElectricClaw
end

ElectricClaw = tbl.Quests:AddToggle({
	Name = "Auto ElectricClaw",
	Description = "",
	Default = false,
	Callback = callback14
})

DragonTalon = tbl.Quests:AddToggle({
	Name = "Auto DragonTalon",
	Description = "",
	Default = false,
	Callback = function(autoDragonTalon)
		_G.AutoDragonTalon = autoDragonTalon
	end,
})

Godhuman = tbl.Quests:AddToggle({
	Name = "Auto Godhuman",
	Description = "",
	Default = false,
	Callback = function(autoGodHuman)
		_G.Auto_God_Human = autoGodHuman
	end,
})

SanguineArt = tbl.Quests:AddToggle({
	Name = "Auto SanguineArt",
	Description = "",
	Default = false,
	Callback = function(snaguine)
		_G.Snaguine = snaguine
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Remove Lighting Effect",
	Callback = function()
		game:GetService("Lighting").BaseAtmosphere:Destroy()
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Ship Speed Modifier",
	Default = false,
	Callback = function(speedBoat)
		getgenv().SpeedBoat = speedBoat
	end,
})

game:GetService("RunService").RenderStepped:Connect(function()
	if getgenv().SpeedBoat then
		local localPlayer = game:GetService("Players").LocalPlayer

		if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")
			and localPlayer.Character.Humanoid.Sit then
			for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
				local vehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat")

				if vehicleSeat then
					vehicleSeat.MaxSpeed = SetSpeedBoat
				end
			end

			return
		end
	end
end)

tbl.SeaEvent:AddSlider({
	Name = "Ship Speed",
	Min = 0,
	Max = 1000,
	Increment = 1,
	Default = 300,
	Callback = function(arg)
		SetSpeedBoat = arg
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Press W",
	Default = false,
	Callback = function(autoPressW)
		getgenv().AutoPressW = autoPressW
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "No Clip Ship",
	Default = false,
	Callback = function(noClipShip)
		getgenv().NoClipShip = noClipShip
	end,
})

tbl.SeaEvent:AddSection("Sea Event")

Q = tbl.SeaEvent:AddDropdown({
	Name = "Select Boats",
	Options = ListSeaBoat,
	Callback = function(selectedBoat)
		_G.SelectedBoat = selectedBoat
	end,
})

local function callback15()
	replicated.Remotes.CommF_:InvokeServer("BuyBoat", _G.SelectedBoat)
end

tbl.SeaEvent:AddButton({ Name = "Buy Boats", Description = "", Callback = callback15 })

Q = tbl.SeaEvent:AddDropdown({
	Name = "Select Sea Level",
	Options = ListSeaZone,
	Callback = function(dangerSc)
		_G.DangerSc = dangerSc
	end,
})

Q = tbl.SeaEvent:AddToggle({
	Name = "Auto Sail Boat",
	Description = "",
	Default = false,
	Callback = function(sailBoats)
		_G.SailBoats = sailBoats
	end,
})

tbl.SeaEvent:AddSection("Sea Event Entity")

tbl.SeaEvent:AddToggle({
	Name = "Auto Shark",
	Description = "",
	Default = false,
	Callback = function(shark)
		_G.Shark = shark
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Piranha",
	Description = "",
	Default = false,
	Callback = function(piranha)
		_G.Piranha = piranha
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Terror Shark",
	Description = "",
	Default = false,
	Callback = function(terrorShark)
		_G.TerrorShark = terrorShark
	end,
})

local function callback16(mobCrew)
	_G.MobCrew = mobCrew
end

tbl.SeaEvent:AddToggle({
	Name = "Auto Fish Crew Member",
	Description = "",
	Default = false,
	Callback = callback16
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Haunted Crew Member",
	Description = "",
	Default = false,
	Callback = function(hcm)
		_G.HCM = hcm
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Attack PirateGrandBrigade",
	Description = "",
	Default = false,
	Callback = function(pgb)
		_G.PGB = pgb
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Attack Fish Boat",
	Description = "",
	Default = false,
	Callback = function(fishBoat)
		_G.FishBoat = fishBoat
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Attack Sea Beast",
	Description = "",
	Default = false,
	Callback = function(seaBeast1)
		_G.SeaBeast1 = seaBeast1
	end,
})

tbl.SeaEvent:AddSection("Sea Event Crafting")

tbl.SeaEvent:AddButton({
	Name = "Craft SharkTooth",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "SharkTooth" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft TerrorJaw",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "TerrorJaw" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft SharkAnchor",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "SharkAnchor" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft LeviathanCrown",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "LeviathanCrown" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft LeviathanShield",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "LeviathanShield" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft LeviathanBoat",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "LeviathanBoat" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft LegendaryScroll",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "LegendaryScroll" }))
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Craft MythicalScroll",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "MythicalScroll" }))
	end,
})

tbl.SeaEvent:AddSection("Kitsune Event")
local paragraph19 = tbl.SeaEvent:AddParagraph("Kitsune Island Status", "")
local v = spawn

local function fn2()
	while wait(0.2) do
		if workspace.Map:FindFirstChild("KitsuneIsland") then
			paragraph19:SetDesc("Kitsune Island : True")
		elseif workspace._WorldOrigin.Locations:FindFirstChild("Kitsune Island") then
			paragraph19:SetDesc("Kitsune Island : True")
		else
			paragraph19:SetDesc("Kitsune Island : False")
		end
	end
end

v(fn2)

tbl.SeaEvent:AddToggle({
	Name = "Auto Find Kitsune Island",
	Description = "",
	Default = false,
	Callback = function(autofindKitIs)
		_G.AutofindKitIs = autofindKitIs
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Teleport to Shrine Actived",
	Description = "",
	Default = false,
	Callback = function(tweenShrine)
		_G.tweenShrine = tweenShrine
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Collect Azure Ember",
	Description = "",
	Default = false,
	Callback = function(collectEmber)
		_G.Collect_Ember = collectEmber
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Trade Azure Ember",
	Description = "",
	Default = false,
	Callback = function(tradeEmber)
		_G.Trade_Ember = tradeEmber
	end,
})

tbl.SeaEvent:AddButton({
	Name = "Trade Azure Ember",
	Description = "",
	Callback = function()
		replicated.Modules.Net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
	end,
})

local function callback17()
	replicated.Modules.Net:FindFirstChild("RE/TouchKitsuneStatue"):FireServer()
end

tbl.SeaEvent:AddButton({
	Name = "Talk with kitsune statue",
	Description = "",
	Callback = callback17
})
tbl.SeaEvent:AddSection("Frozen Dimension")
local paragraph20 = tbl.SeaEvent:AddParagraph("FrozenDimension Status", "")

spawn(function()
	pcall(function()
		while wait(0.2) do
			if workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
				paragraph20:SetDesc("Frozen Dimension : True")
			else
				paragraph20:SetDesc("Frozen Dimension : False")
			end
		end
	end)
end)

local paragraph21 = tbl.SeaEvent:AddParagraph("Spy Status", "")

spawn(function()
	while wait(0.2) do
		pcall(function()
			local v2 = string.match(replicated.Remotes.CommF_:InvokeServer("InfoLeviathan", "1"), "%d+")

			if v2 then
				paragraph21:SetDesc("Spy Leviathan : " .. tostring(v2))
				if tonumber(v2) == 5 then
					paragraph21:SetDesc("Spy Leviathan : Already Done!!")
					return
				end
			end
		end)
	end
end)

local function callback18()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
end

tbl.SeaEvent:AddButton({ Name = "Buy Spy", Callback = callback18 })

tbl.SeaEvent:AddToggle({
	Name = "Auto Teleport Frozen Dimension",
	Description = "",
	Default = false,
	Callback = function(frozenTP)
		_G.FrozenTP = frozenTP
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Drive To Hydra Island",
	Description = "",
	Default = false,
	Callback = function(sailBoatHydra)
		_G.SailBoat_Hydra = sailBoatHydra
	end,
})

tbl.SeaEvent:AddToggle({
	Name = "Auto Attack Leviathan",
	Description = "",
	Default = false,
	Callback = function(leviathan1)
		_G.Leviathan1 = leviathan1
	end,
})

local flag = false

local function fn3(key, arg)
	local christmas = Core.Christmas

	if christmas then
		if christmas.Enabled[key] == true ~= arg then
			christmas:SetEnabled(key, arg)
		end

		return
	elseif arg and not flag then
		flag = true

		window:Notify({
			Title = "Christmas Event",
			Content = "This core has no Christmas features yet, update the core first",
			Image = "rbxassetid://132684424743910",
			Duration = 5,
		})
	end
end

local function fn4(key, arg)
	local christmas = Core.Christmas

	if christmas then
		christmas.Options[key] = arg
	end
end

tbl.Christmas:AddSection("Status")
local paragraph22 = tbl.Christmas:AddParagraph("Christmas Event", "Loading...")

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local christmas = Core.Christmas
			local v2 = paragraph22
			local setDesc = paragraph22.SetDesc
			local str7

			if christmas then
				str7 = christmas:Info() or "Not available in this core"
			else
				str7 = "Not available in this core"
			end

			setDesc(v2, str7)
		end)
	end
end)

tbl.Christmas:AddSection("Candy")

tbl.Christmas:AddToggle({
	Name = "Auto Candy",
	Description = "Breaks gift boxes and beats the thieves for Stockings and Ornaments",
	Default = false,
	Callback = function(arg)
		fn3("GiftBox", arg)
	end,
})

tbl.Christmas:AddToggle({
	Name = "Ignore Thieves",
	Description = "Only breaks the boxes",
	Default = false,
	Callback = function(arg)
		fn4("IgnoreMobs", arg)
	end,
})

tbl.Christmas:AddSection("Christmas Present")

tbl.Christmas:AddToggle({
	Name = "Auto Christmas Present",
	Description = "Picks up your gift from the giant present every hour",
	Default = false,
	Callback = function(arg)
		fn3("Present", arg)
	end,
})

tbl.Christmas:AddDropdown({
	Name = "After Collecting",
	Description = "What to do with the gift",
	Options = { "Store", "Open", "Keep" },
	Default = "Store",
	Callback = function(arg)
		fn4("AfterPresent", arg)
	end,
})

tbl.Christmas:AddSection("Santa Deliveries")

tbl.Christmas:AddToggle({
	Name = "Auto Delivery",
	Description = "Delivers Santa's presents into the chimneys for Candy, 8 every 30 minutes",
	Default = false,
	Callback = function(arg)
		fn3("Deliver", arg)
	end,
})

tbl.Christmas:AddToggle({
	Name = "Auto Restock Delivery",
	Description = "Uses 10 Stockings for 8 more deliveries",
	Default = false,
	Callback = function(arg)
		fn4("Restock", arg)
	end,
})

tbl.Christmas:AddSection("Krampus Boss")

tbl.Christmas:AddToggle({
	Name = "Auto Krampus",
	Description = "Enters the open portal, fights Krampus, takes the loot and leaves",
	Default = false,
	Callback = function(arg)
		fn3("Krampus", arg)
	end,
})

tbl.Christmas:AddToggle({
	Name = "Dodge Krampus Attacks",
	Description = "",
	Default = true,
	Callback = function(arg)
		fn4("Dodge", arg)
	end,
})

tbl.Christmas:AddToggle({
	Name = "Auto Summon Krampus",
	Description = "Uses 10 Stockings and 30 Ornaments each time",
	Default = false,
	Callback = function(arg)
		fn3("Summon", arg)
	end,
})

tbl.Christmas:AddSection("Candy Shop")
local paragraph23 = tbl.Christmas:AddParagraph("Candy Shop", "Loading...")
local christmas = tbl.Christmas
local v2 = christmas
local addDropdown = christmas.AddDropdown

local tbl2 = {
	Name = "Things To Buy",
	Description = "Stats Refund and Race Reroll are only bought with Buy Once",
}

local options

if Core.Christmas and Core.Christmas.ShopList then
	options = Core.Christmas:ShopList() or {}
else
	options = {}
end

tbl2.Options = options
tbl2.Default = {}
tbl2.MultiSelect = true

local function callback(arg)
	fn4("ShopItems", arg)
end

tbl2.Callback = callback
addDropdown(v2, tbl2)

tbl.Christmas:AddToggle({
	Name = "Auto Candy Shop",
	Description = "Keeps buying the picked things with your Candy",
	Default = false,
	Callback = function(arg)
		fn3("Shop", arg)
	end,
})

tbl.Christmas:AddButton({
	Name = "Buy Once",
	Description = "Buys every picked thing one time",
	Callback = function()
		local christmas2 = Core.Christmas

		if christmas2 and christmas2.BuyOnce then
			if christmas2:BuyOnce() == 0 then
				window:Notify({
					Title = "Candy Shop",
					Content = "Pick something in Things To Buy first",
					Image = "rbxassetid://132684424743910",
					Duration = 5,
				})
			end

			return
		end
	end,
})

tbl.Christmas:AddSlider({
	Name = "Keep Candy For Later",
	Min = 0,
	Max = 5000,
	Increment = 50,
	Default = 0,
	Callback = function(arg)
		fn4("ShopKeep", arg)
	end,
})

tbl.Christmas:AddSlider({
	Name = "Times Per Thing (0 = no limit)",
	Min = 0,
	Max = 100,
	Increment = 1,
	Default = 0,
	Callback = function(arg)
		fn4("ShopTimes", arg)
	end,
})

tbl.Christmas:AddToggle({
	Name = "2x EXP Only When It Ran Out",
	Description = "",
	Default = true,
	Callback = function(arg)
		fn4("ShopEXPEmpty", arg)
	end,
})

tbl.Christmas:AddSection("Winter Gacha")
local paragraph24 = tbl.Christmas:AddParagraph("Winter Gacha", "Loading...")

tbl.Christmas:AddToggle({
	Name = "Auto Winter Gacha",
	Description = "Flies to the gacha NPC and rolls, 250 Candy per roll",
	Default = false,
	Callback = function(arg)
		fn3("Gacha", arg)
	end,
})

tbl.Christmas:AddSlider({
	Name = "Gacha Keep Candy",
	Min = 0,
	Max = 5000,
	Increment = 50,
	Default = 0,
	Callback = function(arg)
		fn4("GachaKeep", arg)
	end,
})

task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local christmas2 = Core.Christmas
			local v3 = paragraph23
			local setDesc = paragraph23.SetDesc
			local str7

			if christmas2 then
				str7 = christmas2:ShopInfo() or "Not available in this core"
			else
				str7 = "Not available in this core"
			end

			setDesc(v3, str7)
			local v4 = paragraph24
			local setDesc2 = paragraph24.SetDesc
			local str8

			if christmas2 then
				str8 = christmas2:GachaInfo() or "Not available in this core"
			else
				str8 = "Not available in this core"
			end

			setDesc2(v4, str8)
		end)
	end
end)

tbl.Prehistoric:AddSection("Dojo")

tbl.Prehistoric:AddButton({
	Title = "Teleport To Dragon Dojo",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance",
			Vector3.new(5661.532, 1013.09076, -334.965))
		_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
	end,
})

DojoQ = tbl.Prehistoric:AddToggle({
	Name = "Auto Dojo Trainer",
	Description = "",
	Default = false,
	Callback = function(dojoo)
		_G.Dojoo = dojoo
	end,
})

BlazeEM = tbl.Prehistoric:AddToggle({
	Name = "Auto Dragon Hunter",
	Description = "",
	Default = false,
	Callback = function(farmBlazeEM)
		_G.FarmBlazeEM = farmBlazeEM
	end,
})

tbl.Prehistoric:AddSection("Droco Trial")

Toggle = tbl.Prehistoric:AddToggle({
	Name = "Tween To Upgrade Droco Trial",
	Description = "",
	Default = false,
	Callback = function(upgDrago)
		_G.UPGDrago = upgDrago
	end,
})

local function callback19(dragoV1)
	_G.DragoV1 = dragoV1
end

Toggle = tbl.Prehistoric:AddToggle({
	Name = "Auto Draco V1",
	Description = "",
	Default = false,
	Callback = callback19
})

fireflower = tbl.Prehistoric:AddToggle({
	Name = "Auto Draco V2",
	Description = "",
	Default = false,
	Callback = function(autoFireFlowers)
		_G.AutoFireFlowers = autoFireFlowers
	end,
})

Toggle = tbl.Prehistoric:AddToggle({
	Name = "Auto Draco V3",
	Description = "",
	Default = false,
	Callback = function(dragoV3)
		_G.DragoV3 = dragoV3
	end,
})

Toggle = tbl.Prehistoric:AddToggle({
	Name = "Auto Relic Draco Trial",
	Description = "",
	Default = false,
	Callback = function(relic123)
		_G.Relic123 = relic123
	end,
})

Toggle = tbl.Prehistoric:AddToggle({
	Name = "Auto Train Droco v4",
	Description = "",
	Default = false,
	Callback = function(trainDrago)
		_G.TrainDrago = trainDrago
	end,
})

dragoTpVolcano = tbl.Prehistoric:AddToggle({
	Name = "Tween to Droco Trials",
	Description = "",
	Default = false,
	Callback = function(tpDragoPrehis)
		_G.TpDrago_Prehis = tpDragoPrehis
	end,
})

bdrago = tbl.Prehistoric:AddToggle({
	Name = "Swap Drago Race",
	Description = "",
	Default = false,
	Callback = function(buyDrago)
		_G.BuyDrago = buyDrago
	end,
})

UpTalon = tbl.Prehistoric:AddToggle({
	Name = "Upgrade Dragon Talon With Uzoth",
	Description = "",
	Default = false,
	Callback = function(dtUzoth)
		_G.DT_Uzoth = dtUzoth
	end,
})

tbl.Prehistoric:AddSection("Volcano Crafting")

local function callback20()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
		unpack({ "CraftItem", "Craft", "Dragonheart" }))
end

tbl.Prehistoric:AddButton({ Name = "Craft Dragonheart", Description = "", Callback = callback20 })

tbl.Prehistoric:AddButton({
	Name = "Craft Dragonstorm",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "Dragonstorm" }))
	end,
})

tbl.Prehistoric:AddButton({
	Name = "Craft Dino Hood",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "DinoHood" }))
	end,
})

tbl.Prehistoric:AddButton({
	Name = "Craft T-Rex Skull",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(
			unpack({ "CraftItem", "Craft", "TRexSkull" }))
	end,
})

tbl.Prehistoric:AddSection("Prehistoric Island")
local paragraph25 = tbl.Prehistoric:AddParagraph("Prehistoric Island Status", "")

spawn(function()
	while wait(0.2) do
		if workspace.Map:FindFirstChild("PrehistoricIsland") then
			paragraph25:SetDesc("Prehistoric Island : True")
		elseif workspace._WorldOrigin.Locations:FindFirstChild("Prehistoric Island") then
			paragraph25:SetDesc("Prehistoric Island : True")
		else
			paragraph25:SetDesc("Prehistoric Island : False")
		end
	end
end)

tbl.Prehistoric:AddButton({
	Name = "Craft Volcanic Magnet",
	Callback = function()
		game:GetService("ReplicatedStorage").Modules.Net["RF/Craft"]:InvokeServer("PossibleHardcode",
			"Volcanic Magnet")
	end,
})

tbl.Prehistoric:AddToggle({
	Name = "Craft Volcanic Magnet",
	Default = false,
	Callback = function(autoCraftVolcanic)
		getgenv().AutoCraftVolcanic = autoCraftVolcanic
	end,
})

tbl.Prehistoric:AddToggle({
	Name = "Auto Find Prehistoric Island",
	Description = "",
	Default = false,
	Callback = function(prehisFind)
		_G.Prehis_Find = prehisFind
		PrehisUser.Find = prehisFind
	end,
})

tbl.Prehistoric:AddToggle({
	Name = "Auto Start Volcano Event",
	Default = false,
	Callback = function(autoStartPrehistoric)
		_G.AutoStartPrehistoric = autoStartPrehistoric
	end,
})

tbl.Prehistoric:AddToggle({
	Name = "Auto Patch Volcano Event",
	Description = "",
	Default = false,
	Callback = function(prehisSkills)
		_G.Prehis_Skills = prehisSkills
		PrehisUser.Skills = prehisSkills
	end,
})

Kaura = tbl.Prehistoric:AddToggle({
	Name = "Kill Aura",
	Description = "",
	Default = false,
	Callback = function(killAuraFull)
		_G.KillAuraFull = killAuraFull
	end,
})

Vocan = tbl.Prehistoric:AddToggle({
	Name = "Auto Collect Dino Bones",
	Description = "",
	Default = false,
	Callback = function(prehisDb)
		_G.Prehis_DB = prehisDb
	end,
})

Vocan = tbl.Prehistoric:AddToggle({
	Name = "Auto Collect Dragon Eggs",
	Description = "",
	Default = false,
	Callback = function(prehisDe)
		_G.Prehis_DE = prehisDe
		PrehisUser.DE = prehisDe
	end,
})

local function callback21(resetPH)
	_G.ResetPH = resetPH
end

Toggle = tbl.Prehistoric:AddToggle({
	Name = "Auto Reset When Complete Volcano",
	Description = "",
	Default = false,
	Callback = callback21
})
tbl.Race:AddSection("Mirage Island")
local paragraph26 = tbl.Race:AddParagraph("FullMoon Status", "")
local paragraph27 = tbl.Race:AddParagraph("Mirage Island Status", "")

spawn(function()
	while wait(0.2) do
		if workspace.Map:FindFirstChild("MysticIsland") then
			paragraph27:SetDesc("Mirage Island : True")
		elseif workspace._WorldOrigin.Locations:FindFirstChild("Mirage Island") then
			paragraph27:SetDesc("Mirage Island : True")
		else
			paragraph27:SetDesc("Mirage Island : False")
		end
	end
end)

spawn(function()
	while wait(0.2) do
		pcall(function()
			local v3 = Getmoon()

			if v3 ~= "http://www.roblox.com/asset/?id=9709135895" then
				if v3 == "http://www.roblox.com/asset/?id=9709139597" then
					paragraph26:SetDesc("Moon : 1 / 8")
				elseif v3 == "http://www.roblox.com/asset/?id=9709143733" then
					paragraph26:SetDesc("Moon : 2 / 8")
				elseif v3 == "http://www.roblox.com/asset/?id=9709149052" then
					paragraph26:SetDesc("Moon : 3 / 8 [ Next Night ]")
				elseif v3 == "http://www.roblox.com/asset/?id=9709149431" then
					paragraph26:SetDesc("Moon : 4 / 8 [ Full Moon ]")
				elseif v3 == "http://www.roblox.com/asset/?id=9709149680" then
					paragraph26:SetDesc("Moon : 5 / 8 [ Last Night ]")
				elseif v3 == "http://www.roblox.com/asset/?id=9709150086" then
					paragraph26:SetDesc("Moon : 6 / 8")
				elseif v3 == "http://www.roblox.com/asset/?id=9709150401" then
					paragraph26:SetDesc("Moon : 7 / 8")
				end

				return
			end

			paragraph26:SetDesc("Moon : 0 / 8")
		end)
	end
end)

tbl.Race:AddToggle({
	Name = "Auto Find Mirage Island",
	Description = "",
	Default = false,
	Callback = function(findMirage)
		_G.FindMirage = findMirage
	end,
})

tbl.Race:AddToggle({
	Name = "Esp Mirage Island",
	Description = "",
	Value = false,
	Callback = function(arg)
		MirageIslandESP = arg

		task.spawn(function()
			while true do
				UpdateIslandMirageESP()
				task.wait(1)
			end
		end)
	end,
})

tbl.Race:AddToggle({
	Name = "Auto Tween To Mirage Island",
	Description = "",
	Default = false,
	Callback = function(autoMysticIsland)
		_G.AutoMysticIsland = autoMysticIsland
	end,
})

tbl.Race:AddToggle({
	Name = "Auto Tween To Highest Point",
	Description = "",
	Default = false,
	Callback = function(highestMirage)
		_G.HighestMirage = highestMirage
	end,
})

local race = tbl.Race

race:AddToggle({
	Name = "Auto Collect Gear",
	Description = "",
	Default = false,
	Callback = function(tpgear)
		_G.TPGEAR = tpgear
	end,
})

tbl.Race:AddToggle({
	Name = "Change Transparency can see",
	Description = "",
	Default = false,
	Callback = function(can)
		_G.can = can
	end,
})

tbl.Race:AddToggle({
	Name = "Auto Tween Advanced Fruit Dealer",
	Description = "",
	Default = false,
	Callback = function(addealer)
		_G.Addealer = addealer
	end,
})

tbl.Race:AddToggle({
	Name = "Auto Collect Mirage Chest",
	Description = "",
	Default = false,
	Callback = function(farmChestM)
		_G.FarmChestM = farmChestM
	end,
})

tbl.Race:AddToggle({
	Name = "Auto Look At Moon",
	Description = "",
	Default = false,
	Callback = function(arg)
		LookM = arg
	end,
})

tbl.Race:AddToggle({
	Name = "Look Moon + Auto V3",
	Description = "",
	Default = false,
	Callback = function(arg)
		LookMV3 = arg
	end,
})

tbl.Race:AddButton({
	Name = "Talk With Stone",
	Description = "",
	Callback = function()
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Begin")
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check")
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Teleport")
		replicated:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Continue")
	end,
})

tbl.Race:AddSection("Races V2 And V3")

RaceMink = tbl.Race:AddToggle({
	Name = "Auto Upgrade Mink",
	Description = "",
	Default = false,
	Callback = function(autoMink)
		_G.Auto_Mink = autoMink
	end,
})

RaceHuman = tbl.Race:AddToggle({
	Name = "Auto Upgrade Human",
	Description = "",
	Default = false,
	Callback = function(autoHuman)
		_G.Auto_Human = autoHuman
	end,
})

RaceSky = tbl.Race:AddToggle({
	Name = "Auto Upgrade Angel",
	Description = "",
	Default = false,
	Callback = function(autoSkypiea)
		_G.Auto_Skypiea = autoSkypiea
	end,
})

RaceFish = tbl.Race:AddToggle({
	Name = "Auto Upgrade FishMan",
	Description = "",
	Default = false,
	Callback = function(autoFish)
		_G.Auto_Fish = autoFish
	end,
})

tbl.Race:AddSection("Trial Race V4")
local paragraph28 = tbl.Race:AddParagraph("Tiers V4 Status", "")

spawn(function()
	pcall(function()
		while wait(0.2) do
			paragraph28:SetDesc("Tiers - V4 : " .. " " .. plr.Data.Race.C.Value)
		end
	end)
end)

PullLv = tbl.Race:AddToggle({
	Name = "Auto Pull Lever",
	Description = "",
	Default = false,
	Callback = function(lver)
		_G.Lver = lver
	end,
})

Train = tbl.Race:AddToggle({
	Name = "Auto Train V4",
	Description = "",
	Default = false,
	Callback = function(acientOne)
		_G.AcientOne = acientOne
	end,
})

tbl.Race:AddButton({
	Name = "Teleport to Temple of Time",
	Description = "",
	Callback = function()
		local localPlayer = game:GetService("Players").LocalPlayer

		if localPlayer.Character then
			local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart then
				humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
			end
		end

		if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") then
			local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
			if mapStash and mapStash:FindFirstChild("Temple of Time") then
				mapStash["Temple of Time"].Parent = workspace.Map
				return
			end
		end
	end,
})

tbl.Race:AddButton({
	Name = "Teleport to Ancient One",
	Description = "",
	Callback = function()
		local localPlayer = game:GetService("Players").LocalPlayer

		if localPlayer.Character then
			local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart then
				humanoidRootPart.CFrame = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
			end
		end

		if not game:GetService("Workspace").Map:FindFirstChild("Temple of Time") then
			local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")

			if mapStash and mapStash:FindFirstChild("Temple of Time") then
				local templeOfTime = mapStash["Temple of Time"]
				templeOfTime.Parent = workspace.Map
			end
		end

		task.wait(2)
		tween(CFrame.new(28981.552734375, 14888.4267578125, -120.245849609375))
	end,
})

tbl.Race:AddButton({
	Name = "Teleport to Ancient Clock",
	Description = "",
	Callback = function()
		local localPlayer = game:GetService("Players").LocalPlayer
		local humanoidRootPart = localPlayer.Character
			and localPlayer.Character:FindFirstChild("HumanoidRootPart")
		local cframe = CFrame.new(28286.35546875, 14895.3017578125, 102.62469482421875)
		local cframe2 = CFrame.new(29549, 15069, -88)

		if humanoidRootPart then
			humanoidRootPart.CFrame = cframe
		end

		local delay = task.delay

		local function fn5()
			_tp(cframe2)
		end

		delay(2, fn5)

		if not workspace.Map:FindFirstChild("Temple of Time") then
			local mapStash = game:GetService("ReplicatedStorage"):FindFirstChild("MapStash")
			if mapStash and mapStash:FindFirstChild("Temple of Time") then
				mapStash["Temple of Time"].Parent = workspace.Map
				return
			end
		end
	end,
})

Doors = tbl.Race:AddToggle({
	Name = "Auto Teleport to Race Doors",
	Description = "",
	Default = false,
	Callback = function(tpDoor)
		_G.TPDoor = tpDoor
	end,
})

Trials = tbl.Race:AddToggle({
	Name = "Auto Complete Trial Race",
	Description = "",
	Default = false,
	Callback = function(completeTrials)
		_G.Complete_Trials = completeTrials
	end,
})

AutoKill = tbl.Race:AddToggle({
	Name = "Auto Kill Player After Trial",
	Description = "",
	Default = false,
	Callback = function(defeating)
		_G.Defeating = defeating
	end,
})

tbl.Esp:AddSection("Stats")

StatusSelect = tbl.Esp:AddSlider({
	Name = "Stats Value",
	Description = "",
	Default = 10,
	Min = 0,
	Max = 1000,
	Rounding = 1,
	Callback = function(arg)
		pSats = arg
	end,
})

StatsUpg = tbl.Esp:AddToggle({
	Name = "Auto Melee",
	Description = "",
	Default = false,
	Callback = function(autoMelee)
		_G.Auto_Melee = autoMelee
	end,
})

StatsUpg = tbl.Esp:AddToggle({
	Name = "Auto Swords",
	Description = "",
	Default = false,
	Callback = function(autoSword)
		_G.Auto_Sword = autoSword
	end,
})

StatsUpg = tbl.Esp:AddToggle({
	Name = "Auto Gun",
	Description = "",
	Default = false,
	Callback = function(autoGun)
		_G.Auto_Gun = autoGun
	end,
})

StatsUpg = tbl.Esp:AddToggle({
	Name = "Auto Blox Fruit",
	Description = "",
	Default = false,
	Callback = function(autoDevilFruit)
		_G.Auto_DevilFruit = autoDevilFruit
	end,
})

StatsUpg = tbl.Esp:AddToggle({
	Name = "Auto Defense",
	Description = "",
	Default = false,
	Callback = function(autoDefense)
		_G.Auto_Defense = autoDefense
	end,
})

tbl.Esp:AddSection("Esp")
local esp = tbl.Esp

esp:AddToggle({
	Name = "Esp Berry",
	Description = "",
	Default = false,
	Callback = function(arg)
		BerryEsp = arg

		if arg then
			task.spawn(function()
				while true do
					berriesEsp()
					task.wait()
				end
			end)

			return
		end

		for _, child in ipairs(workspace:GetChildren()) do
			if child:IsA("Part") and child.Name:match("BerryEspPart_.*") then
				child:Destroy()
			end
		end
	end,
})

tbl.Esp:AddToggle({
	Name = "Esp Player",
	Description = "",
	Default = false,
	Callback = function(arg)
		PlayerEsp = arg

		if arg then
			task.spawn(function()
				while true do
					EspPly()
					task.wait()
				end
			end)

			return
		end

		local v3 = next
		local children, v4 = game.Players:GetChildren()

		for _, player_ in v3, children, v4 do
			pcall(function()
				if (not (isnil(player_.Character) or isnil(player_.Character.Head)))
					and player_.Character.Head:FindFirstChild("NameEsp" .. Number) then
					player_.Character.Head:FindFirstChild("NameEsp" .. Number):Destroy()
					return
				end
			end)
		end
	end,
})

tbl.Esp:AddToggle({
	Name = "Esp Chest",
	Description = "",
	Default = false,
	Callback = function(arg)
		ChestESP = arg

		if arg then
			task.spawn(function()
				while true do
					ChestEsp()
					task.wait()
				end
			end)

			return
		end

		for _, item in ipairs(game:GetService("CollectionService"):GetTagged("_ChestTagged")) do
			local chestEspAttachment = item:FindFirstChild("ChestEspAttachment")

			if chestEspAttachment then
				chestEspAttachment:Destroy()
			end
		end
	end,
})

tbl.Esp:AddToggle({
	Name = "Esp Fruit",
	Description = "",
	Default = false,
	Callback = function(arg)
		DevilFruitESP = arg

		if arg then
			task.spawn(function()
				while true do
					DevEsp()
					task.wait()
				end
			end)

			return
		end

		local v3 = next
		local children, v4 = workspace:GetChildren()

		for _, value in v3, children, v4 do
			pcall(function()
				if value:FindFirstChild("Handle") and value.Handle:FindFirstChild("NameEsp" .. Number) then
					value.Handle:FindFirstChild("NameEsp" .. Number):Destroy()
					return
				end
			end)
		end
	end,
})

tbl.Esp:AddToggle({
	Name = "Esp Island",
	Description = "",
	Default = false,
	Callback = function(arg)
		IslandESP = arg

		if arg then
			task.spawn(function()
				while true do
					LocationEsp()
					task.wait()
				end
			end)

			return
		end

		local v3 = next
		local children, v4 = workspace._WorldOrigin.Locations:GetChildren()

		for _, value in v3, children, v4 do
			pcall(function()
				if value:FindFirstChild("NameEsp") then
					value:FindFirstChild("NameEsp"):Destroy()
				end
			end)
		end
	end,
})

local function callback22(arg)
	FlowerESP = arg

	if arg then
		task.spawn(function()
			while true do
				flowerEsp()
				task.wait()
			end
		end)

		return
	end

	for _, child in pairs(workspace:GetChildren()) do
		pcall(function()
			if child.Name ~= "Flower2" and child.Name ~= "Flower1" then
				return
			end

			if child:FindFirstChild("NameEsp" .. Number) then
				child:FindFirstChild("NameEsp" .. Number):Destroy()
			end

			return
		end)
	end
end

tbl.Esp:AddToggle({
	Name = "Esp Flower",
	Description = "",
	Default = false,
	Callback = callback22
})

tbl.Esp:AddToggle({
	Name = "Esp Legendary Sword",
	Description = "",
	Default = false,
	Callback = function(arg)
		LegenS = arg

		if arg then
			task.spawn(function()
				while true do
					LegenSword()
					task.wait()
				end
			end)

			return
		end

		if workspace:FindFirstChild("Lgd") then
			workspace:FindFirstChild("Lgd"):Destroy()
		end
	end,
})

tbl.Esp:AddToggle({
	Name = "Esp Haki Color",
	Description = "",
	Default = false,
	Callback = function(arg)
		ColorEsp = arg

		if arg then
			task.spawn(function()
				while true do
					HakiClorEsp()
					task.wait()
				end
			end)

			return
		end

		if workspace:FindFirstChild("Gay") then
			workspace:FindFirstChild("Gay"):Destroy()
		end
	end,
})

tbl.Esp:AddToggle({
	Name = "Esp Gear",
	Description = "",
	Default = false,
	Callback = function(arg)
		ESPGear = arg

		if arg then
			task.spawn(function()
				while true do
					gearEsp()
					task.wait()
				end
			end)

			return
		end

		local mysticIsland = workspace.Map:FindFirstChild("MysticIsland")
		local v3 = pairs
		local descendants

		if mysticIsland then
			descendants = mysticIsland:GetDescendants() or {}
		else
			descendants = {}
		end

		for _, descendant in v3(descendants) do
			pcall(function()
				if descendant:FindFirstChild("NameEsp") then
					descendant:FindFirstChild("NameEsp"):Destroy()
				end
			end)
		end
	end,
})

local function callback23(arg)
	EspEventIsland = arg

	if arg then
		task.spawn(function()
			while true do
				EventIslandEsp()
				task.wait()
			end
		end)

		return
	end

	for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
		pcall(function()
			if child:FindFirstChild("NameEsp") then
				child:FindFirstChild("NameEsp"):Destroy()
			end
		end)
	end
end

tbl.Esp:AddToggle({
	Name = "Esp Sea Event Island",
	Description = "",
	Default = false,
	Callback = callback23
})

tbl.Esp:AddToggle({
	Name = "Esp Advanced Dealer",
	Description = "",
	Default = false,
	Callback = function(arg)
		advanEsp = arg

		if arg then
			task.spawn(function()
				while true do
					AdvanFruitEsp()
					task.wait()
				end
			end)

			return
		end

		if workspace:FindFirstChild("Adv") then
			workspace:FindFirstChild("Adv"):Destroy()
		end
	end,
})

tbl.Raids:AddSection("Fruit")
local paragraph29 = tbl.Raids:AddParagraph("Stock Fruit", "Loading...")

task.spawn(function()
	while task.wait(60) do
		pcall(function()
			paragraph29:SetDesc(getFruitStock())
		end)
	end
end)

pcall(function()
	paragraph29:SetDesc(getFruitStock())
end)

RandomFF = tbl.Raids:AddToggle({
	Name = "Auto Random Fruit",
	Description = "",
	Default = false,
	Callback = function(randomAuto)
		_G.Random_Auto = randomAuto
		_G.RandomFruitCooldown = nil
	end,
})

DropF = tbl.Raids:AddToggle({
	Name = "Auto Drop Fruit",
	Description = "",
	Default = false,
	Callback = function(dropFruit)
		_G.DropFruit = dropFruit
	end,
})

StoredF = tbl.Raids:AddToggle({
	Name = "Auto Store Fruit",
	Description = "",
	Default = false,
	Callback = function(storeF)
		_G.StoreF = storeF
	end,
})

TwF = tbl.Raids:AddToggle({
	Name = "Auto Tween to Fruit",
	Description = "",
	Default = false,
	Callback = function(twFruits)
		_G.TwFruits = twFruits
	end,
})

BringF = tbl.Raids:AddToggle({
	Name = "Auto Collect Fruit",
	Description = "",
	Default = false,
	Callback = function(instanceF)
		_G.InstanceF = instanceF
	end,
})

local function callback24(selectFruit)
	getgenv().SelectFruit = selectFruit
end

tbl.Raids:AddDropdown({
	Name = "Select Fruit Shop",
	Options = {
		"Rocket-Rocket",
		"Spin-Spin",
		"Blade-Blade",
		"Spring-Spring",
		"Bomb-Bomb",
		"Smoke-Smoke",
		"Spike-Spike",
		"Flame-Flame",
		"Ice-Ice",
		"Sand-Sand",
		"Dark-Dark",
		"Eagle-Eagle",
		"Diamond-Diamond",
		"Light-Light",
		"Rubber-Rubber",
		"Ghost-Ghost",
		"Magma-Magma",
		"Quake-Quake",
		"Buddha-Buddha",
		"Love-Love",
		"Creation-Creation",
		"Spider-Spider",
		"Sound-Sound",
		"Phoenix-Phoenix",
		"Portal-Portal",
		"Lightning-Lightning",
		"Pain-Pain",
		"Blizzard-Blizzard",
		"Gravity-Gravity",
		"T-Rex-T-Rex",
		"Mammoth-Mammoth",
		"Dough-Dough",
		"Shadow-Shadow",
		"Venom-Venom",
		"Gas-Gas",
		"Control-Control",
		"Spirit-Spirit",
		"Leopard-Leopard",
		"Yeti-Yeti",
		"Kitsune-Kitsune",
		"Dragon-Dragon",
	},
	Callback = callback24,
})

tbl.Raids:AddToggle({
	Name = "Auto Buy Fruit Shop",
	Default = false,
	Callback = function(autoBuyFruitSniper)
		getgenv().AutoBuyFruitSniper = autoBuyFruitSniper
	end,
})

tbl.Raids:AddSection("Raid")

DungeonTables = {
	"Flame",
	"Ice",
	"Quake",
	"Light",
	"Dark",
	"String",
	"Rumble",
	"Magma",
	"Human: Buddha",
	"Sand",
	"Bird: Phoenix",
	"Dough",
}

Q = tbl.Raids:AddDropdown({
	Name = "Select Chip",
	Description = "",
	Options = DungeonTables,
	Callback = function(selectChip)
		_G.SelectChip = selectChip
	end,
})

Q = tbl.Raids:AddToggle({
	Name = "Auto Select Raid Chip",
	Description = "",
	Default = false,
	Callback = function(autoSelectDungeon)
		_G.AutoSelectDungeon = autoSelectDungeon
	end,
})

local function callback25(autoGetFruit)
	getgenv().AutoGetFruit = autoGetFruit
end

tbl.Raids:AddToggle({
	Name = "Get Fruit In Inventory Below 1M",
	Default = false,
	Callback = callback25
})

AutoChipBeli = tbl.Raids:AddToggle({
	Name = "Auto Buy Chip",
	Description = "",
	Default = false,
	Callback = function(autoChipBeli)
		_G.AutoChipBeli = autoChipBeli
	end,
})

AutoChipFruit = tbl.Raids:AddToggle({
	Name = "Auto Buy Chip Fruit",
	Description = "",
	Default = false,
	Callback = function(autoChipFruit)
		_G.AutoChipFruit = autoChipFruit
	end,
})

StartR = tbl.Raids:AddToggle({
	Name = "Auto Start Raid",
	Description = "",
	Default = false,
	Callback = function(autoStartRaid)
		_G.Auto_StartRaid = autoStartRaid
	end,
})

Raiding = tbl.Raids:AddToggle({
	Name = "Auto Raid + Next Island",
	Description = "",
	Default = false,
	Callback = function(raiding)
		_G.Raiding = raiding
	end,
})

KillAuraRaid = tbl.Raids:AddToggle({
	Name = "Kill Aura (Island 4 & 5)",
	Description = "",
	Default = false,
	Callback = function(killAuraRaid)
		_G.KillAuraRaid = killAuraRaid
	end,
})

tbl.Raids:AddToggle({
	Name = "Auto Awakening",
	Description = "",
	Default = false,
	Callback = function(autoAwakener)
		_G.Auto_Awakener = autoAwakener
	end,
})

tbl.Raids:AddToggle({
	Name = "Teleport To Lab",
	Default = false,
	Callback = function(tpLab)
		_G.TpLab = tpLab

		while _G.TpLab do
			wait()

			if _G.TpLab then
				if _G.TpLab then
					_tp(CFrame.new(-6438.73535, 250.645355, -4501.50684))
				elseif _G.TpLab then
					_tp(CFrame.new(-5046, 314, -2960))
				end
			end
		end
	end,
})

tbl.Raids:AddSection("Law")

tbl.Raids:AddButton({
	Name = "Buy Chip Law",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
	end,
})

local function callback26()
	fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
end

tbl.Raids:AddButton({ Name = "Start Law", Description = "", Callback = callback26 })

tbl.Raids:AddToggle({
	Name = "Auto Buy Microchip Law",
	Description = "",
	Default = false,
	Callback = function(autoBuyMicrochipLaw)
		getgenv().AutoBuyMicrochipLaw = autoBuyMicrochipLaw
	end,
})

tbl.Raids:AddToggle({
	Name = "Auto Start Law",
	Description = "",
	Default = false,
	Callback = function(autoStartLawRaids)
		getgenv().AutoStartLawRaids = autoStartLawRaids
	end,
})

tbl.Raids:AddToggle({
	Name = "Auto Kill Law",
	Description = "",
	Default = false,
	Callback = function(autoLawKak)
		_G.AutoLawKak = autoLawKak
	end,
})

tbl.Raids:AddSection("Dungeon")

tbl.Raids:AddToggle({
	Name = "Auto Dungeon",
	Description = "",
	Default = false,
	Callback = function(autoFarmDungeon)
		_G.AutoFarmDungeon = autoFarmDungeon
	end,
})

tbl.Raids:AddToggle({
	Name = "TP Exit (1)",
	Default = false,
	Callback = function(tpFloor1)
		_G.TPFloor1 = tpFloor1
	end,
})

tbl.Raids:AddToggle({
	Name = "TP Exit (2)",
	Default = false,
	Callback = function(tpFloor2)
		_G.TPFloor2 = tpFloor2
	end,
})

tbl.Raids:AddToggle({
	Name = "TP Exit (3)",
	Default = false,
	Callback = function(tpFloor3)
		_G.TPFloor3 = tpFloor3
	end,
})

tbl.Raids:AddToggle({
	Name = "TP Exit (4)",
	Default = false,
	Callback = function(tpFloor4)
		_G.TPFloor4 = tpFloor4
	end,
})

tbl.Combat:AddSection("Combat")
local paragraph30 = tbl.Combat:AddParagraph("All Players On Server", "")

spawn(function()
	while wait(Sec) do
		pcall(function()
			local n = #game:GetService("Players"):GetPlayers()
			if n ~= 12 then
				paragraph30:SetDesc("All Players : " .. n .. " / 12")
				return
			end
			paragraph30:SetDesc("All Players : " .. n .. " / 12 [Max]")
		end)
	end
end)

local paragraph31 = tbl.Combat:AddParagraph("Aimbot Status", "")

Checking_AimStatus = function()
	if _G.AimCam then
		return "Aimbot Camera"
	end

	if _G.AimbotGun then
		return "Aimbot Guns"
	end
	return ""
end

spawn(function()
	while wait(0.2) do
		pcall(function()
			if _G.AimMethod then
				if _G.AimCam or _G.AimbotGun then
					paragraph31:SetDesc("Aimbot - " .. Checking_AimStatus() .. " : True")
				else
					paragraph31:SetDesc("Aimbot - Skills : True")
				end

				return
			end

			paragraph31:SetDesc("Aimbot - Skills : False")
		end)
	end
end)

tbl.Combat:AddDropdown({
	Name = "Select Players",
	Description = "",
	Options = PlrList,
	Callback = function(playersList)
		_G.PlayersList = playersList
	end,
})

tbl.Combat:AddToggle({
	Name = "Teleport To Select Players",
	Description = "",
	Default = false,
	Callback = function(tpPly)
		_G.TpPly = tpPly
	end,
})

tbl.Combat:AddToggle({
	Name = "Spectate Select Players",
	Description = "",
	Default = false,
	Callback = function(arg)
		SpectatePlys = arg
	end,
})

tbl.Combat:AddDropdown({
	Name = "Select Aim Method",
	Description = "",
	Options = { "Aim Player", "Nearest Aim" },
	Callback = function(arg)
		ABmethod = arg
	end,
})

tbl.Combat:AddToggle({
	Name = "Aimbot Method Skills",
	Description = "",
	Default = false,
	Callback = function(aimMethod)
		_G.AimMethod = aimMethod
	end,
})

tbl.Combat:AddToggle({
	Name = "Aimbot Camera Closet Players",
	Description = "",
	Default = false,
	Callback = function(aimCam)
		_G.AimCam = aimCam
	end,
})

tbl.Combat:AddSection("Quest Player")

tbl.Combat:AddButton({
	Name = "Get player quest",
	Description = "",
	Callback = function()
		pcall(function()
			game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter")
		end)
	end,
})

tbl.Combat:AddToggle({
	Name = "Auto Get Player Quest",
	Description = "",
	Default = false,
	Callback = function(autoReceivePlayerQuest)
		_G.AutoReceivePlayerQuest = autoReceivePlayerQuest
	end,
})

tbl.Combat:AddToggle({
	Name = "Auto Kill Player Quest",
	Default = false,
	Callback = function(autoPlayerHunter)
		_G.AutoPlayerHunter = autoPlayerHunter
		if autoPlayerHunter then
			return
		end
		Useskill = false
	end,
})

tbl.Combat:AddToggle({
	Name = "Auto Enable PvP",
	Description = "",
	Default = false,
	Callback = function(autoPvP)
		_G.AutoPvP = autoPvP
	end,
})

tbl.Combat:AddToggle({
	Name = "Auto Safe Mode",
	Default = false,
	Callback = function(safeMode)
		_G.SafeMode = safeMode
	end,
})

tbl.Combat:AddSection("Local Player Setting")

tbl.Combat:AddToggle({
	Name = "Enable Fly",
	Default = false,
	Callback = function(arg)
		toggleFly(arg)
	end,
})

tbl.Combat:AddSlider({
	Name = "Speed Fly Mode",
	Min = 10,
	Max = 200,
	Default = 50,
	Callback = function(arg)
		updateFlySpeed(arg)
	end,
})

tbl.Combat:AddToggle({
	Name = "Dash No Cooldown",
	Default = false,
	Callback = function(dodgeNoCD)
		getgenv().DodgeNoCD = dodgeNoCD
	end,
})

tbl.Combat:AddToggle({
	Name = "Instance Mink V3 [ INF ]",
	Description = "",
	Default = false,
	Callback = function(arg)
		InfAblities = arg
	end,
})

tbl.Combat:AddToggle({
	Name = "Instance Energy [ INF ]",
	Description = "",
	Default = false,
	Callback = function(arg)
		infEnergy = arg

		if arg then
			getInfinity_Ability("Energy", infEnergy)
		end
	end,
})

tbl.Combat:AddToggle({
	Name = "Instance Soru [ INF ]",
	Description = "",
	Default = false,
	Callback = function(infSoru)
		_G.InfSoru = infSoru

		if infSoru then
			getInfinity_Ability("Soru", _G.InfSoru)
		end
	end,
})

local function callback27(infiniteObRange)
	_G.InfiniteObRange = infiniteObRange

	if infiniteObRange then
		getInfinity_Ability("Observation", _G.InfiniteObRange)
	end
end

tbl.Combat:AddToggle({
	Name = "Instance Observation Range [ INF ]",
	Description = "",
	Default = false,
	Callback = callback27,
})

local function callback28(noAimTeam)
	_G.NoAimTeam = noAimTeam
end

tbl.Combat:AddToggle({
	Name = "Ignore Same Teams",
	Description = "",
	Default = false,
	Callback = callback28
})

tbl.Combat:AddToggle({
	Name = "Accept Allies",
	Description = "",
	Default = false,
	Callback = function(acceptAlly)
		_G.AcceptAlly = acceptAlly
	end,
})

tbl.Travel:AddSection("Sea")

tbl.Travel:AddButton({
	Name = "Travel Sea 1",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelMain")
	end,
})

tbl.Travel:AddButton({
	Name = "Travel Sea 2",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelDressrosa")
	end,
})

tbl.Travel:AddButton({
	Name = "Travel Sea 3",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("TravelZou")
	end,
})

tbl.Travel:AddSection("Island")
Location = {}

for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
	table.insert(Location, child.Name)
end

Travelllll = tbl.Travel:AddDropdown({
	Name = "Select Island",
	Description = "",
	Options = Location,
	Callback = function(island)
		_G.Island = island
	end,
})

GoIsland = tbl.Travel:AddToggle({
	Name = "Auto Teleport",
	Description = "",
	Default = false,
	Callback = function(teleport)
		_G.Teleport = teleport

		if teleport then
			for _, child in pairs(workspace._WorldOrigin.Locations:GetChildren()) do
				if child.Name == _G.Island then
					while true do
						wait()
						_tp(child.CFrame * CFrame.new(0, 30, 0))
						local teleport2 = _G.Teleport
						local flag2 = not teleport2

						if teleport2 then
							if Root.CFrame == child.CFrame then
								break
							end
						elseif flag2 then
							break
						end
					end
				end
			end
		end
	end,
})

tbl.Travel:AddSection("Portal")
Location_Portal = { "Sky", "UnderWater" }

PortalTP = tbl.Travel:AddDropdown({
	Name = "Select Portal",
	Options = Location_Portal,
	Callback = function(islandPt)
		_G.Island_PT = islandPt
	end,
})

tbl.Travel:AddButton({
	Name = "Teleport Portal",
	Description = "",
	Callback = function()
		if _G.Island_PT == "Sky" then
			replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(-7894, 5547, -380))
			return
		end

		if _G.Island_PT ~= "UnderWater" then
			if _G.Island_PT == "SwanRoom" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2285, 15, 905))
			elseif _G.Island_PT == "Cursed Ship" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923, 126, 32852))
			elseif _G.Island_PT == "Castle On The Sea" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance",
					Vector3.new(-5097.93164, 316.447021, -3142.66602, -0.405007899, -4.31682743e-08, 0.914313197,
					-1.90943332e-08, 1, 3.8755779e-08, -0.914313197, -1.76180437e-09, -0.405007899))
			elseif _G.Island_PT == "Mansion Cafe" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance",
					Vector3.new(-12471.17, 374.94025, -7551.6777))
			elseif _G.Island_PT == "Hydra Teleport" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance",
					Vector3.new(5643.4526, 1013.0858, -340.51025))
			elseif _G.Island_PT == "Canvendish Room" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance",
					Vector3.new(5314.5464, 22.56222, -127.06755))
			elseif _G.Island_PT == "Temple of Time" then
				replicated.Remotes.CommF_:InvokeServer("requestEntrance",
					Vector3.new(28310.0234, 14895.1123, 109.456741, -0.469690144, -2.85620132e-08, -0.882831335,
					-3.23509219e-08, 1, -1.51411736e-08, 0.882831335, 2.14487486e-08, -0.469690144))
			end

			return
		end

		replicated.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163, 11, 1819))
	end,
})

tbl.Travel:AddSection("NPC")

for _, child in pairs(replicated.NPCs:GetChildren()) do
	table.insert(NPCList, child.Name)
end

NPCsPos = tbl.Travel:AddDropdown({
	Name = "Select NPC",
	Options = NPCList,
	Callback = function(arg)
		NPClist = arg
	end,
})

GoNPCs = tbl.Travel:AddToggle({
	Name = "Tween to NPC",
	Description = "",
	Default = false,
	Callback = function(tpNpc)
		_G.TPNpc = tpNpc
	end,
})

tbl.Shop:AddSection("Shop")

tbl.Shop:AddButton({
	Name = "Buy Buso",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Geppo",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Soru",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Ken",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("KenTalk", "Buy")
	end,
})

tbl.Shop:AddSection("Fighting Style")

tbl.Shop:AddButton({
	Name = "Buy Black Leg",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyBlackLeg")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Electro",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectro")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Fishman Karate",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy DragonClaw",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Superhuman",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySuperhuman")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Death Step",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDeathStep")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Sharkman Karate",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy ElectricClaw",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyElectricClaw")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy DragonTalon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyDragonTalon")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Godhuman",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyGodhuman")
	end,
})

local function callback29()
	replicated.Remotes.CommF_:InvokeServer("BuySanguineArt")
end

tbl.Shop:AddButton({ Name = "Buy SanguineArt", Description = "", Callback = callback29 })
tbl.Shop:AddSection("Accessories")

tbl.Shop:AddButton({
	Name = "Buy Tomoe Ring",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Black Cape",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Swordsman Hat",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Bizarre Rifle",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 1)
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Ghoul Mask",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", 2)
	end,
})

tbl.Shop:AddSection("Weapon")

tbl.Shop:AddButton({
	Name = "Buy Cutlass",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cutlass")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Katana")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Iron Mace",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Iron Mace")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Duel Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Duel Katana")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Triple Katana",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Triple Katana")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Pipe",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Pipe")
	end,
})

local function callback30()
	replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual-Headed Blade")
end

tbl.Shop:AddButton({ Name = "Buy Dual-Headed Blade", Description = "", Callback = callback30 })

tbl.Shop:AddButton({
	Name = "Buy Bisento",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Bisento")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Soul Cane",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Soul Cane")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Slingshot",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Slingshot")
	end,
})

local function callback31()
	replicated.Remotes.CommF_:InvokeServer("BuyItem", "Musket")
end

tbl.Shop:AddButton({ Name = "Buy Musket", Description = "", Callback = callback31 })

tbl.Shop:AddButton({
	Name = "Buy Dual Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Flintlock")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Refined Flintlock",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Refined Flintlock")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Cannon",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BuyItem", "Cannon")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Kabucha",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
	end,
})

tbl.Shop:AddSection("Fragment")

tbl.Shop:AddButton({
	Name = "Buy Refund Stats",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Reroll Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Ghoul Race",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("Ectoplasm", " Change", 4)
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Cyborg Race (2.5k)",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("CyborgTrainer", " Buy")
	end,
})

tbl.Shop:AddButton({
	Name = "Buy Draco Race",
	Callback = function()
		_tp(CFrame.new(5814.42724609375, 1208.3267822265625, 884.57855224609375))
		local character = player.Character or player.CharacterAdded:Wait()

		repeat
			wait()
		until (character.HumanoidRootPart.Position
			- Vector3.new(5814.4272, 1208.3268, 884.57855)).Magnitude < 1

		local tbl3 = {
			{ NPC = "Dragon Wizard", Command = "DragonRace" }
		}
		game:GetService("ReplicatedStorage").Modules.Net:FindFirstChild(
			"RF/InteractDragonQuest"):InvokeServer(unpack(tbl3))
	end,
})

tbl.Misc:AddSection("Server")

tbl.Misc:AddButton({
	Name = "Redeem All Codes",
	Description = "",
	Callback = function()
		local tbl3 = {
			"LIGHTNINGABUSE",
			"1LOSTADMIN",
			"ADMINFIGHT",
			"GIFTING_HOURS",
			"NOMOREHACK",
			"BANEXPLOIT",
			"WildDares",
			"BossBuild",
			"GetPranked",
			"EARN_FRUITS",
			"SUB2GAMERROBOT_RESET1",
			"KITT_RESET",
			"Bignews",
			"CHANDLER",
			"Fudd10",
			"fudd10_v2",
			"Sub2UncleKizaru",
			"FIGHT4FRUIT",
			"kittgaming",
			"TRIPLEABUSE",
			"Sub2CaptainMaui",
			"Sub2Fer999",
			"Enyu_is_Pro",
			"Magicbus",
			"JCWK",
			"Starcodeheo",
			"Bluxxy",
			"SUB2GAMERROBOT_EXP1",
			"Sub2NoobMaster123",
			"Sub2Daigrock",
			"Axiore",
			"TantaiGaming",
			"StrawHatMaine",
			"Sub2OfficialNoobie",
			"TheGreatAce",
			"JULYUPDATE_RESET",
			"ADMINHACKED",
			"SEATROLLING",
			"24NOADMIN",
			"ADMIN_TROLL",
			"NEWTROLL",
			"SECRET_ADMIN",
			"staffbattle",
			"NOEXPLOIT",
			"NOOB2ADMIN",
			"CODESLIDE",
			"fruitconcepts",
			"krazydares",
		}

		local redeem = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):FindFirstChild("Redeem")
		if not redeem then
			return
		end

		for _, item in ipairs(tbl3) do
			task.wait(0)

			local function fn5()
				if redeem.InvokeServer then
					redeem:InvokeServer(item)
					return
				end
				redeem:FireServer(item)
			end

			pcall(fn5)
		end
	end,
})

tbl.Misc:AddButton({
	Name = "Rejoin Server",
	Description = "",
	Callback = function()
		game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
	end,
})

tbl.Misc:AddButton({
	Name = "Hop Server",
	Description = "",
	Callback = function()
		task.spawn(function()
			local HttpService = game:GetService("HttpService")
			local TeleportService = game:GetService("TeleportService")
			local placeId = game.PlaceId
			local Players = game:GetService("Players")

			local ok, result = pcall(function()
				local response = game:HttpGet("https://games.roblox.com/v1/games/" .. placeId
					.. "/servers/Public?sortOrder=Asc&limit=100")
				return HttpService:JSONDecode(response).data
			end)

			if ok and result then
				local id = nil

				for _, value in pairs(result) do
					if value.playing < value.maxPlayers then
						id = value.id
					end
				end

				if id then
					pcall(function()
						TeleportService:TeleportToPlaceInstance(placeId, id, Players.LocalPlayer)
					end)
				end
			end
		end)
	end,
})

tbl.Misc:AddButton({
	Name = "Hop to Lowest Players",
	Description = "",
	Callback = function()
		game:GetService("HttpService")
		local TeleportService = game:GetService("TeleportService")
		local placeId = game.PlaceId
		local nextPageCursor = nil
		local v3

		repeat
			local v4 = ListServers(nextPageCursor)
			v3 = v4.data[1]
			nextPageCursor = v4.nextPageCursor
		until v3

		TeleportService:TeleportToPlaceInstance(placeId, v3.id, plr)
	end,
})

tbl.Misc:AddButton({
	Name = "Hop to Lowest Pings Server",
	Description = "",
	Callback = function()
		game:GetService("HttpService")
		local TeleportService = game:GetService("TeleportService")
		local Stats = game:GetService("Stats")
		local placeId = game.PlaceId
		local v3 = fetchServersData(placeId, 100)

		if v3 then
			local v4 = v3[1]

			for _, value in pairs(v3) do
				if value.ping < v4.ping and value.playing < value.maxPlayers then
					v4 = value
				end
			end

			task.wait(0.5)
			if not (tonumber(Stats.Network.ServerStatsItem["Data Ping"]:GetValueString():match("(%d+)"))
				>= 100) then
				return
			end
			TeleportService:TeleportToPlaceInstance(placeId, v4.id)
		end
	end,
})

tbl.Misc:AddTextBox({
	Name = "Input Job Id",
	Placeholder = "Job ID",
	ClearOnFocus = true,
	Callback = function(job)
		getgenv().Job = job
	end,
})

tbl.Misc:AddButton({
	Name = "Teleport Job ID",
	Callback = function()
		if getgenv().Job and getgenv().Job ~= "" then
			game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, getgenv().Job,
				game.Players.LocalPlayer)
			return
		end
	end,
})

local function callback32()
	setclipboard(tostring(game.JobId))
end

tbl.Misc:AddButton({ Name = "Copy Job ID", Description = "", Callback = callback32 })
tbl.Misc:AddSection("GUI")

tbl.Misc:AddButton({
	Name = "Open Awakenings Expert",
	Description = "",
	Callback = function()
		plr.PlayerGui.Main.AwakeningToggler.Visible = true
	end,
})

tbl.Misc:AddButton({
	Name = "Open Title Selection",
	Description = "",
	Callback = function()
		replicated.Remotes.CommF_:InvokeServer("getTitles", true)
		plr.PlayerGui.Main.Titles.Visible = true
	end,
})

DisbleChat = tbl.Misc:AddToggle({
	Name = "Disable Chat GUI",
	Description = "",
	Default = false,
	Callback = function(rechat)
		_G.Rechat = rechat

		if _G.Rechat ~= true then
			if _G.chat == false then
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
			end

			return
		end

		game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
	end,
})

DisbleLeaderB = tbl.Misc:AddToggle({
	Name = "Disable Leader Board GUI",
	Description = "",
	Default = false,
	Callback = function(arg)
		ReLeader = arg

		if ReLeader ~= true then
			if ReLeader == false then
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
			end

			return
		end

		game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
	end,
})

tbl.Misc:AddSection("Boost FPS")

rtxM = tbl.Misc:AddToggle({
	Name = "Turn on RTX Mode",
	Description = "",
	Default = false,
	Callback = function(rtxMode)
		_G.RTXMode = rtxMode
		local lighting = game.Lighting
		local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", lighting)
		local colorCorrectionEffect2 = Instance.new("ColorCorrectionEffect", lighting)
		OldAmbient = lighting.Ambient
		OldBrightness = lighting.Brightness
		OldColorShift_Top = lighting.ColorShift_Top
		OldBrightnessc = colorCorrectionEffect.Brightness
		local contrast = colorCorrectionEffect.Contrast
		OldContrastc = contrast
		OldTintColorc = colorCorrectionEffect.TintColor
		OldTintColore = colorCorrectionEffect2.TintColor

		if _G.RTXMode then
			while _G.RTXMode do
				wait()
				lighting.Ambient = Color3.fromRGB(33, 33, 33)
				lighting.Brightness = 0.3
				colorCorrectionEffect.Brightness = 0.176
				colorCorrectionEffect.Contrast = 0.39
				colorCorrectionEffect.TintColor = Color3.fromRGB(217, 145, 57)
				game.Lighting.FogEnd = 999

				if not plr.Character.HumanoidRootPart:FindFirstChild("PointLight") then
					local pointLight = Instance.new("PointLight")
					pointLight.Parent = plr.Character.HumanoidRootPart
					pointLight.Range = 15
					pointLight.Color = Color3.fromRGB(217, 145, 57)
				end

				if _G.RTXMode then
					continue
				end
				lighting.Ambient = OldAmbient
				lighting.Brightness = OldBrightness
				lighting.ColorShift_Top = OldColorShift_Top
				colorCorrectionEffect.Contrast = OldContrastc
				colorCorrectionEffect.Brightness = OldBrightnessc
				colorCorrectionEffect.TintColor = OldTintColorc
				colorCorrectionEffect2.TintColor = OldTintColore
				game.Lighting.FogEnd = 2500
				plr.Character.HumanoidRootPart:FindFirstChild("PointLight"):Destroy()
			end
		end
	end,
})

tbl.Misc:AddButton({
	Name = "Turn on Fast Mode",
	Description = "",
	Callback = function()
		local v3 = next
		local descendants, v4 = workspace:GetDescendants()

		for _, value in v3, descendants, v4 do
			if table.find(Past, value.ClassName) then
				value.Material = "Plastic"
			end
		end
	end,
})

tbl.Misc:AddButton({
	Name = "Turn on Low CPU",
	Description = "",
	Callback = function()
		LowCpu()
	end,
})

tbl.Misc:AddButton({
	Name = "Remove Sky Fog",
	Description = "",
	Callback = function()
		if Lighting:FindFirstChild("LightingLayers") then
			Lighting.LightingLayers:Destroy()
		end

		if Lighting:FindFirstChild("SeaTerrorCC") then
			Lighting.SeaTerrorCC:Destroy()
		end

		if Lighting:FindFirstChild("FantasySky") then
			Lighting.FantasySky:Destroy()
		end
	end,
})

tbl.Misc:AddSection("Other")

tbl.Misc:AddButton({
	Name = "Rain Fruits (Client)",
	Description = "",
	Callback = function()
		for _, child in pairs(game:GetObjects("rbxassetid://14759368201")[1]:GetChildren()) do
			child.Parent = game.Workspace.Map
			local random = math.random
			child:MoveTo(plr.Character.PrimaryPart.Position
				+ Vector3.new(math.random(-50, 50), 100, random(-50, 50)))

			if child.Fruit:FindFirstChild("AnimationController") then
				child.Fruit:FindFirstChild("AnimationController"):LoadAnimation(
					child.Fruit:FindFirstChild("Idle")):Play()
			end

			local function fn5(hit)
				if hit.Parent ~= plr.Character then
					return
				end
				child.Parent = plr.Backpack
				plr.Character.Humanoid:EquipTool(child)
			end

			child.Handle.Touched:Connect(fn5)
		end
	end,
})

briggt1 = tbl.Misc:AddToggle({
	Name = "Turn on Full Bright",
	Description = "",
	Default = false,
	Callback = function(arg)
		bright = arg

		if arg ~= true then
			Lighting.Ambient = Color3.new(0, 0, 0)
			Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
			Lighting.ColorShift_Top = Color3.new(0, 0, 0)
			return
		end

		Lighting.Ambient = Color3.new(1, 1, 1)
		Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
		Lighting.ColorShift_Top = Color3.new(1, 1, 1)
	end,
})

tbl.Misc:AddButton({
	Name = "Turn on increase Boats",
	Description = "",
	Callback = function()
		for _, descendant in pairs(workspace.Boats:GetDescendants()) do
			if table.find(ListSeaBoat, descendant.Name) and tostring(descendant.Owner.Value)
				== tostring(plr.Name) then
				descendant.VehicleSeat.MaxSpeed = 350
				descendant.VehicleSeat.Torque = 0.2
				descendant.VehicleSeat.TurnSpeed = 5
				descendant.VehicleSeat.HeadsUpDisplay = true
			end
		end
	end,
})

tbl.Misc:AddButton({
	Name = "Set Pirate Team",
	Description = "",
	Callback = function()
		Pirates()
	end,
})

tbl.Misc:AddButton({
	Name = "Set Marine Team",
	Description = "",
	Callback = function()
		Marines()
	end,
})

UnPortal = tbl.Misc:AddToggle({
	Name = "Unlock All Portals",
	Description = "",
	Default = false,
	Callback = function(portalUnLock)
		_G.PortalUnLock = portalUnLock
	end,
})

HakiSt = { "State 0", "State 1", "State 2", "State 3", "State 4", "State 5" }

HakiStat = tbl.Misc:AddDropdown({
	Name = "Select Haki States",
	Options = HakiSt,
	Callback = function(selectStateHaki)
		_G.SelectStateHaki = selectStateHaki
	end,
})

tbl.Misc:AddButton({
	Name = "ChangeBusoStage",
	Description = "",
	Callback = function()
		if _G.SelectStateHaki ~= "State 0" then
			if _G.SelectStateHaki == "State 1" then
				replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 1)
			elseif _G.SelectStateHaki == "State 2" then
				replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 2)
			elseif _G.SelectStateHaki == "State 3" then
				replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 3)
			elseif _G.SelectStateHaki == "State 4" then
				replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 4)
			elseif _G.SelectStateHaki == "State 5" then
				replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 5)
			end

			return
		end

		replicated.Remotes.CommF_:InvokeServer("ChangeBusoStage", 0)
	end,
})

DayN = tbl.Misc:AddDropdown({
	Name = "Select Time",
	Description = "",
	Options = { "Day", "Night" },
	Default = "Day",
	Callback = function(selectDN)
		_G.SelectDN = selectDN
	end,
})

dayornight = tbl.Misc:AddToggle({
	Name = "Turn on Time",
	Description = "",
	Default = false,
	Callback = function(daylightN)
		_G.daylightN = daylightN
	end,
})

local function callback33(walkWaterPart)
	_G.WalkWater_Part = walkWaterPart
	if _G.WalkWater_Part then
		game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 112, 1000)
		return
	end
	game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 80, 1000)
end

walkWater = tbl.Misc:AddToggle({
	Name = "Turn on Walk on Water",
	Description = "",
	Default = true,
	Callback = callback33
})

iceWalk = tbl.Misc:AddToggle({
	Name = "Turn on Ice Walk",
	Description = "",
	Default = false,
	Callback = function(walkWater_)
		_G.WalkWater = walkWater_
	end,
})

