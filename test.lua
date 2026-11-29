local script = game:GetService("Players").LocalPlayer:WaitForChild("HpClient")
local v1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("GuiService")
local v_u_3 = game:GetService("Lighting")
local v_u_4 = game:GetService("Players")
local v_u_5 = game:GetService("ReplicatedStorage")
local v_u_6 = game:GetService("RunService")
local v_u_7 = game:GetService("TweenService")
local v8 = require(v_u_5:WaitForChild("SkalaDunia"))
local v9 = game:GetService("UserInputService")
local v_u_10 = require(v_u_5:WaitForChild("HpData"))
local v_u_11 = require(v_u_5:WaitForChild("Bahasa"))
local v_u_12 = require(v_u_5:WaitForChild("PetaData"))
local v_u_13 = require(v_u_5:WaitForChild("SkalaHud"))
local v_u_14 = require(v_u_5:WaitForChild("Rilis"))
local v_u_15 = v_u_4.LocalPlayer
local v_u_16 = v_u_15:WaitForChild("PlayerGui")
local v_u_17 = v_u_5:WaitForChild("Remotes"):WaitForChild("Hp")
local v_u_18 = v_u_10.WARNA
local v19 = v_u_4.LocalPlayer:GetAttribute("HpVpUji")
local v_u_20 = (typeof(v19) == "Vector2" and v19 and v19 or workspace.CurrentCamera.ViewportSize).Y < 600 and 720 or 844
local v21 = Instance.new("ScreenGui")
v21.Name = "HpGui"
v21.ResetOnSpawn = false
v21.IgnoreGuiInset = true
v21.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v21.DisplayOrder = 20
v21.Parent = v_u_16
local v_u_22 = Instance.new("Frame")
v_u_22.Name = "Tirai"
v_u_22.Size = UDim2.fromScale(1, 1)
v_u_22.BackgroundColor3 = Color3.new(0, 0, 0)
v_u_22.BackgroundTransparency = 1
v_u_22.BorderSizePixel = 0
v_u_22.Visible = false
v_u_22.Parent = v21
local v_u_23 = Instance.new("Frame")
v_u_23.Name = "HP"
v_u_23.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_23.Position = UDim2.fromScale(0.5, 1.3)
v_u_23.BackgroundTransparency = 1
v_u_23.Visible = false
v_u_23.Parent = v21
local v_u_24 = Instance.new("UIScale", v_u_23)
local v_u_25 = Instance.new("Frame")
v_u_25.Name = "Layar"
v_u_25.Position = UDim2.fromOffset(10, 10)
v_u_25.BackgroundTransparency = 1
v_u_25.ClipsDescendants = true
v_u_25.Active = true
v_u_25.Parent = v_u_23
local v_u_26 = Instance.new("ImageLabel")
v_u_26.Name = "Wallpaper"
v_u_26.Size = UDim2.fromScale(1, 1)
v_u_26.Image = v_u_10.BATA
v_u_26.ScaleType = Enum.ScaleType.Tile
v_u_26.TileSize = UDim2.fromOffset(128, 128)
v_u_26.BackgroundColor3 = v_u_18.Ground
v_u_26.BorderSizePixel = 0
v_u_26.Parent = v_u_25
Instance.new("UICorner", v_u_26).CornerRadius = UDim.new(0, 34)
local function v34(p27, p28, p29, p30, p31, p32) -- name: deko
	-- upvalues: (copy) v_u_10, (copy) v_u_25
	local v33 = v_u_10.sprite(p27, v_u_25, nil, p30, p31)
	v33.AnchorPoint = Vector2.new(0.5, 0.5)
	v33.Position = UDim2.new(p28, 0, p29, 0)
	v33.ImageTransparency = p32
	return v33
end
v34("Semprot", 0.82, 0.3, 230, 184, 0.45)
local v_u_35 = v34("TagA", 0.55, 0.62, 300, 111, 0.8)
v34("TagB", 0.42, 0.9, 300, 111, 0.8)
v34("Retak", 0.78, 0.89, 150, 150, 0.35).ZIndex = 5
local v36 = v_u_10.iris(v_u_10.sprite("RangkaHP", v_u_23), "RangkaHP")
v36.Size = UDim2.fromScale(1, 1)
v36.ZIndex = 10
local v37 = v_u_10.sprite("LubangKamera", v_u_23, nil, 18, 18)
v37.AnchorPoint = Vector2.new(0.5, 0)
v37.Position = UDim2.new(0.5, 0, 0, 19)
v37.ZIndex = 11
local v_u_38 = Instance.new("Frame")
v_u_38.Name = "Home"
v_u_38.Size = UDim2.fromScale(1, 1)
v_u_38.BackgroundTransparency = 1
v_u_38.ZIndex = 2
v_u_38.Parent = v_u_25
local v_u_39 = v_u_10.teks(v_u_38, "00:00", "Label", 22, v_u_18.Paper, "JamKecil")
v_u_39.Position = UDim2.fromOffset(28, 10)
v_u_39.Size = UDim2.fromOffset(80, 28)
v_u_39.TextXAlignment = Enum.TextXAlignment.Left
local v40 = v_u_10.teks(v_u_38, "Pos Ronda", "Coret", 20, v_u_18.Accent2, "Operator")
v40.AnchorPoint = Vector2.new(1, 0)
v40.Position = UDim2.new(1, -28, 0, 10)
v40.Size = UDim2.fromOffset(120, 28)
v40.TextXAlignment = Enum.TextXAlignment.Right
v40:SetAttribute("TanpaTerjemah", true)
local v_u_41 = v_u_10.teks(v_u_38, "00:00", "Judul", 118, v_u_18.Paper, "JamBesar")
v_u_41.AnchorPoint = Vector2.new(0.5, 0)
v_u_41.Position = UDim2.new(0.5, 0, 0, 44)
v_u_41.Size = UDim2.fromOffset(340, 120)
local v42 = v_u_10.iris(v_u_10.sprite("PitaOranye", v_u_38), "PitaOranye")
v42.AnchorPoint = Vector2.new(0.5, 0.5)
v42.Position = UDim2.new(0.5, 0, 0, 196)
v42.Size = UDim2.fromOffset(330, 56)
v42.Rotation = -2
local v_u_43 = v_u_10.teks(v42, "", "Label", 22, v_u_18.Paper, "Teks")
v_u_43.Position = UDim2.fromOffset(24, 4)
v_u_43.Size = UDim2.new(1, -48, 1, -12)
v_u_43.TextWrapped = false
v_u_43:SetAttribute("TanpaTerjemah", true)
local v_u_44 = v_u_10.iris(v_u_10.sprite("KartuKertas", v_u_38), "KartuKertas")
v_u_44.AnchorPoint = Vector2.new(0.5, 0)
v_u_44.Position = UDim2.new(0.5, 0, 0, 236)
v_u_44.Size = UDim2.fromOffset(332, 108)
v_u_44.Rotation = 1
local v_u_45 = v_u_10.teks(v_u_44, "Bang Jali", "Coret", 24, v_u_18.Accent, "Nama")
v_u_45.Position = UDim2.fromOffset(22, 12)
v_u_45.Size = UDim2.new(1, -44, 0, 28)
v_u_45.TextXAlignment = Enum.TextXAlignment.Left
local v_u_46 = v_u_10.teks(v_u_44, "HP ini buat kamu. Pencet P atau tombol HP kapan aja, ya!", "Isi", 21, v_u_18.Ink, "Isi")
v_u_46.Position = UDim2.fromOffset(22, 42)
v_u_46.Size = UDim2.new(1, -44, 1, -56)
v_u_46.TextWrapped = true
v_u_46.TextXAlignment = Enum.TextXAlignment.Left
v_u_46.TextYAlignment = Enum.TextYAlignment.Top
local v_u_47 = v_u_10.teks(v_u_38, "SALDO", "Label", 22, v_u_18.Accent2, "SaldoLabel")
v_u_47.Position = UDim2.fromOffset(28, 360)
v_u_47.Size = UDim2.fromOffset(200, 24)
v_u_47.TextXAlignment = Enum.TextXAlignment.Left
local v_u_48 = v_u_10.teks(v_u_38, "Rp 0", "Judul", 58, v_u_18.Paper, "Saldo")
v_u_48.Position = UDim2.fromOffset(28, 382)
v_u_48.Size = UDim2.new(1, -56, 0, 64)
v_u_48.TextXAlignment = Enum.TextXAlignment.Left
v_u_48.TextScaled = true
Instance.new("UITextSizeConstraint", v_u_48).MaxTextSize = 58
local v49 = Instance.new("Frame")
v49.Name = "Grid"
v49.AnchorPoint = Vector2.new(0, 1)
v49.Position = UDim2.new(0, 0, 1, -58)
v49.Size = UDim2.new(1, 0, 0, 236)
v49.BackgroundTransparency = 1
v49.Parent = v_u_38
local v_u_50 = nil
local v_u_51 = {}
local function v55(p52) -- name: acakTetap
	local v53 = 0
	for v54 = 1, #p52 do
		v53 = (v53 * 31 + p52:byte(v54)) % 1000003
	end
	return Random.new(v53):NextNumber(-9, 9)
end
local v_u_56 = false
for v57, v_u_58 in ipairs(v_u_10.APP) do
	local v59 = (v57 - 1) % 4
	local v60 = (v57 - 1) // 4
	local v61 = Instance.new("Frame")
	v61.Name = v_u_58.id
	v61.BackgroundTransparency = 1
	v61.Size = UDim2.new(0.25, 0, 0, 118)
	v61.Position = UDim2.new(v59 * 0.25, 0, 0, v60 * 118)
	v61.Parent = v49
	local v_u_62 = v_u_10.sprite("App" .. v_u_58.id, v61, "ImageButton", 78, 78)
	v_u_62.AnchorPoint = Vector2.new(0.5, 0)
	v_u_62.Position = UDim2.new(0.5, 0, 0, 4)
	local v_u_63 = v55(v_u_58.id)
	v_u_62.Rotation = v_u_63
	v_u_62.Selectable = true
	local v_u_64 = Instance.new("UIScale", v_u_62)
	local v65 = v_u_10.teks(v61, v_u_58.label, "Label", 21, v_u_18.Paper, "Label")
	v65.AnchorPoint = Vector2.new(0.5, 0)
	v65.Position = UDim2.new(0.5, 0, 0, 86)
	v65.Size = UDim2.new(1, 0, 0, 24)
	v65.TextStrokeColor3 = v_u_18.Ink
	v65.TextStrokeTransparency = 0.4
	local v66 = v_u_10.sprite("Badge", v_u_62, nil, 30, 30)
	v66.Name = "Badge"
	v66.AnchorPoint = Vector2.new(0.5, 0.5)
	v66.Position = UDim2.new(1, -8, 0, 8)
	v66.Visible = false
	v_u_10.teks(v66, "1", "Label", 18, Color3.new(1, 1, 1), "Angka").Size = UDim2.fromScale(1, 1)
	local function v_u_69(p67) -- name: fokus
		-- upvalues: (copy) v_u_62, (copy) v_u_63, (copy) v_u_7, (copy) v_u_64
		local v68 = {
			["Rotation"] = p67 and 0 or v_u_63
		}
		v_u_7:Create(v_u_62, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v68):Play()
		v_u_7:Create(v_u_64, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Scale"] = p67 and 1.08 or 1
		}):Play()
	end
	v_u_62.MouseEnter:Connect(function()
		-- upvalues: (copy) v_u_69
		v_u_69(true)
	end)
	v_u_62.MouseLeave:Connect(function()
		-- upvalues: (copy) v_u_69
		v_u_69(false)
	end)
	v_u_62.SelectionGained:Connect(function()
		-- upvalues: (copy) v_u_69
		v_u_69(true)
	end)
	v_u_62.SelectionLost:Connect(function()
		-- upvalues: (copy) v_u_69
		v_u_69(false)
	end)
	v_u_62.Activated:Connect(function()
		-- upvalues: (ref) v_u_56, (copy) v_u_64, (copy) v_u_7, (ref) v_u_50, (copy) v_u_58, (copy) v_u_62
		if not v_u_56 then
			local v70 = v_u_7:Create(v_u_64, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["Scale"] = 0.94
			})
			v70:Play()
			v70.Completed:Once(function()
				-- upvalues: (ref) v_u_64, (ref) v_u_7
				v_u_7:Create(v_u_64, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["Scale"] = 1.08
				}):Play()
			end)
			v_u_50(v_u_58.id, v_u_62)
		end
	end)
	v_u_51[v_u_58.id] = {
		["b"] = v_u_62,
		["rot"] = v_u_63,
		["badge"] = v66
	}
end
local v_u_71 = v_u_10.sprite("GarisHome", v_u_25, "ImageButton", 120, 12)
v_u_71.AnchorPoint = Vector2.new(0.5, 1)
v_u_71.Position = UDim2.new(0.5, 0, 1, -14)
v_u_71.ZIndex = 6
local v72 = Instance.new("TextButton")
v72.Name = "Sentuh"
v72.Text = ""
v72.BackgroundTransparency = 1
v72.AnchorPoint = Vector2.new(0.5, 0.5)
v72.Position = UDim2.fromScale(0.5, 0.5)
v72.Size = UDim2.fromOffset(180, 44)
v72.Parent = v_u_71
local v_u_73 = Instance.new("Frame")
v_u_73.Name = "Halaman"
v_u_73.BackgroundTransparency = 1
v_u_73.Size = UDim2.fromScale(1, 1)
v_u_73.Parent = v_u_38
local v74 = {}
for v75 = 1, 3 do
	local v76 = Instance.new("Frame")
	v76.Name = "Hal" .. v75
	v76.BackgroundTransparency = 1
	v76.Position = UDim2.fromScale(v75 - 1, 0)
	v76.Size = UDim2.fromScale(1, 1)
	v76.Parent = v_u_73
	v74[v75] = v76
end
for _, v77 in ipairs({
	v_u_41,
	v42,
	v_u_44,
	v_u_47,
	v_u_48,
	v49
}) do
	v77.Parent = v74[1]
end
local v78 = Instance.new("Frame")
v78.Name = "Grid"
v78.BackgroundTransparency = 1
v78.Position = UDim2.fromOffset(0, 56)
v78.Size = UDim2.new(1, 0, 0, 236)
v78.Parent = v74[3]
local v_u_79 = {
	{},
	{},
	{}
}
for _, v80 in ipairs(v_u_10.APP) do
	local v81 = v_u_79[1]
	local v82 = v_u_51[v80.id].b
	table.insert(v81, v82)
end
for v83, v_u_84 in ipairs(v_u_10.APP_HAL3) do
	local v_u_85 = Instance.new("Frame")
	v_u_85.Name = v_u_84.id
	v_u_85.BackgroundTransparency = 1
	v_u_85.Size = UDim2.new(0.25, 0, 0, 118)
	v_u_85.Position = UDim2.new((v83 - 1) % 4 * 0.25, 0, 0, (v83 - 1) // 4 * 118)
	v_u_85.Parent = v78
	local v_u_86 = Instance.new("ImageButton")
	v_u_86.Name = "App" .. v_u_84.id
	v_u_86.BackgroundTransparency = 1
	v_u_86.Image = v_u_84.gambar
	local v87 = 78 / (v_u_84.isi or 1)
	v_u_86.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_86.Position = UDim2.new(0.5, 0, 0, 43)
	v_u_86.Size = UDim2.fromOffset(v87, v87)
	v_u_86.Rotation = 0
	v_u_86.Parent = v_u_85
	local v_u_88 = Instance.new("UIScale", v_u_86)
	local v89 = v_u_10.teks(v_u_85, v_u_84.label, "Label", 21, v_u_18.Paper, "Label")
	v89.AnchorPoint = Vector2.new(0.5, 0)
	v89.Position = UDim2.new(0.5, 0, 0, 86)
	v89.Size = UDim2.new(1, 0, 0, 24)
	v89.TextStrokeColor3 = v_u_18.Ink
	v89.TextStrokeTransparency = 0.4
	v89:SetAttribute("TanpaTerjemah", true)
	if #v_u_84.label > 8 then
		v89.TextWrapped = false
		v89.TextScaled = true
		Instance.new("UITextSizeConstraint", v89).MaxTextSize = 21
	end
	if v_u_84.rilis then
		local function v90() -- name: segarRilis
			-- upvalues: (copy) v_u_85, (copy) v_u_14, (copy) v_u_84
			v_u_85.Visible = v_u_14.terbuka(v_u_84.rilis)
		end
		v_u_85.Visible = v_u_14.terbuka(v_u_84.rilis)
		v_u_14.nanti(v_u_84.rilis, v90)
		v_u_5:GetAttributeChangedSignal("DevRilisTutup"):Connect(v90)
	end
	local function v_u_95(p91) -- name: fokus
		-- upvalues: (copy) v_u_86, (copy) v_u_7, (copy) v_u_88
		local v92 = v_u_86
		local v93 = {}
		local v94 = 0
		v93.Rotation = v94
		v_u_7:Create(v92, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v93):Play()
		v_u_7:Create(v_u_88, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Scale"] = p91 and 1.08 or 1
		}):Play()
	end
	v_u_86.MouseEnter:Connect(function()
		-- upvalues: (copy) v_u_95
		v_u_95(true)
	end)
	v_u_86.MouseLeave:Connect(function()
		-- upvalues: (copy) v_u_95
		v_u_95(false)
	end)
	v_u_86.SelectionGained:Connect(function()
		-- upvalues: (copy) v_u_95
		v_u_95(true)
	end)
	v_u_86.SelectionLost:Connect(function()
		-- upvalues: (copy) v_u_95
		v_u_95(false)
	end)
	v_u_86.Activated:Connect(function()
		-- upvalues: (ref) v_u_56, (copy) v_u_88, (copy) v_u_7, (ref) v_u_50, (copy) v_u_84, (copy) v_u_86
		if not v_u_56 then
			local v96 = v_u_7:Create(v_u_88, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["Scale"] = 0.94
			})
			v96:Play()
			v96.Completed:Once(function()
				-- upvalues: (ref) v_u_88, (ref) v_u_7
				v_u_7:Create(v_u_88, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["Scale"] = 1.08
				}):Play()
			end)
			v_u_50(v_u_84.id, v_u_86)
		end
	end)
	local v97 = v_u_10.sprite("Badge", v_u_86, nil, 30, 30)
	v97.Name = "Badge"
	v97.AnchorPoint = Vector2.new(0.5, 0.5)
	v97.Position = UDim2.new(1, -8, 0, 8)
	v97.Visible = false
	v_u_10.teks(v97, "1", "Label", 18, Color3.new(1, 1, 1), "Angka").Size = UDim2.fromScale(1, 1)
	v_u_51[v_u_84.id] = {
		["b"] = nil,
		["rot"] = 0,
		["badge"] = nil,
		["b"] = v_u_86,
		["badge"] = v97
	}
	local v98 = v_u_79[3]
	table.insert(v98, v_u_86)
end
local v99 = Instance.new("Frame")
v99.Name = "Titik"
v99.BackgroundTransparency = 1
v99.AnchorPoint = Vector2.new(0.5, 0.5)
v99.Position = UDim2.new(0.5, 0, 1, -50)
v99.Size = UDim2.fromOffset(120, 20)
v99.ZIndex = 4
v99.Parent = v_u_38
local v100 = Instance.new("UIListLayout", v99)
v100.FillDirection = Enum.FillDirection.Horizontal
v100.HorizontalAlignment = Enum.HorizontalAlignment.Center
v100.VerticalAlignment = Enum.VerticalAlignment.Center
v100.Padding = UDim.new(0, 8)
v100.SortOrder = Enum.SortOrder.LayoutOrder
local v_u_101 = nil
local v_u_102 = {}
local v_u_103 = 1
for v_u_104 = 1, 3 do
	local v105 = Instance.new("TextButton")
	v105.Name = "Titik" .. v_u_104
	v105.Text = ""
	v105.AutoButtonColor = false
	v105.LayoutOrder = v_u_104
	v105.BorderSizePixel = 0
	v105.BackgroundColor3 = v_u_18.Paper
	v105.Size = UDim2.fromOffset(10, 10)
	v105.Selectable = false
	v105.Parent = v99
	Instance.new("UICorner", v105).CornerRadius = UDim.new(1, 0)
	local v106 = Instance.new("UIStroke", v105)
	v106.Color = v_u_18.Ink
	v106.Thickness = 2
	v106.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v105.Activated:Connect(function()
		-- upvalues: (ref) v_u_101, (copy) v_u_104
		v_u_101(v_u_104)
	end)
	v_u_102[v_u_104] = v105
end
local function v_u_114() -- name: segarTitik
	-- upvalues: (copy) v_u_102, (ref) v_u_103, (copy) v_u_7, (copy) v_u_18, (copy) v_u_79
	for v107, v108 in ipairs(v_u_102) do
		local v109 = v107 == v_u_103
		local v110 = {
			["Size"] = UDim2.fromOffset(v109 and 26 or 10, 10),
			["BackgroundTransparency"] = v109 and 0 or 0.45
		}
		v_u_7:Create(v108, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v110):Play()
		v108.BackgroundColor3 = v109 and v_u_18.Accent2 or v_u_18.Paper
	end
	for v111, v112 in ipairs(v_u_79) do
		for _, v113 in ipairs(v112) do
			v113.Selectable = v111 == v_u_103
		end
	end
end
local function v_u_121(p115, p116)
	-- upvalues: (ref) v_u_103, (copy) v_u_73, (copy) v_u_7, (copy) v_u_114, (copy) v_u_2, (copy) v_u_38, (copy) v_u_79, (copy) v_u_71
	v_u_103 = math.clamp(p115, 1, 3)
	local v117 = UDim2.fromScale(-(v_u_103 - 1), 0)
	if p116 then
		v_u_73.Position = v117
	else
		local v118 = v_u_73
		local v119 = Enum.EasingStyle.Quint
		v_u_7:Create(v118, TweenInfo.new(0.28, v119 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Position"] = v117
		}):Play()
	end
	v_u_114()
	local v120 = v_u_2.SelectedObject
	if v120 and v120:IsDescendantOf(v_u_38) then
		v_u_2.SelectedObject = v_u_79[v_u_103][1] or v_u_71
	end
end
v_u_114()
local v_u_122 = nil
v9.InputBegan:Connect(function(p123)
	-- upvalues: (copy) v_u_23, (copy) v_u_38, (copy) v_u_25, (copy) v_u_24, (ref) v_u_122
	if p123.UserInputType == Enum.UserInputType.MouseButton1 or p123.UserInputType == Enum.UserInputType.Touch then
		local v124 = v_u_23.Visible and v_u_38.Visible
		if v124 then
			v124 = appAktif == nil
		end
		if v124 then
			local v125 = p123.Position
			local v126 = v_u_25.AbsolutePosition
			local v127 = v_u_25.AbsoluteSize
			if v125.X >= v126.X and (v125.X <= v126.X + v127.X and (v125.Y >= v126.Y and v125.Y <= v126.Y + v127.Y - 40 * v_u_24.Scale)) then
				v_u_122 = {
					["x0"] = v125.X,
					["t0"] = os.clock(),
					["input"] = p123
				}
			end
		else
			return
		end
	else
		return
	end
end)
v9.InputChanged:Connect(function(p128)
	-- upvalues: (ref) v_u_122, (ref) v_u_56, (copy) v_u_25, (ref) v_u_103, (copy) v_u_73
	if v_u_122 then
		if p128 == v_u_122.input or v_u_122.input.UserInputType ~= Enum.UserInputType.Touch and p128.UserInputType == Enum.UserInputType.MouseMovement then
			local v129 = p128.Position.X - v_u_122.x0
			if math.abs(v129) > 12 then
				v_u_56 = true
			end
			if v_u_56 then
				local v130 = v129 / v_u_25.AbsoluteSize.X
				if v_u_103 == 1 and v130 > 0 or v_u_103 == 3 and v130 < 0 then
					v130 = v130 * 0.3
				end
				v_u_73.Position = UDim2.fromScale(-(v_u_103 - 1) + v130, 0)
			end
		end
	else
		return
	end
end)
v9.InputEnded:Connect(function(p131)
	-- upvalues: (ref) v_u_122, (copy) v_u_25, (ref) v_u_56, (ref) v_u_121, (ref) v_u_103
	if v_u_122 then
		if p131.UserInputType == Enum.UserInputType.MouseButton1 or p131.UserInputType == Enum.UserInputType.Touch then
			local v132 = p131.Position.X - v_u_122.x0
			local v133 = math.abs(v132)
			local v134 = os.clock() - v_u_122.t0
			local v135 = v133 / math.max(0.05, v134) > v_u_25.AbsoluteSize.X * 1.5
			v_u_122 = nil
			if v_u_56 then
				if math.abs(v132) > v_u_25.AbsoluteSize.X * 0.18 or v135 and math.abs(v132) > 20 then
					v_u_121(v_u_103 + (v132 < 0 and 1 or -1))
				else
					v_u_121(v_u_103)
				end
				task.delay(0.05, function()
					-- upvalues: (ref) v_u_56
					v_u_56 = false
				end)
			end
		end
	else
		return
	end
end)
v1:BindAction("HpHalaman", function(_, p136, p137)
	-- upvalues: (copy) v_u_23, (copy) v_u_38, (ref) v_u_121, (ref) v_u_103
	if p136 == Enum.UserInputState.Begin then
		local v138 = v_u_23.Visible and v_u_38.Visible
		if v138 then
			v138 = appAktif == nil
		end
		if v138 then
			v_u_121(v_u_103 + (p137.KeyCode == Enum.KeyCode.ButtonR1 and 1 or -1))
			return Enum.ContextActionResult.Sink
		end
	end
	return Enum.ContextActionResult.Pass
end, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
local v_u_139 = v_u_10.iris(v_u_10.sprite("KartuGelap", v_u_25), "KartuGelap")
v_u_139.AnchorPoint = Vector2.new(0.5, 1)
v_u_139.Position = UDim2.new(0.5, 0, 0, -10)
v_u_139.Size = UDim2.fromOffset(330, 84)
v_u_139.ZIndex = 8
local v_u_140 = v_u_10.teks(v_u_139, "", "Isi", 21, v_u_18.Paper, "Teks")
v_u_140.Position = UDim2.fromOffset(22, 10)
v_u_140.Size = UDim2.new(1, -44, 1, -24)
v_u_140.TextWrapped = true
v_u_140.ZIndex = 9
local v_u_141 = 0
local function v_u_151(p142) -- name: toastHp
	-- upvalues: (ref) v_u_141, (copy) v_u_140, (copy) v_u_11, (copy) v_u_139, (copy) v_u_7
	v_u_141 = v_u_141 + 1
	local v_u_143 = v_u_141
	v_u_140.Text = v_u_11.t(p142)
	local v144 = v_u_139
	local v145 = {
		["Position"] = UDim2.new(0.5, 0, 0, 132)
	}
	local v146 = Enum.EasingStyle.Back
	v_u_7:Create(v144, TweenInfo.new(0.3, v146 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v145):Play()
	task.delay(3, function()
		-- upvalues: (copy) v_u_143, (ref) v_u_141, (ref) v_u_139, (ref) v_u_7
		if v_u_143 == v_u_141 then
			local v147 = v_u_139
			local v148 = {
				["Position"] = UDim2.new(0.5, 0, 0, -10)
			}
			local v149 = Enum.EasingStyle.Quad
			local v150 = Enum.EasingDirection.In
			v_u_7:Create(v147, TweenInfo.new(0.25, v149 or Enum.EasingStyle.Quad, v150 or Enum.EasingDirection.Out), v148):Play()
		end
	end)
end
v_u_3:GetPropertyChangedSignal("ClockTime"):Connect(function()
	-- upvalues: (copy) v_u_23, (copy) v_u_3, (copy) v_u_41, (copy) v_u_39
	if v_u_23.Visible then
		local v152 = v_u_3.ClockTime
		local v153 = math.floor(v152) % 24
		local v154 = v152 % 1 * 60
		local v155 = ("%02d:%02d"):format(v153, (math.floor(v154)))
		if v_u_41.Text ~= v155 then
			v_u_41.Text = v155
			v_u_39.Text = v155
		end
	end
end)
local function v_u_163() -- name: segarDaerah
	-- upvalues: (copy) v_u_15, (copy) v_u_12, (copy) v_u_43, (copy) v_u_11
	local v156 = v_u_15.Character
	if v156 then
		v156 = v_u_15.Character:FindFirstChild("HumanoidRootPart")
	end
	local v157 = v156 and v_u_12.tingkatDari(v156.Position) or (v_u_15:GetAttribute("DaerahSini") or 1)
	local v158 = v_u_12.DAERAH[v157]
	local v159 = v158 and v158.nama or ""
	if v157 == 0 then
		local v160 = v_u_12.PERUMAHAN.nama
		local v161 = v_u_43
		if v_u_11.kode() == "en" then
			v160 = v_u_11.en(v160) or v160
		end
		v161.Text = v160:upper()
	elseif v_u_11.kode() == "en" then
		v_u_43.Text = ("AREA %d \194\183 %s"):format(v157, (v_u_11.en(v159) or v159):upper())
	else
		v_u_43.Text = ("DAERAH %d \194\183 %s"):format(v157, v159:upper())
	end
	v_u_43.TextSize = 22
	while not v_u_43.TextFits and v_u_43.TextSize > 14 do
		local v162 = v_u_43
		v162.TextSize = v162.TextSize - 1
	end
end
v_u_11.berubah:Connect(v_u_163)
local v164 = v_u_15:WaitForChild("leaderstats"):WaitForChild("Uang")
local v_u_165 = Instance.new("NumberValue")
v_u_165.Value = v164.Value
local v_u_166 = {}
v_u_165.Changed:Connect(function(p167)
	-- upvalues: (copy) v_u_166
	for _, v168 in ipairs(v_u_166) do
		v168(p167)
	end
end)
table.insert(v_u_166, function(p169)
	-- upvalues: (copy) v_u_48, (copy) v_u_10
	v_u_48.Text = v_u_10.rupiah(p169)
end)
v164.Changed:Connect(function(p170)
	-- upvalues: (copy) v_u_165, (copy) v_u_7
	v_u_7:Create(v_u_165, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["Value"] = p170
	}):Play()
end)
v_u_48.Text = v_u_10.rupiah(v_u_165.Value)
local function v179() -- name: segarUkuran
	-- upvalues: (copy) v_u_4, (ref) v_u_20, (copy) v_u_23, (copy) v_u_25, (copy) v_u_24, (copy) v_u_44, (copy) v_u_47, (copy) v_u_48, (copy) v_u_35
	local v171 = v_u_4.LocalPlayer:GetAttribute("HpVpUji")
	local v172 = typeof(v171) == "Vector2" and v171 and v171 or workspace.CurrentCamera.ViewportSize
	local v173 = v_u_4.LocalPlayer:GetAttribute("HpVpUji")
	v_u_20 = (typeof(v173) == "Vector2" and v173 and v173 or workspace.CurrentCamera.ViewportSize).Y < 600 and 720 or 844
	v_u_23.Size = UDim2.fromOffset(390, v_u_20)
	v_u_25.Size = UDim2.fromOffset(370, v_u_20 - 20)
	local v174 = v172.Y < 600 and 0.96 or 0.82
	local v175 = v_u_24
	local v176 = v172.Y * v174 / v_u_20
	local v177 = v172.X * 0.9 / 390
	v175.Scale = math.min(v176, v177)
	local v178 = v_u_20 < 800
	v_u_44.Position = UDim2.new(0.5, 0, 0, v178 and 224 or 246)
	v_u_47.Position = UDim2.fromOffset(28, v178 and 336 or 380)
	v_u_48.Position = UDim2.fromOffset(28, v178 and 356 or 402)
	v_u_48.Size = UDim2.new(1, -56, 0, v178 and 50 or 64)
	v_u_35.Position = UDim2.new(0.55, 0, v178 and 0.58 or 0.6, 0)
end
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(v179)
v_u_15:GetAttributeChangedSignal("HpVpUji"):Connect(v179)
v179()
local v_u_180 = false
local v_u_181 = nil
local v_u_182 = nil
local v_u_183 = nil
local function v_u_194(p184) -- name: buka
	-- upvalues: (ref) v_u_180, (copy) v_u_15, (copy) v_u_3, (copy) v_u_41, (copy) v_u_39, (copy) v_u_163, (copy) v_u_48, (copy) v_u_10, (copy) v_u_165, (ref) v_u_121, (copy) v_u_23, (copy) v_u_22, (copy) v_u_7, (copy) v_u_17, (copy) v_u_2, (copy) v_u_51
	if not v_u_180 then
		local v185 = v_u_15.Character
		if v185 then
			v185 = v_u_15.Character:FindFirstChildOfClass("Humanoid")
		end
		if v185 then
			if v185.Health > 0 and v_u_15:GetAttribute("DiMenu") ~= true then
				v185 = v_u_15:GetAttribute("DiIntro") ~= true
			else
				v185 = false
			end
		end
		if v185 then
			v_u_180 = true
			local v186 = v_u_3.ClockTime
			local v187 = math.floor(v186) % 24
			local v188 = v186 % 1 * 60
			local v189 = ("%02d:%02d"):format(v187, (math.floor(v188)))
			if v_u_41.Text ~= v189 then
				v_u_41.Text = v189
				v_u_39.Text = v189
			end
			v_u_163()
			v_u_48.Text = v_u_10.rupiah(v_u_165.Value)
			v_u_121(1, true)
			local v190 = v_u_22
			v_u_23.Visible = true
			v190.Visible = true
			v_u_23.Position = UDim2.fromScale(0.5, 1.3)
			local v191 = v_u_23
			local v192 = {
				["Position"] = UDim2.fromScale(0.5, 0.5)
			}
			local v193 = Enum.EasingStyle.Back
			v_u_7:Create(v191, TweenInfo.new(0.35, v193 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v192):Play()
			v_u_7:Create(v_u_22, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["BackgroundTransparency"] = 0.6
			}):Play()
			v_u_17:FireServer("buka", true)
			if p184 then
				task.delay(0.1, function()
					-- upvalues: (ref) v_u_180, (ref) v_u_2, (ref) v_u_51, (ref) v_u_10
					if v_u_180 then
						v_u_2.SelectedObject = v_u_51[v_u_10.APP[1].id].b
					end
				end)
			end
			return
		end
	end
end
local function v_u_201() -- name: tutup
	-- upvalues: (ref) v_u_180, (ref) v_u_183, (ref) v_u_181, (copy) v_u_2, (copy) v_u_23, (copy) v_u_22, (copy) v_u_7, (copy) v_u_17
	if v_u_180 then
		v_u_180 = false
		if v_u_183 then
			v_u_183(false)
		end
		if v_u_181 then
			v_u_181(true)
		end
		if v_u_2.SelectedObject and v_u_2.SelectedObject:IsDescendantOf(v_u_23) then
			v_u_2.SelectedObject = nil
		end
		v_u_7:Create(v_u_22, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["BackgroundTransparency"] = 1
		}):Play()
		local v195 = v_u_23
		local v196 = {
			["Position"] = UDim2.fromScale(0.5, 1.3)
		}
		local v197 = Enum.EasingStyle.Quad
		local v198 = Enum.EasingDirection.In
		local v199 = v_u_7:Create(v195, TweenInfo.new(0.25, v197 or Enum.EasingStyle.Quad, v198 or Enum.EasingDirection.Out), v196)
		v199:Play()
		v199.Completed:Once(function()
			-- upvalues: (ref) v_u_180, (ref) v_u_23, (ref) v_u_22
			if not v_u_180 then
				local v200 = v_u_22
				v_u_23.Visible = false
				v200.Visible = false
			end
		end)
		v_u_17:FireServer("buka", false)
	end
end
local v_u_202 = {}
local v_u_203 = {}
local v_u_204 = nil
local v_u_205 = 0
local v_u_206 = nil
local function v_u_214(p207, p208) -- name: bingkaiApp
	-- upvalues: (copy) v_u_25, (copy) v_u_10, (copy) v_u_18
	local v209 = Instance.new("CanvasGroup")
	v209.Name = "App" .. p207
	v209.AnchorPoint = Vector2.new(0.5, 0.5)
	v209.Position = UDim2.fromScale(0.5, 0.5)
	v209.Size = UDim2.fromScale(1, 1)
	v209.BackgroundTransparency = 1
	v209.Visible = false
	v209.ZIndex = 3
	v209.Parent = v_u_25
	local v210 = Instance.new("UIScale", v209)
	local v211 = v_u_10.tombol("Kembali", v209, 52, 52)
	v211.b.Position = UDim2.fromOffset(20, 40)
	local v212 = v_u_10.teks(v209, p208, "Judul", 40, v_u_18.Paper, "Judul")
	v212.Position = UDim2.fromOffset(84, 38)
	v212.Size = UDim2.new(1, -110, 0, 56)
	v212.TextXAlignment = Enum.TextXAlignment.Left
	local v213 = Instance.new("Frame")
	v213.Name = "Isi"
	v213.BackgroundTransparency = 1
	v213.Position = UDim2.fromOffset(0, 106)
	v213.Size = UDim2.new(1, 0, 1, -146)
	v213.Parent = v209
	return {
		["cg"] = v209,
		["sk"] = v210,
		["isi"] = v213,
		["kembali"] = v211
	}
end
local v_u_215 = {
	["Peta"] = "PetaGui",
	["Misi"] = "MisiGui",
	["Lapor"] = "LaporGui",
	["Toko"] = "TokoRobuxGui",
	["Boombox"] = "BoomboxGui"
}
local function v_u_218(p216) -- name: bukaPintasan
	-- upvalues: (copy) v_u_16, (copy) v_u_215, (copy) v_u_151, (copy) v_u_201
	local v_u_217 = v_u_16:FindFirstChild(v_u_215[p216])
	if v_u_217 then
		v_u_217 = v_u_217:FindFirstChild("Buka")
	end
	if v_u_217 then
		v_u_201()
		task.delay(0.15, function()
			-- upvalues: (copy) v_u_217
			v_u_217:Fire(true)
		end)
	else
		v_u_151("Fitur ini lagi dirakit. Tunggu update berikutnya!")
	end
end
local function v_u_230(p_u_219, p220)
	-- upvalues: (ref) v_u_204, (copy) v_u_215, (copy) v_u_218, (ref) v_u_182, (copy) v_u_203, (copy) v_u_202, (copy) v_u_151, (ref) v_u_181, (ref) v_u_205, (ref) v_u_206, (copy) v_u_25, (copy) v_u_24, (copy) v_u_7, (copy) v_u_38, (copy) v_u_2
	if not v_u_204 then
		if v_u_215[p_u_219] then
			return v_u_218(p_u_219)
		end
		if p_u_219 == "Kamera" and v_u_182 then
			return v_u_182()
		end
		local v221 = v_u_203[p_u_219]
		if not v221 then
			local v222 = v_u_202[p_u_219]
			if not v222 then
				v_u_151("Fitur ini lagi dirakit. Tunggu update berikutnya!")
				return
			end
			v221 = v222()
			v221.kembali.b.Activated:Connect(function()
				-- upvalues: (ref) v_u_181
				v_u_181()
			end)
			v_u_203[p_u_219] = v221
		end
		v_u_204 = p_u_219
		if p_u_219 == "Viralin" and v_u_205 > 0 then
			v_u_205 = 0
			v_u_206()
		end
		if v221.segar then
			v221.segar()
		end
		local v223 = UDim2.fromScale(0.5, 0.5)
		if p220 then
			local v224 = p220.AbsolutePosition + p220.AbsoluteSize / 2 - v_u_25.AbsolutePosition
			v223 = UDim2.fromOffset(v224.X / v_u_24.Scale, v224.Y / v_u_24.Scale)
		end
		v221.mulai = v223
		local v225 = v221.cg
		local v226 = v221.cg
		local v227 = v221.sk
		v225.Position = v223
		v226.GroupTransparency = 1
		v227.Scale = 0.6
		v221.cg.Visible = true
		local v228 = v221.cg
		local v229 = {
			["Position"] = nil,
			["GroupTransparency"] = 0,
			["Position"] = UDim2.fromScale(0.5, 0.5)
		}
		v_u_7:Create(v228, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v229):Play()
		v_u_7:Create(v221.sk, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Scale"] = 1
		}):Play()
		task.delay(0.22, function()
			-- upvalues: (ref) v_u_204, (copy) p_u_219, (ref) v_u_38
			if v_u_204 == p_u_219 then
				v_u_38.Visible = false
			end
		end)
		if v_u_2.SelectedObject then
			v_u_2.SelectedObject = v221.kembali.b
		end
	end
end
v_u_181 = function(p231)
	-- upvalues: (ref) v_u_204, (copy) v_u_203, (copy) v_u_38, (copy) v_u_7, (copy) v_u_2, (copy) v_u_51
	local v_u_232 = v_u_204
	if v_u_232 then
		v_u_204 = nil
		local v_u_233 = v_u_203[v_u_232]
		v_u_38.Visible = true
		if p231 then
			v_u_233.cg.Visible = false
		else
			local v234 = v_u_233.cg
			local v235 = {
				["Position"] = nil,
				["GroupTransparency"] = 1,
				["Position"] = v_u_233.mulai or UDim2.fromScale(0.5, 0.5)
			}
			v_u_7:Create(v234, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v235):Play()
			local v236 = v_u_7:Create(v_u_233.sk, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["Scale"] = 0.6
			})
			v236:Play()
			v236.Completed:Once(function()
				-- upvalues: (ref) v_u_204, (copy) v_u_232, (copy) v_u_233
				if v_u_204 ~= v_u_232 then
					v_u_233.cg.Visible = false
				end
			end)
			if v_u_2.SelectedObject and v_u_51[v_u_232] then
				v_u_2.SelectedObject = v_u_51[v_u_232].b
			end
		end
	else
		return
	end
end
local function v237() -- name: garisDitekan
	-- upvalues: (ref) v_u_204, (ref) v_u_181, (copy) v_u_201
	if v_u_204 then
		v_u_181()
	else
		v_u_201()
	end
end
v72.Activated:Connect(v237)
v_u_71.Activated:Connect(v237)
local v_u_238 = v_u_5:WaitForChild("Remotes"):WaitForChild("HpDompet")
local v_u_239 = {}
local v_u_240 = nil
local function v_u_244(p241) -- name: lalu
	-- upvalues: (copy) v_u_11
	local v242 = os.time() - (p241 or 0)
	local v243 = math.max(0, v242)
	if v243 < 60 then
		return v_u_11.t("baru aja")
	elseif v243 < 3600 then
		return v_u_11.t("%d mnt lalu", v243 // 60)
	elseif v243 < 86400 then
		return v_u_11.t("%d jam lalu", v243 // 3600)
	else
		return v_u_11.t("%d hari lalu", v243 // 86400)
	end
end
function v_u_202.Dompet()
	-- upvalues: (copy) v_u_214, (copy) v_u_10, (copy) v_u_18, (copy) v_u_165, (copy) v_u_166, (copy) v_u_11, (copy) v_u_15, (ref) v_u_240, (ref) v_u_239, (copy) v_u_244, (ref) v_u_204
	local v245 = v_u_214("Dompet", "DOMPET")
	local v246 = v245.isi
	local v247 = v_u_10.iris(v_u_10.sprite("KartuOranye", v246), "KartuOranye")
	v247.Position = UDim2.fromOffset(20, 0)
	v247.Size = UDim2.fromOffset(330, 136)
	v247.Rotation = -1
	local v248 = v_u_10.teks(v247, "SALDO", "Label", 20, v_u_18.Ink, "Label")
	v248.Position = UDim2.fromOffset(26, 16)
	v248.Size = UDim2.fromOffset(200, 22)
	v248.TextXAlignment = Enum.TextXAlignment.Left
	local v_u_249 = v_u_10.teks(v247, v_u_10.rupiah(v_u_165.Value), "Judul", 52, v_u_18.Ink, "Angka")
	v_u_249.Position = UDim2.fromOffset(26, 38)
	v_u_249.Size = UDim2.new(1, -52, 0, 56)
	v_u_249.TextXAlignment = Enum.TextXAlignment.Left
	v_u_249.TextScaled = true
	v_u_249:SetAttribute("TanpaTerjemah", true)
	Instance.new("UITextSizeConstraint", v_u_249).MaxTextSize = 52
	local v250 = v_u_166
	local function v252(p251)
		-- upvalues: (copy) v_u_249, (ref) v_u_11, (ref) v_u_10
		v_u_249.Text = v_u_11.t(v_u_10.rupiah(p251))
	end
	table.insert(v250, v252)
	local v_u_253 = v_u_10.teks(v247, "", "Isi", 20, v_u_18.Ink, "Tutup")
	v_u_253.Position = UDim2.fromOffset(26, 98)
	v_u_253.Size = UDim2.new(1, -52, 0, 22)
	v_u_253.TextXAlignment = Enum.TextXAlignment.Left
	v_u_253:SetAttribute("TanpaTerjemah", true)
	local function v257() -- name: segarTutup
		-- upvalues: (copy) v_u_253, (ref) v_u_11, (ref) v_u_15
		local v254 = v_u_253
		local v255 = v_u_11.t
		local v256 = v_u_15:GetAttribute("Tutup") or 0
		v254.Text = v255("Tutup botol: %s", (tostring(v256)))
	end
	v_u_15:GetAttributeChangedSignal("Tutup"):Connect(v257)
	v_u_11.berubah:Connect(v257)
	local v258 = v_u_11.t
	local v259 = v_u_15:GetAttribute("Tutup") or 0
	v_u_253.Text = v258("Tutup botol: %s", (tostring(v259)))
	local v260 = v_u_10.teks(v246, "RIWAYAT", "Label", 22, v_u_18.Accent2, "Riwayat")
	v260.Position = UDim2.fromOffset(24, 152)
	v260.Size = UDim2.fromOffset(200, 24)
	v260.TextXAlignment = Enum.TextXAlignment.Left
	local v_u_261 = Instance.new("ScrollingFrame")
	v_u_261.Name = "Daftar"
	v_u_261.Position = UDim2.fromOffset(20, 184)
	v_u_261.Size = UDim2.new(0, 334, 1, -184)
	v_u_261.BackgroundTransparency = 1
	v_u_261.BorderSizePixel = 0
	v_u_261.ScrollBarThickness = 5
	v_u_261.ScrollBarImageColor3 = v_u_18.Paper
	v_u_261.AutomaticCanvasSize = Enum.AutomaticSize.Y
	v_u_261.CanvasSize = UDim2.new()
	v_u_261.ScrollingDirection = Enum.ScrollingDirection.Y
	v_u_261.Parent = v246
	local v262 = Instance.new("UIListLayout", v_u_261)
	v262.Padding = UDim.new(0, 8)
	v262.SortOrder = Enum.SortOrder.LayoutOrder
	local v_u_263 = v_u_10.teks(v246, "Belum ada transaksi. Ngemis dulu, yuk!", "Isi", 20, v_u_18.Paper, "Kosong")
	v_u_263.Position = UDim2.fromOffset(24, 196)
	v_u_263.Size = UDim2.new(1, -48, 0, 50)
	v_u_263.TextWrapped = true
	v_u_263.TextTransparency = 0.25
	v_u_240 = function()
		-- upvalues: (copy) v_u_261, (copy) v_u_263, (ref) v_u_239, (ref) v_u_10, (ref) v_u_11, (ref) v_u_18, (ref) v_u_244
		for _, v264 in ipairs(v_u_261:GetChildren()) do
			if not v264:IsA("GuiObject") then
				continue
			end
			v264:Destroy()
		end
		v_u_263.Visible = #v_u_239 == 0
		for v265, v266 in ipairs(v_u_239) do
			local v267 = v_u_10.iris(v_u_10.sprite("KartuGelap", v_u_261), "KartuGelap")
			v267.Name = "Baris" .. v265
			v267.LayoutOrder = v265
			v267.Size = UDim2.fromOffset(322, 68)
			local v268 = v_u_10.teks(v267, v_u_11.t(v_u_10.JENIS_UANG[v266.j] or v_u_10.JENIS_UANG.Lainnya), "Label", 21, v_u_18.Paper, "Jenis")
			v268.Position = UDim2.fromOffset(18, 10)
			v268.Size = UDim2.new(0.58, -18, 0, 24)
			v268.TextXAlignment = Enum.TextXAlignment.Left
			v268.TextTruncate = Enum.TextTruncate.AtEnd
			v268:SetAttribute("TanpaTerjemah", true)
			local v269 = v_u_244(v266.t)
			if (v266.n or 1) > 1 then
				v269 = v269 .. " \194\183 " .. v266.n .. "x"
			end
			local v270 = v266.k
			if type(v270) == "string" and v266.k ~= "" then
				v269 = v269 .. " \194\183 " .. v_u_11.t(v266.k)
			end
			local v271 = v_u_10.teks(v267, v269, "Isi", 18, v_u_18.Paper, "Ket")
			v271.Position = UDim2.fromOffset(18, 36)
			v271.Size = UDim2.new(0.62, -18, 0, 20)
			v271.TextXAlignment = Enum.TextXAlignment.Left
			v271.TextTransparency = 0.3
			v271.TextTruncate = Enum.TextTruncate.AtEnd
			v271:SetAttribute("TanpaTerjemah", true)
			local v272 = (v266.u or 0) > 0
			local v273 = v_u_10.teks
			local v274 = v_u_11.t
			local v275 = v_u_10.rupiah
			local v276 = v266.u or 0
			local v277 = v273(v267, (v272 and "+" or "-") .. v274(v275((math.abs(v276)))), "Judul", 28, v272 and v_u_18.Accent2 or v_u_18.Accent, "Jumlah")
			v277.AnchorPoint = Vector2.new(1, 0.5)
			v277.Position = UDim2.new(1, -16, 0.5, 0)
			v277.Size = UDim2.new(0.4, 0, 0, 34)
			v277.TextXAlignment = Enum.TextXAlignment.Right
			v277.TextScaled = true
			v277:SetAttribute("TanpaTerjemah", true)
			Instance.new("UITextSizeConstraint", v277).MaxTextSize = 28
		end
	end
	v_u_11.berubah:Connect(function()
		-- upvalues: (ref) v_u_204, (ref) v_u_240
		if v_u_204 == "Dompet" then
			v_u_240()
		end
	end)
	function v245.segar()
		-- upvalues: (copy) v_u_249, (ref) v_u_11, (ref) v_u_10, (ref) v_u_165, (ref) v_u_240
		v_u_249.Text = v_u_11.t(v_u_10.rupiah(v_u_165.Value))
		v_u_240()
	end
	return v245
end
v_u_238.OnClientEvent:Connect(function(p278)
	-- upvalues: (ref) v_u_239, (ref) v_u_240, (ref) v_u_204
	if type(p278) == "table" then
		v_u_239 = p278
		if v_u_240 and v_u_204 == "Dompet" then
			v_u_240()
		end
	end
end)
task.spawn(function()
	-- upvalues: (copy) v_u_15, (copy) v_u_238
	while not v_u_15:GetAttribute("DataSiap") do
		v_u_15:GetAttributeChangedSignal("DataSiap"):Wait()
	end
	v_u_238:FireServer()
end)
function v_u_202.Flop()
	-- upvalues: (copy) v_u_25, (copy) v_u_151, (ref) v_u_204
	local v279 = {
		["layar"] = v_u_25,
		["toast"] = v_u_151,
		["aktif"] = function() -- name: aktif
			-- upvalues: (ref) v_u_204
			return v_u_204 == "Flop"
		end
	}
	return require(script.Parent:WaitForChild("FlopApp")).buat(v279)
end
function v_u_202.GelasBola()
	-- upvalues: (copy) v_u_25, (copy) v_u_151, (ref) v_u_204
	local v280 = {
		["layar"] = v_u_25,
		["toast"] = v_u_151,
		["aktif"] = function() -- name: aktif
			-- upvalues: (ref) v_u_204
			return v_u_204 == "GelasBola"
		end
	}
	return require(script.Parent:WaitForChild("GelasBolaApp")).buat(v280)
end
function v_u_202.Viralin()
	-- upvalues: (copy) v_u_25, (copy) v_u_151, (ref) v_u_204
	local v281 = {
		["layar"] = v_u_25,
		["toast"] = v_u_151,
		["aktif"] = function() -- name: aktif
			-- upvalues: (ref) v_u_204
			return v_u_204 == "Viralin"
		end
	}
	return require(script.Parent:WaitForChild("ViralinApp")).buat(v281)
end
function v_u_202.Replay()
	-- upvalues: (copy) v_u_25, (copy) v_u_151, (ref) v_u_204, (ref) v_u_181, (copy) v_u_201
	local v282 = {
		["layar"] = v_u_25,
		["toast"] = v_u_151,
		["aktif"] = function() -- name: aktif
			-- upvalues: (ref) v_u_204
			return v_u_204 == "Replay"
		end,
		["keHome"] = function() -- name: keHome
			-- upvalues: (ref) v_u_181
			v_u_181()
		end,
		["tutupHp"] = function() -- name: tutupHp
			-- upvalues: (ref) v_u_201
			v_u_201()
		end
	}
	return require(script.Parent:WaitForChild("ReplayApp")).buat(v282)
end
v1:BindAction("BukaHP", function(_, p283, p284)
	-- upvalues: (copy) v_u_10, (ref) v_u_180, (copy) v_u_201, (copy) v_u_194
	if p283 ~= Enum.UserInputState.Begin then
		return Enum.ContextActionResult.Pass
	end
	local v285 = p284.KeyCode == v_u_10.TOMBOL_PAD
	if v_u_180 then
		v_u_201()
	else
		v_u_194(v285)
	end
	return Enum.ContextActionResult.Sink
end, false, v_u_10.TOMBOL_PC, v_u_10.TOMBOL_PAD)
v_u_15.CharacterAdded:Connect(function(p286) -- name: pasangKarakter
	-- upvalues: (copy) v_u_201
	v_u_201()
	local v287 = p286:WaitForChild("Humanoid", 10)
	if v287 then
		v287.Died:Connect(v_u_201)
	end
end)
v_u_15.CharacterRemoving:Connect(v_u_201)
if v_u_15.Character then
	local v288 = v_u_15.Character
	v_u_201()
	local v289 = v288:WaitForChild("Humanoid", 10)
	if v289 then
		v289.Died:Connect(v_u_201)
	end
end
local v_u_290 = Instance.new("ScreenGui")
v_u_290.Name = "HpHud"
v_u_290.ResetOnSpawn = false
v_u_290.Parent = v_u_16
local v291 = Instance.new("BindableEvent")
v291.Name = "BukaApp"
v291.Parent = v_u_290
v291.Event:Connect(function(p292)
	-- upvalues: (ref) v_u_290, (ref) v_u_204, (ref) v_u_180, (copy) v_u_194, (ref) v_u_230
	if type(p292) == "string" and v_u_290.Enabled then
		if v_u_204 ~= p292 then
			if not v_u_180 then
				v_u_194(false)
			end
			v_u_230(p292)
		end
	else
		return
	end
end)
local v_u_293 = v_u_10.tombol("TombolHP", v_u_290, 80, 80)
v_u_293.b.AnchorPoint = Vector2.new(0, 1)
v_u_293.b.Rotation = -6
v_u_293.b.Selectable = true
v_u_13.ikut(function(p294)
	-- upvalues: (copy) v_u_293
	v_u_293.dasarSkala = p294
	v_u_293.sk.Scale = p294
end)
v_u_13.pasangKiri(v_u_293.b, 3, 12)
v_u_293.b.Activated:Connect(function()
	-- upvalues: (ref) v_u_180, (copy) v_u_201, (copy) v_u_194
	if v_u_180 then
		v_u_201()
	else
		v_u_194(false)
	end
end)
local function v296() -- name: segarHud
	-- upvalues: (copy) v_u_15, (ref) v_u_290, (copy) v_u_201
	local v295
	if v_u_15:GetAttribute("DiMenu") == true then
		v295 = false
	else
		v295 = v_u_15:GetAttribute("DiIntro") ~= true
	end
	v_u_290.Enabled = v295
	if not v295 then
		v_u_201()
	end
end
local v_u_297 = v_u_205
local v_u_298 = v_u_181
local v_u_299 = v_u_204
local v_u_300 = v_u_290
local v_u_301 = v_u_180
for _, v302 in ipairs({ "DiMenu", "DiIntro" }) do
	v_u_15:GetAttributeChangedSignal(v302):Connect(v296)
end
local v303
if v_u_15:GetAttribute("DiMenu") == true then
	v303 = false
else
	v303 = v_u_15:GetAttribute("DiIntro") ~= true
end
v_u_300.Enabled = v303
if not v303 then
	v_u_201()
end
local v304 = require(v_u_5:WaitForChild("TutorialData"))
local v_u_305 = v_u_5:WaitForChild("Remotes"):WaitForChild("HpChat")
local v_u_306 = {}
local v_u_307 = nil
local function v_u_317(p308) -- name: teksPesan
	-- upvalues: (copy) v_u_10, (copy) v_u_11
	local v309
	if type(p308) == "table" then
		local v310 = p308.s
		if type(v310) == "table" then
			local v311 = p308.s.dari
			if type(v311) == "string" then
				local v312 = p308.s.isi
				if type(v312) == "string" then
					v309 = p308.s
				else
					v309 = nil
				end
			else
				v309 = nil
			end
		else
			v309 = v_u_10.CHAT[p308.k]
		end
	else
		v309 = nil
	end
	if not v309 then
		return ""
	end
	if p308.s then
		return v_u_11.t(v309.isi)
	end
	local v313 = {}
	for v314, v316 in ipairs(p308.f or {}) do
		if type(v316) == "string" then
			local v316 = v_u_11.t(v316) or v316
		end
		v313[v314] = v316
	end
	return v_u_11.t(v309.teks[p308.v] or v309.teks[1], table.unpack(v313))
end
local v_u_318 = Instance.new("Attachment")
v_u_318.Name = "HpTujuan"
v_u_318.Parent = workspace.Terrain
local v_u_319 = Instance.new("Beam")
v_u_319.Name = "HpJejak"
v_u_319.Texture = v304.JEJAK
v_u_319.TextureMode = Enum.TextureMode.Static
v_u_319.TextureLength = 2.6
v_u_319.TextureSpeed = 1.2
v_u_319.Width0 = 1.5
v_u_319.Width1 = 1.5
v_u_319.FaceCamera = true
v_u_319.LightEmission = 0.6
v_u_319.LightInfluence = 0
v_u_319.Segments = 1
v_u_319.Color = ColorSequence.new(v_u_18.Accent2)
v_u_319.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.06, 0.1),
	NumberSequenceKeypoint.new(0.9, 0.1),
	NumberSequenceKeypoint.new(1, 1)
})
v_u_319.Attachment1 = v_u_318
v_u_319.Enabled = false
v_u_319.Parent = workspace.Terrain
local v_u_320 = Instance.new("BillboardGui")
v_u_320.Name = "HpPenanda"
v8.atur(v_u_320, 80, 112, {
	["jauh"] = 22
})
v_u_320.StudsOffset = Vector3.new(0, 4.5, 0)
v_u_320.AlwaysOnTop = true
v_u_320.LightInfluence = 0
v_u_320.Adornee = v_u_318
v_u_320.Enabled = false
v_u_320.ResetOnSpawn = false
v_u_320.Parent = v_u_16
local v_u_321 = Instance.new("ImageLabel")
v_u_321.BackgroundTransparency = 1
v_u_321.Image = v304.ATLAS
v_u_321.ImageRectOffset = Vector2.new(v304.RECT.Panah[1], v304.RECT.Panah[2])
v_u_321.ImageRectSize = Vector2.new(v304.RECT.Panah[3], v304.RECT.Panah[4])
v_u_321.ImageColor3 = v_u_18.Accent2
v_u_321.AnchorPoint = Vector2.new(0.5, 0)
v_u_321.Size = UDim2.fromScale(0.75, 0.625)
v_u_321.Parent = v_u_320
local v_u_322 = v_u_10.teks(v_u_320, "", "Judul", 24, v_u_18.Paper, "Jarak")
v_u_322.AnchorPoint = Vector2.new(0.5, 1)
v_u_322.Position = UDim2.fromScale(0.5, 1)
v_u_322.Size = UDim2.fromScale(1, 0.25)
v_u_322.TextScaled = true
v_u_322.TextStrokeColor3 = v_u_18.Ink
v_u_322.TextStrokeTransparency = 0
v_u_322:SetAttribute("TanpaTerjemah", true)
local v_u_323 = nil
local v_u_324 = nil
local v_u_325 = nil
local function v328(p326) -- name: pasangKaki
	-- upvalues: (ref) v_u_323, (copy) v_u_319
	local v327 = p326:WaitForChild("HumanoidRootPart", 10)
	if v327 then
		v_u_323 = Instance.new("Attachment")
		v_u_323.Name = "HpKaki"
		v_u_323.Position = Vector3.new(0, -2.6, 0)
		v_u_323.Parent = v327
		v_u_319.Attachment0 = v_u_323
	end
end
v_u_15.CharacterAdded:Connect(v328)
if v_u_15.Character then
	task.spawn(v328, v_u_15.Character)
end
local v329 = Instance.new("BindableEvent")
v329.Name = "Tuju"
v329.Parent = v_u_320
v329.Event:Connect(function(p330) -- name: setTujuan
	-- upvalues: (ref) v_u_324, (ref) v_u_325, (copy) v_u_318
	local v331 = os.clock() + 300
	v_u_324 = p330
	v_u_325 = v331
	v_u_318.WorldPosition = p330
end)
v_u_6.RenderStepped:Connect(function()
	-- upvalues: (ref) v_u_324, (copy) v_u_15, (copy) v_u_319, (copy) v_u_320, (ref) v_u_325, (copy) v_u_12, (ref) v_u_323, (copy) v_u_321, (copy) v_u_322
	if v_u_324 then
		local v332 = v_u_15.Character
		if v332 then
			v332 = v_u_15.Character:FindFirstChild("HumanoidRootPart")
		end
		if v332 then
			local v333 = (v_u_324 - v332.Position).Magnitude
			if v333 < 10 or (v_u_325 < os.clock() or (v332.Position.Y < -200 or v_u_12.tingkatDari(v332.Position) ~= v_u_12.tingkatDari(v_u_324))) then
				v_u_324 = nil
				local v334 = v_u_320
				v_u_319.Enabled = false
				v334.Enabled = false
			else
				local v335 = v_u_319
				local v336
				if v333 > 5 and v_u_323 ~= nil then
					v336 = v_u_323.Parent ~= nil
				else
					v336 = false
				end
				v335.Enabled = v336
				v_u_320.Enabled = true
				local v337 = v_u_321
				local v338 = UDim2.new
				local v339 = os.clock() * 4
				local v340 = math.sin(v339)
				v337.Position = v338(0.5, 0, (math.abs(v340) * -12 + 10) / 112, 0)
				local v341 = v_u_322
				local v342 = v333 / 3.5 + 0.5
				v341.Text = math.floor(v342) .. "m"
			end
		else
			local v343 = v_u_320
			v_u_319.Enabled = false
			v343.Enabled = false
			return
		end
	else
		return
	end
end)
local function v_u_353(p344) -- name: jalankanAksi
	-- upvalues: (copy) v_u_15, (copy) v_u_151, (copy) v_u_12, (ref) v_u_324, (ref) v_u_325, (copy) v_u_318, (copy) v_u_201, (copy) v_u_218, (copy) v_u_5, (copy) v_u_16
	if type(p344) == "table" then
		if p344.j == "tuju" then
			local v345 = p344.p
			if type(v345) == "table" then
				local v346 = p344.p[1]
				local v347 = p344.p[2]
				local v348 = p344.p[3]
				local v349 = Vector3.new(v346, v347, v348)
				local v350 = v_u_15.Character
				if v350 then
					v350 = v_u_15.Character:FindFirstChild("HumanoidRootPart")
				end
				if v350 and v350.Position.Y < -200 then
					v_u_151("Keluar dari markas dulu, baru abang tunjukin jalannya.")
					return
				elseif v350 and v_u_12.tingkatDari(v350.Position) ~= v_u_12.tingkatDari(v349) then
					v_u_151("Tempat itu ada di daerah lain. Buka PETA dulu buat ke sana.")
					return
				elseif v350 and (v349 - v350.Position).Magnitude < 10 then
					v_u_151("Kamu udah di tempatnya!")
				else
					local v351 = os.clock() + 300
					v_u_324 = v349
					v_u_325 = v351
					v_u_318.WorldPosition = v349
					v_u_201()
				end
			end
		end
		if p344.j == "misi" then
			v_u_218("Misi")
			return
		elseif p344.j == "peta" then
			v_u_218("Peta")
			return
		elseif p344.j == "lbKirim" then
			v_u_5:WaitForChild("Remotes"):WaitForChild("Quest"):FireServer("lbKirim")
			v_u_151("Foto terkirim ke Pak Arif.")
		elseif p344.j == "papan" then
			local v_u_352 = v_u_16:FindFirstChild("BukuGui")
			if v_u_352 then
				v_u_352 = v_u_352:FindFirstChild("BukaPapan")
			end
			if not v_u_352 then
				return
			end
			v_u_201()
			task.delay(0.15, function()
				-- upvalues: (copy) v_u_352
				v_u_352:Fire()
			end)
		end
	else
		return
	end
end
local v_u_354 = v_u_10.sprite("Badge", v_u_293.b, nil, 30, 30)
v_u_354.Name = "Badge"
v_u_354.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_354.Position = UDim2.new(1, -10, 0, 10)
v_u_354.Visible = false
v_u_354.Rotation = 6
v_u_10.teks(v_u_354, "1", "Label", 18, Color3.new(1, 1, 1), "Angka").Size = UDim2.fromScale(1, 1)
v_u_206 = function()
	-- upvalues: (copy) v_u_15, (copy) v_u_51, (copy) v_u_354, (ref) v_u_297
	local v355 = v_u_15:GetAttribute("ChatBelum") or 0
	local v356 = {
		{ v_u_51.Chat.badge, v355 },
		{ v_u_354, v355 + v_u_297 }
	}
	if v_u_51.Viralin and v_u_51.Viralin.badge then
		local v357 = { v_u_51.Viralin.badge, v_u_297 }
		table.insert(v356, v357)
	end
	for _, v358 in ipairs(v356) do
		local v359 = v358[1]
		local v360 = v358[2]
		v359.Visible = v360 > 0
		v359.Angka.Text = v360 > 9 and "9+" or tostring(v360)
		v359.Angka:SetAttribute("TanpaTerjemah", true)
	end
end
v_u_15:GetAttributeChangedSignal("ChatBelum"):Connect(v_u_206)
v_u_206()
v_u_46.TextTruncate = Enum.TextTruncate.AtEnd
local v361 = Instance.new("TextButton")
v361.Name = "Sentuh"
v361.Text = ""
v361.BackgroundTransparency = 1
v361.Size = UDim2.fromScale(1, 1)
v361.Parent = v_u_44
v361.Activated:Connect(function()
	-- upvalues: (ref) v_u_230, (copy) v_u_51
	v_u_230("Chat", v_u_51.Chat.b)
end)
local function v372() -- name: segarKartu
	-- upvalues: (ref) v_u_306, (copy) v_u_10, (copy) v_u_45, (copy) v_u_11, (copy) v_u_46, (copy) v_u_317
	local v362 = v_u_306[#v_u_306]
	if v362 then
		local v363
		if type(v362) == "table" then
			local v364 = v362.s
			if type(v364) == "table" then
				local v365 = v362.s.dari
				if type(v365) == "string" then
					local v366 = v362.s.isi
					if type(v366) == "string" then
						v363 = v362.s
					else
						v363 = nil
					end
				else
					v363 = nil
				end
			else
				v363 = v_u_10.CHAT[v362.k]
			end
		else
			v363 = nil
		end
		if v363 then
			local v367 = v_u_45
			local v368
			if type(v362) == "table" then
				local v369 = v362.s
				if type(v369) == "table" then
					local v370 = v362.s.dari
					if type(v370) == "string" then
						local v371 = v362.s.isi
						if type(v371) == "string" then
							v368 = v362.s
						else
							v368 = nil
						end
					else
						v368 = nil
					end
				else
					v368 = v_u_10.CHAT[v362.k]
				end
			else
				v368 = nil
			end
			v367.Text = not v368 or v362.s and v_u_11.t(v368.dari) or v368.dari
			v_u_46:SetAttribute("TanpaTerjemah", true)
			v_u_46.Text = v_u_317(v362)
			return
		end
	end
end
local v_u_373 = v_u_10.iris(v_u_10.sprite("KartuGelap", v_u_300, "ImageButton"), "KartuGelap")
v_u_373.Name = "ChatMini"
v_u_373.AnchorPoint = Vector2.new(0, 1)
v_u_373.Size = UDim2.fromOffset(300, 84)
v_u_373.Visible = false
local v_u_374 = Instance.new("UIScale", v_u_373)
local v_u_375 = v_u_10.teks(v_u_373, "", "Coret", 20, v_u_18.Accent, "Nama")
v_u_375.Position = UDim2.fromOffset(18, 8)
v_u_375.Size = UDim2.new(1, -36, 0, 24)
v_u_375.TextXAlignment = Enum.TextXAlignment.Left
v_u_375:SetAttribute("TanpaTerjemah", true)
local v_u_376 = v_u_10.teks(v_u_373, "", "Isi", 18, v_u_18.Paper, "Isi")
v_u_376.Position = UDim2.fromOffset(18, 32)
v_u_376.Size = UDim2.new(1, -36, 0, 42)
v_u_376.TextWrapped = true
v_u_376.TextTruncate = Enum.TextTruncate.AtEnd
v_u_376.TextXAlignment = Enum.TextXAlignment.Left
v_u_376.TextYAlignment = Enum.TextYAlignment.Top
v_u_376:SetAttribute("TanpaTerjemah", true)
local v_u_377 = 1
v_u_13.ikut(function(p378)
	-- upvalues: (ref) v_u_377, (copy) v_u_374, (copy) v_u_373, (copy) v_u_13
	v_u_377 = p378
	v_u_374.Scale = p378
	v_u_373.Position = v_u_13.sentuh() and UDim2.new(0, 12 * p378, 1, -(v_u_13.ATAS_JOYSTICK + 89 + 10) * p378) or UDim2.new(0, 104 * p378, 1, -313 * p378)
end)
local v_u_379 = 0
local v_u_380 = "Chat"
local v_u_381 = nil
local function v_u_393(p382, p383, p384, p385) -- name: tampilMiniTeks
	-- upvalues: (ref) v_u_379, (ref) v_u_380, (ref) v_u_381, (copy) v_u_375, (copy) v_u_376, (copy) v_u_373, (copy) v_u_374, (ref) v_u_377, (copy) v_u_7
	v_u_379 = v_u_379 + 1
	local v_u_386 = v_u_379
	v_u_380 = p384
	v_u_381 = p385
	v_u_375.Text = p382
	v_u_376.Text = p383
	v_u_373.Visible = true
	v_u_374.Scale = v_u_377 * 0.6
	local v387 = v_u_374
	local v388 = {
		["Scale"] = v_u_377
	}
	local v389 = Enum.EasingStyle.Back
	v_u_7:Create(v387, TweenInfo.new(0.25, v389 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v388):Play()
	task.delay(5, function()
		-- upvalues: (copy) v_u_386, (ref) v_u_379, (ref) v_u_374, (ref) v_u_377, (ref) v_u_7, (ref) v_u_373
		if v_u_386 == v_u_379 then
			local v390 = v_u_374
			local v391 = {
				["Scale"] = v_u_377 * 0.6
			}
			local v392 = v_u_7:Create(v390, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v391)
			v392:Play()
			v392.Completed:Once(function()
				-- upvalues: (ref) v_u_386, (ref) v_u_379, (ref) v_u_373
				if v_u_386 == v_u_379 then
					v_u_373.Visible = false
				end
			end)
		end
	end)
end
v_u_373.Activated:Connect(function()
	-- upvalues: (ref) v_u_379, (copy) v_u_373, (copy) v_u_194, (ref) v_u_230, (ref) v_u_380, (ref) v_u_381, (ref) v_u_299
	v_u_379 = v_u_379 + 1
	v_u_373.Visible = false
	v_u_194(false)
	v_u_230(v_u_380)
	local v394 = v_u_381
	v_u_381 = nil
	if v394 and v_u_299 == v_u_380 then
		task.spawn(v394)
	end
end)
local v_u_395 = require(v_u_5:WaitForChild("QuestData")).VIRAL
local v_u_396 = {
	["viralTakedown"] = "takedown",
	["viralGelombang"] = "gelombang",
	["viralTarget"] = "target",
	["viralDibagikan"] = "dibagikan",
	["viralKreator"] = "kreator"
}
local v_u_397 = -1000000000
v_u_5:WaitForChild("Remotes"):WaitForChild("Quest").OnClientEvent:Connect(function(p398, p399)
	-- upvalues: (copy) v_u_396, (ref) v_u_299, (ref) v_u_397, (copy) v_u_395, (ref) v_u_297, (ref) v_u_206, (copy) v_u_15, (ref) v_u_301, (copy) v_u_151, (ref) v_u_300, (copy) v_u_393, (copy) v_u_11
	local v400 = v_u_396[p398]
	local v401 = p398 == "viralGelombangSelesai" and p399 ~= true and "lewat" or v400
	if v401 and v_u_299 ~= "Viralin" then
		if v401 == "kreator" then
			if os.clock() - v_u_397 < 30 then
				return
			end
			v_u_397 = os.clock()
		end
		local v402 = v_u_395.PESAN[v401]
		if v401 == "dibagikan" then
			v402 = string.format(v402, (tostring(p399)))
		end
		if v401 ~= "lewat" then
			v_u_297 = v_u_297 + 1
			v_u_206()
		end
		if v_u_15:GetAttribute("Set_HpSenyap") then
			return
		elseif v_u_301 then
			v_u_151(v402)
		elseif v_u_300.Enabled then
			v_u_393("VIRALIN", v_u_11.t(v402), "Viralin")
		end
	else
		return
	end
end)
local v403 = require(v_u_5:WaitForChild("MusimData"))
local v_u_404 = require(v_u_5:WaitForChild("BeritaData"))
local v_u_405 = require(v_u_5:WaitForChild("PasarData"))
v_u_14.nanti(v403.RILIS, function()
	-- upvalues: (copy) v_u_5, (copy) v_u_404, (copy) v_u_405, (ref) v_u_299, (copy) v_u_15, (copy) v_u_11, (ref) v_u_301, (copy) v_u_151, (ref) v_u_300, (copy) v_u_373, (copy) v_u_393
	local v406 = v_u_5:WaitForChild("Remotes"):WaitForChild("FlopBerita", 120)
	if v406 then
		local v_u_407 = -1000000000
		local v_u_408 = -1000000000
		v406.OnClientEvent:Connect(function(p409, p410, p411)
			-- upvalues: (ref) v_u_404, (ref) v_u_405, (ref) v_u_299, (ref) v_u_407, (ref) v_u_408, (ref) v_u_15, (ref) v_u_11, (ref) v_u_301, (ref) v_u_151, (ref) v_u_300, (ref) v_u_373, (ref) v_u_393
			if type(p409) ~= "table" then
				return
			end
			local v412 = type(p410) == "table" and p410 and p410 or {}
			local v413 = v_u_404.BESAR_BARU
			local v414 = v_u_404.JEDA_BARU
			if p411 == true then
				v413 = v_u_404.BESAR
				v414 = v_u_404.JEDA
			end
			local v415 = nil
			local v416 = nil
			for _, v417 in ipairs(p409) do
				if type(v417) ~= "table" or not v_u_405.ID[v417.id] then
					continue
				end
				local v418 = v417.p
				if type(v418) ~= "number" or v417.a ~= 1 and v417.a ~= -1 then
					continue
				end
				if v412[v417.id] then
					v415 = v417
					v416 = true
					break
				end
				local v419 = v417.p
				if v413 > math.abs(v419) then
					continue
				end
				if v415 then
					local v420 = v417.p
					local v421 = math.abs(v420)
					local v422 = v415.p
					if math.abs(v422) >= v421 then
						continue
					end
				end
				v415 = v417
			end
			if v415 and v_u_299 ~= "Flop" then
				local v423 = os.clock()
				if v423 - v_u_407 < v_u_404.JEDA_MIN or not v416 and v423 - v_u_408 < v414 then
					return
				elseif v_u_15:GetAttribute("Set_HpSenyap") or v_u_15:GetAttribute("Set_NotifPasar") == false then
					return
				elseif (v_u_15:GetAttribute("Tutorial") or 0) > 0 or (v_u_15:GetAttribute("DiIntro") or v_u_15:GetAttribute("DiMenu")) then
					return
				elseif not (v_u_15.Character and (v_u_15.Character:GetAttribute("NgamenLagu") or v_u_15.Character:GetAttribute("BadutLagu"))) then
					local v424 = v_u_404.teks(v415, v_u_11, v_u_405.ID[v415.id].nama)
					if v_u_301 then
						v_u_151(v424)
					else
						if not v_u_300.Enabled or v_u_373.Visible then
							return
						end
						local v_u_425 = v415.id
						v_u_393(v_u_11.t("BERITA PASAR"), v424, "Flop", function()
							-- upvalues: (copy) v_u_425
							local v426 = require(script.Parent:WaitForChild("FlopApp"))
							if v426.bukaAset then
								v426.bukaAset(v_u_425)
							end
						end)
					end
					v_u_407 = v423
					if not v416 then
						v_u_408 = v423
					end
				end
			else
				return
			end
		end)
	end
end)
local v_u_427 = require(v_u_5:WaitForChild("BeritaData"))
local v_u_428 = -1000000000
local v_u_429 = -1000000000
task.spawn(function()
	-- upvalues: (copy) v_u_5, (ref) v_u_299, (copy) v_u_11, (ref) v_u_428, (copy) v_u_427, (ref) v_u_429, (copy) v_u_15, (ref) v_u_301, (copy) v_u_151, (ref) v_u_300, (copy) v_u_373, (copy) v_u_393
	local v430 = v_u_5:WaitForChild("Remotes")
	local v431 = v430:FindFirstChild("NotifHp")
	if v431 then
		v431.OnClientEvent:Connect(function(p432)
			-- upvalues: (ref) v_u_299, (ref) v_u_11, (ref) v_u_428, (ref) v_u_427, (ref) v_u_429, (ref) v_u_15, (ref) v_u_301, (ref) v_u_151, (ref) v_u_300, (ref) v_u_373, (ref) v_u_393
			if type(p432) == "table" then
				local v433 = p432.app
				if type(v433) == "string" and v_u_299 ~= p432.app then
					local v434 = p432.label
					local v435 = type(v434) ~= "table" or v_u_11.kode() == "en" and v434.en or v434.id
					local v436 = p432.judul
					local v437 = type(v436) ~= "table" or v_u_11.kode() == "en" and v436.en or v436.id
					local v438 = p432.isi
					local v439 = type(v438) ~= "table" or v_u_11.kode() == "en" and v438.en or v438.id
					if type(v437) == "string" and type(v439) == "string" then
						local v440 = os.clock()
						if v440 - v_u_428 < v_u_427.JEDA_MIN or p432.milik ~= true and v440 - v_u_429 < v_u_427.JEDA then
							return
						elseif v_u_15:GetAttribute("Set_HpSenyap") then
							return
						elseif p432.app == "Flop" and v_u_15:GetAttribute("Set_NotifPasar") == false then
							return
						elseif (v_u_15:GetAttribute("Tutorial") or 0) > 0 or (v_u_15:GetAttribute("DiIntro") or v_u_15:GetAttribute("DiMenu")) then
							return
						elseif not (v_u_15.Character and (v_u_15.Character:GetAttribute("NgamenLagu") or v_u_15.Character:GetAttribute("BadutLagu"))) then
							local v441 = v437 .. ": " .. v439
							if v_u_301 then
								v_u_151(v441)
							else
								if not v_u_300.Enabled or v_u_373.Visible then
									return
								end
								local v_u_442
								if p432.app == "Flop" then
									local v443 = p432.aset
									if type(v443) == "string" then
										v_u_442 = p432.aset or nil
									else
										v_u_442 = nil
									end
								else
									v_u_442 = nil
								end
								v_u_393(type(v435) == "string" and v435 and v435 or p432.app, v441, p432.app, v_u_442 and function()
									-- upvalues: (copy) v_u_442
									local v444 = require(script.Parent:WaitForChild("FlopApp"))
									if v444.bukaAset then
										v444.bukaAset(v_u_442)
									end
								end or nil)
							end
							v_u_428 = v440
							if p432.milik ~= true then
								v_u_429 = v440
							end
						end
					else
						return
					end
				end
			end
		end)
	else
		local v_u_445 = nil
		v_u_445 = v430.ChildAdded:Connect(function(p446)
			-- upvalues: (ref) v_u_445, (ref) v_u_299, (ref) v_u_11, (ref) v_u_428, (ref) v_u_427, (ref) v_u_429, (ref) v_u_15, (ref) v_u_301, (ref) v_u_151, (ref) v_u_300, (ref) v_u_373, (ref) v_u_393
			if p446.Name == "NotifHp" and p446:IsA("RemoteEvent") then
				v_u_445:Disconnect()
				p446.OnClientEvent:Connect(function(p447)
					-- upvalues: (ref) v_u_299, (ref) v_u_11, (ref) v_u_428, (ref) v_u_427, (ref) v_u_429, (ref) v_u_15, (ref) v_u_301, (ref) v_u_151, (ref) v_u_300, (ref) v_u_373, (ref) v_u_393
					if type(p447) == "table" then
						local v448 = p447.app
						if type(v448) == "string" and v_u_299 ~= p447.app then
							local v449 = p447.label
							local v450 = type(v449) ~= "table" or v_u_11.kode() == "en" and v449.en or v449.id
							local v451 = p447.judul
							local v452 = type(v451) ~= "table" or v_u_11.kode() == "en" and v451.en or v451.id
							local v453 = p447.isi
							local v454 = type(v453) ~= "table" or v_u_11.kode() == "en" and v453.en or v453.id
							if type(v452) == "string" and type(v454) == "string" then
								local v455 = os.clock()
								if v455 - v_u_428 < v_u_427.JEDA_MIN or p447.milik ~= true and v455 - v_u_429 < v_u_427.JEDA then
									return
								elseif v_u_15:GetAttribute("Set_HpSenyap") then
									return
								elseif p447.app == "Flop" and v_u_15:GetAttribute("Set_NotifPasar") == false then
									return
								elseif (v_u_15:GetAttribute("Tutorial") or 0) > 0 or (v_u_15:GetAttribute("DiIntro") or v_u_15:GetAttribute("DiMenu")) then
									return
								elseif not (v_u_15.Character and (v_u_15.Character:GetAttribute("NgamenLagu") or v_u_15.Character:GetAttribute("BadutLagu"))) then
									local v456 = v452 .. ": " .. v454
									if v_u_301 then
										v_u_151(v456)
									else
										if not v_u_300.Enabled or v_u_373.Visible then
											return
										end
										local v_u_457
										if p447.app == "Flop" then
											local v458 = p447.aset
											if type(v458) == "string" then
												v_u_457 = p447.aset or nil
											else
												v_u_457 = nil
											end
										else
											v_u_457 = nil
										end
										v_u_393(type(v450) == "string" and v450 and v450 or p447.app, v456, p447.app, v_u_457 and function()
											-- upvalues: (copy) v_u_457
											local v459 = require(script.Parent:WaitForChild("FlopApp"))
											if v459.bukaAset then
												v459.bukaAset(v_u_457)
											end
										end or nil)
									end
									v_u_428 = v455
									if p447.milik ~= true then
										v_u_429 = v455
									end
								end
							else
								return
							end
						end
					end
				end)
			end
		end)
	end
end)
local v_u_460 = require(v_u_5:WaitForChild("QuestData"))
local v_u_461 = false
local function v_u_465() -- name: ingatkan
	-- upvalues: (copy) v_u_15, (copy) v_u_460, (ref) v_u_461, (ref) v_u_299, (ref) v_u_297, (ref) v_u_206, (ref) v_u_300, (ref) v_u_301, (copy) v_u_393, (copy) v_u_11
	local v462 = v_u_15:GetAttribute("ViralAdegan") == true and not v_u_15:GetAttribute("ViralPost")
	if v462 then
		v462 = v_u_15:GetAttribute("QuestLangkah") == v_u_460.LANGKAH.viral
	end
	if v462 and not v_u_461 then
		v_u_461 = true
		if v_u_299 ~= "Viralin" then
			local v463 = v_u_297
			v_u_297 = math.max(v463, 1)
			v_u_206()
		end
		task.spawn(function()
			-- upvalues: (ref) v_u_15, (ref) v_u_460, (ref) v_u_299, (ref) v_u_300, (ref) v_u_301, (ref) v_u_393, (ref) v_u_11
			for _ = 1, 120 do
				local v464 = v_u_15:GetAttribute("ViralAdegan") == true and not v_u_15:GetAttribute("ViralPost")
				if v464 then
					v464 = v_u_15:GetAttribute("QuestLangkah") == v_u_460.LANGKAH.viral
				end
				if not v464 or v_u_299 == "Viralin" then
					return
				end
				if v_u_300.Enabled and not (v_u_301 or v_u_15:GetAttribute("DiIntro")) then
					v_u_393("VIRALIN", v_u_11.t("Sentuh di sini: buka VIRALIN, lalu tekan POSTING!"), "Viralin")
					return
				end
				task.wait(1)
			end
		end)
	end
end
local v_u_466 = v_u_461
for _, v467 in ipairs({ "ViralAdegan", "ViralPost", "QuestLangkah" }) do
	v_u_15:GetAttributeChangedSignal(v467):Connect(function()
		-- upvalues: (copy) v_u_15, (copy) v_u_460, (ref) v_u_466, (copy) v_u_465
		local v468 = v_u_15:GetAttribute("ViralAdegan") == true and not v_u_15:GetAttribute("ViralPost")
		if v468 then
			v468 = v_u_15:GetAttribute("QuestLangkah") == v_u_460.LANGKAH.viral
		end
		if not v468 then
			v_u_466 = false
		end
		v_u_465()
	end)
end
task.delay(8, v_u_465)
function v_u_202.Chat()
	-- upvalues: (copy) v_u_214, (copy) v_u_18, (copy) v_u_10, (ref) v_u_307, (ref) v_u_306, (copy) v_u_11, (copy) v_u_317, (copy) v_u_244, (copy) v_u_7, (copy) v_u_353, (ref) v_u_299, (copy) v_u_305
	local v469 = v_u_214("Chat", "CHAT")
	local v470 = v469.isi
	local v_u_471 = Instance.new("ScrollingFrame")
	v_u_471.Name = "Daftar"
	v_u_471.Position = UDim2.fromOffset(16, 0)
	v_u_471.Size = UDim2.new(1, -26, 1, 0)
	v_u_471.BackgroundTransparency = 1
	v_u_471.BorderSizePixel = 0
	v_u_471.ScrollBarThickness = 5
	v_u_471.ScrollBarImageColor3 = v_u_18.Paper
	v_u_471.AutomaticCanvasSize = Enum.AutomaticSize.Y
	v_u_471.CanvasSize = UDim2.new()
	v_u_471.ScrollingDirection = Enum.ScrollingDirection.Y
	v_u_471.Parent = v470
	local v472 = Instance.new("UIListLayout", v_u_471)
	v472.Padding = UDim.new(0, 12)
	v472.SortOrder = Enum.SortOrder.LayoutOrder
	Instance.new("UIPadding", v_u_471).PaddingBottom = UDim.new(0, 10)
	local v_u_473 = v_u_10.teks(v470, "Belum ada pesan.", "Isi", 20, v_u_18.Paper, "Kosong")
	v_u_473.Position = UDim2.fromOffset(24, 12)
	v_u_473.Size = UDim2.new(1, -48, 0, 30)
	v_u_473.TextTransparency = 0.25
	local v_u_474 = false
	local function v_u_478() -- name: gulir
		-- upvalues: (copy) v_u_471
		local v475 = v_u_471
		local v476 = Vector2.new
		local v477 = v_u_471.AbsoluteCanvasSize.Y - v_u_471.AbsoluteWindowSize.Y
		v475.CanvasPosition = v476(0, (math.max(0, v477)))
	end
	v_u_471:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
		-- upvalues: (ref) v_u_474, (copy) v_u_471
		if v_u_474 then
			local v479 = v_u_471
			local v480 = Vector2.new
			local v481 = v_u_471.AbsoluteCanvasSize.Y - v_u_471.AbsoluteWindowSize.Y
			v479.CanvasPosition = v480(0, (math.max(0, v481)))
		end
	end)
	v_u_307 = function()
		-- upvalues: (copy) v_u_471, (copy) v_u_473, (ref) v_u_306, (ref) v_u_10, (ref) v_u_11, (ref) v_u_18, (ref) v_u_317, (ref) v_u_244, (ref) v_u_7, (ref) v_u_353, (ref) v_u_474, (copy) v_u_478
		for _, v482 in ipairs(v_u_471:GetChildren()) do
			if not v482:IsA("GuiObject") then
				continue
			end
			v482:Destroy()
		end
		v_u_473.Visible = #v_u_306 == 0
		for v483, v_u_484 in ipairs(v_u_306) do
			local v485
			if type(v_u_484) == "table" then
				local v486 = v_u_484.s
				if type(v486) == "table" then
					local v487 = v_u_484.s.dari
					if type(v487) == "string" then
						local v488 = v_u_484.s.isi
						if type(v488) == "string" then
							v485 = v_u_484.s
						else
							v485 = nil
						end
					else
						v485 = nil
					end
				else
					v485 = v_u_10.CHAT[v_u_484.k]
				end
			else
				v485 = nil
			end
			if not v485 then
				continue
			end
			local v489 = v_u_10.iris(v_u_10.sprite("KartuKertas", v_u_471), "KartuKertas")
			v489.Name = "Pesan" .. v483
			v489.LayoutOrder = v483
			v489.Size = UDim2.fromOffset(300, 0)
			v489.AutomaticSize = Enum.AutomaticSize.Y
			local v490 = Instance.new("UIPadding", v489)
			local v491 = UDim.new(0, 16)
			local v492 = UDim.new(0, 16)
			v490.PaddingLeft = v491
			v490.PaddingRight = v492
			local v493 = UDim.new(0, 10)
			local v494 = UDim.new(0, 14)
			v490.PaddingTop = v493
			v490.PaddingBottom = v494
			local v495 = Instance.new("UIListLayout", v489)
			v495.Padding = UDim.new(0, 4)
			v495.SortOrder = Enum.SortOrder.LayoutOrder
			local v496 = v_u_10.teks
			local v497
			if type(v_u_484) == "table" then
				local v498 = v_u_484.s
				if type(v498) == "table" then
					local v499 = v_u_484.s.dari
					if type(v499) == "string" then
						local v500 = v_u_484.s.isi
						if type(v500) == "string" then
							v497 = v_u_484.s
						else
							v497 = nil
						end
					else
						v497 = nil
					end
				else
					v497 = v_u_10.CHAT[v_u_484.k]
				end
			else
				v497 = nil
			end
			local v501 = v496(v489, not v497 or v_u_484.s and v_u_11.t(v497.dari) or v497.dari, "Coret", 20, v_u_18.Accent, "Nama")
			v501.Size = UDim2.new(1, 0, 0, 24)
			v501.TextXAlignment = Enum.TextXAlignment.Left
			v501.LayoutOrder = 1
			v501:SetAttribute("TanpaTerjemah", true)
			local v502 = v_u_10.teks(v489, v_u_317(v_u_484), "Isi", 19, v_u_18.Ink, "Teks")
			v502.Size = UDim2.new(1, 0, 0, 0)
			v502.AutomaticSize = Enum.AutomaticSize.Y
			v502.TextWrapped = true
			v502.TextXAlignment = Enum.TextXAlignment.Left
			v502.LayoutOrder = 2
			v502:SetAttribute("TanpaTerjemah", true)
			local v503 = v_u_10.teks(v489, v_u_244(v_u_484.t), "Isi", 17, v_u_18.Ink, "Waktu")
			v503.Size = UDim2.new(1, 0, 0, 18)
			v503.TextXAlignment = Enum.TextXAlignment.Left
			v503.TextTransparency = 0.45
			v503.LayoutOrder = 3
			v503:SetAttribute("TanpaTerjemah", true)
			if not (v485.tombol and v_u_484.a) then
				continue
			end
			local v504 = v_u_10.iris(v_u_10.sprite("KartuToska", v489, "ImageButton"), "KartuToska")
			v504.Name = "Aksi"
			v504.Size = UDim2.fromOffset(210, 46)
			v504.LayoutOrder = 4
			v504.Selectable = true
			local v505 = v_u_10.teks(v504, v_u_11.t(v485.tombol), "Label", 18, v_u_18.Ink, "Label")
			v505.Size = UDim2.fromScale(1, 1)
			v505:SetAttribute("TanpaTerjemah", true)
			local v_u_506 = Instance.new("UIScale", v504)
			v504.MouseEnter:Connect(function()
				-- upvalues: (copy) v_u_506, (ref) v_u_7
				v_u_7:Create(v_u_506, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["Scale"] = 1.05
				}):Play()
			end)
			v504.MouseLeave:Connect(function()
				-- upvalues: (copy) v_u_506, (ref) v_u_7
				v_u_7:Create(v_u_506, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["Scale"] = 1
				}):Play()
			end)
			v504.Activated:Connect(function()
				-- upvalues: (ref) v_u_353, (copy) v_u_484
				v_u_353(v_u_484.a)
			end)
		end
		v_u_474 = true
		task.defer(v_u_478)
		task.delay(0.6, function()
			-- upvalues: (ref) v_u_474
			v_u_474 = false
		end)
	end
	v_u_11.berubah:Connect(function()
		-- upvalues: (ref) v_u_299, (ref) v_u_307
		if v_u_299 == "Chat" then
			v_u_307()
		end
	end)
	function v469.segar()
		-- upvalues: (ref) v_u_307, (ref) v_u_305
		v_u_307()
		v_u_305:FireServer("baca")
	end
	return v469
end
v_u_305.OnClientEvent:Connect(function(p507, p508)
	-- upvalues: (copy) v_u_11, (ref) v_u_306, (copy) v_u_10, (copy) v_u_45, (copy) v_u_46, (copy) v_u_317, (ref) v_u_307, (ref) v_u_299, (ref) v_u_301, (copy) v_u_305, (copy) v_u_15, (copy) v_u_151, (ref) v_u_300, (copy) v_u_393
	if p507 == "semua" and type(p508) == "table" then
		for _, v509 in ipairs(p508) do
			if type(v509) ~= "table" then
				continue
			end
			local v510 = v509.s
			if type(v510) ~= "table" then
				continue
			end
			local v511 = v509.s.en
			if type(v511) ~= "table" then
				continue
			end
			v_u_11.tambah(v509.s.en)
		end
		v_u_306 = p508
		local v512 = v_u_306[#v_u_306]
		if v512 then
			local v513
			if type(v512) == "table" then
				local v514 = v512.s
				if type(v514) == "table" then
					local v515 = v512.s.dari
					if type(v515) == "string" then
						local v516 = v512.s.isi
						if type(v516) == "string" then
							v513 = v512.s
						else
							v513 = nil
						end
					else
						v513 = nil
					end
				else
					v513 = v_u_10.CHAT[v512.k]
				end
			else
				v513 = nil
			end
			if v513 then
				local v517 = v_u_45
				local v518
				if type(v512) == "table" then
					local v519 = v512.s
					if type(v519) == "table" then
						local v520 = v512.s.dari
						if type(v520) == "string" then
							local v521 = v512.s.isi
							if type(v521) == "string" then
								v518 = v512.s
							else
								v518 = nil
							end
						else
							v518 = nil
						end
					else
						v518 = v_u_10.CHAT[v512.k]
					end
				else
					v518 = nil
				end
				v517.Text = not v518 or v512.s and v_u_11.t(v518.dari) or v518.dari
				v_u_46:SetAttribute("TanpaTerjemah", true)
				v_u_46.Text = v_u_317(v512)
			end
		end
		if v_u_307 and v_u_299 == "Chat" then
			v_u_307()
			return
		end
	elseif p507 == "baru" and type(p508) == "table" then
		local v522
		if type(p508) == "table" then
			local v523 = p508.s
			if type(v523) == "table" then
				local v524 = p508.s.dari
				if type(v524) == "string" then
					local v525 = p508.s.isi
					if type(v525) == "string" then
						v522 = p508.s
					else
						v522 = nil
					end
				else
					v522 = nil
				end
			else
				v522 = v_u_10.CHAT[p508.k]
			end
		else
			v522 = nil
		end
		if v522 then
			if type(p508) == "table" then
				local v526 = p508.s
				if type(v526) == "table" then
					local v527 = p508.s.en
					if type(v527) == "table" then
						v_u_11.tambah(p508.s.en)
					end
				end
			end
			local v528 = v_u_306
			table.insert(v528, p508)
			while #v_u_306 > v_u_10.CHAT_MAKS do
				table.remove(v_u_306, 1)
			end
			local v529 = v_u_306[#v_u_306]
			if v529 then
				local v530
				if type(v529) == "table" then
					local v531 = v529.s
					if type(v531) == "table" then
						local v532 = v529.s.dari
						if type(v532) == "string" then
							local v533 = v529.s.isi
							if type(v533) == "string" then
								v530 = v529.s
							else
								v530 = nil
							end
						else
							v530 = nil
						end
					else
						v530 = v_u_10.CHAT[v529.k]
					end
				else
					v530 = nil
				end
				if v530 then
					local v534 = v_u_45
					local v535
					if type(v529) == "table" then
						local v536 = v529.s
						if type(v536) == "table" then
							local v537 = v529.s.dari
							if type(v537) == "string" then
								local v538 = v529.s.isi
								if type(v538) == "string" then
									v535 = v529.s
								else
									v535 = nil
								end
							else
								v535 = nil
							end
						else
							v535 = v_u_10.CHAT[v529.k]
						end
					else
						v535 = nil
					end
					v534.Text = not v535 or v529.s and v_u_11.t(v535.dari) or v535.dari
					v_u_46:SetAttribute("TanpaTerjemah", true)
					v_u_46.Text = v_u_317(v529)
				end
			end
			if v_u_301 and v_u_299 == "Chat" then
				v_u_307()
				v_u_305:FireServer("baca")
				return
			end
			if v_u_15:GetAttribute("Set_HpSenyap") then
				return
			end
			if v_u_301 then
				local v539 = v_u_151
				local v540
				if type(p508) == "table" then
					local v541 = p508.s
					if type(v541) == "table" then
						local v542 = p508.s.dari
						if type(v542) == "string" then
							local v543 = p508.s.isi
							if type(v543) == "string" then
								v540 = p508.s
							else
								v540 = nil
							end
						else
							v540 = nil
						end
					else
						v540 = v_u_10.CHAT[p508.k]
					end
				else
					v540 = nil
				end
				v539((not v540 or p508.s and v_u_11.t(v540.dari) or v540.dari) .. ": " .. v_u_317(p508))
				return
			end
			if v_u_300.Enabled then
				local v544 = v_u_393
				local v545
				if type(p508) == "table" then
					local v546 = p508.s
					if type(v546) == "table" then
						local v547 = p508.s.dari
						if type(v547) == "string" then
							local v548 = p508.s.isi
							if type(v548) == "string" then
								v545 = p508.s
							else
								v545 = nil
							end
						else
							v545 = nil
						end
					else
						v545 = v_u_10.CHAT[p508.k]
					end
				else
					v545 = nil
				end
				v544(not v545 or p508.s and v_u_11.t(v545.dari) or v545.dari, v_u_317(p508), "Chat")
			end
		end
	end
end)
v_u_11.berubah:Connect(v372)
task.spawn(function()
	-- upvalues: (copy) v_u_15, (copy) v_u_305
	while not v_u_15:GetAttribute("DataSiap") do
		v_u_15:GetAttributeChangedSignal("DataSiap"):Wait()
	end
	v_u_305:FireServer("minta")
end)
local v_u_549 = v_u_5:WaitForChild("Remotes"):WaitForChild("SimpanSetelan")
local v_u_550 = {
	["Bata"] = nil,
	["Toska"] = nil,
	["Polos"] = "",
	["Bata"] = v_u_10.BATA,
	["Toska"] = v_u_10.BATA_TOSKA
}
v_u_15:GetAttributeChangedSignal("Set_HpWallpaper"):Connect(function() -- name: segarWallpaper
	-- upvalues: (copy) v_u_15, (copy) v_u_26, (copy) v_u_550, (copy) v_u_10
	v_u_26.Image = v_u_550[v_u_15:GetAttribute("Set_HpWallpaper")] or v_u_10.BATA
end)
v_u_26.Image = v_u_550[v_u_15:GetAttribute("Set_HpWallpaper")] or v_u_10.BATA
function v_u_202.Atur()
	-- upvalues: (copy) v_u_214, (copy) v_u_18, (copy) v_u_10, (copy) v_u_550, (copy) v_u_15, (copy) v_u_549, (copy) v_u_7, (copy) v_u_11, (copy) v_u_5, (copy) v_u_14
	local v551 = v_u_214("Atur", "ATUR")
	local v_u_552 = Instance.new("ScrollingFrame")
	v_u_552.Name = "Gulir"
	v_u_552.Size = UDim2.fromScale(1, 1)
	v_u_552.BackgroundTransparency = 1
	v_u_552.BorderSizePixel = 0
	v_u_552.ScrollBarThickness = 5
	v_u_552.ScrollBarImageColor3 = v_u_18.Paper
	v_u_552.CanvasSize = UDim2.fromOffset(0, 640)
	v_u_552.ScrollingDirection = Enum.ScrollingDirection.Y
	v_u_552.Selectable = false
	v_u_552.Parent = v551.isi
	local function v557(p553, p554, p555) -- name: judulBagian
		-- upvalues: (ref) v_u_10, (copy) v_u_552, (ref) v_u_18
		local v556 = v_u_10.teks(p555 or v_u_552, p553, "Label", 20, v_u_18.Accent2, "Bagian")
		v556.Position = UDim2.fromOffset(24, p554)
		v556.Size = UDim2.fromOffset(320, 24)
		v556.TextXAlignment = Enum.TextXAlignment.Left
		return v556
	end
	v557("WALLPAPER", 0)
	local v_u_558 = {}
	for v559, v_u_560 in ipairs({
		{ "Bata", "BATA" },
		{ "Toska", "TOSKA" },
		{ "Polos", "POLOS" }
	}) do
		local v_u_561 = Instance.new("ImageButton")
		v_u_561.Name = "Wall" .. v_u_560[1]
		v_u_561.AutoButtonColor = false
		v_u_561.Image = v_u_550[v_u_560[1]]
		v_u_561.ScaleType = Enum.ScaleType.Tile
		v_u_561.TileSize = UDim2.fromOffset(64, 64)
		v_u_561.BackgroundColor3 = v_u_18.Ground
		v_u_561.Position = UDim2.fromOffset(24 + (v559 - 1) * 112, 30)
		v_u_561.Size = UDim2.fromOffset(98, 76)
		v_u_561.Selectable = true
		v_u_561.Parent = v_u_552
		Instance.new("UICorner", v_u_561).CornerRadius = UDim.new(0, 14)
		local v_u_562 = Instance.new("UIStroke", v_u_561)
		v_u_562.Color = v_u_18.Paper
		v_u_562.Thickness = 4
		v_u_562.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		local v563 = v_u_10.teks(v_u_561, v_u_560[2], "Label", 18, v_u_18.Paper, "Label")
		v563.Size = UDim2.fromScale(1, 1)
		v563.TextStrokeColor3 = v_u_18.Ink
		v563.TextStrokeTransparency = 0.2
		v_u_561.Activated:Connect(function()
			-- upvalues: (copy) v_u_560, (ref) v_u_15, (ref) v_u_549
			local v564 = v_u_560[1]
			v_u_15:SetAttribute("Set_HpWallpaper", v564)
			v_u_549:FireServer("HpWallpaper", v564)
		end)
		local function v566()
			-- upvalues: (ref) v_u_15, (copy) v_u_560, (copy) v_u_562, (copy) v_u_561
			local v565 = (v_u_15:GetAttribute("Set_HpWallpaper") or "Bata") == v_u_560[1]
			v_u_562.Transparency = v565 and 0 or 1
			v_u_561.Rotation = v565 and -2 or 0
		end
		table.insert(v_u_558, v566)
	end
	local function v585(p567, p568, p569, p_u_570, p571) -- name: sakelar
		-- upvalues: (ref) v_u_10, (copy) v_u_552, (ref) v_u_18, (ref) v_u_15, (ref) v_u_549, (copy) v_u_558, (ref) v_u_7, (ref) v_u_11
		local v572 = v_u_10.iris(v_u_10.sprite("KartuGelap", p571 or v_u_552, "ImageButton"), "KartuGelap")
		v572.Name = "Sakelar" .. p_u_570
		v572.Position = UDim2.fromOffset(20, p567)
		v572.Size = UDim2.fromOffset(330, 80)
		v572.Selectable = true
		local v573 = v_u_10.teks(v572, p568, "Label", 21, v_u_18.Paper, "Judul")
		v573.Position = UDim2.fromOffset(18, 8)
		v573.Size = UDim2.new(1, -110, 0, 24)
		v573.TextXAlignment = Enum.TextXAlignment.Left
		local v574 = v_u_10.teks(v572, p569, "Isi", 18, v_u_18.Paper, "Ket")
		v574.Position = UDim2.fromOffset(18, 33)
		v574.Size = UDim2.new(1, -110, 0, 40)
		v574.TextXAlignment = Enum.TextXAlignment.Left
		v574.TextYAlignment = Enum.TextYAlignment.Top
		v574.TextWrapped = true
		v574.TextTransparency = 0.3
		local v_u_575 = v_u_10.iris(v_u_10.sprite("SliderJalur", v572), "SliderJalur")
		v_u_575.AnchorPoint = Vector2.new(1, 0.5)
		v_u_575.Position = UDim2.new(1, -20, 0.5, 0)
		v_u_575.Size = UDim2.fromOffset(64, 26)
		local v_u_576 = v_u_10.sprite("SliderKenop", v_u_575, nil, 36, 36)
		v_u_576.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_576.ZIndex = 2
		local v_u_577 = v_u_10.teks(v572, "", "Label", 16, v_u_18.Paper, "Status")
		v_u_577.AnchorPoint = Vector2.new(0.5, 0)
		v_u_577.Position = UDim2.new(1, -52, 0.5, 15)
		v_u_577.Size = UDim2.fromOffset(64, 16)
		v_u_577:SetAttribute("TanpaTerjemah", true)
		v572.Activated:Connect(function()
			-- upvalues: (copy) p_u_570, (ref) v_u_15, (ref) v_u_549
			local v578 = p_u_570
			local v579 = not v_u_15:GetAttribute("Set_" .. p_u_570)
			v_u_15:SetAttribute("Set_" .. v578, v579)
			v_u_549:FireServer(v578, v579)
		end)
		local v580 = v_u_558
		local function v584()
			-- upvalues: (ref) v_u_15, (copy) p_u_570, (copy) v_u_576, (ref) v_u_7, (copy) v_u_575, (ref) v_u_18, (copy) v_u_577, (ref) v_u_11
			local v581 = v_u_15:GetAttribute("Set_" .. p_u_570) == true
			local v582 = v_u_576
			local v583 = {
				["Position"] = UDim2.new(v581 and 1 or 0, v581 and -12 or 12, 0.5, 0)
			}
			v_u_7:Create(v582, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v583):Play()
			v_u_575.ImageColor3 = v581 and v_u_18.Accent2 or Color3.new(1, 1, 1)
			v_u_577.Text = v_u_11.t(v581 and "NYALA" or "MATI")
		end
		table.insert(v580, v584)
		return v572
	end
	v557("SETELAN", 126)
	v585(156, "HP kelihatan di tangan", "Pemain lain lihat kamu main HP.", "HpTampil")
	v585(242, "Jangan ganggu", "Pesan Bang Jali masuk tanpa notif.", "HpSenyap")
	v585(328, "Boombox orang lain", "Dengar lagu dari boombox pemain lain.", "BoomboxOrang")
	v557("BAHASA", 418)
	for v586, v_u_587 in ipairs({
		{ "id", "INDONESIA" },
		{ "en", "ENGLISH" }
	}) do
		local v_u_588 = v_u_10.iris(v_u_10.sprite("KartuGelap", v_u_552, "ImageButton"), "KartuGelap")
		v_u_588.Name = "Bahasa" .. v_u_587[1]
		v_u_588.Position = UDim2.fromOffset(20 + (v586 - 1) * 168, 446)
		v_u_588.Size = UDim2.fromOffset(158, 48)
		v_u_588.Selectable = true
		local v_u_589 = v_u_10.teks(v_u_588, v_u_587[2], "Label", 18, v_u_18.Paper, "Label")
		v_u_589.Size = UDim2.fromScale(1, 1)
		v_u_589:SetAttribute("TanpaTerjemah", true)
		v_u_588.Activated:Connect(function()
			-- upvalues: (copy) v_u_587, (ref) v_u_15, (ref) v_u_549
			local v590 = v_u_587[1]
			v_u_15:SetAttribute("Set_Bahasa", v590)
			v_u_549:FireServer("Bahasa", v590)
		end)
		local function v592()
			-- upvalues: (ref) v_u_11, (copy) v_u_587, (ref) v_u_10, (copy) v_u_588, (copy) v_u_589, (ref) v_u_18
			local v591 = v_u_11.kode() == v_u_587[1]
			v_u_10.ganti(v_u_588, v591 and "KartuToska" or "KartuGelap")
			v_u_589.TextColor3 = v591 and v_u_18.Ink or v_u_18.Paper
		end
		table.insert(v_u_558, v592)
	end
	local v_u_593 = v_u_10.teks(v_u_552, "Buka HP: tombol P (PC) atau D-pad atas (gamepad).", "Isi", 18, v_u_18.Paper, "Info")
	v_u_593.Position = UDim2.fromOffset(24, 504)
	v_u_593.Size = UDim2.new(1, -48, 0, 40)
	v_u_593.TextWrapped = true
	v_u_593.TextXAlignment = Enum.TextXAlignment.Left
	v_u_593.TextTransparency = 0.35
	local v_u_594 = require(v_u_5:WaitForChild("BadutData"))
	local v_u_595 = Instance.new("Frame")
	v_u_595.Name = "Badut"
	v_u_595.BackgroundTransparency = 1
	v_u_595.Position = UDim2.fromOffset(0, 504)
	v_u_595.Size = UDim2.new(1, 0, 0, 358)
	v_u_595.Visible = false
	v_u_595.Parent = v_u_552
	v557("BADUT JALANAN", 0, v_u_595)
	for v596, v_u_597 in ipairs(v_u_594.TINGKAT) do
		local v_u_598 = v_u_10.iris(v_u_10.sprite("KartuGelap", v_u_595, "ImageButton"), "KartuGelap")
		v_u_598.Name = "Tingkat" .. v_u_597.id
		v_u_598.Position = UDim2.fromOffset(20 + (v596 - 1) % 2 * 168, 28 + (v596 - 1) // 2 * 56)
		v_u_598.Size = UDim2.fromOffset(158, 48)
		v_u_598.Selectable = true
		local v_u_599 = v_u_10.teks(v_u_598, string.upper(v_u_597.id), "Label", 18, v_u_18.Paper, "Label")
		v_u_599.Size = UDim2.fromScale(1, 1)
		v_u_598.Activated:Connect(function()
			-- upvalues: (copy) v_u_597, (ref) v_u_15, (ref) v_u_549
			local v600 = v_u_597.id
			v_u_15:SetAttribute("Set_BadutTingkat", v600)
			v_u_549:FireServer("BadutTingkat", v600)
		end)
		local function v602()
			-- upvalues: (copy) v_u_594, (ref) v_u_15, (copy) v_u_597, (ref) v_u_10, (copy) v_u_598, (copy) v_u_599, (ref) v_u_18
			local v601 = v_u_594.tingkat(v_u_15:GetAttribute("Set_BadutTingkat")).id == v_u_597.id
			v_u_10.ganti(v_u_598, v601 and "KartuToska" or "KartuGelap")
			v_u_599.TextColor3 = v601 and v_u_18.Ink or v_u_18.Paper
		end
		table.insert(v_u_558, v602)
	end
	local v_u_603 = {
		["Mudah"] = "Not pelan, penonton nggak bisa bubar. Uang x%s.",
		["Sedang"] = "Pas buat mulai. Uang x%s.",
		["Sulit"] = "Not lebih cepat, harus lebih pas. Uang x%s.",
		["Ahli"] = "Paling cepat, harus pas banget. Uang x%s. Bintang emas cuma bisa di sini."
	}
	local v_u_604 = v_u_10.teks(v_u_595, "", "Isi", 18, v_u_18.Paper, "KetTingkat")
	v_u_604.Position = UDim2.fromOffset(24, 138)
	v_u_604.Size = UDim2.new(1, -48, 0, 44)
	v_u_604.TextWrapped = true
	v_u_604.TextXAlignment = Enum.TextXAlignment.Left
	v_u_604.TextYAlignment = Enum.TextYAlignment.Top
	v_u_604.TextTransparency = 0.3
	v_u_604:SetAttribute("TanpaTerjemah", true)
	local function v607()
		-- upvalues: (copy) v_u_594, (ref) v_u_15, (copy) v_u_604, (ref) v_u_11, (copy) v_u_603
		local v605 = v_u_594.tingkat(v_u_15:GetAttribute("Set_BadutTingkat"))
		local v606 = string.format("%g", v605.uang)
		v_u_604.Text = v_u_11.t(v_u_603[v605.id], v_u_11.kode() == "en" and v606 and v606 or string.gsub(v606, "%.", ","))
	end
	table.insert(v_u_558, v607)
	v585(188, "Main tanpa petik", "PC: fret A S J K L, tanpa panah petik.", "BadutTanpaPetik", v_u_595)
	v585(274, "Stik gitar", "Pakai gitar mainan yang dicolok sebagai gamepad.", "BadutStikGitar", v_u_595)
	local function v611()
		-- upvalues: (ref) v_u_15, (ref) v_u_14, (copy) v_u_594, (copy) v_u_595, (copy) v_u_593, (copy) v_u_552
		local v608 = v_u_15.Character
		local v609 = v_u_14.terbuka(v_u_594.RILIS)
		if v609 then
			if v_u_15:GetAttribute("BadutKenal") == true then
				v609 = true
			elseif v608 == nil then
				v609 = false
			else
				v609 = v608:GetAttribute("Badut") ~= nil
			end
		end
		v_u_595.Visible = v609
		local v610 = v609 and 872 or 504
		v_u_593.Position = UDim2.fromOffset(24, v610)
		v_u_552.CanvasSize = UDim2.fromOffset(0, v610 + 50)
	end
	table.insert(v_u_558, v611)
	local function v613() -- name: semua
		-- upvalues: (copy) v_u_558
		for _, v612 in ipairs(v_u_558) do
			v612()
		end
	end
	for _, v614 in ipairs({
		"Set_HpWallpaper",
		"Set_HpTampil",
		"Set_HpSenyap",
		"Set_BoomboxOrang",
		"Set_Bahasa",
		"Set_BadutTingkat",
		"Set_BadutTanpaPetik",
		"Set_BadutStikGitar",
		"BadutKenal"
	}) do
		v_u_15:GetAttributeChangedSignal(v614):Connect(v613)
	end
	v_u_14.nanti(v_u_594.RILIS, v613)
	v_u_5:GetAttributeChangedSignal("DevRilisTutup"):Connect(v613)
	v551.segar = v613
	return v551
end
local v_u_615 = game:GetService("CaptureService")
local v_u_616 = Instance.new("ScreenGui")
v_u_616.Name = "HpKamera"
v_u_616.ResetOnSpawn = false
v_u_616.IgnoreGuiInset = true
v_u_616.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v_u_616.DisplayOrder = 21
v_u_616.Enabled = false
v_u_616.Parent = v_u_16
local v_u_617 = Instance.new("Frame")
v_u_617.Name = "Ui"
v_u_617.BackgroundTransparency = 1
v_u_617.Size = UDim2.fromScale(1, 1)
v_u_617.Parent = v_u_616
local v_u_618 = Instance.new("Frame")
v_u_618.Name = "Kilat"
v_u_618.BackgroundColor3 = Color3.new(1, 1, 1)
v_u_618.BackgroundTransparency = 1
v_u_618.BorderSizePixel = 0
v_u_618.Size = UDim2.fromScale(1, 1)
v_u_618.ZIndex = 20
v_u_618.Parent = v_u_616
local v_u_619 = {}
local function v628(p620, p621, p622, p623, p624) -- name: kelompok
	-- upvalues: (copy) v_u_617, (copy) v_u_619
	local v625 = Instance.new("Frame")
	v625.Name = p620
	v625.BackgroundTransparency = 1
	v625.AnchorPoint = p621
	v625.Position = p622
	v625.Size = UDim2.fromOffset(p623, p624)
	v625.Parent = v_u_617
	local v626 = v_u_619
	local v627 = Instance.new
	table.insert(v626, v627("UIScale", v625))
	return v625
end
for v629, v630 in ipairs({
	{ 0, 0, 0 },
	{ 1, 0, 90 },
	{ 1, 1, 180 },
	{ 0, 1, 270 }
}) do
	local v631 = v628("Sudut" .. v629, Vector2.new(v630[1], v630[2]), UDim2.new(v630[1], v630[1] == 0 and 36 or -36, v630[2], v630[2] == 0 and 36 or -36), 80, 80)
	v_u_10.sprite("SudutBidik", v631, nil, 80, 80).Rotation = v630[3]
end
local v632 = v628("Atas", Vector2.new(0, 0), UDim2.fromOffset(28, 120), 300, 60)
local v633 = v_u_10.tombol("Kembali", v632, 56, 56)
v633.b.Selectable = true
local v634 = v_u_10.teks(v632, "KAMERA", "Judul", 36, v_u_18.Paper, "Judul")
v634.Position = UDim2.fromOffset(70, 2)
v634.Size = UDim2.fromOffset(220, 52)
v634.TextXAlignment = Enum.TextXAlignment.Left
v634.TextStrokeColor3 = v_u_18.Ink
v634.TextStrokeTransparency = 0.3
local v_u_635 = v628("Bawah", Vector2.new(0.5, 1), UDim2.new(0.5, 0, 1, -24), 700, 304)
local v640 = (function(p636, p637) -- name: barisChip
	-- upvalues: (copy) v_u_635
	local v638 = Instance.new("Frame")
	v638.Name = p636
	v638.BackgroundTransparency = 1
	v638.Position = UDim2.fromOffset(0, p637)
	v638.Size = UDim2.new(1, 0, 0, 46)
	v638.Parent = v_u_635
	local v639 = Instance.new("UIListLayout", v638)
	v639.FillDirection = Enum.FillDirection.Horizontal
	v639.HorizontalAlignment = Enum.HorizontalAlignment.Center
	v639.Padding = UDim.new(0, 8)
	v639.SortOrder = Enum.SortOrder.LayoutOrder
	return v638
end)("Gaya", 0)
local v641 = Instance.new("Frame")
v641.Name = "Filter"
v641.BackgroundTransparency = 1
v641.Position = UDim2.fromOffset(0, 54)
v641.Size = UDim2.new(1, 0, 0, 46)
v641.Parent = v_u_635
local v642 = Instance.new("UIListLayout", v641)
v642.FillDirection = Enum.FillDirection.Horizontal
v642.HorizontalAlignment = Enum.HorizontalAlignment.Center
v642.Padding = UDim.new(0, 8)
v642.SortOrder = Enum.SortOrder.LayoutOrder
local v643 = Instance.new("Frame")
v643.Name = "Zoom"
v643.BackgroundTransparency = 1
v643.AnchorPoint = Vector2.new(0.5, 0)
v643.Position = UDim2.new(0.5, 0, 0, 114)
v643.Size = UDim2.fromOffset(360, 40)
v643.Parent = v_u_635
local v644 = v_u_10.teks(v643, "ZOOM", "Label", 20, v_u_18.Paper, "Label")
v644.Size = UDim2.fromOffset(70, 40)
v644.TextStrokeColor3 = v_u_18.Ink
v644.TextStrokeTransparency = 0.3
local v_u_645 = v_u_10.iris(v_u_10.sprite("SliderJalur", v643, "ImageButton"), "SliderJalur")
v_u_645.AnchorPoint = Vector2.new(0, 0.5)
v_u_645.Position = UDim2.new(0, 80, 0.5, 0)
v_u_645.Size = UDim2.fromOffset(270, 22)
local v_u_646 = v_u_10.sprite("SliderKenop", v_u_645, "ImageButton", 40, 40)
v_u_646.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_646.Position = UDim2.fromScale(0, 0.5)
v_u_646.ZIndex = 2
local v_u_647 = v_u_10.tombol("Shutter", v_u_635, 116, 116)
v_u_647.b.AnchorPoint = Vector2.new(0.5, 1)
v_u_647.b.Position = UDim2.fromScale(0.5, 1)
v_u_647.b.Selectable = true
local v648 = v_u_10.sprite("GantiKamera", v_u_635, "ImageButton", 64, 64)
v648.AnchorPoint = Vector2.new(0.5, 0.5)
v648.Position = UDim2.new(0.5, 150, 1, -58)
v648.Selectable = true
local v_u_649 = v_u_10.teks(v_u_635, "SELFIE", "Label", 18, v_u_18.Paper, "GantiLabel")
v_u_649.AnchorPoint = Vector2.new(0.5, 0)
v_u_649.Position = UDim2.new(0.5, 150, 1, -22)
v_u_649.Size = UDim2.fromOffset(100, 20)
v_u_649.TextStrokeColor3 = v_u_18.Ink
v_u_649.TextStrokeTransparency = 0.3
local v_u_650 = Instance.new("ImageLabel")
v_u_650.Name = "Pratinjau"
v_u_650.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_650.Position = UDim2.new(0.5, -160, 1, -58)
v_u_650.Size = UDim2.fromOffset(112, 64)
v_u_650.BackgroundColor3 = v_u_18.Ground
v_u_650.ScaleType = Enum.ScaleType.Crop
v_u_650.Rotation = -5
v_u_650.Visible = false
v_u_650.Parent = v_u_635
local v651 = Instance.new("UIStroke", v_u_650)
v651.Color = v_u_18.Paper
v651.Thickness = 4
local v_u_652 = v_u_10.iris(v_u_10.sprite("KartuGelap", v_u_617), "KartuGelap")
v_u_652.AnchorPoint = Vector2.new(0.5, 0)
v_u_652.Position = UDim2.new(0.5, 0, 0, 120)
v_u_652.Size = UDim2.fromOffset(360, 64)
v_u_652.Visible = false
local v653 = Instance.new
table.insert(v_u_619, v653("UIScale", v_u_652))
local v_u_654 = v_u_10.teks(v_u_652, "", "Isi", 19, v_u_18.Paper, "Teks")
v_u_654.Size = UDim2.fromScale(1, 1)
v_u_654.TextWrapped = true
v_u_654:SetAttribute("TanpaTerjemah", true)
local v655 = 0
v_u_13.ikut(function(p656)
	-- upvalues: (copy) v_u_619
	for _, v657 in ipairs(v_u_619) do
		v657.Scale = p656
	end
end)
local v_u_658 = Instance.new("ColorCorrectionEffect")
v_u_658.Name = "HpFilter"
v_u_658.Enabled = false
local v_u_659 = {}
local v_u_660 = 1
local function v_u_671(p661) -- name: pakaiFilter
	-- upvalues: (ref) v_u_660, (copy) v_u_10, (copy) v_u_658, (copy) v_u_659, (copy) v_u_18
	v_u_660 = p661
	local v662 = v_u_10.FILTER[p661]
	local v663 = v_u_658
	local v664 = v_u_658
	local v665 = v_u_658
	local v666 = v662.sat or 0
	local v667 = v662.kontras or 0
	local v668 = v662.terang or 0
	v663.Saturation = v666
	v664.Contrast = v667
	v665.Brightness = v668
	v_u_658.TintColor = v662.warna or Color3.new(1, 1, 1)
	v_u_658.Enabled = p661 > 1
	for v669, v670 in ipairs(v_u_659) do
		v_u_10.ganti(v670.b, v669 == p661 and "KartuToska" or "KartuGelap")
		v670.l.TextColor3 = v669 == p661 and v_u_18.Ink or v_u_18.Paper
	end
end
local v_u_672 = v655
for v_u_673, v674 in ipairs(v_u_10.FILTER) do
	local v675 = v_u_10.iris(v_u_10.sprite("KartuGelap", v641, "ImageButton"), "KartuGelap")
	v675.Name = "Filter" .. v_u_673
	v675.LayoutOrder = v_u_673
	v675.Size = UDim2.fromOffset(112, 44)
	v675.Selectable = true
	local v676 = v_u_10.teks(v675, v674.nama, "Label", 17, v_u_18.Paper, "Label")
	v676.Size = UDim2.fromScale(1, 1)
	v675.Activated:Connect(function()
		-- upvalues: (copy) v_u_671, (copy) v_u_673
		v_u_671(v_u_673)
	end)
	v_u_659[v_u_673] = {
		["b"] = v675,
		["l"] = v676
	}
end
local v_u_677 = {}
local v_u_678 = 1
local function v_u_684(p679) -- name: pilihGaya
	-- upvalues: (ref) v_u_678, (copy) v_u_10, (copy) v_u_17, (copy) v_u_677, (copy) v_u_18
	local v680 = p679 == v_u_678 and p679 ~= 1 and 1 or p679
	v_u_678 = v680
	local v681 = v_u_10.GAYA[v680]
	v_u_17:FireServer("gaya", v681.sendi and v681.id or nil)
	for v682, v683 in ipairs(v_u_677) do
		v_u_10.ganti(v683.b, v682 == v680 and "KartuToska" or "KartuGelap")
		v683.l.TextColor3 = v682 == v680 and v_u_18.Ink or v_u_18.Paper
	end
end
local v_u_685 = v_u_678
for v_u_686, v687 in ipairs(v_u_10.GAYA) do
	local v688 = v_u_10.iris(v_u_10.sprite("KartuGelap", v640, "ImageButton"), "KartuGelap")
	v688.Name = "Gaya" .. v687.id
	v688.LayoutOrder = v_u_686
	v688.Size = UDim2.fromOffset(92, 44)
	v688.Selectable = true
	local v689 = v_u_10.teks(v688, v687.nama, "Label", 17, v_u_18.Paper, "Label")
	v689.Size = UDim2.fromScale(1, 1)
	v688.Activated:Connect(function()
		-- upvalues: (copy) v_u_684, (copy) v_u_686
		v_u_684(v_u_686)
	end)
	v_u_677[v_u_686] = {
		["b"] = v688,
		["l"] = v689
	}
end
local v690 = workspace.CurrentCamera
local v_u_691 = 70
local v692 = 0
local v_u_693 = v690
local v_u_694 = v692
local v_u_695 = false
for _, v696 in ipairs({ v_u_645, v_u_646 }) do
	v696.InputBegan:Connect(function(p697)
		-- upvalues: (ref) v_u_695, (copy) v_u_645, (ref) v_u_694, (copy) v_u_646, (ref) v_u_693
		if p697.UserInputType == Enum.UserInputType.MouseButton1 or p697.UserInputType == Enum.UserInputType.Touch then
			v_u_695 = true
			local v698 = p697.Position.X - v_u_645.AbsolutePosition.X
			local v699 = v_u_645.AbsoluteSize.X
			local v700 = v698 / math.max(1, v699)
			v_u_694 = math.clamp(v700, 0, 1)
			v_u_646.Position = UDim2.fromScale(v_u_694, 0.5)
			v_u_693.FieldOfView = 70 - v_u_694 * 50
		end
	end)
end
v9.InputChanged:Connect(function(p701)
	-- upvalues: (ref) v_u_695, (copy) v_u_645, (ref) v_u_694, (copy) v_u_646, (ref) v_u_693
	if v_u_695 and (p701.UserInputType == Enum.UserInputType.MouseMovement or p701.UserInputType == Enum.UserInputType.Touch) then
		local v702 = p701.Position.X - v_u_645.AbsolutePosition.X
		local v703 = v_u_645.AbsoluteSize.X
		local v704 = v702 / math.max(1, v703)
		v_u_694 = math.clamp(v704, 0, 1)
		v_u_646.Position = UDim2.fromScale(v_u_694, 0.5)
		v_u_693.FieldOfView = 70 - v_u_694 * 50
	end
end)
v9.InputEnded:Connect(function(p705)
	-- upvalues: (ref) v_u_695
	if p705.UserInputType == Enum.UserInputType.MouseButton1 or p705.UserInputType == Enum.UserInputType.Touch then
		v_u_695 = false
	end
end)
local v_u_706 = false
local function v_u_710() -- name: selfieMati
	-- upvalues: (ref) v_u_706, (copy) v_u_6, (ref) v_u_693, (copy) v_u_15
	if v_u_706 then
		v_u_706 = false
		v_u_6:UnbindFromRenderStep("HpSelfie")
		v_u_693.CameraType = Enum.CameraType.Custom
		local v707 = v_u_15.Character
		if v707 then
			v707 = v_u_15.Character:FindFirstChild("HumanoidRootPart")
		end
		if v707 then
			v_u_693.CFrame = CFrame.lookAt((v707.CFrame * CFrame.new(0, 3, 10)).Position, v707.Position + Vector3.new(0, 1.5, 0))
		end
		local v708 = v_u_15.Character
		if v708 then
			v708 = v_u_15.Character:FindFirstChild("HpPegang")
		end
		if v708 then
			for _, v709 in ipairs(v708:GetChildren()) do
				if not v709:IsA("BasePart") then
					continue
				end
				v709.LocalTransparencyModifier = 0
			end
		end
	end
end
v648.Activated:Connect(function()
	-- upvalues: (ref) v_u_706, (copy) v_u_710, (ref) v_u_693, (copy) v_u_6, (copy) v_u_15, (copy) v_u_649, (copy) v_u_11
	if v_u_706 then
		v_u_710()
	elseif not v_u_706 then
		v_u_706 = true
		v_u_693.CameraType = Enum.CameraType.Scriptable
		v_u_6:BindToRenderStep("HpSelfie", Enum.RenderPriority.Camera.Value + 1, function()
			-- upvalues: (ref) v_u_15, (ref) v_u_693
			local v711 = v_u_15.Character
			if v711 then
				v711 = v_u_15.Character:FindFirstChild("Head")
			end
			if v711 then
				local v712 = v711.CFrame
				local v713 = v712.Position + v712.LookVector * 4.6 - v712.RightVector * 0.7 + Vector3.new(0, 0.9, 0)
				v_u_693.CFrame = CFrame.lookAt(v713, v712.Position - Vector3.new(0, 0.3, 0))
				local v714 = v_u_15.Character:FindFirstChild("HpPegang")
				if v714 then
					for _, v715 in ipairs(v714:GetChildren()) do
						if not v715:IsA("BasePart") then
							continue
						end
						v715.LocalTransparencyModifier = 1
					end
				end
			end
		end)
	end
	v_u_649.Text = v_u_11.t(v_u_706 and "BELAKANG" or "SELFIE")
end)
local v_u_716 = false
local v_u_717 = false
local v_u_718 = {}
local function v_u_730(p_u_719) -- name: selesaiJepret
	-- upvalues: (ref) v_u_717, (copy) v_u_617, (copy) v_u_618, (copy) v_u_7, (ref) v_u_672, (copy) v_u_654, (copy) v_u_11, (copy) v_u_652, (copy) v_u_650, (copy) v_u_615
	if v_u_717 then
		v_u_717 = false
		v_u_617.Visible = true
		v_u_618.BackgroundTransparency = 0.1
		v_u_7:Create(v_u_618, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["BackgroundTransparency"] = 1
		}):Play()
		if p_u_719 then
			v_u_650.Image = typeof(p_u_719) == "string" and p_u_719 and p_u_719 or ""
			local function v720()
				-- upvalues: (ref) v_u_650, (copy) p_u_719
				v_u_650.ImageContent = Content.fromUri(p_u_719)
			end
			pcall(v720)
			v_u_650.Visible = true
			v_u_650.Size = UDim2.fromOffset(160, 90)
			local v721 = v_u_650
			local v722 = {
				["Size"] = UDim2.fromOffset(112, 64)
			}
			local v723 = Enum.EasingStyle.Back
			v_u_7:Create(v721, TweenInfo.new(0.3, v723 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v722):Play()
			local function v727()
				-- upvalues: (ref) v_u_615, (copy) p_u_719, (ref) v_u_672, (ref) v_u_654, (ref) v_u_11, (ref) v_u_652
				v_u_615:PromptSaveCapturesToGallery({ p_u_719 }, function(p724)
					-- upvalues: (ref) p_u_719, (ref) v_u_672, (ref) v_u_654, (ref) v_u_11, (ref) v_u_652
					local v725
					if type(p724) == "table" then
						v725 = p724[p_u_719]
					else
						v725 = false
					end
					v_u_672 = v_u_672 + 1
					local v_u_726 = v_u_672
					v_u_654.Text = v_u_11.t(v725 and "Foto tersimpan di galeri Roblox!" or "Foto nggak disimpan.")
					v_u_652.Visible = true
					task.delay(2.5, function()
						-- upvalues: (copy) v_u_726, (ref) v_u_672, (ref) v_u_652
						if v_u_726 == v_u_672 then
							v_u_652.Visible = false
						end
					end)
				end)
			end
			if not pcall(v727) then
				v_u_672 = v_u_672 + 1
				local v_u_728 = v_u_672
				v_u_654.Text = v_u_11.t("Foto tersimpan di galeri Roblox!")
				v_u_652.Visible = true
				task.delay(2.5, function()
					-- upvalues: (copy) v_u_728, (ref) v_u_672, (ref) v_u_652
					if v_u_728 == v_u_672 then
						v_u_652.Visible = false
					end
				end)
			end
		else
			v_u_672 = v_u_672 + 1
			local v_u_729 = v_u_672
			v_u_654.Text = v_u_11.t("Kamera tidak bisa dipakai di sini.")
			v_u_652.Visible = true
			task.delay(2.5, function()
				-- upvalues: (copy) v_u_729, (ref) v_u_672, (ref) v_u_652
				if v_u_729 == v_u_672 then
					v_u_652.Visible = false
				end
			end)
		end
	else
		return
	end
end
local function v_u_735() -- name: jepret
	-- upvalues: (ref) v_u_717, (ref) v_u_716, (copy) v_u_617, (copy) v_u_6, (copy) v_u_615, (copy) v_u_730, (copy) v_u_618, (copy) v_u_7, (ref) v_u_672, (copy) v_u_654, (copy) v_u_11, (copy) v_u_652
	if not v_u_717 and v_u_716 then
		v_u_717 = true
		v_u_617.Visible = false
		v_u_6.RenderStepped:Wait()
		v_u_6.RenderStepped:Wait()
		local function v732()
			-- upvalues: (ref) v_u_615, (ref) v_u_730
			v_u_615:CaptureScreenshot(function(p731)
				-- upvalues: (ref) v_u_730
				v_u_730(p731)
			end)
		end
		if not pcall(v732) and v_u_717 then
			v_u_717 = false
			v_u_617.Visible = true
			v_u_618.BackgroundTransparency = 0.1
			v_u_7:Create(v_u_618, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["BackgroundTransparency"] = 1
			}):Play()
			v_u_672 = v_u_672 + 1
			local v_u_733 = v_u_672
			v_u_654.Text = v_u_11.t("Kamera tidak bisa dipakai di sini.")
			v_u_652.Visible = true
			task.delay(2.5, function()
				-- upvalues: (copy) v_u_733, (ref) v_u_672, (ref) v_u_652
				if v_u_733 == v_u_672 then
					v_u_652.Visible = false
				end
			end)
		end
		task.delay(4, function()
			-- upvalues: (ref) v_u_717, (ref) v_u_617, (ref) v_u_618, (ref) v_u_7, (ref) v_u_672, (ref) v_u_654, (ref) v_u_11, (ref) v_u_652
			if v_u_717 then
				if not v_u_717 then
					return
				end
				v_u_717 = false
				v_u_617.Visible = true
				v_u_618.BackgroundTransparency = 0.1
				v_u_7:Create(v_u_618, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["BackgroundTransparency"] = 1
				}):Play()
				v_u_672 = v_u_672 + 1
				local v_u_734 = v_u_672
				v_u_654.Text = v_u_11.t("Kamera tidak bisa dipakai di sini.")
				v_u_652.Visible = true
				task.delay(2.5, function()
					-- upvalues: (copy) v_u_734, (ref) v_u_672, (ref) v_u_652
					if v_u_734 == v_u_672 then
						v_u_652.Visible = false
					end
				end)
			end
		end)
	end
end
v_u_647.b.Activated:Connect(v_u_735)
v_u_182 = function()
	-- upvalues: (ref) v_u_716, (ref) v_u_693, (ref) v_u_691, (copy) v_u_658, (ref) v_u_718, (copy) v_u_16, (copy) v_u_616, (copy) v_u_617, (copy) v_u_650, (copy) v_u_649, (copy) v_u_11, (ref) v_u_694, (copy) v_u_646, (copy) v_u_671, (copy) v_u_684, (copy) v_u_2, (copy) v_u_647
	if not v_u_716 then
		v_u_716 = true
		v_u_693 = workspace.CurrentCamera
		v_u_691 = v_u_693.FieldOfView
		v_u_658.Parent = v_u_693
		v_u_718 = {}
		for _, v736 in ipairs(v_u_16:GetChildren()) do
			if not v736:IsA("ScreenGui") or (v736 == v_u_616 or (not v736.Enabled or v736.Name == "TouchGui")) then
				continue
			end
			v_u_718[v736] = true
			v736.Enabled = false
		end
		v_u_617.Visible = true
		v_u_616.Enabled = true
		v_u_650.Visible = false
		v_u_649.Text = v_u_11.t("SELFIE")
		v_u_694 = 0
		v_u_646.Position = UDim2.fromScale(v_u_694, 0.5)
		v_u_693.FieldOfView = 70 - v_u_694 * 50
		v_u_671(1)
		v_u_684(1)
		if v_u_2.SelectedObject then
			v_u_2.SelectedObject = v_u_647.b
		end
	end
end
v_u_183 = function(p737)
	-- upvalues: (ref) v_u_716, (ref) v_u_717, (copy) v_u_710, (ref) v_u_685, (copy) v_u_684, (copy) v_u_616, (copy) v_u_658, (ref) v_u_693, (ref) v_u_691, (ref) v_u_718, (copy) v_u_2, (copy) v_u_51
	if v_u_716 then
		v_u_716 = false
		v_u_717 = false
		v_u_710()
		if v_u_685 ~= 1 then
			v_u_684(1)
		end
		v_u_616.Enabled = false
		v_u_658.Enabled = false
		v_u_693.FieldOfView = v_u_691
		for v738 in pairs(v_u_718) do
			if not v738.Parent then
				continue
			end
			v738.Enabled = true
		end
		v_u_718 = {}
		if p737 and v_u_2.SelectedObject then
			v_u_2.SelectedObject = v_u_51.Kamera.b
		end
	end
end
v633.b.Activated:Connect(function()
	-- upvalues: (ref) v_u_183
	v_u_183(true)
end)
v1:BindAction("HpKameraPad", function(_, p739, p740)
	-- upvalues: (ref) v_u_716, (ref) v_u_183, (copy) v_u_735
	if not v_u_716 or p739 ~= Enum.UserInputState.Begin then
		return Enum.ContextActionResult.Pass
	end
	if p740.KeyCode == Enum.KeyCode.ButtonB then
		v_u_183(true)
	else
		v_u_735()
	end
	return Enum.ContextActionResult.Sink
end, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonR1)
v_u_15:GetAttributeChangedSignal("HpUji"):Connect(function()
	-- upvalues: (copy) v_u_15, (copy) v_u_194, (copy) v_u_201, (ref) v_u_298, (ref) v_u_230, (copy) v_u_10, (copy) v_u_684
	local v741 = v_u_15:GetAttribute("HpUji")
	if v741 == "buka" then
		v_u_194(false)
	elseif v741 == "tutup" then
		v_u_201()
	elseif v741 == "home" then
		v_u_298(true)
	elseif type(v741) == "string" and v741:sub(1, 4) == "app:" then
		v_u_230(v741:sub(5))
	elseif type(v741) == "string" and v741:sub(1, 5) == "gaya:" then
		for v742, v743 in ipairs(v_u_10.GAYA) do
			if v743.id ~= v741:sub(6) then
				continue
			end
			v_u_684(v742)
		end
	end
	v_u_15:SetAttribute("HpUji", nil)
end)
v_u_15:GetAttributeChangedSignal("HpPoseUji"):Connect(function()
	-- upvalues: (copy) v_u_15, (copy) v_u_10
	local v744 = v_u_15:GetAttribute("HpPoseUji")
	if type(v744) == "string" then
		local v745 = 0
		for v746 in v744:gmatch("[^;]+") do
			v745 = v745 + 1
			local v747 = string.split(v746, ",")
			if not v_u_10.POSE_R15[v745] or #v747 ~= 3 then
				continue
			end
			local v748 = v_u_10.POSE_R15[v745]
			local v749 = CFrame.Angles
			local v750 = v747[1]
			local v751 = tonumber(v750) or 0
			local v752 = math.rad(v751)
			local v753 = v747[2]
			local v754 = tonumber(v753) or 0
			local v755 = math.rad(v754)
			local v756 = v747[3]
			local v757 = tonumber(v756) or 0
			v748[3] = v749(v752, v755, (math.rad(v757)))
		end
	end
end)
local v_u_758 = {}
local function v_u_765(p759) -- name: daftar
	-- upvalues: (copy) v_u_10
	local v760 = p759:FindFirstChildOfClass("Humanoid")
	if not v760 then
		return nil
	end
	local v761 = v760.RigType == Enum.HumanoidRigType.R15 and v_u_10.POSE_R15 or v_u_10.POSE_R6
	local v762 = {}
	for _, v763 in ipairs(v761) do
		local v764 = p759:FindFirstChild(v763[1])
		if v764 then
			v764 = v764:FindFirstChild(v763[2])
		end
		if not (v764 and (v764:IsA("Motor6D") or v764:IsA("AnimationConstraint"))) then
			continue
		end
		table.insert(v762, { v764, v763 })
	end
	return v762
end
local function v_u_770(p_u_766) -- name: ikutKarakter
	-- upvalues: (copy) v_u_758, (copy) v_u_765
	local function v769() -- name: segar
		-- upvalues: (copy) p_u_766, (ref) v_u_758, (ref) v_u_765
		if p_u_766:GetAttribute("PegangHP") then
			local v767 = v_u_758[p_u_766]
			if v767 then
				v767.naik = true
				return
			end
			local v768 = v_u_765(p_u_766)
			if v768 then
				v_u_758[p_u_766] = {
					["alfa"] = 0,
					["naik"] = true,
					["sendi"] = nil,
					["sendi"] = v768
				}
				return
			end
		elseif v_u_758[p_u_766] then
			v_u_758[p_u_766].naik = false
		end
	end
	p_u_766:GetAttributeChangedSignal("PegangHP"):Connect(v769)
	p_u_766.AncestryChanged:Connect(function()
		-- upvalues: (copy) p_u_766, (ref) v_u_758
		if not p_u_766.Parent then
			v_u_758[p_u_766] = nil
		end
	end)
	v769()
end
local function v772(p771) -- name: ikutPemain
	-- upvalues: (copy) v_u_770
	p771.CharacterAdded:Connect(v_u_770)
	if p771.Character then
		v_u_770(p771.Character)
	end
end
v_u_4.PlayerAdded:Connect(v772)
for _, v773 in ipairs(v_u_4:GetPlayers()) do
	v772(v773)
end
local v_u_774 = {}
v_u_15:GetAttributeChangedSignal("HpGayaUji"):Connect(function()
	-- upvalues: (copy) v_u_15, (copy) v_u_10
	local v775 = v_u_15:GetAttribute("HpGayaUji")
	if type(v775) == "string" then
		local v776 = string.split(v775, "|")
		local v777 = v_u_10.GAYA_ID[v776[1]]
		if v777 then
			v777.sendi = {}
			for v778 = 2, #v776 do
				local v779, v780, v781, v782 = v776[v778]:match("(%w+)=([%-%d%.]+),([%-%d%.]+),([%-%d%.]+)")
				if not v779 then
					continue
				end
				local v783 = v777.sendi
				local v784 = CFrame.Angles
				local v785 = tonumber(v780)
				local v786 = math.rad(v785)
				local v787 = tonumber(v781)
				local v788 = math.rad(v787)
				local v789 = tonumber(v782)
				v783[v779] = v784(v786, v788, (math.rad(v789)))
			end
		end
	else
		return
	end
end)
local function v_u_794(p790, p791) -- name: sembunyikanHp
	local v792 = p790:FindFirstChild("HpPegang")
	if v792 then
		for _, v793 in ipairs(v792:GetChildren()) do
			if not v793:IsA("BasePart") then
				continue
			end
			v793.LocalTransparencyModifier = p791 and 1 or 0
		end
	end
end
local function v_u_801(p795) -- name: daftarGaya
	-- upvalues: (copy) v_u_10
	local v796 = p795:FindFirstChildOfClass("Humanoid")
	if not v796 or v796.RigType ~= Enum.HumanoidRigType.R15 then
		return nil
	end
	local v797 = {}
	for _, v798 in ipairs(v_u_10.SENDI_R15) do
		local v799 = p795:FindFirstChild(v798[1])
		if v799 then
			v799 = v799:FindFirstChild(v798[2])
		end
		if not (v799 and (v799:IsA("Motor6D") or v799:IsA("AnimationConstraint"))) then
			continue
		end
		local v800 = { v799, v798[2] }
		table.insert(v797, v800)
	end
	return {
		["alfa"] = 0,
		["sendi"] = nil,
		["sendi"] = v797
	}
end
v_u_6.Stepped:Connect(function(_, p802)
	-- upvalues: (copy) v_u_758, (copy) v_u_7, (copy) v_u_4, (copy) v_u_774, (copy) v_u_10, (copy) v_u_801, (copy) v_u_794
	for v803, v804 in pairs(v_u_758) do
		local v805 = v804.alfa + (v804.naik and p802 and p802 or -p802) / 0.25
		v804.alfa = math.clamp(v805, 0, 1)
		local v806 = v_u_7:GetValue(v804.alfa, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
		for _, v807 in ipairs(v804.sendi) do
			v807[1].Transform = v807[1].Transform:Lerp(v807[2][3], v806)
		end
		if v804.alfa > 0 or v804.naik then
			break
		end
		v_u_758[v803] = nil
	end
	for _, v808 in ipairs(v_u_4:GetPlayers()) do
		local v809 = v808.Character
		local v810
		if v809 then
			v810 = v809:GetAttribute("HpGaya")
		else
			v810 = v809
		end
		if not v810 or (v_u_774[v809] or not v_u_10.GAYA_ID[v810]) then
			continue
		end
		v_u_774[v809] = v_u_801(v809)
	end
	for v811, v812 in pairs(v_u_774) do
		local v813 = v811.Parent
		if v813 then
			v813 = v811:GetAttribute("HpGaya")
		end
		if v813 and v_u_10.GAYA_ID[v813] then
			v812.id = v813
		end
		local v814 = v811:FindFirstChild("HumanoidRootPart")
		local v815 = v814 and v814.AssemblyLinearVelocity or Vector3.new(0, 0, 0)
		local v816
		if v813 == nil then
			v816 = false
		else
			local v817 = v815.X
			local v818 = v815.Z
			v816 = Vector3.new(v817, 0, v818).Magnitude < 3
		end
		local v819 = v812.alfa + (v816 and p802 and p802 or -p802) / 0.2
		v812.alfa = math.clamp(v819, 0, 1)
		local v820 = v_u_7:GetValue(v812.alfa, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
		local v821 = v812.id
		if v821 then
			v821 = v_u_10.GAYA_ID[v812.id]
		end
		local v822 = v821 and v821.sendi or {}
		for _, v823 in ipairs(v812.sendi) do
			v823[1].Transform = v823[1].Transform:Lerp(v822[v823[2]] or CFrame.new(), v820)
		end
		local v824 = v812.alfa > 0.5
		if v824 ~= v812.sembunyi then
			v812.sembunyi = v824
			v_u_794(v811, v824)
		end
		if v811.Parent and (v813 or v812.alfa > 0) then
			break
		end
		v_u_774[v811] = nil
	end
end)
