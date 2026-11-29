local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Http = game:GetService("HttpService")
local LP = Players.LocalPlayer

local DIR = "FLOP_DUMP_V2"
if makefolder and (not isfolder or not isfolder(DIR)) then pcall(makefolder, DIR) end

local out = {}
local function log(s) out[#out + 1] = tostring(s) end

local function safeJson(v)
    local ok, res = pcall(function() return Http:JSONEncode(v) end)
    return ok and res or tostring(v)
end

local function matchFlop(name)
    local n = tostring(name or ""):lower()
    for _, k in ipairs({ "flop", "pasar", "berita", "agenda", "kejadian", "saham", "kripto", "trader", "sultan", "musim", "rilis" }) do
        if n:find(k, 1, true) then return true end
    end
    return false
end

log("=== 1. REMOTES (FLOP / PASAR / BERITA / AGENDA) ===")
local remFolder = RS:FindFirstChild("Remotes")
if remFolder then
    for _, r in ipairs(remFolder:GetChildren()) do
        if matchFlop(r.Name) then
            log(r.ClassName .. " : " .. r.Name)
        end
    end
end

log("\n=== 2. ATTRIBUTES DI REPLICATEDSTORAGE ===")
for k, v in pairs(RS:GetAttributes()) do
    if matchFlop(k) then
        local sv = (typeof(v) == "string" and #v > 220) and (v:sub(1, 220) .. "... (len=" .. #v .. ")") or tostring(v)
        log("RS." .. k .. " [" .. typeof(v) .. "] = " .. sv)
    end
end

log("\n=== 3. ATTRIBUTES DI WORKSPACE & LOCALPLAYER (FLOP) ===")
for k, v in pairs(workspace:GetAttributes()) do
    if matchFlop(k) then log("WS." .. k .. " = " .. tostring(v)) end
end
for k, v in pairs(LP:GetAttributes()) do
    if matchFlop(k) then log("LP." .. k .. " = " .. tostring(v)) end
end

log("\n=== 4. SIMPAN RAW LIVE JSON (FlopHarga, FlopBerita, FlopAgenda/Kejadian/Keadaan) ===")
if writefile then
    for k, v in pairs(RS:GetAttributes()) do
        if matchFlop(k) and typeof(v) == "string" and #v > 2 then
            local fname = DIR .. "/attr_RS_" .. k .. ".json"
            pcall(writefile, fname, v)
            log("Saved attr: " .. fname .. " (len=" .. #v .. ")")
        end
    end
    local per = RS:FindFirstChild("Peringkat")
    if per then
        for _, c in ipairs(per:GetDescendants()) do
            if matchFlop(c.Name) and c:IsA("StringValue") then
                log("Peringkat." .. c:GetFullName() .. " len=" .. #c.Value)
            end
        end
    end
end

log("\n=== 5. DECOMPILE SEMUA MODULE TERKAIT FLOP / PASAR / AGENDA / KEJADIAN ===")
local targets = {}
local seen = {}
local function collectFrom(root)
    if not root then return end
    for _, inst in ipairs(root:GetDescendants()) do
        if (inst:IsA("ModuleScript") or inst:IsA("LocalScript")) and matchFlop(inst.Name) and not seen[inst] then
            seen[inst] = true
            targets[#targets + 1] = inst
        end
    end
end
collectFrom(RS)
local ps = LP:FindFirstChild("PlayerScripts")
collectFrom(ps)
local pg = LP:FindFirstChild("PlayerGui")
collectFrom(pg)

-- Pastikan HpClient parent (FlopApp & sibling) ikut ter-scan
local hp = LP:FindFirstChild("HpClient", true)
if hp and hp.Parent then collectFrom(hp.Parent) end

local canDec = (typeof(decompile) == "function")
for _, mod in ipairs(targets) do
    local tag = mod.ClassName .. " | " .. mod:GetFullName()
    if canDec and writefile then
        local okD, src = pcall(decompile, mod)
        if okD and type(src) == "string" and #src > 0 then
            local fname = DIR .. "/dump_" .. mod.Name .. ".lua"
            pcall(writefile, fname, src)
            log("[OK] " .. tag .. " -> " .. fname .. " (" .. #src .. " bytes)")
        else
            log("[FAIL] " .. tag .. " err=" .. tostring(src))
        end
    else
        log("[FOUND] " .. tag)
    end
end

log("\n=== 6. CEK READ-ONLY REMOTES.FLOP (AKUN) ===")
local flopRem = remFolder and remFolder:FindFirstChild("Flop")
if flopRem and flopRem:IsA("RemoteFunction") then
    local okA, resA = pcall(function() return flopRem:InvokeServer("akun") end)
    if okA and type(resA) == "table" then
        local keys = {}
        for k in pairs(resA) do keys[#keys + 1] = tostring(k) end
        table.sort(keys)
        log("Flop('akun') keys: " .. table.concat(keys, ", "))
        if writefile then pcall(writefile, DIR .. "/sample_akun.json", safeJson(resA)) end
    else
        log("Flop('akun') err: " .. tostring(resA))
    end
end

local summary = table.concat(out, "\n")
if writefile then pcall(writefile, DIR .. "/SUMMARY_FLOP_V2.txt", summary) end
print(summary)
if setclipboard then pcall(setclipboard, summary) end
