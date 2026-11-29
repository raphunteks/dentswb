local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer

local DIR = "AxaHub/DUMP_KERJA"
if makefolder then pcall(makefolder, "AxaHub"); pcall(makefolder, DIR) end

local keys = { "semir", "badut", "minta", "emis", "kerja", "karier", "misi", "botol", "ojek", "parkir" }
local function matchKey(name)
	local lo = tostring(name or ""):lower()
	for _, k in ipairs(keys) do
		if lo:find(k, 1, true) then return true end
	end
	return false
end

local summary = {}
local function add(s) summary[#summary + 1] = s end

add("=== REMOTES ===")
local remF = RS:FindFirstChild("Remotes")
if remF then
	for _, r in ipairs(remF:GetChildren()) do
		add(r.ClassName .. " : " .. r.Name)
	end
end

local seen = {}
local dumped = 0
local function scanRoot(root, tag)
	if not root then return end
	local ok, desc = pcall(function() return root:GetDescendants() end)
	if not ok or type(desc) ~= "table" then return end
	for _, obj in ipairs(desc) do
		local okC, cls, nm = pcall(function() return obj.ClassName, obj.Name end)
		if okC and (cls == "LocalScript" or cls == "ModuleScript") and matchKey(nm) then
			local fname = "dump_" .. nm:gsub("[^%w_]", "_") .. ".lua"
			if not seen[fname] then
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

add("\n=== DUMPED SCRIPTS ===")
scanRoot(RS, "RS")
scanRoot(LP:FindFirstChild("PlayerScripts"), "PS")
scanRoot(LP:FindFirstChild("PlayerGui"), "PG")
scanRoot(LP.Character, "CHAR")

local txt = table.concat(summary, "\n")
if writefile then pcall(writefile, DIR .. "/SUMMARY_KERJA.txt", txt) end
if setclipboard then pcall(setclipboard, txt) end
print(("[AXAHUB] Selesai! %d file disimpan di %s/ (+ SUMMARY_KERJA.txt)"):format(dumped, DIR))
