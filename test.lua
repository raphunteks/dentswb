local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local lp = Players.LocalPlayer

local out = {}
out[#out+1] = "=== REMOTES (Ngamen/Osu/Lagu) ==="
local remFolder = RS:FindFirstChild("Remotes")
if remFolder then
	for _, r in ipairs(remFolder:GetChildren()) do
		local ln = r.Name:lower()
		if ln:find("ngamen") or ln:find("osu") or ln:find("lagu") then
			out[#out+1] = r.ClassName .. " : " .. r.Name
		end
	end
end

local found, seen = {}, {}
local function scanRoot(root)
	if not root then return end
	for _, obj in ipairs(root:GetDescendants()) do
		if obj:IsA("LocalScript") or obj:IsA("ModuleScript") then
			local ln = obj.Name:lower()
			if (ln:find("ngamen") or ln:find("osu") or ln:find("lagu")) and not seen[obj] then
				seen[obj] = true
				table.insert(found, obj)
			end
		end
	end
end

scanRoot(lp)
scanRoot(RS)

out[#out+1] = "=== SCRIPTS DITEMUKAN (" .. #found .. ") ==="
for _, s in ipairs(found) do
	out[#out+1] = s.ClassName .. " : " .. s:GetFullName()
end

if type(decompile) == "function" and type(writefile) == "function" then
	for _, s in ipairs(found) do
		local ok, src = pcall(decompile, s)
		if ok and type(src) == "string" and #src > 0 then
			local fname = "dump_" .. s.Name:gsub("[^%w_]", "_") .. ".lua"
			writefile(fname, src)
			out[#out+1] = "SAVED -> " .. fname .. " (" .. #src .. " bytes)"
		else
			out[#out+1] = "FAIL  -> " .. s.Name .. " : " .. tostring(src)
		end
	end
else
	out[#out+1] = "decompile() atau writefile() tidak tersedia di executor ini."
end

local summary = table.concat(out, "\n")
print(summary)
if type(setclipboard) == "function" then pcall(setclipboard, summary) end
