--==========================================================
--  FlopTradingAI_Standalone.lua
--  Standalone Glassmorphism FLOP Trading Terminal + Quant + 9Router AI
--
--  Integrasi Lengkap HP > FLOP (tanpa perlu buka HP):
--    1. Total Nilai Aset (+ Privacy Mask)
--    2. Tunai di FLOP (+ Top Up & Withdraw langsung)
--    3. Aset (Market 19 Aset + Chart 49-tick + Garis Dasar/Modal + Order Beli/Jual)
--    4. Untung/Rugi 12 Jam (akurat mengikuti rumus FlopApp)
--    5. Untung Bersih (+ Papan Sultan Trader Top 10)
--    6. Riwayat Transaksi FLOP + Portofolio Allocation Bar
--    7. Berita Pasar Live (FlopBerita + BeritaData)
--    8. Quant OU + SGD Online Learning + 9Router AI (3-Combo Fallback)
--==========================================================

------------------- SERVICES -------------------
local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local HttpService       = game:GetService("HttpService")
local UserInputService  = game:GetService("UserInputService")
local StarterGui        = game:GetService("StarterGui")
local Lighting          = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local PlayerGui   = LocalPlayer:WaitForChild("PlayerGui")

------------------- CLEANUP INSTANCE LAMA -------------------
pcall(function()
	if _G.__FlopAIStandaloneCleanup then
		pcall(_G.__FlopAIStandaloneCleanup)
	end
	local oldGui = PlayerGui:FindFirstChild("FlopAI_GlassTerminal")
	if oldGui then oldGui:Destroy() end
	local oldBlur = Lighting:FindFirstChild("FlopAI_GlassBlur")
	if oldBlur then oldBlur:Destroy() end
end)

------------------- CONFIG & STORAGE -------------------
local STORAGE_FOLDER = "AxaHub"
local CONFIG_FILE    = STORAGE_FOLDER .. "/FlopAI_Config.json"
local MEMORY_FILE    = STORAGE_FOLDER .. "/FlopAI_Memory.json"

local config = {
	baseUrl       = "https://9router.dentsweb.my.id/v1",
	apiKey        = "", -- diisi lewat tab 9Router AI lalu Save (disimpan lokal di executor)
	models        = { "axyz-combos", "hermes-combos", "bemfkgumi-combos" },
	autoAiOnTick  = false,
	autoTrade     = false,
	trailingTp    = true,
	skipValas     = true,
	orderRp       = 5000,
	minConfidence = 72,
	takeProfitPct = 6,
	stopLossPct   = 4,
	maxPositions  = 3,
	glassBlur     = 8,
	glassAlpha    = 0.14,
}

local function notify(title, text, dur)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title,
			Text = tostring(text),
			Duration = dur or 4,
		})
	end)
end

local function trim(s)
	if type(s) ~= "string" then return "" end
	return (s:match("^%s*(.-)%s*$") or "")
end

local function ensureFolder()
	if isfolder and makefolder then
		pcall(function()
			if not isfolder(STORAGE_FOLDER) then makefolder(STORAGE_FOLDER) end
		end)
	end
end

local function saveJsonFile(path, tbl)
	if not writefile then return false end
	ensureFolder()
	local ok, encoded = pcall(function() return HttpService:JSONEncode(tbl) end)
	if not ok then return false end
	return pcall(writefile, path, encoded)
end

local function loadJsonFile(path)
	if not (isfile and readfile) then return nil end
	local okE, exists = pcall(isfile, path)
	if not (okE and exists) then return nil end
	local okR, raw = pcall(readfile, path)
	if not (okR and type(raw) == "string" and raw ~= "") then return nil end
	local okD, data = pcall(function() return HttpService:JSONDecode(raw) end)
	if okD and type(data) == "table" then return data end
	return nil
end

local function loadConfig()
	local saved = loadJsonFile(CONFIG_FILE)
	if type(saved) ~= "table" then return end
	if type(saved.baseUrl) == "string" and saved.baseUrl ~= "" then config.baseUrl = saved.baseUrl end
	if type(saved.apiKey) == "string" then config.apiKey = saved.apiKey end
	if type(saved.models) == "table" and #saved.models > 0 then config.models = saved.models end
	if type(saved.autoAiOnTick) == "boolean" then config.autoAiOnTick = saved.autoAiOnTick end
	if type(saved.autoTrade) == "boolean" then config.autoTrade = saved.autoTrade end
	if type(saved.trailingTp) == "boolean" then config.trailingTp = saved.trailingTp end
	if type(saved.skipValas) == "boolean" then config.skipValas = saved.skipValas end
	if type(saved.orderRp) == "number" then config.orderRp = math.max(1000, math.floor(saved.orderRp)) end
	if type(saved.minConfidence) == "number" then config.minConfidence = math.clamp(math.floor(saved.minConfidence), 50, 95) end
	if type(saved.takeProfitPct) == "number" then config.takeProfitPct = math.clamp(saved.takeProfitPct, 1, 100) end
	if type(saved.stopLossPct) == "number" then config.stopLossPct = math.clamp(saved.stopLossPct, 1, 90) end
	if type(saved.maxPositions) == "number" then config.maxPositions = math.clamp(math.floor(saved.maxPositions), 1, 10) end
	if type(saved.glassBlur) == "number" then config.glassBlur = math.clamp(math.floor(saved.glassBlur), 0, 20) end
	if type(saved.glassAlpha) == "number" then config.glassAlpha = math.clamp(saved.glassAlpha, 0.04, 0.45) end
end

local function saveConfig()
	return saveJsonFile(CONFIG_FILE, config)
end

loadConfig()

------------------- EXECUTOR HTTP HELPER -------------------
local function getHttpRequest()
	if syn and syn.request then return syn.request end
	if http and http.request then return http.request end
	if fluxus and fluxus.request then return fluxus.request end
	if request then return request end
	if http_request then return http_request end
	return nil
end

------------------- GAME MODULES & REMOTES -------------------
local PasarData, BeritaData, FlopRemote, PeringkatTrader = nil, nil, nil, nil

pcall(function()
	local m = ReplicatedStorage:FindFirstChild("PasarData")
	if m then PasarData = require(m) end
end)

pcall(function()
	local m = ReplicatedStorage:FindFirstChild("BeritaData")
	if m then BeritaData = require(m) end
end)

pcall(function()
	local rem = ReplicatedStorage:FindFirstChild("Remotes")
	if rem then FlopRemote = rem:FindFirstChild("Flop") end
end)

pcall(function()
	local pr = ReplicatedStorage:FindFirstChild("Peringkat")
	if pr then PeringkatTrader = pr:FindFirstChild("Trader") end
end)

local FALLBACK_ASET = {
	{ id = "GRNG", nama = "Gorengan Coin",      jenis = "Kripto", dasar = 1500,  vol = 0.045,  tarik = 0.01,  sifat = "liar" },
	{ id = "KRDS", nama = "Kardus Token",       jenis = "Kripto", dasar = 820,   vol = 0.025,  tarik = 0.015, sifat = "sedang" },
	{ id = "RCH",  nama = "Receh",              jenis = "Kripto", dasar = 12,    vol = 0.012,  tarik = 0.03,  sifat = "stabil" },
	{ id = "SNDL", nama = "Sandal Swap",        jenis = "Kripto", dasar = 340,   vol = 0.05,   tarik = 0.01,  sifat = "liar" },
	{ id = "ANGK", nama = "AngkotCoin",         jenis = "Kripto", dasar = 4200,  vol = 0.03,   tarik = 0.015, sifat = "sedang" },
	{ id = "IJAH", nama = "Warung Bu Ijah",     jenis = "Saham",  dasar = 2500,  vol = 0.01,   tarik = 0.02,  sifat = "stabil" },
	{ id = "JALI", nama = "Bengkel Bang Jali",  jenis = "Saham",  dasar = 1800,  vol = 0.015,  tarik = 0.02,  sifat = "sedang" },
	{ id = "LELE", nama = "Ternak Lele Sultan", jenis = "Saham",  dasar = 900,   vol = 0.02,   tarik = 0.02,  sifat = "sedang" },
	{ id = "MCKU", nama = "MCK Umum Tbk",       jenis = "Saham",  dasar = 650,   vol = 0.008,  tarik = 0.03,  sifat = "stabil" },
	{ id = "TRMN", nama = "Terminal Jaya",      jenis = "Saham",  dasar = 3100,  vol = 0.035,  tarik = 0.012, sifat = "liar" },
	{ id = "HTDG", nama = "Liberty Hotdog Inc.",jenis = "Global", dasar = 4200,  vol = 0.018,  tarik = 0.02,  sifat = "sedang" },
	{ id = "YCHT", nama = "Bay Yacht Club",     jenis = "Global", dasar = 12500, vol = 0.032,  tarik = 0.012, sifat = "liar" },
	{ id = "RAMN", nama = "Sakura Ramen Co.",   jenis = "Global", dasar = 2800,  vol = 0.009,  tarik = 0.025, sifat = "stabil" },
	{ id = "NEKO", nama = "Neko Robotics",      jenis = "Global", dasar = 7600,  vol = 0.04,   tarik = 0.01,  sifat = "liar" },
	{ id = "CRVN", nama = "Desert Caravan Co.", jenis = "Global", dasar = 3300,  vol = 0.01,   tarik = 0.025, sifat = "stabil" },
	{ id = "DUNE", nama = "Golden Dune Towers", jenis = "Global", dasar = 9800,  vol = 0.02,   tarik = 0.018, sifat = "sedang" },
	{ id = "EAGL", nama = "Eagle Coin",         jenis = "Global", dasar = 640,   vol = 0.05,   tarik = 0.01,  sifat = "liar" },
	{ id = "PENY", nama = "Penny Coin",         jenis = "Global", dasar = 45,    vol = 0.012,  tarik = 0.03,  sifat = "stabil" },
	{ id = "USD",  nama = "US Dollar",          jenis = "Valas",  dasar = 16000, vol = 0.0035, tarik = 0.02,  sifat = "stabil", spread = 0.025 },
}

-- Warna identitas aset persis FlopApp
local ASSET_COLORS = {
	GRNG = Color3.fromRGB(236, 168, 72),
	KRDS = Color3.fromRGB(196, 150, 96),
	RCH  = Color3.fromRGB(250, 210, 80),
	SNDL = Color3.fromRGB(80, 150, 240),
	ANGK = Color3.fromRGB(60, 200, 120),
	IJAH = Color3.fromRGB(230, 70, 60),
	JALI = Color3.fromRGB(170, 185, 205),
	LELE = Color3.fromRGB(90, 170, 180),
	MCKU = Color3.fromRGB(120, 190, 255),
	TRMN = Color3.fromRGB(250, 200, 60),
	HTDG = Color3.fromRGB(220, 90, 70),
	YCHT = Color3.fromRGB(90, 160, 250),
	RAMN = Color3.fromRGB(255, 150, 120),
	NEKO = Color3.fromRGB(170, 150, 255),
	CRVN = Color3.fromRGB(215, 170, 110),
	DUNE = Color3.fromRGB(255, 225, 150),
	EAGL = Color3.fromRGB(240, 180, 40),
	PENY = Color3.fromRGB(200, 120, 80),
	USD  = Color3.fromRGB(120, 210, 140),
}

local ASET_LIST  = (PasarData and PasarData.ASET) or FALLBACK_ASET
local ASET_BY_ID = {}
for _, a in ipairs(ASET_LIST) do
	ASET_BY_ID[a.id] = a
end

------------------- RUNTIME STATE -------------------
local alive           = true
local conns           = {}
local rawHargaCache   = nil
local hargaMap        = {}
local currentJam      = 0
local beritaList      = {}
local akunData        = nil
local remoteBusy      = false
local aiBusy          = false
local hideBalance     = false
local activeModelStr  = "Local Quant"
local selectedAsset   = "GRNG"
local activeFilter    = "All"
local activeSort      = "AI" -- "AI" | "12H" | "Z" | "OWN"
local activePage      = "market"
local orderMode       = "beli" -- "beli" | "jual"
local orderNominalRp  = 1000
local sellAllFlag     = false
local lastTradeTick   = {}
local peakPnlById     = {} -- untuk trailing TP
local activityLogs    = {}
local analysisById    = {}
local aiVerdictById   = {}

local function pushLog(msg)
	local stamp = os.date("%H:%M:%S")
	table.insert(activityLogs, 1, ("[%s] %s"):format(stamp, tostring(msg)))
	while #activityLogs > 80 do
		table.remove(activityLogs)
	end
end

local function formatRp(n)
	n = tonumber(n) or 0
	local sign = n < 0 and "-" or ""
	local absN = math.abs(n)
	if absN < 100 and absN ~= math.floor(absN) then
		return sign .. ("Rp%.2f"):format(absN)
	end
	local s = tostring(math.floor(absN + 0.5))
	local rev = s:reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "")
	return sign .. "Rp" .. rev
end

local function formatQty(q)
	q = tonumber(q) or 0
	local fmt = q >= 1000 and "%.2f" or (q >= 1 and "%.4f" or "%.6f")
	return fmt:format(q):gsub("0+$", ""):gsub("%.$", "")
end

local function formatRelativeTime(ts)
	local d = math.max(0, os.time() - (tonumber(ts) or 0))
	if d < 60 then return "baru aja"
	elseif d < 3600 then return ("%d mnt lalu"):format(d // 60)
	elseif d < 86400 then return ("%d jam lalu"):format(d // 3600)
	else return ("%d hari lalu"):format(d // 86400) end
end

local function getWalletUang()
	local ls = LocalPlayer:FindFirstChild("leaderstats")
	local u = ls and ls:FindFirstChild("Uang")
	return (u and tonumber(u.Value)) or 0
end

local function getFeeRate()
	if PasarData and type(PasarData.BIAYA) == "number" then
		return PasarData.BIAYA
	end
	return 0.003
end

------------------- MARKET READER -------------------
local function readMarketSnapshot()
	local raw = ReplicatedStorage:GetAttribute("FlopHarga")
	local jam = ReplicatedStorage:GetAttribute("FlopJam")

	if type(raw) == "string" and raw ~= rawHargaCache then
		local ok, dec = pcall(function() return HttpService:JSONDecode(raw) end)
		if ok and type(dec) == "table" then
			hargaMap = dec
			rawHargaCache = raw
		end
	end

	if type(jam) == "number" then
		currentJam = jam
	elseif PasarData and type(PasarData.jamKini) == "function" then
		local okJ, j = pcall(PasarData.jamKini)
		if okJ and type(j) == "number" then currentJam = j end
	end

	if next(hargaMap) == nil and PasarData and type(PasarData.riwayat) == "function" then
		for _, a in ipairs(ASET_LIST) do
			local okR, hist = pcall(PasarData.riwayat, a.id, 49, currentJam)
			if okR and type(hist) == "table" and #hist > 0 then
				hargaMap[a.id] = hist
			end
		end
	end

	local rawBerita = ReplicatedStorage:GetAttribute("FlopBerita")
	if type(rawBerita) == "string" then
		local okB, decB = pcall(function() return HttpService:JSONDecode(rawBerita) end)
		if okB and type(decB) == "table" then
			beritaList = decB
		end
	end

	return currentJam
end

local function getSisaDetik()
	if PasarData and type(PasarData.sisaDetik) == "function" then
		local ok, s = pcall(PasarData.sisaDetik)
		if ok and type(s) == "number" then return math.max(0, math.floor(s)) end
	end
	local epoch = (PasarData and PasarData.EPOCH) or 1790812800
	local periode = (PasarData and PasarData.PERIODE) or 60
	return math.max(0, math.floor(periode - ((workspace:GetServerTimeNow() - epoch) % periode)))
end

local function getAssetPrice(id)
	local hist = hargaMap[id]
	if type(hist) == "table" and #hist > 0 then
		return hist[#hist]
	end
	if PasarData and type(PasarData.harga) == "function" then
		local ok, p = pcall(PasarData.harga, id)
		if ok and type(p) == "number" then return p end
	end
	return nil
end

local function getPrice12hAgo(id)
	local hist = hargaMap[id]
	if type(hist) == "table" and #hist > 0 then
		return hist[1]
	end
	if PasarData and type(PasarData.harga) == "function" then
		local ok, p = pcall(PasarData.harga, id, currentJam - 48)
		if ok and type(p) == "number" then return p end
	end
	return getAssetPrice(id)
end

local function applySpread(id, p)
	if not p then return nil, nil end
	local meta = ASET_BY_ID[id]
	if meta and meta.spread then
		return p * (1 + meta.spread / 2), p * (1 - meta.spread / 2)
	end
	return p, p
end

local function getBuySellPrice(id)
	return applySpread(id, getAssetPrice(id))
end

local function getActiveAssets()
	local out = {}
	for _, a in ipairs(ASET_LIST) do
		local hist = hargaMap[a.id]
		if type(hist) == "table" and #hist >= 2 then
			table.insert(out, a)
		end
	end
	return out
end

-- Hitung seluruh KPI HP > FLOP secara eksak
local function computeFlopKPIs()
	local saldo = (akunData and tonumber(akunData.saldo)) or 0
	local masuk = (akunData and tonumber(akunData.masuk)) or 0
	local curAssetVal  = 0
	local prevAssetVal = 0
	local posCount     = 0

	if akunData and type(akunData.aset) == "table" then
		for id, qty in pairs(akunData.aset) do
			if type(qty) == "number" and qty > 0 then
				posCount += 1
				local _, curSell  = getBuySellPrice(id)
				local _, prevSell = applySpread(id, getPrice12hAgo(id))
				curAssetVal  += qty * (curSell or 0)
				prevAssetVal += qty * (prevSell or curSell or 0)
			end
		end
	end

	local totalVal  = saldo + curAssetVal
	local pnl12h    = curAssetVal - prevAssetVal
	local pnl12hPct = prevAssetVal > 0 and (pnl12h / prevAssetVal * 100) or 0
	local netProfit = totalVal - masuk
	local netPct    = masuk > 0 and (netProfit / masuk * 100) or 0

	return {
		totalVal     = totalVal,
		saldo        = saldo,
		assetVal     = curAssetVal,
		pnl12h       = pnl12h,
		pnl12hPct    = pnl12hPct,
		netProfit    = netProfit,
		netPct       = netPct,
		posCount     = posCount,
		masuk        = masuk,
	}
end

local function readSultanBoard()
	local list = {}
	local myRank = nil
	if PeringkatTrader and type(PeringkatTrader.Value) == "string" then
		local ok, dec = pcall(function() return HttpService:JSONDecode(PeringkatTrader.Value) end)
		if ok and type(dec) == "table" then
			list = dec
			for i, row in ipairs(list) do
				if row.id == LocalPlayer.UserId then
					myRank = i
					break
				end
			end
		end
	end
	return list, myRank
end

------------------- ONLINE LEARNING ENGINE -------------------
local memory = { version = 1, assets = {} }

local function defaultAssetMem()
	return {
		w = { 1.15, 0.35, 0.45, 0.55, 0.25, 0.0 },
		patterns = {},
		stats = { total = 0, correct = 0, streak = 0, bestStreak = 0 },
		aiStats = { total = 0, correct = 0 },
		last = nil,
		lastAi = nil,
	}
end

local function getAssetMem(id)
	if not memory.assets[id] then
		memory.assets[id] = defaultAssetMem()
	end
	return memory.assets[id]
end

local function loadMemory()
	local saved = loadJsonFile(MEMORY_FILE)
	if type(saved) == "table" and type(saved.assets) == "table" then
		memory = saved
	end
end

local function saveMemory()
	saveJsonFile(MEMORY_FILE, memory)
end

loadMemory()

local function sigmoid(x)
	if x > 20 then return 1 end
	if x < -20 then return 0 end
	return 1 / (1 + math.exp(-x))
end

local function calcEMA(arr, period, endIdx)
	endIdx = endIdx or #arr
	local startIdx = math.max(1, endIdx - period * 3)
	local k = 2 / (period + 1)
	local ema = arr[startIdx]
	for i = startIdx + 1, endIdx do
		ema = arr[i] * k + ema * (1 - k)
	end
	return ema
end

local function calcRSI(arr, period, endIdx)
	endIdx = endIdx or #arr
	if endIdx <= period then return 50 end
	local gains, losses = 0, 0
	for i = endIdx - period + 1, endIdx do
		local d = arr[i] - arr[i - 1]
		if d > 0 then gains += d else losses += -d end
	end
	if losses == 0 then return gains > 0 and 100 or 50 end
	local rs = (gains / period) / (losses / period)
	return 100 - (100 / (1 + rs))
end

local function makePatternKey(arr, endIdx)
	endIdx = endIdx or #arr
	if endIdx < 4 then return "FFF" end
	local c = {}
	for i = endIdx - 2, endIdx do
		local prev, cur = arr[i - 1], arr[i]
		local pct = (prev and prev > 0) and ((cur - prev) / prev) or 0
		if pct > 0.002 then c[#c + 1] = "U"
		elseif pct < -0.002 then c[#c + 1] = "D"
		else c[#c + 1] = "F" end
	end
	return table.concat(c)
end

local function getRecentNewsScore(id, jam)
	local score = 0
	local latestText = nil
	for _, b in ipairs(beritaList) do
		if b.id == id then
			local age = jam - (tonumber(b.n) or 0)
			if age >= 0 and age <= 8 then
				local decay = 1 / (1 + age * 0.45)
				local mag = math.clamp(math.abs(tonumber(b.p) or 0) / 15, 0, 1)
				score += (b.a == 1 and 1 or -1) * mag * decay
				if not latestText then
					local reason = BeritaData and BeritaData.alasan and BeritaData.alasan(b) or ""
					latestText = ("%s%.1f%% (%dm lalu) %s"):format(b.a > 0 and "+" or "-", math.abs(b.p or 0), age, reason)
				end
			end
		end
	end
	return math.clamp(score, -1, 1), latestText
end

local function extractFeatures(id, hist, endIdx, jam, mem)
	endIdx = endIdx or #hist
	local meta  = ASET_BY_ID[id] or { dasar = hist[1], vol = 0.02, tarik = 0.02 }
	local price = hist[endIdx]
	local dasar = math.max(1e-6, meta.dasar or hist[1])
	local vol   = math.max(0.002, meta.vol or 0.02)
	local tarik = math.clamp(meta.tarik or 0.02, 0.001, 0.5)

	local xLog     = math.log(math.max(1e-6, price) / dasar)
	local sigmaInf = vol / math.sqrt(math.max(1e-6, 1 - (1 - tarik) ^ 2))
	local zScore   = xLog / math.max(1e-6, sigmaInf)
	local f_ou     = math.clamp(-zScore / 2.2, -1, 1)

	local ema3  = calcEMA(hist, 3, endIdx)
	local ema10 = calcEMA(hist, 10, endIdx)
	local f_mom = math.clamp(((ema3 - ema10) / math.max(1e-6, ema10)) / (vol * 2.5), -1, 1)

	local rsi10 = calcRSI(hist, 10, endIdx)
	local f_rsi = math.clamp((50 - rsi10) / 40, -1, 1)

	local patKey = makePatternKey(hist, endIdx)
	local ps = mem.patterns[patKey]
	local upC, dnC = ps and ps.up or 0, ps and ps.dn or 0
	local f_pat = (((upC + 1) / (upC + dnC + 2)) * 2) - 1

	local f_news, newsText = getRecentNewsScore(id, jam)
	local chg12h = (hist[1] and hist[1] > 0) and ((price / hist[1] - 1) * 100) or 0
	local chg1t  = (endIdx > 1 and hist[endIdx - 1] > 0) and ((price / hist[endIdx - 1] - 1) * 100) or 0

	local hi12, lo12 = -math.huge, math.huge
	for i = 1, endIdx do
		if hist[i] > hi12 then hi12 = hist[i] end
		if hist[i] < lo12 then lo12 = hist[i] end
	end

	return {
		vec = { f_ou, f_mom, f_rsi, f_pat, f_news, 1.0 },
		price = price, zScore = zScore, rsi = rsi10, ema3 = ema3, ema10 = ema10,
		patKey = patKey, patUp = upC, patDn = dnC, chg12h = chg12h, chg1t = chg1t,
		hi12 = hi12, lo12 = lo12, newsText = newsText,
	}
end

local function predictFromFeatures(mem, feat)
	local z = 0
	for i = 1, 6 do z += (mem.w[i] or 0) * (feat.vec[i] or 0) end
	local pUp = sigmoid(z)
	local dir, action = "SIDEWAYS", "HOLD"
	if pUp >= 0.55 then
		dir = "UP"
		action = pUp >= 0.62 and "BUY" or "HOLD"
	elseif pUp <= 0.45 then
		dir = "DOWN"
		action = pUp <= 0.38 and "SELL" or "HOLD"
	end
	local conf = math.floor(math.clamp(50 + math.abs(pUp - 0.5) * 100, 50, 99))
	return pUp, dir, action, conf
end

local function updateOnlineModel(mem, prevVec, prevPUp, prevDir, prevPatKey, actualRet)
	local y = nil
	if actualRet > 0.0005 then y = 1
	elseif actualRet < -0.0005 then y = 0
	else return false end

	if prevPatKey then
		local ps = mem.patterns[prevPatKey]
		if not ps then ps = { up = 0, dn = 0 }; mem.patterns[prevPatKey] = ps end
		if y == 1 then ps.up += 1 else ps.dn += 1 end
	end

	if prevDir == "UP" or prevDir == "DOWN" then
		mem.stats.total += 1
		local hit = (prevDir == "UP" and y == 1) or (prevDir == "DOWN" and y == 0)
		if hit then
			mem.stats.correct += 1
			mem.stats.streak += 1
			if mem.stats.streak > mem.stats.bestStreak then mem.stats.bestStreak = mem.stats.streak end
		else
			mem.stats.streak = 0
		end
	end

	local lr, l2 = 0.08, 0.005
	local err = y - prevPUp
	for i = 1, 6 do
		local wi = mem.w[i] or 0
		local fi = prevVec[i] or 0
		mem.w[i] = math.clamp(wi + lr * (err * fi - l2 * wi), -3.5, 3.5)
	end
	return true
end

local function bootstrapAssetLearning(id, hist, jam)
	local mem = getAssetMem(id)
	if mem.stats.total > 0 or #hist < 15 then return end
	for i = 12, #hist - 1 do
		local feat = extractFeatures(id, hist, i, jam - (#hist - i), mem)
		local pUp, dir = predictFromFeatures(mem, feat)
		local nextP = hist[i + 1]
		if feat.price > 0 and nextP then
			updateOnlineModel(mem, feat.vec, pUp, dir, feat.patKey, (nextP - feat.price) / feat.price)
		end
	end
end

local function evaluateAndAnalyzeAll(isNewTick)
	local dirty = false
	for _, a in ipairs(ASET_LIST) do
		local hist = hargaMap[a.id]
		if type(hist) == "table" and #hist >= 5 then
			local mem = getAssetMem(a.id)
			if mem.stats.total == 0 then
				bootstrapAssetLearning(a.id, hist, currentJam)
				dirty = true
			end

			local curPrice = hist[#hist]
			if isNewTick and mem.last and mem.last.jam and currentJam > mem.last.jam and mem.last.price > 0 then
				local ret = (curPrice - mem.last.price) / mem.last.price
				if updateOnlineModel(mem, mem.last.vec, mem.last.pUp, mem.last.dir, mem.last.patKey, ret) then
					dirty = true
				end
			end

			if isNewTick and mem.lastAi and mem.lastAi.jam and currentJam > mem.lastAi.jam and mem.lastAi.price > 0 then
				local ret = (curPrice - mem.lastAi.price) / mem.lastAi.price
				local adir = mem.lastAi.direction
				if (adir == "UP" or adir == "DOWN") and math.abs(ret) > 0.0005 then
					mem.aiStats.total += 1
					if (adir == "UP" and ret > 0) or (adir == "DOWN" and ret < 0) then
						mem.aiStats.correct += 1
					end
					dirty = true
				end
				mem.lastAi = nil
			end

			local feat = extractFeatures(a.id, hist, #hist, currentJam, mem)
			local pUp, dir, action, conf = predictFromFeatures(mem, feat)
			local wr = mem.stats.total > 0 and (mem.stats.correct / mem.stats.total * 100) or 0
			local aiWr = mem.aiStats.total > 0 and (mem.aiStats.correct / mem.aiStats.total * 100) or 0

			if not mem.last or mem.last.jam ~= currentJam then
				mem.last = { jam = currentJam, price = curPrice, vec = feat.vec, pUp = pUp, dir = dir, patKey = feat.patKey }
			end

			analysisById[a.id] = {
				id = a.id, nama = a.nama, jenis = a.jenis, sifat = a.sifat, dasar = a.dasar,
				price = curPrice, chg12h = feat.chg12h, chg1t = feat.chg1t, hi12 = feat.hi12, lo12 = feat.lo12,
				zScore = feat.zScore, rsi = feat.rsi, ema3 = feat.ema3, ema10 = feat.ema10,
				patKey = feat.patKey, patUp = feat.patUp, patDn = feat.patDn, newsText = feat.newsText,
				pUp = pUp, direction = dir, action = action, confidence = conf,
				winrate = wr, totalSamples = mem.stats.total, streak = mem.stats.streak, bestStreak = mem.stats.bestStreak,
				aiWinrate = aiWr, aiSamples = mem.aiStats.total, weights = mem.w,
			}
		end
	end
	if dirty then saveMemory() end
end

------------------- 9ROUTER AI CLIENT -------------------
local function buildAiPrompt(assetId)
	local info = analysisById[assetId]
	local hist = hargaMap[assetId] or {}
	if not info then return nil end

	local tail = {}
	for i = math.max(1, #hist - 19), #hist do
		tail[#tail + 1] = tostring(hist[i])
	end

	local ownedQty = (akunData and akunData.aset and akunData.aset[assetId]) or 0
	local modalRp  = (akunData and akunData.modal and akunData.modal[assetId]) or 0
	local avgCost  = ownedQty > 0 and (modalRp / ownedQty) or 0
	local pnlPct   = (ownedQty > 0 and avgCost > 0) and ((info.price / avgCost - 1) * 100) or 0
	local meta     = ASET_BY_ID[assetId] or {}

	local sysPrompt = table.concat({
		"Kamu adalah Quant Trading AI untuk pasar simulasi FLOP di Roblox.",
		"Harga mengikuti Ornstein-Uhlenbeck mean-reversion terhadap nilai dasar + shock berita/regime v2.",
		"Fee transaksi ~0.3%/sisi (Valas USD spread 2.5%).",
		"WAJIB balas HANYA satu JSON valid tanpa markdown:",
		'{"action":"BUY|SELL|HOLD","direction":"UP|DOWN|SIDEWAYS","confidence":0-100,"target_pct":number,"stop_pct":number,"reason":"alasan singkat max 18 kata bahasa Indonesia"}'
	}, " ")

	local userPrompt = table.concat({
		("Aset: %s (%s | %s | risk=%s)"):format(info.id, info.nama, info.jenis, tostring(info.sifat)),
		("Params: dasar=%s, vol=%.4f, tarik=%.4f, spread=%.3f"):format(tostring(meta.dasar), meta.vol or 0, meta.tarik or 0, meta.spread or 0),
		("Harga: %s | 1t: %+.2f%% | 12h: %+.2f%% | Hi12=%s Lo12=%s"):format(tostring(info.price), info.chg1t, info.chg12h, tostring(info.hi12), tostring(info.lo12)),
		("Indikator: OU_Z=%.2f | RSI10=%.1f | EMA3=%.2f vs EMA10=%.2f"):format(info.zScore, info.rsi, info.ema3, info.ema10),
		("Pola '%s' (U:%d D:%d) | Local Quant=%s (%d%%, WR=%.1f%% dari %d) | AI WR=%.1f%% (%d)"):format(
			info.patKey, info.patUp, info.patDn, info.direction, info.confidence, info.winrate, info.totalSamples, info.aiWinrate, info.aiSamples
		),
		("Bobot belajar [OU,Mom,RSI,Pat,News]: [%.2f, %.2f, %.2f, %.2f, %.2f]"):format(
			info.weights[1] or 0, info.weights[2] or 0, info.weights[3] or 0, info.weights[4] or 0, info.weights[5] or 0
		),
		("Berita: %s"):format(info.newsText or "tidak ada"),
		("Posisi kita: qty=%.4f, avg=%.2f, PnL=%+.2f%%, Saldo=%s"):format(ownedQty, avgCost, pnlPct, formatRp(akunData and akunData.saldo or 0)),
		("20 tick terakhir: [%s]"):format(table.concat(tail, ", ")),
	}, "\n")

	return sysPrompt, userPrompt
end

local function parseAiJson(content)
	if type(content) ~= "string" then return nil end
	local jsonStr = content:gsub("```json", ""):gsub("```", ""):match("(%b{})")
	if not jsonStr then return nil end
	local ok, tbl = pcall(function() return HttpService:JSONDecode(jsonStr) end)
	if not (ok and type(tbl) == "table") then return nil end
	local action = tostring(tbl.action or "HOLD"):upper()
	if action ~= "BUY" and action ~= "SELL" and action ~= "HOLD" then action = "HOLD" end
	local dir = tostring(tbl.direction or "SIDEWAYS"):upper()
	if dir ~= "UP" and dir ~= "DOWN" and dir ~= "SIDEWAYS" then dir = "SIDEWAYS" end
	return {
		action     = action,
		direction  = dir,
		confidence = math.clamp(math.floor(tonumber(tbl.confidence) or 50), 0, 100),
		targetPct  = tonumber(tbl.target_pct) or config.takeProfitPct,
		stopPct    = tonumber(tbl.stop_pct) or config.stopLossPct,
		reason     = tostring(tbl.reason or "Analisa selesai."):sub(1, 160),
	}
end

local function query9Router(assetId)
	local req = getHttpRequest()
	if not req then return nil, "Executor tidak support request()" end
	if trim(config.apiKey) == "" then return nil, "API Key belum diisi di tab 9Router AI" end
	local sysPrompt, userPrompt = buildAiPrompt(assetId)
	if not sysPrompt then return nil, "Data harga aset belum siap" end

	local url = trim(config.baseUrl):gsub("/+$", "") .. "/chat/completions"
	local lastErr = "Semua model gagal"

	for idx, modelName in ipairs(config.models) do
		local mName = trim(modelName)
		if mName ~= "" then
			local payload = HttpService:JSONEncode({
				model = mName,
				temperature = 0.2,
				max_tokens = 220,
				messages = {
					{ role = "system", content = sysPrompt },
					{ role = "user",   content = userPrompt },
				},
			})

			local okReq, res = pcall(req, {
				Url = url,
				Method = "POST",
				Headers = {
					["Content-Type"]  = "application/json",
					["Authorization"] = "Bearer " .. trim(config.apiKey),
				},
				Body = payload,
			})

			if okReq and type(res) == "table" then
				local code = tonumber(res.StatusCode or res.status_code) or 0
				local body = res.Body or res.body or ""
				if code >= 200 and code < 300 and body ~= "" then
					local okJ, decoded = pcall(function() return HttpService:JSONDecode(body) end)
					local content = okJ and decoded and decoded.choices and decoded.choices[1] and decoded.choices[1].message and decoded.choices[1].message.content
					local parsed = parseAiJson(content)
					if parsed then
						parsed.model = mName
						parsed.fallbackUsed = (idx > 1)
						parsed.jam = currentJam
						parsed.ts = os.time()
						activeModelStr = mName .. (idx > 1 and " [FB]" or "")
						return parsed, nil
					else
						lastErr = mName .. ": JSON invalid"
					end
				else
					lastErr = ("%s: HTTP %d"):format(mName, code)
				end
			else
				lastErr = mName .. ": " .. tostring(res)
			end
			pushLog("9Router fallback dari " .. mName .. " (" .. lastErr .. ")")
		end
	end
	return nil, lastErr
end

------------------- FLOP REMOTE EXECUTION -------------------
local function invokeFlop(action, ...)
	if not FlopRemote then return nil, "Remote Flop tidak ditemukan" end
	if remoteBusy then return nil, "Remote sedang sibuk" end
	remoteBusy = true
	local ok, res = pcall(FlopRemote.InvokeServer, FlopRemote, action, ...)
	remoteBusy = false
	if not ok or type(res) ~= "table" then
		return nil, "InvokeServer gagal: " .. tostring(res)
	end
	if type(res.akun) == "table" then akunData = res.akun end
	if not res.ok then return res, res.pesan or "Ditolak server" end
	return res, nil
end

local function refreshAkun()
	local _, err = invokeFlop("akun")
	if err then pushLog("Akun err: " .. tostring(err)); return false end
	return true
end

local function executeBuy(assetId, nominalRp)
	nominalRp = math.floor(tonumber(nominalRp) or 0)
	local minOrder = (PasarData and PasarData.MIN_ORDER) or 1000
	if nominalRp < minOrder then return false, "Minimal beli " .. formatRp(minOrder) end
	local _, err = invokeFlop("beli", assetId, nominalRp)
	if err then pushLog(("BUY %s gagal: %s"):format(assetId, err)); return false, err end
	lastTradeTick[assetId] = currentJam
	peakPnlById[assetId] = 0
	pushLog(("BUY %s %s OK"):format(assetId, formatRp(nominalRp)))
	return true, "OK"
end

local function executeSellUnit(assetId, qtySell, isAll)
	if not akunData then refreshAkun() end
	local owned = (akunData and akunData.aset and akunData.aset[assetId]) or 0
	if owned <= 0 then return false, "Tidak punya " .. assetId end
	local qty = isAll and owned or math.min(owned, qtySell)
	local _, sellP = getBuySellPrice(assetId)
	local minOrder = (PasarData and PasarData.MIN_ORDER) or 1000
	if not isAll and (qty * (sellP or 0)) < minOrder then
		return false, "Nilai jual < " .. formatRp(minOrder)
	end
	local _, err = invokeFlop("jual", assetId, qty)
	if err then pushLog(("SELL %s gagal: %s"):format(assetId, err)); return false, err end
	lastTradeTick[assetId] = currentJam
	if isAll then peakPnlById[assetId] = nil end
	pushLog(("SELL %s (%s unit) OK"):format(assetId, formatQty(qty)))
	return true, "OK"
end

local function executeWallet(mode, nominalRp)
	nominalRp = math.floor(tonumber(nominalRp) or 0)
	if nominalRp < 1 then return false, "Nominal harus > 0" end
	local _, err = invokeFlop(mode, nominalRp) -- "isi" (Top Up) / "tarik" (Withdraw)
	if err then pushLog((mode == "isi" and "TopUp" or "Withdraw") .. " gagal: " .. err); return false, err end
	pushLog((mode == "isi" and "TopUp +" or "Withdraw ") .. formatRp(nominalRp) .. " OK")
	return true, "OK"
end

------------------- AUTO-TRADE ENGINE -------------------
local function runAutoTradeCycle()
	if not config.autoTrade then return end
	if not refreshAkun() or not akunData then return end

	-- 1. Exit rules (TP / Trailing TP / SL / AI+Quant SELL)
	for id, qty in pairs(akunData.aset or {}) do
		if type(qty) == "number" and qty > 0 then
			local meta = ASET_BY_ID[id]
			if not (config.skipValas and meta and meta.jenis == "Valas") then
				local _, sellP = getBuySellPrice(id)
				local modalRp  = (akunData.modal and akunData.modal[id]) or 0
				local curVal   = qty * (sellP or 0)
				local pnlPct   = modalRp > 0 and ((curVal / modalRp - 1) * 100) or 0
				peakPnlById[id] = math.max(peakPnlById[id] or pnlPct, pnlPct)

				local hitTP = pnlPct >= config.takeProfitPct
				local hitTrail = config.trailingTp and (peakPnlById[id] >= config.takeProfitPct * 0.7) and (pnlPct <= peakPnlById[id] - 2.0) and pnlPct > 1.0
				local hitSL = pnlPct <= -config.stopLossPct
				local qInfo = analysisById[id]
				local aiV   = aiVerdictById[id]
				local aiSell = aiV and aiV.action == "SELL" and aiV.confidence >= config.minConfidence and qInfo and qInfo.direction == "DOWN"

				if hitTP or hitTrail or hitSL or aiSell then
					local why = hitTP and ("TP " .. string.format("%+.1f%%", pnlPct))
						or (hitTrail and ("TrailingTP " .. string.format("%+.1f%%", pnlPct)))
						or (hitSL and ("SL " .. string.format("%+.1f%%", pnlPct)))
						or "AI+Quant SELL"
					pushLog(("Auto-SELL %s (%s)"):format(id, why))
					executeSellUnit(id, qty, true)
					task.wait(0.35)
				end
			end
		end
	end

	-- 2. Entry rules
	local kpi = computeFlopKPIs()
	if kpi.posCount >= config.maxPositions or kpi.saldo < config.orderRp then return end

	local bestId, bestScore = nil, 0
	for _, a in ipairs(getActiveAssets()) do
		if not (config.skipValas and a.jenis == "Valas") then
			local owned = (akunData.aset and akunData.aset[a.id]) or 0
			local cooled = (currentJam - (lastTradeTick[a.id] or -999)) >= 2
			local qInfo = analysisById[a.id]
			local aiV   = aiVerdictById[a.id]
			if owned <= 0 and cooled and qInfo and qInfo.action == "BUY" then
				local score = qInfo.confidence
				local okEntry = false
				if aiV and aiV.jam == currentJam then
					if aiV.action == "BUY" and aiV.confidence >= config.minConfidence then
						score = (qInfo.confidence + aiV.confidence) / 2
						okEntry = true
					end
				elseif not config.autoAiOnTick and qInfo.confidence >= config.minConfidence then
					okEntry = true
				end
				if okEntry and score > bestScore then
					bestScore = score
					bestId = a.id
				end
			end
		end
	end

	if bestId then
		pushLog(("Auto-BUY %s (score %.0f%%)"):format(bestId, bestScore))
		executeBuy(bestId, config.orderRp)
	end
end

------------------- GLASSMORPHISM UI ENGINE -------------------
local function New(cls, props, children)
	local o = Instance.new(cls)
	if props then for k, v in pairs(props) do o[k] = v end end
	if children then for _, c in ipairs(children) do c.Parent = o end end
	return o
end

local function tw(obj, dur, props)
	if not obj then return end
	TweenService:Create(obj, TweenInfo.new(dur or 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props):Play()
end

-- Palet Dark Frosted Glassmorphism (Obsidian + Neon Lime FLOP + Frost Cyan)
local T = {
	BgDeep   = Color3.fromRGB(11, 14, 24),
	Glass    = Color3.fromRGB(20, 25, 42),
	Card     = Color3.fromRGB(28, 35, 58),
	CardSoft = Color3.fromRGB(36, 44, 72),
	Stroke   = Color3.fromRGB(150, 175, 255),
	Text     = Color3.fromRGB(242, 246, 255),
	Muted    = Color3.fromRGB(154, 166, 200),
	Lime     = Color3.fromRGB(186, 248, 86),
	Cyan     = Color3.fromRGB(72, 212, 255),
	Green    = Color3.fromRGB(46, 218, 128),
	Red      = Color3.fromRGB(246, 84, 96),
	Amber    = Color3.fromRGB(252, 194, 68),
	Ink      = Color3.fromRGB(14, 18, 30),
}

local function makeGlassCard(parent, props, children)
	local base = {
		BackgroundColor3 = T.Card,
		BackgroundTransparency = 0.22,
		BorderSizePixel = 0,
		Parent = parent,
	}
	for k, v in pairs(props or {}) do base[k] = v end
	local f = New("Frame", base)
	New("UICorner", { CornerRadius = UDim.new(0, 12), Parent = f })
	local st = New("UIStroke", { Thickness = 1, Color = T.Stroke, Transparency = 0.72, Parent = f })
	New("UIGradient", {
		Rotation = 135,
		Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(120, 160, 255)),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0.85) }),
		Parent = st,
	})
	if children then
		for _, c in ipairs(children) do c.Parent = f end
	end
	return f
end

local blurEffect = New("BlurEffect", {
	Name = "FlopAI_GlassBlur",
	Size = config.glassBlur,
	Enabled = true,
	Parent = Lighting,
})

local screenGui = New("ScreenGui", {
	Name = "FlopAI_GlassTerminal",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	DisplayOrder = 45,
	Parent = PlayerGui,
})

-- Floating Glass Dock Pill (toggle show/hide kapan saja)
local dockBtn = New("TextButton", {
	Name = "FlopAIDock",
	AnchorPoint = Vector2.new(1, 0.5),
	Position = UDim2.new(1, -12, 0.5, 0),
	Size = UDim2.fromOffset(118, 38),
	BackgroundColor3 = T.Glass,
	BackgroundTransparency = 0.14,
	BorderSizePixel = 0,
	Text = "",
	AutoButtonColor = false,
	Parent = screenGui,
}, {
	New("UICorner", { CornerRadius = UDim.new(1, 0) }),
	New("UIStroke", { Thickness = 1.4, Color = T.Lime, Transparency = 0.25 }),
})

local dockLabel = New("TextLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = T.Lime,
	Text = "FLOP AI • 60s",
	Parent = dockBtn,
})

-- Main Glass Window (responsive via UIScale)
local BASE_W, BASE_H = 740, 480
local mainWin = New("Frame", {
	Name = "GlassWindow",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(BASE_W, BASE_H),
	BackgroundColor3 = T.BgDeep,
	BackgroundTransparency = config.glassAlpha,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = screenGui,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 18) }),
})

local mainScale = New("UIScale", { Scale = 1, Parent = mainWin })
local mainStroke = New("UIStroke", { Thickness = 1.5, Color = T.Stroke, Transparency = 0.52, Parent = mainWin })
New("UIGradient", {
	Rotation = 45,
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, T.Cyan),
		ColorSequenceKeypoint.new(0.5, T.Lime),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(168, 120, 255)),
	}),
	Parent = mainStroke,
})

-- Subtle glass sheen backdrop inside window
New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.new(1, 1, 1),
	BackgroundTransparency = 0.94,
	BorderSizePixel = 0,
	ZIndex = 0,
	Parent = mainWin,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 18) }),
	New("UIGradient", {
		Rotation = 125,
		Color = ColorSequence.new(T.Cyan, Color3.fromRGB(150, 90, 255)),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(0.5, 0.95), NumberSequenceKeypoint.new(1, 0.80) }),
	}),
})

local function updateResponsiveScale()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
	local sx = (vp.X * 0.94) / BASE_W
	local sy = (vp.Y * 0.90) / BASE_H
	mainScale.Scale = math.clamp(math.min(sx, sy), 0.52, 1.08)
end
updateResponsiveScale()
if workspace.CurrentCamera then
	conns[#conns + 1] = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveScale)
end

------------------- HEADER BAR -------------------
local header = New("Frame", {
	Size = UDim2.new(1, 0, 0, 42),
	BackgroundColor3 = T.Glass,
	BackgroundTransparency = 0.25,
	BorderSizePixel = 0,
	Parent = mainWin,
})

local titleLbl = New("TextLabel", {
	Position = UDim2.fromOffset(16, 4),
	Size = UDim2.fromOffset(230, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Text,
	Text = "FLOP AI TERMINAL",
	Parent = header,
})

local subTitleLbl = New("TextLabel", {
	Position = UDim2.fromOffset(16, 22),
	Size = UDim2.fromOffset(310, 14),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Muted,
	Text = "Tick #0 • Harga baru 60s • AI: Local Quant",
	Parent = header,
})

-- Countdown progress bar di bawah header
local tickBarBg = New("Frame", {
	Position = UDim2.new(0, 0, 1, -2),
	Size = UDim2.new(1, 0, 0, 2),
	BackgroundColor3 = T.CardSoft,
	BorderSizePixel = 0,
	Parent = header,
})
local tickBarFill = New("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = T.Lime,
	BorderSizePixel = 0,
	Parent = tickBarBg,
})

local function makeHeaderBtn(rightOff, width, text, bg, tc)
	return New("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -rightOff, 0.5, 0),
		Size = UDim2.fromOffset(width, 24),
		BackgroundColor3 = bg,
		BackgroundTransparency = 0.15,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = tc or T.Text,
		Text = text,
		Parent = header,
	}, { New("UICorner", { CornerRadius = UDim.new(0, 7) }) })
end

local btnClose   = makeHeaderBtn(12, 26, "X", T.Red, Color3.new(1, 1, 1))
local btnHide    = makeHeaderBtn(44, 26, "—", T.CardSoft, T.Text)
local btnMask    = makeHeaderBtn(76, 62, "HIDE Rp", T.CardSoft, T.Cyan)
local btnRefresh = makeHeaderBtn(144, 68, "REFRESH", T.CardSoft, T.Lime)

-- Draggable header
local dragging, dragStart, startPos
conns[#conns + 1] = header.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = inp.Position
		startPos = mainWin.Position
	end
end)
conns[#conns + 1] = UserInputService.InputChanged:Connect(function(inp)
	if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
		local d = inp.Position - dragStart
		mainWin.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end)
conns[#conns + 1] = UserInputService.InputEnded:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

------------------- PERSISTENT 5 KPI STRIP (HP > FLOP) -------------------
local kpiStrip = New("Frame", {
	Position = UDim2.fromOffset(12, 48),
	Size = UDim2.new(1, -24, 0, 56),
	BackgroundTransparency = 1,
	Parent = mainWin,
})
New("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	Padding = UDim.new(0, 8),
	SortOrder = Enum.SortOrder.LayoutOrder,
	Parent = kpiStrip,
})

local function makeKpiCard(order, title, accent)
	local card = makeGlassCard(kpiStrip, {
		LayoutOrder = order,
		Size = UDim2.new(0.2, -6.4, 1, 0),
	})
	New("Frame", {
		Size = UDim2.new(0, 3, 1, -14),
		Position = UDim2.fromOffset(6, 7),
		BackgroundColor3 = accent,
		BorderSizePixel = 0,
		Parent = card,
	}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	New("TextLabel", {
		Position = UDim2.fromOffset(14, 5),
		Size = UDim2.new(1, -18, 0, 12),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamSemibold,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Muted,
		Text = title,
		Parent = card,
	})

	local valLbl = New("TextLabel", {
		Position = UDim2.fromOffset(14, 18),
		Size = UDim2.new(1, -18, 0, 20),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBlack,
		TextSize = 14,
		TextScaled = true,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Text,
		Text = "Rp0",
		Parent = card,
	}, { New("UITextSizeConstraint", { MaxTextSize = 15 }) })

	local subLbl = New("TextLabel", {
		Position = UDim2.fromOffset(14, 38),
		Size = UDim2.new(1, -18, 0, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamSemibold,
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Muted,
		Text = "-",
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = card,
	})

	return valLbl, subLbl
end

local kpiTotalVal,  kpiTotalSub  = makeKpiCard(1, "TOTAL NILAI ASET", T.Lime)
local kpiTunaiVal,  kpiTunaiSub  = makeKpiCard(2, "TUNAI DI FLOP",    T.Cyan)
local kpiAsetVal,   kpiAsetSub   = makeKpiCard(3, "ASET DIMILIKI",    Color3.fromRGB(168, 130, 255))
local kpiPnl12Val,  kpiPnl12Sub  = makeKpiCard(4, "UNTUNG/RUGI 12J",  T.Green)
local kpiNetVal,    kpiNetSub    = makeKpiCard(5, "UNTUNG BERSIH",    T.Amber)

------------------- NAVIGATION TABS -------------------
local navRow = New("Frame", {
	Position = UDim2.fromOffset(12, 110),
	Size = UDim2.new(1, -24, 0, 28),
	BackgroundTransparency = 1,
	Parent = mainWin,
})
New("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	Padding = UDim.new(0, 6),
	SortOrder = Enum.SortOrder.LayoutOrder,
	Parent = navRow,
})

local pageContainer = New("Frame", {
	Position = UDim2.fromOffset(12, 144),
	Size = UDim2.new(1, -24, 1, -156),
	BackgroundTransparency = 1,
	Parent = mainWin,
})

local navBtns, pages = {}, {}

local function switchPage(id)
	activePage = id
	for k, p in pairs(pages) do p.Visible = (k == id) end
	for k, b in pairs(navBtns) do
		local on = (k == id)
		tw(b, 0.14, {
			BackgroundColor3 = on and T.Lime or T.Card,
			BackgroundTransparency = on and 0.05 or 0.30,
		})
		b.TextColor3 = on and T.Ink or T.Text
	end
end

for idx, def in ipairs({
	{ id = "market",  label = "Market & Chart" },
	{ id = "porto",   label = "Portofolio & Wallet" },
	{ id = "riwayat", label = "Riwayat & Sultan" },
	{ id = "auto",    label = "Auto & Learning" },
	{ id = "ai",      label = "9Router AI" },
}) do
	local b = New("TextButton", {
		LayoutOrder = idx,
		Size = UDim2.new(0.2, -4.8, 1, 0),
		BackgroundColor3 = T.Card,
		BackgroundTransparency = 0.30,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = T.Text,
		Text = def.label,
		Parent = navRow,
	}, {
		New("UICorner", { CornerRadius = UDim.new(0, 8) }),
		New("UIStroke", { Thickness = 1, Color = T.Stroke, Transparency = 0.78 }),
	})
	local pg = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = pageContainer,
	})
	b.MouseButton1Click:Connect(function() switchPage(def.id) end)
	navBtns[def.id] = b
	pages[def.id] = pg
end

------------------- PAGE 1: MARKET & CHART -------------------
local pMarket = pages.market
local refreshAllUI -- forward decl

-- Left column: Filter + Sort + Asset List
local leftCol = New("Frame", {
	Size = UDim2.new(0.41, -5, 1, 0),
	BackgroundTransparency = 1,
	Parent = pMarket,
})

local filterRow = New("Frame", {
	Size = UDim2.new(1, 0, 0, 22),
	BackgroundTransparency = 1,
	Parent = leftCol,
})
New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3), Parent = filterRow })

local filterBtns = {}
for _, fn in ipairs({ "All", "Kripto", "Saham", "Global", "Valas", "Own" }) do
	local fb = New("TextButton", {
		Size = UDim2.new(1 / 6, -2.5, 1, 0),
		BackgroundColor3 = T.Card,
		BackgroundTransparency = 0.25,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextColor3 = T.Text,
		Text = fn,
		Parent = filterRow,
	}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })
	fb.MouseButton1Click:Connect(function()
		activeFilter = fn
		if refreshAllUI then refreshAllUI() end
	end)
	filterBtns[fn] = fb
end

local sortRow = New("Frame", {
	Position = UDim2.fromOffset(0, 26),
	Size = UDim2.new(1, 0, 0, 20),
	BackgroundTransparency = 1,
	Parent = leftCol,
})
New("TextLabel", {
	Size = UDim2.fromOffset(42, 20),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamSemibold,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Muted,
	Text = "SORT:",
	Parent = sortRow,
})
local sortBtns = {}
for idx, sn in ipairs({ "AI", "12H", "Z", "OWN" }) do
	local sb = New("TextButton", {
		Position = UDim2.fromOffset(42 + (idx - 1) * 58, 0),
		Size = UDim2.fromOffset(54, 19),
		BackgroundColor3 = T.CardSoft,
		BackgroundTransparency = 0.3,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextColor3 = T.Text,
		Text = sn,
		Parent = sortRow,
	}, { New("UICorner", { CornerRadius = UDim.new(0, 5) }) })
	sb.MouseButton1Click:Connect(function()
		activeSort = sn
		if refreshAllUI then refreshAllUI() end
	end)
	sortBtns[sn] = sb
end

local assetListFrame = makeGlassCard(leftCol, {
	Position = UDim2.fromOffset(0, 50),
	Size = UDim2.new(1, 0, 1, -50),
})
local assetScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(5, 5),
	Size = UDim2.new(1, -10, 1, -10),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = T.Lime,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = assetListFrame,
}, {
	New("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }),
})

-- Right column: Detail Terminal (Chart + Position + Quant/AI + Order Form)
local rightCard = makeGlassCard(pMarket, {
	Position = UDim2.new(0.41, 5, 0, 0),
	Size = UDim2.new(0.59, -5, 1, 0),
})
local detailScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(8, 6),
	Size = UDim2.new(1, -16, 1, -12),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = T.Cyan,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = rightCard,
}, {
	New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
})

-- Detail Header
local detHead = New("Frame", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Parent = detailScroll })
local detTitle = New("TextLabel", {
	Size = UDim2.new(0.68, 0, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Text,
	Text = "GRNG — Gorengan Coin",
	Parent = detHead,
})
local detPrice = New("TextLabel", {
	Position = UDim2.fromOffset(0, 18),
	Size = UDim2.new(0.75, 0, 0, 15),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Green,
	Text = "Rp0 (+0.0%)",
	Parent = detHead,
})
local detRiskPill = New("TextLabel", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, 0, 0, 2),
	Size = UDim2.fromOffset(88, 18),
	BackgroundColor3 = T.CardSoft,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 9,
	TextColor3 = T.Amber,
	Text = "HIGH RISK",
	Parent = detHead,
}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

-- Interactive 49-tick Chart Card
local chartCard = New("Frame", {
	LayoutOrder = 2,
	Size = UDim2.new(1, 0, 0, 96),
	BackgroundColor3 = Color3.fromRGB(13, 17, 30),
	BackgroundTransparency = 0.12,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = detailScroll,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 10) }),
	New("UIStroke", { Thickness = 1, Color = T.Stroke, Transparency = 0.78 }),
})
local chartCanvas = New("Frame", {
	Position = UDim2.fromOffset(8, 14),
	Size = UDim2.new(1, -16, 1, -28),
	BackgroundTransparency = 1,
	Parent = chartCard,
})
local chartHiLbl = New("TextLabel", {
	Position = UDim2.fromOffset(8, 2),
	Size = UDim2.new(0.5, 0, 0, 12),
	BackgroundTransparency = 1,
	Font = Enum.Font.Code,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Muted,
	Text = "Hi: -",
	Parent = chartCard,
})
local chartLegendLbl = New("TextLabel", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -8, 0, 2),
	Size = UDim2.new(0.5, 0, 0, 12),
	BackgroundTransparency = 1,
	Font = Enum.Font.Code,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Right,
	TextColor3 = T.Cyan,
	Text = "Biru=Dasar • Kuning=AvgModal",
	Parent = chartCard,
})
local chartLoLbl = New("TextLabel", {
	Position = UDim2.new(0, 8, 1, -13),
	Size = UDim2.new(1, -16, 0, 12),
	BackgroundTransparency = 1,
	Font = Enum.Font.Code,
	TextSize = 9,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Muted,
	Text = "Lo: - • 49 tick (12 jam game)",
	Parent = chartCard,
})

-- Position Strip (Asetmu: Jumlah | Nilai | Avg Modal | Untung)
local posGrid = New("Frame", {
	LayoutOrder = 3,
	Size = UDim2.new(1, 0, 0, 34),
	BackgroundColor3 = T.CardSoft,
	BackgroundTransparency = 0.4,
	BorderSizePixel = 0,
	Parent = detailScroll,
}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })
local posLbl = New("TextLabel", {
	Position = UDim2.fromOffset(8, 2),
	Size = UDim2.new(1, -16, 1, -4),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamSemibold,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Text,
	Text = "Asetmu: Belum punya aset ini.",
	Parent = posGrid,
})

-- Quant & AI Verdict Box
local aiBox = New("Frame", {
	LayoutOrder = 4,
	Size = UDim2.new(1, 0, 0, 86),
	BackgroundColor3 = Color3.fromRGB(22, 32, 58),
	BackgroundTransparency = 0.18,
	BorderSizePixel = 0,
	Parent = detailScroll,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 10) }),
	New("UIStroke", { Thickness = 1, Color = T.Cyan, Transparency = 0.6 }),
	New("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
})
local quantInfoLbl = New("TextLabel", {
	Size = UDim2.new(1, 0, 0, 34),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamSemibold,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = T.Text,
	Text = "Quant: -",
	Parent = aiBox,
})
local aiVerdictLbl = New("TextLabel", {
	Position = UDim2.fromOffset(0, 36),
	Size = UDim2.new(1, 0, 1, -36),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = T.Cyan,
	Text = "9Router AI: Klik 'Ask AI' atau 'Scan Top 3'.",
	Parent = aiBox,
})

-- AI Action Buttons
local aiBtnRow = New("Frame", { LayoutOrder = 5, Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Parent = detailScroll })
New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), Parent = aiBtnRow })

local btnAskOne = New("TextButton", {
	Size = UDim2.new(0.5, -3, 1, 0),
	BackgroundColor3 = T.Cyan,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = T.Ink,
	Text = "Ask 9Router AI (Aset Ini)",
	Parent = aiBtnRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 7) }) })

local btnScanTop3 = New("TextButton", {
	Size = UDim2.new(0.5, -3, 1, 0),
	BackgroundColor3 = Color3.fromRGB(130, 108, 255),
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = Color3.new(1, 1, 1),
	Text = "Scan Top 3 Peluang (AI)",
	Parent = aiBtnRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 7) }) })

-- Order Form Card (Beli / Jual + 25/50/75/100% + Perkiraan Dapat)
local orderCard = New("Frame", {
	LayoutOrder = 6,
	Size = UDim2.new(1, 0, 0, 118),
	BackgroundColor3 = T.CardSoft,
	BackgroundTransparency = 0.32,
	BorderSizePixel = 0,
	Parent = detailScroll,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 10) }),
	New("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
})

local modeRow = New("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Parent = orderCard })
local btnModeBeli = New("TextButton", {
	Size = UDim2.new(0.5, -3, 1, 0),
	BackgroundColor3 = T.Green,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = T.Ink,
	Text = "MODE BELI",
	Parent = modeRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })

local btnModeJual = New("TextButton", {
	Position = UDim2.new(0.5, 3, 0, 0),
	Size = UDim2.new(0.5, -3, 1, 0),
	BackgroundColor3 = T.Card,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = T.Text,
	Text = "MODE JUAL",
	Parent = modeRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })

local nominalBox = New("TextBox", {
	Position = UDim2.fromOffset(0, 30),
	Size = UDim2.new(0.54, -4, 0, 24),
	BackgroundColor3 = T.BgDeep,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 11,
	TextColor3 = T.Text,
	PlaceholderText = "Nominal Rp (min 1000)",
	Text = tostring(orderNominalRp),
	ClearTextOnFocus = false,
	Parent = orderCard,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 6) }),
	New("UIPadding", { PaddingLeft = UDim.new(0, 8) }),
})

local pctHolder = New("Frame", {
	Position = UDim2.new(0.54, 2, 0, 30),
	Size = UDim2.new(0.46, -2, 0, 24),
	BackgroundTransparency = 1,
	Parent = orderCard,
})
New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3), Parent = pctHolder })

local estLbl = New("TextLabel", {
	Position = UDim2.fromOffset(0, 58),
	Size = UDim2.new(1, 0, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Muted,
	Text = "Perkiraan dapat: -",
	Parent = orderCard,
})

local btnExecOrder = New("TextButton", {
	Position = UDim2.fromOffset(0, 78),
	Size = UDim2.new(1, 0, 0, 26),
	BackgroundColor3 = T.Green,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextColor3 = T.Ink,
	Text = "EKSEKUSI BELI GRNG",
	Parent = orderCard,
}, { New("UICorner", { CornerRadius = UDim.new(0, 7) }) })

local function updateOrderPreview()
	btnModeBeli.BackgroundColor3 = orderMode == "beli" and T.Green or T.Card
	btnModeBeli.TextColor3       = orderMode == "beli" and T.Ink or T.Text
	btnModeJual.BackgroundColor3 = orderMode == "jual" and T.Red or T.Card
	btnModeJual.TextColor3       = orderMode == "jual" and Color3.new(1, 1, 1) or T.Text
	btnExecOrder.BackgroundColor3 = orderMode == "beli" and T.Green or T.Red
	btnExecOrder.TextColor3       = orderMode == "beli" and T.Ink or Color3.new(1, 1, 1)
	btnExecOrder.Text = (orderMode == "beli" and "EKSEKUSI BELI " or "EKSEKUSI JUAL ") .. selectedAsset

	local buyP, sellP = getBuySellPrice(selectedAsset)
	local fee = getFeeRate()
	if orderMode == "beli" then
		local qty = (buyP and buyP > 0) and (orderNominalRp * (1 - fee) / buyP) or 0
		estLbl.Text = ("Est. dapat: %s %s (fee %.1f%%)"):format(formatQty(qty), selectedAsset, fee * 100)
	else
		local owned = (akunData and akunData.aset and akunData.aset[selectedAsset]) or 0
		local qtySell = sellAllFlag and owned or ((sellP and sellP > 0) and (orderNominalRp / sellP) or 0)
		local estRp = qtySell * (sellP or 0) * (1 - fee)
		estLbl.Text = ("Est. terima: %s (%s %s%s)"):format(formatRp(estRp), formatQty(qtySell), selectedAsset, sellAllFlag and " ALL" or "")
	end
end

for _, pct in ipairs({ 25, 50, 75, 100 }) do
	local pb = New("TextButton", {
		Size = UDim2.new(0.25, -2.5, 1, 0),
		BackgroundColor3 = T.Card,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 9,
		TextColor3 = T.Lime,
		Text = pct .. "%",
		Parent = pctHolder,
	}, { New("UICorner", { CornerRadius = UDim.new(0, 5) }) })
	pb.MouseButton1Click:Connect(function()
		if orderMode == "beli" then
			local saldo = (akunData and akunData.saldo) or 0
			orderNominalRp = math.floor(saldo * pct / 100)
			sellAllFlag = false
		else
			local owned = (akunData and akunData.aset and akunData.aset[selectedAsset]) or 0
			local _, sellP = getBuySellPrice(selectedAsset)
			orderNominalRp = math.floor(owned * (sellP or 0) * pct / 100)
			sellAllFlag = (pct == 100)
		end
		nominalBox.Text = tostring(orderNominalRp)
		updateOrderPreview()
	end)
end

nominalBox.FocusLost:Connect(function()
	orderNominalRp = math.max(0, math.floor(tonumber(nominalBox.Text:gsub("%D", "")) or 0))
	nominalBox.Text = tostring(orderNominalRp)
	sellAllFlag = false
	updateOrderPreview()
end)

btnModeBeli.MouseButton1Click:Connect(function() orderMode = "beli"; sellAllFlag = false; updateOrderPreview() end)
btnModeJual.MouseButton1Click:Connect(function() orderMode = "jual"; sellAllFlag = false; updateOrderPreview() end)

local function drawAssetChart(id, hist)
	chartCanvas:ClearAllChildren()
	if type(hist) ~= "table" or #hist < 2 then return end

	local meta = ASET_BY_ID[id] or {}
	local owned = (akunData and akunData.aset and akunData.aset[id]) or 0
	local modal = (akunData and akunData.modal and akunData.modal[id]) or 0
	local avgModal = owned > 0 and (modal / owned) or nil

	local minV, maxV = math.huge, -math.huge
	for _, v in ipairs(hist) do
		if v < minV then minV = v end
		if v > maxV then maxV = v end
	end
	if meta.dasar then
		minV = math.min(minV, meta.dasar)
		maxV = math.max(maxV, meta.dasar)
	end
	if avgModal then
		minV = math.min(minV, avgModal)
		maxV = math.max(maxV, avgModal)
	end

	local span = math.max(maxV - minV, maxV * 0.002, 1e-6)
	local lo, hi = minV - span * 0.1, maxV + span * 0.1
	local w = math.max(200, chartCanvas.AbsoluteSize.X)
	local h = math.max(50, chartCanvas.AbsoluteSize.Y)

	local function yOf(val)
		return h - ((val - lo) / (hi - lo)) * h
	end

	-- Garis Nilai Dasar (OU Mean Anchor)
	if meta.dasar then
		New("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = T.Cyan,
			BackgroundTransparency = 0.55,
			Position = UDim2.fromOffset(0, yOf(meta.dasar)),
			Size = UDim2.new(1, 0, 0, 1),
			Parent = chartCanvas,
		})
	end

	-- Garis Avg Modal (jika punya posisi)
	if avgModal then
		New("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = T.Amber,
			BackgroundTransparency = 0.35,
			Position = UDim2.fromOffset(0, yOf(avgModal)),
			Size = UDim2.new(1, 0, 0, 1),
			Parent = chartCanvas,
		})
	end

	local lineCol = hist[#hist] >= hist[1] and T.Green or T.Red
	local n = #hist
	for i = 2, n do
		local x1, y1 = (i - 2) / (n - 1) * w, yOf(hist[i - 1])
		local x2, y2 = (i - 1) / (n - 1) * w, yOf(hist[i])
		local dx, dy = x2 - x1, y2 - y1
		local len = math.sqrt(dx * dx + dy * dy)
		New("Frame", {
			BorderSizePixel = 0,
			BackgroundColor3 = lineCol,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset((x1 + x2) / 2, (y1 + y2) / 2),
			Size = UDim2.fromOffset(len + 1.2, 2.2),
			Rotation = math.deg(math.atan2(dy, dx)),
			Parent = chartCanvas,
		})
	end

	-- Dot harga terakhir
	New("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(w, yOf(hist[n])),
		Size = UDim2.fromOffset(7, 7),
		BackgroundColor3 = T.Lime,
		BorderSizePixel = 0,
		Parent = chartCanvas,
	}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	chartHiLbl.Text = "Hi: " .. formatRp(maxV) .. " | Dasar: " .. formatRp(meta.dasar or 0)
	chartLoLbl.Text = "Lo: " .. formatRp(minV) .. " • 49 tick (12 jam game)"
end

------------------- PAGE 2: PORTOFOLIO & WALLET -------------------
local pPorto = pages.porto

-- Left: Portfolio Allocation Bar + Holdings List + Panic Sell
local portoCard = makeGlassCard(pPorto, { Size = UDim2.new(0.60, -5, 1, 0) })
New("TextLabel", {
	Position = UDim2.fromOffset(12, 8),
	Size = UDim2.new(0.6, 0, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Text,
	Text = "ALOKASI PORTOFOLIO",
	Parent = portoCard,
})

local btnPanicSell = New("TextButton", {
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -10, 0, 7),
	Size = UDim2.fromOffset(108, 22),
	BackgroundColor3 = T.Red,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	TextColor3 = Color3.new(1, 1, 1),
	Text = "PANIC SELL ALL",
	Parent = portoCard,
}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })

local allocBar = New("Frame", {
	Position = UDim2.fromOffset(12, 34),
	Size = UDim2.new(1, -24, 0, 14),
	BackgroundColor3 = T.BgDeep,
	BorderSizePixel = 0,
	ClipsDescendants = true,
	Parent = portoCard,
}, {
	New("UICorner", { CornerRadius = UDim.new(1, 0) }),
	New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder }),
})

local holdingsScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(10, 56),
	Size = UDim2.new(1, -20, 1, -64),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = T.Lime,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = portoCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }) })

-- Right: Wallet Top Up & Withdraw
local walletCard = makeGlassCard(pPorto, {
	Position = UDim2.new(0.60, 5, 0, 0),
	Size = UDim2.new(0.40, -5, 1, 0),
})
local walletPad = New("Frame", {
	Position = UDim2.fromOffset(12, 10),
	Size = UDim2.new(1, -24, 1, -20),
	BackgroundTransparency = 1,
	Parent = walletCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }) })

New("TextLabel", {
	LayoutOrder = 1,
	Size = UDim2.new(1, 0, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Lime,
	Text = "WALLET (TOP UP / WD)",
	Parent = walletPad,
})

local walletBalanceLbl = New("TextLabel", {
	LayoutOrder = 2,
	Size = UDim2.new(1, 0, 0, 38),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamSemibold,
	TextSize = 11,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Text,
	Text = "Dompet Uang: Rp0\nSaldo FLOP: Rp0",
	Parent = walletPad,
})

local walletBox = New("TextBox", {
	LayoutOrder = 3,
	Size = UDim2.new(1, 0, 0, 30),
	BackgroundColor3 = T.BgDeep,
	BackgroundTransparency = 0.2,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBold,
	TextSize = 12,
	TextColor3 = T.Text,
	PlaceholderText = "Masukkan nominal Rp...",
	Text = "",
	ClearTextOnFocus = false,
	Parent = walletPad,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 8) }),
	New("UIPadding", { PaddingLeft = UDim.new(0, 10) }),
})

local walletPctRow = New("Frame", { LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Parent = walletPad })
New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), Parent = walletPctRow })
for _, pct in ipairs({ 25, 50, 75, 100 }) do
	local wb = New("TextButton", {
		Size = UDim2.new(0.25, -3, 1, 0),
		BackgroundColor3 = T.CardSoft,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextColor3 = T.Cyan,
		Text = pct .. "%",
		Parent = walletPctRow,
	}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })
	wb.MouseButton1Click:Connect(function()
		local base = getWalletUang()
		if base <= 0 then base = (akunData and akunData.saldo) or 0 end
		walletBox.Text = tostring(math.floor(base * pct / 100))
	end)
end

local btnTopUp = New("TextButton", {
	LayoutOrder = 5,
	Size = UDim2.new(1, 0, 0, 30),
	BackgroundColor3 = T.Lime,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextColor3 = T.Ink,
	Text = "TOP UP KE SALDO FLOP",
	Parent = walletPad,
}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

local btnWithdraw = New("TextButton", {
	LayoutOrder = 6,
	Size = UDim2.new(1, 0, 0, 30),
	BackgroundColor3 = T.CardSoft,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextColor3 = T.Text,
	Text = "WITHDRAW KE DOMPET",
	Parent = walletPad,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 8) }),
	New("UIStroke", { Thickness = 1, Color = T.Cyan, Transparency = 0.5 }),
})

------------------- PAGE 3: RIWAYAT, BERITA & SULTAN -------------------
local pRiwayat = pages.riwayat

local historyCard = makeGlassCard(pRiwayat, { Size = UDim2.new(0.55, -5, 1, 0) })
New("TextLabel", {
	Position = UDim2.fromOffset(12, 8),
	Size = UDim2.new(1, -24, 0, 18),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 12,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Text,
	Text = "RIWAYAT TRANSAKSI FLOP",
	Parent = historyCard,
})
local historyScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(8, 30),
	Size = UDim2.new(1, -16, 1, -38),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = T.Lime,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = historyCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }) })

-- Right split: Berita Pasar (top) + Papan Sultan Trader (bottom)
local beritaCard = makeGlassCard(pRiwayat, {
	Position = UDim2.new(0.55, 5, 0, 0),
	Size = UDim2.new(0.45, -5, 0.50, -4),
})
New("TextLabel", {
	Position = UDim2.fromOffset(10, 6),
	Size = UDim2.new(1, -20, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Amber,
	Text = "BERITA PASAR LIVE (KLIK ASET)",
	Parent = beritaCard,
})
local beritaScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(8, 24),
	Size = UDim2.new(1, -16, 1, -30),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = beritaCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })

local sultanCard = makeGlassCard(pRiwayat, {
	Position = UDim2.new(0.55, 5, 0.50, 4),
	Size = UDim2.new(0.45, -5, 0.50, -4),
})
New("TextLabel", {
	Position = UDim2.fromOffset(10, 6),
	Size = UDim2.new(1, -20, 0, 16),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Lime,
	Text = "PAPAN SULTAN TRADER (TOP 10)",
	Parent = sultanCard,
})
local sultanScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(8, 24),
	Size = UDim2.new(1, -16, 1, -30),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = sultanCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }) })

------------------- PAGE 4: AUTO & LEARNING -------------------
local pAuto = pages.auto

local autoCtrlCard = makeGlassCard(pAuto, { Size = UDim2.new(0.50, -5, 1, 0) })
local autoScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(10, 8),
	Size = UDim2.new(1, -20, 1, -16),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = autoCtrlCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) })

local function makeToggleRow(parent, order, text, initVal, onChange)
	local row = New("Frame", { LayoutOrder = order, Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Parent = parent })
	New("TextLabel", {
		Size = UDim2.new(1, -76, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamSemibold,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Text,
		Text = text,
		Parent = row,
	})
	local btn = New("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(68, 22),
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBlack,
		TextSize = 10,
		Parent = row,
	}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

	local st = initVal
	local function paint()
		btn.BackgroundColor3 = st and T.Lime or T.CardSoft
		btn.TextColor3 = st and T.Ink or T.Muted
		btn.Text = st and "ON" or "OFF"
	end
	paint()
	btn.MouseButton1Click:Connect(function()
		st = not st
		paint()
		onChange(st)
		saveConfig()
	end)
	return btn
end

local function makeNumField(parent, order, label, initVal, onSet)
	local row = New("Frame", { LayoutOrder = order, Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Parent = parent })
	New("TextLabel", {
		Size = UDim2.new(0.58, 0, 1, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamSemibold,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Text,
		Text = label,
		Parent = row,
	})
	local tb = New("TextBox", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.new(0.40, 0, 0, 22),
		BackgroundColor3 = T.BgDeep,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = T.Cyan,
		Text = tostring(initVal),
		ClearTextOnFocus = false,
		Parent = row,
	}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })
	tb.FocusLost:Connect(function()
		local n = tonumber(tb.Text)
		if n then
			onSet(n)
			saveConfig()
		end
	end)
	return tb
end

makeToggleRow(autoScroll, 1, "Auto-AI 9Router tiap Tick (60s)", config.autoAiOnTick, function(v) config.autoAiOnTick = v; pushLog("Auto-AI: " .. (v and "ON" or "OFF")) end)
makeToggleRow(autoScroll, 2, "Auto-Trade (Guardrail TP/SL)", config.autoTrade, function(v) config.autoTrade = v; pushLog("Auto-Trade: " .. (v and "ON" or "OFF")) end)
makeToggleRow(autoScroll, 3, "Trailing Take Profit (-2% peak)", config.trailingTp, function(v) config.trailingTp = v end)
makeToggleRow(autoScroll, 4, "Skip Valas USD (Spread 2.5%)", config.skipValas, function(v) config.skipValas = v end)
makeNumField(autoScroll, 5, "Nominal Order Auto (Rp)", config.orderRp, function(n) config.orderRp = math.max(1000, math.floor(n)) end)
makeNumField(autoScroll, 6, "Min Confidence (%)", config.minConfidence, function(n) config.minConfidence = math.clamp(math.floor(n), 50, 95) end)
makeNumField(autoScroll, 7, "Take Profit (%)", config.takeProfitPct, function(n) config.takeProfitPct = math.clamp(n, 1, 100) end)
makeNumField(autoScroll, 8, "Stop Loss (%)", config.stopLossPct, function(n) config.stopLossPct = math.clamp(n, 1, 90) end)
makeNumField(autoScroll, 9, "Max Posisi Terbuka", config.maxPositions, function(n) config.maxPositions = math.clamp(math.floor(n), 1, 10) end)

-- Right: Online Learning Stats + Live Log Console
local learnCard = makeGlassCard(pAuto, {
	Position = UDim2.new(0.50, 5, 0, 0),
	Size = UDim2.new(0.50, -5, 1, 0),
})
local learnSummaryLbl = New("TextLabel", {
	Position = UDim2.fromOffset(10, 8),
	Size = UDim2.new(1, -20, 0, 74),
	BackgroundTransparency = 1,
	Font = Enum.Font.GothamSemibold,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = T.Text,
	Text = "Online Learning Summary...",
	Parent = learnCard,
})

local logBox = New("TextLabel", {
	Position = UDim2.fromOffset(10, 86),
	Size = UDim2.new(1, -20, 1, -96),
	BackgroundColor3 = T.BgDeep,
	BackgroundTransparency = 0.18,
	BorderSizePixel = 0,
	Font = Enum.Font.Code,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top,
	TextColor3 = Color3.fromRGB(190, 220, 255),
	Text = "Terminal siap...",
	Parent = learnCard,
}, {
	New("UICorner", { CornerRadius = UDim.new(0, 8) }),
	New("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
})

------------------- PAGE 5: 9ROUTER AI & GLASS CONFIG -------------------
local pAi = pages.ai
local aiCfgCard = makeGlassCard(pAi, { Size = UDim2.fromScale(1, 1) })
local aiCfgScroll = New("ScrollingFrame", {
	Position = UDim2.fromOffset(12, 10),
	Size = UDim2.new(1, -24, 1, -20),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ScrollBarThickness = 3,
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.new(),
	Parent = aiCfgCard,
}, { New("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }) })

local function makeCfgInput(order, label, init, ph)
	local wrap = New("Frame", { LayoutOrder = order, Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Parent = aiCfgScroll })
	New("TextLabel", {
		Size = UDim2.new(1, 0, 0, 14),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Muted,
		Text = label,
		Parent = wrap,
	})
	local tb = New("TextBox", {
		Position = UDim2.fromOffset(0, 16),
		Size = UDim2.new(1, 0, 0, 26),
		BackgroundColor3 = T.BgDeep,
		BackgroundTransparency = 0.2,
		BorderSizePixel = 0,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = T.Text,
		PlaceholderText = ph or "",
		Text = init or "",
		ClearTextOnFocus = false,
		Parent = wrap,
	}, {
		New("UICorner", { CornerRadius = UDim.new(0, 7) }),
		New("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
	})
	return tb
end

local cfgUrlBox   = makeCfgInput(1, "9ROUTER BASE URL (OpenAI Compatible)", config.baseUrl, "https://9router.dentsweb.my.id/v1")
local cfgKeyBox   = makeCfgInput(2, "9ROUTER API KEY (Tersimpan lokal di " .. CONFIG_FILE .. ", aman tidak hardcode)", config.apiKey, "sk-...")
local cfgModelBox = makeCfgInput(3, "MODEL FALLBACK CHAIN (Urutan: Utama, Fallback 1, Fallback 2)", table.concat(config.models, ","), "axyz-combos,hermes-combos,bemfkgumi-combos")
local cfgBlurBox  = makeCfgInput(4, "GLASS BLUR SIZE (0 - 20, default 8)", tostring(config.glassBlur), "8")

local cfgBtnRow = New("Frame", { LayoutOrder = 5, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Parent = aiCfgScroll })
New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), Parent = cfgBtnRow })

local btnSaveCfg = New("TextButton", {
	Size = UDim2.new(0.34, -5, 1, 0),
	BackgroundColor3 = T.Lime,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextColor3 = T.Ink,
	Text = "SAVE CONFIG",
	Parent = cfgBtnRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

local btnTest9R = New("TextButton", {
	Size = UDim2.new(0.34, -5, 1, 0),
	BackgroundColor3 = T.Cyan,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextColor3 = T.Ink,
	Text = "TEST 9ROUTER",
	Parent = cfgBtnRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

local btnResetLearn = New("TextButton", {
	Size = UDim2.new(0.32, -5, 1, 0),
	BackgroundColor3 = T.Red,
	BorderSizePixel = 0,
	Font = Enum.Font.GothamBlack,
	TextSize = 11,
	TextColor3 = Color3.new(1, 1, 1),
	Text = "RESET LEARNING",
	Parent = cfgBtnRow,
}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

local cfgStatusLbl = New("TextLabel", {
	LayoutOrder = 6,
	Size = UDim2.new(1, 0, 0, 36),
	BackgroundTransparency = 1,
	Font = Enum.Font.Gotham,
	TextSize = 10,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	TextColor3 = T.Muted,
	Text = "GameId: " .. tostring(game.GameId) .. " | PlaceId: " .. tostring(game.PlaceId),
	Parent = aiCfgScroll,
})

------------------- UI REFRESH FUNCTIONS -------------------
local function maskOr(txt)
	return hideBalance and "Rp ••••••" or txt
end

local function refreshDetailPanel()
	local info = analysisById[selectedAsset]
	local hist = hargaMap[selectedAsset]
	if not info then return end

	local meta = ASET_BY_ID[selectedAsset] or {}
	detTitle.Text = ("%s — %s (%s)"):format(info.id, info.nama, info.jenis)
	local spreadTxt = meta.spread and (" • Spread " .. string.format("%.1f%%", meta.spread * 100)) or ""
	detPrice.Text = ("%s  |  1t: %+.2f%%  |  12h: %+.2f%%%s"):format(formatRp(info.price), info.chg1t, info.chg12h, spreadTxt)
	detPrice.TextColor3 = info.chg12h >= 0 and T.Green or T.Red

	local rCol = info.sifat == "liar" and T.Red or (info.sifat == "sedang" and T.Amber or T.Green)
	detRiskPill.Text = info.sifat == "liar" and "HIGH RISK" or (info.sifat == "sedang" and "MEDIUM RISK" or "LOW RISK")
	detRiskPill.TextColor3 = rCol

	drawAssetChart(selectedAsset, hist)

	local owned = (akunData and akunData.aset and akunData.aset[selectedAsset]) or 0
	if owned > 0 then
		local _, sellP = getBuySellPrice(selectedAsset)
		local val = owned * (sellP or 0)
		local modal = (akunData and akunData.modal and akunData.modal[selectedAsset]) or val
		local pnl = val - modal
		local pct = modal > 0 and (pnl / modal * 100) or 0
		posLbl.Text = ("Asetmu: %s %s  |  Nilai: %s  |  Avg: %s  |  Untung: %s (%+.1f%%)"):format(
			formatQty(owned), selectedAsset, maskOr(formatRp(val)), formatRp(modal / owned), maskOr((pnl >= 0 and "+" or "") .. formatRp(pnl)), pct
		)
		posLbl.TextColor3 = pnl >= 0 and T.Green or T.Red
	else
		posLbl.Text = "Asetmu: Belum memiliki " .. selectedAsset .. " • Saldo siap: " .. maskOr(formatRp(akunData and akunData.saldo or 0))
		posLbl.TextColor3 = T.Muted
	end

	local newsLine = info.newsText and (" | Berita: " .. info.newsText) or ""
	quantInfoLbl.Text = ("QUANT: %s (%s %d%%) • OU Z=%.2f • RSI10=%.0f • Pola '%s' (U:%d D:%d) • WR %.1f%% (%d tick, streak %d)%s"):format(
		info.action, info.direction, info.confidence, info.zScore, info.rsi,
		info.patKey, info.patUp, info.patDn, info.winrate, info.totalSamples, info.streak, newsLine
	)

	local aiV = aiVerdictById[selectedAsset]
	if aiV then
		aiVerdictLbl.Text = ("9ROUTER [%s]: %s (%s %d%%) • TP +%.1f%% / SL -%.1f%%\nAlasan: %s"):format(
			aiV.model or "?", aiV.action, aiV.direction, aiV.confidence, aiV.targetPct, aiV.stopPct, aiV.reason
		)
		aiVerdictLbl.TextColor3 = aiV.action == "BUY" and T.Green or (aiV.action == "SELL" and T.Red or T.Cyan)
	else
		aiVerdictLbl.Text = ("9ROUTER AI (%s): Belum di-scan untuk %s. Klik tombol di bawah untuk analisa AI."):format(
			trim(config.apiKey) ~= "" and (config.models[1] or "9Router") or "API Key kosong", selectedAsset
		)
		aiVerdictLbl.TextColor3 = T.Muted
	end

	updateOrderPreview()
end

local function refreshPortoPage(kpi)
	allocBar:ClearAllChildren()
	New("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, Parent = allocBar })
	for _, ch in ipairs(holdingsScroll:GetChildren()) do
		if ch:IsA("GuiObject") then ch:Destroy() end
	end

	local items = {}
	if akunData and type(akunData.aset) == "table" then
		for id, qty in pairs(akunData.aset) do
			if type(qty) == "number" and qty > 0 then
				local _, sellP = getBuySellPrice(id)
				local val = qty * (sellP or 0)
				local modal = (akunData.modal and akunData.modal[id]) or val
				table.insert(items, { id = id, qty = qty, val = val, modal = modal, col = ASSET_COLORS[id] or T.Lime })
			end
		end
	end
	table.sort(items, function(a, b) return a.val > b.val end)
	table.insert(items, { id = "Tunai", qty = 0, val = kpi.saldo, modal = kpi.saldo, col = T.Muted, isCash = true })

	for idx, it in ipairs(items) do
		local ratio = kpi.totalVal > 0 and (it.val / kpi.totalVal) or 0
		if ratio > 0.002 then
			New("Frame", {
				LayoutOrder = idx,
				Size = UDim2.new(ratio, 0, 1, 0),
				BackgroundColor3 = it.col,
				BorderSizePixel = 0,
				Parent = allocBar,
			})
		end

		local row = New("Frame", {
			LayoutOrder = idx,
			Size = UDim2.new(1, 0, 0, 36),
			BackgroundColor3 = T.CardSoft,
			BackgroundTransparency = 0.42,
			BorderSizePixel = 0,
			Parent = holdingsScroll,
		}, { New("UICorner", { CornerRadius = UDim.new(0, 8) }) })

		New("Frame", {
			Position = UDim2.fromOffset(8, 12),
			Size = UDim2.fromOffset(10, 10),
			BackgroundColor3 = it.col,
			BorderSizePixel = 0,
			Parent = row,
		}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

		local pnl = it.val - it.modal
		local pct = it.modal > 0 and (pnl / it.modal * 100) or 0
		New("TextLabel", {
			Position = UDim2.fromOffset(24, 3),
			Size = UDim2.new(0.55, -24, 0, 15),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = T.Text,
			Text = ("%s (%.1f%%)"):format(it.id, ratio * 100),
			Parent = row,
		})

		New("TextLabel", {
			Position = UDim2.fromOffset(24, 18),
			Size = UDim2.new(0.65, -24, 0, 14),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = it.isCash and T.Muted or (pnl >= 0 and T.Green or T.Red),
			Text = it.isCash and ("Saldo tunai siap trading") or ("%s unit • %s (%+.1f%%)"):format(formatQty(it.qty), maskOr((pnl >= 0 and "+" or "") .. formatRp(pnl)), pct),
			Parent = row,
		})

		New("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, it.isCash and -10 or -62, 0.5, 0),
			Size = UDim2.fromOffset(96, 18),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextColor3 = T.Text,
			Text = maskOr(formatRp(it.val)),
			Parent = row,
		})

		if not it.isCash then
			local sellBtn = New("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -6, 0.5, 0),
				Size = UDim2.fromOffset(48, 22),
				BackgroundColor3 = T.Red,
				BorderSizePixel = 0,
				Font = Enum.Font.GothamBold,
				TextSize = 9,
				TextColor3 = Color3.new(1, 1, 1),
				Text = "JUAL",
				Parent = row,
			}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })
			sellBtn.MouseButton1Click:Connect(function()
				task.spawn(function()
					local ok, msg = executeSellUnit(it.id, it.qty, true)
					notify("FLOP Sell", ok and ("Jual 100% " .. it.id .. " berhasil!") or tostring(msg), 3)
					if alive then refreshAllUI() end
				end)
			end)
		end
	end

	walletBalanceLbl.Text = ("Dompet Uang: %s\nSaldo FLOP: %s"):format(maskOr(formatRp(getWalletUang())), maskOr(formatRp(kpi.saldo)))
end

local function refreshRiwayatAndSultan()
	for _, ch in ipairs(historyScroll:GetChildren()) do
		if ch:IsA("GuiObject") then ch:Destroy() end
	end
	local riw = (akunData and akunData.riwayat) or {}
	if #riw == 0 then
		New("TextLabel", {
			Size = UDim2.new(1, 0, 0, 28),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = T.Muted,
			Text = "Belum ada riwayat transaksi FLOP.",
			Parent = historyScroll,
		})
	else
		for i, tx in ipairs(riw) do
			local row = New("Frame", {
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, 34),
				BackgroundColor3 = T.CardSoft,
				BackgroundTransparency = 0.45,
				BorderSizePixel = 0,
				Parent = historyScroll,
			}, { New("UICorner", { CornerRadius = UDim.new(0, 7) }) })

			local j = tx.j or "?"
			local title = (j == "beli" and ("Beli " .. tostring(tx.id)))
				or (j == "jual" and ("Jual " .. tostring(tx.id)))
				or (j == "isi" and "Top Up Saldo")
				or (j == "tarik" and "Withdraw Dompet")
				or (j == "kerja" and "Upah Kerja")
				or tostring(j)

			local sub = formatRelativeTime(tx.t)
			if tx.q and tx.h then
				sub = ("%s @ %s • %s"):format(formatQty(tx.q), formatRp(tx.h), sub)
			end
			local isIn = (j == "jual" or j == "isi" or j == "kerja")

			New("TextLabel", {
				Position = UDim2.fromOffset(8, 3),
				Size = UDim2.new(0.62, 0, 0, 14),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = T.Text,
				Text = title,
				Parent = row,
			})
			New("TextLabel", {
				Position = UDim2.fromOffset(8, 17),
				Size = UDim2.new(0.65, 0, 0, 13),
				BackgroundTransparency = 1,
				Font = Enum.Font.Gotham,
				TextSize = 9,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = T.Muted,
				Text = sub,
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = row,
			})
			New("TextLabel", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(98, 16),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextColor3 = isIn and T.Green or T.Text,
				Text = maskOr((isIn and "+" or "-") .. formatRp(tx.rp or 0)),
				Parent = row,
			})
		end
	end

	-- Berita Pasar
	for _, ch in ipairs(beritaScroll:GetChildren()) do
		if ch:IsA("GuiObject") then ch:Destroy() end
	end
	if #beritaList == 0 then
		New("TextLabel", {
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = T.Muted,
			Text = "Belum ada berita pasar.",
			Parent = beritaScroll,
		})
	else
		for i, b in ipairs(beritaList) do
			local meta = ASET_BY_ID[b.id]
			if meta then
				local btn = New("TextButton", {
					LayoutOrder = i,
					Size = UDim2.new(1, 0, 0, 38),
					BackgroundColor3 = T.CardSoft,
					BackgroundTransparency = 0.45,
					BorderSizePixel = 0,
					Text = "",
					Parent = beritaScroll,
				}, { New("UICorner", { CornerRadius = UDim.new(0, 7) }) })

				local up = (b.a or 0) > 0
				local alasan = BeritaData and BeritaData.alasan and BeritaData.alasan(b) or ""
				New("TextLabel", {
					Position = UDim2.fromOffset(8, 3),
					Size = UDim2.new(1, -16, 0, 14),
					BackgroundTransparency = 1,
					Font = Enum.Font.GothamBold,
					TextSize = 10,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = up and T.Green or T.Red,
					Text = ("%s (%s) %s%.1f%%"):format(b.id, meta.nama, up and "+" or "-", math.abs(b.p or 0)),
					Parent = btn,
				})
				New("TextLabel", {
					Position = UDim2.fromOffset(8, 17),
					Size = UDim2.new(1, -16, 0, 18),
					BackgroundTransparency = 1,
					Font = Enum.Font.Gotham,
					TextSize = 9,
					TextWrapped = true,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = T.Muted,
					Text = alasan,
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = btn,
				})
				btn.MouseButton1Click:Connect(function()
					selectedAsset = b.id
					switchPage("market")
					refreshAllUI()
				end)
			end
		end
	end

	-- Papan Sultan Trader
	for _, ch in ipairs(sultanScroll:GetChildren()) do
		if ch:IsA("GuiObject") then ch:Destroy() end
	end
	local board = readSultanBoard()
	if #board == 0 then
		New("TextLabel", {
			Size = UDim2.new(1, 0, 0, 24),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 10,
			TextColor3 = T.Muted,
			Text = "Papan Sultan belum termuat.",
			Parent = sultanScroll,
		})
	else
		for i, row in ipairs(board) do
			local isMe = (row.id == LocalPlayer.UserId)
			local f = New("Frame", {
				LayoutOrder = i,
				Size = UDim2.new(1, 0, 0, 22),
				BackgroundColor3 = isMe and T.Lime or T.CardSoft,
				BackgroundTransparency = isMe and 0.78 or 0.55,
				BorderSizePixel = 0,
				Parent = sultanScroll,
			}, { New("UICorner", { CornerRadius = UDim.new(0, 5) }) })
			New("TextLabel", {
				Position = UDim2.fromOffset(6, 0),
				Size = UDim2.new(0.58, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextColor3 = isMe and T.Lime or T.Text,
				Text = ("#%d %s"):format(i, tostring(row.nama or "?")),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = f,
			})
			New("TextLabel", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -6, 0, 0),
				Size = UDim2.new(0.40, 0, 1, 0),
				BackgroundTransparency = 1,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				TextXAlignment = Enum.TextXAlignment.Right,
				TextColor3 = T.Green,
				Text = "+" .. formatRp(row.nilai or 0),
				Parent = f,
			})
		end
	end
end

refreshAllUI = function()
	local kpi = computeFlopKPIs()
	local _, myRank = readSultanBoard()

	-- Update KPI strip
	kpiTotalVal.Text = maskOr(formatRp(kpi.totalVal))
	kpiTotalSub.Text = "Modal masuk: " .. maskOr(formatRp(kpi.masuk))

	kpiTunaiVal.Text = maskOr(formatRp(kpi.saldo))
	kpiTunaiSub.Text = "Dompet: " .. maskOr(formatRp(getWalletUang()))

	kpiAsetVal.Text  = maskOr(formatRp(kpi.assetVal))
	kpiAsetSub.Text  = kpi.posCount .. " posisi aktif"

	kpiPnl12Val.Text = maskOr((kpi.pnl12h >= 0 and "+" or "") .. formatRp(kpi.pnl12h))
	kpiPnl12Val.TextColor3 = kpi.pnl12h >= 0 and T.Green or T.Red
	kpiPnl12Sub.Text = ("%+.2f%% (12 jam)"):format(kpi.pnl12hPct)
	kpiPnl12Sub.TextColor3 = kpiPnl12Val.TextColor3

	kpiNetVal.Text = maskOr((kpi.netProfit >= 0 and "+" or "") .. formatRp(kpi.netProfit))
	kpiNetVal.TextColor3 = kpi.netProfit >= 0 and T.Lime or T.Red
	kpiNetSub.Text = ("%+.2f%% • Rank %s"):format(kpi.netPct, myRank and ("#" .. myRank) or "-")

	-- Filter & Sort button styling
	for fn, b in pairs(filterBtns) do
		local on = (fn == activeFilter)
		b.BackgroundColor3 = on and T.Lime or T.Card
		b.TextColor3 = on and T.Ink or T.Text
	end
	for sn, b in pairs(sortBtns) do
		local on = (sn == activeSort)
		b.BackgroundColor3 = on and T.Cyan or T.CardSoft
		b.TextColor3 = on and T.Ink or T.Text
	end

	-- Asset List
	for _, ch in ipairs(assetScroll:GetChildren()) do
		if ch:IsA("TextButton") then ch:Destroy() end
	end

	local list = {}
	for _, a in ipairs(getActiveAssets()) do
		local owned = (akunData and akunData.aset and akunData.aset[a.id]) or 0
		local pass = (activeFilter == "All") or (activeFilter == "Own" and owned > 0) or (a.jenis == activeFilter)
		if pass then table.insert(list, a) end
	end

	table.sort(list, function(a, b)
		local ia, ib = analysisById[a.id], analysisById[b.id]
		if activeSort == "12H" then
			return (ia and ia.chg12h or -999) > (ib and ib.chg12h or -999)
		elseif activeSort == "Z" then
			return (ia and ia.zScore or 999) < (ib and ib.zScore or 999) -- paling undervalued dulu
		elseif activeSort == "OWN" then
			local qa = (akunData and akunData.aset and akunData.aset[a.id]) or 0
			local qb = (akunData and akunData.aset and akunData.aset[b.id]) or 0
			return (qa * (ia and ia.price or 0)) > (qb * (ib and ib.price or 0))
		else
			return (ia and ia.confidence or 0) > (ib and ib.confidence or 0)
		end
	end)

	for idx, a in ipairs(list) do
		local info = analysisById[a.id]
		local isSel = (a.id == selectedAsset)
		local row = New("TextButton", {
			LayoutOrder = idx,
			Size = UDim2.new(1, 0, 0, 38),
			BackgroundColor3 = isSel and Color3.fromRGB(40, 56, 98) or T.CardSoft,
			BackgroundTransparency = isSel and 0.12 or 0.45,
			BorderSizePixel = 0,
			Text = "",
			Parent = assetScroll,
		}, {
			New("UICorner", { CornerRadius = UDim.new(0, 8) }),
			New("UIStroke", { Thickness = 1, Color = isSel and T.Lime or T.Stroke, Transparency = isSel and 0.2 or 0.82 }),
		})

		New("Frame", {
			Position = UDim2.fromOffset(6, 14),
			Size = UDim2.fromOffset(8, 8),
			BackgroundColor3 = ASSET_COLORS[a.id] or T.Lime,
			BorderSizePixel = 0,
			Parent = row,
		}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

		New("TextLabel", {
			Position = UDim2.fromOffset(20, 3),
			Size = UDim2.new(0.55, -16, 0, 16),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = T.Text,
			Text = a.id .. "  " .. formatRp(info and info.price or 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = row,
		})

		local chg12 = info and info.chg12h or 0
		New("TextLabel", {
			Position = UDim2.fromOffset(20, 20),
			Size = UDim2.new(0.68, -16, 0, 14),
			BackgroundTransparency = 1,
			Font = Enum.Font.Gotham,
			TextSize = 9,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = chg12 >= 0 and T.Green or T.Red,
			Text = ("%+.1f%% • Z:%.1f • WR:%.0f%%"):format(chg12, info and info.zScore or 0, info and info.winrate or 0),
			Parent = row,
		})

		local sig = info and info.action or "HOLD"
		local sigCol = sig == "BUY" and T.Green or (sig == "SELL" and T.Red or T.Amber)
		New("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -6, 0.5, 0),
			Size = UDim2.fromOffset(54, 20),
			BackgroundColor3 = sigCol,
			BackgroundTransparency = 0.15,
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBlack,
			TextSize = 9,
			TextColor3 = T.Ink,
			Text = ("%s %d%%"):format(sig, info and info.confidence or 50),
			Parent = row,
		}, { New("UICorner", { CornerRadius = UDim.new(0, 6) }) })

		row.MouseButton1Click:Connect(function()
			selectedAsset = a.id
			refreshAllUI()
		end)
	end

	-- Online Learning Global Summary
	local totQ, hitQ, totA, hitA = 0, 0, 0, 0
	for _, m in pairs(memory.assets) do
		if m.stats then totQ += m.stats.total; hitQ += m.stats.correct end
		if m.aiStats then totA += m.aiStats.total; hitA += m.aiStats.correct end
	end
	local qWr = totQ > 0 and (hitQ / totQ * 100) or 0
	local aWr = totA > 0 and (hitA / totA * 100) or 0
	local selInfo = analysisById[selectedAsset]
	local wTxt = selInfo and ("[OU:%.2f Mom:%.2f RSI:%.2f Pat:%.2f News:%.2f]"):format(
		selInfo.weights[1] or 0, selInfo.weights[2] or 0, selInfo.weights[3] or 0, selInfo.weights[4] or 0, selInfo.weights[5] or 0
	) or "-"
	learnSummaryLbl.Text = ("ONLINE LEARNING ENGINE (Saved: %s)\n• Quant Global WR: %.1f%% (%d/%d tick)\n• 9Router AI WR: %.1f%% (%d/%d verdict)\n• Bobot %s: %s"):format(
		MEMORY_FILE, qWr, hitQ, totQ, aWr, hitA, totA, selectedAsset, wTxt
	)
	logBox.Text = #activityLogs > 0 and table.concat(activityLogs, "\n", 1, math.min(14, #activityLogs)) or "Terminal siap..."

	refreshDetailPanel()
	refreshPortoPage(kpi)
	refreshRiwayatAndSultan()
end

------------------- BUTTON HANDLERS -------------------
local function fetchAndStoreAiSync(assetId)
	if aiBusy then return nil end
	aiBusy = true
	btnAskOne.Text = "Analyzing " .. assetId .. "..."
	local verdict, err = query9Router(assetId)
	aiBusy = false
	btnAskOne.Text = "Ask 9Router AI (Aset Ini)"
	if verdict then
		aiVerdictById[assetId] = verdict
		local mem = getAssetMem(assetId)
		mem.lastAi = { jam = currentJam, price = getAssetPrice(assetId) or 0, direction = verdict.direction }
		saveMemory()
		pushLog(("AI [%s] %s -> %s %d%%"):format(verdict.model, assetId, verdict.action, verdict.confidence))
	else
		pushLog("9Router err (" .. assetId .. "): " .. tostring(err))
		notify("9Router Error", tostring(err), 4)
	end
	if alive then refreshAllUI() end
	return verdict
end

local function applyAndSaveConfig()
	config.baseUrl = trim(cfgUrlBox.Text)
	config.apiKey  = trim(cfgKeyBox.Text)
	local models = {}
	for part in string.gmatch(cfgModelBox.Text, "[^,]+") do
		local m = trim(part)
		if m ~= "" then table.insert(models, m) end
	end
	if #models > 0 then config.models = models end
	local bVal = tonumber(cfgBlurBox.Text)
	if bVal then
		config.glassBlur = math.clamp(math.floor(bVal), 0, 20)
		blurEffect.Size = config.glassBlur
	end
	local ok = saveConfig()
	cfgStatusLbl.Text = (ok and "Tersimpan lokal: " .. CONFIG_FILE or "Aktif di RAM (tanpa writefile)") ..
		"\nChain: " .. table.concat(config.models, " -> ")
	pushLog("Config 9Router & Glass disimpan.")
	notify("FLOP AI", "Config tersimpan.", 3)
end

btnAskOne.MouseButton1Click:Connect(function()
	task.spawn(function()
		local v = fetchAndStoreAiSync(selectedAsset)
		if v then
			notify("9Router (" .. v.model .. ")", ("%s: %s (%d%%)\n%s"):format(selectedAsset, v.action, v.confidence, v.reason), 5)
		end
	end)
end)

btnScanTop3.MouseButton1Click:Connect(function()
	if aiBusy then notify("FLOP AI", "Scan AI sedang berjalan..."); return end
	task.spawn(function()
		local cands = {}
		for _, a in ipairs(getActiveAssets()) do
			if not (config.skipValas and a.jenis == "Valas") then
				local info = analysisById[a.id]
				if info then table.insert(cands, info) end
			end
		end
		table.sort(cands, function(a, b) return a.confidence > b.confidence end)
		local picked = math.min(3, #cands)
		pushLog("Scan Top " .. picked .. " aset via 9Router...")
		for i = 1, picked do
			if not alive then break end
			fetchAndStoreAiSync(cands[i].id)
			task.wait(0.4)
		end
		notify("FLOP AI", "Scan Top " .. picked .. " selesai! Cek tab Market.", 4)
	end)
end)

btnExecOrder.MouseButton1Click:Connect(function()
	task.spawn(function()
		local ok, msg
		if orderMode == "beli" then
			ok, msg = executeBuy(selectedAsset, orderNominalRp)
		else
			local _, sellP = getBuySellPrice(selectedAsset)
			local qty = (sellP and sellP > 0) and (orderNominalRp / sellP) or 0
			ok, msg = executeSellUnit(selectedAsset, qty, sellAllFlag)
		end
		notify("FLOP Order", ok and ("Order " .. orderMode:upper() .. " " .. selectedAsset .. " sukses!") or tostring(msg), 3)
		if alive then refreshAllUI() end
	end)
end)

btnPanicSell.MouseButton1Click:Connect(function()
	task.spawn(function()
		refreshAkun()
		local sold = 0
		for id, qty in pairs((akunData and akunData.aset) or {}) do
			if type(qty) == "number" and qty > 0 then
				local ok = executeSellUnit(id, qty, true)
				if ok then sold += 1 end
				task.wait(0.3)
			end
		end
		notify("FLOP Panic Sell", "Berhasil jual " .. sold .. " aset.", 4)
		if alive then refreshAllUI() end
	end)
end)

btnTopUp.MouseButton1Click:Connect(function()
	task.spawn(function()
		local rp = tonumber(walletBox.Text:gsub("%D", "")) or 0
		local ok, msg = executeWallet("isi", rp)
		notify("FLOP Top Up", ok and ("+" .. formatRp(rp) .. " masuk saldo FLOP!") or tostring(msg), 3)
		if alive then refreshAllUI() end
	end)
end)

btnWithdraw.MouseButton1Click:Connect(function()
	task.spawn(function()
		local rp = tonumber(walletBox.Text:gsub("%D", "")) or 0
		local ok, msg = executeWallet("tarik", rp)
		notify("FLOP Withdraw", ok and (formatRp(rp) .. " kembali ke dompet!") or tostring(msg), 3)
		if alive then refreshAllUI() end
	end)
end)

btnSaveCfg.MouseButton1Click:Connect(applyAndSaveConfig)

btnTest9R.MouseButton1Click:Connect(function()
	applyAndSaveConfig()
	task.spawn(function()
		local v = fetchAndStoreAiSync(selectedAsset)
		if v then
			notify("9Router OK (" .. v.model .. ")", ("%s -> %s (%d%%)"):format(selectedAsset, v.action, v.confidence), 4)
		end
	end)
end)

btnResetLearn.MouseButton1Click:Connect(function()
	memory = { version = 1, assets = {} }
	saveMemory()
	evaluateAndAnalyzeAll(false)
	pushLog("Memori belajar di-reset & re-bootstrap.")
	refreshAllUI()
end)

btnRefresh.MouseButton1Click:Connect(function()
	task.spawn(function()
		refreshAkun()
		readMarketSnapshot()
		evaluateAndAnalyzeAll(false)
		if alive then refreshAllUI() end
	end)
end)

btnMask.MouseButton1Click:Connect(function()
	hideBalance = not hideBalance
	btnMask.Text = hideBalance and "SHOW Rp" or "HIDE Rp"
	refreshAllUI()
end)

local panelVisible = true
local function setPanelVisible(vis)
	panelVisible = vis
	mainWin.Visible = vis
	blurEffect.Enabled = vis and (config.glassBlur > 0)
end

btnHide.MouseButton1Click:Connect(function() setPanelVisible(false) end)
dockBtn.MouseButton1Click:Connect(function() setPanelVisible(not panelVisible) end)

local function cleanupAll()
	alive = false
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
	saveMemory()
	if blurEffect and blurEffect.Parent then blurEffect:Destroy() end
	if screenGui and screenGui.Parent then screenGui:Destroy() end
	_G.__FlopAIStandaloneCleanup = nil
end

_G.__FlopAIStandaloneCleanup = cleanupAll
btnClose.MouseButton1Click:Connect(cleanupAll)

------------------- LIVE TICK LISTENERS -------------------
local lastProcessedJam = -1

local function onMarketTick(forceNew)
	if not alive then return end
	local jam = readMarketSnapshot()
	local isNew = forceNew or (lastProcessedJam > 0 and jam > lastProcessedJam)
	lastProcessedJam = jam

	evaluateAndAnalyzeAll(isNew)
	if not analysisById[selectedAsset] then
		local act = getActiveAssets()
		if act[1] then selectedAsset = act[1].id end
	end

	refreshAllUI()

	if isNew then
		pushLog("Tick #" .. tostring(jam) .. " masuk -> Quant & AI WR dievaluasi.")
		task.spawn(function()
			if config.autoAiOnTick and trim(config.apiKey) ~= "" then
				fetchAndStoreAiSync(selectedAsset)
			end
			if config.autoTrade then
				runAutoTradeCycle()
				if alive then refreshAllUI() end
			end
		end)
	end
end

conns[#conns + 1] = ReplicatedStorage:GetAttributeChangedSignal("FlopJam"):Connect(function()
	onMarketTick(true)
end)
conns[#conns + 1] = ReplicatedStorage:GetAttributeChangedSignal("FlopHarga"):Connect(function()
	onMarketTick(false)
end)
conns[#conns + 1] = ReplicatedStorage:GetAttributeChangedSignal("FlopBerita"):Connect(function()
	readMarketSnapshot()
	evaluateAndAnalyzeAll(false)
	if alive then refreshAllUI() end
end)

if PeringkatTrader then
	conns[#conns + 1] = PeringkatTrader.Changed:Connect(function()
		if alive then refreshRiwayatAndSultan() end
	end)
end

-- Countdown & Progress Bar Loop (1 detik)
task.spawn(function()
	while alive do
		task.wait(1)
		if not alive then break end
		local sisa = getSisaDetik()
		local frac = math.clamp(sisa / 60, 0, 1)
		tw(tickBarFill, 0.35, { Size = UDim2.fromScale(frac, 1) })
		subTitleLbl.Text = ("Tick #%d • Harga baru %02ds • AI: %s"):format(currentJam, sisa, activeModelStr)
		dockLabel.Text   = ("FLOP AI • %02ds"):format(sisa)
	end
end)

------------------- INIT -------------------
switchPage("market")
task.spawn(function()
	refreshAkun()
	onMarketTick(false)
	pushLog("FLOP Glassmorphism Terminal aktif. Isi API Key di tab 9Router AI lalu Save.")
	if alive then refreshAllUI() end
end)
