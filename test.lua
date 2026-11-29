local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")

local hp = Players.LocalPlayer:FindFirstChild("HpClient", true)
local flopMod = hp and hp.Parent:FindFirstChild("FlopApp")
local pasarMod = RS:FindFirstChild("PasarData")
local beritaMod = RS:FindFirstChild("BeritaData")

local out = {}
out[#out+1] = "=== REMOTES (Flop/Pasar) ==="
local remFolder = RS:FindFirstChild("Remotes")
if remFolder then
    for _, r in ipairs(remFolder:GetChildren()) do
        if r.Name:lower():find("flop") or r.Name:lower():find("pasar") then
            out[#out+1] = r.ClassName .. " : " .. r.Name
        end
    end
end

if typeof(decompile) == "function" then
    if flopMod then writefile("dump_FlopApp.lua", decompile(flopMod)) end
    if pasarMod then writefile("dump_PasarData.lua", decompile(pasarMod)) end
    if beritaMod then writefile("dump_BeritaData.lua", decompile(beritaMod)) end
    out[#out+1] = "Decompile saved: FlopApp=" .. tostring(flopMod ~= nil) .. " PasarData=" .. tostring(pasarMod ~= nil)
else
    out[#out+1] = "decompile() tidak tersedia di executor ini."
    if pasarMod then
        local ok, data = pcall(require, pasarMod)
        if ok then out[#out+1] = "PasarData: " .. Http:JSONEncode(data) end
    end
end

local txt = table.concat(out, "\n")
print(txt)
if setclipboard then setclipboard(txt) end
