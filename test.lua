local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer

local DIR = "AxaHub/DUMP_LAIN"
if makefolder then pcall(makefolder, "AxaHub"); pcall(makefolder, DIR) end

local keys = {
	"minta", "emis", "rongsok", "gelas", "bola", "upgrade", "rebirth",
	"hadiah", "amplop", "abuse", "ambil", "alih", "rumah", "quest",
	"cerita", "bab", "toko", "lemari", "tas", "redeem", "botol", "jimat"
}
local skip = {
	dump_BukuMisi_lua = true, dump_LBMisiKlien_lua = true, dump_LBMisiKit_lua = true,
	dump_MisiUI_lua = true, dump_MisiData_lua = true, dump_PoseMinta_lua = true,
}

local function matchKey(name)
	local lo = tostring(name or ""):lower()
	for _, k in ipairs(keys) do
		if lo:find(k, 1, true) then return true end
	end
	return false
end

local summary, seen, dumped = {}, {}, 0
local function add(s) summary[#summary + 1] = s end

local function scanRoot(root, tag)
	if not root then return end
	local ok, desc = pcall(function() return root:GetDescendants() end)
	if not ok or type(desc) ~= "table" then return end
	for _, obj in ipairs(desc) do
		local okC, cls, nm = pcall(function() return obj.ClassName, obj.Name end)
		if okC and (cls == "LocalScript" or cls == "ModuleScript") and matchKey(nm) then
			local safe = nm:gsub("[^%w_]", "_")
			local fname = "dump_" .. safe .. ".lua"
			local skipKey = "dump_" .. safe .. "_lua"
			if not seen[fname] and not skip[skipKey] then
				seen[fname] = true
				local okD, src = pcall(function() return decompile and decompile(obj) end)
				if okD and type(src) == "string" and #src > 0 then
					if writefile then pcall(writefile, DIR .. "/" .. fname, src) end
					dumped = dumped + 1
					add(("[OK %dB] %s (%s:%s)"):format(#src, fname, tag, obj:GetFullName()))
				else
					add(("[SKIP] %s (%s)"):format(nm, tostring(src)))
				end
			end
		end
	end
end

add("=== DUMP_LAIN (PENGEMIS - RONGSOK - GELASBOLA - UPGRADE/REBIRTH - AMPLOP - QUEST) ===")
scanRoot(RS, "RS")
scanRoot(LP:FindFirstChild("PlayerScripts"), "PS")
scanRoot(LP:FindFirstChild("PlayerGui"), "PG")
scanRoot(LP.Character, "CHAR")

-- Bonus: catat semua LocalScript di PlayerScripts agar ketahuan kalau ada nama unik yg belum tertangkap
add("\n=== SEMUA LOCALSCRIPT DI PLAYERSCRIPTS ===")
local ps = LP:FindFirstChild("PlayerScripts")
if ps then
	local okP, list = pcall(function() return ps:GetDescendants() end)
	if okP and type(list) == "table" then
		for _, o in ipairs(list) do
			local okC, cls, nm = pcall(function() return o.ClassName, o.Name end)
			if okC and cls == "LocalScript" then add("PS: " .. nm) end
		end
	end
end

local txt = table.concat(summary, "\n")
if writefile then pcall(writefile, DIR .. "/SUMMARY_LAIN.txt", txt) end
if setclipboard then pcall(setclipboard, txt) end
print(("[AXAHUB] Selesai! %d file disimpan di %s/ (+ SUMMARY_LAIN.txt)"):format(dumped, DIR))
