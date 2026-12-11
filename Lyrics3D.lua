--!nonstrict








local _a = false
if _a then
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	while not game:GetService("Players").LocalPlayer do
		task.wait(0.1)
	end
	local _b = true
	pcall(function()
		local _c = getfenv(0).readfile
		local _d = game:GetService("HttpService"):JSONDecode(_c("Lyrics3D/settings.json"))
		if type(_d) == "table" and type(_d.settings) == "table" and _d.settings.autoLoad == false then
			_b = false
		end
	end)
	if not _b then
		return
	end
	task.wait(2)
end
local _e = game:GetService("Players")
local _f = game:GetService("RunService")
local _g = game:GetService("TweenService")
local _h = game:GetService("UserInputService")
local _i = game:GetService("SoundService")
local _j = game:GetService("HttpService")
local _k = game:GetService("TextService")
local _l = game:GetService("ContentProvider")
local _m = game:GetService("MarketplaceService")
local _n = game:GetService("Lighting")

local _o = _e.LocalPlayer
local _p = _o:WaitForChild("PlayerGui")





if not ({
	[5000916] = true,     
	[12163381197] = true, 
	
})[_o.UserId] then
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Lyrics3D", Text = "This is a private build. Ask KadenJPN to be added.", Duration = 8,
		})
	end)
	return
end



local _u = (function()
	local _q, _r = pcall(function()
		return getfenv(0).getgenv
	end)
	if _q and type(_r) == "function" then
		local _s, _t = pcall(_r)
		if _s and type(_t) == "table" then
			return _t
		end
	end
	return _G
end)()
for _v, _w in { _u, _G } do
	if type(_w.__Lyrics3D_Cleanup) == "function" then
		pcall(_w.__Lyrics3D_Cleanup)
	end
end

local _x = { alive = true }

local _y = {}
_y.__index = _y
function _y.new()
	return setmetatable({ items = {} }, _y)
end
function _y:give(_z)
	table.insert(self.items, _z)
	return _z
end
function _y:clean()
	for _A = #self.items, 1, -1 do
		local _B = self.items[_A]
		local _C = typeof(_B)
		if _C == "RBXScriptConnection" then
			_B:Disconnect()
		elseif _C == "Instance" then
			pcall(_B.Destroy, _B)
		elseif _C == "function" then
			pcall(_B)
		end
	end
	table.clear(self.items)
end

local _D = _y.new()
local function _E(_F, _H)
	return _D:give(_F:Connect(_H))
end


local _I = getfenv(0)
local function _J(...)
	for _K, _L in { ... } do
		local _M, _N = pcall(function()
			return _I[_L]
		end)
		if _M and type(_N) == "function" then
			return _N
		end
	end
	return nil
end
local _O = {
	write = _J("writefile"),
	read = _J("readfile"),
	exists = _J("isfile"),
	isfolder = _J("isfolder"),
	makefolder = _J("makefolder"),
	list = _J("listfiles"),
	asset = _J("getcustomasset", "getsynasset"),
	request = _J("request", "http_request"),
}
do
	local _P = _I.syn
	if not _O.request and type(_P) == "table" and type(_P.request) == "function" then
		_O.request = _P.request
	end
end
_O.ok = _O.write ~= nil and _O.read ~= nil and _O.exists ~= nil
_O.folders = _O.ok and _O.isfolder ~= nil and _O.makefolder ~= nil and _O.list ~= nil
_O.localAudio = _O.folders and _O.asset ~= nil

local _Q = "Lyrics3D"
local _R = _Q .. "/Songs"
local _S = _O.folders and (_Q .. "/settings.json") or "Lyrics3D_v3.json"
local _T = "Lyrics3D_v2.json"
local _U = "Lyrics3D_data.json"
local _V = { mp3 = true, ogg = true, wav = true }
local _W = { "png", "jpg", "jpeg" }

local function _X(_Y)
	return _Y < 0 and 0 or (_Y > 1 and 1 or _Y)
end
local function _Z(_ba, _bb, _bc)
	return _ba + (_bb - _ba) * _bc
end
local function _bd(_be)
	_be = _X(_be)
	return 1 - (1 - _be) ^ 3
end
local function _bf(_bg)
	_bg = _X(_bg)
	return _bg * _bg * _bg
end
local function _bh(_bi)
	return (_bi:gsub("^%s+", ""):gsub("%s+$", ""))
end
local function _bj(_bk, _bl)
	return math.floor(_bk / _bl + 0.5) * _bl
end
local function _bm(_bn)
	_bn = math.max(0, _bn or 0)
	return string.format("%d:%02d", math.floor(_bn / 60), math.floor(_bn % 60))
end
local function _bo(_bp)
	_bp = math.max(0, _bp)
	local _bq = math.floor(_bp / 60)
	return string.format("[%02d:%05.2f]", _bq, _bp - _bq * 60)
end
local function _br(_bs)
	return (_bs:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end
local function _bt(_bu)
	return string.format("#%02X%02X%02X", math.floor(_bu.R * 255 + 0.5), math.floor(_bu.G * 255 + 0.5), math.floor(_bu.B * 255 + 0.5))
end
local function _bv(_bw, _bx, _by)
	for _bz, _bA in _bx do
		if _bA == _bw then
			return _bw
		end
	end
	return _by
end
local function _bB(_bC)
	local _bD = {}
	for _bE in _bC:gmatch("%S+") do
		table.insert(_bD, { text = _bE })
	end
	return _bD
end
local function _bF(_bG, _bH, _bI)
	return Color3.fromRGB(_bG, _bH, _bI)
end




local _bJ = { RED = _bF(255, 48, 48), RED_HEX = "#FF3030" }
do
	local _bK = {}
	for _bL, _bM in {
		"ass", "asses", "asshole", "assholes", "dumbass", "jackass", "badass", "smartass", "damn", "damned", "goddamn",
		"dick", "dicks", "hoe", "hoes", "cock", "cocks", "piss", "pissed", "tits", "titties", "twat", "wanker", "prick",
		"fag", "fags", "retard", "retarded", "thot", "thots",
	} do
		_bK[_bM] = true
	end
	local _bN = { "fuck", "fuk", "shit", "bitch", "biatch", "cunt", "nigg", "motherf", "pussy", "whore", "slut", "faggot", "bastard", "dickhead" }
	local _bO = {
		"fuck", "fucks", "fucking", "fuckin", "fucked", "fucker", "fuckers", "motherfucker", "motherfuckers", "motherfuckin",
		"shit", "shits", "shitty", "bullshit", "bitch", "bitches", "ass", "asshole", "damn", "goddamn", "dick", "pussy",
		"hoe", "hoes", "whore", "bastard", "cock", "piss", "pissed", "slut",
	}

	local function _bP(_bQ)
		return (_bQ:lower():gsub("[^%a%*]", ""))
	end

	function _bJ.isBad(_bR)
		local _bS = _bP(_bR)
		if _bS == "" then
			return false
		end
		if _bS:find("*", 1, true) then
			
			return #_bS >= 3
		end
		if _bK[_bS] then
			return true
		end
		for _bT, _bU in _bN do
			if _bS:find(_bU, 1, true) then
				return true
			end
		end
		return false
	end

	local function _bV(_bW)
		if not _bW:find("%a") then
			return _bW
		end
		local _bX = "^" .. _bW:lower():gsub("%*", "%%a") .. "$"
		local _bY
		for _bZ, _ca in _bO do
			if #_ca == #_bW and _ca:find(_bX) then
				if _bY and _bY ~= _ca then
					return _bW 
				end
				_bY = _ca
			end
		end
		if not _bY then
			return _bW
		end
		
		if not _bW:find("%l") and select(2, _bW:gsub("%u", "")) > 1 then
			_bY = _bY:upper()
		elseif _bW:sub(1, 1):match("%u") then
			_bY = _bY:sub(1, 1):upper() .. _bY:sub(2)
		end
		return _bY
	end

	function _bJ.restore(_cb)
		if not _cb:find("*", 1, true) then
			return _cb
		end
		return (_cb:gsub("[%a%*]*%*[%a%*]*", _bV))
	end
end



local _cc = { cache = {} }
do
	local _cd = {}
	local _ce = {
		"а", "a", "б", "b", "в", "v", "г", "g", "д", "d", "е", "e", "ё", "yo", "ж", "zh", "з", "z", "и", "i", "й", "y",
		"к", "k", "л", "l", "м", "m", "н", "n", "о", "o", "п", "p", "р", "r", "с", "s", "т", "t", "у", "u", "ф", "f",
		"х", "kh", "ц", "ts", "ч", "ch", "ш", "sh", "щ", "shch", "ъ", "", "ы", "y", "ь", "", "э", "e", "ю", "yu", "я", "ya",
		"і", "i", "ї", "yi", "є", "ye", "ґ", "g",
	}
	local _cf = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯІЇЄҐ"
	local _cg = {}
	for _ch = 1, #_ce, 2 do
		_cd[_ce[_ch]] = _ce[_ch + 1]
		table.insert(_cg, _ce[_ch + 1])
	end
	local _ci = 0
	for _cj, _ck in utf8.codes(_cf) do
		_ci += 1
		local _cl = _cg[_ci] or ""
		_cd[utf8.char(_ck)] = _cl:sub(1, 1):upper() .. _cl:sub(2)
	end
	
	local _cm = {
		"あ", "a", "い", "i", "う", "u", "え", "e", "お", "o", "か", "ka", "き", "ki", "く", "ku", "け", "ke", "こ", "ko",
		"さ", "sa", "し", "shi", "す", "su", "せ", "se", "そ", "so", "た", "ta", "ち", "chi", "つ", "tsu", "て", "te", "と", "to",
		"な", "na", "に", "ni", "ぬ", "nu", "ね", "ne", "の", "no", "は", "ha", "ひ", "hi", "ふ", "fu", "へ", "he", "ほ", "ho",
		"ま", "ma", "み", "mi", "む", "mu", "め", "me", "も", "mo", "や", "ya", "ゆ", "yu", "よ", "yo",
		"ら", "ra", "り", "ri", "る", "ru", "れ", "re", "ろ", "ro", "わ", "wa", "を", "o", "ん", "n",
		"が", "ga", "ぎ", "gi", "ぐ", "gu", "げ", "ge", "ご", "go", "ざ", "za", "じ", "ji", "ず", "zu", "ぜ", "ze", "ぞ", "zo",
		"だ", "da", "ぢ", "ji", "づ", "zu", "で", "de", "ど", "do", "ば", "ba", "び", "bi", "ぶ", "bu", "べ", "be", "ぼ", "bo",
		"ぱ", "pa", "ぴ", "pi", "ぷ", "pu", "ぺ", "pe", "ぽ", "po", "ゃ", "ya", "ゅ", "yu", "ょ", "yo", "ぁ", "a", "ぃ", "i",
		"ぅ", "u", "ぇ", "e", "ぉ", "o", "ゔ", "vu",
	}
	for _cn = 1, #_cm, 2 do
		_cd[_cm[_cn]] = _cm[_cn + 1]
		local _co = utf8.codepoint(_cm[_cn])
		_cd[utf8.char(_co + 0x60)] = _cm[_cn + 1] 
	end
	_cd["ー"] = "-"
	_cd["、"] = ","
	_cd["。"] = "."
	
	local _cp = { "g", "kk", "n", "d", "tt", "r", "m", "b", "pp", "s", "ss", "", "j", "jj", "ch", "k", "t", "p", "h" }
	local _cq = { "a", "ae", "ya", "yae", "eo", "e", "yeo", "ye", "o", "wa", "wae", "oe", "yo", "u", "wo", "we", "wi", "yu", "eu", "ui", "i" }
	local _cr = { "", "k", "k", "k", "n", "n", "n", "t", "l", "k", "m", "l", "l", "l", "p", "l", "m", "p", "p", "t", "t", "ng", "t", "t", "k", "t", "p", "t" }
	local _cs = { ["っ"] = true, ["ッ"] = true }
	local _ct = { ["ゃ"] = "a", ["ゅ"] = "u", ["ょ"] = "o", ["ャ"] = "a", ["ュ"] = "u", ["ョ"] = "o" }

	function _cc.roman(_cu)
		local _cv = _cc.cache[_cu]
		if _cv then
			return _cv
		end
		local _cw, _cx = {}, false
		for _cy, _cz in utf8.codes(_cu) do
			local _cA = utf8.char(_cz)
			local _cB
			if _cz >= 0xAC00 and _cz <= 0xD7A3 then
				local _cC = _cz - 0xAC00
				_cB = _cp[_cC // 588 + 1] .. _cq[(_cC % 588) // 28 + 1] .. _cr[_cC % 28 + 1]
			elseif _cs[_cA] then
				_cx = true
				_cB = ""
			elseif _ct[_cA] and #_cw > 0 then
				
				local _cD = _cw[#_cw]
				_cw[#_cw] = (_cD:sub(-1) == "i" and #_cD > 1) and (_cD:sub(1, -2):gsub("shi$", "sh"):gsub("chi$", "ch"):gsub("ji$", "j") .. (_cD:match("^[sc]h") and "" or "y")) or _cD
				_cB = _ct[_cA]
			else
				_cB = _cd[_cA] or _cA
			end
			if _cx and _cB ~= "" then
				_cB = _cB:sub(1, 1) .. _cB
				_cx = false
			end
			table.insert(_cw, _cB)
		end
		_cv = table.concat(_cw)
		_cc.cache[_cu] = _cv
		return _cv
	end

	
	function _cc.show(_cE, _cF)
		local _cG = _cc.S
		if _cG.romanize and _cE:find("[\128-\255]") then
			_cE = _cc.roman(_cE)
		end
		if _cF and _cG.cleanMode then
			local _cH = true
			_cE = _cE:gsub("%a", function(_cI)
				if _cH then
					_cH = false
					return _cI
				end
				return "*"
			end)
		end
		return _cE
	end
end




local _cJ = {
	bg = _bF(17, 16, 23),
	side = _bF(22, 21, 30),
	panel = _bF(29, 28, 39),
	panel2 = _bF(39, 37, 51),
	panel3 = _bF(60, 57, 76),
	stroke = _bF(50, 48, 64),
	text = _bF(242, 240, 250),
	sub = _bF(170, 166, 190),
	dim = _bF(112, 108, 132),
	accent = _bF(139, 92, 246),
	accentHi = _bF(176, 146, 255),
	accentDim = _bF(52, 40, 92),
	pillOn = _bF(238, 235, 250), 
	pillOnText = _bF(24, 22, 34),
	winA = _bF(26, 23, 38), 
	winB = _bF(13, 12, 18),
	npA = _bF(24, 22, 33),
	npB = _bF(14, 13, 19),
	good = _bF(96, 222, 146),
	danger = _bF(240, 90, 110),
	warn = _bF(245, 196, 92),
}

local function _cK(_cL)
	return "rbxasset://fonts/families/" .. _cL .. ".json"
end
local _cM = Font.new(_cK("GothamSSm"), Enum.FontWeight.Regular)
local _cN = Font.new(_cK("GothamSSm"), Enum.FontWeight.Medium)
local _cO = Font.new(_cK("GothamSSm"), Enum.FontWeight.Bold)




local _cP, _cQ = {}, {}
do
local _cR = {
	{ "Montserrat", "Montserrat", Enum.FontWeight.Bold },
	{ "Montserrat It", "Montserrat", Enum.FontWeight.Bold, Enum.FontStyle.Italic },
	{ "Nunito", "Nunito", Enum.FontWeight.ExtraBold },
	{ "Fredoka", "FredokaOne", Enum.FontWeight.Regular },
	{ "Builder", "BuilderSans", Enum.FontWeight.Heavy },
	{ "Gotham", "GothamSSm", Enum.FontWeight.Bold },
	{ "Ubuntu", "Ubuntu", Enum.FontWeight.Bold },
	{ "Titillium", "TitilliumWeb", Enum.FontWeight.Bold },
	{ "Oswald", "Oswald", Enum.FontWeight.Bold },
	{ "Serif", "Merriweather", Enum.FontWeight.Bold, Enum.FontStyle.Italic },
	{ "Script", "Kalam", Enum.FontWeight.Bold },
	{ "Handwritten", "IndieFlower", Enum.FontWeight.Regular },
	{ "Amatic", "AmaticSC", Enum.FontWeight.Bold },
	{ "Marker", "PermanentMarker", Enum.FontWeight.Regular },
	{ "Bangers", "Bangers", Enum.FontWeight.Regular },
	{ "Luckiest", "LuckiestGuy", Enum.FontWeight.Regular },
	{ "Denk", "DenkOne", Enum.FontWeight.Regular },
	{ "Gothic", "GrenzeGotisch", Enum.FontWeight.Bold },
	{ "Pixel", "PressStart2P", Enum.FontWeight.Regular },
	{ "Michroma", "Michroma", Enum.FontWeight.Regular },
	{ "Zekton", "Zekton", Enum.FontWeight.Regular },
	{ "Jura", "Jura", Enum.FontWeight.Bold },
	{ "Creepster", "Creepster", Enum.FontWeight.Regular },
	{ "Mono", "Inconsolata", Enum.FontWeight.Bold },
	{ "Roboto", "Roboto", Enum.FontWeight.Bold },
	{ "Condensed", "RobotoCondensed", Enum.FontWeight.Bold },
	{ "Arimo", "Arimo", Enum.FontWeight.Bold },
	{ "Source Sans", "SourceSansPro", Enum.FontWeight.Bold },
	{ "Josefin", "JosefinSans", Enum.FontWeight.Bold },
	{ "Wide", "BuilderExtended", Enum.FontWeight.Bold },
	{ "Sarpanch", "Sarpanch", Enum.FontWeight.Bold },
	{ "Typewriter", "SpecialElite", Enum.FontWeight.Regular },
	{ "Fancy", "Fondamento", Enum.FontWeight.Regular },
	{ "Classic", "AccanthisADFStd", Enum.FontWeight.Bold },
	{ "Balthazar", "Balthazar", Enum.FontWeight.Regular },
	{ "Comic Neue", "ComicNeueAngular", Enum.FontWeight.Bold },
	{ "Patrick", "PatrickHand", Enum.FontWeight.Regular },
	{ "Guru", "Guru", Enum.FontWeight.Regular },
	{ "Code", "RobotoMono", Enum.FontWeight.Bold },
}
for _cS, _cT in _cR do
	table.insert(_cP, _cT[1])
	_cQ[_cT[1]] = Font.new(_cK(_cT[2]), _cT[3], _cT[4] or Enum.FontStyle.Normal)
end



if _O.ok and _O.asset and _O.list and _O.write then
	pcall(function()
		local _cU = _Q .. "/Fonts"
		if _O.folders then
			for _cV, _cW in { _Q, _cU, _Q .. "/cache" } do
				local _cX, _cY = pcall(_O.isfolder, _cW)
				if not (_cX and _cY) then
					pcall(_O.makefolder, _cW)
				end
			end
		end
		local _cZ, _da = pcall(_O.list, _cU)
		if not _cZ or type(_da) ~= "table" then
			return
		end
		table.sort(_da)
		local _db = 0
		for _dc, _dd in _da do
			local _de = tostring(_dd):gsub("\\", "/"):match("([^/]+)$") or ""
			local _df, _dg = _de:match("^(.+)%.(%w+)$")
			_dg = _dg and _dg:lower()
			if not _df or (_dg ~= "ttf" and _dg ~= "otf") or _df:sub(1, 1) == "_" then
				continue
			end
			local _dh = _cU .. "/" .. _de
			local _di, _dj = pcall(_O.asset, _dh)
			if not (_di and type(_dj) == "string" and _dj ~= "") then
				
				local _dk, _dl = pcall(_O.read, _dh)
				if _dk and type(_dl) == "string" and #_dl > 0 then
					local _dm = _Q .. "/cache/f" .. (_db + 1) .. "." .. _dg
					pcall(_O.write, _dm, _dl)
					_di, _dj = pcall(_O.asset, _dm)
				end
			end
			if _di and type(_dj) == "string" and _dj ~= "" then
				_db += 1
				local _dn = _Q .. "/cache/fontfam" .. _db .. ".json"
				local _do = _j:JSONEncode({ name = "Lyrics3DCustom" .. _db, faces = { { name = "Regular", weight = 400, style = "normal", assetId = _dj } } })
				pcall(_O.write, _dn, _do)
				local _dp, _dq = pcall(_O.asset, _dn)
				if _dp and type(_dq) == "string" and _dq ~= "" then
					local _dr = _df:gsub("[_%-]+", " "):gsub("%s+", " ")
					if utf8.len(_dr) and utf8.len(_dr) > 13 then
						_dr = _dr:sub(1, utf8.offset(_dr, 13) - 1)
					end
					local _ds = "★ " .. _dr
					if not _cQ[_ds] then
						table.insert(_cP, _ds)
						_cQ[_ds] = Font.new(_dq, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
					end
				end
			end
		end
	end)
end
end
local function _dt(_du)
	return _cQ[_du] or _cQ.Montserrat
end


local _dv = {
	{ name = "Lavender", font = "Montserrat", color = _bF(228, 216, 255), color2 = _bF(184, 158, 255), shadow = _bF(40, 24, 86) },
	{ name = "Dreamy", font = "Montserrat It", color = _bF(255, 216, 240), color2 = _bF(198, 182, 255), shadow = _bF(70, 30, 80) },
	{ name = "Clean", font = "Montserrat", color = _bF(255, 255, 255), shadow = _bF(12, 12, 18) },
	{ name = "Comic", font = "Bangers", color = _bF(255, 226, 77), outline = _bF(25, 18, 10), shadow = _bF(25, 18, 10) },
	{ name = "Script", font = "Script", color = _bF(255, 138, 170), color2 = _bF(255, 198, 216), shadow = _bF(80, 20, 40) },
	{ name = "Ice", font = "Nunito", color = _bF(228, 248, 255), color2 = _bF(140, 214, 255), shadow = _bF(16, 40, 70) },
	{ name = "Royal", font = "Gothic", color = _bF(255, 222, 140), color2 = _bF(182, 142, 255), shadow = _bF(40, 20, 60) },
	{ name = "Neon", font = "Fredoka", color = _bF(124, 255, 234), outline = _bF(0, 200, 190), glow = true, shadow = _bF(0, 40, 50) },
	{ name = "Bold", font = "Builder", color = _bF(255, 255, 255), outline = _bF(20, 18, 30), shadow = _bF(0, 0, 0) },
	{ name = "Retro", font = "Pixel", color = _bF(255, 184, 107), color2 = _bF(255, 107, 213), shadow = _bF(60, 20, 60) },
	{ name = "Sunset", font = "Fredoka", color = _bF(255, 196, 96), color2 = _bF(255, 94, 138), shadow = _bF(70, 20, 30) },
	{ name = "Galaxy", font = "Montserrat", color = _bF(204, 172, 255), color2 = _bF(110, 200, 255), shadow = _bF(20, 14, 60) },
	{ name = "Gamer", font = "Luckiest", color = _bF(140, 255, 107), outline = _bF(15, 40, 10), shadow = _bF(0, 0, 0) },
	{ name = "Ghost", font = "Handwritten", color = _bF(255, 255, 255), transparency = 0.35, shadow = _bF(30, 30, 40) },
	{ name = "Gold", font = "Serif", color = _bF(255, 228, 140), color2 = _bF(217, 160, 59), shadow = _bF(50, 30, 0) },
	{ name = "Glitch", font = "Zekton", color = _bF(255, 77, 141), shadow = _bF(0, 230, 255), shadowOffset = 8 },
	{ name = "Cyber", font = "Michroma", color = _bF(107, 227, 255), color2 = _bF(179, 107, 255), outline = _bF(60, 80, 200), glow = true, shadow = _bF(10, 10, 40) },
	{ name = "Fire", font = "Bangers", color = _bF(255, 214, 94), color2 = _bF(255, 78, 46), outline = _bF(60, 10, 0), shadow = _bF(50, 10, 0) },
	{ name = "Rainbow", font = "Fredoka", color = _bF(255, 255, 255), rainbow = true, shadow = _bF(30, 20, 50) },
	{ name = "Shine", font = "Montserrat", color = _bF(255, 232, 170), color2 = _bF(214, 160, 70), shimmer = true, shadow = _bF(50, 30, 0) },
	{ name = "Karaoke", font = "Builder", color = _bF(235, 235, 245), highlight = _bF(255, 214, 94), outline = _bF(20, 18, 30), shadow = _bF(0, 0, 0) },
	{ name = "Dream Pop", font = "Nunito", color = _bF(255, 200, 240), color2 = _bF(160, 200, 255), shimmer = true, wobble = true, shadow = _bF(60, 30, 90) },
	{ name = "Vapor", font = "Michroma", color = _bF(255, 120, 220), color2 = _bF(90, 230, 255), glow = true, highlight = _bF(255, 255, 255), shadow = _bF(30, 0, 50) },
	{ name = "Cotton Candy", font = "Nunito", color = _bF(255, 196, 232), color2 = _bF(170, 220, 255), shimmer = true, shadow = _bF(70, 40, 90) },
	{ name = "Toxic", font = "Denk", color = _bF(190, 255, 70), color2 = _bF(80, 220, 40), outline = _bF(20, 50, 0), glow = true, shadow = _bF(0, 30, 0) },
	{ name = "Ocean", font = "Nunito", color = _bF(150, 235, 255), color2 = _bF(40, 130, 255), shadow = _bF(0, 30, 70) },
	{ name = "Blood Moon", font = "Gothic", color = _bF(255, 110, 100), color2 = _bF(150, 0, 25), shadow = _bF(30, 0, 0) },
	{ name = "Mint", font = "Fredoka", color = _bF(205, 255, 228), color2 = _bF(100, 230, 190), shadow = _bF(10, 60, 50) },
	{ name = "Mono", font = "Mono", color = _bF(235, 235, 235), outline = _bF(0, 0, 0), shadow = _bF(0, 0, 0) },
	{ name = "Peach", font = "Nunito", color = _bF(255, 222, 190), color2 = _bF(255, 150, 140), shadow = _bF(80, 40, 30) },
	{ name = "Moonlight", font = "Titillium", color = _bF(225, 232, 255), color2 = _bF(130, 145, 255), glow = true, shadow = _bF(10, 15, 50) },
	{ name = "Lava", font = "Luckiest", color = _bF(255, 238, 120), color2 = _bF(255, 60, 0), outline = _bF(70, 10, 0), shadow = _bF(40, 0, 0) },
	{ name = "Matrix", font = "Mono", color = _bF(110, 255, 140), glow = true, highlight = _bF(220, 255, 220), shadow = _bF(0, 30, 0) },
	{ name = "Bubblegum", font = "Fredoka", color = _bF(255, 130, 205), outline = _bF(255, 255, 255), shadow = _bF(120, 20, 80) },
	{ name = "Chrome", font = "Michroma", color = _bF(245, 245, 252), color2 = _bF(130, 140, 165), shimmer = true, shadow = _bF(20, 20, 30) },
	{ name = "Northern", font = "Montserrat", color = _bF(130, 255, 210), color2 = _bF(185, 125, 255), shimmer = true, shadow = _bF(10, 30, 50) },
	{ name = "Horror", font = "Creepster", color = _bF(230, 40, 40), color2 = _bF(120, 0, 0), shadow = _bF(0, 0, 0), wobble = true },
	{ name = "Street", font = "Marker", color = _bF(255, 255, 255), outline = _bF(20, 20, 30), highlight = _bF(255, 214, 60), shadow = _bF(0, 0, 0) },
	{ name = "Y2K", font = "Jura", color = _bF(210, 170, 255), color2 = _bF(120, 255, 255), glow = true, shadow = _bF(30, 0, 60) },
	{ name = "Anime", font = "Luckiest", color = _bF(255, 255, 255), outline = _bF(255, 70, 140), highlight = _bF(255, 230, 90), shadow = _bF(60, 0, 30) },
	{ name = "Lo-fi", font = "Handwritten", color = _bF(255, 236, 214), color2 = _bF(220, 190, 255), wobble = true, shadow = _bF(40, 30, 50) },
	{ name = "Spotlight", font = "Oswald", color = _bF(255, 255, 255), highlight = _bF(30, 215, 96), outline = _bF(0, 0, 0), shadow = _bF(0, 0, 0) },
	{ name = "Typewriter", font = "Typewriter", color = _bF(40, 36, 32), outline = _bF(250, 244, 230), shadow = _bF(250, 244, 230), shadowOffset = 3 },
	{ name = "Fairytale", font = "Fancy", color = _bF(255, 240, 200), color2 = _bF(255, 180, 220), shimmer = true, shadow = _bF(60, 30, 70) },
	{ name = "Headline", font = "Condensed", color = _bF(255, 255, 255), outline = _bF(200, 20, 40), highlight = _bF(255, 230, 0), shadow = _bF(0, 0, 0) },
	{ name = "Wide Neon", font = "Wide", color = _bF(255, 90, 200), outline = _bF(255, 0, 150), glow = true, shadow = _bF(40, 0, 40) },
	{ name = "Notebook", font = "Patrick", color = _bF(40, 70, 170), color2 = _bF(80, 120, 230), outline = _bF(255, 255, 255), shadow = _bF(200, 210, 230) },
	{ name = "Elegant", font = "Classic", color = _bF(250, 245, 235), color2 = _bF(210, 190, 150), shadow = _bF(20, 15, 10) },
	{ name = "Arcade", font = "Pixel", color = _bF(255, 255, 255), outline = _bF(255, 40, 120), highlight = _bF(60, 255, 120), shadow = _bF(30, 0, 60) },
	{ name = "Minimal", font = "Josefin", color = _bF(245, 245, 250), shadow = _bF(0, 0, 0), shadowOffset = 2 },
	{ name = "Sakura", font = "Nunito", color = _bF(255, 214, 230), color2 = _bF(255, 150, 190), glow = true, shadow = _bF(90, 30, 60) },
	{ name = "Hologram", font = "Sarpanch", color = _bF(150, 255, 255), color2 = _bF(200, 150, 255), shimmer = true, glow = true, transparency = 0.15, shadow = _bF(0, 30, 50) },
	{ name = "Candy", font = "Comic Neue", color = _bF(255, 255, 255), outline = _bF(255, 80, 160), rainbow = true, shadow = _bF(80, 0, 50) },
	{ name = "Terminal", font = "Code", color = _bF(80, 255, 120), outline = _bF(0, 40, 0), highlight = _bF(255, 255, 255), shadow = _bF(0, 0, 0) },
	{ name = "Storybook", font = "Balthazar", color = _bF(255, 236, 200), color2 = _bF(230, 170, 110), shadow = _bF(50, 25, 10) },
	{ name = "Sunrise", font = "Roboto", color = _bF(255, 238, 150), color2 = _bF(255, 120, 90), shimmer = true, shadow = _bF(70, 20, 20) },
	{ name = "Deep Sea", font = "Guru", color = _bF(120, 230, 255), color2 = _bF(30, 90, 200), glow = true, shadow = _bF(0, 10, 40) },
	{ name = "Pastel", font = "Ubuntu", color = _bF(255, 220, 240), color2 = _bF(200, 235, 255), rainbow = false, shimmer = true, shadow = _bF(90, 80, 110) },
}
local _dw = {}
for _dx, _dy in _dv do
	_dw[_dy.name] = _dy
end


local _dz = {
	"Floating", "Sky", "Screen", "Above Player", "Skybox",
	"Surface", "Angled Surface", "Ground", "Shoulder", "Neon Sign", "Ground Ring", "Paper Notes",
	"Fixed World", "Surround", "Trail", "Wall", "Cinema", "Orbit", "Helix", "Rain",
}
local _dA = {
	Floating = "Floating: the lyrics float right in front of you, wherever you look.",
	Sky = "Sky: the lyrics are written big into the sky above you.",
	Screen = "Screen: the lyrics sit fixed on your screen, like subtitles.",
	["Above Player"] = "Above player: a small arc of lyrics over your head.",
	["Fixed World"] = "Fixed world: lyrics stay where you pinned them. Walk away and come back.",
	Surround = "Surround: copies of the lyrics circle all around you.",
	Trail = "Trail: earlier lines stay stacked above the current one for a while.",
	Wall = "Wall: a flat, straight sign in front of you instead of a curve.",
	Cinema = "Cinema: a huge flat screen far ahead, like a drive-in movie.",
	Orbit = "Orbit: the lyrics slowly circle around you.",
	Helix = "Helix: each word steps up a spiral that winds around you.",
	Rain = "Rain: words drop from the sky into place, old lines fall away.",
	Skybox = "Skybox: giant lyrics painted on the sky, gliding to wherever you look.",
	Surface = "Surface: each line is painted flat onto whatever you're looking at (a wall, the floor, the ceiling) and stays there.",
	["Angled Surface"] = "Angled surface: each line is fixed where you look, tilted out from the wall toward you like a sign.",
	Ground = "Ground: each line is written on the floor ahead of you, reading away from you.",
	Shoulder = "Shoulder: small lyrics floating just beside your character.",
	["Neon Sign"] = "Neon sign: each line lights up letter by letter on the wall you look at, glowing and flickering like a shop sign.",
	["Ground Ring"] = "Ground ring: the line wraps around you in a circle on the floor, and walks with you.",
	["Paper Notes"] = "Paper notes: each line is a sticky note that slaps onto the wall you look at and peels off later.",
}
local _dB = { "Word by word", "Whole line", "Auto (song vibe)", "Pop", "Rap", "R&B", "Ballad", "Scatter", "Typewriter", "Bounce", "Zoom", "Wave", "Spin", "Glitch" }
local _dC = {
	["Auto (song vibe)"] = "Picks Pop, Rap, R&B or Ballad for each song from how fast it's sung.",
	Pop = "Pop: soft and bouncy, words grow in gently and float up.",
	Rap = "Rap: raw and quick, words snap in from the side and old lines vanish fast.",
	["R&B"] = "R&B: karaoke, the whole line waits faded and each word lights up as it's sung.",
	Ballad = "Ballad: slow, words drift in softly and old lines fade away to the side.",
	["Word by word"] = "Each word pops into the sky the moment it is sung.",
	["Whole line"] = "The whole line appears at once; words light up as they are sung.",
	Scatter = "Words land at random spots and sizes around your view.",
	Typewriter = "Each word types itself out letter by letter as it is sung.",
	Bounce = "Words drop in from above and bounce into place.",
	Zoom = "Words fly in from huge to normal size.",
	Wave = "Words pop in, then the line keeps gently waving.",
	Spin = "Each word spins around once as it appears.",
	Glitch = "Words flicker and jitter in like a broken screen.",
}
local _dD = { "Off", "All", "One" }
local _dE = { "By Length", "Even" }


local _dF = {
	word = "Word by word", words = "Word by word", wordbyword = "Word by word", karaoke = "Word by word",
	letter = "Typewriter", letters = "Typewriter", typewriter = "Typewriter", type = "Typewriter",
	line = "Whole line", wholeline = "Whole line", whole = "Whole line", fade = "Whole line",
	rise = "Whole line", slide = "Whole line",
	scatter = "Scatter", cloud = "Scatter",
	bounce = "Bounce", drop = "Bounce", zoom = "Zoom", wave = "Wave", spin = "Spin", glitch = "Glitch",
}

local _dG = {
	_bF(255, 255, 255), _bF(228, 216, 255), _bF(184, 158, 255), _bF(255, 138, 170), _bF(255, 214, 94),
	_bF(124, 255, 234), _bF(140, 214, 255), _bF(140, 255, 107), _bF(255, 94, 138),
}

local _dH = {
	lyricsEnabled = true,
	display = "Floating",
	animation = "Word by word",
	followView = true,
	karaokeDim = true,
	syncOffset = 0,
	songOffsets = {}, 
	songRates = {}, 
	spotifyClock = "Precise", 
	wordTiming = "By Length",
	look = "Lavender",
	font = "Montserrat",
	textColor = _bF(228, 216, 255),
	useGradient = true,
	color2 = _bF(184, 158, 255),
	matchSky = false,
	outline = false,
	outlineColor = _bF(20, 18, 30),
	glow = false,
	shadow = true,
	shadowColor = _bF(40, 24, 86),
	shadowOffset = 4,
	textTransparency = 0,
	textSize = 3,
	distance = 30,
	height = 6,
	skyAltitude = 45,
	surroundCount = 4,
	trailLength = 3,
	linger = 2.2,
	maxDistance = 800,
	animSpeed = 1,
	popScale = 1,
	beatPulse = true,
	hudBar = true,
	titleCard = false,
	menuBlur = true,
	sky = "Off",
	volume = 0.6,
	shuffle = false,
	repeatMode = "All",
	autoLyrics = true,
	autoScan = true,
	lastSong = "",
	spotifyMode = false,
	wordSyncLyrics = true, 
	
	skyArt = true, 
	musicReactive = true, 
	chorusBoost = true, 
	songIntro = false, 
	visualizer = false, 
	wordBurst = false, 
	groundGlow = false, 
	cameraShake = false, 
	chorusFireworks = false, 
	adlibStyle = true, 
	romanize = false, 
	cleanMode = false, 
	miniPlayer = true, 
	showPill = true, 
	duetColors = true, 
	
	aboveGround = false, 
	autoLoad = true, 
	genreVibe = true, 
	emphasis = true, 
	reactToYou = false, 
	reactV2 = false, 
	dodgeBlocks = true, 
	balladEcho = true, 
	autoQuality = true, 
	menuTheme = "Midnight", 
	albumMenu = false, 
	albumMenuV2 = false, 
	menuAccentOn = false, 
	menuAccent = _bF(139, 92, 246),
	menuSeeThrough = 0.04, 
	lineWidth = 1, 
	wordGap = 1, 
	textTilt = 0, 
	vibeSetups = {}, 
	vibeSwitch = false,
	tourDone = false, 
	friendsView = false, 
	friendsRange = 100, 
	shareOnline = true, 
	text3D = false, 
	depth3D = 0.16, 
	avoidWalls = true, 
	uiSounds = true, 
	uiVolume = 0.5,
	uiScaleMul = 1, 
	uiTab = "Overview", 
	uiX = 0, 
	uiY = 0,
	
	hudStyle = "Card", 
	hudPosition = "Top", 
	hudScale = 1,
	hudNext = true, 
	
	vizStyle = "Ring", 
	aura = false, 
	shockwave = false, 
	skyBeams = false, 
	songConfetti = false, 
	fxIntensity = 1, 
	fxCalmV1 = false, 
	coverColors = false, 
	sleepTimer = "Off",
	setups = {}, 
	playCounts = {}, 
	keys = {}, 
	
	rainbow = false,
	shimmer = false,
	highlightSung = false,
	highlightColor = _bF(255, 214, 94),
	wobble = false,
	outlineSize = 3.5,
	
	skyBeat = true,
	skyParticles = true,
	particleRate = 1,
}

local _dI = Vector3.yAxis
local _dJ = Color3.new(1, 1, 1)

local _dK, _dL = 160, 122
local _dM = 180

local _dN = table.concat({
	"[ti:Neon Skyline (Lyrics3D Demo)]",
	"[ar:Lyrics3D]",
	"[00:04.00] I CAN SEE THE LIGHT",
	"[00:07.50] THE WORLD IS CHANGING",
	"[00:11.00] WE ARE ALIVE",
	"[00:14.50] <00:14.50>Every <00:15.10>single <00:15.80>word <00:16.50>right <00:17.00>on <00:17.50>time <00:18.70>",
	"[00:19.00] Summer after high school when we first met",
	"[00:23.50] Walk around me, I'm floating in the sky {line}",
	"[00:28.00] Look up, the stars are singing back {scatter}",
	"[00:32.50] Word by word the night unfolds",
	"[00:37.00] Drop your mp3s in workspace/Lyrics3D/Songs",
	"[00:42.00]",
}, "\n")




local _dO = {}
for _dP, _dQ in _dH do
	
	_dO[_dP] = if type(_dQ) == "table" then table.clone(_dQ) else _dQ
end
_cc.S = _dO

local _dR = {
	songs = {},
	byUid = {},
	byPath = {},
	nextUid = 1,
	currentUid = nil,
	editorUid = nil,
	shuffleOrder = {},
	status = "Idle",
	statusColor = nil,
	fixedEye = nil,
	fixedDir = nil,
}
local _dS = { version = 1 }

local _dT, _dU, _dV, _dW, _dX, _dY, _dZ, _ea, _eb, _ec, _ed, _ee, _ef, _eg =
	{}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}
local _eh, _ei, _ej, _ek = {}, {}, {}, {}

local _el = {}
local function _em(_en, _eo)
	_el[_en] = _el[_en] or {}
	table.insert(_el[_en], _eo)
end
local function _ep(_eq, ...)
	local _er = _el[_eq]
	if _er then
		for _es, _et in _er do
			task.spawn(_et, ...)
		end
	end
end
local function _eu(_ev, _ew)
	_dR.status = _ev
	_dR.statusColor = _ew
	_ep("status")
end
local function _ex(_ey, _ez)
	if _dO[_ey] == _ez then
		return
	end
	_dO[_ey] = _ez
	_dS.version += 1
	_ep("settings", _ey, _ez)
	_eb.schedule()
end




local _eA = _D:give(Instance.new("Folder"))
_eA.Name = "Lyrics3D_World"
_eA.Parent = workspace

local _eB = _D:give(Instance.new("Sound"))
_eB.Name = "Lyrics3D_Audio"
_eB.Looped = false
_eB.Volume = _dO.volume
_eB.Parent = _i



_ed.cache = {}
_ed.queued = {}
_ed.queue = {}
_ed.count = 0
function _ed.get(_eC)
	local _eD = _dO.font .. "\0" .. _eC
	local _eE = _ed.cache[_eD]
	if _eE then
		return _eE
	end
	if not _ed.queued[_eD] then
		_ed.queued[_eD] = true
		table.insert(_ed.queue, { text = _eC, key = _eD, font = _dt(_dO.font) })
	end
	return (utf8.len(_eC) or #_eC) * 0.6
end
function _ed.prewarm(_eF)
	if not _eF then
		return
	end
	for _eG, _eH in _eF.parsed.lines do
		for _eI, _eJ in _eH.words do
			_ed.get(_eJ.text)
		end
	end
end
task.spawn(function()
	local _eK = Instance.new("GetTextBoundsParams")
	_eK.Size = 100
	while _x.alive do
		local _eL = table.remove(_ed.queue, 1)
		if _eL then
			_eK.Text = _eL.text
			_eK.Font = _eL.font
			local _eM, _eN = pcall(_k.GetTextBoundsAsync, _k, _eK)
			if _ed.count > 2000 then
				table.clear(_ed.cache)
				_ed.count = 0
			end
			_ed.cache[_eL.key] = _eM and math.max(0.2, _eN.X / 100) or ((utf8.len(_eL.text) or #_eL.text) * 0.6)
			_ed.count += 1
			_ed.queued[_eL.key] = nil
		else
			task.wait(0.05)
		end
	end
end)

function _ec.fetchInfo(_eO)
	if _eO.assetId <= 0 or _eO.infoFetched then
		return
	end
	_eO.infoFetched = true
	task.spawn(function()
		local _eP, _eQ = pcall(_m.GetProductInfo, _m, _eO.assetId, Enum.InfoType.Asset)
		if not _eP or type(_eQ) ~= "table" then
			return
		end
		local _eR = false
		if _eO.autoTitle and type(_eQ.Name) == "string" and _eQ.Name ~= "" then
			_eO.title = _eQ.Name
			_eO.autoTitle = false
			_eR = true
		end
		if _eO.artist == "" and type(_eQ.Creator) == "table" and type(_eQ.Creator.Name) == "string" then
			_eO.artist = _eQ.Creator.Name
			_eR = true
		end
		if _eR and _dR.byUid[_eO.uid] then
			_ep("playlist")
			if _eO.uid == _dR.currentUid then
				_ep("song", _eO)
			end
			_eb.schedule()
		end
	end)
end

function _ec.preload(_eS)
	task.spawn(function()
		pcall(_l.PreloadAsync, _l, { _eS })
	end)
end




local function _eT(_eU)
	return (_eU:gsub("\\", "/"):gsub("/+$", ""))
end
local function _eV(_eW)
	return (_eW:gsub("%.[%w]+$", ""))
end

do
local _eX = table.concat({
	"LYRICS3D MUSIC FOLDER",
	"",
	"1. Put .mp3 / .ogg / .wav files in the Songs folder.",
	"2. They appear in the playlist by themselves while the script runs.",
	"3. Subfolders of Songs become playlists (Songs/Chill/song.mp3 shows as Chill).",
	"4. Name songs 'Artist - Title.mp3' so lyrics can be found online automatically.",
	"5. Lyrics found online are saved as 'Artist - Title.lrc' next to the song.",
	"   You can also put your own .lrc or .txt lyrics there with the same name.",
	"6. Cover art: 'Artist - Title.png' / '.jpg' next to the song, or cover.png in the folder.",
}, "\n")

function _eh.ensure()
	if not _O.folders then
		return
	end
	for _eY, _eZ in { _Q, _R } do
		local _fa, _fb = pcall(_O.isfolder, _eZ)
		if not (_fa and _fb) then
			pcall(_O.makefolder, _eZ)
		end
	end
	local _fc, _fd = pcall(_O.exists, _Q .. "/README.txt")
	if _fc and not _fd then
		pcall(_O.write, _Q .. "/README.txt", _eX)
	end
end
end

local function _fe(_ff)
	local _fg, _fh = pcall(_O.exists, _ff)
	return _fg and _fh == true
end


do
local _fi = { "official", "lyric", "audio", "video", "visuali", "hd", "4k", "remaster", "explicit", "clean", "mv", "m/v", "prod" }
local function _fj(_fk)
	local _fl = _fk:lower()
	for _fm, _fn in _fi do
		if _fl:find("%f[%w]" .. _fn:gsub("/", "%%/")) then
			return ""
		end
	end
	return nil
end
function _eh.splitName(_fo)
	local _fp = _fo:gsub("_", " ")
	_fp = _fp:gsub("%s*%b()", _fj)
	_fp = _fp:gsub("%s*%b[]", _fj)
	_fp = _fp:gsub("^%d%d?%d?%s*[%.%-]%s+", "")
	_fp = _bh(_fp:gsub("%s+", " "))
	for _fq, _fr in { " - ", " – ", " — ", " ~ " } do
		local _fs = _fp:find(_fr, 1, true)
		if _fs then
			local _ft = _bh(_fp:sub(1, _fs - 1))
			local _fu = _bh(_fp:sub(_fs + #_fr))
			if _ft ~= "" and _fu ~= "" then
				return _ft, _fu
			end
		end
	end
	return "", _fp
end
end

function _eh.readLyrics(_fv)
	local _fw = _eV(_fv)
	for _fx, _fy in { ".lrc", ".txt" } do
		local _fz = _fw .. _fy
		if _fe(_fz) then
			local _fA, _fB = pcall(_O.read, _fz)
			if _fA and type(_fB) == "string" and _fB ~= "" then
				return _fB, _fz
			end
		end
	end
	return "", nil
end

function _eh.writeLyrics(_fC, _fD)
	if not (_fC.path and _O.ok) then
		return false
	end
	local _fE = _fC.lyricsFile or (_eV(_fC.path) .. ".lrc")
	local _fF = pcall(_O.write, _fE, _fD)
	if _fF then
		_fC.lyricsFile = _fE
	end
	return _fF
end

function _eh.findCover(_fG)
	local _fH = _eV(_fG)
	for _fI, _fJ in _W do
		if _fe(_fH .. "." .. _fJ) then
			return _fH .. "." .. _fJ
		end
	end
	local _fK = _fG:match("^(.*)[/\\][^/\\]+$") or ""
	for _fL, _fM in _W do
		local _fN = _fK .. "/cover." .. _fM
		if _fe(_fN) then
			return _fN
		end
	end
	return nil
end

do
local _fO = {}
function _eh.asset(_fP)
	if not _fP then
		return nil
	end
	local _fQ = _fO[_fP]
	if _fQ then
		return _fQ
	end
	local _fR, _fS = pcall(_O.asset, _fP)
	if not (_fR and type(_fS) == "string" and _fS ~= "") and _O.ok and _O.folders then
		
		
		
		local _fT = (_fP:match("%.(%w+)$") or "bin"):lower()
		local _fU = 5381
		for _fV = 1, #_fP do
			_fU = (_fU * 33 + _fP:byte(_fV)) % 4294967296
		end
		local _fW = _Q .. "/cache/a" .. string.format("%08x", _fU) .. "." .. _fT
		if not _fe(_fW) then
			local _fX, _fY = pcall(_O.read, _fP)
			if _fX and type(_fY) == "string" and #_fY > 0 then
				local _fZ, _ga = pcall(_O.isfolder, _Q .. "/cache")
				if not (_fZ and _ga) then
					pcall(_O.makefolder, _Q .. "/cache")
				end
				pcall(_O.write, _fW, _fY)
			end
		end
		_fR, _fS = pcall(_O.asset, _fW)
	end
	if _fR and type(_fS) == "string" and _fS ~= "" then
		_fO[_fP] = _fS
		return _fS
	end
	return nil
end
end


_eh.scanning = false
function _eh.scan()
	if not _O.localAudio or _eh.scanning then
		return 0, 0
	end
	_eh.scanning = true
	_eh.ensure()
	local _gb, _gc, _gd = 0, false, false
	local _ge = {}
	local function _gf(_gg, _gh, _gi)
		local _gj, _gk = pcall(_O.list, _gg)
		if not _gj or type(_gk) ~= "table" then
			
			_gd = true
			return
		end
		if _gh == 0 then
			_gc = true
		end
		table.sort(_gk, function(_gl, _gm)
			return tostring(_gl):lower() < tostring(_gm):lower()
		end)
		local _gn = {}
		for _go, _gp in _gk do
			if type(_gp) ~= "string" then
				continue
			end
			local _gq = (_gp:match("%.(%w+)$") or ""):lower()
			if _V[_gq] then
				local _gr = _eT(_gp)
				_ge[_gr] = true
				if not _dR.byPath[_gr] then
					local _gs = _gr:match("([^/]+)%.%w+$") or _gr
					local _gt, _gu = _eh.splitName(_gs)
					local _gv, _gw = _eh.readLyrics(_gp)
					local _gx = _dU.add({
						path = _gp, key = _gr, group = _gi, title = _gu, artist = _gt,
						lyricsText = _gv, cover = _eh.findCover(_gp),
					})
					_gx.lyricsFile = _gw
					_gb += 1
				end
			elseif _gq == "" or not (_gq == "lrc" or _gq == "txt" or table.find(_W, _gq)) then
				local _gy, _gz = pcall(_O.isfolder, _gp)
				if _gy and _gz then
					table.insert(_gn, _gp)
				end
			end
		end
		if _gh < 2 then
			for _gA, _gB in _gn do
				_gf(_gB, _gh + 1, _eT(_gB):match("([^/]+)$") or _gi)
			end
		end
	end
	if not pcall(_gf, _R, 0, "Songs") then
		_gc = false
	end
	local _gC = 0
	if _gc and not _gd then
		for _gD, _gE in table.clone(_dR.songs) do
			if _gE.path and not _ge[_gE.key] then
				_dU.remove(_gE.uid)
				_gC += 1
			end
		end
	end
	_eh.scanning = false
	return _gb, _gC
end




local function _gF(_gG)
	return (_gG:gsub("[^%w%-_%.~]", function(_gH)
		return string.format("%%%02X", _gH:byte())
	end))
end

do
local function _gI(_gJ)
	if _O.request then
		local _gK, _gL = pcall(_O.request, {
			Url = _gJ, Method = "GET",
			Headers = { ["User-Agent"] = "Lyrics3D v3 (Roblox lyrics player)", ["Accept"] = "application/json" },
		})
		if _gK and type(_gL) == "table" and type(_gL.Body) == "string" then
			local _gM = tonumber(_gL.StatusCode) or 200
			if _gM >= 200 and _gM < 300 then
				return _gL.Body
			end
			return nil, _gM
		end
	end
	local _gN, _gO = pcall(function()
		return game:HttpGet(_gJ)
	end)
	if _gN and type(_gO) == "string" then
		return _gO
	end
	return nil
end

do
	local _gP, _gQ = pcall(function()
		return game.HttpGet
	end)
	_ei.available = _O.request ~= nil
		or (_gP and type(_gQ) == "function" and _J("identifyexecutor", "getexecutorname", "getgenv") ~= nil)
end

local function _gR(_gS)
	local _gT = _gI("https://lrclib.net/api/search?" .. _gS)
	if not _gT then
		return {}
	end
	local _gU, _gV = pcall(_j.JSONDecode, _j, _gT)
	return (_gU and type(_gV) == "table") and _gV or {}
end


local function _gW(_gX, _gY)
	local _gZ = {}
	for _ha in (_gX .. "\n"):gmatch("([^\n]*)\n") do
		local _hb = _bh(_ha)
		if _hb ~= "" then
			table.insert(_gZ, _hb)
		end
	end
	if #_gZ == 0 then
		return nil
	end
	_gY = (_gY and _gY > 10) and _gY or (#_gZ * 3.5 + 10)
	local _hc, _hd = _gY * 0.06, _gY * 0.94
	local _he = { "# Estimated timing (no synced lyrics found). Fix lines with Stamp in the Editor." }
	for _hf, _hg in _gZ do
		table.insert(_he, _bo(_hc + (_hd - _hc) * (_hf - 1) / #_gZ) .. " " .. _hg)
	end
	return table.concat(_he, "\n")
end






local function _hh(_hi)
	_hi = tostring(_hi or ""):lower()
	_hi = _hi:gsub("%b()", ""):gsub("%b[]", ""):gsub("%s+%-%s+.*$", "")
	return (_hi:gsub("[%p%s]", ""))
end

local function _hj(_hk)
	local _hl = math.max(0, math.floor(_hk / 10 + 0.5))
	return ("%02d:%05.2f"):format(_hl // 6000, (_hl % 6000) / 100)
end


local _hm = { "作词", "作曲", "编曲", "制作", "混音", "母带", "吉他", "和声", "录音", "监制", "出品", "词：", "曲：" }

local function _hn(_ho)
	local _hp, _hq = {}, 0
	for _hr in (_ho .. "\n"):gmatch("([^\n]*)\n") do
		local _hs, _ht, _hu = _hr:match("^%[(%d+),(%d+)%](.*)$")
		if _hs then
			
			
			local _hv, _hw, _hx = {}, nil, ""
			
			local _hy, _hz = {}, 1
			while true do
				local _hA, _hB, _hC = _hu:find("%((%d+),%d+,%d+%)", _hz)
				if not _hA then
					break
				end
				table.insert(_hy, { a = _hA, b = _hB, t = _hC })
				_hz = _hB + 1
			end
			for _hD, _hE in _hy do
				local _hF = _hE.t
				local _hG = _hu:sub(_hE.b + 1, _hy[_hD + 1] and (_hy[_hD + 1].a - 1) or #_hu)
				if _hw == nil then
					_hw = tonumber(_hF)
				end
				_hx ..= _hG
				if _hG:match("%s$") then
					local _hH = _bh(_hx)
					if _hH ~= "" then
						table.insert(_hv, ("<%s>%s"):format(_hj(_hw), _hH))
					end
					_hw, _hx = nil, ""
				end
			end
			if _hw and _bh(_hx) ~= "" then
				table.insert(_hv, ("<%s>%s"):format(_hj(_hw), _bh(_hx)))
			end
			local _hI = table.concat(_hv, " ")
			local _hJ = false
			for _hK, _hL in _hm do
				if _hI:find(_hL, 1, true) then
					_hJ = true
					break
				end
			end
			if #_hv > 0 and not _hJ then
				local _hM = tonumber(_hs)
				table.insert(_hp, ("[%s-%s] %s"):format(_hj(_hM), _hj(_hM + math.max(50, tonumber(_ht))), _hI))
				_hq += 1
			end
		end
	end
	return _hq > 0 and table.concat(_hp, "\n") or nil
end

function _ei.findWordSynced(_hN, _hO, _hP)
	_hN, _hO = _hN or "", _hO or ""
	if _hN == "" then
		return nil
	end
	local _hQ = _gF(_hO ~= "" and (_hN .. " " .. _hO) or _hN)
	local _hR = _gI("https://music.163.com/api/cloudsearch/pc?s=" .. _hQ .. "&type=1&limit=10")
	if not _hR then
		return nil
	end
	local _hS, _hT = pcall(_j.JSONDecode, _j, _hR)
	local _hU = _hS and type(_hT) == "table" and type(_hT.result) == "table" and _hT.result.songs
	if type(_hU) ~= "table" then
		return nil
	end
	local _hV, _hW = _hh(_hN), _hh(_hO)
	local _hX = {}
	for _hY, _hZ in _hU do
		if type(_hZ) ~= "table" or not _hZ.id then
			continue
		end
		local _ia = 0
		if _hh(_hZ.name) == _hV then
			_ia += 50
		elseif _hV ~= "" and _hh(_hZ.name):find(_hV, 1, true) then
			_ia += 20
		else
			continue
		end
		local _ib = _hW == ""
		for _ic, _id in (type(_hZ.ar) == "table" and _hZ.ar or {}) do
			local _ie = _hh(type(_id) == "table" and _id.name or "")
			if _ie ~= "" and (_ie == _hW or _hW:find(_ie, 1, true) or _ie:find(_hW, 1, true)) then
				_ib = true
			end
		end
		if not _ib then
			continue
		end
		local _if = tonumber(_hZ.dt)
		if _hP and _hP > 0 and _if then
			
			local _ig = math.abs(_if / 1000 - _hP)
			if _ig > 2 then
				continue
			end
			_ia -= _ig * 5
		end
		table.insert(_hX, { id = _hZ.id, score = _ia })
	end
	table.sort(_hX, function(_ih, _ii)
		return _ih.score > _ii.score
	end)
	for _ij = 1, math.min(3, #_hX) do
		local _ik = _gI(("https://music.163.com/api/song/lyric/v1?id=%s&lv=1&yv=1&tv=0&rv=0&kv=0"):format(tostring(_hX[_ij].id)))
		local _il, _im = pcall(_j.JSONDecode, _j, _ik or "")
		local _in = _il and type(_im) == "table" and type(_im.yrc) == "table" and _im.yrc.lyric
		if type(_in) == "string" and _in ~= "" then
			local _io = _hn(_in)
			if _io then
				return ("[ti:%s]\n[ar:%s]\n"):format(_hN, _hO) .. _io
			end
		end
		task.wait(0.15)
	end
	return nil
end






local function _ip(_iq, _ir)
	local _is, _it = {}, {}
	for _iu in (_iq .. "\n"):gmatch("([^\n]*)\n") do
		local _iv, _iw = _iu:match("^%[(%d+):(%d+%.?%d*)")
		if _iv then
			local _ix = _iu:gsub("^%[[^%]]*%]", "")
			if _ir then
				_ix = _ix:gsub("<[^>]*>", "")
			end
			local _iy = _hh(_ix)
			if _iy ~= "" then
				_is[_iy] = (_is[_iy] or 0) + 1
				
				_it[_iy .. "#" .. _is[_iy]] = tonumber(_iv) * 60 + tonumber(_iw)
			end
		end
	end
	return _it
end

function _ei.align(_iz, _iA)
	local _iB, _iC = _ip(_iz, true), _ip(_iA, false)
	local _iD = {}
	for _iE, _iF in _iB do
		if _iC[_iE] then
			table.insert(_iD, _iF - _iC[_iE])
		end
	end
	if #_iD < 3 then
		return nil
	end
	table.sort(_iD)
	local _iG = _iD[math.ceil(#_iD / 2)]
	local _iH = 0
	for _iI, _iJ in _iD do
		if math.abs(_iJ - _iG) <= 0.7 then
			_iH += 1
		end
	end
	if _iH < #_iD * 0.6 or math.abs(_iG) > 4 then
		return nil
	end
	if math.abs(_iG) <= 0.8 then
		return "# Lyrics3D: word timing checked against lrclib (same recording)\n" .. _iz
	end
	return ("# Lyrics3D: word timing shifted %+.2fs to match this release\n[offset:%d]\n"):format(-_iG, math.floor(_iG * 1000 + 0.5)) .. _iz
end


function _ei.find(_iK, _iL, _iM, _iN)
	local _iO = _ei.findLine(_iK, _iL, _iM, _iN)
	if _dO.wordSyncLyrics then
		local _iP, _iQ = pcall(_ei.findWordSynced, _iK, _iL, _iM)
		if _iP and _iQ then
			if not _iO then
				return _iQ
			end
			local _iR = _ei.align(_iQ, _iO)
			if _iR then
				return _iR
			end
		end
	end
	return _iO
end

function _ei.findLine(_iS, _iT, _iU, _iV)
	_iS, _iT = _iS or "", _iT or ""
	
	
	
	if _iV and _iV ~= "" and _iT ~= "" and _iU and _iU > 0 then
		local _iW = _gI(("https://lrclib.net/api/get?track_name=%s&artist_name=%s&album_name=%s&duration=%d"):format(
			_gF(_iS), _gF(_iT), _gF(_iV), math.floor(_iU + 0.5)))
		if _iW then
			local _iX, _iY = pcall(_j.JSONDecode, _j, _iW)
			if _iX and type(_iY) == "table" and type(_iY.syncedLyrics) == "string" and _iY.syncedLyrics ~= "" then
				return ("[ti:%s]\n[ar:%s]\n"):format(tostring(_iY.trackName or _iS), tostring(_iY.artistName or _iT)) .. _iY.syncedLyrics
			end
		end
	end
	local _iZ = {}
	if _iT ~= "" then
		table.insert(_iZ, "track_name=" .. _gF(_iS) .. "&artist_name=" .. _gF(_iT))
		table.insert(_iZ, "q=" .. _gF(_iT .. " " .. _iS))
	end
	table.insert(_iZ, "q=" .. _gF(_iS))

	local _ja, _jb = nil, -math.huge
	for _jc, _jd in _iZ do
		for _je, _jf in _gR(_jd) do
			if type(_jf) ~= "table" or _jf.instrumental then
				continue
			end
			local _jg = type(_jf.syncedLyrics) == "string" and _jf.syncedLyrics ~= ""
			local _jh = type(_jf.plainLyrics) == "string" and _jf.plainLyrics ~= ""
			if not _jg and not _jh then
				continue
			end
			local _ji = _jg and 100 or 0
			if _iU and _iU > 0 and tonumber(_jf.duration) then
				_ji -= math.min(60, math.abs(tonumber(_jf.duration) - _iU) * 2)
			end
			if type(_jf.trackName) == "string" and _jf.trackName:lower() == _iS:lower() then
				_ji += 15
			end
			if _iT ~= "" and type(_jf.artistName) == "string" and _jf.artistName:lower():find(_iT:lower(), 1, true) then
				_ji += 15
			end
			if _ji > _jb then
				_ja, _jb = _jf, _ji
			end
		end
		if _ja and _jb >= 100 then
			break
		end
		task.wait(0.2)
	end

	if not _ja then
		return nil
	end
	local _jj = ("[ti:%s]\n[ar:%s]\n"):format(tostring(_ja.trackName or _iS), tostring(_ja.artistName or _iT))
	if type(_ja.syncedLyrics) == "string" and _ja.syncedLyrics ~= "" then
		return _jj .. _ja.syncedLyrics
	end
	local _jk = _gW(_ja.plainLyrics, _iU)
	return _jk and (_jj .. _jk) or nil
end




function _ei.versions(_jl, _jm, _jn)
	_jl, _jm = _jl or "", _jm or ""
	local _jo, _jp = {}, {}
	local function _jq(_jr)
		local _js = _jr.text:gsub("%s+", ""):sub(1, 400)
		if _jp[_js] then
			return
		end
		_jp[_js] = true
		_jr.diff = (_jn and _jn > 0 and _jr.dur) and math.abs(_jr.dur - _jn) or 999
		table.insert(_jo, _jr)
	end
	local _jt = {}
	if _jm ~= "" then
		table.insert(_jt, "track_name=" .. _gF(_jl) .. "&artist_name=" .. _gF(_jm))
		table.insert(_jt, "q=" .. _gF(_jm .. " " .. _jl))
	end
	table.insert(_jt, "q=" .. _gF(_jl))
	for _ju, _jv in _jt do
		for _jw, _jx in _gR(_jv) do
			if type(_jx) == "table" and type(_jx.syncedLyrics) == "string" and _jx.syncedLyrics ~= "" then
				_jq({
					source = "lrclib", kind = "line", dur = tonumber(_jx.duration),
					name = tostring(_jx.trackName or _jl) .. " – " .. tostring(_jx.artistName or _jm),
					text = ("[ti:%s]\n[ar:%s]\n"):format(tostring(_jx.trackName or _jl), tostring(_jx.artistName or _jm)) .. _jx.syncedLyrics,
				})
			end
		end
		task.wait(0.15)
	end
	
	local _jy = _gI("https://music.163.com/api/cloudsearch/pc?s=" .. _gF(_jm ~= "" and (_jl .. " " .. _jm) or _jl) .. "&type=1&limit=8")
	local _jz, _jA = pcall(_j.JSONDecode, _j, _jy or "")
	local _jB = _jz and type(_jA) == "table" and type(_jA.result) == "table" and _jA.result.songs
	local _jC = _hh(_jl)
	local _jD = 0
	for _jE, _jF in (type(_jB) == "table" and _jB or {}) do
		if _jD >= 4 then
			break
		end
		if type(_jF) ~= "table" or not _jF.id or not _hh(_jF.name):find(_jC, 1, true) then
			continue
		end
		_jD += 1
		local _jG = _gI(("https://music.163.com/api/song/lyric/v1?id=%s&lv=1&yv=1&tv=0&rv=0&kv=0"):format(tostring(_jF.id)))
		local _jH, _jI = pcall(_j.JSONDecode, _j, _jG or "")
		local _jJ = tonumber(_jF.dt) and tonumber(_jF.dt) / 1000 or nil
		local _jK = type(_jF.ar) == "table" and type(_jF.ar[1]) == "table" and tostring(_jF.ar[1].name) or _jm
		local _jL = ("[ti:%s]\n[ar:%s]\n"):format(tostring(_jF.name), _jK)
		if _jH and type(_jI) == "table" then
			local _jM = type(_jI.yrc) == "table" and _jI.yrc.lyric
			local _jN = type(_jM) == "string" and _jM ~= "" and _hn(_jM)
			if _jN then
				_jq({ source = "NetEase", kind = "word", dur = _jJ, name = tostring(_jF.name) .. " – " .. _jK, text = _jL .. _jN })
			end
			local _jO = type(_jI.lrc) == "table" and _jI.lrc.lyric
			if type(_jO) == "string" and _jO:find("%[%d+:%d") then
				_jq({ source = "NetEase", kind = "line", dur = _jJ, name = tostring(_jF.name) .. " – " .. _jK, text = _jL .. _jO })
			end
		end
		task.wait(0.15)
	end
	
	table.sort(_jo, function(_jP, _jQ)
		
		local _jR, _jS = _jP.diff < 2 and 0 or math.floor(_jP.diff + 0.5), _jQ.diff < 2 and 0 or math.floor(_jQ.diff + 0.5)
		if _jR ~= _jS then
			return _jR < _jS
		end
		return _jP.kind == "word" and _jQ.kind ~= "word"
	end)
	return _jo
end


function _ei.genreOf(_jT, _jU)
	_jT, _jU = _jT or "", _jU or ""
	if _jT == "" then
		return nil
	end
	local _jV = _gI("https://itunes.apple.com/search?entity=song&limit=5&term=" .. _gF((_jU ~= "" and (_jU .. " ") or "") .. _jT))
	local _jW, _jX = pcall(_j.JSONDecode, _j, _jV or "")
	local _jY = _jW and type(_jX) == "table" and _jX.results
	if type(_jY) ~= "table" then
		return nil
	end
	local _jZ = _hh(_jT)
	for _ka, _kb in _jY do
		if type(_kb) == "table" and type(_kb.primaryGenreName) == "string" and _hh(_kb.trackName):find(_jZ, 1, true) then
			return _kb.primaryGenreName
		end
	end
	local _kc = _jY[1]
	return type(_kc) == "table" and type(_kc.primaryGenreName) == "string" and _kc.primaryGenreName or nil
end


function _ei.loadGenres(_kd)
	if _kd.genresTried or not _dO.genreVibe or not _ei.available then
		return
	end
	_kd.genresTried = true
	task.spawn(function()
		local _ke = _ei.genreOf(_kd.title, _kd.mainArtist or _kd.artist)
		_kd.genres = _ke and { _ke } or {}
		_kd._vibe = nil
	end)
end

_ei.busy = {}

function _ei.fetch(_kf, _kg)
	if not _kf or _ei.busy[_kf.uid] then
		return false
	end
	_ei.busy[_kf.uid] = true
	_kf.lyricsTried = true
	local _kh, _ki = pcall(_ei.find, _kf.title, _kf.mainArtist or _kf.artist, _kg or _kf.durationS)
	_ei.busy[_kf.uid] = nil
	if not _kh or not _ki or not (_dR.byUid[_kf.uid] or _kf.spotify) then
		return false
	end
	_dU.setLyrics(_kf, _ki)
	return true
end
end






_ej.REDIRECT = "http://127.0.0.1:8888/callback"
_ej.SCOPES = "user-read-currently-playing user-read-playback-state user-modify-playback-state user-library-read user-library-modify"
_ej.FILE = _O.folders and (_Q .. "/spotify.json") or "Lyrics3D_spotify.json"
_ej.LYRICS_DIR = _Q .. "/SpotifyLyrics"
_ej.CACHE_DIR = _Q .. "/cache"
_ej.available = _O.request ~= nil
_ej.creds = { clientId = "", clientSecret = "", refreshToken = "" }
_ej.accessToken = nil
_ej.tokenExpires = 0
_ej.active = false
_ej.song = nil
_ej.songs = {}
_ej.isPlaying = false
_ej.progress = 0
_ej.progressAt = 0
_ej.nextPoll = 0
_ej.uidCounter = 0
_ej.status = "Not connected. Follow the setup steps below."
_ej.statusColor = nil
_ej.suppressReload = false
_ej.byUid = {}
_ej.holdUntil = 0
_ej.seekToken = 0
_ej.statusStale = true
_ej.refreshing = false
_ej.refreshError = nil

do
local _kj = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local function _kk(_kl)
	local _km = {}
	for _kn = 1, #_kl, 3 do
		local _ko, _kp, _kq = _kl:byte(_kn, _kn + 2)
		local _kr = _ko * 65536 + (_kp or 0) * 256 + (_kq or 0)
		local _ks, _kt, _ku, _kv = _kr // 262144 % 64, _kr // 4096 % 64, _kr // 64 % 64, _kr % 64
		table.insert(_km, _kj:sub(_ks + 1, _ks + 1) .. _kj:sub(_kt + 1, _kt + 1)
			.. (_kp and _kj:sub(_ku + 1, _ku + 1) or "=") .. (_kq and _kj:sub(_kv + 1, _kv + 1) or "="))
	end
	return table.concat(_km)
end

local function _kw(_kx, _ky)
	if type(_kx) ~= "table" then
		return nil
	end
	_ky = _ky:lower()
	for _kz, _kA in _kx do
		if type(_kz) == "string" and _kz:lower() == _ky then
			return _kA
		end
	end
	return nil
end

local function _kB(_kC)
	if not _O.folders then
		return
	end
	local _kD, _kE = pcall(_O.isfolder, _kC)
	if not (_kD and _kE) then
		pcall(_O.makefolder, _kC)
	end
end

local function _kF(_kG)
	return (tostring(_kG):gsub("[^%w]", ""))
end
_ej.ensureDir, _ej.safeName = _kB, _kF

function _ej.setStatus(_kH, _kI)
	_ej.status, _ej.statusColor = _kH, _kI
	
	_ej.statusStale = true
	if _ej.active then
		_eu(_kH, _kI)
	end
	_ep("spotify")
end

function _ej.songStatus(_kJ)
	if #_kJ.parsed.lines > 0 then
		_ej.setStatus("Spotify: " .. _kJ.title .. " · lyrics ready.", _cJ.good)
	else
		_ej.setStatus("Spotify: no lyrics found for " .. _kJ.title .. ". You can add them in the Editor tab.", _cJ.warn)
	end
	_ej.statusStale = false
end

function _ej.http(_kK, _kL, _kM, _kN)
	if not _O.request then
		return nil, "Your executor has no request() function."
	end
	local _kO, _kP = pcall(_O.request, { Url = _kL, Method = _kK, Headers = _kM or {}, Body = _kN })
	if not _kO or type(_kP) ~= "table" then
		return nil, "Could not reach Spotify."
	end
	return tonumber(_kP.StatusCode) or 0, _kP.Body, _kP.Headers
end

function _ej.loadCreds()
	if not _O.ok or not _fe(_ej.FILE) then
		return
	end
	local _kQ, _kR = pcall(function()
		return _j:JSONDecode(_O.read(_ej.FILE))
	end)
	if _kQ and type(_kR) == "table" then
		for _kS in _ej.creds do
			if type(_kR[_kS]) == "string" then
				_ej.creds[_kS] = _kR[_kS]
			end
		end
	end
end

function _ej.saveCreds()
	if _O.ok then
		pcall(function()
			_O.write(_ej.FILE, _j:JSONEncode(_ej.creds))
		end)
	end
end

function _ej.connected()
	return _ej.creds.refreshToken ~= ""
end

function _ej.authUrl()
	return "https://accounts.spotify.com/authorize?response_type=code&show_dialog=true"
		.. "&client_id=" .. _gF(_ej.creds.clientId)
		.. "&scope=" .. _gF(_ej.SCOPES)
		.. "&redirect_uri=" .. _gF(_ej.REDIRECT)
end

function _ej.tokenRequest(_kT)
	local _kU = _ej.creds
	if _kU.clientId == "" or _kU.clientSecret == "" then
		return false, "Enter your Client ID and Client secret first."
	end
	local _kV, _kW = _ej.http("POST", "https://accounts.spotify.com/api/token", {
		["Content-Type"] = "application/x-www-form-urlencoded",
		["Authorization"] = "Basic " .. _kk(_kU.clientId .. ":" .. _kU.clientSecret),
	}, _kT)
	if not _kV then
		return false, tostring(_kW)
	end
	local _kX, _kY = pcall(_j.JSONDecode, _j, _kW or "")
	if _kV ~= 200 or not _kX or type(_kY) ~= "table" or type(_kY.access_token) ~= "string" then
		local _kZ = (_kX and type(_kY) == "table" and (_kY.error_description or _kY.error)) or ("HTTP " .. _kV)
		return false, tostring(_kZ)
	end
	_ej.accessToken = _kY.access_token
	_ej.tokenExpires = os.clock() + (tonumber(_kY.expires_in) or 3600) - 60
	if type(_kY.refresh_token) == "string" and _kY.refresh_token ~= "" then
		_kU.refreshToken = _kY.refresh_token
		_ej.saveCreds()
	end
	return true
end

function _ej.ensureToken()
	if _ej.accessToken and os.clock() < _ej.tokenExpires then
		return true
	end
	if not _ej.connected() then
		return false, "Not connected to Spotify."
	end
	
	if _ej.refreshing then
		local _la = os.clock()
		while _ej.refreshing and os.clock() - _la < 20 do
			task.wait(0.1)
		end
		if _ej.accessToken and os.clock() < _ej.tokenExpires then
			return true
		end
		return false, _ej.refreshError or "Could not refresh the Spotify login."
	end
	_ej.refreshing = true
	local _lb, _lc, _ld = pcall(_ej.tokenRequest, "grant_type=refresh_token&refresh_token=" .. _gF(_ej.creds.refreshToken))
	_ej.refreshing = false
	if _lb and _lc then
		_ej.refreshError = nil
		return true
	end
	_ej.refreshError = "Could not refresh the Spotify login (" .. tostring(if _lb then _ld else _lc)
		.. "). If this keeps happening, log in again in the Spotify tab."
	return false, _ej.refreshError
end


function _ej.connect(_le)
	_le = _bh(_le or "")
	local _lf = _le:match("[?&]error=([^&#%s]+)")
	if _lf then
		return false, "Spotify said: " .. _lf .. ". Try the login link again and press Agree."
	end
	local _lg = _le:match("[?&]code=([^&#%s]+)") or (_le:match("^[%w%-_]+$") and _le)
	if not _lg or #_lg < 20 then
		return false, "Paste the whole address from your browser. It contains ?code=…"
	end
	local _lh, _li = _ej.tokenRequest("grant_type=authorization_code&code=" .. _gF(_lg)
		.. "&redirect_uri=" .. _gF(_ej.REDIRECT))
	if not _lh then
		return false, "Could not connect: " .. tostring(_li) .. ". Codes only work once, so get a fresh one with the login link."
	end
	return true
end

function _ej.disconnect()
	_ej.creds.refreshToken = ""
	_ej.accessToken = nil
	_ej.tokenExpires = 0
	_ej.saveCreds()
	_ex("spotifyMode", false)
	_ej.setStatus("Disconnected. Your Client ID and secret are kept; log in again to reconnect.", nil)
end

function _ej.api(_lj, _lk, _ll)
	local _lm, _ln = _ej.ensureToken()
	if not _lm then
		return nil, _ln
	end
	local function _lo()
		
		local _lp = { ["Authorization"] = "Bearer " .. tostring(_ej.accessToken or "") }
		
		if _ll and _ll ~= "" then
			_lp["Content-Type"] = "application/json"
		end
		return _ej.http(_lj, "https://api.spotify.com/v1" .. _lk, _lp, _ll)
	end
	local _lq, _lr, _ls = _lo()
	if _lq == 401 then
		_ej.accessToken = nil
		_ej.tokenExpires = 0
		if _ej.ensureToken() then
			_lq, _lr, _ls = _lo()
		end
	end
	return _lq, _lr, _ls
end

function _ej.lyricsPath(_lt)
	if _O.folders then
		return _ej.LYRICS_DIR .. "/" .. _kF(_lt.trackId) .. ".lrc"
	end
	
	return "Lyrics3D_spotify_" .. _kF(_lt.trackId) .. ".lrc"
end

function _ej.saveLyrics(_lu, _lv)
	_lu.lyricsText = _lv
	_lu.parsed = _dV.parse(_lv)
	_ed.prewarm(_lu)
	_dW.forceJump = true
	if _O.ok then
		_kB(_ej.LYRICS_DIR)
		pcall(_O.write, _ej.lyricsPath(_lu), _lv)
	end
end

function _ej.loadLyrics(_lw)
	if _lw.lyricsLoaded then
		return
	end
	_lw.lyricsLoaded = true
	task.spawn(function()
		local _lx
		local _ly = _ej.lyricsPath(_lw)
		if _O.ok and _fe(_ly) then
			local _lz, _lA = pcall(_O.read, _ly)
			if _lz and type(_lA) == "string" and _lA ~= "" then
				_lx = _lA
			end
		end
		if _lx then
			_lw.lyricsText = _lx
			_lw.parsed = _dV.parse(_lx)
			_ed.prewarm(_lw)
			_dW.forceJump = true
		elseif _dO.autoLyrics then
			
			_ej.setStatus("Searching lyrics for " .. _lw.title .. "…", _cJ.sub)
			local _lB, _lC = pcall(_ei.findLine, _lw.title, _lw.mainArtist, _lw.durationS, _lw.album)
			if _lB and _lC then
				_ej.saveLyrics(_lw, _lC)
				_lx = _lC
			end
		end
		_lw.lyricsTried = true
		if _ej.song == _lw then
			_ej.songStatus(_lw)
			_ep("song", _lw)
		end
		
		
		if _lx and _dO.autoLyrics and _dO.wordSyncLyrics and not _lx:find("# Lyrics3D:", 1, true) and not _lw.wordTried then
			_lw.wordTried = true
			local _lD, _lE = pcall(_ej.upgradeWords, _lw, _lx)
			if _lD and _lE and _ej.song == _lw then
				_ej.songStatus(_lw)
				_ep("song", _lw)
			end
		end
	end)
end

local function _lF(_lG, _lH)
	_lG.lyricsText = _lH
	if _O.ok then
		_kB(_ej.LYRICS_DIR)
		pcall(_O.write, _ej.lyricsPath(_lG), _lH)
	end
end


function _ej.upgradeWords(_lI, _lJ)
	local _lK = _lJ:find("<%s*%d+:%d") ~= nil
	local _lL = (not _lK) and _lJ or nil
	if _lK then
		
		local _lM, _lN = pcall(_ei.findLine, _lI.title, _lI.mainArtist, _lI.durationS, _lI.album)
		_lL = _lM and _lN or nil
	end
	local _lO, _lP = pcall(_ei.findWordSynced, _lI.title, _lI.mainArtist, _lI.durationS)
	_lP = _lO and _lP or nil
	if _lP and _lL then
		local _lQ = _ei.align(_lP, _lL)
		if _lQ then
			_ej.saveLyrics(_lI, _lQ)
			return true
		end
	end
	if _lK and _lL then
		
		_ej.saveLyrics(_lI, "# Lyrics3D: word timing didn't match this release, using line timing\n" .. _lL)
		return true
	end
	
	_lF(_lI, (_lK and "# Lyrics3D: word timing (could not be checked)\n" or "# Lyrics3D: no word timing found\n") .. _lJ)
	return false
end


function _ej.prefetchNext()
	local _lR, _lS = _ej.api("GET", "/me/player/queue")
	if _lR ~= 200 or type(_lS) ~= "string" then
		return
	end
	local _lT, _lU = pcall(_j.JSONDecode, _j, _lS)
	local _lV = _lT and type(_lU) == "table" and type(_lU.queue) == "table" and _lU.queue[1]
	_ej.queue = _lT and type(_lU) == "table" and type(_lU.queue) == "table" and _lU.queue or {}
	_ep("spotifyQueue")
	if type(_lV) == "table" and _lV.type ~= "episode" then
		local _lW = _ej.songFor(_lV)
		_ej.loadLyrics(_lW)
		_ej.loadArt(_lW)
	end
end


function _ej.loadArt(_lX)
	if _lX.artTried or not _lX.artUrl or not _O.localAudio then
		return
	end
	_lX.artTried = true
	task.spawn(function()
		local _lY, _lZ = _ej.http("GET", _lX.artUrl)
		if _lY == 200 and type(_lZ) == "string" and #_lZ > 100 then
			_kB(_ej.CACHE_DIR)
			local _ma = _ej.CACHE_DIR .. "/" .. _kF(_lX.trackId) .. ".jpg"
			if pcall(_O.write, _ma, _lZ) then
				_lX.cover = _ma
				if _ej.song == _lX then
					_ep("song", _lX)
				end
			end
		end
	end)
end

function _ej.songFor(_mb)
	local _mc = tostring(_mb.id or _mb.uri or _mb.name or "unknown")
	local _md = _ej.songs[_mc]
	if _md then
		return _md
	end
	_ej.uidCounter += 1
	local _me, _mf = {}, {}
	if type(_mb.artists) == "table" then
		for _mg, _mh in _mb.artists do
			if type(_mh) == "table" and type(_mh.name) == "string" then
				table.insert(_me, _mh.name)
				if type(_mh.id) == "string" then
					table.insert(_mf, _mh.id)
				end
			end
		end
	end
	_md = {
		uid = -_ej.uidCounter, spotify = true, trackId = _mc,
		title = tostring(_mb.name or "Unknown"), artist = table.concat(_me, ", "), mainArtist = _me[1] or "",
		assetId = 0, art = 0, group = "Spotify", durationS = (tonumber(_mb.duration_ms) or 0) / 1000,
		lyricsText = "", parsed = _dV.parse(""),
		album = type(_mb.album) == "table" and type(_mb.album.name) == "string" and _mb.album.name or "",
		artistIds = _mf,
	}
	local _mi = type(_mb.album) == "table" and _mb.album.images
	if type(_mi) == "table" and #_mi > 0 then
		local _mj = _mi[math.min(2, #_mi)]
		_md.artUrl = type(_mj) == "table" and _mj.url or nil
	end
	_ej.songs[_mc] = _md
	_ej.byUid[_md.uid] = _md
	return _md
end



_ej.genreCache = {}
function _ej.loadGenres(_mk)
	if _mk.genresTried or not _dO.genreVibe or not _mk.artistIds or #_mk.artistIds == 0 then
		return
	end
	_mk.genresTried = true
	task.spawn(function()
		local _ml = {}
		for _mm, _mn in _mk.artistIds do
			if _mm <= 5 and _ej.genreCache[_mn] == nil then
				table.insert(_ml, _mn)
			end
		end
		if #_ml > 0 then
			local _mo, _mp = _ej.api("GET", "/artists?ids=" .. table.concat(_ml, ","))
			local _mq, _mr = pcall(_j.JSONDecode, _j, _mo == 200 and _mp or "")
			if _mq and type(_mr) == "table" and type(_mr.artists) == "table" then
				for _ms, _mt in _mr.artists do
					if type(_mt) == "table" and type(_mt.id) == "string" then
						_ej.genreCache[_mt.id] = type(_mt.genres) == "table" and _mt.genres or {}
					end
				end
			end
		end
		local _mu = {}
		for _mv, _mw in _mk.artistIds do
			for _mx, _my in _ej.genreCache[_mw] or {} do
				if type(_my) == "string" and not table.find(_mu, _my) then
					table.insert(_mu, _my)
				end
			end
		end
		if #_mu == 0 then
			
			local _mz = _ei.genreOf(_mk.title, _mk.mainArtist or _mk.artist)
			if _mz then
				_mu = { _mz }
			end
		end
		_mk.genres = _mu
		_mk._vibe = nil
	end)
end



do
	local _mA, _mB = nil, false
	function _ej.setVolume(_mC)
		_mA = math.clamp(math.floor(_mC * 100 + 0.5), 0, 100)
		if _mB then
			return
		end
		_mB = true
		task.spawn(function()
			while _mA do
				local _mD = _mA
				_mA = nil
				
				local _mE = _ej.api("PUT", "/me/player/volume?volume_percent=" .. _mD, "")
				if _mE == 403 or _mE == 404 then
					_ej.setStatus("This Spotify device doesn't allow its volume to be changed from here.", _cJ.warn)
				end
				task.wait(0.25)
			end
			_mB = false
		end)
	end
end

function _ej.time()
	local _mF = _ej.song
	if not _mF then
		return 0
	end
	local _mG = _ej.progress + (_ej.isPlaying and (os.clock() - _ej.progressAt) or 0)
	if _mF.durationS > 0 then
		_mG = math.min(_mG, _mF.durationS)
	end
	return _mG
end

function _ej.syncPlayer()
	if not _ej.active then
		return
	end
	local _mH = _ej.song ~= nil
	if _dT.playing ~= _ej.isPlaying or _dT.started ~= _mH then
		_dT.playing, _dT.started = _ej.isPlaying, _mH
		_ep("playstate")
	end
end



_ej.stats = { rtt = {}, err = {} }
local function _mI(_mJ, _mK)
	table.insert(_mJ, math.floor(_mK * 1000 + 0.5) / 1000)
	if #_mJ > 30 then
		table.remove(_mJ, 1)
	end
end






function _ej.clockSample(_mL, _mM, _mN, _mO)
	local _mP = _mM - _mO / 2 
	
	local _mQ, _mR = (_mN - _mO) - _mP, _mN - _mP
	local _mS = _ej.clockWin
	if _mS and _mS.song == _mL then
		
		local _mT = (_mN - _mS.at) * 0.002
		local _mU, _mV = math.max(_mS.lo - _mT, _mQ), math.min(_mS.hi + _mT, _mR)
		if _mU <= _mV then
			_mS.lo, _mS.hi = _mU, _mV
		elseif _mU - _mV < 0.35 then
			
			local _mW = (_mU + _mV) / 2
			_mS.lo, _mS.hi = _mW - 0.02, _mW + 0.02
		else
			_mS = nil 
		end
	else
		_mS = nil
	end
	if not _mS then
		_mS = { song = _mL, lo = _mQ, hi = _mR, n = 0 }
	end
	_mS.at = _mN
	_mS.n += 1
	_ej.clockWin = _mS
	local _mX = (_mS.lo + _mS.hi) / 2
	_ej.progress, _ej.progressAt = _mN - _mX, _mN
end

function _ej.apply(_mY, _mZ, _na, _nb, _nc)
	if not _mY then
		_ej.isPlaying = false
		_ej.syncPlayer()
		return
	end
	local _nd = _ej.songFor(_mY)
	if _ej.song ~= _nd then
		_ej.song = _nd
		_ej.progress, _ej.progressAt, _ej.isPlaying = _mZ, _nb, _na
		_ej.holdUntil = 0
		_ej.clockWin = nil
		if _na and _nc and _dO.spotifyClock == "Precise" then
			_ej.clockSample(_nd, _mZ, _nb, _nc)
		end
		_dW.forceJump = true
		_ej.loadLyrics(_nd)
		_ej.loadArt(_nd)
		_ej.loadGenres(_nd)
		_ep("song", _nd)
	elseif os.clock() >= _ej.holdUntil then
		
		
		local _ne = _mZ - _ej.time()
		_mI(_ej.stats.err, _ne)
		if _na ~= _ej.isPlaying or not _na or math.abs(_ne) > 1.5 then
			
			_ej.progress, _ej.progressAt = _mZ, _nb
			_ej.clockWin = nil
			if _na and _nc and _dO.spotifyClock == "Precise" then
				_ej.clockSample(_ej.song, _mZ, _nb, _nc)
			end
		elseif _dO.spotifyClock == "Precise" and _nc then
			_ej.clockSample(_ej.song, _mZ, _nb, _nc)
		else
			
			
			
			local _nf = _nc and _ej.minRtt and _nc <= _ej.minRtt * 1.5 + 0.04
			local _ng = _nf and 0.6 or 0.2
			_ej.progress, _ej.progressAt = _ej.time() + _ne * _ng, os.clock()
		end
		_ej.isPlaying = _na
	end
	_ej.syncPlayer()
end


function _ej.poll()
	local _nh = os.clock()
	local _ni, _nj, _nk = _ej.api("GET", "/me/player/currently-playing")
	local _nl = os.clock()
	if _ni == nil then
		_ej.setStatus(tostring(_nj or "Spotify is not reachable."), _cJ.danger)
		return 10
	end
	if _ni == 429 then
		local _nm = tonumber(_kw(_nk, "retry-after")) or 15
		_ej.setStatus(("Spotify asked us to slow down. Trying again in %ds."):format(_nm), _cJ.warn)
		return math.max(5, _nm)
	end
	if _ni == 401 or _ni == 403 then
		_ej.setStatus("Spotify refused access (" .. _ni .. "). You need Premium, and your account may need adding under User Management in the developer dashboard. Then reconnect.", _cJ.danger)
		return 20
	end
	if _ni == 204 or (_ni == 200 and (_nj == nil or _nj == "")) then
		_ej.apply(nil)
		_ej.setStatus("Connected. Nothing is playing in Spotify right now.", _cJ.sub)
		return 6
	end
	if _ni ~= 200 then
		_ej.setStatus("Spotify error " .. _ni .. ". Retrying…", _cJ.warn)
		return 10
	end
	local _nn, _no = pcall(_j.JSONDecode, _j, _nj)
	if not _nn or type(_no) ~= "table" then
		return 6
	end
	if type(_no.item) ~= "table" then
		_ej.apply(nil)
		_ej.setStatus("Connected. Spotify is playing something without track info (an ad or a podcast).", _cJ.sub)
		return 6
	end
	local _np = _ej.song
	local _nq = _nl - _nh
	_mI(_ej.stats.rtt, _nq)
	
	_ej.minRtt = if _ej.minRtt then math.min(_nq, _ej.minRtt + 0.01) else _nq
	local _nr = (tonumber(_no.progress_ms) or 0) / 1000 + _nq / 2
	_ej.apply(_no.item, _nr, _no.is_playing == true, _nl, _nq)
	
	local _ns = _ej.song
	if _ns and _ns.lyricsTried and (_ns ~= _np or _ej.statusStale) then
		_ej.songStatus(_ns)
	end
	if _ns and _ns ~= _np then
		task.spawn(pcall, _ej.prefetchNext)
	end
	
	
	
	local _nt = _ej.clockWin
	if _no.is_playing and _dO.spotifyClock == "Precise" and _nt and _nt.n < 8 then
		return 0.5
	end
	return _no.is_playing and 1 or 3
end

function _ej.control(_nu, _nv)
	if not _ej.active then
		return
	end
	if _nu == "play" or _nu == "pause" then
		_ej.progress, _ej.progressAt = _ej.time(), os.clock()
		_ej.isPlaying = _nu == "play"
		_ej.clockWin = nil
		_ej.syncPlayer()
	elseif _nu == "seek" then
		_ej.progress, _ej.progressAt = _nv, os.clock()
		_ej.clockWin = nil
		_dW.forceJump = true
	end
	_ej.holdUntil = os.clock() + 2
	local _nw
	if _nu == "seek" then
		_ej.seekToken += 1
		_nw = _ej.seekToken
	end
	task.spawn(function()
		local _nx, _ny = "PUT", nil
		if _nu == "play" then
			_ny = "/me/player/play"
		elseif _nu == "pause" then
			_ny = "/me/player/pause"
		elseif _nu == "next" then
			_nx, _ny = "POST", "/me/player/next"
		elseif _nu == "previous" then
			_nx, _ny = "POST", "/me/player/previous"
		elseif _nu == "seek" then
			
			
			task.wait(0.3)
			if _nw ~= _ej.seekToken or not _ej.active then
				return
			end
			_ny = "/me/player/seek?position_ms=" .. math.floor(math.max(0, _nv) * 1000)
		end
		if not _ny then
			return
		end
		_ej.holdUntil = os.clock() + 2
		local _nz, _nA = _ej.api(_nx, _ny, "")
		if _nz == nil then
			_ej.setStatus(tostring(_nA or "Spotify is not reachable."), _cJ.danger)
		elseif _nz == 404 then
			_ej.setStatus("No active Spotify device. Start playing something in the Spotify app first.", _cJ.warn)
		elseif _nz == 403 then
			_ej.setStatus("Spotify didn't allow that control. It needs Premium.", _cJ.warn)
		end
		if _nz ~= 200 and _nz ~= 202 and _nz ~= 204 then
			
			_ej.holdUntil = 0
		end
		_ej.nextPoll = os.clock() + 0.7
	end)
end

local function _nB(_nC)
	local _nD = {}
	for _nE, _nF in (type(_nC.artists) == "table" and _nC.artists or {}) do
		if type(_nF) == "table" and type(_nF.name) == "string" then
			table.insert(_nD, _nF.name)
		end
	end
	local _nG = type(_nC.album) == "table" and type(_nC.album.images) == "table" and _nC.album.images
	return {
		uri = _nC.uri, id = _nC.id, title = tostring(_nC.name or "?"), artist = table.concat(_nD, ", "),
		durationS = (tonumber(_nC.duration_ms) or 0) / 1000,
		artUrl = _nG and (_nG[#_nG] or _nG[1]) and (_nG[#_nG] or _nG[1]).url or nil,
	}
end
_ej.trackInfo = _nB

local function _nH(_nI)
	if _nI == nil then
		return "Spotify is not reachable."
	elseif _nI == 404 then
		return "No active Spotify device. Start playing something in the Spotify app first."
	elseif _nI == 403 then
		return "Spotify refused. Needs Premium (and for Like: log in again with Copy login link)."
	elseif _nI == 401 then
		return "Spotify login expired. Log in again in the Spotify tab."
	end
	return "Spotify answered " .. tostring(_nI) .. "."
end


function _ej.search(_nJ)
	_nJ = _bh(_nJ or "")
	if _nJ == "" then
		return {}
	end
	local _nK, _nL = _ej.api("GET", "/search?type=track&limit=8&q=" .. _gF(_nJ))
	if _nK ~= 200 then
		return nil, _nH(_nK)
	end
	local _nM, _nN = pcall(_j.JSONDecode, _j, _nL)
	local _nO = _nM and type(_nN) == "table" and type(_nN.tracks) == "table" and _nN.tracks.items
	local _nP = {}
	for _nQ, _nR in (type(_nO) == "table" and _nO or {}) do
		if type(_nR) == "table" and _nR.uri then
			table.insert(_nP, _nB(_nR))
		end
	end
	return _nP
end

function _ej.playUri(_nS)
	local _nT = _ej.api("PUT", "/me/player/play", _j:JSONEncode({ uris = { _nS } }))
	_ej.nextPoll = os.clock() + 0.8
	if _nT == 200 or _nT == 202 or _nT == 204 then
		return true
	end
	return false, _nH(_nT)
end

function _ej.queueUri(_nU)
	local _nV = _ej.api("POST", "/me/player/queue?uri=" .. _gF(_nU), "")
	if _nV == 200 or _nV == 202 or _nV == 204 then
		task.delay(0.6, function()
			pcall(_ej.prefetchNext)
		end)
		return true
	end
	return false, _nH(_nV)
end


function _ej.isLiked(_nW)
	local _nX, _nY = _ej.api("GET", "/me/tracks/contains?ids=" .. _gF(_nW))
	if _nX ~= 200 then
		return nil, _nH(_nX)
	end
	local _nZ, _oa = pcall(_j.JSONDecode, _j, _nY)
	return _nZ and type(_oa) == "table" and _oa[1] == true
end

function _ej.setLiked(_ob, _oc)
	local _od = _ej.api(_oc and "PUT" or "DELETE", "/me/tracks?ids=" .. _gF(_ob), "")
	if _od == 200 or _od == 201 or _od == 204 then
		return true
	end
	return false, _nH(_od)
end

function _ej.setActive(_oe)
	
	_oe = (_oe and _ej.connected() and _ej.available) == true
	if _oe == _ej.active then
		return
	end
	_ej.active = _oe
	_dW.forceJump = true
	if _oe then
		_dT.token += 1
		_eB:Stop()
		_dT.preview = false
		_dT.playing, _dT.started = false, false
		
		_ej.isPlaying = false
		_ej.holdUntil = 0
		_ej.nextPoll = 0
		_ej.setStatus("Connecting to Spotify…", _cJ.sub)
		_ep("song", _ej.song)
		_ep("playstate")
	else
		_dT.playing, _dT.started = false, false
		local _of = _dR.currentUid and _dR.byUid[_dR.currentUid]
		if _of and not _ej.suppressReload then
			_dT.load(_of, false)
		else
			_ep("song", _of)
			_ep("playstate")
		end
		_ej.setStatus(_ej.connected() and "Connected. Spotify lyrics mode is off." or _ej.status, nil)
	end
end

_ej.loadCreds()
if _ej.connected() then
	_ej.status = "Connected. Turn on Spotify lyrics mode to use it."
end

task.spawn(function()
	while _x.alive do
		if _ej.active and os.clock() >= _ej.nextPoll then
			local _og, _oh = pcall(_ej.poll)
			_oh = (_og and tonumber(_oh)) or 10
			_ej.nextPoll = os.clock() + _oh
			
			local _oi = _ej.song
			if _ej.isPlaying and _oi and _oi.durationS > 0 then
				local _oj = _oi.durationS - _ej.time()
				if _oj > 0 and _oj < _oh then
					_ej.nextPoll = os.clock() + _oj + 0.5
				end
			end
		end
		task.wait(0.25)
	end
end)
end




_dT.preview = false
_dT.previewTime = 0
_dT.playing = false
_dT.started = false
_dT.loaded = false
_dT.token = 0

function _dT.song()
	if _ej.active then
		return _ej.song
	end
	return _dR.currentUid and _dR.byUid[_dR.currentUid] or nil
end

local function _ok(_ol)
	local _om = _ol.parsed.lines
	local _on = _om[#_om]
	return _on and (_on.e + 2) or 20
end

function _dT.time()
	if _ej.active then
		return _ej.time()
	end
	if _dT.preview then
		return _dT.previewTime
	end
	return _eB.TimePosition
end

function _dT.duration()
	if _ej.active then
		return _ej.song and _ej.song.durationS or 0
	end
	local _oo = _dT.song()
	if not _oo then
		return 0
	end
	if _dT.preview then
		return _ok(_oo)
	end
	return _eB.TimeLength
end

function _dT.load(_op, _oq)
	if _ej.active then
		
		
		_ej.suppressReload = true
		_ex("spotifyMode", false)
		if _ej.active then
			
			_ej.setActive(false)
		end
		_ej.suppressReload = false
	end
	_dT.token += 1
	local _or = _dT.token
	_eB:Stop()
	_dT.playing, _dT.started, _dT.previewTime = false, false, 0
	_dR.currentUid = _op.uid
	_dW.forceJump = true
	_ed.prewarm(_op)
	local _os = _op.key or (_op.assetId > 0 and tostring(_op.assetId) or "")
	if _os ~= "" and _dO.lastSong ~= _os then
		_dO.lastSong = _os
		_eb.schedule()
	end
	local _ot
	if _op.path then
		_ot = _eh.asset(_op.path)
		if not _ot then
			_dT.preview, _dT.loaded = false, false
			_eB.SoundId = ""
			_eu("Could not open " .. _op.key .. ". Is the file still there?", _cJ.danger)
			_ep("song", _op)
			_ep("playstate")
			return
		end
	elseif _op.assetId > 0 then
		_ot = "rbxassetid://" .. _op.assetId
	end
	if not _ot then
		_dT.preview = true
		_dT.loaded = true
		_eB.SoundId = ""
		_eu("Lyrics preview: no audio (ID 0). A silent clock drives the lyrics.", _cJ.warn)
	else
		_dT.preview = false
		_dT.loaded = false
		_eB.SoundId = _ot
		_eB.TimePosition = 0
		_eu(_op.path and "Loading file…" or "Loading audio…", _cJ.sub)
		_ec.preload(_eB)
		_ec.fetchInfo(_op)
		task.spawn(function()
			local _ou = os.clock()
			while _or == _dT.token and not _eB.IsLoaded and os.clock() - _ou < 15 do
				task.wait(0.1)
			end
			if _or ~= _dT.token then
				return
			end
			if _eB.IsLoaded and _eB.TimeLength > 0 then
				_dT.loaded = true
				_eu((_op.path and "Playing from your folder · " or "Audio loaded · ") .. _bm(_eB.TimeLength), _cJ.good)
				if #_op.parsed.lines == 0 and _dO.autoLyrics and not _op.lyricsTried and _ei.available then
					_eu("Searching lyrics for " .. _op.title .. "…", _cJ.sub)
					local _ov = _ei.fetch(_op, _eB.TimeLength)
					if _or == _dT.token then
						if _ov then
							_eu("Lyrics found online and saved next to the song.", _cJ.good)
						else
							_eu("No lyrics found online. Add them in the Editor tab (or a .lrc file).", _cJ.warn)
						end
					end
				end
			elseif _op.path then
				_eu("This file did not load. Try converting it to .mp3 or .ogg.", _cJ.danger)
			else
				_eu("Audio failed to load. It may be private or not allowed in this experience.", _cJ.danger)
			end
			_ep("playstate")
		end)
		
		task.spawn(function()
			local _ow = _dU.order()
			for _ox, _oy in _ow do
				if _oy.uid == _op.uid then
					local _oz = _ow[_ox % #_ow + 1]
					if _oz and _oz.path then
						_eh.asset(_oz.path)
					end
					break
				end
			end
		end)
	end
	_ep("song", _op)
	_ep("playstate")
	if _oq then
		_dT.play()
	end
end

function _dT.play()
	if _ej.active then
		_ej.control("play")
		return
	end
	local _oA = _dT.song()
	if not _oA then
		local _oB = _dU.order()[1]
		if _oB then
			_dT.load(_oB, true)
		end
		return
	end
	if _dT.preview then
		if _dT.previewTime >= _ok(_oA) then
			_dT.previewTime = 0
			_dW.forceJump = true
		end
	elseif _dT.started then
		_eB:Resume()
	else
		_eB:Play()
	end
	_dT.playing, _dT.started = true, true
	_ep("playstate")
end

function _dT.pause()
	if _ej.active then
		_ej.control("pause")
		return
	end
	if not _dT.playing then
		return
	end
	if not _dT.preview then
		_eB:Pause()
	end
	_dT.playing = false
	_ep("playstate")
end

function _dT.toggle()
	if _dT.playing then
		_dT.pause()
	else
		_dT.play()
	end
end

function _dT.stop()
	if _ej.active then
		_ej.control("pause")
		return
	end
	_eB:Stop()
	_eB.TimePosition = 0
	_dT.previewTime = 0
	_dT.playing, _dT.started = false, false
	_ep("playstate")
end

function _dT.seek(_oC)
	local _oD = _dT.duration()
	if _ej.active then
		if _oD > 0 then
			_ej.control("seek", math.clamp(_oC, 0, math.max(0, _oD - 0.5)))
		end
		return
	end
	if _oD <= 0 then
		return
	end
	_oC = math.clamp(_oC, 0, math.max(0, _oD - 0.05))
	if _dT.preview then
		_dT.previewTime = _oC
	else
		_eB.TimePosition = _oC
	end
	_dW.forceJump = true
end

function _dT.onEnded()
	_dT.playing, _dT.started = false, false
	if _dO.repeatMode == "One" then
		_dT.previewTime = 0
		_eB.TimePosition = 0
		_dW.forceJump = true
		_dT.play()
		return
	end
	if not _dU.step(1, true) then
		_dT.stop()
	end
end

function _dT.step(_oE)
	if _dT.preview and _dT.playing then
		local _oF = _dT.song()
		_dT.previewTime += _oE
		if _oF and _dT.previewTime >= _ok(_oF) then
			_dT.onEnded()
		end
	end
end

_E(_eB.Ended, function()
	if not _dT.preview then
		_dT.onEnded()
	end
end)




function _dU.reshuffle()
	local _oG = {}
	for _oH, _oI in _dR.songs do
		table.insert(_oG, _oI.uid)
	end
	for _oJ = #_oG, 2, -1 do
		local _oK = math.random(1, _oJ)
		_oG[_oJ], _oG[_oK] = _oG[_oK], _oG[_oJ]
	end
	_dR.shuffleOrder = _oG
end

function _dU.order()
	if not _dO.shuffle then
		return _dR.songs
	end
	local _oL = {}
	for _oM, _oN in _dR.shuffleOrder do
		local _oO = _dR.byUid[_oN]
		if _oO then
			table.insert(_oL, _oO)
		end
	end
	return _oL
end

function _dU.add(_oP)
	local _oQ = {
		uid = _dR.nextUid,
		assetId = math.max(0, math.floor(tonumber(_oP.assetId) or 0)),
		title = type(_oP.title) == "string" and _bh(_oP.title) or "",
		artist = type(_oP.artist) == "string" and _bh(_oP.artist) or "",
		art = math.max(0, math.floor(tonumber(_oP.art) or 0)),
		lyricsText = type(_oP.lyricsText) == "string" and _oP.lyricsText or "",
		path = _oP.path,
		key = _oP.key or (_oP.path and _eT(_oP.path)) or nil,
		group = _oP.group or "Roblox audio",
		cover = _oP.cover,
	}
	_dR.nextUid += 1
	_oQ.parsed = _dV.parse(_oQ.lyricsText)
	if _oQ.path then
		_dR.byPath[_oQ.key] = _oQ
		if _oQ.title == "" then
			_oQ.title = _oQ.key:match("([^/]+)%.%w+$") or _oQ.key
		end
	end
	if _oQ.title == "" then
		_oQ.autoTitle = true
		_oQ.title = _oQ.parsed.meta.title or (_oQ.assetId > 0 and ("Audio " .. _oQ.assetId) or "Untitled preview")
		if _oQ.parsed.meta.title then
			_oQ.autoTitle = false
		end
	end
	if _oQ.artist == "" and _oQ.parsed.meta.artist then
		_oQ.artist = _oQ.parsed.meta.artist
	end
	table.insert(_dR.songs, _oQ)
	_dR.byUid[_oQ.uid] = _oQ
	
	
	table.insert(_dR.shuffleOrder, math.random(1, #_dR.shuffleOrder + 1), _oQ.uid)
	if _oQ.autoTitle or _oQ.artist == "" then
		_ec.fetchInfo(_oQ)
	end
	_ep("playlist")
	_eb.schedule()
	return _oQ
end

function _dU.remove(_oR)
	local _oS = _dR.byUid[_oR]
	if not _oS then
		return
	end
	if _dR.currentUid == _oR then
		_dR.currentUid = nil
		
		if not _ej.active then
			_dT.token += 1
			_dT.stop()
			_dT.preview = false
			_eB.SoundId = ""
			_dW.forceJump = true
			_eu("Idle")
			_ep("song", nil)
		end
	end
	_dR.byUid[_oR] = nil
	if _oS.key and _dR.byPath[_oS.key] == _oS then
		_dR.byPath[_oS.key] = nil
	end
	for _oT, _oU in _dR.songs do
		if _oU.uid == _oR then
			table.remove(_dR.songs, _oT)
			break
		end
	end
	if _dR.editorUid == _oR then
		_dR.editorUid = nil
	end
	local _oV = table.find(_dR.shuffleOrder, _oR)
	if _oV then
		table.remove(_dR.shuffleOrder, _oV)
	end
	_ep("playlist")
	_eb.schedule()
end

function _dU.step(_oW, _oX)
	local _oY = _dU.order()
	if #_oY == 0 then
		return false
	end
	local _oZ = _dT.song()
	local _pa = 0
	for _pb, _pc in _oY do
		if _oZ and _pc.uid == _oZ.uid then
			_pa = _pb
			break
		end
	end
	local _pd = _pa + _oW
	if _pd > #_oY then
		if _oX and _dO.repeatMode == "Off" then
			return false
		end
		_pd = 1
	elseif _pd < 1 then
		_pd = #_oY
	end
	_dT.load(_oY[_pd], true)
	return true
end

function _dU.next()
	if _ej.active then
		_ej.control("next")
		return
	end
	_dU.step(1, false)
end

function _dU.prev()
	if _ej.active then
		_ej.control("previous")
		return
	end
	if _dT.time() > 3 then
		_dT.seek(0)
	else
		_dU.step(-1, false)
	end
end

function _dU.search(_pe)
	_pe = _bh(_pe or ""):lower()
	if _pe == "" then
		return _dR.songs
	end
	local _pf = {}
	for _pg, _ph in _dR.songs do
		if _ph.title:lower():find(_pe, 1, true) or _ph.artist:lower():find(_pe, 1, true) or tostring(_ph.assetId):find(_pe, 1, true)
			or _ph.group:lower():find(_pe, 1, true) then
			table.insert(_pf, _ph)
		end
	end
	return _pf
end

function _dU.setLyrics(_pi, _pj)
	if _pi.spotify then
		_ej.saveLyrics(_pi, _pj)
		if _ej.song == _pi then
			_ep("song", _pi)
		end
		return _pi.parsed
	end
	_pi.lyricsText = _pj
	_pi.parsed = _dV.parse(_pj)
	if _pi.path then
		_eh.writeLyrics(_pi, _pj)
	end
	if _pi.autoTitle and _pi.parsed.meta.title then
		_pi.title = _pi.parsed.meta.title
		_pi.autoTitle = false
	end
	if _pi.artist == "" and _pi.parsed.meta.artist then
		_pi.artist = _pi.parsed.meta.artist
	end
	_ed.prewarm(_pi)
	if _pi.uid == _dR.currentUid then
		_dW.forceJump = true
		_ep("song", _pi)
	end
	_ep("playlist")
	_eb.schedule()
	return _pi.parsed
end




do
local function _pk(_pl)
	_pl = _bh(_pl)
	local _pm, _pn, _po = _pl:match("^(%d+):(%d+):(%d+%.?%d*)$")
	if not _pm then
		_pn, _po = _pl:match("^(%d+):(%d+%.?%d*)$")
	end
	if not _pn then
		return nil, ('invalid timestamp "%s" (use mm:ss.xx)'):format(_pl)
	end
	local _pp, _pq = tonumber(_po), tonumber(_pn)
	if not _pp or not _pq then
		return nil, ('invalid timestamp "%s"'):format(_pl)
	end
	if _pp >= 60 then
		return nil, ('seconds must be below 60 in "%s"'):format(_pl)
	end
	if _pm and _pq >= 60 then
		return nil, ('minutes must be below 60 in "%s"'):format(_pl)
	end
	return (tonumber(_pm) or 0) * 3600 + _pq * 60 + _pp
end


_dV.DUET_COLORS = { _bF(120, 200, 255), _bF(255, 130, 200), _bF(255, 214, 110), _bF(140, 255, 170) }
function _dV.parse(_pr)
	local _ps = { lines = {}, errors = {}, meta = {} }
	local _pt = {}
	local _pu = 0
	local _pv = 0
	_pr = (_pr or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
	_pr = _bJ.restore(_pr)

	for _pw in (_pr .. "\n"):gmatch("([^\n]*)\n") do
		_pv += 1
		local _px = _bh(_pw)
		if _px == "" or _px:sub(1, 1) == "#" or _px:sub(1, 2) == "//" then
			continue
		end

		local _py, _pz = _px:match("^%[(%a+)%s*:(.*)%]$")
		if _py then
			_py = _py:lower()
			_pz = _bh(_pz)
			if _py == "ti" then
				_ps.meta.title = _pz
			elseif _py == "ar" then
				_ps.meta.artist = _pz
			elseif _py == "al" then
				_ps.meta.album = _pz
			elseif _py == "offset" then
				local _pA = tonumber(_pz)
				if _pA then
					_pu = _pA / 1000
				else
					table.insert(_ps.errors, ("Line %d: [offset:] needs a number of milliseconds"):format(_pv))
				end
			end
			continue
		end

		local _pB, _pC, _pD = {}, _px, nil
		while true do
			local _pE, _pF = _pC:match("^%[([^%]]*)%]%s*(.*)$")
			if not _pE then
				break
			end
			local _pG, _pH = _pE:match("^([^%-]+)%-(.+)$")
			local _pI, _pJ, _pK
			if _pG then
				_pI, _pK = _pk(_pG)
				if _pI then
					_pJ, _pK = _pk(_pH)
				end
				if _pI and _pJ and _pJ <= _pI then
					_pK = "end time must be after start time"
				end
			else
				_pI, _pK = _pk(_pE)
			end
			if _pK then
				_pD = _pK
				break
			end
			table.insert(_pB, { s = _pI, e = _pJ })
			_pC = _pF
		end
		if _pD then
			table.insert(_ps.errors, ("Line %d: %s"):format(_pv, _pD))
			continue
		end
		if #_pB == 0 then
			table.insert(_ps.errors, ("Line %d: missing [mm:ss.xx] timestamp"):format(_pv))
			continue
		end

		local _pL
		local _pM, _pN = _pC:match("^(.-)%s*{%s*([%a ]+)%s*}%s*$")
		if _pM then
			local _pO = _dF[(_pN:lower():gsub("%s", ""))]
			if _pO then
				_pL = _pO
			else
				table.insert(_ps.errors, ("Line %d: unknown style {%s} ignored"):format(_pv, _pN))
			end
			_pC = _pM
		end

		local _pP, _pQ = {}, false
		if _pC:find("<%s*%d+:%d") then
			_pQ = true
			local _pR = {}
			local _pS = _pC:match("^([^<]*)")
			if _pS and _bh(_pS) ~= "" then
				table.insert(_pR, { t = nil, words = _bB(_pS) })
			end
			for _pT, _pU in _pC:gmatch("<([^>]*)>([^<]*)") do
				local _pV, _pW = _pk(_pT)
				if not _pV then
					_pD = _pW
					break
				end
				table.insert(_pR, { t = _pV, words = _bB(_pU) })
			end
			if _pD then
				table.insert(_ps.errors, ("Line %d: word stamp %s"):format(_pv, _pD))
				continue
			end
			for _pX, _pY in _pR do
				local _pZ
				for _qa = _pX + 1, #_pR do
					if _pR[_qa].t then
						_pZ = _pR[_qa].t
						break
					end
				end
				for _qb, _qc in _pY.words do
					_qc.ct, _qc.cn, _qc.ci, _qc.cc = _pY.t, _pZ, _qb, #_pY.words
					table.insert(_pP, _qc)
				end
			end
		else
			_pP = _bB(_pC)
		end

		local _qd = {}
		for _qe, _qf in _pP do
			table.insert(_qd, _qf.text)
		end
		local _qg = table.concat(_qd, " ")
		local _qh = _pB[1].s
		for _qi, _qj in _pB do
			local _qk = _qj.s - _qh
			local _ql = {}
			for _qm, _qn in _pP do
				_ql[_qm] = { text = _qn.text, ct = _qn.ct and (_qn.ct + _qk), cn = _qn.cn and (_qn.cn + _qk), ci = _qn.ci, cc = _qn.cc }
			end
			table.insert(_pt, { s = _qj.s, e = _qj.e, text = _qg, words = _ql, style = _pL, stamped = _pQ, order = #_pt + 1 })
		end
	end

	for _qo, _qp in _pt do
		_qp.s = math.max(0, _qp.s - _pu)
		if _qp.e then
			_qp.e = math.max(_qp.s + 0.05, _qp.e - _pu)
		end
		for _qq, _qr in _qp.words do
			if _qr.ct then
				_qr.ct -= _pu
			end
			if _qr.cn then
				_qr.cn -= _pu
			end
		end
	end
	table.sort(_pt, function(_qs, _qt)
		if _qs.s == _qt.s then
			return _qs.order < _qt.order
		end
		return _qs.s < _qt.s
	end)
	for _qu, _qv in _pt do
		local _qw = _pt[_qu + 1]
		if not _qv.e then
			_qv.e = _qw and _qw.s or (_qv.s + math.max(4, #_qv.words * 0.7))
		end
		if _qw and _qv.e > _qw.s then
			_qv.e = _qw.s
		end
		if _qv.e <= _qv.s then
			_qv.e = _qv.s + 0.05
		end
	end
	for _qx, _qy in _pt do
		if _qy.text ~= "" then
			if _qy.stamped then
				for _qz, _qA in _qy.words do
					local _qB = _qA.ct or _qy.s
					local _qC = math.min(_qA.cn or _qy.e, _qy.e)
					if _qC <= _qB then
						_qC = _qB + 0.05
					end
					local _qD = (_qC - _qB) / (_qA.cc or 1)
					_qA.t = _qB + _qD * ((_qA.ci or 1) - 1)
					_qA.e = _qA.t + _qD
				end
			end
			table.insert(_ps.lines, { s = _qy.s, e = _qy.e, text = _qy.text, words = _qy.words, style = _qy.style, stamped = _qy.stamped })
		end
	end
	
	
	
	
	local _qE, _qF, _qG = {}, 0, {}
	for _qH, _qI in _ps.lines do
		local _qJ = _qI.words
		for _qK = 1, math.min(3, #_qJ - 1) do
			if _qJ[_qK].text:sub(-1) == ":" then
				local _qL = {}
				for _qM = 1, _qK do
					table.insert(_qL, _qJ[_qM].text)
				end
				local _qN = table.concat(_qL, " "):sub(1, -2)
				if _qN:lower():match("^v%d$") or (#_qN <= 24 and _qN:match("^[%u%(%[]")) then
					local _qO = _qN:lower():gsub("[%p%s]", "")
					if _qO ~= "all" and _qO ~= "both" and not _qE[_qO] then
						_qF += 1
						_qE[_qO] = _qF
					end
					_qG[_qH] = { cut = _qK, key = _qO }
				end
				break
			end
		end
	end
	
	if _qF >= 2 then
		local _qP = nil
		for _qQ, _qR in _ps.lines do
			local _qS = _qG[_qQ]
			if _qS then
				local _qT = _qE[_qS.key]
				_qP = _qT and _dV.DUET_COLORS[(_qT - 1) % #_dV.DUET_COLORS + 1] or nil
				for _qU = 1, _qS.cut do
					table.remove(_qR.words, 1)
				end
				local _qV = {}
				for _qW, _qX in _qR.words do
					table.insert(_qV, _qX.text)
				end
				_qR.text = table.concat(_qV, " ")
			end
			_qR.singerColor = _qP
		end
	end
	local _qY = {}
	for _qZ, _ra in _ps.lines do
		_ra.key = _ra.text:lower():gsub("%b()", ""):gsub("[%p%s]", "")
		_qY[_ra.key] = (_qY[_ra.key] or 0) + 1
	end
	for _rb, _rc in _ps.lines do
		_rc.chorus = _rc.key ~= "" and _qY[_rc.key] >= 2 and #_rc.words >= 3
		local _rd = _ps.lines[_rb - 1]
		_rc.chorusStart = _rc.chorus and not (_rd and _rd.chorus)
		
		local _re = 0
		for _rf, _rg in _rc.words do
			local _rh = select(2, _rg.text:gsub("%(", ""))
			local _ri = select(2, _rg.text:gsub("%)", ""))
			_rg.adlib = _re > 0 or _rh > 0
			_re = math.max(0, _re + _rh - _ri)
		end
	end
	return _ps
end
end





_dW.index = nil
_dW.lastPassed = nil
_dW.time = 0
_dW.jumped = false
_dW.forceJump = false

function _dW.find(_rj, _rk)
	local _rl, _rm, _rn = 1, #_rj, nil
	while _rl <= _rm do
		local _ro = (_rl + _rm) // 2
		if _rj[_ro].s <= _rk then
			_rn = _ro
			_rl = _ro + 1
		else
			_rm = _ro - 1
		end
	end
	if _rn and _rk < _rj[_rn].e then
		return _rn, _rn
	end
	return nil, _rn
end



function _dW.songKey(_rp)
	if not _rp then
		return nil
	end
	if _rp.spotify then
		return "sp:" .. tostring(_rp.trackId)
	end
	if type(_rp.key) == "string" and _rp.key ~= "" then
		return "f:" .. _rp.key
	end
	if tonumber(_rp.assetId) and _rp.assetId > 0 then
		return "id:" .. _rp.assetId
	end
	return nil
end

function _dW.songOffset(_rq)
	local _rr = _dW.songKey(_rq)
	return _rr and tonumber(_dO.songOffsets[_rr]) or 0
end



function _dW.songRate(_rs)
	local _rt = _dW.songKey(_rs)
	local _ru = _rt and tonumber(_dO.songRates[_rt])
	return (_ru and _ru > 0.5 and _ru < 2) and _ru or 1
end

function _dW.setRate(_rv, _rw)
	local _rx = _dW.songKey(_rv)
	if not _rx then
		return
	end
	_dO.songRates[_rx] = (_rw and math.abs(_rw - 1) > 0.004) and _bj(_rw, 0.0005) or nil
	_eb.schedule()
	_ep("songsync")
end

function _dW.nudge(_ry)
	local _rz = _dT.song()
	local _rA = _dW.songKey(_rz)
	if not _rA then
		_ea.toast("Pick a song first")
		return
	end
	local _rB = math.clamp(_bj(_dW.songOffset(_rz) + _ry, 0.01), -15, 15)
	_dO.songOffsets[_rA] = if math.abs(_rB) < 0.005 then nil else _rB
	_eb.schedule()
	_ep("songsync")
	_ea.toast(("Lyrics for this song: %+.2fs  (%s)"):format(_rB, _rB > 0 and "sooner" or (_rB < 0 and "later" or "as in the file")))
end







_dW.taps = {}
function _dW.tap()
	local _rC = _dT.song()
	if not _rC or #_rC.parsed.lines == 0 or not _dT.playing then
		_ea.toast("Play a song with lyrics, then tap ' when a line starts")
		return
	end
	local _rD = _dW.songKey(_rC)
	if not _rD then
		_ea.toast("Pick a song first")
		return
	end
	local _rE = _dW.time
	local _rF
	for _rG, _rH in _rC.parsed.lines do
		local _rI = _rH.s - _rE
		if math.abs(_rI) <= 12 and (not _rF or math.abs(_rI - 0) < math.abs(_rF.s - _rE)) then
			_rF = _rH
		end
	end
	if not _rF then
		_ea.toast("No lyric line near here. Tap right as a line starts")
		return
	end
	local _rJ = _dW.taps[_rD] or {}
	_dW.taps[_rD] = _rJ
	
	for _rK = #_rJ, 1, -1 do
		if _rJ[_rK].l == _rF.s then
			table.remove(_rJ, _rK)
		end
	end
	table.insert(_rJ, { p = _dT.time(), l = _rF.s })
	if #_rJ > 16 then
		table.remove(_rJ, 1)
	end
	_dW.solve(_rC)
end

function _dW.solve(_rL)
	local _rM = _dW.songKey(_rL)
	local _rN = _rM and _dW.taps[_rM]
	if not _rN or #_rN == 0 then
		return
	end
	local _rO = _dO.syncOffset
	local _rP = _dW.songRate(_rL)
	local _rQ, _rR = math.huge, -math.huge
	for _rS, _rT in _rN do
		_rQ, _rR = math.min(_rQ, _rT.p), math.max(_rR, _rT.p)
	end
	local _rU = false
	if #_rN >= 3 and _rR - _rQ >= 20 then
		
		
		local _rV = _rN
		local _rW, _rX
		for _rY = 1, 2 do
			local _rZ, _sa, _sb, _sc, _sd = 0, 0, 0, 0, 0
			for _se, _sf in _rV do
				_rZ += 1
				_sa += _sf.p
				_sb += _sf.l
				_sc += _sf.p * _sf.p
				_sd += _sf.p * _sf.l
			end
			local _sg = _rZ * _sc - _sa * _sa
			if _rZ < 3 or math.abs(_sg) < 1e-6 then
				break
			end
			_rW = (_rZ * _sd - _sa * _sb) / _sg
			_rX = (_sb - _rW * _sa) / _rZ
			if _rY == 1 then
				local _sh = {}
				for _si, _sj in _rV do
					if math.abs(_rW * _sj.p + _rX - _sj.l) <= 0.6 then
						table.insert(_sh, _sj)
					end
				end
				_rV = _sh
			end
		end
		if _rW and _rX and _rW > 0.6 and _rW < 1.7 then
			if math.abs(_rW - 1) < 0.012 then
				
				_rP = 1
			else
				_rP = _rW
				_rU = true
			end
		end
	end
	
	local _sk = {}
	for _sl, _sm in _rN do
		table.insert(_sk, _sm.l - _rP * _sm.p - _rO)
	end
	table.sort(_sk)
	local _sn = _sk[math.ceil(#_sk / 2)]
	if #_sk % 2 == 0 then
		_sn = (_sk[#_sk / 2] + _sk[#_sk / 2 + 1]) / 2
	end
	_sn = math.clamp(_bj(_sn, 0.01), -15, 15)
	_dO.songOffsets[_rM] = if math.abs(_sn) < 0.005 then nil else _sn
	_dW.setRate(_rL, _rP)
	if _rU then
		_ea.toast(("Tap %d: speed %.3fx, shift %+.2fs. Keep tapping lines to fine-tune."):format(#_rN, _rP, _sn))
	else
		_ea.toast(("Tap %d: lyrics %+.2fs. Tap 3+ lines across the song to also fix the speed."):format(#_rN, _sn))
	end
end

function _dW.reset()
	local _so = _dW.songKey(_dT.song())
	if _so then
		_dO.songOffsets[_so] = nil
		_dO.songRates[_so] = nil
		_dW.taps[_so] = nil
		_eb.schedule()
		_ep("songsync")
		_ea.toast("Sync for this song reset")
	end
end

function _dW.update(_sp)
	local _sq = _dT.song()
	local _sr = _dW.songRate(_sq)
	local _ss = _dT.time() * _sr + _dO.syncOffset + _dW.songOffset(_sq)
	local _st = _dW.time + (_dT.playing and _sp * _sr or 0)
	
	_dW.jumped = _dW.forceJump or math.abs(_ss - _st) > 0.75
	_dW.forceJump = false
	if _dW.jumped or not _dT.playing then
		_dW.time = _ss
	else
		
		
		_dW.time = _st + (_ss - _st) * math.min(1, _sp * 4)
	end
	_ss = _dW.time
	if _sq then
		_dW.index, _dW.lastPassed = _dW.find(_sq.parsed.lines, _ss)
	else
		_dW.index, _dW.lastPassed = nil, nil
	end
end






function _dY.vibe(_su)
	if not _su or not _su.parsed then
		return "Pop"
	end
	if _su._vibe and _su._vibeFor == _su.parsed and _su._vibeG == _dO.genreVibe then
		return _su._vibe
	end
	
	if _dO.genreVibe and not _su.genres then
		if _su.spotify then
			_ej.loadGenres(_su)
		else
			_ei.loadGenres(_su)
		end
	end
	if _dO.genreVibe and _su.genres and #_su.genres > 0 then
		local _sv = table.concat(_su.genres, " | "):lower()
		local _sw
		for _sx, _sy in {
			{ "Rap", { "rap", "hip hop", "trap", "drill", "grime", "phonk" } },
			{ "R&B", { "r&b", "soul", "neo soul", "funk" } },
			{ "Ballad", { "ballad", "acoustic", "singer-songwriter", "singer/songwriter", "folk", "piano", "soft", "lullaby", "classical", "country", "jazz" } },
			{ "Pop", { "pop", "dance", "edm", "house", "electro", "rock", "indie", "punk", "metal", "alternative", "latin", "reggae" } },
		} do
			for _sz, _sA in _sy[2] do
				if _sv:find(_sA, 1, true) then
					_sw = _sy[1]
					break
				end
			end
			if _sw then
				break
			end
		end
		if _sw then
			_su._vibe, _su._vibeFor, _su._vibeG, _su.vibeFrom = _sw, _su.parsed, _dO.genreVibe, _su.genres[1]
			return _sw
		end
	end
	local _sB, _sC, _sD, _sE = 0, 0, 0, 0
	for _sF, _sG in _su.parsed.lines do
		local _sH = math.min(_sG.e - _sG.s, 8)
		if _sH > 0.3 and #_sG.words > 0 then
			_sB += #_sG.words
			_sC += _sH
			_sE += 1
			if _sG.stamped then
				_sD += 1
			end
		end
	end
	local _sI = _sC > 0 and _sB / _sC or 2
	local _sJ = "Pop"
	if _sI >= 3.1 then
		_sJ = "Rap"
	elseif _sI <= 1.55 then
		_sJ = "Ballad"
	elseif _sE > 0 and _sD / _sE > 0.6 and _sI < 2.3 then
		_sJ = "R&B"
	end
	_su._vibe, _su._vibeFor, _su._vibeG, _su.vibeFrom = _sJ, _su.parsed, _dO.genreVibe, nil
	return _sJ
end

function _dY.times(_sK)
	if _sK._wt and _sK._wtMode == _dO.wordTiming then
		return _sK._wt
	end
	local _sL, _sM = _sK.words, {}
	if _sK.stamped then
		for _sN, _sO in _sL do
			_sM[_sN] = { _sO.t or _sK.s, _sO.e or _sK.e }
		end
	else
		
		
		
		
		
		
		local _sP, _sQ, _sR = {}, 0, 0
		for _sS, _sT in _sL do
			local _sU = _sT.text:lower()
			local _sV = 0
			for _sW in _sU:gmatch("[aeiouy]+") do
				_sV += 1
			end
			if _sV > 1 and _sU:match("[^aeiouy]e$") and not _sU:match("le$") then
				_sV -= 1 
			end
			if _sV == 0 then
				_sV = math.max(1, math.ceil((utf8.len(_sT.text) or #_sT.text) / 3))
			end
			_sR += _sV
			local _sX = _dO.wordTiming == "Even" and 1 or (_sV + 0.4)
			_sP[_sS] = _sX
			_sQ += _sX
		end
		
		
		local _sY = _sK.e - _sK.s
		local _sZ = math.min(_sY * 0.9, math.max(0.8, _sR * 0.3 + 0.4, _sY * 0.6))
		local _ta = _sK.s
		for _tb = 1, #_sL do
			local _tc = _sZ * _sP[_tb] / math.max(_sQ, 1e-6)
			_sM[_tb] = { _ta, _ta + _tc }
			_ta += _tc
		end
	end
	_sK._wt, _sK._wtMode = _sM, _dO.wordTiming
	return _sM
end

function _dY.currentWord(_td, _te)
	local _tf = _dY.times(_td)
	local _tg = 0
	for _th = 1, #_tf do
		if _te >= _tf[_th][1] then
			_tg = _th
		end
	end
	return _tg, _tf
end


function _dY.hud(_ti, _tj)
	local _tk = _ti.words
	local _tl, _tm = _dY.currentWord(_ti, _tj)
	local _tn = math.max(1, _tl - 4)
	local _to = math.min(#_tk, _tn + 9)
	local _tp = {}
	if _tn > 1 then
		table.insert(_tp, '<font color="#8C86A8">…</font>')
	end
	for _tq = _tn, _to do
		local _tr = _bJ.isBad(_tk[_tq].text)
		local _ts = _br(_cc.show(_tk[_tq].text, _tr))
		if _tq == _tl and _tj < _tm[_tq][2] + 0.15 then
			table.insert(_tp, ('<mark color="%s" transparency="0.05"><font color="%s"> %s </font></mark>'):format(_bt(_cJ.accent), _tr and _bJ.RED_HEX or "#FFFFFF", _ts))
		elseif _tr then
			table.insert(_tp, ('<font color="%s">%s</font>'):format(_bJ.RED_HEX, _ts))
		elseif _tq <= _tl then
			table.insert(_tp, '<font color="#FFFFFF">' .. _ts .. "</font>")
		else
			table.insert(_tp, '<font color="#8C86A8">' .. _ts .. "</font>")
		end
	end
	if _to < #_tk then
		table.insert(_tp, '<font color="#8C86A8">…</font>')
	end
	return table.concat(_tp, " ")
end




_dZ.beat = 0
_dZ.avg = 0
_dZ.lastBeat = 0
_dZ.level = 0
_dZ.drop = 0 
_dZ.wordEnergy = 0
_dZ.quality = 1 
function _dZ.update(_tt, _tu)
	local _tv = 0
	local _tw = not _ej.active and not _dT.preview and _dT.playing
	if _tw then
		_tv = _eB.PlaybackLoudness
	end
	_dZ.avg = _Z(_dZ.avg, _tv, 1 - math.exp(-_tt * 1.5))
	if _tw then
		_dZ.level = _Z(_dZ.level, math.clamp(_tv / 500, 0, 1), 1 - math.exp(-_tt * 12))
		if (_dO.beatPulse or _dO.musicReactive) and _tv > 40 and _tv > _dZ.avg * 1.35 and _tu - _dZ.lastBeat > 0.22 then
			_dZ.lastBeat = _tu
			_dZ.beat = 1
			if _tv > _dZ.avg * 2 and _tv > 300 then
				_dZ.hitDrop(0.8)
			end
		end
	else
		
		_dZ.wordEnergy *= math.exp(-_tt * 0.8)
		local _tx = _ej.active and _ej.isPlaying
		_dZ.level = _Z(_dZ.level, _tx and math.clamp(_dZ.wordEnergy / 6, 0.15, 1) or 0, 1 - math.exp(-_tt * 4))
	end
	_dZ.beat *= math.exp(-_tt * 7)
	_dZ.drop *= math.exp(-_tt * 2.2)
end

function _dZ.hitDrop(_ty)
	_dZ.drop = math.max(_dZ.drop, _ty)
	_ep("drop", _ty)
end


function _dZ.kick(_tz, _tA)
	_dZ.wordEnergy += 1
	if _ej.active or _dT.preview then
		_dZ.beat = math.max(_dZ.beat, 0.75)
	end
	if _tA == 1 and _tz and _tz.chorusStart then
		_dZ.hitDrop(1)
		_ep("chorus", _tz)
	end
end

local _tB = {
	{ name = "Off", thumb = { _bF(70, 70, 82), _bF(36, 36, 44) } },
	{
		name = "Sunset", clock = 17.6, thumb = { _bF(255, 196, 120), _bF(240, 110, 80) }, accent = _bF(255, 230, 205),
		atmo = { Color = _bF(255, 178, 120), Decay = _bF(255, 112, 72), Density = 0.34, Haze = 2.2, Glare = 0.7, Offset = 0.12 },
		tint = _bF(255, 234, 216), saturation = 0.12, ambient = _bF(150, 112, 92),
	},
	{
		name = "Golden Hour", clock = 16.8, thumb = { _bF(255, 222, 150), _bF(230, 150, 70) }, accent = _bF(255, 240, 200),
		atmo = { Color = _bF(255, 212, 150), Decay = _bF(240, 150, 80), Density = 0.3, Haze = 1.8, Glare = 1, Offset = 0.1 },
		tint = _bF(255, 242, 222), saturation = 0.1, ambient = _bF(150, 125, 95),
	},
	{
		name = "Pink Dusk", clock = 18.2, thumb = { _bF(255, 170, 210), _bF(140, 90, 200) }, accent = _bF(255, 214, 236),
		atmo = { Color = _bF(255, 170, 205), Decay = _bF(150, 82, 192), Density = 0.34, Haze = 2, Glare = 0.4, Offset = 0.1 },
		tint = _bF(255, 228, 244), saturation = 0.15, ambient = _bF(150, 115, 150),
	},
	{
		name = "Aurora", clock = 0.5, thumb = { _bF(150, 80, 255), _bF(40, 20, 110) }, accent = _bF(220, 204, 255),
		atmo = { Color = _bF(110, 70, 205), Decay = _bF(40, 20, 112), Density = 0.36, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(228, 214, 255), saturation = 0.2, ambient = _bF(150, 140, 192),
		aurora = { _bF(120, 60, 255), _bF(232, 80, 222), _bF(70, 120, 255) },
	},
	{
		name = "Crimson", clock = 0.5, thumb = { _bF(230, 40, 90), _bF(70, 10, 30) }, accent = _bF(255, 196, 212),
		atmo = { Color = _bF(170, 40, 82), Decay = _bF(90, 10, 42), Density = 0.36, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 220, 228), saturation = 0.18, ambient = _bF(170, 140, 150),
		aurora = { _bF(255, 40, 92), _bF(255, 96, 146), _bF(160, 20, 82) },
	},
	{
		name = "Galaxy", clock = 0, thumb = { _bF(80, 130, 255), _bF(40, 20, 100) }, accent = _bF(196, 214, 255),
		atmo = { Color = _bF(62, 62, 165), Decay = _bF(20, 10, 62), Density = 0.35, Haze = 1.4, Glare = 0, Offset = 0.05 },
		tint = _bF(214, 224, 255), saturation = 0.18, ambient = _bF(135, 142, 190),
		aurora = { _bF(80, 140, 255), _bF(150, 80, 255), _bF(60, 222, 255) },
	},
	{
		name = "Midnight", clock = 23, thumb = { _bF(40, 50, 100), _bF(8, 10, 24) }, accent = _bF(206, 216, 255),
		atmo = { Color = _bF(40, 48, 92), Decay = _bF(10, 12, 30), Density = 0.32, Haze = 1, Glare = 0, Offset = 0.05 },
		tint = _bF(222, 228, 255), saturation = 0, ambient = _bF(120, 125, 160),
	},
	{
		name = "Starry Night", clock = 0, thumb = { _bF(40, 50, 110), _bF(4, 4, 18) }, accent = _bF(225, 232, 255),
		atmo = { Color = _bF(30, 36, 80), Decay = _bF(6, 8, 24), Density = 0.28, Haze = 0.6, Glare = 0, Offset = 0.05 },
		tint = _bF(225, 230, 255), saturation = 0.05, ambient = _bF(110, 115, 160), stars = 5000,
		particles = { "stars", "fireflies" },
	},
	{
		name = "Snowfall", clock = 14.5, thumb = { _bF(235, 244, 255), _bF(140, 170, 215) }, accent = _bF(236, 245, 255),
		atmo = { Color = _bF(220, 230, 245), Decay = _bF(170, 190, 220), Density = 0.38, Haze = 2.5, Glare = 0, Offset = 0.1 },
		tint = _bF(236, 242, 255), saturation = -0.1, ambient = _bF(170, 180, 200), particles = { "snow" },
	},
	{
		name = "Sakura", clock = 16, thumb = { _bF(255, 196, 220), _bF(240, 110, 165) }, accent = _bF(255, 226, 238),
		atmo = { Color = _bF(255, 200, 220), Decay = _bF(240, 140, 180), Density = 0.3, Haze = 1.8, Glare = 0.5, Offset = 0.1 },
		tint = _bF(255, 236, 244), saturation = 0.15, ambient = _bF(170, 135, 150), particles = { "petals" },
	},
	{
		name = "Storm", clock = 13, thumb = { _bF(100, 110, 130), _bF(25, 28, 38) }, accent = _bF(214, 222, 236),
		atmo = { Color = _bF(110, 120, 135), Decay = _bF(60, 65, 80), Density = 0.45, Haze = 3, Glare = 0, Offset = 0.05 },
		tint = _bF(212, 220, 236), saturation = -0.25, ambient = _bF(90, 95, 110), particles = { "rain" }, lightning = true,
	},
	{
		name = "Neon City", clock = 21, thumb = { _bF(255, 60, 200), _bF(30, 190, 255) }, accent = _bF(255, 196, 246),
		atmo = { Color = _bF(140, 40, 160), Decay = _bF(30, 140, 200), Density = 0.36, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(245, 222, 255), saturation = 0.3, ambient = _bF(150, 120, 170),
		aurora = { _bF(255, 60, 200), _bF(60, 220, 255), _bF(170, 80, 255) },
	},
	{
		name = "Inferno", clock = 18.8, thumb = { _bF(255, 130, 40), _bF(90, 10, 10) }, accent = _bF(255, 212, 172),
		atmo = { Color = _bF(200, 80, 40), Decay = _bF(110, 20, 10), Density = 0.4, Haze = 2.4, Glare = 0.3, Offset = 0.08 },
		tint = _bF(255, 226, 206), saturation = 0.2, ambient = _bF(170, 110, 90), particles = { "embers" },
	},
	{
		name = "Sunrise", clock = 6.4, thumb = { _bF(255, 210, 170), _bF(120, 170, 230) }, accent = _bF(255, 236, 220),
		atmo = { Color = _bF(255, 200, 170), Decay = _bF(140, 170, 230), Density = 0.3, Haze = 1.6, Glare = 0.8, Offset = 0.1 },
		tint = _bF(255, 240, 230), saturation = 0.08, ambient = _bF(150, 135, 130), particles = { "dust" },
	},
	{
		name = "Ocean Deep", clock = 12, thumb = { _bF(40, 140, 200), _bF(5, 20, 60) }, accent = _bF(190, 235, 255),
		atmo = { Color = _bF(40, 110, 170), Decay = _bF(5, 25, 70), Density = 0.5, Haze = 2.6, Glare = 0, Offset = 0.02 },
		tint = _bF(200, 230, 255), saturation = 0.1, ambient = _bF(70, 110, 150), particles = { "bubbles" },
	},
	{
		name = "Blood Moon", clock = 0, thumb = { _bF(170, 20, 30), _bF(20, 0, 5) }, accent = _bF(255, 190, 190),
		atmo = { Color = _bF(120, 15, 25), Decay = _bF(40, 0, 8), Density = 0.4, Haze = 1.8, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 205, 205), saturation = 0.1, ambient = _bF(140, 70, 75), stars = 3000, particles = { "embers" },
	},
	{
		name = "Vaporwave", clock = 19.5, thumb = { _bF(255, 110, 210), _bF(60, 220, 255) }, accent = _bF(255, 210, 250),
		atmo = { Color = _bF(255, 120, 210), Decay = _bF(70, 200, 255), Density = 0.32, Haze = 1.8, Glare = 0.4, Offset = 0.08 },
		tint = _bF(255, 230, 255), saturation = 0.3, ambient = _bF(170, 130, 180),
		aurora = { _bF(255, 90, 210), _bF(90, 230, 255), _bF(255, 200, 90) },
	},
	{
		name = "Foggy Forest", clock = 8, thumb = { _bF(150, 175, 150), _bF(40, 60, 45) }, accent = _bF(225, 240, 225),
		atmo = { Color = _bF(170, 190, 170), Decay = _bF(70, 95, 75), Density = 0.55, Haze = 3, Glare = 0, Offset = 0.02 },
		tint = _bF(232, 242, 232), saturation = -0.15, ambient = _bF(110, 125, 110), particles = { "fireflies" },
	},
	{
		name = "Desert Heat", clock = 13.5, thumb = { _bF(255, 205, 130), _bF(200, 110, 50) }, accent = _bF(255, 236, 205),
		atmo = { Color = _bF(255, 200, 140), Decay = _bF(220, 130, 70), Density = 0.42, Haze = 2.8, Glare = 1.2, Offset = 0.1 },
		tint = _bF(255, 240, 215), saturation = 0.15, ambient = _bF(170, 140, 110), particles = { "dust" },
	},
	{
		name = "Arctic Lights", clock = 1, thumb = { _bF(80, 255, 170), _bF(10, 30, 70) }, accent = _bF(210, 255, 236),
		atmo = { Color = _bF(40, 90, 110), Decay = _bF(10, 25, 60), Density = 0.32, Haze = 1.2, Glare = 0, Offset = 0.05 },
		tint = _bF(220, 255, 240), saturation = 0.15, ambient = _bF(110, 140, 150), stars = 4000,
		aurora = { _bF(60, 255, 160), _bF(80, 200, 255), _bF(170, 90, 255) }, particles = { "snow" },
	},
	{
		name = "Cyber Rain", clock = 22, thumb = { _bF(170, 60, 255), _bF(10, 10, 40) }, accent = _bF(230, 200, 255),
		atmo = { Color = _bF(90, 40, 160), Decay = _bF(20, 10, 60), Density = 0.42, Haze = 2, Glare = 0, Offset = 0.05 },
		tint = _bF(235, 220, 255), saturation = 0.25, ambient = _bF(120, 100, 170), particles = { "rain" },
		aurora = { _bF(170, 60, 255), _bF(60, 220, 255), _bF(255, 60, 160) },
	},
	{
		name = "Rainy Day", clock = 12, thumb = { _bF(150, 160, 175), _bF(70, 78, 92) }, accent = _bF(226, 232, 240),
		atmo = { Color = _bF(150, 158, 170), Decay = _bF(90, 98, 112), Density = 0.48, Haze = 2.6, Glare = 0, Offset = 0.05 },
		tint = _bF(225, 230, 238), saturation = -0.3, ambient = _bF(110, 115, 125), particles = { "rain" },
	},
	{
		name = "Golden Dust", clock = 17.3, thumb = { _bF(255, 225, 140), _bF(170, 110, 30) }, accent = _bF(255, 242, 205),
		atmo = { Color = _bF(255, 215, 140), Decay = _bF(200, 140, 60), Density = 0.32, Haze = 2, Glare = 1.2, Offset = 0.1 },
		tint = _bF(255, 244, 220), saturation = 0.12, ambient = _bF(160, 135, 95), particles = { "glitter" },
	},
	{
		name = "Lavender", clock = 18.4, thumb = { _bF(200, 170, 255), _bF(110, 80, 170) }, accent = _bF(240, 228, 255),
		atmo = { Color = _bF(200, 170, 240), Decay = _bF(120, 85, 180), Density = 0.34, Haze = 2, Glare = 0.3, Offset = 0.1 },
		tint = _bF(245, 235, 255), saturation = 0.12, ambient = _bF(140, 125, 165), particles = { "petals" },
	},
	{
		name = "Eclipse", clock = 12, thumb = { _bF(60, 40, 90), _bF(0, 0, 0) }, accent = _bF(230, 215, 255),
		atmo = { Color = _bF(40, 25, 60), Decay = _bF(5, 0, 15), Density = 0.45, Haze = 1.4, Glare = 3, Offset = 0.02 },
		tint = _bF(215, 205, 235), saturation = -0.2, ambient = _bF(55, 45, 70), stars = 3000, particles = { "stars" },
	},
	{
		name = "Toxic Glow", clock = 21, thumb = { _bF(150, 255, 60), _bF(20, 50, 10) }, accent = _bF(225, 255, 200),
		atmo = { Color = _bF(90, 150, 40), Decay = _bF(20, 50, 10), Density = 0.45, Haze = 2.4, Glare = 0, Offset = 0.05 },
		tint = _bF(230, 255, 215), saturation = 0.2, ambient = _bF(100, 140, 90), particles = { "embersGreen" },
	},
	{
		name = "Party", clock = 21.5, thumb = { _bF(255, 80, 160), _bF(80, 60, 255) }, accent = _bF(255, 220, 245),
		atmo = { Color = _bF(150, 60, 200), Decay = _bF(60, 30, 160), Density = 0.3, Haze = 1.4, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 230, 250), saturation = 0.35, ambient = _bF(160, 120, 180), particles = { "confetti" },
		aurora = { _bF(255, 60, 160), _bF(255, 220, 60), _bF(60, 200, 255) },
	},
	
	{
		name = "Retro Grid", clock = 19.2, thumb = { _bF(255, 90, 200), _bF(40, 10, 80) }, accent = _bF(255, 200, 250),
		atmo = { Color = _bF(150, 50, 170), Decay = _bF(40, 10, 90), Density = 0.28, Haze = 1.4, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 225, 255), saturation = 0.3, ambient = _bF(150, 100, 170), stars = 2000,
		bodies = { { kind = "retro", img = "retro_sun", frames = { name = "retro_sun", count = 8, period = 3.2 }, span = 58, yaw = 0, pitch = 8, size = 30, c1 = _bF(255, 230, 90), c2 = _bF(255, 50, 160), glow = _bF(255, 90, 190) } },
		grid = _bF(255, 70, 220),
	},
	{
		name = "Ringed Giant", clock = 0, thumb = { _bF(230, 170, 120), _bF(15, 10, 40) }, accent = _bF(255, 228, 200),
		atmo = { Color = _bF(40, 30, 70), Decay = _bF(10, 5, 30), Density = 0.25, Haze = 0.8, Glare = 0, Offset = 0.02 },
		tint = _bF(240, 230, 255), saturation = 0.1, ambient = _bF(90, 80, 120), stars = 5000,
		bodies = { { kind = "planet", img = "ringed_giant", frames = { name = "ringed_giant", count = 12, period = 48 }, orbiter = { img = "moon_pink", size = 0.055, rx = 0.47, ry = 0.13, speed = 0.22, tilt = -14 }, span = 70, yaw = 15, pitch = 26, size = 18, c1 = _bF(255, 210, 150), c2 = _bF(150, 70, 60), ring = _bF(255, 225, 180), glow = _bF(255, 180, 120), pulse = true } },
		meteors = true,
	},
	{
		name = "Twin Moons", clock = 0, thumb = { _bF(120, 230, 220), _bF(10, 30, 50) }, accent = _bF(210, 255, 248),
		atmo = { Color = _bF(30, 80, 90), Decay = _bF(5, 25, 40), Density = 0.3, Haze = 1.2, Glare = 0, Offset = 0.03 },
		tint = _bF(220, 255, 250), saturation = 0.05, ambient = _bF(90, 130, 140), stars = 4000,
		bodies = {
			{ kind = "moon", img = "moon_teal", layers = { { img = "moon_halo", scale = 1.75, alpha = 0.35, breathe = 0.02 } }, shafts = true, span = 24, yaw = -18, pitch = 32, size = 14, c1 = _bF(240, 255, 252), c2 = _bF(130, 190, 200), glow = _bF(160, 255, 240), craters = true },
			{ kind = "moon", img = "moon_pink", layers = { { img = "moon_halo", scale = 1.75, alpha = 0.25, breathe = 0.02 } }, span = 14, yaw = 14, pitch = 22, size = 8, c1 = _bF(255, 220, 240), c2 = _bF(180, 110, 160), glow = _bF(255, 170, 220), craters = true },
		},
		particles = { "fireflies" },
	},
	{
		name = "Starfall", clock = 1, thumb = { _bF(90, 120, 255), _bF(5, 5, 30) }, accent = _bF(215, 225, 255),
		atmo = { Color = _bF(25, 30, 80), Decay = _bF(5, 5, 25), Density = 0.25, Haze = 1, Glare = 0, Offset = 0.02 },
		tint = _bF(225, 230, 255), saturation = 0.1, ambient = _bF(80, 90, 140), stars = 5000,
		meteors = "lots", particles = { "stars" },
	},
	{
		name = "Lantern Festival", clock = 19, thumb = { _bF(255, 170, 80), _bF(30, 30, 80) }, accent = _bF(255, 230, 190),
		atmo = { Color = _bF(90, 60, 110), Decay = _bF(25, 25, 70), Density = 0.3, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 238, 220), saturation = 0.15, ambient = _bF(140, 110, 120), stars = 1500,
		floaters = "lanterns", floatColors = { _bF(255, 170, 70), _bF(255, 130, 60), _bF(255, 200, 90) },
	},
	{
		name = "Love Letter", clock = 17.6, thumb = { _bF(255, 150, 190), _bF(170, 60, 120) }, accent = _bF(255, 225, 238),
		atmo = { Color = _bF(255, 160, 200), Decay = _bF(170, 70, 130), Density = 0.32, Haze = 1.8, Glare = 0.4, Offset = 0.08 },
		tint = _bF(255, 235, 245), saturation = 0.2, ambient = _bF(170, 120, 140),
		floaters = "hearts", floatColors = { _bF(255, 90, 150), _bF(255, 160, 200), _bF(255, 60, 110) },
	},
	{
		name = "Melody Rain", clock = 21, thumb = { _bF(140, 110, 255), _bF(20, 15, 60) }, accent = _bF(225, 215, 255),
		atmo = { Color = _bF(70, 50, 150), Decay = _bF(20, 15, 60), Density = 0.35, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(235, 228, 255), saturation = 0.2, ambient = _bF(120, 110, 170), stars = 2000,
		floaters = "notes", floatColors = { _bF(200, 180, 255), _bF(120, 220, 255), _bF(255, 170, 230) },
	},
	{
		name = "Jellyfish Bay", clock = 12, thumb = { _bF(60, 200, 220), _bF(10, 20, 60) }, accent = _bF(200, 250, 255),
		atmo = { Color = _bF(20, 90, 130), Decay = _bF(5, 15, 50), Density = 0.55, Haze = 2.6, Glare = 0, Offset = 0.02 },
		tint = _bF(205, 240, 255), saturation = 0.15, ambient = _bF(60, 110, 150),
		floaters = "jellies", floatColors = { _bF(120, 240, 255), _bF(255, 130, 220), _bF(170, 140, 255) }, particles = { "bubbles" },
	},
	{
		name = "Electric Storm", clock = 18, thumb = { _bF(90, 100, 140), _bF(15, 15, 30) }, accent = _bF(215, 225, 255),
		atmo = { Color = _bF(60, 65, 90), Decay = _bF(15, 15, 30), Density = 0.5, Haze = 2.4, Glare = 0, Offset = 0.04 },
		tint = _bF(220, 225, 240), saturation = -0.25, ambient = _bF(80, 85, 105), particles = { "rain" },
		lightning = true, bolts = _bF(190, 210, 255),
		clouds = { cover = 0.85, density = 0.6, color = _bF(70, 72, 90) },
	},
	{
		name = "Dream Clouds", clock = 15.5, thumb = { _bF(255, 210, 240), _bF(170, 200, 255) }, accent = _bF(255, 240, 250),
		atmo = { Color = _bF(255, 215, 240), Decay = _bF(180, 200, 255), Density = 0.3, Haze = 2, Glare = 0.3, Offset = 0.1 },
		tint = _bF(255, 245, 252), saturation = 0.1, ambient = _bF(180, 165, 190), particles = { "glitter" },
		clouds = { cover = 0.6, density = 0.4, color = _bF(255, 225, 245) },
	},
	{
		name = "Black Hole", clock = 0, thumb = { _bF(255, 150, 60), _bF(0, 0, 0) }, accent = _bF(255, 215, 170),
		atmo = { Color = _bF(30, 15, 40), Decay = _bF(0, 0, 0), Density = 0.25, Haze = 0.6, Glare = 0, Offset = 0 },
		tint = _bF(240, 225, 225), saturation = 0, ambient = _bF(70, 55, 70), stars = 5000,
		bodies = { { kind = "hole", img = "black_hole", frames = { name = "black_hole", count = 16, period = 5 }, layers = { { img = "black_hole_swirl", scale = 1.15, alpha = 0.55, spin = -9, z = -1, beat = 1 } }, jets = _bF(190, 170, 255), infall = 18, span = 80, yaw = 0, pitch = 22, size = 22, c1 = _bF(255, 160, 60), c2 = _bF(255, 240, 200), glow = _bF(255, 120, 40), pulse = true } },
		meteors = true,
	},
	{
		name = "Stadium Night", clock = 22, thumb = { _bF(60, 220, 160), _bF(10, 15, 30) }, accent = _bF(220, 255, 240),
		atmo = { Color = _bF(30, 40, 70), Decay = _bF(10, 10, 25), Density = 0.35, Haze = 1.8, Glare = 0, Offset = 0.05 },
		tint = _bF(235, 245, 255), saturation = 0.2, ambient = _bF(110, 115, 140), stars = 800,
		searchlights = { _bF(120, 255, 200), _bF(255, 255, 255), _bF(120, 180, 255), _bF(255, 120, 220) },
	},
	{
		name = "Solar Flare", clock = 14, thumb = { _bF(255, 200, 80), _bF(200, 50, 20) }, accent = _bF(255, 235, 200),
		atmo = { Color = _bF(255, 150, 80), Decay = _bF(200, 60, 30), Density = 0.38, Haze = 2.2, Glare = 2, Offset = 0.08 },
		tint = _bF(255, 235, 215), saturation = 0.2, ambient = _bF(180, 120, 90), particles = { "embers" },
		bodies = { { kind = "sun", img = "sun_flare", frames = { name = "sun_disc", count = 8, period = 2.6 }, layers = { { img = "sun_corona", scale = 1, alpha = 1, spin = 2.5, z = -1, beat = 1 }, { img = "sun_corona", scale = 1.18, alpha = 0.45, spin = -1.6, z = -1, breathe = 0.03 } }, span = 52, yaw = 0, pitch = 30, size = 24, c1 = _bF(255, 250, 200), c2 = _bF(255, 120, 30), glow = _bF(255, 140, 40), pulse = true } },
	},
	{
		name = "Moonlit Sakura", clock = 23, thumb = { _bF(255, 190, 220), _bF(30, 25, 60) }, accent = _bF(255, 228, 240),
		atmo = { Color = _bF(70, 50, 100), Decay = _bF(20, 15, 45), Density = 0.3, Haze = 1.4, Glare = 0, Offset = 0.04 },
		tint = _bF(255, 235, 245), saturation = 0.1, ambient = _bF(130, 110, 150), stars = 3000,
		bodies = { { kind = "moon", img = "moon_sakura", layers = { { img = "moon_halo", scale = 1.8, alpha = 0.45, breathe = 0.025 } }, shafts = true, petals = true, span = 30, yaw = 10, pitch = 30, size = 18, c1 = _bF(255, 250, 245), c2 = _bF(230, 190, 210), glow = _bF(255, 200, 230), craters = true } },
	},
	{
		name = "Neon City", clock = 23.5, thumb = { _bF(40, 230, 255), _bF(20, 10, 50) }, accent = _bF(200, 250, 255),
		atmo = { Color = _bF(40, 40, 110), Decay = _bF(10, 10, 40), Density = 0.4, Haze = 2, Glare = 0, Offset = 0.05 },
		tint = _bF(225, 245, 255), saturation = 0.3, ambient = _bF(100, 110, 160), particles = { "rain" },
		grid = _bF(40, 230, 255), searchlights = { _bF(40, 230, 255), _bF(255, 60, 200) },
	},
	{
		name = "Cosmic Garden", clock = 2, thumb = { _bF(150, 255, 200), _bF(60, 20, 90) }, accent = _bF(225, 255, 240),
		atmo = { Color = _bF(60, 40, 100), Decay = _bF(15, 10, 40), Density = 0.3, Haze = 1.2, Glare = 0, Offset = 0.03 },
		tint = _bF(235, 255, 245), saturation = 0.2, ambient = _bF(110, 120, 150), stars = 4000, particles = { "fireflies" },
		aurora = { _bF(120, 255, 190), _bF(200, 120, 255), _bF(90, 200, 255) },
		bodies = { { kind = "planet", img = "planet_garden", frames = { name = "planet_garden", count = 12, period = 36 }, span = 20, yaw = -25, pitch = 20, size = 10, c1 = _bF(170, 255, 220), c2 = _bF(60, 90, 160), glow = _bF(150, 255, 220) } },
	},
}
local _tC, _tD = {}, {}
for _tE, _tF in _tB do
	_tC[_tF.name] = _tF
	table.insert(_tD, _tF.name)
end

_ee.saved = nil
_ee.objects = {}
_ee.beams = {}
_ee.emitters = {}
_ee.flash = 0
_ee.nextFlash = 0

function _ee.capture()
	if _ee.saved then
		return
	end
	local _tG = _n:FindFirstChildOfClass("Atmosphere")
	local _tH = _n:FindFirstChildOfClass("Sky")
	local _tI = {
		ClockTime = _n.ClockTime, Ambient = _n.Ambient, OutdoorAmbient = _n.OutdoorAmbient,
		atmo = _tG, atmoProps = nil, sky = _tH, starCount = _tH and _tH.StarCount,
	}
	if _tG then
		_tI.atmoProps = { Color = _tG.Color, Decay = _tG.Decay, Density = _tG.Density, Haze = _tG.Haze, Glare = _tG.Glare, Offset = _tG.Offset }
	end
	_ee.saved = _tI
end

function _ee.restore()
	local _tJ = _ee.saved
	if not _tJ then
		return
	end
	pcall(function()
		_n.ClockTime = _tJ.ClockTime
		_n.Ambient = _tJ.Ambient
		_n.OutdoorAmbient = _tJ.OutdoorAmbient
		if _tJ.atmo and _tJ.atmoProps and _tJ.atmo.Parent then
			for _tK, _tL in _tJ.atmoProps do
				_tJ.atmo[_tK] = _tL
			end
		end
		if _tJ.sky and _tJ.sky.Parent and _tJ.starCount then
			_tJ.sky.StarCount = _tJ.starCount
		end
	end)
	_ee.clearSet()
	for _tM, _tN in _ee.objects do
		_tN:Destroy()
	end
	table.clear(_ee.objects)
	table.clear(_ee.beams)
	table.clear(_ee.emitters)
	_ee.saved = nil
	_ee.rig = nil
	_ee.tint = nil
	_ee.flash = 0
end

do
local function _tO(_tP, _tQ, _tR)
	local _tS = Instance.new(_tP)
	for _tT, _tU in _tR do
		_tS[_tT] = _tU
	end
	_tS.Parent = _tQ
	table.insert(_ee.objects, _tS)
	return _tS
end

local _tV = "rbxasset://textures/particles/sparkles_main.dds"
local _tW = "rbxasset://textures/particles/smoke_main.dds"
local function _tX(...)
	return NumberSequence.new(...)
end
local _tY = {
	snow = {
		box = Vector3.new(240, 1, 240), offset = Vector3.new(0, 60, 0), rate = 160,
		props = {
			Texture = _tW, Color = ColorSequence.new(_bF(255, 255, 255)), LightEmission = 0.4,
			Size = _tX(0.35), Transparency = _tX({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.15), NumberSequenceKeypoint.new(0.9, 0.15), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(10, 14), Speed = NumberRange.new(4, 7), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(1.5, -1, 0.5),
			Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-40, 40),
		},
	},
	rain = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, 45, 0), rate = 700,
		props = {
			Texture = _tW, Color = ColorSequence.new(_bF(190, 205, 230)), LightEmission = 0.2,
			Size = _tX(0.12), Squash = _tX(3), Transparency = _tX(0.35),
			Lifetime = NumberRange.new(0.8, 1.1), Speed = NumberRange.new(70, 90), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(3, 3),
		},
	},
	petals = {
		box = Vector3.new(200, 1, 200), offset = Vector3.new(0, 50, 0), rate = 55,
		props = {
			Texture = _tW, Color = ColorSequence.new(_bF(255, 170, 205), _bF(255, 225, 238)), LightEmission = 0.3,
			Size = _tX(0.55), Squash = _tX(-0.5), Transparency = _tX({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.1), NumberSequenceKeypoint.new(0.9, 0.1), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(12, 16), Speed = NumberRange.new(2, 4), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(40, 40), Acceleration = Vector3.new(2.5, -1.2, 1),
			Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-120, 120),
		},
	},
	embers = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, -12, 0), rate = 90,
		props = {
			Texture = _tV, Color = ColorSequence.new(_bF(255, 200, 90), _bF(255, 70, 30)), LightEmission = 1,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 0) }),
			Transparency = _tX({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(4, 7), Speed = NumberRange.new(5, 12), EmissionDirection = Enum.NormalId.Top,
			SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(0.6, 2.5, 0.3),
		},
	},
	stars = {
		box = Vector3.new(700, 60, 700), offset = Vector3.new(0, 190, 0), rate = 45,
		props = {
			Texture = _tV, Color = ColorSequence.new(_bF(255, 255, 255), _bF(200, 215, 255)), LightEmission = 1,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 2.6), NumberSequenceKeypoint.new(1, 0) }),
			Lifetime = NumberRange.new(2.5, 4), Speed = NumberRange.new(0, 0),
		},
	},
	bubbles = {
		box = Vector3.new(140, 1, 140), offset = Vector3.new(0, -6, 0), rate = 70,
		props = {
			Texture = _tV, Color = ColorSequence.new(_bF(200, 240, 255), _bF(120, 200, 255)), LightEmission = 0.6,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 0.7) }),
			Transparency = _tX({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.35), NumberSequenceKeypoint.new(0.85, 0.45), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(5, 9), Speed = NumberRange.new(3, 7), EmissionDirection = Enum.NormalId.Top,
			SpreadAngle = Vector2.new(15, 15), Acceleration = Vector3.new(0.4, 1.2, 0.3),
		},
	},
	dust = {
		box = Vector3.new(180, 30, 180), offset = Vector3.new(0, 8, 0), rate = 60,
		props = {
			Texture = _tW, Color = ColorSequence.new(_bF(255, 225, 180), _bF(240, 190, 130)), LightEmission = 0.3,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0.9) }),
			Transparency = _tX({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.75), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(6, 10), Speed = NumberRange.new(1, 3), SpreadAngle = Vector2.new(180, 180),
			Acceleration = Vector3.new(2.5, 0.1, 1),
		},
	},
	glitter = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, 40, 0), rate = 120,
		props = {
			Texture = _tV, Color = ColorSequence.new(_bF(255, 240, 170), _bF(255, 200, 90)), LightEmission = 1,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.2, 0.35), NumberSequenceKeypoint.new(1, 0) }),
			Lifetime = NumberRange.new(6, 9), Speed = NumberRange.new(2, 4), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(30, 30), RotSpeed = NumberRange.new(-180, 180), Acceleration = Vector3.new(0.5, -0.6, 0.3),
		},
	},
	embersGreen = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, -12, 0), rate = 90,
		props = {
			Texture = _tV, Color = ColorSequence.new(_bF(210, 255, 120), _bF(60, 220, 60)), LightEmission = 1,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 0) }),
			Transparency = _tX({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(4, 7), Speed = NumberRange.new(5, 12), EmissionDirection = Enum.NormalId.Top,
			SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(0.6, 2.5, 0.3),
		},
	},
	confetti = {
		box = Vector3.new(120, 1, 120), offset = Vector3.new(0, 45, 0), rate = 110,
		props = {
			Texture = _tW, LightEmission = 0.5,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _bF(255, 70, 150)), ColorSequenceKeypoint.new(0.25, _bF(255, 220, 60)),
				ColorSequenceKeypoint.new(0.5, _bF(60, 220, 255)), ColorSequenceKeypoint.new(0.75, _bF(150, 90, 255)), ColorSequenceKeypoint.new(1, _bF(80, 255, 150)),
			}),
			Size = _tX(0.4), Squash = _tX(-1.2), Transparency = _tX({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.9, 0), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(6, 9), Speed = NumberRange.new(3, 6), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(45, 45), Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-300, 300),
			Acceleration = Vector3.new(1, -2, 0.6),
		},
	},
	fireflies = {
		box = Vector3.new(110, 22, 110), offset = Vector3.new(0, 2, 0), rate = 22,
		props = {
			Texture = _tV, Color = ColorSequence.new(_bF(220, 255, 130)), LightEmission = 1,
			Size = _tX({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.5), NumberSequenceKeypoint.new(0.7, 0.5), NumberSequenceKeypoint.new(1, 0) }),
			Lifetime = NumberRange.new(5, 8), Speed = NumberRange.new(0.5, 1.5), SpreadAngle = Vector2.new(180, 180),
			Acceleration = Vector3.new(0, 0.2, 0),
		},
	},
}

function _ee.apply(_tZ)
	_ee.restore()
	local _ua = _tC[_tZ]
	if not _ua or _tZ == "Off" then
		return
	end
	_ee.capture()
	local _ub = _ee.saved
	pcall(function()
		_n.ClockTime = _ua.clock
		_n.Ambient = _ua.ambient
		_n.OutdoorAmbient = _ua.ambient
		local _uc = _ub.atmo
		if not _uc or not _uc.Parent then
			_uc = _tO("Atmosphere", _n, { Name = "Lyrics3D_Atmosphere" })
		end
		for _ud, _ue in _ua.atmo do
			_uc[_ud] = _ue
		end
		_ee.tint = _tO("ColorCorrectionEffect", _n, { Name = "Lyrics3D_Tint", TintColor = _ua.tint, Saturation = _ua.saturation, Contrast = 0.04 })
		if _ua.stars and _ub.sky and _ub.sky.Parent then
			_ub.sky.StarCount = _ua.stars
		end
	end)
	_ee.nextFlash = os.clock() + 3
	
	for _uf, _ug in _ua.particles or {} do
		local _uh = _tY[_ug]
		if _uh then
			local _ui = _tO("Part", _eA, {
				Name = "Lyrics3D_" .. _ug, Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
				Transparency = 1, Size = _uh.box, CFrame = CFrame.new(0, -10000, 0),
			})
			local _uj = Instance.new("ParticleEmitter")
			_uj.Shape = Enum.ParticleEmitterShape.Box
			_uj.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			_uj.LightInfluence = 0
			_uj.LockedToPart = false
			for _uk, _ul in _uh.props do
				_uj[_uk] = _ul
			end
			if _ug == "petals" then
				
				_uj.Texture = _ee.image("petal") or _uj.Texture
			end
			_uj.Rate = 0
			_uj.Parent = _ui
			table.insert(_ee.emitters, { part = _ui, emitter = _uj, offset = _uh.offset, rate = _uh.rate })
		end
	end
	if _ua.aurora then
		
		local _um = _tO("Part", _eA, {
			Name = "Lyrics3D_Aurora", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
			Transparency = 1, Size = Vector3.new(1, 1, 1), CFrame = CFrame.new(0, -10000, 0),
		})
		_ee.rig = _um
		for _un = 1, 6 do
			local _uo = -360 + _un * 110
			local _up = Instance.new("Attachment")
			_up.Position = Vector3.new(-520, (_un % 2) * 40, _uo)
			_up.Parent = _um
			local _uq = Instance.new("Attachment")
			_uq.Position = Vector3.new(520, 30 - (_un % 3) * 30, _uo + 80)
			_uq.Parent = _um
			local _ur, _us, _ut = _ua.aurora[1], _ua.aurora[2], _ua.aurora[3]
			local _uu = Instance.new("Beam")
			_uu.Attachment0 = _up
			_uu.Attachment1 = _uq
			_uu.FaceCamera = true
			_uu.Segments = 48
			_uu.Width0 = 150 + _un * 12
			_uu.Width1 = 220 - _un * 8
			_uu.LightEmission = 1
			_uu.LightInfluence = 0
			_uu.Brightness = 2
			_uu.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _un % 2 == 0 and _ur or _ut),
				ColorSequenceKeypoint.new(0.5, _us),
				ColorSequenceKeypoint.new(1, _un % 2 == 0 and _ut or _ur),
			})
			_uu.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.2, 0.62),
				NumberSequenceKeypoint.new(0.5, 0.45),
				NumberSequenceKeypoint.new(0.8, 0.66),
				NumberSequenceKeypoint.new(1, 1),
			})
			_uu.Parent = _um
			table.insert(_ee.beams, { beam = _uu, phase = _un * 1.7 })
		end
	end
	_ee.buildSet(_ua)
end




_ee.set = nil
local function _uv(_uw, _ux, _uy, _uz, _uA, _uB)
	local _uC = Instance.new("Frame")
	_uC.AnchorPoint = Vector2.new(0.5, 0.5)
	_uC.Size = _ux
	_uC.Position = _uy or UDim2.fromScale(0.5, 0.5)
	_uC.BackgroundColor3 = _uz
	_uC.BackgroundTransparency = _uA or 0
	_uC.BorderSizePixel = 0
	_uC.ZIndex = _uB or 1
	_uC.Parent = _uw
	local _uD = Instance.new("UICorner")
	_uD.CornerRadius = UDim.new(0.5, 0)
	_uD.Parent = _uC
	return _uC
end
local function _uE(_uF, _uG, _uH, _uI, _uJ)
	local _uK = Instance.new("UIGradient")
	_uK.Rotation = _uG
	_uK.Color = ColorSequence.new(_uH, _uI)
	if _uJ then
		_uK.Transparency = _uJ
	end
	_uK.Parent = _uF
	return _uK
end


local function _uL(_uM, _uN, _uO, _uP, _uQ, _uR)
	local _uS = 200
	for _uT = 1, _uS do
		local _uU = (_uT / _uS) * math.pi * 2
		local _uV, _uW = math.cos(_uU) * _uO / 2, math.sin(_uU) * _uO * _uP / 2
		local _uX = _uv(_uM, UDim2.fromScale(_uQ, _uQ), UDim2.fromScale(0.5 + _uV, 0.5 + _uW), _uN, _uR, _uW > 0 and 5 or 2)
		_uX.Rotation = 0
	end
end



_ee.IMAGE_IDS = {
	ringed_giant = "", black_hole = "", planet_garden = "", sun_flare = "", retro_sun = "",
	moon_teal = "", moon_pink = "", moon_sakura = "",
}
_ee.imageCache = {}
function _ee.image(_uY)
	local _uZ = _ee.imageCache[_uY]
	if _uZ ~= nil then
		return _uZ or nil
	end
	local _va = _ee.IMAGE_IDS[_uY]
	local _vb = false
	if _va and _va ~= "" then
		_vb = (tonumber(_va) and ("rbxassetid://" .. _va)) or _va
	else
		local _vc = "Lyrics3D/sky/" .. _uY .. ".png"
		local _vd, _ve = pcall(function()
			return _O.ok and _O.exists(_vc) and _eh.asset(_vc) or nil
		end)
		_vb = _vd and _ve or false
	end
	_ee.imageCache[_uY] = _vb
	return _vb or nil
end



_ee.kick = 0
_em("drop", function(_vf)
	_ee.kick = math.max(_ee.kick, math.min(1, _vf or 1))
end)
_em("chorus", function()
	local _vg = _ee.set
	if _vg and #_vg.meteors > 0 then
		
		_vg.meteorBurst = 6
	end
end)
local function _vh(_vi, _vj, _vk, _vl)
	local _vm = Instance.new("ImageLabel")
	_vm.BackgroundTransparency = 1
	_vm.AnchorPoint = Vector2.new(0.5, 0.5)
	_vm.Position = UDim2.fromScale(0.5, 0.5)
	_vm.Size = UDim2.fromScale(_vk or 1, _vk or 1)
	_vm.Image = _vj
	_vm.ZIndex = _vl or 2
	_vm.Parent = _vi
	return _vm
end
function _ee.makeAnimatedBody(_vn, _vo, _vp)
	local _vq = _tO("BillboardGui", _vn.anchor, {
		Name = "Lyrics3D_Body", Adornee = _vn.anchor, LightInfluence = 0, AlwaysOnTop = false, ResetOnSpawn = false,
		Size = UDim2.fromScale(1, 1), MaxDistance = 1e6, Brightness = _vo.brightness or 1.15, ClipsDescendants = false,
	})
	local _vr = { gui = _vq, def = _vo, t = math.random() * 100, layers = {} }
	
	for _vs, _vt in _vo.layers or {} do
		local _vu = _ee.image(_vt.img)
		if _vu then
			local _vv = _vh(_vq, _vu, _vt.scale, (_vt.z or -1) < 0 and 1 or 6)
			_vv.ImageTransparency = 1 - (_vt.alpha or 1)
			table.insert(_vr.layers, { il = _vv, def = _vt })
		end
	end
	
	local _vw = _vo.frames
	if _vw then
		local _vx = {}
		for _vy = 0, _vw.count - 1 do
			local _vz = _ee.image(string.format("%s_f%02d", _vw.name, _vy))
			if not _vz then
				_vx = nil
				break
			end
			local _vA = _vh(_vq, _vz, 1, 2)
			_vA.ImageTransparency = 1
			_vx[_vy + 1] = _vA
		end
		_vr.frames = _vx
	end
	if not _vr.frames then
		_vr.image = _vh(_vq, _vp, 1, 2)
	else
		_vr.image = _vr.frames[1]
	end
	
	if _vo.orbiter then
		local _vB = _ee.image(_vo.orbiter.img)
		if _vB then
			_vr.orbiter = _vh(_vq, _vB, _vo.orbiter.size or 0.06, 1)
		end
	end
	
	if _vo.jets then
		_vr.jets = {}
		for _vC, _vD in { -1, 1 } do
			local _vE = Instance.new("Frame")
			_vE.BorderSizePixel = 0
			_vE.AnchorPoint = Vector2.new(0.5, _vD < 0 and 1 or 0)
			_vE.Position = UDim2.fromScale(0.5, 0.5)
			_vE.Size = UDim2.fromScale(0.012, 0.42)
			_vE.BackgroundColor3 = _vo.jets
			_vE.Rotation = -8
			_vE.ZIndex = 1
			_vE.Parent = _vq
			local _vF = Instance.new("UIGradient")
			_vF.Rotation = 90
			_vF.Transparency = NumberSequence.new(_vD < 0 and {
				NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.7, 0.55), NumberSequenceKeypoint.new(0.92, 0.2), NumberSequenceKeypoint.new(1, 0.6),
			} or {
				NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(0.08, 0.2), NumberSequenceKeypoint.new(0.3, 0.55), NumberSequenceKeypoint.new(1, 1),
			})
			_vF.Parent = _vE
			local _vG = Instance.new("UICorner")
			_vG.CornerRadius = UDim.new(0.5, 0)
			_vG.Parent = _vE
			_vr.jets[_vC] = _vE
		end
	end
	
	if _vo.infall then
		_vr.specks = {}
		for _vH = 1, _vo.infall do
			local _vI = Instance.new("Frame")
			_vI.BorderSizePixel = 0
			_vI.AnchorPoint = Vector2.new(0.5, 0.5)
			_vI.Size = UDim2.fromScale(0.008, 0.008)
			_vI.BackgroundColor3 = Color3.fromRGB(255, 225, 180)
			_vI.ZIndex = 5
			_vI.Parent = _vq
			local _vJ = Instance.new("UICorner")
			_vJ.CornerRadius = UDim.new(0.5, 0)
			_vJ.Parent = _vI
			_vr.specks[_vH] = { f = _vI, r = 0.1 + math.random() * 0.32, a = math.random() * math.pi * 2 }
		end
	end
	return _vr
end

function _ee.animateBody(_vK, _vL, _vM, _vN)
	local _vO = _vK.def
	local _vP = _ee.kick
	_vK.t += _vL * (1 + _vP * 2.5)
	
	local _vQ = _vK.frames
	if _vQ then
		local _vR = #_vQ
		local _vS = (_vK.t / (_vO.frames.period or 6) * _vR) % _vR
		local _vT = math.floor(_vS)
		local _vU = _vS - _vT
		local _vV, _vW = _vQ[_vT + 1], _vQ[(_vT + 1) % _vR + 1]
		if _vK.curA and _vK.curA ~= _vV and _vK.curA ~= _vW then
			_vK.curA.ImageTransparency = 1
		end
		if _vK.curB and _vK.curB ~= _vV and _vK.curB ~= _vW then
			_vK.curB.ImageTransparency = 1
		end
		_vV.ImageTransparency = 0
		_vV.ZIndex = 2
		_vW.ImageTransparency = 1 - _vU
		_vW.ZIndex = 3
		_vK.curA, _vK.curB = _vV, _vW
	end
	for _vX, _vY in _vK.layers do
		local _vZ = _vY.def
		if _vZ.spin then
			_vY.il.Rotation = (_vK.t * _vZ.spin) % 360
		end
		local _wa = (_vZ.scale or 1) * (1 + (_vZ.breathe or 0) * math.sin(_vM * 0.8) + (_vZ.beat or 0) * _vN * 0.15)
		_vY.il.Size = UDim2.fromScale(_wa, _wa)
		_vY.il.ImageTransparency = math.clamp(1 - (_vZ.alpha or 1) - (_vZ.beat or 0) * _vN * 0.4 - _vP * 0.3, 0, 1)
	end
	if _vK.orbiter then
		local _wb = _vO.orbiter
		local _wc = _vK.t * (_wb.speed or 0.25)
		local _wd, _we = math.cos(_wc) * (_wb.rx or 0.44), math.sin(_wc) * (_wb.ry or 0.11)
		local _wf = math.rad(_wb.tilt or -14)
		local _wg, _wh = _wd * math.cos(_wf) - _we * math.sin(_wf), _wd * math.sin(_wf) + _we * math.cos(_wf)
		_vK.orbiter.Position = UDim2.fromScale(0.5 + _wg, 0.5 + _wh)
		_vK.orbiter.ZIndex = math.sin(_wc) > 0 and 7 or 1
		
		local _wi = (_wb.size or 0.06) * (1 + math.sin(_wc) * 0.15)
		_vK.orbiter.Size = UDim2.fromScale(_wi, _wi)
	end
	if _vK.jets then
		for _wj, _wk in _vK.jets do
			local _wl = 0.012 * (1 + _vN * 0.8 + _vP * 1.5) * (0.85 + 0.15 * math.sin(_vM * 7))
			_wk.Size = UDim2.fromScale(_wl, 0.42 * (1 + _vP * 0.25))
			_wk.BackgroundTransparency = math.clamp(0.35 - _vN * 0.25 - _vP * 0.3, 0, 1)
		end
	end
	if _vK.specks then
		local _wm = math.rad(-8)
		for _wn, _wo in _vK.specks do
			
			_wo.a += _vL * 0.35 / math.max(0.05, _wo.r) ^ 1.5 * (1 + _vP * 2)
			_wo.r -= _vL * 0.012 * (1 + _vP * 3)
			if _wo.r < 0.075 then
				_wo.r = 0.3 + math.random() * 0.14
				_wo.a = math.random() * math.pi * 2
			end
			local _wp, _wq = math.cos(_wo.a) * _wo.r, math.sin(_wo.a) * _wo.r * 0.27
			local _wr, _ws = _wp * math.cos(_wm) - _wq * math.sin(_wm), _wp * math.sin(_wm) + _wq * math.cos(_wm)
			_wo.f.Position = UDim2.fromScale(0.5 + _wr, 0.5 + _ws)
			_wo.f.ZIndex = math.sin(_wo.a) > 0 and 5 or 1
			local _wt = math.clamp((_wo.r - 0.075) / 0.06, 0, 1) * math.clamp((0.44 - _wo.r) / 0.08, 0, 1)
			_wo.f.BackgroundTransparency = 1 - _wt * 0.9
		end
	end
end

local function _wu(_wv, _ww)
	local _wx = _ww.img and _ee.image(_ww.img)
	if _wx then
		return _ee.makeAnimatedBody(_wv, _ww, _wx)
	end	local _wy = _tO("BillboardGui", _wv.anchor, {
		Name = "Lyrics3D_Body", Adornee = _wv.anchor, LightInfluence = 0, AlwaysOnTop = false, ResetOnSpawn = false,
		Size = UDim2.fromScale(1, 1), ClipsDescendants = false, MaxDistance = 1e6,
	})
	local _wz = 0.5
	
	local _wA = _uv(_wy, UDim2.fromScale(_wz * 1.9, _wz * 1.9), nil, _ww.glow or _ww.c1, 0.94, 1)
	_uv(_wA, UDim2.fromScale(0.8, 0.8), nil, _ww.glow or _ww.c1, 0.9, 1)
	_uv(_wA, UDim2.fromScale(0.64, 0.64), nil, _ww.glow or _ww.c1, 0.82, 1)
	if _ww.kind == "hole" then
		
		_uL(_wy, _ww.c1, _wz * 2.1, 0.26, 0.035, 0.15)
		_uL(_wy, _ww.c2, _wz * 1.7, 0.26, 0.018, 0.1)
		local _wB = _uv(_wy, UDim2.fromScale(_wz, _wz), nil, _bF(0, 0, 0), 0, 3)
		local _wC = Instance.new("UIStroke")
		_wC.Color, _wC.Thickness, _wC.Transparency = _ww.c2, 4, 0.1
		_wC.Parent = _wB
	elseif _ww.kind == "retro" then
		
		local _wD = _uv(_wy, UDim2.fromScale(_wz * 1.4, _wz * 1.4), nil, _dJ, 0, 3)
		_uE(_wD, 90, _ww.c1, _ww.c2, NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.52, 0),
			NumberSequenceKeypoint.new(0.521, 1), NumberSequenceKeypoint.new(0.55, 1), NumberSequenceKeypoint.new(0.551, 0),
			NumberSequenceKeypoint.new(0.63, 0), NumberSequenceKeypoint.new(0.631, 1), NumberSequenceKeypoint.new(0.67, 1), NumberSequenceKeypoint.new(0.671, 0),
			NumberSequenceKeypoint.new(0.74, 0), NumberSequenceKeypoint.new(0.741, 1), NumberSequenceKeypoint.new(0.79, 1), NumberSequenceKeypoint.new(0.791, 0),
			NumberSequenceKeypoint.new(0.85, 0), NumberSequenceKeypoint.new(0.851, 1), NumberSequenceKeypoint.new(0.91, 1), NumberSequenceKeypoint.new(0.911, 0),
			NumberSequenceKeypoint.new(1, 0),
		}))
	else
		
		local _wE = _uv(_wy, UDim2.fromScale(_wz, _wz), nil, _dJ, 0, 3)
		_uE(_wE, _ww.kind == "sun" and 90 or 35, _ww.c1, _ww.c2)
		if _ww.kind ~= "sun" then
			
			local _wF = _uv(_wE, UDim2.fromScale(1, 1), nil, _bF(0, 0, 0), 0, 4)
			_uE(_wF, 35, _dJ, _dJ, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 0.9), NumberSequenceKeypoint.new(1, 0.25) }))
		end
		if _ww.craters then
			for _wG = 1, 5 do
				local _wH = 0.1 + (_wG % 3) * 0.06
				_uv(_wE, UDim2.fromScale(_wH, _wH), UDim2.fromScale(0.25 + (_wG * 0.37) % 0.55, 0.25 + (_wG * 0.23) % 0.5), _bF(0, 0, 0), 0.88, 3)
			end
		end
		if _ww.ring then
			_uL(_wy, _ww.ring, _wz * 2, 0.22, 0.028, 0.2)
			_uL(_wy, _ww.ring, _wz * 1.72, 0.22, 0.016, 0.45)
		end
	end
	return { gui = _wy, def = _ww, glow = _wA }
end
local function _wI(_wJ, _wK)
	local _wL = _tO("Part", _eA, {
		Name = "Lyrics3D_Grid", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
		Transparency = 1, Size = Vector3.new(480, 0.05, 480), CFrame = CFrame.new(0, -10000, 0),
	})
	local _wM = Instance.new("SurfaceGui")
	_wM.Face = Enum.NormalId.Top
	_wM.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_wM.CanvasSize = Vector2.new(2400, 2400)
	_wM.LightInfluence = 0
	_wM.Brightness = 1.3
	_wM.MaxDistance = 2000
	_wM.Parent = _wL
	local _wN = 30
	for _wO = 0, _wN do
		for _wP, _wQ in { true, false } do
			local _wR = Instance.new("Frame")
			_wR.BorderSizePixel = 0
			_wR.BackgroundColor3 = _wK
			if _wQ then
				_wR.Size = UDim2.new(0, 2, 1, 0)
				_wR.Position = UDim2.new(_wO / _wN, -1, 0, 0)
			else
				_wR.Size = UDim2.new(1, 0, 0, 2)
				_wR.Position = UDim2.new(0, 0, _wO / _wN, -1)
			end
			_uE(_wR, _wQ and 90 or 0, _wK, _wK, NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.45), NumberSequenceKeypoint.new(0.7, 0.45), NumberSequenceKeypoint.new(1, 1),
			}))
			_wR.Parent = _wM
		end
	end
	return { part = _wL, cell = 480 / _wN }
end

local _wS = {
	lanterns = { count = 64, up = 2.2, size = { 1.7, 2.8 }, sway = 0.6 },
	hearts = { count = 54, up = 1.6, size = { 1.6, 2.6 }, sway = 1, glyphs = { "♥" } },
	notes = { count = 56, up = -2.4, size = { 1.8, 2.8 }, sway = 0.8, glyphs = { "♪", "♫", "♩", "♬" } },
	jellies = { count = 46, up = 0.8, size = { 1.8, 3.4 }, sway = 0.5 },
}
local function _wT(_wU, _wV, _wW)
	local _wX = _wS[_wV]
	if not _wX then
		return
	end
	for _wY = 1, _wX.count do
		local _wZ = _tO("BillboardGui", _wU.anchor, {
			Name = "Lyrics3D_Float", Adornee = _wU.anchor, LightInfluence = 0, AlwaysOnTop = false, ResetOnSpawn = false,
			Size = UDim2.fromScale(2, 2), MaxDistance = 400,
		})
		local _xa = _wW[(_wY - 1) % #_wW + 1]
		local _xb
		if _wX.glyphs then
			_xb = Instance.new("TextLabel")
			_xb.BackgroundTransparency = 1
			_xb.Size = UDim2.fromScale(1, 1)
			_xb.Text = _wX.glyphs[(_wY - 1) % #_wX.glyphs + 1]
			_xb.TextScaled = true
			_xb.TextColor3 = _xa
			_xb.TextStrokeTransparency = 0.6
			_xb.TextStrokeColor3 = _xa
			_xb.Font = Enum.Font.GothamBold
			_xb.Parent = _wZ
		elseif _wV == "lanterns" then
			
			_xb = Instance.new("Frame")
			_xb.AnchorPoint = Vector2.new(0.5, 0.5)
			_xb.Position = UDim2.fromScale(0.5, 0.5)
			_xb.Size = UDim2.fromScale(0.62, 0.9)
			_xb.BackgroundColor3 = _dJ
			_xb.BorderSizePixel = 0
			_xb.Parent = _wZ
			local _xc = Instance.new("UICorner")
			_xc.CornerRadius = UDim.new(0.3, 0)
			_xc.Parent = _xb
			_uE(_xb, 90, _xa, _xa:Lerp(_bF(120, 30, 0), 0.5))
			_uv(_xb, UDim2.fromScale(0.5, 0.4), UDim2.fromScale(0.5, 0.45), _bF(255, 250, 220), 0.3, 2)
			_uv(_wZ, UDim2.fromScale(1.3, 1.3), nil, _xa, 0.94, 0)
			_uv(_wZ, UDim2.fromScale(0.95, 0.95), nil, _xa, 0.9, 0)
		else
			
			_xb = _uv(_wZ, UDim2.fromScale(0.7, 0.7), nil, _dJ, 0.15, 2)
			_uE(_xb, 90, _dJ, _xa)
			_uv(_wZ, UDim2.fromScale(1.3, 1.3), nil, _xa, 0.93, 1)
		end
		local _xd = _wX.size[1] + math.random() * (_wX.size[2] - _wX.size[1])
		_wZ.Size = UDim2.fromScale(_xd, _xd)
		table.insert(_wU.floaters, { gui = _wZ, def = _wX, pos = nil, phase = math.random() * 10, speed = 0.6 + math.random() * 0.8 })
	end
end

local function _xe(_xf, _xg, _xh, _xi)
	local _xj = Instance.new("Attachment")
	_xj.Parent = _xf.rig
	local _xk = Instance.new("Attachment")
	_xk.Parent = _xf.rig
	local _xl = Instance.new("Beam")
	_xl.Attachment0, _xl.Attachment1 = _xj, _xk
	_xl.FaceCamera = true
	_xl.LightEmission = 1
	_xl.LightInfluence = 0
	_xl.Width0, _xl.Width1 = _xh, _xi
	_xl.Color = ColorSequence.new(_xg)
	_xl.Enabled = false
	_xl.Parent = _xf.rig
	return { a0 = _xj, a1 = _xk, beam = _xl }
end

function _ee.buildSet(_xm)
	if not (_xm.bodies or _xm.grid or _xm.meteors or _xm.floaters or _xm.bolts or _xm.searchlights or _xm.clouds) then
		return
	end
	local _xn = workspace.CurrentCamera
	local _xo = _xn and _xn.CFrame.LookVector or Vector3.new(0, 0, -1)
	local _xp = { bodies = {}, floaters = {}, meteors = {}, bolts = {}, lights = {}, p = _xm, baseYaw = math.atan2(-_xo.X, -_xo.Z) }
	_ee.set = _xp
	_xp.anchor = _tO("Part", _eA, {
		Name = "Lyrics3D_SkyAnchor", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
		Transparency = 1, Size = Vector3.one, CFrame = CFrame.new(),
	})
	_xp.rig = _tO("Part", _eA, {
		Name = "Lyrics3D_SkyRig", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
		Transparency = 1, Size = Vector3.one, CFrame = CFrame.new(),
	})
	for _xq, _xr in _xm.bodies or {} do
		local _xs = _wu(_xp, _xr)
		table.insert(_xp.bodies, _xs)
		
		if _xr.shafts then
			_xs.shafts = {}
			for _xt = 1, 3 do
				local _xu = _xe(_xp, _xr.glow or _xr.c1, 46, 12)
				_xu.beam.Segments = 2
				_xu.beam.Brightness = 1.2
				_xu.beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.88), NumberSequenceKeypoint.new(0.85, 0.9), NumberSequenceKeypoint.new(1, 1) })
				_xu.beam.Enabled = true
				_xu.phase = _xt * 2.1
				_xs.shafts[_xt] = _xu
			end
		end
		
		if _xr.petals then
			local _xv = _tO("Part", _eA, {
				Name = "Lyrics3D_MoonPetals", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
				Transparency = 1, Size = Vector3.new(70, 1, 50), CFrame = CFrame.new(0, -10000, 0),
			})
			local _xw = Instance.new("ParticleEmitter")
			_xw.Shape = Enum.ParticleEmitterShape.Box
			_xw.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			_xw.Texture = _ee.image("petal") or "rbxasset://textures/particles/smoke_main.dds"
			_xw.Color = ColorSequence.new(_dJ, _bF(255, 225, 238))
			_xw.LightEmission = 0.25
			_xw.LightInfluence = 0
			_xw.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.38), NumberSequenceKeypoint.new(1, 0.3) })
			_xw.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.08, 0.05), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1) })
			_xw.Lifetime = NumberRange.new(9, 14)
			_xw.Speed = NumberRange.new(1.5, 3.5)
			_xw.SpreadAngle = Vector2.new(50, 50)
			_xw.Rotation = NumberRange.new(0, 360)
			_xw.RotSpeed = NumberRange.new(-140, 140)
			_xw.Drag = 0.4
			_xw.Rate = 0
			_xw.Parent = _xv
			_xs.petals = { part = _xv, emitter = _xw }
		end
	end
	if _xm.grid then
		_xp.grid = _wI(_xp, _xm.grid)
	end
	if _xm.floaters then
		_wT(_xp, _xm.floaters, _xm.floatColors or { _xm.accent })
	end
	if _xm.meteors then
		for _xx = 1, 5 do
			local _xy = _xe(_xp, _dJ, 2.4, 0)
			_xy.beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
			_xy.beam.Color = ColorSequence.new(_dJ, _xm.accent)
			_xy.t0 = -1
			_xp.meteors[_xx] = _xy
		end
		_xp.nextMeteor = os.clock() + 1
	end
	if _xm.bolts then
		for _xz = 1, 8 do
			local _xA = _xe(_xp, _xm.bolts, 1.6, 1.6)
			_xA.beam.Brightness = 6
			_xp.bolts[_xz] = _xA
		end
		_xp.boltUntil = 0
		_xp.lastFlashAt = _ee.nextFlash
	end
	if _xm.searchlights then
		for _xB = 1, 4 do
			local _xC = _xe(_xp, _xm.searchlights[(_xB - 1) % #_xm.searchlights + 1], 5, 46)
			_xC.beam.Brightness = 1.6
			_xC.beam.Segments = 2
			_xC.beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.75, 0.8), NumberSequenceKeypoint.new(1, 1) })
			_xC.beam.Enabled = true
			_xC.phase = _xB * 1.7
			_xp.lights[_xB] = _xC
		end
	end
	if _xm.clouds then
		
		local _xD = workspace.Terrain:FindFirstChildOfClass("Clouds")
		if _xD then
			_xp.cloudSaved = { obj = _xD, Cover = _xD.Cover, Density = _xD.Density, Color = _xD.Color, Enabled = _xD.Enabled }
		else
			_xD = _tO("Clouds", workspace.Terrain, { Name = "Lyrics3D_Clouds" })
		end
		pcall(function()
			_xD.Enabled = true
			_xD.Cover = _xm.clouds.cover
			_xD.Density = _xm.clouds.density
			_xD.Color = _xm.clouds.color
		end)
	end
end

function _ee.clearSet()
	local _xE = _ee.set
	_ee.set = nil
	local _xF = _xE and _xE.cloudSaved
	if _xF and _xF.obj.Parent then
		pcall(function()
			_xF.obj.Cover, _xF.obj.Density, _xF.obj.Color, _xF.obj.Enabled = _xF.Cover, _xF.Density, _xF.Color, _xF.Enabled
		end)
	end
end

local function _xG(_xH, _xI)
	local _xJ = math.cos(math.rad(_xI))
	return Vector3.new(-math.sin(_xH) * _xJ, math.sin(math.rad(_xI)), -math.cos(_xH) * _xJ)
end

function _ee.updateSet(_xK, _xL, _xM)
	local _xN = _ee.set
	local _xO = workspace.CurrentCamera
	if not _xN or not _xO then
		return
	end
	local _xP = _xN.p
	local _xQ = _xO.CFrame.Position
	
	local _xR = 900
	for _xS, _xT in _xN.bodies do
		local _xU = _xT.def
		local _xV = _xG(_xN.baseYaw + math.rad(_xU.yaw or 0), _xU.pitch or 20)
		local _xW = 1 + (_xU.pulse and _xM * 0.04 or 0)
		_xT.gui.StudsOffsetWorldSpace = _xQ + _xV * _xR
		_xT.dir = _xV
		local _xX = Vector3.new(_xV.X, 0, _xV.Z)
		_xX = _xX.Magnitude > 1e-3 and _xX.Unit or Vector3.new(0, 0, -1)
		local _xY = Vector3.new(-_xX.Z, 0, _xX.X)
		if _xT.shafts then
			local _xZ = _dX.feetY and _dX.feetY() or (_xQ.Y - 5)
			for _ya, _yb in _xT.shafts do
				local _yc = math.sin(_xL * 0.25 + _yb.phase) * 10
				_yb.a0.WorldPosition = _xQ + _xV * 320
				_yb.a1.WorldPosition = Vector3.new(_xQ.X, _xZ, _xQ.Z) + _xX * (18 + _ya * 14) + _xY * ((_ya - 2) * 16 + _yc)
				_yb.beam.Brightness = 1.1 + _xM * 0.6
			end
		end
		if _xT.petals then
			_xT.petals.part.CFrame = CFrame.new(_xQ + _xX * 30 + Vector3.new(0, 26, 0))
			_xT.petals.emitter.Acceleration = -_xX * 1.4 + Vector3.new(0, -0.9, 0) + _xY * math.sin(_xL * 0.3) * 0.6
			_xT.petals.emitter.Rate = (_dO.skyParticles and 34 * _dO.particleRate or 0)
		end		if _xT.image then
			
			local _yd = 2 * _xR * math.tan(math.rad(_xU.span or 30) / 2)
			_xT.gui.Size = UDim2.fromScale(_yd * _xW, _yd * _xW)
			_xT.gui.Brightness = (_xU.brightness or 1.15) + (_xU.pulse and _xM * 0.35 or 0) + _ee.kick * 0.8
			_ee.animateBody(_xT, _xK, _xL, _xM)
		else
			local _ye = 2 * _xR * math.tan(math.rad(_xU.size or 12) / 2) * 2
			_xT.gui.Size = UDim2.fromScale(_ye * _xW, _ye * _xW)
			_xT.glow.BackgroundTransparency = 0.94 - _xM * 0.04
		end
	end
	
	if _xN.grid then
		local _yf = _xN.grid
		local _yg = _dX.feetY and _dX.feetY() or (_xQ.Y - 5)
		local _yh = (_xL * 6) % _yf.cell
		_yf.part.CFrame = CFrame.new(math.floor(_xQ.X / _yf.cell) * _yf.cell, _yg + 0.04, math.floor(_xQ.Z / _yf.cell) * _yf.cell + _yh)
	end
	
	for _yi, _yj in _xN.floaters do
		local _yk = _yj.def
		if not _yj.pos or (_yj.pos - _xQ).Magnitude > 90 or (_yk.up > 0 and _yj.pos.Y > _xQ.Y + 42) or (_yk.up < 0 and _yj.pos.Y < _xQ.Y - 12) then
			
			local _yl = _xO.CFrame.LookVector
			local _ym = math.atan2(_yl.Z, _yl.X)
			local _yn = math.random() < 0.75 and (_ym + (math.random() - 0.5) * 2.2) or (math.random() * math.pi * 2)
			local _yo = 22 + math.random() * 55
			local _yp = _yk.up > 0 and (_xQ.Y - 1 + math.random() * (_yj.pos and 6 or 40)) or (_xQ.Y + 30 + math.random() * (_yj.pos and 10 or 30))
			_yj.pos = Vector3.new(_xQ.X + math.cos(_yn) * _yo, _yp, _xQ.Z + math.sin(_yn) * _yo)
		end
		local _yq = math.sin(_xL * 0.8 + _yj.phase) * _yk.sway
		_yj.pos += Vector3.new(_yq * _xK, _yk.up * _yj.speed * _xK * (1 + _xM * 0.6), math.cos(_xL * 0.6 + _yj.phase) * _yk.sway * _xK)
		_yj.gui.StudsOffsetWorldSpace = _yj.pos
	end
	
	if #_xN.meteors > 0 then
		if _xL >= _xN.nextMeteor or (_xN.meteorBurst or 0) > 0 then
			if (_xN.meteorBurst or 0) > 0 then
				_xN.meteorBurst -= 1
			end
			_xN.nextMeteor = _xL + (_xP.meteors == "lots" and 0.35 or 1.4) + math.random() * (_xP.meteors == "lots" and 0.9 or 3)
			for _yr, _ys in _xN.meteors do
				if _ys.t0 < 0 then
					local _yt = _xN.baseYaw + (math.random() - 0.5) * math.pi * 1.4
					_ys.start = _xQ + _xG(_yt, 25 + math.random() * 35) * 600
					local _yu = Vector3.new(math.cos(_yt), 0, -math.sin(_yt)) * (math.random() < 0.5 and -1 or 1)
					_ys.vel = (_yu + Vector3.new(0, -0.45, 0)).Unit * (420 + math.random() * 260)
					_ys.t0 = _xL
					_ys.life = 0.7 + math.random() * 0.5
					_ys.beam.Enabled = true
					break
				end
			end
		end
		for _yv, _yw in _xN.meteors do
			if _yw.t0 >= 0 then
				local _yx = _xL - _yw.t0
				if _yx > _yw.life then
					_yw.t0 = -1
					_yw.beam.Enabled = false
				else
					local _yy = _yw.start + _yw.vel * _yx
					_yw.a0.WorldPosition = _yy
					_yw.a1.WorldPosition = _yy - _yw.vel * math.min(_yx, 0.18)
					_yw.beam.Brightness = 4 * (1 - _yx / _yw.life)
				end
			end
		end
	end
	
	if #_xN.bolts > 0 then
		if _ee.nextFlash ~= _xN.lastFlashAt then
			_xN.lastFlashAt = _ee.nextFlash
			_xN.boltUntil = _xL + 0.22
			local _yz = _xN.baseYaw + (math.random() - 0.5) * math.pi
			local _yA = _xQ + _xG(_yz, 40) * 500
			local _yB = (_yA.Y - _xQ.Y + 20) / #_xN.bolts
			for _yC, _yD in _xN.bolts do
				local _yE = _yA + Vector3.new((math.random() - 0.5) * 50, -_yB, (math.random() - 0.5) * 50)
				_yD.a0.WorldPosition = _yA
				_yD.a1.WorldPosition = _yE
				_yD.beam.Enabled = true
				_yA = _yE
			end
		elseif _xL > _xN.boltUntil and _xN.bolts[1].beam.Enabled then
			for _yF, _yG in _xN.bolts do
				_yG.beam.Enabled = false
			end
		end
	end
	
	for _yH, _yI in _xN.lights do
		local _yJ = (_yH - 2.5) * 140
		local _yK = _xG(_xN.baseYaw, 0)
		local _yL = Vector3.new(-_yK.Z, 0, _yK.X)
		local _yM = _xQ + _yK * 320 + _yL * _yJ - Vector3.new(0, 40, 0)
		local _yN = _yM + Vector3.new(0, 420, 0) + _yL * math.sin(_xL * 0.5 + _yI.phase) * 220 + _yK * math.cos(_xL * 0.4 + _yI.phase) * 120
		_yI.a0.WorldPosition = _yM
		_yI.a1.WorldPosition = _yN
		_yI.beam.Brightness = 1.4 + _xM * 2
	end
end

local _yO = 0
function _ee.update(_yP, _yQ)
	local _yR = _tC[_dO.sky]
	if not _yR or _dO.sky == "Off" or not _ee.saved then
		return
	end
	_yO += _yP
	if _yO > 1 then
		
		_yO = 0
		if math.abs(_n.ClockTime - _yR.clock) > 0.05 then
			pcall(function()
				_n.ClockTime = _yR.clock
			end)
		end
	end
	local _yS = if _dO.skyBeat then _dZ.beat else 0
	_ee.updateSet(_yP, _yQ, _yS)
	local _yT = _ee.rig
	local _yU = workspace.CurrentCamera
	if _yT and _yU then
		local _yV = _yU.CFrame.Position
		_yT.CFrame = CFrame.new(_yV.X, _yV.Y + 280, _yV.Z)
		for _yW, _yX in _ee.beams do
			_yX.beam.CurveSize0 = math.sin(_yQ * 0.25 + _yX.phase) * 140
			_yX.beam.CurveSize1 = math.cos(_yQ * 0.21 + _yX.phase) * 140
			_yX.beam.Brightness = 2 + _yS * 2.5
		end
	end
	if _yU and #_ee.emitters > 0 then
		local _yY = _yU.CFrame.Position
		local _yZ = if _dO.skyParticles then _dO.particleRate else 0
		for _za, _zb in _ee.emitters do
			_zb.part.CFrame = CFrame.new(_yY + _zb.offset)
			local _zc = _zb.rate * _yZ
			if _zb.emitter.Rate ~= _zc then
				_zb.emitter.Rate = _zc
			end
		end
	end
	
	if _yR.lightning and _yQ >= _ee.nextFlash then
		_ee.flash = 1
		_ee.nextFlash = _yQ + 4 + math.random() * 9
	end
	_ee.flash *= math.exp(-_yP * 9)
	local _zd = _ee.tint
	if _zd and _zd.Parent then
		_zd.Brightness = _ee.flash * 0.55 + _yS * 0.05
	end
end
end


function _eg.colors()
	if _dO.coverColors and _ek.c1 then
		return _ek.c1, _ek.c2 or _ek.c1
	end
	if _dO.matchSky then
		local _ze = _tC[_dO.sky]
		local _zf = (_ze and _ze.accent) or _n.OutdoorAmbient:Lerp(_dJ, 0.65)
		return _zf, _zf:Lerp(_dJ, 0.45)
	end
	return _dO.textColor, _dO.color2
end

function _eg.apply(_zg)
	local _zh = _dw[_zg]
	if not _zh then
		return
	end
	_ex("font", _zh.font)
	_ex("textColor", _zh.color)
	_ex("useGradient", _zh.color2 ~= nil)
	if _zh.color2 then
		_ex("color2", _zh.color2)
	end
	_ex("outline", _zh.outline ~= nil)
	if _zh.outline then
		_ex("outlineColor", _zh.outline)
	end
	_ex("glow", _zh.glow == true)
	_ex("shadowColor", _zh.shadow or _bF(12, 12, 18))
	_ex("shadowOffset", _zh.shadowOffset or 4)
	_ex("textTransparency", _zh.transparency or 0)
	_ex("rainbow", _zh.rainbow == true)
	_ex("shimmer", _zh.shimmer == true)
	_ex("wobble", _zh.wobble == true)
	_ex("highlightSung", _zh.highlight ~= nil)
	if _zh.highlight then
		_ex("highlightColor", _zh.highlight)
	end
	_ex("look", _zg)
end







do
local _zi = {}
local _zj = {}
local _zk = {}
local _zl = { eye = nil, dir = nil, camDir = nil }
local _zm = nil

local function _zn(_zo)
	local _zp = _zo.LookVector
	local _zq = Vector3.new(_zp.X, 0, _zp.Z)
	if _zq.Magnitude < 1e-3 then
		return Vector3.new(0, 0, -1)
	end
	return _zq.Unit
end

local function _zr()
	local _zs = _o.Character
	local _zt = _zs and _zs:FindFirstChild("HumanoidRootPart")
	if _zt then
		_zm = _zt.CFrame
	end
	return _zm
end

function _zl.update(_zu, _zv)
	local _zw = _zr()
	local _zx = (_zw and _zw.Position or _zv.CFrame.Position) + _dI * 1.5
	_zl.eye = _zl.eye and _zl.eye:Lerp(_zx, 1 - math.exp(-8 * _zu)) or _zx
	local _zy = _zn(_zv.CFrame)
	_zl.camDir = _zy
	
	local _zz = math.asin(math.clamp(_zv.CFrame.LookVector.Y, -1, 1))
	_zl.pitch = _zl.pitch and _Z(_zl.pitch, _zz, 1 - math.exp(-5 * _zu)) or _zz
	
	
	_zl.camPos = _zv.CFrame.Position
	local _zA = math.atan2(-_zy.X, -_zy.Z)
	local _zB = math.clamp(_zz + math.rad(10), math.rad(-20), math.rad(70))
	if _zl.skyYaw == nil then
		_zl.skyYaw, _zl.skyTilt = _zA, _zB
	else
		local _zC = 1 - math.exp(-2.2 * _zu)
		local _zD = (_zA - _zl.skyYaw + math.pi) % (2 * math.pi) - math.pi
		_zl.skyYaw += _zD * _zC
		_zl.skyTilt = _Z(_zl.skyTilt, _zB, _zC)
	end
	if not _zl.dir then
		_zl.dir = _zy
	elseif _dO.followView then
		local _zE = _zl.dir:Lerp(_zy, 1 - math.exp(-4 * _zu))
		_zl.dir = _zE.Magnitude > 1e-3 and _zE.Unit or _zy
	end
end

function _dX.pinHere()
	local _zF = workspace.CurrentCamera
	if not _zF then
		return
	end
	local _zG = _zr()
	_dR.fixedEye = (_zG and _zG.Position or _zF.CFrame.Position) + _dI * 1.5
	_dR.fixedDir = _zn(_zF.CFrame)
	_eb.schedule()
end

local function _zH()
	if #_zi >= _dM then
		return nil
	end
	local _zI = Instance.new("Part")
	_zI.Name = "LyricWord"
	_zI.Anchored = true
	_zI.CanCollide = false
	_zI.CanQuery = false
	_zI.CanTouch = false
	_zI.CastShadow = false
	_zI.Transparency = 1
	_zI.Size = Vector3.new(1, 1, 0.05)
	_zI.CFrame = CFrame.new(0, -10000, 0)
	_zI.Parent = _eA

	local _zJ = Instance.new("SurfaceGui")
	_zJ.Face = Enum.NormalId.Front
	_zJ.Adornee = _zI
	_zJ.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_zJ.CanvasSize = Vector2.new(200, _dK)
	_zJ.LightInfluence = 0
	_zJ.AlwaysOnTop = false
	_zJ.Enabled = false
	_zJ.Parent = _zI

	local function _zK(_zL)
		local _zM = Instance.new("TextLabel")
		_zM.BackgroundTransparency = 1
		_zM.Size = UDim2.fromScale(1, 1)
		_zM.TextSize = _dL
		_zM.TextXAlignment = Enum.TextXAlignment.Center
		_zM.TextYAlignment = Enum.TextYAlignment.Center
		_zM.Text = ""
		_zM.ZIndex = _zL
		_zM.Parent = _zJ
		return _zM
	end
	local _zN = _zK(1)
	local _zO = _zK(2)
	local _zP = Instance.new("UIStroke")
	_zP.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	_zP.LineJoinMode = Enum.LineJoinMode.Round
	_zP.Enabled = false
	_zP.Parent = _zO
	local _zQ = Instance.new("UIGradient")
	_zQ.Rotation = 90
	_zQ.Enabled = false
	_zQ.Parent = _zO

	local _zR = { part = _zI, sg = _zJ, label = _zO, shadow = _zN, stroke = _zP, grad = _zQ, state = "free", styleVer = -1, cw = 0 }
	table.insert(_zi, _zR)
	return _zR
end

local function _zS()
	for _zT, _zU in _zi do
		if _zU.state == "free" then
			return _zU
		end
	end
	local _zV = _zH()
	if _zV then
		return _zV
	end
	local _zW
	for _zX, _zY in _zi do
		if _zY.state == "out" and (not _zW or _zY.tOut < _zW.tOut) then
			_zW = _zY
		end
	end
	return _zW
end

local function _zZ(_Aa)
	_Aa.state = "free"
	_Aa.key = nil
	_Aa.spec = nil
	_Aa.sg.Enabled = false
	_Aa.part.CFrame = CFrame.new(0, -10000, 0)
	
	if _dX.depthHide then
		_dX.depthHide(_Aa)
	end
end


local _Ab = _dL / 76
local _Ac = Color3.fromRGB(205, 205, 215)
local function _Ad(_Ae)
	_Ae.styleVer = _dS.version
	_Ae.hl = nil
	_Ae.hue = nil
	_Ae.bad = nil
	_Ae.singer = nil
	local _Af = _dt(_dO.font)
	_Ae.label.FontFace = _Af
	_Ae.shadow.FontFace = _Af
	local _Ag, _Ah = _eg.colors()
	local _Ai = _Ae.grad
	if _dO.shimmer then
		
		local _Aj = _dO.rainbow and _Ac or _Ag
		local _Ak = _dO.rainbow and _Ac or (_dO.useGradient and _Ah or _Ag)
		_Ae.label.TextColor3 = _dO.rainbow and _Ag or _dJ
		_Ai.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, _Aj), ColorSequenceKeypoint.new(0.42, _Aj), ColorSequenceKeypoint.new(0.5, _dJ),
			ColorSequenceKeypoint.new(0.58, _Ak), ColorSequenceKeypoint.new(1, _Ak),
		})
		_Ai.Rotation = 20
		_Ai.Enabled = true
	elseif _dO.useGradient and not _dO.rainbow then
		_Ae.label.TextColor3 = _dJ
		_Ai.Color = ColorSequence.new(_Ag, _Ah)
		_Ai.Rotation = 90
		_Ai.Offset = Vector2.zero
		_Ai.Enabled = true
	else
		_Ae.label.TextColor3 = _Ag
		_Ai.Enabled = false
	end
	_Ae.stroke.Enabled = _dO.outline or _dO.glow
	_Ae.stroke.Color = _dO.outline and _dO.outlineColor or _Ag
	_Ae.stroke.Thickness = (_dO.glow and math.max(7, _dO.outlineSize * 2) or _dO.outlineSize) * _Ab
	_Ae.shadow.Visible = _dO.shadow
	_Ae.shadow.TextColor3 = _dO.shadowColor
	_Ae.shadow.Position = UDim2.fromOffset(_dO.shadowOffset * 0.6 * _Ab, _dO.shadowOffset * _Ab)
	_Ae.sg.MaxDistance = if _dO.display == "Skybox" then 1e6 else _dO.maxDistance * ((_dO.display == "Sky" or _dO.display == "Cinema") and 4 or 1)
	_Ae.measured = nil
end


local function _Al(_Am, _An, _Ao)
	
	if _An.bad then
		if _Am.bad ~= true then
			_Am.bad = true
			_Am.hl = nil
			_Am.hue = nil
			_Am.grad.Enabled = false
			_Am.label.TextColor3 = _bJ.RED
			_Am.stroke.Color = _dO.outline and _bF(70, 0, 0) or _bJ.RED
		end
		return
	end
	if _Am.bad then
		_Ad(_Am)
	end
	
	if _An.singer and not _An.hl then
		if _Am.singer ~= _An.singer or _Am.hl then
			_Am.singer = _An.singer
			_Am.hl = nil
			_Am.hue = nil
			_Am.grad.Enabled = false
			_Am.label.TextColor3 = _An.singer
			if not _dO.outline then
				_Am.stroke.Color = _An.singer
			end
		end
		return
	end
	if _Am.singer and not _An.singer then
		_Ad(_Am)
	end
	if _An.hl then
		_Am.singer = nil
		if _Am.hl ~= true then
			_Am.hl = true
			_Am.hue = nil
			_Am.grad.Enabled = false
			_Am.label.TextColor3 = _dO.highlightColor
			if not _dO.outline then
				_Am.stroke.Color = _dO.highlightColor
			end
		end
		return
	end
	if _Am.hl then
		_Ad(_Am)
	end
	if _dO.rainbow then
		local _Ap = _bj((_Ao * 0.12 + (_Am.s or 0) * 0.012) % 1, 0.005)
		if _Am.hue ~= _Ap then
			_Am.hue = _Ap
			local _Aq = Color3.fromHSV(_Ap, 0.6, 1)
			_Am.label.TextColor3 = _Aq
			if not _dO.outline then
				_Am.stroke.Color = _Aq
			end
		end
	end
	if _dO.shimmer then
		_Am.grad.Offset = Vector2.new(((_Ao * 0.45 + (_Am.s or 0) * 0.01) % 2.6) - 1.3, 0)
	end
end

local _Ar = {}
local function _As(_At)
	local _Au = _Ar[_At]
	if not _Au then
		_Au = { s = 0, e = 0, text = _At, words = _bB(_At), isCard = true }
		_Ar[_At] = _Au
	end
	return _Au
end

local function _Av(_Aw, _Ax)
	local _Ay, _Az = math.cos(_Ax), math.sin(_Ax)
	return Vector3.new(_Aw.X * _Ay + _Aw.Z * _Az, 0, -_Aw.X * _Az + _Aw.Z * _Ay)
end


_dY.HOOKS = {
	yeah = true, yea = true, oh = true, ooh = true, oooh = true, woah = true, whoa = true, hey = true, ayy = true, ay = true,
	uh = true, huh = true, la = true, na = true, baby = true, go = true, yo = true, wow = true, ah = true, yah = true, skrt = true,
}


_dX.NOTE_INK = Color3.fromRGB(38, 34, 48)
_dX.notesWanted = {}
do
	local _AA = {}
	local _AB = { Color3.fromRGB(255, 236, 140), Color3.fromRGB(255, 190, 205), Color3.fromRGB(170, 230, 255), Color3.fromRGB(190, 245, 175), Color3.fromRGB(255, 205, 150) }
	local function _AC(_AD)
		local _AE = Instance.new("Part")
		_AE.Name = "LyricNote"
		_AE.Anchored, _AE.CanCollide, _AE.CanQuery, _AE.CanTouch, _AE.CastShadow = true, false, false, false, false
		_AE.Material = Enum.Material.SmoothPlastic
		local _AF = 0
		for _AG = 1, #_AD do
			_AF = (_AF * 31 + _AD:byte(_AG)) % 997
		end
		_AE.Color = _AB[_AF % #_AB + 1]
		_AE.Parent = _eA
		local _AH = Instance.new("Part")
		_AH.Name = "LyricNoteTape"
		_AH.Anchored, _AH.CanCollide, _AH.CanQuery, _AH.CanTouch, _AH.CastShadow = true, false, false, false, false
		_AH.Material = Enum.Material.SmoothPlastic
		_AH.Color = Color3.fromRGB(245, 245, 235)
		_AH.Parent = _eA
		return { paper = _AE, tape = _AH }
	end
	function _dX.updateNotes()
		for _AI, _AJ in _dX.notesWanted do
			local _AK = _AA[_AI] or _AC(_AI)
			_AA[_AI] = _AK
			
			local _AL = _X(_AJ.age / 0.22) - 1
			local _AM = 1 + 0.3 * (1 - (1 + 2.70158 * _AL ^ 3 + 1.70158 * _AL ^ 2))
			local _AN, _AO = _AJ.w * _AM, _AJ.h * _AM
			
			local _AP = (1 - _AJ.f) ^ 1.5
			local _AQ = _AJ.frame.plane * CFrame.new(0, _AO / 2, 0.07) * CFrame.Angles(_AP * 1.4, 0, 0) * CFrame.new(0, -_AO / 2 - _AP * _AO * 0.8, 0)
			_AK.paper.Size = Vector3.new(_AN, _AO, 0.04)
			_AK.paper.CFrame = _AQ
			_AK.paper.Transparency = 1 - _X(_AJ.f * 3) + (_AJ.age < 0 and 1 or 0)
			_AK.tape.Size = Vector3.new(_AN * 0.32, _AO * 0.16, 0.02)
			_AK.tape.CFrame = _AQ * CFrame.new(0, _AO / 2 - _AO * 0.03, -0.03) * CFrame.Angles(0, 0, 0.05)
			_AK.tape.Transparency = math.max(0.35, _AK.paper.Transparency)
		end
		for _AR, _AS in _AA do
			if not _dX.notesWanted[_AR] then
				_AS.paper:Destroy()
				_AS.tape:Destroy()
				_AA[_AR] = nil
			end
		end
	end
end

local function _AT(_AU, _AV)
	local _AW = _dO.display
	local _AX, _AY, _AZ = _dO.distance, _dO.textSize, _dO.height
	local _Ba = false
	if _AW == "Sky" then
		_AX, _AY = _dO.distance * 2.4, _dO.textSize * 3
		
		
		
		local _Bb = math.atan2(math.max(_dO.skyAltitude, 1), _AX)
		local _Bc = math.rad(16)
		if _dO.followView and _zl.pitch then
			_Bc = math.max(_Bc, _zl.pitch + math.rad(18))
		end
		_AZ = _AX * math.tan(math.min(_Bb, _Bc))
	elseif _AW == "Above Player" then
		_AX, _AY, _AZ = math.max(6, _dO.distance * 0.3), _dO.textSize * 0.55, _dO.height + 2
	elseif _AW == "Wall" then
		_Ba = true
	elseif _AW == "Cinema" then
		_AX, _AY, _AZ, _Ba = _dO.distance * 3.2, _dO.textSize * 2.2, _dO.height + _dO.textSize * 2.5, true
	elseif _AW == "Orbit" then
		_AV = _Av(_AV, os.clock() * 0.12)
	elseif _AW == "Helix" then
		_AX = math.max(8, _dO.distance * 0.7)
	elseif _AW == "Shoulder" then
		_AX, _AY, _AZ = 4, _dO.textSize * 0.32, 0.2
		_AV = _Av(_AV, -0.75)
	end
	return { eye = _AU, dir = _AV, R = _AX, th = _AY, baseY = _AU.Y + _AZ, flat = _Ba }
end




local _Bd = 500
local function _Be()
	local _Bf = _zl.camPos or _zl.eye
	local _Bg = CFrame.new(_Bf) * CFrame.Angles(0, _zl.skyYaw or 0, 0) * CFrame.Angles(_zl.skyTilt or 0, 0, 0)
	return {
		eye = _Bf, dir = _zl.dir, R = _Bd, th = _Bd * 0.08 * _dO.textSize, baseY = _Bf.Y, cf = _Bg,
	}
end



local _Bh = { Surface = true, ["Angled Surface"] = true, Ground = true, ["Neon Sign"] = true, ["Paper Notes"] = true }
do
	local _Bi = RaycastParams.new()
	_Bi.FilterType = Enum.RaycastFilterType.Exclude
	_Bi.IgnoreWater = true
	local function _Bj(_Bk, _Bl)
		local _Bm = { _eA }
		if _o.Character then
			table.insert(_Bm, _o.Character)
		end
		for _Bn, _Bo in _e:GetPlayers() do
			if _Bo ~= _o and _Bo.Character then
				table.insert(_Bm, _Bo.Character)
			end
		end
		for _Bp = 1, 6 do
			_Bi.FilterDescendantsInstances = _Bm
			local _Bq = workspace:Raycast(_Bk, _Bl, _Bi)
			if not _Bq then
				return nil
			end
			local _Br = _Bq.Instance
			
			if _Br:IsA("BasePart") and (_Br.Transparency > 0.55 or (not _Br.CanCollide and _Br.Transparency > 0.2)) then
				table.insert(_Bm, _Br)
			else
				return _Bq
			end
		end
		return nil
	end
	function _dX.surfaceFrame(_Bs)
		local _Bt = workspace.CurrentCamera
		local _Bu = _Bt.CFrame.Position
		local _Bv = _Bt.CFrame.LookVector
		local _Bw = Vector3.new(_Bv.X, 0, _Bv.Z)
		_Bw = _Bw.Magnitude > 1e-3 and _Bw.Unit or Vector3.new(0, 0, -1)
		local _Bx, _By
		if _Bs == "Ground" then
			local _Bz = _dX.feetY() or (_zl.eye.Y - 5)
			local _BA = Vector3.new(_zl.eye.X, _Bz, _zl.eye.Z) + _Bw * math.max(8, _dO.distance * 0.8)
			local _BB = _Bj(_BA + Vector3.new(0, 10, 0), Vector3.new(0, -40, 0))
			_Bx, _By = _BB and _BB.Position or _BA, _BB and _BB.Normal or _dI
		else
			local _BC = _Bj(_Bu, _Bv * 180)
			if _BC then
				_Bx, _By = _BC.Position, _BC.Normal
			else
				
				_Bx, _By = _Bu + _Bv * _dO.distance * 1.6, -_Bv
			end
		end
		local _BD = (_Bx - _Bu).Magnitude
		local _BE = _dO.textSize * math.clamp(_BD / math.max(_dO.distance, 1), 0.45, 2.6)
		if _Bs ~= "Ground" and math.abs(_By.Y) <= 0.7 then
			
			
			local _BF = _Bj(_Bx + _By * 0.6 + _dI * 0.5, Vector3.new(0, -60, 0))
			if _BF then
				local _BG = _BF.Position.Y + _BE * 2
				if _Bx.Y < _BG then
					_Bx = Vector3.new(_Bx.X, _BG, _Bx.Z)
				end
			end
		end
		
		local _BH = math.abs(_By.Y) > 0.7 and _Bw or _dI
		local _BI = _By
		local _BJ = 0.12
		if _Bs == "Angled Surface" then
			
			local _BK = (_Bu - _Bx).Unit
			_BI = (_By + _BK).Unit
			_BJ = _BE * 0.8
		end
		if _Bs == "Paper Notes" then
			_BJ = 0.16
		end
		local _BL = _Bx + _By * _BJ
		local _BM = CFrame.lookAt(_BL, _BL + _BI, _BH)
		if _Bs == "Paper Notes" then
			
			_BM *= CFrame.Angles(0, 0, (math.random() - 0.5) * 0.14)
		end
		return { eye = _Bu, dir = _Bw, R = math.max(_BD, 8), th = _BE, baseY = _BL.Y, plane = _BM, painted = true, note = _Bs == "Paper Notes" }
	end
end


function _dX.ringFrame(_BN)
	local _BO = _dX.rootPos() or _zl.eye
	local _BP = _dX.feetY() or (_BO.Y - 3)
	return {
		eye = Vector3.new(_BO.X, _BP, _BO.Z), dir = _zl.dir, R = math.max(6, _dO.distance * 0.55), th = _dO.textSize * 0.7,
		baseY = _BP, ring = true, a0 = _BN, painted = true,
	}
end
local function _BQ(_BR)
	if _dO.display == "Skybox" then
		return _Be()
	end
	if _dO.display == "Ground Ring" then
		local _BS = _zk[_BR]
		if not _BS or not _BS.a0 then
			local _BT = _zl.camDir or _zl.dir
			local _BU = Vector3.new(_BT.X, 0, _BT.Z)
			_BU = _BU.Magnitude > 1e-3 and _BU.Unit or Vector3.new(0, 0, -1)
			_BS = { a0 = math.atan2(_BU.X, -_BU.Z) }
			_zk[_BR] = _BS
		end
		return _dX.ringFrame(_BS.a0)
	end
	if _Bh[_dO.display] then
		local _BV = _zk[_BR]
		if not _BV or not _BV.painted then
			_BV = _dX.surfaceFrame(_dO.display)
			_zk[_BR] = _BV
		end
		return _BV
	end
	if _dO.display == "Fixed World" and _dR.fixedEye then
		return _AT(_dR.fixedEye, _dR.fixedDir)
	end
	if _dO.followView then
		return _AT(_zl.eye, _zl.dir)
	end
	
	local _BW = _zk[_BR]
	if not _BW then
		_BW = { eye = _zl.eye, dir = _zl.camDir }
		_zk[_BR] = _BW
	end
	return _AT(_BW.eye, _BW.dir)
end


do
	local _BX, _BY = -1, nil
	function _dX.feetY()
		local _BZ = os.clock()
		if _BZ - _BX < 0.02 then
			return _BY
		end
		_BX = _BZ
		local _Ca = _o.Character
		local _Cb = _Ca and _Ca:FindFirstChild("HumanoidRootPart")
		local _Cc = _Ca and _Ca:FindFirstChildOfClass("Humanoid")
		if _Cb and _Cc then
			_BY = _Cb.Position.Y - _Cb.Size.Y / 2 - _Cc.HipHeight
		else
			_BY = nil
		end
		return _BY
	end
	local _Cd, _Ce = -1, nil
	function _dX.rootPos()
		local _Cf = os.clock()
		if _Cf - _Cd < 0.02 then
			return _Ce
		end
		_Cd = _Cf
		local _Cg = _o.Character
		local _Ch = _Cg and _Cg:FindFirstChild("HumanoidRootPart")
		_Ce = _Ch and _Ch.Position or nil
		return _Ce
	end
end

local function _Ci(_Cj, _Ck, _Cl)
	if _Cj.ring then
		local _Cm = math.max(2, _Cj.R + _Cl)
		local _Cn = _Cj.a0 + _Ck / _Cm
		return Vector3.new(_Cj.eye.X + math.sin(_Cn) * _Cm, _Cj.baseY + 0.08, _Cj.eye.Z - math.cos(_Cn) * _Cm)
	end
	if _Cj.plane then
		
		return _Cj.plane * Vector3.new(-_Ck, _Cl, 0)
	end
	if _Cj.cf then
		
		local _Co = _Ck / _Cj.R
		return _Cj.cf * Vector3.new(math.sin(_Co) * _Cj.R, _Cl, -math.cos(_Co) * _Cj.R)
	end
	local _Cp = Vector3.new(_Cj.eye.X, _Cj.baseY, _Cj.eye.Z)
	if _Cj.flat then
		
		local _Cq = Vector3.new(-_Cj.dir.Z, 0, _Cj.dir.X)
		return _Cp + _Cj.dir * _Cj.R + _Cq * _Ck + _dI * _Cl
	end
	local _Cr = _Av(_Cj.dir, -_Ck / _Cj.R)
	return _Cp + _Cr * _Cj.R + _dI * _Cl
end




do
	local _Cs = RaycastParams.new()
	_Cs.FilterType = Enum.RaycastFilterType.Exclude
	_Cs.IgnoreWater = true
	local _Ct = {}
	local _Cu = {}
	local _Cv = nil
	local function _Cw()
		local _Cx = _o.Character
		if _Cx ~= _Cv then
			_Cv = _Cx
			table.clear(_Ct)
			table.clear(_Cu)
		end
		local _Cy = { _eA }
		if _Cx then
			table.insert(_Cy, _Cx)
		end
		for _Cz, _CA in _e:GetPlayers() do
			if _CA ~= _o and _CA.Character then
				table.insert(_Cy, _CA.Character)
			end
		end
		for _CB, _CC in _Ct do
			table.insert(_Cy, _CC)
		end
		_Cs.FilterDescendantsInstances = _Cy
	end
	local _CD = -1
	function _dX.wallFit(_CE)
		local _CF = os.clock()
		if _CF - _CD > 0.5 then
			_CD = _CF
			_Cw()
		end
		local _CG = workspace.CurrentCamera
		if not _CG then
			return 1, nil
		end
		local _CH = _CG.CFrame.Position
		local _CI = _CE - _CH
		local _CJ = _CI.Magnitude
		if _CJ < 1 then
			return 1, _CH
		end
		for _CK = 1, 4 do
			local _CL = workspace:Raycast(_CH, _CI, _Cs)
			if not _CL then
				return 1, _CH
			end
			local _CM = _CL.Instance
			
			if _CM:IsA("BasePart") and (_CM.Transparency > 0.55 or not _CM.CanCollide and _CM.Transparency > 0.2) then
				if not _Cu[_CM] and #_Ct < 300 then
					_Cu[_CM] = true
					table.insert(_Ct, _CM)
					_CD = -1
				end
				local _CN = (_CL.Position - _CH).Magnitude + 0.05
				_CH = _CH + _CI.Unit * _CN
				_CI = _CE - _CH
				if _CI.Magnitude < 0.5 then
					return 1, _CG.CFrame.Position
				end
			else
				local _CO = _CG.CFrame.Position
				local _CP = (_CL.Position - _CO).Magnitude
				
				
				
				local _CQ = math.min(1.2, _CP * 0.5)
				return math.clamp((_CP - _CQ) / _CJ, math.min(1, 0.4 / _CJ), 1), _CO
			end
		end
		return 1, _CG.CFrame.Position
	end
end



do
	local _CR = OverlapParams.new()
	_CR.FilterType = Enum.RaycastFilterType.Exclude
	_CR.MaxParts = 16
	local _CS = -1
	function _dX.blockPush(_CT, _CU)
		local _CV = os.clock()
		if _CV - _CS > 0.5 then
			_CS = _CV
			local _CW = { _eA }
			for _CX, _CY in _e:GetPlayers() do
				if _CY.Character then
					table.insert(_CW, _CY.Character)
				end
			end
			_CR.FilterDescendantsInstances = _CW
		end
		local _CZ = Vector3.zero
		for _Da, _Db in workspace:GetPartBoundsInRadius(_CT, _CU, _CR) do
			if _Db == workspace.Terrain or _Db.Transparency > 0.55 or (not _Db.CanCollide and _Db.Transparency > 0.2) then
				continue
			end
			
			local _Dc, _Dd = _Db.CFrame, _Db.Size / 2
			local _De = _Dc:PointToObjectSpace(_CT)
			local _Df = Vector3.new(math.clamp(_De.X, -_Dd.X, _Dd.X), math.clamp(_De.Y, -_Dd.Y, _Dd.Y), math.clamp(_De.Z, -_Dd.Z, _Dd.Z))
			if _Df == _De then
				
				local _Dg, _Dh, _Di = _Dd.X - math.abs(_De.X), _Dd.Y - math.abs(_De.Y), _Dd.Z - math.abs(_De.Z)
				local _Dj
				if _Dg <= _Dh and _Dg <= _Di then
					_Dj, _Df = Vector3.new(_De.X >= 0 and 1 or -1, 0, 0), Vector3.new((_De.X >= 0 and 1 or -1) * (_Dd.X + _CU), _De.Y, _De.Z)
				elseif _Dh <= _Di then
					_Dj, _Df = Vector3.new(0, _De.Y >= 0 and 1 or -1, 0), Vector3.new(_De.X, (_De.Y >= 0 and 1 or -1) * (_Dd.Y + _CU), _De.Z)
				else
					_Dj, _Df = Vector3.new(0, 0, _De.Z >= 0 and 1 or -1), Vector3.new(_De.X, _De.Y, (_De.Z >= 0 and 1 or -1) * (_Dd.Z + _CU))
				end
				_CZ += _Dc:PointToWorldSpace(_Df) - _CT
			else
				local _Dk = _CT - _Dc:PointToWorldSpace(_Df)
				local _Dl = _Dk.Magnitude
				if _Dl < _CU and _Dl > 1e-3 then
					_CZ += _Dk.Unit * (_CU - _Dl)
				end
			end
		end
		
		if _CZ.Magnitude > 40 then
			_CZ = _CZ.Unit * 40
		end
		return _CZ
	end
end

local function _Dm(_Dn, _Do)
	if _Dn.ring then
		
		local _Dp = Vector3.new(_Do.X - _Dn.eye.X, 0, _Do.Z - _Dn.eye.Z)
		_Dp = _Dp.Magnitude > 1e-3 and _Dp.Unit or Vector3.new(0, 0, -1)
		return CFrame.lookAt(_Do, _Do + _dI, _Dp)
	end
	if _Dn.plane then
		return CFrame.new(_Do) * _Dn.plane.Rotation
	end
	if _Dn.cf then
		return CFrame.lookAt(_Do, _Dn.eye, _Dn.cf.UpVector)
	end
	if _Dn.flat then
		return CFrame.lookAt(_Do, _Do - _Dn.dir)
	end
	return CFrame.lookAt(_Do, _Dn.eye)
end

local function _Dq(_Dr)
	_Dr = _X(_Dr)
	local _Ds = 1.70158
	return 1 + (_Ds + 1) * (_Dr - 1) ^ 3 + _Ds * (_Dr - 1) ^ 2
end
local function _Dt(_Du)
	_Du = _X(_Du)
	local _Dv, _Dw = 7.5625, 2.75
	if _Du < 1 / _Dw then
		return _Dv * _Du * _Du
	elseif _Du < 2 / _Dw then
		_Du -= 1.5 / _Dw
		return _Dv * _Du * _Du + 0.75
	elseif _Du < 2.5 / _Dw then
		_Du -= 2.25 / _Dw
		return _Dv * _Du * _Du + 0.9375
	end
	_Du -= 2.625 / _Dw
	return _Dv * _Du * _Du + 0.984375
end


local function _Dx(_Dy)
	local _Dz = {}
	if not _dO.lyricsEnabled or not _Dy or not _dT.started or _dO.display == "Screen" then
		return _Dz
	end
	local _DA = _Dy.parsed.lines
	if #_DA == 0 then
		return _Dz
	end
	local _DB = _dW.time
	local _DC, _DD = _dW.index, _dW.lastPassed
	if _DC then
		table.insert(_Dz, { line = _DA[_DC], key = "L" .. _DC, role = "current", rank = 0 })
	elseif _DD then
		local _DE = _DA[_DD + 1]
		if _DE and _DE.s - _DB > 6 and _DB - _DA[_DD].e > 1.5 then
			table.insert(_Dz, { line = _As("♪   ♪   ♪"), key = "GAP" .. _DD, role = "current", rank = 0 })
		end
	end
	local _DF = _dO.display == "Trail"
	local _DG = _DF and _dO.trailLength or 1
	local _DH = _DF and math.max(_dO.linger, 8) or _dO.linger
	local _DI = _DC and (_DC - 1) or _DD
	local _DJ = 0
	while _DI and _DI >= 1 and _DJ < _DG do
		local _DK = _DA[_DI]
		if _DB - _DK.e > _DH then
			break
		end
		_DJ += 1
		table.insert(_Dz, { line = _DK, key = "L" .. _DI, role = "prev", rank = _DJ, linger = _DH })
		_DI -= 1
	end
	return _Dz
end

local function _DL(_DM, _DN, _DO, _DP, _DQ)
	local _DR = _DO * 0.3 * (_dO.wordGap or 1)
	local _DS = {}
	local _DT = { items = {}, width = 0 }
	for _DU, _DV in _DM do
		
		
		local _DW = _ed.get(_cc.show(_DN[_DV].text, _DN[_DV].bad)) * _DO * (_DQ and _DQ(_DV) or 1)
		if #_DT.items > 0 and _DT.width + _DR + _DW > _DP then
			table.insert(_DS, _DT)
			_DT = { items = {}, width = 0 }
		end
		if #_DT.items > 0 then
			_DT.width += _DR
		end
		table.insert(_DT.items, { i = _DV, x = _DT.width, w = _DW })
		_DT.width += _DW
	end
	if #_DT.items > 0 then
		table.insert(_DS, _DT)
	end
	return _DS
end


local function _DX(_DY, _DZ)
	local _Ea = {}
	local _Eb = nil
	for _Ec, _Ed in _DY do
		local _Ee = _Ed.line
		local _Ef = _Ee.style or _dO.animation
		if _Ef == "Auto (song vibe)" then
			_Ef = _dY.vibe(_dT.song())
		end
		local _Eg = _BQ(_Ed.key)
		local _Eh = _Eg.th
		local _Ei = _Eh * 1.32
		local _Ej = _Ee.words
		
		local _Ek = if _Ee.isCard then nil else _dY.times(_Ee)
		local _El = math.max(0.1, _dO.animSpeed)

		local _Em = _dO.display
		local _En, _Eo, _Ep = 1, 0, 0
		local _Eq = 1
		if _Ed.role == "prev" then
			local _Er = _X(1 - (_DZ - _Ee.e) / math.max(0.3, _Ed.linger))
			_Eq = _Er
			if _Ef == "Rap" then
				
				_Er = _X(1 - (_DZ - _Ee.e) / 0.3)
			elseif _Ef == "Ballad" then
				_Er = _X(1 - (_DZ - _Ee.e) / math.max(1.5, _Ed.linger * 1.6))
				
				_Ep = -_bf(1 - _Er) * _Eh * 6
			end
			local _Es = _Em == "Trail" and 0.55 * 0.8 ^ (_Ed.rank - 1) or 0.38
			_En = _Es * _Er
			if _Ef == "Scatter" then
				_En = _X(1 - (_DZ - _Ee.e) / 0.6)
			end
			if _Em == "Rain" or _Em == "Helix" then
				
				_Eo = -_bf(1 - _Er) * _Ei * 4
			else
				_Eo = (1 - _Er) * _Ei * 0.6
			end
			if _En < 0.01 then
				continue
			end
		end

		local _Et = _Ef == "Whole line" or _Ef == "R&B"
		local _Eu = {}
		for _Ev = 1, #_Ej do
			local _Ew = _Ed.role ~= "current" or _Et or _Ee.isCard or _DZ >= _Ek[_Ev][1] - 0.05
			if _Ew then
				table.insert(_Eu, _Ev)
			end
		end
		if #_Eu == 0 then
			continue
		end

		local _Ex = 0
		if _Ek and _Ed.role == "current" then
			_Ex = _dY.currentWord(_Ee, _DZ)
			
			local _Ey = _Ee.s .. ":" .. _Ex
			if _Ex > 0 and _dZ.lastWordKey ~= _Ey then
				_dZ.lastWordKey = _Ey
				_dZ.kick(_Ee, _Ex)
			end
		end
		local _Ez = (_dO.chorusBoost and _Ee.chorus and not _Ee.isCard) and 1.18 or 1

		local function _EA(_EB, _EC, _ED, _EE)
			local _EF
			if _Ee.isCard then
				_EF = (_Ed.cardStart or 0) + (_EB - 1) * 0.06
			elseif _Et then
				_EF = _Ee.s + (_EB - 1) * 0.035
			else
				_EF = _Ek[_EB][1] - 0.05
			end
			local _EG = (_Ef == "Rap" and 0.09) or (_Ef == "Ballad" and 0.95) or (_Ef == "Pop" and 0.45) or 0.34
			local _EH = if _Ee.isCard then 1 else _X((_DZ - _EF) / (_EG / _El))
			local _EI = _bd(_EH)
			local _EJ = _EI * _En
			local _EK = 1
			local _EL, _EM, _EN, _EO, _EP = 0, 0, 0, 0, -1
			if _EH < 1 then
				if _Ef == "Typewriter" then
					_EJ = _X(_EH * 4) * _En
					local _EQ = 0.35
					if _Ek and _Ek[_EB] then
						_EQ = math.clamp(_Ek[_EB][2] - _Ek[_EB][1], 0.12, 0.6)
					end
					local _ER = _X((_DZ - _EF) / (_EQ / _El))
					if _ER < 1 then
						local _ES = utf8.len(_Ej[_EB].text) or #_Ej[_EB].text
						_EP = math.max(1, math.ceil(_ES * _ER))
					end
				elseif _Ef == "Pop" then
					
					_EK = 0.55 + 0.45 * _Dq(_EH)
					_EL = -_Eh * 0.35 * (1 - _EI)
					_EJ = _X(_EH * 2.2) * _En
				elseif _Ef == "Rap" then
					
					_EM = _Eh * 1.6 * (1 - _EI)
					_EK = 1.18 - 0.18 * _EI
				elseif _Ef == "R&B" then
					_EK = 1 + 0.1 * (1 - _EI)
				elseif _Ef == "Ballad" then
					
					_EJ = (_EH ^ 1.6) * _En
					_EM = -_Eh * 0.9 * (1 - _EI)
					_EL = _Eh * 0.12 * (1 - _EI)
				elseif _Ef == "Bounce" then
					_EL = _Eh * 2.6 * (1 - _Dt(_EH))
					_EJ = _X(_EH * 3) * _En
				elseif _Ef == "Zoom" then
					_EK = 1 + 2.4 * (1 - _EI) ^ 2
				elseif _Ef == "Spin" then
					_EN = (1 - _Dq(_EH)) * math.pi * 2
					_EK = 1 + _dO.popScale * 0.3 * (1 - _EI)
				elseif _Ef == "Glitch" then
					local _ET = (1 - _EH) * _Eh * 0.7
					_EM = (math.random() - 0.5) * _ET
					_EL = (math.random() - 0.5) * _ET * 0.6
					if math.random() < 0.35 then
						_EJ *= 0.2
					end
				else
					_EK = 1 + _dO.popScale * 0.45 * (1 - _Dq(_EH))
				end
			end
			if _Em == "Rain" and _EH < 1 and not _Ee.isCard then
				_EL += _Eh * 7 * (1 - _EI) ^ 2
			end
			if _Em == "Neon Sign" and not _Ee.isCard then
				
				local _EU = utf8.len(_Ej[_EB].text) or #_Ej[_EB].text
				local _EV = _X((_DZ - _EF) / (math.max(0.2, _EU * 0.065) / _El))
				_EK, _EL, _EM, _EN = 1, 0, 0, 0
				_EJ = (_DZ >= _EF and 1 or 0) * _En
				_EP = _EV < 1 and math.max(1, math.ceil(_EU * _EV)) or -1
				local _EW = os.clock()
				if math.noise(_EW * 5, _EB * 1.3, _Ee.s) > 0.42 or (_DZ - _EF < 0.35 and math.noise(_EW * 30, _EB) > 0.1) then
					_EJ *= 0.22
				end
			end
			if _Et and (_dO.karaokeDim or _Ef == "R&B") and _Ed.role == "current" and _Ek and _DZ < _Ek[_EB][1] then
				_EJ *= 0.42
			end
			local _EX = os.clock()
			if _Ef == "Wave" then
				_EL += math.sin(_EX * 3 - _EB * 0.7) * _Eh * 0.14
			end
			if _dO.wobble then
				_EL += math.sin(_EX * 1.7 + _EB * 0.9) * _Eh * 0.06
				_EO = math.sin(_EX * 1.3 + _EB * 1.7) * 0.06
			end
			if _Ed.role == "current" and _EB == _Ex and _dO.beatPulse then
				_EK *= 1 + _dZ.beat * 0.1
			end
			if _dO.musicReactive and _Ed.role == "current" then
				
				_EK *= 1 + _dZ.level * 0.05 + (_EB == _Ex and _dZ.beat * 0.14 or 0)
				if _dZ.drop > 0.05 then
					_EL += math.sin(_EX * 40 + _EB) * _Eh * 0.05 * _dZ.drop
				end
			end
			local _EY = _Ej[_EB]
			if _EY.bad == nil then
				_EY.bad = _bJ.isBad(_EY.text)
			end
			if _dO.emphasis and not _Ee.isCard then
				
				if _EY.emph == nil then
					local _EZ = _EY.text:gsub("[%p%s]", "")
					local _Fa = _EZ:lower()
					local _Fb = 0
					for _Fc, _Fd in _Ej do
						if _Fd.text:gsub("[%p%s]", ""):lower() == _Fa then
							_Fb += 1
						end
					end
					_EY.emph = (#_EZ >= 2 and _EZ:upper() == _EZ and _Fa ~= _EZ) or _dY.HOOKS[_Fa] == true or _Fb >= 3 or _EY.text:find("!") ~= nil
				end
				if _EY.emph then
					local _Fe = _DZ - _EF
					if _Fe > -0.05 and _Fe < 0.7 then
						local _Ff = 1 - _X(_Fe / 0.7)
						_EK *= 1 + 0.32 * _Ff * _Ff
						_EL += math.sin(_EX * 52 + _EB) * _Eh * 0.07 * _Ff
						_EO += math.sin(_EX * 41 + _EB * 2) * 0.12 * _Ff
					end
					_EK *= 1.06
				end
			end
			local _Fg = _dO.adlibStyle and _EY.adlib and not _Ee.isCard
			if _Fg then
				
				_EJ *= 0.55
				_EL -= _Eh * 0.18
			end
			local _Fh = false
			if _dO.highlightSung and _Ed.role == "current" and _Ek and _Ek[_EB] then
				_Fh = if _Et then _DZ >= _Ek[_EB][1] else _EB == _Ex
			end
			_EE *= _Ez * (_Fg and 0.66 or 1)
			_EK *= _EE
			local _Fi = _cc.show(_Ej[_EB].text, _EY.bad)
			for _Fj = 1, (_Em == "Surround" and _dO.surroundCount or 1) do
				local _Fk = _Eg
				if _Fj > 1 then
					_Fk = { eye = _Eg.eye, dir = _Av(_Eg.dir, (_Fj - 1) / _dO.surroundCount * math.pi * 2), R = _Eg.R, th = _Eg.th, baseY = _Eg.baseY, flat = _Eg.flat }
				end
				local _Fl = _Ed.key .. ":" .. _EB .. "#" .. _Fj
				_Ea[_Fl] = {
					key = _Fl, text = _Fi, frame = _Fk, s = _EC, y = _ED + _Eo, th = _Eh * _EE,
					alpha = _EJ, scale = _EK / _EE, dy = _EL, ds = _EM + _Ep, spin = _EN, roll = _EO, vis = _EP, hl = _Fh, bad = _EY.bad,
					glow = (_Ez > 1 and _Ed.role == "current") or _Em == "Neon Sign", lineRef = _Ee,
					singer = _Eg.note and _dX.NOTE_INK or (_dO.duetColors and _Ee.singerColor or nil),
				}
			end
			
			if _Ed.role == "prev" and _Ef == "Ballad" and _dO.balladEcho and not _Eg.plane and not _Eg.ring and _dZ.quality >= 1 then
				for _Fm = 1, 2 do
					local _Fn = 1 + 0.16 * _Fm
					local _Fo = table.clone(_Eg)
					_Fo.R = _Eg.R * _Fn
					local _Fp = _Ed.key .. ":" .. _EB .. "#e" .. _Fm
					_Ea[_Fp] = {
						key = _Fp, text = _Fi, frame = _Fo, s = _EC * _Fn, y = (_ED + _Eo) * _Fn + _Eh * 0.25 * _Fm, th = _Eh * _EE * _Fn,
						alpha = _EJ * 0.42 / _Fm, scale = _EK / _EE, dy = _EL, ds = (_EM + _Ep) * (1 + 0.9 * _Fm) - _Eh * 0.6 * _Fm,
						spin = _EN, roll = _EO, vis = _EP, hl = false, bad = _EY.bad, glow = false, lineRef = _Ee,
					}
				end
			end
		end

		if _Em == "Helix" and _Ef ~= "Scatter" then
			
			local _Fq = _Eh * 0.35
			local _Fr, _Fs = {}, 0
			for _Ft, _Fu in _Eu do
				local _Fv = _ed.get(_cc.show(_Ej[_Fu].text, _Ej[_Fu].bad)) * _Eh
				_Fr[_Fu] = _Fs + _Fv / 2
				_Fs += _Fv + _Fq
			end
			local _Fw = _Eu[#_Eu]
			if _Ex > 0 and _Fr[_Ex] then
				_Fw = _Ex
			end
			local _Fx = _Fr[_Fw]
			for _Fy, _Fz in _Eu do
				local _FA = _Fr[_Fz] - _Fx
				_EA(_Fz, _FA, _FA / _Eg.R * _Ei * 0.9, 1)
			end
		elseif _Ef == "Scatter" then
			local _FB = (#_Ee.text * 131 + math.floor(_Ee.s * 10)) % 100000
			for _FC, _FD in _Eu do
				local _FE = Random.new(_FB + _FD * 7919)
				local _FF = _FE:NextNumber(-0.5, 0.5) * _Eg.R * 1.1
				local _FG = _FE:NextNumber(-1.4, 1.4) * _Ei
				_EA(_FD, _FF, _FG, _FE:NextNumber(0.65, 1.7))
			end
		else
			local _FI = _DL(_Eu, _Ej, _Eh, math.min(_Eg.R * 1.3, _Eh * 24) * (_dO.lineWidth or 1), function(_FH)
				return _Ez * ((_dO.adlibStyle and _Ej[_FH].adlib and not _Ee.isCard) and 0.66 or 1)
			end)
			local _FJ = #_FI
			local _FK
			if _Ed.role == "current" then
				_FK = 0
				_Eb = (_FJ - 1) / 2 * _Ei
			else
				
				_Eb = _Eb or 0
				_FK = _Eb + _Ei * 0.95 + (_FJ - 1) / 2 * _Ei
				_Eb = _FK + (_FJ - 1) / 2 * _Ei
				if _Eg.painted and not _Eg.ring then
					
					_FK = 0
				end
			end
			for _FL, _FM in _FI do
				local _FN = _FK + ((_FJ - 1) / 2 - (_FL - 1)) * _Ei
				for _FO, _FP in _FM.items do
					_EA(_FP.i, _FP.x + _FP.w / 2 - _FM.width / 2, _FN, 1)
				end
			end
			if _Eg.note then
				local _FQ = 0
				for _FR, _FS in _FI do
					_FQ = math.max(_FQ, _FS.width)
				end
				
				local _FT = _ed.get(_cc.show(_Ee.text or "", false)) * _Eh
				_dX.notesWanted[_Ed.key] = { frame = _Eg, w = math.max(_FQ, math.min(_FT, _Eh * 18)) + _Eh * 1.4, h = _FJ * _Ei + _Eh * 1.1, f = _Eq, age = _DZ - _Ee.s }
			end
		end
	end
	return _Ea
end



local _FU = { LAYERS = 7 }
do
	local _FV = Color3.new(0, 0, 0)
	local _FW = CFrame.new(0, -10000, 0)
	local function _FX(_FY)
		_FY.layers = {}
		for _FZ = 1, _FU.LAYERS do
			local _Ga = Instance.new("Part")
			_Ga.Name = "LyricDepth"
			_Ga.Anchored, _Ga.CanCollide, _Ga.CanQuery, _Ga.CanTouch, _Ga.CastShadow = true, false, false, false, false
			_Ga.Transparency = 1
			_Ga.Size = Vector3.new(1, 1, 0.05)
			_Ga.CFrame = _FW
			_Ga.Parent = _eA
			local _Gb = Instance.new("SurfaceGui")
			_Gb.Face = Enum.NormalId.Front
			_Gb.Adornee = _Ga
			_Gb.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
			_Gb.CanvasSize = Vector2.new(200, _dK)
			_Gb.LightInfluence = 0
			_Gb.Enabled = false
			_Gb.Parent = _Ga
			local _Gc = Instance.new("TextLabel")
			_Gc.BackgroundTransparency = 1
			_Gc.Size = UDim2.fromScale(1, 1)
			_Gc.TextSize = _dL
			_Gc.Text = ""
			_Gc.Parent = _Gb
			_FY.layers[_FZ] = { part = _Ga, sg = _Gb, label = _Gc }
		end
	end
	function _FU.hide(_Gd)
		if _Gd.layers and _Gd.layersOn then
			_Gd.layersOn = false
			for _Ge, _Gf in _Gd.layers do
				_Gf.sg.Enabled = false
				_Gf.part.CFrame = _FW
			end
		end
	end
	function _FU.sync(_Gg, _Gh)
		if not _Gg.layers then
			_FX(_Gg)
		end
		_Gg.layersOn = true
		local _Gi = _Gg.label
		local _Gj = _Gg.part.Size
		
	local _Gk = (_dZ.quality or 1) < 0.6 and 3 or _FU.LAYERS
	local _Gl = _Gj.Y * _dO.depth3D / _Gk
		
		local _Gm = _Gi.TextColor3
		if _Gg.grad.Enabled or _Gm == _dJ then
			_Gm = (_eg.colors())
		end
		local _Gn = _dS.version
		for _Go, _Gp in _Gg.layers do
			if _Go > _Gk then
				if _Gp.sg.Enabled then
					_Gp.sg.Enabled = false
					_Gp.part.CFrame = _FW
				end
				continue
			end
			if _Gp.size ~= _Gj then
				_Gp.size = _Gj
				_Gp.part.Size = _Gj
			end
			_Gp.part.CFrame = _Gh * CFrame.new(0, 0, _Gl * _Go)
			if _Gp.text ~= _Gg.text then
				_Gp.text = _Gg.text
				_Gp.label.Text = _Gg.text or ""
			end
			if _Gp.style ~= _Gn then
				_Gp.style = _Gn
				_Gp.label.FontFace = _Gi.FontFace
				_Gp.sg.MaxDistance = _Gg.sg.MaxDistance
			end
			if _Gp.canvas ~= _Gg.sg.CanvasSize then
				_Gp.canvas = _Gg.sg.CanvasSize
				_Gp.sg.CanvasSize = _Gp.canvas
			end
			_Gp.label.MaxVisibleGraphemes = _Gi.MaxVisibleGraphemes
			_Gp.label.TextColor3 = _Gm:Lerp(_FV, 0.35 + 0.4 * _Go / _Gk)
			_Gp.label.TextTransparency = _Gi.TextTransparency
			if not _Gp.sg.Enabled then
				_Gp.sg.Enabled = true
			end
		end
	end
end

_dX.depthHide = _FU.hide

local function _Gq(_Gr, _Gs, _Gt)
	if _Gr.styleVer ~= _dS.version then
		_Ad(_Gr)
	end
	if _Gr.text ~= _Gs.text then
		_Gr.text = _Gs.text
		_Gr.label.Text = _Gs.text
		_Gr.shadow.Text = _Gs.text
		_Gr.measured = nil
	end
	local _Gu = _ed.get(_Gs.text)
	if _Gr.measured ~= _Gu then
		_Gr.measured = _Gu
		_Gr.cw = math.ceil(_Gu * _dL + _dL * 0.5)
		_Gr.sg.CanvasSize = Vector2.new(_Gr.cw, _dK)
	end
	
	if _Gr.s == nil then
		_Gr.s, _Gr.y = _Gs.s, _Gs.y
	else
		local _Gv = 1 - math.exp(-10 * _Gt)
		_Gr.s = _Z(_Gr.s, _Gs.s, _Gv)
		_Gr.y = _Z(_Gr.y, _Gs.y, _Gv)
	end
	local _Gw = _Gs.frame
	local _Gx = _Ci(_Gw, _Gr.s + (_Gs.ds or 0), _Gr.y + (_Gs.dy or 0))
	local _Gy = _Gs.th * _dK / _dL * _Gs.scale
	local _Gz = _Gy * _Gr.cw / _dK
	local _GA = Vector3.new(_Gz, _Gy, 0.05)
	if _Gr.size ~= _GA then
		_Gr.size = _GA
		_Gr.part.Size = _GA
	end
	if _dO.aboveGround and not _Gw.painted then
		
		local _GB = _dX.feetY()
		if _GB and _Gx.Y - _Gy / 2 < _GB then
			_Gx = Vector3.new(_Gx.X, _GB + _Gy / 2, _Gx.Z)
		end
	end
	if _Gw.plane and _dO.text3D and _dO.display ~= "Screen" then
		
		_Gx += _Gw.plane.LookVector * (_Gy * _dO.depth3D + 0.05)
	end
	local _GC = _dO.dodgeBlocks and not _Gw.painted
	if _dO.reactToYou or _GC then
		
		local _GD = _dO.reactToYou and _dX.rootPos()
		local _GE = Vector3.zero
		if _GC then
			
			local _GF = os.clock()
			if not _Gr.blockAt or _GF - _Gr.blockAt > 0.12 then
				_Gr.blockAt = _GF
				_Gr.blockPush = _dX.blockPush(_Gx, math.max(1, _Gy * 0.55, _Gz * 0.3))
			end
			_GE += _Gr.blockPush or Vector3.zero
		end
		if _GD then
			local _GG = Vector3.new(_Gx.X - _GD.X, 0, _Gx.Z - _GD.Z)
			local _GH = math.max(3.2, _Gy * 1.4)
			local _GI = _GG.Magnitude
			if _GI < _GH and math.abs(_Gx.Y - _GD.Y) < _GH + 3 then
				local _GJ = _GI > 0.05 and _GG.Unit or Vector3.new(1, 0, 0)
				_GE += _GJ * (_GH - _GI) * 1.6 + _dI * (_GH - _GI) * 0.5
			end
		end
		local _GK = _Gr.push or Vector3.zero
		_GK = _GK:Lerp(_GE, 1 - math.exp(-(_GE.Magnitude > _GK.Magnitude and 14 or 3) * _Gt))
		_Gr.push = _GK.Magnitude > 0.01 and _GK or nil
		if _Gr.push then
			_Gx += _Gr.push
		end
	elseif _Gr.push then
		_Gr.push = nil
	end
	local _GL = nil
	if _dO.avoidWalls and not _Gw.painted then
		local _GM, _GN = _dX.wallFit(_Gx)
		
		local _GO = _Gr.wallF or 1
		_GO = _GM < _GO and _Z(_GO, _GM, 1 - math.exp(-30 * _Gt)) or _Z(_GO, _GM, 1 - math.exp(-6 * _Gt))
		if math.abs(_GO - _GM) < 0.002 then
			_GO = _GM
		end
		_Gr.wallF = _GO
		if _GO < 0.999 and _GN then
			_Gx = _GN + (_Gx - _GN) * _GO
			local _GP = Vector3.new(_Gz * _GO, _Gy * _GO, 0.05)
			if _Gr.size ~= _GP then
				_Gr.size = _GP
				_Gr.part.Size = _GP
			end
			_GL = _GN
		end
	elseif _Gr.wallF then
		_Gr.wallF = nil
	end
	local _GQ = _GL and CFrame.lookAt(_Gx, _GL, _Gw.cf and _Gw.cf.UpVector or _dI) or _Dm(_Gw, _Gx)
	if (_Gs.spin or 0) ~= 0 or (_Gs.roll or 0) ~= 0 then
		
		_GQ *= CFrame.Angles(0, _Gw.painted and 0 or (_Gs.spin or 0), _Gs.roll or 0)
	end
	if _Gr.push and _dO.reactToYou and not _Gw.painted then
		local _GR = _Gr.push - (_Gr.blockPush or Vector3.zero)
		if _GR.Magnitude > 0.05 then
			_GQ *= CFrame.Angles(-math.min(0.9, _GR.Magnitude * 0.22), 0, 0)
		end
	end
	if (_dO.textTilt or 0) ~= 0 and not _Gw.painted then
		_GQ *= CFrame.Angles(math.rad(_dO.textTilt), 0, 0)
	end
	_Gr.part.CFrame = _GQ
	local _GS = _Gs.vis or -1
	if _Gr.vis ~= _GS then
		_Gr.vis = _GS
		_Gr.label.MaxVisibleGraphemes = _GS
		_Gr.shadow.MaxVisibleGraphemes = _GS
	end
	_Al(_Gr, _Gs, os.clock())

	local _GT = _bj(_Gs.alpha * _Gr.fade, 0.01)
	
	local _GU = 1
	if _dO.glow then
		_GU = _bj(math.min(1, 0.55 + (_Gs.glow and 0.35 or 0) + (_dO.musicReactive and _dZ.beat * 0.3 or 0)), 0.05)
	end
	if _Gr.alpha ~= _GT or _Gr.glowAmt ~= _GU then
		_Gr.alpha = _GT
		_Gr.glowAmt = _GU
		local _GV = 1 - _dO.textTransparency
		_Gr.label.TextTransparency = 1 - _GT * _GV
		_Gr.shadow.TextTransparency = 1 - _GT * 0.45
		_Gr.stroke.Transparency = 1 - _GT * _GU
	end
	if not _Gr.sg.Enabled then
		_Gr.sg.Enabled = true
	end
	if _dO.text3D and _dO.display ~= "Screen" then
		_FU.sync(_Gr, _Gr.part.CFrame)
	else
		_FU.hide(_Gr)
	end
end

function _dX.update(_GW, _GX)
	local _GY = workspace.CurrentCamera
	if not _GY then
		return
	end
	_zl.update(_GW, _GY)
	if _dO.display == "Fixed World" and not _dR.fixedEye then
		_dX.pinHere()
	end
	local _GZ = _dT.song()
	local _Ha = _dW.jumped
	if _Ha then
		table.clear(_zk)
	end
	table.clear(_dX.notesWanted)
	local _Hb = _DX(_Dx(_GZ), _dW.time)
	_dX.updateNotes()

	for _Hc, _Hd in _zj do
		if not _Hb[_Hc] then
			_zj[_Hc] = nil
			if _Ha then
				_zZ(_Hd)
			else
				_Hd.state = "out"
				_Hd.tOut = _GX
			end
		end
	end
	for _He, _Hf in _Hb do
		local _Hg = _zj[_He]
		if not _Hg then
			_Hg = _zS()
			if _Hg then
				if _Hg.state ~= "free" then
					_zZ(_Hg)
				end
				_Hg.state = "in"
				_Hg.key = _He
				_Hg.s, _Hg.y, _Hg.size, _Hg.alpha, _Hg.vis, _Hg.push, _Hg.blockAt, _Hg.blockPush = nil, nil, nil, nil, nil, nil, nil, nil
				_Hg.fade = 1
				_Hg.styleVer = -1
				_Hg.text = nil
				_zj[_He] = _Hg
			end
		end
		if _Hg then
			_Hg.spec = _Hf
			_Hg.fade = 1
			_Gq(_Hg, _Hf, _GW)
		end
	end
	for _Hh, _Hi in _zi do
		if _Hi.state == "out" then
			local _Hj = (_GX - _Hi.tOut) / (0.35 / math.max(0.1, _dO.animSpeed))
			if _Ha or _Hj >= 1 or not _Hi.spec then
				_zZ(_Hi)
			else
				_Hi.fade = 1 - _bf(_Hj)
				_Gq(_Hi, _Hi.spec, _GW)
			end
		end
	end
end

function _dX.clearAll()
	table.clear(_dX.notesWanted)
	_dX.updateNotes()
	for _Hk, _Hl in _zj do
		_zj[_Hk] = nil
		_zZ(_Hl)
	end
	for _Hm, _Hn in _zi do
		_zZ(_Hn)
	end
	table.clear(_zk)
end


do
local _Ho = Instance.new("Part")
_Ho.Name = "LyricTitleCard"
_Ho.Anchored = true
_Ho.CanCollide = false
_Ho.CanQuery = false
_Ho.CanTouch = false
_Ho.CastShadow = false
_Ho.Transparency = 1
_Ho.Size = Vector3.new(10, 3, 0.05)
_Ho.CFrame = CFrame.new(0, -10000, 0)
_Ho.Parent = _eA
local _Hp = Instance.new("SurfaceGui")
_Hp.Face = Enum.NormalId.Front
_Hp.Adornee = _Ho
_Hp.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
_Hp.CanvasSize = Vector2.new(720, 220)
_Hp.LightInfluence = 0
_Hp.Enabled = false
_Hp.Parent = _Ho
local function _Hq(_Hr, _Hs, _Ht, _Hu)
	local _Hv = Instance.new("TextLabel")
	_Hv.BackgroundTransparency = 1
	_Hv.Position = UDim2.fromOffset(0, _Hr)
	_Hv.Size = UDim2.new(1, 0, 0, _Hs)
	_Hv.TextSize = _Ht
	_Hv.TextXAlignment = Enum.TextXAlignment.Center
	_Hv.TextColor3 = _dJ
	_Hv.ZIndex = _Hu or 2
	_Hv.Parent = _Hp
	return _Hv
end
local _Hw = _Hq(6, 30, 20)
_Hw.Text = "N O W   P L A Y I N G"
_Hw.FontFace = _cO
local _Hx = Instance.new("Frame")
_Hx.BorderSizePixel = 0
_Hx.AnchorPoint = Vector2.new(0.5, 0)
_Hx.Position = UDim2.new(0.5, 0, 0, 46)
_Hx.Size = UDim2.new(0.62, 0, 0, 2)
_Hx.Parent = _Hp
local _Hy = _Hq(52, 96, 74, 3)
local _Hz = Instance.new("UIGradient")
_Hz.Rotation = 90
_Hz.Parent = _Hy
local _HA = _Hx:Clone()
_HA.Position = UDim2.new(0.5, 0, 0, 152)
_HA.Parent = _Hp
local _HB = _Hq(160, 40, 28)
_HB.FontFace = _cN

local _HC = -1
function _dX.updateCard(_HD, _HE)
	local _HF = _dT.song()
	local _HG = _HF and _dO.titleCard and _dO.lyricsEnabled and _dO.display ~= "Screen" and _dT.started
	local _HH = 0
	if _HG then
		local _HI = _HF.parsed.lines
		local _HJ = _dW.time
		local _HK = math.huge
		if #_HI > 0 then
			_HK = _HI[1].s - 0.3
		end
		if _HK < 1.4 then
			_HG = false
		else
			_HH = _bd(_HJ / 0.7) * _X((_HK - _HJ) / 0.5)
		end
	end
	if not _HG or _HH <= 0.01 then
		if _Hp.Enabled then
			_Hp.Enabled = false
		end
		return
	end
	if _HC ~= _dS.version or _Hy.Text ~= _HF.title then
		_HC = _dS.version
		local _HL, _HM = _eg.colors()
		_Hy.Text = _HF.title
		_Hy.FontFace = _dt(_dO.font)
		_Hy.TextColor3 = _dJ
		_Hz.Color = ColorSequence.new(_HL, _dO.useGradient and _HM or _HL)
		_Hw.TextColor3 = _HL:Lerp(_cJ.dim, 0.35)
		_HB.Text = _HF.artist
		_HB.TextColor3 = _HL:Lerp(_dJ, 0.2)
		_Hx.BackgroundColor3 = _HL
		_HA.BackgroundColor3 = _HL
		_Hp.MaxDistance = if _dO.display == "Skybox" then 1e6 else _dO.maxDistance * ((_dO.display == "Sky" or _dO.display == "Cinema") and 4 or 1)
	end
	local _HN = _BQ("CARD")
	local _HO = _HN.th * 2.4
	_Ho.Size = Vector3.new(_HO * 720 / 220, _HO, 0.05)
	local _HP = _Ci(_HN, 0, math.sin(_HE * 1.2) * 0.15 * _HN.th)
	_Ho.CFrame = _Dm(_HN, _HP)
	_Hw.TextTransparency = 1 - _HH * 0.8
	_Hy.TextTransparency = 1 - _HH
	_HB.TextTransparency = 1 - _HH * 0.8
	_Hx.BackgroundTransparency = 1 - _HH * 0.6
	_HA.BackgroundTransparency = 1 - _HH * 0.6
	_Hp.Enabled = true
end
end

function _dX.resetView()
	_zm = nil
	_zl.eye = nil
end

function _dX.clearFrames()
	table.clear(_zk)
end

_dX.frameForKey = _BQ
_dX.wordActive = _zj
function _dX.hasView()
	return _zl.eye ~= nil
end
_dX.arcPoint = _Ci
_dX.faceCF = _Dm
end





do
local _HQ = "rbxasset://textures/particles/sparkles_main.dds"

local function _HR(_HS, _HT)
	local _HU = Instance.new("Part")
	_HU.Name = _HS
	_HU.Anchored = true
	_HU.CanCollide = false
	_HU.CanQuery = false
	_HU.CanTouch = false
	_HU.CastShadow = false
	_HU.Transparency = 1
	_HU.Size = _HT or Vector3.one
	_HU.CFrame = CFrame.new(0, -10000, 0)
	_HU.Parent = _eA
	return _HU
end

local function _HV(_HW, _HX, _HY)
	local _HZ = Instance.new("SurfaceGui")
	_HZ.Face = Enum.NormalId.Front
	_HZ.Adornee = _HW
	_HZ.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_HZ.CanvasSize = Vector2.new(_HX, _HY)
	_HZ.LightInfluence = 0
	_HZ.MaxDistance = 1e6
	_HZ.Enabled = false
	_HZ.Parent = _HW
	return _HZ
end

local function _Ia(_Ib)
	if not _Ib then
		return nil
	end
	if _Ib.cover then
		local _Ic, _Id = pcall(_eh.asset, _Ib.cover)
		if _Ic and _Id and _Id ~= "" then
			return _Id
		end
	end
	if (tonumber(_Ib.art) or 0) > 0 then
		return "rbxassetid://" .. _Ib.art
	end
	return nil
end


local _Ie = _HR("Lyrics3D_SkyArt")
local _If = _HV(_Ie, 512, 512)
local _Ig = Instance.new("Frame")
_Ig.Size = UDim2.fromScale(1, 1)
_Ig.BackgroundColor3 = _dJ
_Ig.BackgroundTransparency = 1
_Ig.Parent = _If
local _Ih = Instance.new("UICorner")
_Ih.CornerRadius = UDim.new(0.07, 0)
_Ih.Parent = _Ig
local _Ii = Instance.new("ImageLabel")
_Ii.Size = UDim2.new(1, -24, 1, -24)
_Ii.Position = UDim2.fromOffset(12, 12)
_Ii.BackgroundTransparency = 1
_Ii.ScaleType = Enum.ScaleType.Crop
_Ii.ImageTransparency = 1
_Ii.Parent = _If
local _Ij = Instance.new("UICorner")
_Ij.CornerRadius = UDim.new(0.06, 0)
_Ij.Parent = _Ii
local _Ik = Instance.new("UIGradient")
_Ik.Rotation = 90
_Ik.Color = ColorSequence.new(_dJ, Color3.new(0.55, 0.55, 0.6))
_Ik.Parent = _Ii

local _Il = Instance.new("ColorCorrectionEffect")
_Il.Name = "Lyrics3D_CoverTint"
_Il.Enabled = false
_Il.Parent = _n
_D:give(_Il)

_ek.artAlpha = 0
_ek.artAsset = nil
local _Im = {}


local function _In(_Io)
	if _Im[_Io] ~= nil then
		return _Im[_Io]
	end
	_Im[_Io] = false
	local _Ip = game:GetService("AssetService")
	local _Iq, _Ir = pcall(function()
		return _Ip:CreateEditableImageAsync(Content.fromUri(_Io))
	end)
	if not _Iq or not _Ir then
		return false
	end
	local _Is, _It = pcall(function()
		return _Ir:ReadPixelsBuffer(Vector2.zero, _Ir.Size)
	end)
	local _Iu, _Iv = _Ir.Size.X, _Ir.Size.Y
	pcall(function()
		_Ir:Destroy()
	end)
	if not _Is then
		return false
	end
	local _Iw = {}
	for _Ix = 1, 12 do
		_Iw[_Ix] = { w = 0, r = 0, g = 0, b = 0 }
	end
	local _Iy, _Iz, _IA, _IB = 0, 0, 0, 0
	local _IC = math.max(1, math.floor(math.min(_Iu, _Iv) / 60))
	for _ID = 0, _Iv - 1, _IC do
		for _IE = 0, _Iu - 1, _IC do
			local _IF = (_ID * _Iu + _IE) * 4
			local _IG, _IH, _II = buffer.readu8(_It, _IF) / 255, buffer.readu8(_It, _IF + 1) / 255, buffer.readu8(_It, _IF + 2) / 255
			_Iy += _IG
			_Iz += _IH
			_IA += _II
			_IB += 1
			local _IJ, _IK, _IL = Color3.new(_IG, _IH, _II):ToHSV()
			if _IK > 0.25 and _IL > 0.25 then
				local _IM = _Iw[math.floor(_IJ * 12) % 12 + 1]
				local _IN = _IK * _IL
				_IM.w += _IN
				_IM.r += _IG * _IN
				_IM.g += _IH * _IN
				_IM.b += _II * _IN
			end
		end
	end
	table.sort(_Iw, function(_IO, _IP)
		return _IO.w > _IP.w
	end)
	local function _IQ(_IR)
		local _IS = Color3.new(_IR.r / _IR.w, _IR.g / _IR.w, _IR.b / _IR.w)
		local _IT, _IU = _IS:ToHSV()
		
		return Color3.fromHSV(_IT, math.clamp(_IU, 0.35, 0.85), 1)
	end
	local _IV
	if _Iw[1].w > 0.5 then
		local _IW = _IQ(_Iw[1])
		local _IX = _Iw[2].w > _Iw[1].w * 0.2 and _IQ(_Iw[2]) or _IW:Lerp(_dJ, 0.45)
		_IV = { _IW, _IX }
	elseif _IB > 0 then
		
		local _IY = Color3.new(_Iy / _IB, _Iz / _IB, _IA / _IB):Lerp(_dJ, 0.6)
		_IV = { _IY, _dJ }
	else
		_IV = false
	end
	_Im[_Io] = _IV
	return _IV
end

local function _IZ(_Ja)
	if _ek.artAsset == _Ja then
		return
	end
	_ek.artAsset = _Ja
	_Ii.Image = _Ja or ""
	_ek.artAlpha = 0
	if not _Ja then
		_ek.c1, _ek.c2 = nil, nil
		_dS.version += 1
		return
	end
	task.spawn(function()
		local _Jb = _In(_Ja)
		if _ek.artAsset ~= _Ja then
			return
		end
		if _Jb then
			_ek.c1, _ek.c2 = _Jb[1], _Jb[2]
		else
			_ek.c1, _ek.c2 = nil, nil
		end
		_dS.version += 1
		_ep("coverColors")
	end)
end

local function _Jc(_Jd, _Je, _Jf)
	_IZ(_Ia(_Jf))
	local _Jg = _dO.display
	local _Jh = _dO.skyArt and _dO.lyricsEnabled and _ek.artAsset ~= nil and (_Jg == "Sky" or _Jg == "Skybox") and _dX.hasView()
	local _Ji = _Jh and 1 or 0
	_ek.artAlpha = _Z(_ek.artAlpha, _Ji, 1 - math.exp(-_Jd * 2.5))
	
	local _Jj = (_ek.c1 or _dJ)
	_Il.TintColor = _dJ:Lerp(_Jj, 0.2 * _ek.artAlpha)
	_Il.Saturation = 0.08 * _ek.artAlpha
	_Il.Enabled = _ek.artAlpha > 0.02
	if _ek.artAlpha < 0.01 then
		if _If.Enabled then
			_If.Enabled = false
		end
		return
	end
	local _Jk = table.clone(_dX.frameForKey("ART"))
	local _Jl = _Jk.th
	_Jk.R *= 1.3 
	local _Jm = _Jl * 8 * (1 + _dZ.beat * 0.025 + _dZ.level * 0.02)
	local _Jn = _dX.arcPoint(_Jk, 0, _Jl * 1.6 + math.sin(_Je * 0.5) * _Jl * 0.12)
	_Ie.Size = Vector3.new(_Jm, _Jm, 0.05)
	_Ie.CFrame = _dX.faceCF(_Jk, _Jn)
	local _Jo = _ek.artAlpha
	_Ii.ImageTransparency = 1 - _Jo * 0.7
	_Ig.BackgroundColor3 = _Jj
	_Ig.BackgroundTransparency = 1 - _Jo * (0.25 + _dZ.beat * 0.2)
	_If.Enabled = true
end


local _Jp = 28
local _Jq = {}
for _Jr = 1, _Jp do
	local _Js = _HR("Lyrics3D_Bar")
	_Js.Material = Enum.Material.Neon
	_Js.Transparency = 0.2
	_Js.Size = Vector3.new(0.2, 0.4, 0.2)
	_Jq[_Jr] = { part = _Js, h = 0.2, seed = math.random() * 10 }
end
local _Jt = _HR("Lyrics3D_GroundGlow", Vector3.new(14, 0.05, 14))

local _Ju = Instance.new("SurfaceGui")
_Ju.Face = Enum.NormalId.Top
_Ju.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
_Ju.CanvasSize = Vector2.new(256, 256)
_Ju.LightInfluence = 0
_Ju.Brightness = 1.5
_Ju.Enabled = false
_Ju.Parent = _Jt
local _Jv = {}
for _Jw = 1, 7 do
	local _Jx = Instance.new("Frame")
	local _Jy = 1 - (_Jw - 1) * 0.13
	_Jx.AnchorPoint = Vector2.new(0.5, 0.5)
	_Jx.Position = UDim2.fromScale(0.5, 0.5)
	_Jx.Size = UDim2.fromScale(_Jy, _Jy)
	_Jx.BackgroundTransparency = 0.88
	_Jx.BorderSizePixel = 0
	_Jx.Parent = _Ju
	local _Jz = Instance.new("UICorner")
	_Jz.CornerRadius = UDim.new(0.5, 0)
	_Jz.Parent = _Jx
	_Jv[_Jw] = _Jx
end
local _JA = Instance.new("PointLight")
_JA.Range = 16
_JA.Shadows = false
_JA.Parent = _Jt
local _JB, _JC = nil, 0
local _JD = RaycastParams.new()
_JD.FilterType = Enum.RaycastFilterType.Exclude

local function _JE()
	if _ek.c1 then
		return _ek.c1
	end
	return (_eg.colors())
end

local function _JF(_JG, _JH)
	local _JI = _o.Character
	local _JJ = _JI and _JI:FindFirstChild("HumanoidRootPart")
	local _JK = _dT.playing or (_ej.active and _ej.isPlaying)
	local _JL = _dO.visualizer and _dO.vizStyle == "Ring" and _JJ and _JK
	local _JM = _dO.groundGlow and _JJ and _JK
	if _JJ and (_JL or _JM) and _JH - _JC > 0.25 then
		_JC = _JH
		_JD.FilterDescendantsInstances = { _JI, _eA }
		local _JN = workspace:Raycast(_JJ.Position, Vector3.new(0, -14, 0), _JD)
		_JB = _JN and _JN.Position.Y or (_JJ.Position.Y - 3)
	end
	local _JO = _JE()
	if _JL and _JB then
		local _JP = Vector3.new(_JJ.Position.X, _JB, _JJ.Position.Z)
		local _JQ = _JH * 0.4
		for _JR, _JS in _Jq do
			local _JT = _JQ + (_JR - 1) / _Jp * math.pi * 2
			local _JU = (math.sin(_JH * 6 + _JS.seed * 3) + 1) * 0.5
			local _JV = 0.15 + _dZ.level * 2.2 * (0.45 + _JU * 0.55) + _dZ.beat * 1.1 * ((_JR % 3 == 0) and 1 or 0.5)
			_JS.h = _Z(_JS.h, _JV, 1 - math.exp(-_JG * 14))
			local _JW = _JP + Vector3.new(math.cos(_JT) * 3.6, _JS.h / 2 + 0.05, math.sin(_JT) * 3.6)
			_JS.part.Size = Vector3.new(0.2, _JS.h, 0.2)
			_JS.part.CFrame = CFrame.new(_JW) * CFrame.Angles(0, -_JT, 0)
			_JS.part.Color = _JO:Lerp(_dJ, _JU * 0.35)
			_JS.part.Transparency = 0.35
		end
	elseif _Jq[1].part.Transparency < 1 then
		for _JX, _JY in _Jq do
			_JY.part.Transparency = 1
			_JY.part.CFrame = CFrame.new(0, -10000, 0)
		end
	end
	if _JM and _JB then
		local _JZ = 0.5 + _dZ.level * 0.4 + _dZ.beat * 0.4
		_Jt.CFrame = CFrame.new(_JJ.Position.X, _JB + 0.05, _JJ.Position.Z)
		local _Ka = (9 + _JZ * 4) * _dO.fxIntensity
		_Jt.Size = Vector3.new(_Ka, 0.05, _Ka)
		local _Kb = 0.9 - math.min(0.06, _dZ.beat * 0.06)
		for _Kc, _Kd in _Jv do
			_Kd.BackgroundColor3 = _JO
			_Kd.BackgroundTransparency = _Kb
		end
		_Ju.Enabled = true
		_JA.Color = _JO
		_JA.Brightness = 0.4 + _JZ * 0.8
		_JA.Enabled = true
	elseif _Ju.Enabled then
		_Ju.Enabled = false
		_JA.Enabled = false
		_Jt.CFrame = CFrame.new(0, -10000, 0)
	end
end


local _Ke = _HR("Lyrics3D_FX")
_Ke.CFrame = CFrame.new()
local _Kf, _Kg = {}, 1
for _Kh = 1, 16 do
	local _Ki = Instance.new("Attachment")
	_Ki.Parent = _Ke
	local _Kj = Instance.new("ParticleEmitter")
	_Kj.Texture = _HQ
	_Kj.Rate = 0
	_Kj.LightEmission = 1
	_Kj.LightInfluence = 0
	_Kj.SpreadAngle = Vector2.new(180, 180)
	_Kj.Drag = 2
	_Kj.RotSpeed = NumberRange.new(-120, 120)
	_Kj.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.2), NumberSequenceKeypoint.new(1, 1) })
	_Kj.Parent = _Ki
	_Kf[_Kh] = { att = _Ki, pe = _Kj }
end


function _ek.burst(_Kk, _Kl, _Km, _Kn, _Ko, _Kp, _Kq)
	local _Kr = _Kf[_Kg]
	_Kg = _Kg % #_Kf + 1
	_Kr.att.WorldPosition = _Kk
	local _Ks = _Kr.pe
	_Ks.Color = ColorSequence.new(_Kl:Lerp(_dJ, 0.5), _Kl)
	_Ks.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, _Km), NumberSequenceKeypoint.new(1, 0) })
	_Ks.Speed = NumberRange.new(_Ko * 0.4, _Ko)
	_Ks.Lifetime = NumberRange.new(_Kp * 0.6, _Kp)
	_Ks.Acceleration = Vector3.new(0, -(_Kq or 0), 0)
	_Ks:Emit(math.max(1, math.floor(_Kn * (_dZ.quality or 1) + 0.5)))
end


local _Kt = nil
local function _Ku(_Kv)
	if not _dO.wordBurst or not _Kv then
		return
	end
	local _Kw = 0
	for _Kx, _Ky in _dX.wordActive do
		local _Kz = _Ky.spec
		if _Kz and _Kz.lineRef == _Kv and _Ky.part and _Ky.size and _Kw < 10 then
			_Kw += 1
			local _KA = _Ky.size.Y
			local _KB = (_Kz.bad and _bJ.RED) or _Kz.singer or _Ky.label.TextColor3
			if _KB == _dJ then
				_KB = _JE()
			end
			_ek.burst(_Ky.part.Position, _KB, _KA * 0.18, 7, _KA * 2.2, 0.7, 0)
		end
	end
end

local function _KC(_KD)
	local _KE = workspace.CurrentCamera
	if not _KE then
		return
	end
	local _KF = _KE.CFrame.LookVector
	local _KG = Vector3.new(_KF.X, 0, _KF.Z)
	_KG = _KG.Magnitude > 1e-3 and _KG.Unit or Vector3.new(0, 0, -1)
	local _KH = Vector3.new(-_KG.Z, 0, _KG.X)
	local _KI = _KE.CFrame.Position
	local _KJ, _KK = _ek.c1 or _JE(), _ek.c2 or Color3.fromHSV(math.random(), 0.6, 1)
	for _KL = 1, 6 do
		task.delay((_KL - 1) * 0.28, function()
			if not _x.alive then
				return
			end
			local _KM = 140 + math.random() * 60
			local _KN = _KI + _KG * _KM + _KH * (math.random() - 0.5) * _KM * 1.1 + Vector3.new(0, 45 + math.random() * 45, 0)
			local _KO = (_KL % 2 == 0) and _KK or _KJ
			if math.random() < 0.3 then
				_KO = Color3.fromHSV(math.random(), 0.55, 1)
			end
			_ek.burst(_KN, _KO, 3.2, 70, 55, 2.2, 18)
			_ek.burst(_KN, _dJ, 1.6, 25, 25, 1.2, 10)
		end)
	end
end

_em("chorus", function(_KP)
	local _KQ = _dT.song()
	if _dO.chorusFireworks and _KQ and not _KQ.fireworksDone and _dT.started then
		_KQ.fireworksDone = true
		_KC(_KQ)
	end
end)


_ek.shake = 0
_em("drop", function(_KR)
	if _dO.cameraShake then
		_ek.shake = math.max(_ek.shake, 0.55 * _KR)
	end
end)
local function _KS(_KT)
	if _ek.shake < 0.005 then
		return
	end
	local _KU = workspace.CurrentCamera
	if not _KU then
		return
	end
	
	local _KV = _ek.shake
	local _KW = os.clock() * 38
	_KU.CFrame *= CFrame.Angles(math.rad(math.sin(_KW) * _KV), math.rad(math.cos(_KW * 1.3) * _KV), math.rad(math.sin(_KW * 0.7) * _KV * 0.6))
	_ek.shake *= math.exp(-_KT * 5)
end


local _KX = _HR("Lyrics3D_Intro")
local _KY = _HV(_KX, 1400, 300)
local _KZ = Instance.new("TextLabel")
_KZ.BackgroundTransparency = 1
_KZ.Size = UDim2.new(1, 0, 0, 190)
_KZ.TextScaled = true
_KZ.TextColor3 = _dJ
_KZ.TextStrokeTransparency = 1
_KZ.Parent = _KY
local _La = Instance.new("UIGradient")
_La.Rotation = 90
_La.Parent = _KZ
local _Lb = Instance.new("TextLabel")
_Lb.BackgroundTransparency = 1
_Lb.Position = UDim2.fromOffset(0, 196)
_Lb.Size = UDim2.new(1, 0, 0, 90)
_Lb.TextScaled = true
_Lb.TextColor3 = _dJ
_Lb.Parent = _KY
local _Lc = nil

local function _Ld(_Le)
	local _Lf = workspace.CurrentCamera
	if not _dO.songIntro or not _dO.lyricsEnabled or not _Lf or not _Le then
		return
	end
	local _Lg = _Lf.CFrame.LookVector
	local _Lh = Vector3.new(_Lg.X, 0, _Lg.Z)
	_Lh = _Lh.Magnitude > 1e-3 and _Lh.Unit or Vector3.new(0, 0, -1)
	_KZ.Text = _cc.show(_Le.title or "", false)
	_Lb.Text = (_Le.artist and _Le.artist ~= "") and _cc.show(_Le.artist, false) or ""
	_KZ.FontFace = _dt(_dO.font)
	_Lb.FontFace = _dt(_dO.font)
	local _Li, _Lj = _eg.colors()
	_La.Color = ColorSequence.new(_dJ, _Li)
	_Lb.TextColor3 = _Lj:Lerp(_dJ, 0.3)
	_Lc = { t0 = os.clock(), dir = _Lh }
end

local function _Lk(_Ll)
	if not _Lc then
		return
	end
	local _Lm = _Ll - _Lc.t0
	local _Ln = 5.5
	local _Lo = workspace.CurrentCamera
	if _Lm > _Ln or not _Lo then
		_Lc = nil
		_KY.Enabled = false
		return
	end
	local _Lp = 320
	local _Lq = 70
	local _Lr = _Lc.dir
	local _Ls = Vector3.new(-_Lr.Z, 0, _Lr.X)
	
	local _Lt = _Lm / _Ln
	local _Lu = (0.5 - _Lt) * 2
	_Lu = _Lu * _Lu * _Lu * _Lp * 0.9
	local _Lv = _Lo.CFrame.Position
	local _Lw = _Lv + _Lr * _Lp + _Ls * _Lu + Vector3.new(0, _Lp * 0.32, 0)
	_KX.Size = Vector3.new(_Lq * 1400 / 300, _Lq, 0.05)
	_KX.CFrame = CFrame.lookAt(_Lw, Vector3.new(_Lv.X, _Lw.Y, _Lv.Z)) * CFrame.Angles(0, 0, 0)
	local _Lx = math.min(1, _Lm / 0.6, (_Ln - _Lm) / 0.8)
	_KZ.TextTransparency = 1 - _Lx
	_Lb.TextTransparency = 1 - _Lx * 0.85
	_KY.Enabled = true
end


local _Ly = nil
function _ek.update(_Lz, _LA)
	local _LB = _dT.song()
	if _LB ~= _Ly then
		local _LC = _Ly ~= nil
		_Ly = _LB
		_Kt = nil
		if _LC and _LB then
			_Ld(_LB)
		end
	end
	local _LD = _LB and _LB.parsed and _LB.parsed.lines
	local _LE = _LD and _dW.index and _LD[_dW.index] or nil
	if _LE ~= _Kt then
		if _Kt and not _dW.jumped then
			_Ku(_Kt)
		end
		_Kt = _LE
	end
	_Jc(_Lz, _LA, _LB)
	_JF(_Lz, _LA)
	_Lk(_LA)
	_KS(_Lz)
	if _ek.update2 then
		_ek.update2(_Lz, _LA)
	end
end

function _ek.clearWorld()
	_Lc = nil
	_KY.Enabled = false
	_If.Enabled = false
	_Il.Enabled = false
end
_ek.startIntro = _Ld
end



do
local function _LF(_LG, _LH)
	local _LI = Instance.new("Part")
	_LI.Name = _LG
	_LI.Anchored = true
	_LI.CanCollide = false
	_LI.CanQuery = false
	_LI.CanTouch = false
	_LI.CastShadow = false
	_LI.Material = Enum.Material.Neon
	_LI.Transparency = 1
	if _LH then
		_LI.Shape = _LH
	end
	_LI.CFrame = CFrame.new(0, -10000, 0)
	_LI.Parent = _eA
	return _LI
end
local _LJ = CFrame.new(0, -10000, 0)
local function _LK()
	local _LL, _LM = _eg.colors()
	return _ek.c1 or _LL, _ek.c2 or _LM
end
local function _LN()
	local _LO = _o.Character
	return _LO and _LO:FindFirstChild("HumanoidRootPart")
end
local function _LP()
	return _dT.playing or (_ej.active and _ej.isPlaying)
end


local _LQ = 32
local _LR = {}
for _LS = 1, _LQ do
	_LR[_LS] = { part = _LF("Lyrics3D_Spec"), h = 0.1, seed = math.random() * 10 }
end

local _LT = 10
local _LU = {}
for _LV = 1, _LT do
	_LU[_LV] = _LF("Lyrics3D_Orb", Enum.PartType.Ball)
end

local _LW = {}
for _LX = 1, 8 do
	
	local _LY = _LF("Lyrics3D_Ring")
	local _LZ = Instance.new("SurfaceGui")
	_LZ.Face = Enum.NormalId.Top
	_LZ.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_LZ.CanvasSize = Vector2.new(512, 512)
	_LZ.LightInfluence = 0
	_LZ.Brightness = 2
	_LZ.MaxDistance = 1000
	_LZ.Enabled = false
	_LZ.Parent = _LY
	local _Ma = Instance.new("Frame")
	_Ma.BackgroundTransparency = 1
	_Ma.Size = UDim2.new(1, -24, 1, -24)
	_Ma.Position = UDim2.fromOffset(12, 12)
	_Ma.Parent = _LZ
	local _Mb = Instance.new("UICorner")
	_Mb.CornerRadius = UDim.new(0.5, 0)
	_Mb.Parent = _Ma
	local _Mc = Instance.new("UIStroke")
	_Mc.Thickness = 8
	_Mc.Parent = _Ma
	_LW[_LX] = { part = _LY, gui = _LZ, stroke = _Mc, t0 = -1 }
end
local _Md = 1
local function _Me(_Mf, _Mg, _Mh, _Mi)
	local _Mj = _LN()
	if not _Mj then
		return
	end
	local _Mk = _LW[_Md]
	_Md = _Md % #_LW + 1
	_Mk.t0, _Mk.maxR, _Mk.dur, _Mk.color, _Mk.thick = os.clock(), _Mf * _dO.fxIntensity, _Mg, _Mh, _Mi or 0.15
	_Mk.pos = _Mj.Position - Vector3.new(0, 2.9, 0)
end
_em("drop", function(_Ml)
	if _dO.shockwave then
		local _Mm = _LK()
		_Me(34 * _Ml, 1.1, _Mm, 0.3)
	end
end)


local _Mn = _LF("Lyrics3D_Spots")
_Mn.Size = Vector3.one
local _Mo = {}
for _Mp = 1, 4 do
	local _Mq = Instance.new("Attachment")
	_Mq.Parent = _Mn
	local _Mr = Instance.new("Attachment")
	_Mr.Parent = _Mn
	local _Ms = Instance.new("Beam")
	_Ms.Attachment0, _Ms.Attachment1 = _Mq, _Mr
	_Ms.FaceCamera = true
	_Ms.LightEmission = 1
	_Ms.LightInfluence = 0
	_Ms.Width0, _Ms.Width1 = 4, 40
	_Ms.Segments = 2
	_Ms.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.7, 0.75), NumberSequenceKeypoint.new(1, 1) })
	_Ms.Enabled = false
	_Ms.Parent = _Mn
	_Mo[_Mp] = { a0 = _Mq, a1 = _Mr, beam = _Ms, phase = _Mp * 1.9 }
end
local _Mt = 0


local _Mu = _LF("Lyrics3D_Aura")
_Mu.Size = Vector3.new(4, 5, 4)
local _Mv = Instance.new("ParticleEmitter")
_Mv.Texture = "rbxasset://textures/particles/sparkles_main.dds"
_Mv.Shape = Enum.ParticleEmitterShape.Box
_Mv.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
_Mv.LightEmission = 1
_Mv.LightInfluence = 0
_Mv.Rate = 0
_Mv.Lifetime = NumberRange.new(0.8, 1.6)
_Mv.Speed = NumberRange.new(1, 3)
_Mv.EmissionDirection = Enum.NormalId.Top
_Mv.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) })
_Mv.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
_Mv.Parent = _Mu

local _Mw, _Mx = 0, nil
function _ek.update2(_My, _Mz)
	local _MA = _LN()
	local _MB = _LP()
	local _MC, _MD = _LK()
	local _ME = _dO.fxIntensity
	local _MF = _dO.vizStyle
	local _MG = _dT.song()

	
	if _MG ~= _Mx then
		local _MH = _Mx ~= nil
		_Mx = _MG
		if _MH and _MG and _dO.songConfetti and _ek.burst then
			local _MI = workspace.CurrentCamera
			if _MI then
				local _MJ = _MI.CFrame.LookVector
				local _MK = Vector3.new(_MJ.X, 0, _MJ.Z)
				_MK = _MK.Magnitude > 1e-3 and _MK.Unit or Vector3.new(0, 0, -1)
				local _ML = Vector3.new(-_MK.Z, 0, _MK.X)
				for _MM = 1, 5 do
					task.delay((_MM - 1) * 0.12, function()
						local _MN = _MI.CFrame.Position + _MK * 40 + _ML * (_MM - 3) * 12 + Vector3.new(0, 22, 0)
						_ek.burst(_MN, Color3.fromHSV(math.random(), 0.6, 1), 0.9 * _ME, math.floor(40 * _ME), 22, 2.6, 14)
					end)
				end
			end
		end
	end

	
	local _MO = _dO.visualizer and _MF == "Spectrum" and _MB and _dO.display ~= "Screen" and _dX.hasView()
	if _MO then
		local _MP = _dX.frameForKey("SPEC")
		local _MQ = _MP.th
		local _MR = math.min(_MP.R * 1.2, _MQ * 22)
		for _MS, _MT in _LR do
			local _MU = (_MS - 0.5) / _LQ
			local _MV = (math.sin(_Mz * (5 + _MS % 5) + _MT.seed * 4) + 1) * 0.5
			local _MW = 1 - math.abs(_MU - 0.5) * 1.2
			local _MX = _MQ * (0.08 + (_dZ.level * 2.2 * _MV + _dZ.beat * 0.9) * _MW * _ME)
			_MT.h = _Z(_MT.h, _MX, 1 - math.exp(-_My * 16))
			local _MY = (_MU - 0.5) * _MR
			local _MZ = _dX.arcPoint(_MP, _MY, -_MQ * 1.3 + _MT.h / 2)
			_MT.part.Size = Vector3.new(_MQ * 0.22, math.max(0.05, _MT.h), 0.05)
			_MT.part.CFrame = _dX.faceCF(_MP, _MZ)
			_MT.part.Color = _MC:Lerp(_MD, _MU)
			_MT.part.Transparency = 0.25
		end
	elseif _LR[1].part.Transparency < 1 then
		for _Na, _Nb in _LR do
			_Nb.part.Transparency = 1
			_Nb.part.CFrame = _LJ
		end
	end

	
	if _dO.visualizer and _MF == "Orbit" and _MB and _MA then
		for _Nc, _Nd in _LU do
			local _Ne = _Mz * (0.9 + _dZ.level * 0.8) + (_Nc - 1) / _LT * math.pi * 2
			local _Nf = 3.4 + _dZ.beat * 0.8
			local _Ng = math.sin(_Mz * 2 + _Nc) * 1.2 + _dZ.level * 1.5
			_Nd.Position = _MA.Position + Vector3.new(math.cos(_Ne) * _Nf, _Ng, math.sin(_Ne) * _Nf)
			local _Nh = (0.35 + _dZ.beat * 0.35 + _dZ.level * 0.2) * _ME
			_Nd.Size = Vector3.new(_Nh, _Nh, _Nh)
			_Nd.Color = _MC:Lerp(_MD, (_Nc % 3) / 2)
			_Nd.Transparency = 0.1
		end
	elseif _LU[1].Transparency < 1 then
		for _Ni, _Nj in _LU do
			_Nj.Transparency = 1
			_Nj.CFrame = _LJ
		end
	end

	
	if _dO.visualizer and _MF == "Pulse" and _MB and _dZ.beat > 0.7 and _Mz - _Mw > 0.25 then
		_Mw = _Mz
		_Me(12 + _dZ.level * 8, 0.8, _MC:Lerp(_MD, math.random()), 0.12)
	end
	for _Nk, _Nl in _LW do
		if _Nl.t0 >= 0 then
			local _Nm = (_Mz - _Nl.t0) / _Nl.dur
			if _Nm >= 1 then
				_Nl.t0 = -1
				_Nl.gui.Enabled = false
				_Nl.part.CFrame = _LJ
			else
				local _Nn = 1 - (1 - _Nm) ^ 3
				local _No = 1 + _Nl.maxR * 2 * _Nn
				_Nl.part.Size = Vector3.new(_No, 0.05, _No)
				_Nl.part.CFrame = CFrame.new(_Nl.pos + Vector3.new(0, 0.08, 0))
				_Nl.stroke.Color = _Nl.color
				
				_Nl.stroke.Thickness = math.max(2, (_Nl.thick * 60) * (1 - _Nm) + 3)
				_Nl.stroke.Transparency = _Nm ^ 1.5
				_Nl.gui.Enabled = true
			end
		end
	end

	
	local _Np = _MG and _MG.parsed and _MG.parsed.lines
	local _Nq = _Np and _dW.index and _Np[_dW.index]
	local _Nr = _dO.skyBeams and _MB and _Nq ~= nil and _Nq.chorus == true
	_Mt = _Z(_Mt, _Nr and 1 or 0, 1 - math.exp(-_My * 3))
	local _Ns = workspace.CurrentCamera
	if _Mt > 0.02 and _Ns then
		local _Nt = _Ns.CFrame.LookVector
		local _Nu = Vector3.new(_Nt.X, 0, _Nt.Z)
		_Nu = _Nu.Magnitude > 1e-3 and _Nu.Unit or Vector3.new(0, 0, -1)
		local _Nv = Vector3.new(-_Nu.Z, 0, _Nu.X)
		local _Nw = _Ns.CFrame.Position
		_Mn.CFrame = CFrame.new()
		for _Nx, _Ny in _Mo do
			local _Nz = (_Nx - 2.5) * 55
			local _NA = _Nw + _Nu * 120 + _Nv * _Nz - Vector3.new(0, 30, 0)
			local _NB = math.sin(_Mz * 0.9 + _Ny.phase) * 70
			local _NC = _NA + Vector3.new(0, 260, 0) + _Nv * _NB + _Nu * math.cos(_Mz * 0.7 + _Ny.phase) * 40
			_Ny.a0.WorldPosition = _NA
			_Ny.a1.WorldPosition = _NC
			_Ny.beam.Color = ColorSequence.new(_Nx % 2 == 0 and _MC or _MD)
			_Ny.beam.Brightness = (1.5 + _dZ.beat * 2) * _Mt * _ME
			_Ny.beam.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1 - 0.65 * _Mt), NumberSequenceKeypoint.new(0.7, 1 - 0.25 * _Mt), NumberSequenceKeypoint.new(1, 1),
			})
			_Ny.beam.Enabled = true
		end
	elseif _Mo[1].beam.Enabled then
		for _ND, _NE in _Mo do
			_NE.beam.Enabled = false
		end
	end

	
	if _dO.aura and _MA and _MB then
		_Mu.CFrame = _MA.CFrame
		_Mv.Color = ColorSequence.new(_MC, _MD)
		_Mv.Rate = (14 + _dZ.level * 30 + _dZ.beat * 40) * _ME
	elseif _Mv.Rate ~= 0 then
		_Mv.Rate = 0
	end
end
end




local function _NF(_NG, _NH, _NI)
	local _NJ = Instance.new(_NG)
	local _NK
	if _NH then
		for _NL, _NM in _NH do
			if _NL == "Parent" then
				_NK = _NM
			elseif _NL == "ClearTextOnFocusLost" then
				
				pcall(function()
					_NJ[_NL] = _NM
				end)
			else
				_NJ[_NL] = _NM
			end
		end
	end
	if _NI then
		for _NN, _NO in _NI do
			_NO.Parent = _NJ
		end
	end
	if _NK then
		_NJ.Parent = _NK
	end
	return _NJ
end
local function _NP(_NQ, _NR)
	return _NF("UICorner", { CornerRadius = UDim.new(0, _NR or 8), Parent = _NQ })
end
local function _NS(_NT, _NU, _NV, _NW)
	return _NF("UIStroke", {
		Color = _NU or _cJ.stroke, Thickness = _NV or 1, Transparency = _NW or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = _NT,
	})
end
local function _NX(_NY, _NZ, _Oa, _Ob, _Oc)
	return _NF("UIPadding", {
		PaddingTop = UDim.new(0, _NZ), PaddingRight = UDim.new(0, _Oa or _NZ),
		PaddingBottom = UDim.new(0, _Ob or _NZ), PaddingLeft = UDim.new(0, _Oc or _Oa or _NZ), Parent = _NY,
	})
end
local function _Od(_Oe, _Of, _Og, _Oh)
	local _Oi = _g:Create(_Oe, TweenInfo.new(_Of, _Oh or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), _Og)
	_Oi:Play()
	return _Oi
end





do
	local _Oj = 44100
	local function _Ok(_Ol)
		local _Om = #_Ol
		local _On = buffer.create(44 + _Om * 2)
		buffer.writestring(_On, 0, "RIFF")
		buffer.writeu32(_On, 4, 36 + _Om * 2)
		buffer.writestring(_On, 8, "WAVEfmt ")
		buffer.writeu32(_On, 16, 16)
		buffer.writeu16(_On, 20, 1)
		buffer.writeu16(_On, 22, 1)
		buffer.writeu32(_On, 24, _Oj)
		buffer.writeu32(_On, 28, _Oj * 2)
		buffer.writeu16(_On, 32, 2)
		buffer.writeu16(_On, 34, 16)
		buffer.writestring(_On, 36, "data")
		buffer.writeu32(_On, 40, _Om * 2)
		for _Oo = 1, _Om do
			buffer.writei16(_On, 44 + (_Oo - 1) * 2, math.clamp(math.floor(_Ol[_Oo] * 32767), -32768, 32767))
		end
		return buffer.tostring(_On)
	end
	local _Op = Random.new(7)
	
	local function _Oq(_Or, _Os, _Ot, _Ou, _Ov)
		_Ov = _Ov or 0.0012
		local _Ow = math.floor(_Os * _Oj)
		local _Ox = {}
		for _Oy, _Oz in _Ot do
			local _OA = math.exp(-1 / (_Oz[2] * _Oj))
			_Ox[_Oy] = { a1 = 2 * _OA * math.cos(2 * math.pi * _Oz[1] / _Oj), a2 = -_OA * _OA, y1 = 0, y2 = 0, g = _Oz[3] * (1 - _OA) * 2 }
		end
		local _OB = math.floor(0.09 * _Oj)
		for _OC = 0, _OB - 1 do
			local _OD = 0
			if _OC < _Ov * _Oj then
				_OD = _Op:NextNumber(-1, 1) * (1 - _OC / (_Ov * _Oj))
			end
			local _OE = 0
			for _OF, _OG in _Ox do
				local _OH = _OG.a1 * _OG.y1 + _OG.a2 * _OG.y2 + _OD
				_OG.y2, _OG.y1 = _OG.y1, _OH
				_OE += _OH * _OG.g
			end
			local _OI = _Ow + _OC + 1
			_Or[_OI] = (_Or[_OI] or 0) + _OE * _Ou
		end
	end
	
	local function _OJ(_OK, _OL, _OM, _ON, _OO)
		local _OP = math.floor(_ON * _Oj)
		local _OQ, _OR = 0, 0
		for _OS = 0, _OP - 1 do
			local _OT = _OS / _OP
			local _OU = _OL + (_OM - _OL) * (_OT * _OT * (3 - 2 * _OT))
			local _OV = 0.985
			local _OW, _OX = 2 * _OV * math.cos(2 * math.pi * _OU / _Oj), -_OV * _OV
			local _OY = _OW * _OQ + _OX * _OR + _Op:NextNumber(-1, 1)
			_OR, _OQ = _OQ, _OY
			local _OZ = math.sin(math.pi * _OT) ^ 1.6
			_OK[_OS + 1] = (_OK[_OS + 1] or 0) + _OY * (1 - _OV) * 1.6 * _OZ * _OO
		end
	end
	local function _Pa(_Pb)
		
		local _Pc, _Pd = 0, 1e-6
		for _Pe in _Pb do
			_Pc = math.max(_Pc, _Pe)
		end
		for _Pf = 1, _Pc do
			_Pb[_Pf] = _Pb[_Pf] or 0
			_Pd = math.max(_Pd, math.abs(_Pb[_Pf]))
		end
		local _Pg = math.min(_Pc, 400)
		for _Ph = 0, _Pg - 1 do
			_Pb[_Pc - _Ph] *= _Ph / _Pg
		end
		for _Pi = 1, _Pc do
			_Pb[_Pi] = _Pb[_Pi] / _Pd * 0.9
		end
		return _Pb
	end
	local _Pr = {
		hover = function()
			local _Pj = {}
			_Oq(_Pj, 0, { { 5200, 0.004, 1 }, { 2300, 0.006, 0.5 } }, 1, 0.0006)
			return _Pa(_Pj)
		end,
		click = function()
			local _Pk = {}
			_Oq(_Pk, 0, { { 2900, 0.012, 1 }, { 1150, 0.02, 0.8 }, { 5600, 0.004, 0.5 } }, 1)
			return _Pa(_Pk)
		end,
		tab = function()
			local _Pl = {}
			_Oq(_Pl, 0, { { 1900, 0.016, 1 }, { 760, 0.028, 0.9 } }, 1)
			return _Pa(_Pl)
		end,
		on = function()
			local _Pm = {}
			_Oq(_Pm, 0, { { 2100, 0.01, 1 }, { 900, 0.018, 0.6 } }, 0.75)
			_Oq(_Pm, 0.038, { { 3300, 0.012, 1 }, { 1300, 0.02, 0.6 } }, 1)
			return _Pa(_Pm)
		end,
		off = function()
			local _Pn = {}
			_Oq(_Pn, 0, { { 3000, 0.01, 1 }, { 1250, 0.018, 0.6 } }, 1)
			_Oq(_Pn, 0.04, { { 1900, 0.012, 1 }, { 780, 0.022, 0.6 } }, 0.7)
			return _Pa(_Pn)
		end,
		open = function()
			local _Po = {}
			_OJ(_Po, 500, 2600, 0.16, 0.8)
			_Oq(_Po, 0.13, { { 2400, 0.014, 1 }, { 950, 0.024, 0.8 } }, 0.9)
			return _Pa(_Po)
		end,
		close = function()
			local _Pp = {}
			_Oq(_Pp, 0, { { 2200, 0.012, 1 }, { 880, 0.02, 0.8 } }, 0.9)
			_OJ(_Pp, 2400, 450, 0.15, 0.8)
			return _Pa(_Pp)
		end,
		pop = function()
			local _Pq = {}
			_Oq(_Pq, 0, { { 1450, 0.03, 1 }, { 2900, 0.012, 0.5 } }, 1, 0.002)
			return _Pa(_Pq)
		end,
	}
	local _Ps = { hover = 0.18, click = 0.42, tab = 0.4, on = 0.42, off = 0.38, open = 0.38, close = 0.38, pop = 0.35, tick = 0.35 }
	local _Pt, _Pu = {}, {}
	local _Pv

	function _ea.initSounds()
		if _Pv then
			return
		end
		_Pv = _D:give(Instance.new("Folder"))
		_Pv.Name = "Lyrics3D_UISounds"
		_Pv.Parent = _p
		local function _Pw(_Px, _Py)
			local _Pz = {}
			for _PA = 1, (_Px == "hover" or _Px == "tick") and 4 or 2 do
				local _PB = Instance.new("Sound")
				_PB.SoundId = _Py
				_PB.Volume = _Ps[_Px] or 0.4
				_PB.Parent = _Pv
				_Pz[_PA] = _PB
			end
			_Pt[_Px] = { list = _Pz, i = 1 }
		end
		_Pw("tick", "rbxasset://sounds/volume_slider.ogg")
		task.spawn(function()
			if not (_O.ok and _O.localAudio) then
				return
			end
			_ej.ensureDir("Lyrics3D")
			_ej.ensureDir("Lyrics3D/ui")
			for _PC, _PD in _Pr do
				local _PE = "Lyrics3D/ui/" .. _PC .. "1.wav"
				local _PH = pcall(function()
					local _PF, _PG = pcall(_O.exists, _PE)
					if not (_PF and _PG) then
						_O.write(_PE, _Ok(_PD()))
					end
				end)
				if _PH then
					local _PI, _PJ = pcall(_eh.asset, _PE)
					if _PI and _PJ and _PJ ~= "" then
						_Pw(_PC, _PJ)
					end
				end
				task.wait()
			end
		end)
	end

	function _ea.sound(_PK)
		if not _dO.uiSounds then
			return
		end
		local _PL = _Pt[_PK]
		if not _PL then
			return
		end
		local _PM = os.clock()
		
		local _PN = (_PK == "hover" and 0.045) or (_PK == "tick" and 0.035) or 0.02
		if _Pu[_PK] and _PM - _Pu[_PK] < _PN then
			return
		end
		_Pu[_PK] = _PM
		local _PO = _PL.list[_PL.i]
		_PL.i = _PL.i % #_PL.list + 1
		_PO.Volume = (_Ps[_PK] or 0.4) * _dO.uiVolume * 2
		_PO.PlaybackSpeed = 1 + (_PK == "hover" and (math.random() - 0.5) * 0.06 or 0)
		_PO.TimePosition = 0
		_PO:Play()
	end
end
local function _PP(_PQ)
	_PQ.BackgroundTransparency = _PQ.BackgroundTransparency or 1
	_PQ.FontFace = _PQ.FontFace or _cM
	_PQ.TextColor3 = _PQ.TextColor3 or _cJ.text
	_PQ.TextSize = _PQ.TextSize or 13
	_PQ.TextXAlignment = _PQ.TextXAlignment or Enum.TextXAlignment.Left
	_PQ.TextTruncate = _PQ.TextTruncate or Enum.TextTruncate.AtEnd
	return _NF("TextLabel", _PQ)
end
local function _PR(_PS, _PT, _PU)
	_PS:SetAttribute("BaseColor", _PT)
	_PS:SetAttribute("HoverColor", _PU or _PT:Lerp(_dJ, 0.07))
	_PS.BackgroundColor3 = _PT
end
local function _PV(_PW, _PX)
	local _PY = _PW.BackgroundColor3 or _cJ.panel2
	local _PZ = _PW.Hover
	local _Qa = _PW.Radius or 8
	_PW.Hover = nil
	_PW.Radius = nil
	_PW.AutoButtonColor = false
	_PW.BackgroundColor3 = _PY
	_PW.FontFace = _PW.FontFace or _cN
	_PW.TextColor3 = _PW.TextColor3 or _cJ.text
	_PW.TextSize = _PW.TextSize or 13
	
	local _Qb = _PW.Sound
	_PW.Sound = nil
	if _Qb == nil then
		_Qb = "click"
	end
	local _Qc = _NF("TextButton", _PW)
	_NP(_Qc, _Qa)
	_PR(_Qc, _PY, _PZ)
	
	local _Qd = _NF("UIScale", { Parent = _Qc })
	_Qc.MouseEnter:Connect(function()
		_Od(_Qc, 0.12, { BackgroundColor3 = _Qc:GetAttribute("HoverColor") })
		if _Qc.BackgroundTransparency < 1 or _Qc.Text ~= "" then
			_ea.sound("hover")
		end
	end)
	_Qc.MouseLeave:Connect(function()
		_Od(_Qc, 0.16, { BackgroundColor3 = _Qc:GetAttribute("BaseColor") })
		_Od(_Qd, 0.16, { Scale = 1 })
	end)
	_Qc.MouseButton1Down:Connect(function()
		_Od(_Qd, 0.08, { Scale = 0.955 })
	end)
	_Qc.MouseButton1Up:Connect(function()
		_Od(_Qd, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
	_Qc.MouseButton1Click:Connect(function()
		if _Qb then
			_ea.sound(_Qb)
		end
		if _PX then
			_PX()
		end
	end)
	return _Qc
end
local function _Qe(_Qf)
	return _Qf.UserInputType == Enum.UserInputType.MouseButton1 or _Qf.UserInputType == Enum.UserInputType.Touch
end



local _Qg = {}



_Qg.IDS = {
	home = "", music = "", mic = "", palette = "", grid = "", list = "", headphones = "", lyrics = "", pen = "",
	type = "", cloud = "", sparkle = "", monitor = "", bookmark = "", gear = "", search = "", close = "",
	minimize = "", play = "", pause = "", stop = "", next = "", prev = "", shuffle = "", ["repeat"] = "",
	heart = "", heartFill = "", plus = "", trash = "", clock = "", keyboard = "", chart = "", eye = "",
	folder = "", volume = "", timer = "", star = "", check = "", chevronDown = "", chevronLeft = "",
	chevronRight = "", refresh = "", sun = "", moon = "", layers = "", info = "", disc = "", upNext = "",
	wand = "", logo = "",
}
_Qg.cache = {}

function _Qg.image(_Qh)
	local _Qi = _Qg.cache[_Qh]
	if _Qi ~= nil then
		return _Qi or nil
	end
	local _Qj = _Qg.IDS[_Qh]
	local _Qk = false
	if _Qj and _Qj ~= "" then
		_Qk = (tonumber(_Qj) and ("rbxassetid://" .. _Qj)) or _Qj
	else
		local _Ql = "Lyrics3D/icons/" .. _Qh .. ".png"
		local _Qm, _Qn = pcall(function()
			return _O.ok and _O.exists(_Ql)
		end)
		if _Qm and _Qn then
			local _Qo, _Qp = pcall(_eh.asset, _Ql)
			_Qk = _Qo and _Qp or false
		end
	end
	_Qg.cache[_Qh] = _Qk
	return _Qk or nil
end

function _Qg.put(_Qq, _Qr, _Qs, _Qt, _Qu)
	local _Qv = _Qg.image(_Qr)
	if not _Qv then
		return nil
	end
	if _Qq:IsA("TextButton") or _Qq:IsA("TextLabel") then
		_Qq.Text = ""
	end
	local _Qw = _NF("ImageLabel", {
		Name = "Ico", BackgroundTransparency = 1, Image = _Qv, ImageColor3 = _Qt or _cJ.text, ScaleType = Enum.ScaleType.Fit,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(_Qs, _Qs),
		ZIndex = _Qq.ZIndex + 1, Parent = _Qq,
	})
	if _Qu then
		for _Qx, _Qy in _Qu do
			_Qw[_Qx] = _Qy
		end
	end
	return _Qw
end
function _Qg.chevron(_Qz, _QA)
	_Qg.put(_QA, _Qz, 14)
	return _QA
end
function _Qg.cross(_QB, _QC)
	if _Qg.put(_QB, "close", math.floor(_QC * 1.25)) then
		return _QB
	end
	_QB.Text = ""
	for _QD, _QE in { 45, -45 } do
		local _QF = _NF("Frame", {
			BackgroundColor3 = _cJ.text, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(_QC, 2), Rotation = _QE, Parent = _QB,
		})
		_NP(_QF, 1)
	end
	return _QB
end
function _Qg.pauseBars(_QG, _QH)
	local _QI, _QJ = _Qg.image("pause"), _Qg.image("play")
	if _QI and _QJ then
		
		local _QK = math.floor(_QH * 1.1)
		_Qg.put(_QG, "play", _QK, nil, { Name = "PlayIco", Position = UDim2.new(0.5, 1, 0.5, 0) })
		return _Qg.put(_QG, "pause", _QK, nil, { Name = "PauseBars", Visible = false })
	end
	local _QL = _NF("Frame", {
		Name = "PauseBars", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(math.floor(_QH * 0.8), _QH), Visible = false, Parent = _QG,
	})
	for _QM = 0, 1 do
		local _QN = _NF("Frame", { BackgroundColor3 = _cJ.text, BorderSizePixel = 0, Size = UDim2.new(0.34, 0, 1, 0), Position = UDim2.fromScale(_QM * 0.66, 0), Parent = _QL })
		_NP(_QN, 2)
	end
	return _QL
end
function _Qg.setPlaying(_QO, _QP)
	local _QQ = _QO:FindFirstChild("PauseBars")
	local _QR = _QO:FindFirstChild("PlayIco")
	if _QR and _QQ then
		_QQ.Visible = _QP
		_QR.Visible = not _QP
		_QO.Text = ""
	elseif _QQ then
		_QQ.Visible = _QP
		_QO.Text = _QP and "" or "▶"
	else
		_QO.Text = _QP and "┃┃" or "▶"
	end
end


local _QS = nil
_E(_h.InputChanged, function(_QT)
	if _QS and (_QT.UserInputType == Enum.UserInputType.MouseMovement or _QT.UserInputType == Enum.UserInputType.Touch) then
		_QS(_QT.Position)
	end
end)
_E(_h.InputEnded, function(_QU)
	if _Qe(_QU) then
		_QS = nil
		if _ea.movedWindow and _ea.saveWindow then
			_ea.movedWindow = false
			_ea.saveWindow()
		end
	end
end)

local _QV = _D:give(_NF("ScreenGui", {
	Name = "Lyrics3D_UI", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 60,
}))
_QV.Parent = _p

local _QW = _D:give(Instance.new("BlurEffect"))
_QW.Name = "Lyrics3D_MenuBlur"
_QW.Size = 0
_QW.Parent = workspace.CurrentCamera


local _QX = _NF("Frame", {
	Name = "Window", Size = UDim2.fromOffset(800, 560), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	BackgroundColor3 = _cJ.bg, BackgroundTransparency = 0.04, BorderSizePixel = 0, Parent = _QV,
})
_NP(_QX, 22)
_NS(_QX, _cJ.stroke, 1, 0.2)
_NF("UIGradient", {
	Rotation = 35,
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, _cJ.winA), ColorSequenceKeypoint.new(0.5, _cJ.bg), ColorSequenceKeypoint.new(1, _cJ.winB),
	}),
	Parent = _QX,
})
local _QY = _NF("UIScale", { Parent = _QX })
local function _QZ()
	local _Ra = workspace.CurrentCamera
	local _Rb = _dO.uiScaleMul or 1
	if _Ra then
		local _Rc = _Ra.ViewportSize
		
		return math.clamp(math.min(_Rc.X / 1110, _Rc.Y / 620) * _Rb, 0.45, 1.4)
	end
	return _Rb
end
local function _Rd()
	_QY.Scale = _QZ()
end
_Rd()
if workspace.CurrentCamera then
	_E(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), _Rd)
end


local _Re = _NF("Frame", { Name = "Sidebar", Size = UDim2.new(0, 92, 1, -24), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = _cJ.side, BackgroundTransparency = 0.1, BorderSizePixel = 0, Parent = _QX })
_NP(_Re, 18)
local _Rf = _NF("Frame", { Size = UDim2.new(1, 0, 0, 66), BackgroundTransparency = 1, Parent = _Re })
local _Rg = _NF("Frame", { Size = UDim2.fromOffset(40, 40), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), BackgroundColor3 = _dJ, Parent = _Rf })
_NP(_Rg, 12)
_NF("UIGradient", { Rotation = 45, Color = ColorSequence.new(_cJ.accentHi, _bF(90, 60, 200)), Parent = _Rg })
_Qg.put(_PP({ Text = "♪", FontFace = _cO, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Rg }), "music", 20, _dJ)
local _Rh = _NF("Frame", { Size = UDim2.new(1, -14, 0, 6 * 68), Position = UDim2.fromOffset(7, 70), BackgroundTransparency = 1, Parent = _Re })
_NF("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Rh })
_PP({ Text = "v3", FontFace = _cN, TextSize = 10, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -40), Parent = _Re })
_PP({ Text = "Right Ctrl", TextSize = 9, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -24), Parent = _Re })



do
	local _Ri = _NF("Frame", { Name = "NowPlaying", Size = UDim2.new(0, 244, 1, 0), Position = UDim2.fromOffset(-258, 0), BackgroundColor3 = _cJ.bg, BackgroundTransparency = 0.04, BorderSizePixel = 0, Parent = _QX })
	_NP(_Ri, 22)
	_NS(_Ri, _cJ.stroke, 1, 0.2)
	_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_cJ.npA, _cJ.npB), Parent = _Ri })
	local _Rj = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 40), Position = UDim2.fromOffset(12, 12), Parent = _Ri })
	local _Rk = _NF("Frame", { Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(4, 5), BackgroundColor3 = _cJ.accent, Parent = _Rj })
	_NP(_Rk, 15)
	_Qg.put(_PP({ Text = "♪", FontFace = _cO, TextSize = 15, TextColor3 = _dJ, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Rk }), "music", 15, _dJ)
	_PP({ Text = "Lyrics3D", FontFace = _cO, TextSize = 14, Size = UDim2.new(1, -90, 0, 16), Position = UDim2.fromOffset(42, 5), Parent = _Rj })
	local _Rl = _PP({ Text = "Now playing", TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -90, 0, 13), Position = UDim2.fromOffset(42, 22), Parent = _Rj })
	
	local _Rm = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(20, 16), Position = UDim2.new(1, -24, 0, 12), Parent = _Rj })
	local _Rn = {}
	for _Ro = 1, 3 do
		local _Rp = _NF("Frame", { BackgroundColor3 = _cJ.good, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, (_Ro - 1) * 7, 1, 0), Size = UDim2.new(0, 4, 0.4, 0), Parent = _Rm })
		_NP(_Rp, 2)
		_Rn[_Ro] = _Rp
	end
	
	local _Rq = _NF("Frame", { Size = UDim2.fromOffset(212, 212), Position = UDim2.fromOffset(16, 60), BackgroundColor3 = _dJ, ClipsDescendants = true, Parent = _Ri })
	_NP(_Rq, 16)
	local _Rr = _NF("UIGradient", { Rotation = 45, Color = ColorSequence.new(_cJ.accentDim, _cJ.panel2), Parent = _Rq })
	local _Rs = _PP({ Text = "♪", FontFace = _cO, TextSize = 46, TextColor3 = _dJ, TextTransparency = 0.3, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Rq })
	local _Rt = _NF("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Image = "", Parent = _Rq })
	_NP(_Rt, 16)
	local _Ru = _NF("Frame", { BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Size = UDim2.fromScale(1, 0.6), Position = UDim2.fromScale(0, 0.4), ZIndex = 2, Parent = _Rq })
	_NF("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0.25), Parent = _Ru })
	local _Rv = _PP({
		Text = "", FontFace = _cO, TextSize = 19, TextColor3 = _dJ, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Bottom, ZIndex = 3,
		Size = UDim2.new(1, -20, 0.6, -12), Position = UDim2.new(0, 10, 0.4, 0), Parent = _Rq,
	})
	_NF("UIStroke", { Thickness = 1.5, Transparency = 0.55, Color = Color3.new(0, 0, 0), Parent = _Rv })
	
	local _Rw = _PP({ Text = "Nothing playing", FontFace = _cO, TextSize = 17, Size = UDim2.new(1, -66, 0, 22), Position = UDim2.fromOffset(16, 284), Parent = _Ri })
	local _Rx = _PP({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, Size = UDim2.new(1, -66, 0, 16), Position = UDim2.fromOffset(16, 307), Parent = _Ri })
	
	local _Ry = _PV({ Text = "♡", TextSize = 18, Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -48, 0, 287), Radius = 16, BackgroundColor3 = _cJ.panel, Parent = _Ri }, function()
		_ek.toggleLike()
	end)
	_Ry.Visible = false
	
	local _Rz = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, -32, 0, 16), Position = UDim2.fromOffset(16, 332), Parent = _Ri })
	local _RA = _NF("Frame", { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0.5, -2), Parent = _Rz })
	_NP(_RA, 2)
	local _RB = _NF("Frame", { BackgroundColor3 = _dJ, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _RA })
	_NP(_RB, 2)
	local _RC = _NF("Frame", { BackgroundColor3 = _dJ, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(11, 11), Position = UDim2.fromScale(0, 0.5), Parent = _RA })
	_NP(_RC, 6)
	local _RD = _PP({ Text = "0:00", TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(60, 12), Position = UDim2.fromOffset(16, 349), Parent = _Ri })
	local _RE = _PP({ Text = "0:00", TextSize = 10, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(60, 12), Position = UDim2.new(1, -76, 0, 349), Parent = _Ri })
	local function _RF(_RG)
		local _RH = _X((_RG - _RA.AbsolutePosition.X) / math.max(1, _RA.AbsoluteSize.X))
		local _RI = _dT.duration()
		if _RI > 0 then
			_dT.seek(_RH * _RI)
		end
	end
	_Rz.InputBegan:Connect(function(_RJ)
		if _Qe(_RJ) then
			_RF(_RJ.Position.X)
			_QS = function(_RK)
				_RF(_RK.X)
			end
		end
	end)
	
	local _RL = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -32, 0, 16), Position = UDim2.fromOffset(16, 372), Parent = _Ri })
	local _RM = _PP({ Text = "🔊", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.fromOffset(16, 16), Parent = _RL })
	_Qg.put(_RM, "volume", 13, _cJ.sub)
	local _RN = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, -60, 1, 0), Position = UDim2.fromOffset(22, 0), Parent = _RL })
	local _RO = _NF("Frame", { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0.5, -2), Parent = _RN })
	_NP(_RO, 2)
	local _RP = _NF("Frame", { BackgroundColor3 = _dJ, BorderSizePixel = 0, Size = UDim2.fromScale(0.5, 1), Parent = _RO })
	_NP(_RP, 2)
	local _RQ = _PP({ Text = "", TextSize = 10, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(34, 16), Position = UDim2.new(1, -34, 0, 0), Parent = _RL })
	local function _RR(_RS)
		local _RT = _X((_RS - _RO.AbsolutePosition.X) / math.max(1, _RO.AbsoluteSize.X))
		
		_ex("volume", _bj(_RT * (_ej.active and 1 or 2), 0.01))
	end
	_RN.InputBegan:Connect(function(_RU)
		if _Qe(_RU) then
			_RR(_RU.Position.X)
			_QS = function(_RV)
				_RR(_RV.X)
			end
		end
	end)
	
	local _RW = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -32, 0, 56), Position = UDim2.fromOffset(16, 398), Parent = _Ri })
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _RW })
	local function _RX(_RY, _RZ, _Sa, _Sb)
		return _PV({ Text = "", Size = UDim2.fromOffset(_RZ, _RZ), Radius = _RZ // 2, BackgroundColor3 = _Sa, LayoutOrder = _RY, Parent = _RW }, _Sb)
	end
	
	local function _Sc()
		if _dT.song() or _ej.connected() then
			return false
		end
		_ea.toast("Connect your Spotify first (about 2 minutes, once)")
		_ea.openTab("Spotify")
		return true
	end
	_ea.needConnect = _Sc
	local _Sd = _RX(1, 38, _cJ.panel2, function()
		if not _Sc() then
			_dU.prev()
		end
	end)
	if not _Qg.put(_Sd, "prev", 14) then
		_Sd.Text = "◀◀"
		_Sd.TextSize = 11
	end
	local _Se = _RX(2, 54, _cJ.pillOn, function()
		if not _Sc() then
			_dT.toggle()
		end
	end)
	_Se.TextColor3 = _cJ.pillOnText
	_Qg.pauseBars(_Se, 18)
	for _Sf, _Sg in _Se:GetDescendants() do
		if _Sg:IsA("ImageLabel") then
			_Sg.ImageColor3 = _cJ.pillOnText
		elseif _Sg:IsA("Frame") and _Sg.Parent and _Sg.Parent.Name == "PauseBars" then
			_Sg.BackgroundColor3 = _cJ.pillOnText
		end
	end
	local _Sh = _RX(3, 38, _cJ.panel2, function()
		if not _Sc() then
			_dU.next()
		end
	end)
	if not _Qg.put(_Sh, "next", 14) then
		_Sh.Text = "▶▶"
		_Sh.TextSize = 11
	end
	local _Si = _RX(4, 38, _cJ.panel2, function()
		_ex("lyricsEnabled", not _dO.lyricsEnabled)
		_ea.toast(_dO.lyricsEnabled and "Lyrics on" or "Lyrics off")
	end)
	if not _Qg.put(_Si, "lyrics", 15) then
		_Si.Text = "♫"
	end
	
	local _Sj = _NF("Frame", { BackgroundColor3 = _cJ.panel, Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 468), Parent = _Ri })
	_NP(_Sj, 12)
	_NX(_Sj, 0, 12, 0, 12)
	local _Sk = _NF("Frame", { BackgroundColor3 = _cJ.good, Size = UDim2.fromOffset(7, 7), Position = UDim2.new(0, 0, 0.5, -3), Parent = _Sj })
	_NP(_Sk, 4)
	local _Sl = _PP({ Text = "Synced lyrics", FontFace = _cN, TextSize = 11, Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.fromOffset(13, 0), Parent = _Sj })
	
	_NF("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = _Sj }).MouseButton1Click:Connect(function()
		if not _ej.connected() then
			_ea.openTab("Spotify")
		end
	end)
	local _Sm = _PP({ Text = "", TextSize = 9, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, -24, 0, 12), Position = UDim2.new(0, 12, 0, 498), Parent = _Ri })
	_PP({ Text = "made by KadenJPN", TextSize = 9, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -22), Parent = _Ri })
	_ea.side = { now = _Rj, art = _Rt, title = _Rw, artist = _Rx, fill = _RB }
	_ea.npPanel = _Ri
	
	local function _Sn(_So)
		local _Sp = _So and _So.lyricsText or ""
		if _Sp:find("version picked by you", 1, true) then
			return "Lyrics: your pick"
		elseif _Sp:find("word timing", 1, true) or _Sp:find("<%d+:%d") then
			return "Lyrics: word-timed (NetEase)"
		elseif _Sp:find("Estimated timing", 1, true) then
			return "Lyrics: estimated timing"
		elseif _Sp ~= "" then
			return _So.path and "Lyrics: from your files" or "Lyrics: LRCLIB"
		end
		return ""
	end
	task.spawn(function()
		local _Sq = 0
		while _x.alive do
			task.wait(0.05)
			if not (_QX.Visible and _Ri.Parent) then
				continue
			end
			_Sq += 1
			
			if _Sq % 200 == 1 and _ej.active and not _QS then
				task.spawn(function()
					local _Sr, _Ss = _ej.api("GET", "/me/player")
					local _St, _Su = pcall(_j.JSONDecode, _j, _Sr == 200 and _Ss or "")
					local _Sv = _St and type(_Su) == "table" and type(_Su.device) == "table" and tonumber(_Su.device.volume_percent)
					if _Sv and math.abs(_Sv / 100 - _dO.volume) > 0.005 and not _QS then
						_ej.volFromSpotify = true
						_ex("volume", _Sv / 100)
						_ej.volFromSpotify = false
					end
				end)
			end
			local _Sw = _dT.duration()
			local _Sx = _dT.time()
			local _Sy = _Sw > 0 and _X(_Sx / _Sw) or 0
			_RC.Position = UDim2.fromScale(_Sy, 0.5)
			for _Sz, _SA in _Rn do
				local _SB = _dT.playing and (0.35 + 0.65 * math.abs(math.sin(os.clock() * (5 + _Sz * 1.7) + _Sz))) or 0.3
				_SA.Size = UDim2.new(0, 4, _SB, 0)
				_SA.BackgroundColor3 = _dT.playing and _cJ.good or _cJ.dim
			end
			if _Sq % 4 == 0 then
				_RD.Text = _bm(_Sx)
				_RE.Text = _bm(_Sw)
				_RP.Size = UDim2.fromScale(_X(_dO.volume / (_ej.active and 1 or 2)), 1)
				_RQ.Text = math.floor(_dO.volume * 100 + 0.5) .. "%"
				_Qg.setPlaying(_Se, _dT.playing)
				_Ry.Visible = _ej.active and _ej.song ~= nil
				_Ry.Text = _ek.likedNow and "♥" or "♡"
				_Ry.TextColor3 = _ek.likedNow and _bF(255, 92, 130) or _cJ.sub
				_Si.BackgroundColor3 = _dO.lyricsEnabled and _cJ.accentDim or _cJ.panel2
				local _SC = _dT.song()
				local _SD = _SC and _SC.parsed.lines or {}
				local _SE = _dW.index or _dW.lastPassed
				_Rv.Text = (_SE and _SD[_SE]) and _cc.show(_SD[_SE].text, false) or ""
				_Rl.Text = _ej.active and "Spotify · now playing" or "Now playing"
				if _SC and #_SD > 0 then
					_Sl.Text = "Synced lyrics"
					_Sk.BackgroundColor3 = _cJ.good
				elseif not _SC and not _ej.connected() then
					_Sl.Text = "Connect Spotify  →"
					_Sk.BackgroundColor3 = _cJ.accent
				else
					_Sl.Text = _SC and "No lyrics yet" or "Nothing playing"
					_Sk.BackgroundColor3 = _SC and _cJ.warn or _cJ.dim
				end
				local _SF = _Sn(_SC)
				if _SC and _dO.animation == "Auto (song vibe)" then
					local _SG = _dY.vibe(_SC)
					_SF = _SF .. "  ·  " .. _SG .. (_SC.vibeFrom and (" (" .. _SC.vibeFrom .. ")") or "")
				end
				_Sm.Text = _SF
				
				if _SC and _Rt.Image == "" then
					local _SH = 0
					for _SI = 1, #_SC.title do
						_SH = (_SH * 31 + _SC.title:byte(_SI)) % 360
					end
					_Rr.Color = ColorSequence.new(Color3.fromHSV(_SH / 360, 0.5, 0.7), Color3.fromHSV(((_SH + 70) % 360) / 360, 0.6, 0.25))
					_Rs.Text = (_SC.title:match("%w") or "♪"):upper()
				end
				_Rs.Visible = _Rt.Image == ""
			end
		end
	end)
end
local _SJ = _NF("Frame", { Size = UDim2.new(1, -136, 0, 64), Position = UDim2.fromOffset(118, 14), BackgroundTransparency = 1, Parent = _QX })
local _SK = _PP({ Text = "", FontFace = _cO, TextSize = 27, Size = UDim2.new(1, -270, 0, 32), Position = UDim2.fromOffset(4, 2), Parent = _SJ })
local _SL = _PP({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, Size = UDim2.new(1, -270, 0, 16), Position = UDim2.fromOffset(4, 36), Parent = _SJ })
local _SM = _PV({ Text = "—", Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -74, 0, 8), BackgroundColor3 = _cJ.panel, Radius = 16, Sound = false, Parent = _SJ })
_Qg.put(_SM, "minimize", 14)
local _SN = _Qg.cross(_PV({ Text = "", Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -34, 0, 8), BackgroundColor3 = _cJ.panel, Hover = _cJ.danger, Radius = 16, Sound = false, Parent = _SJ }), 12)

do
local _SO = _NF("Frame", { Size = UDim2.fromOffset(170, 32), Position = UDim2.new(1, -254, 0, 8), BackgroundColor3 = _cJ.panel, Parent = _SJ })
_NP(_SO, 16)
local _SP = _NS(_SO, _cJ.stroke, 1, 0.3)
if _Qg.put(_SO, "search", 14, _cJ.dim, { Position = UDim2.fromOffset(17, 15) }) then
	
else
	
	local _SQ = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(9, 9), Position = UDim2.fromOffset(10, 9), Parent = _SO })
	_NP(_SQ, 5)
	_NS(_SQ, _cJ.dim, 1.6, 0)
	_NF("Frame", { BackgroundColor3 = _cJ.dim, BorderSizePixel = 0, Size = UDim2.fromOffset(5, 2), Position = UDim2.fromOffset(17, 19), Rotation = 45, Parent = _SO })
end
local _SR = _NF("TextBox", {
	PlaceholderText = "Search settings…", Text = "", PlaceholderColor3 = _cJ.dim, TextColor3 = _cJ.text, FontFace = _cM, TextSize = 12,
	BackgroundTransparency = 1, ClearTextOnFocusLost = false, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -32, 1, 0), Position = UDim2.fromOffset(26, 0), Parent = _SO,
})
_SR.Focused:Connect(function()
	_Od(_SP, 0.15, { Color = _cJ.accent, Transparency = 0 })
end)
_SR.FocusLost:Connect(function()
	_Od(_SP, 0.15, { Color = _cJ.stroke, Transparency = 0.3 })
end)
_ea.headSearch = _SR
end


_ea.subBar = _NF("Frame", { Size = UDim2.new(1, -136, 0, 34), Position = UDim2.fromOffset(120, 78), BackgroundTransparency = 1, Parent = _QX })
_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _ea.subBar })

for _SS, _ST in { _SJ, _Rf } do
	_ST.InputBegan:Connect(function(_SU)
		if _Qe(_SU) then
			local _SV, _SW = _QX.Position, _SU.Position
			_QS = function(_SX)
				local _SY = _SX - _SW
				_QX.Position = UDim2.new(_SV.X.Scale, _SV.X.Offset + _SY.X, _SV.Y.Scale, _SV.Y.Offset + _SY.Y)
				_ea.movedWindow = true
			end
		end
	end)
end

local _SZ = _NF("Frame", { Name = "Content", Size = UDim2.new(1, -136, 1, -128), Position = UDim2.fromOffset(118, 118), BackgroundTransparency = 1, ClipsDescendants = true, Parent = _QX })

local _Ta = _PV({
	Text = "♪  Lyrics3D", Size = UDim2.fromOffset(200, 36), Position = UDim2.new(0, 16, 1, -64),
	BackgroundColor3 = _cJ.bg, Radius = 18, Visible = false, TextTruncate = Enum.TextTruncate.AtEnd, Sound = "open", Parent = _QV,
})
_NS(_Ta, _cJ.accent, 1, 0.3)
_NX(_Ta, 0, 14, 0, 14)

local _Tb = 0
local function _Tc()
	_Tb += 1
	return _Tb
end

local _Td, _Te, _Tf = {}, {}, {}
local function _Tg(_Th, _Ti, _Tj)
	local _Tk = _NF("ScrollingFrame", {
		Name = _Th, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false, Parent = _SZ,
	})
	_NX(_Tk, 2, 12, 14, 4)
	_NF("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Tk })
	_Td[_Th] = _Tk
	_Te[_Th] = { title = _Ti, subtitle = _Tj }
	return _Tk
end
local function _Tl(_Tm, _Tn)
	local _To = _NF("Frame", { Size = UDim2.new(1, 0, 0, _Tn), BackgroundColor3 = _cJ.panel, BorderSizePixel = 0, LayoutOrder = _Tc(), Parent = _Tm })
	_NP(_To, 14)
	local _Tp = _NS(_To, _cJ.stroke, 1, 0.75)
	
	_To.MouseEnter:Connect(function()
		_Od(_Tp, 0.15, { Transparency = 0.3, Color = _cJ.panel3 })
		_Od(_To, 0.15, { BackgroundColor3 = _cJ.panel:Lerp(_cJ.panel2, 0.4) })
	end)
	_To.MouseLeave:Connect(function()
		_Od(_Tp, 0.2, { Transparency = 0.75, Color = _cJ.stroke })
		_Od(_To, 0.2, { BackgroundColor3 = _cJ.panel })
	end)
	return _To
end

_ea.searchIndex = {}
local function _Tq(_Tr, _Ts)
	local _Tt = _NF("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _Tr })
	local _Tu = _PP({ Text = _Ts:upper(), FontFace = _cO, TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(0, 0, 0, 14), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.fromOffset(4, 12), Parent = _Tt })
	local _Tv = _NF("Frame", { BackgroundColor3 = _cJ.stroke, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.fromOffset(0, 19), Parent = _Tt })
	
	local function _Tw()
		_Tv.Position = UDim2.fromOffset(_Tu.TextBounds.X + 12, 19)
		_Tv.Size = UDim2.new(1, -(_Tu.TextBounds.X + 14), 0, 1)
	end
	_Tu:GetPropertyChangedSignal("TextBounds"):Connect(_Tw)
	_Tw()
	table.insert(_ea.searchIndex, { text = _Ts, row = _Tt })
	return _Tu
end
local function _Tx(_Ty, _Tz, _TA)
	return _PP({
		Text = _Tz, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextSize = 11, TextColor3 = _TA or _cJ.dim,
		TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = _Tc(), Parent = _Ty,
	})
end
local function _TB(_TC, _TD, _TE, _TF)
	local _TG = _NF("TextBox", {
		PlaceholderText = _TD, Text = "", PlaceholderColor3 = _cJ.dim, TextColor3 = _cJ.text, FontFace = _cM,
		TextSize = 12, BackgroundColor3 = _cJ.panel2, ClearTextOnFocusLost = false, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Size = _TE, Position = _TF or UDim2.new(), Parent = _TC,
	})
	_NP(_TG, 7)
	_NX(_TG, 0, 8, 0, 8)
	local _TH = _NS(_TG, _cJ.stroke)
	_TG.Focused:Connect(function()
		_Od(_TH, 0.15, { Color = _cJ.accent })
	end)
	_TG.FocusLost:Connect(function()
		_Od(_TH, 0.15, { Color = _cJ.stroke })
	end)
	return _TG
end
local function _TI(_TJ, _TK, _TL)
	local _TM = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _TJ })
	_NF("UIGridLayout", {
		CellSize = UDim2.new(1 / _TK, -6, 0, _TL), CellPadding = UDim2.fromOffset(6, 6),
		SortOrder = Enum.SortOrder.LayoutOrder, Parent = _TM,
	})
	return _TM
end


local _TN = {}
local function _TO(_TP, _TQ)
	_TN[_TP] = _TN[_TP] or {}
	table.insert(_TN[_TP], _TQ)
end
local _TR = {}
_em("settings", function(_TS)
	local _TT = _TN[_TS]
	if _TT then
		for _TU, _TV in _TT do
			_TV()
		end
	end
	for _TW, _TX in _TR do
		_TX(_TS)
	end
end)

local function _TY(_TZ, _Ua, _Ub, _Uc)
	_PP({ Text = _Ua, FontFace = _cN, Size = UDim2.new(1, -(_Uc or 70), 0, 18), Position = UDim2.fromOffset(12, _Ub and 7 or 0), AutomaticSize = Enum.AutomaticSize.None, Parent = _TZ }).Size =
		_Ub and UDim2.new(1, -(_Uc or 70), 0, 18) or UDim2.new(1, -(_Uc or 70), 1, 0)
	if _Ub then
		return _PP({ Text = _Ub, TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -(_Uc or 70), 0, 14), Position = UDim2.fromOffset(12, 25), Parent = _TZ })
	end
end

local function _Ud(_Ue, _Uf, _Ug, _Uh)
	local _Ui = _Tl(_Ue, _Uh and 48 or 38)
	_TY(_Ui, _Uf, _Uh)
	table.insert(_ea.searchIndex, { text = _Uf .. " " .. (_Uh or ""), row = _Ui, name = _Uf })
	
	local _Uj = _NF("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = _Ui })
	local _Uk = _NF("Frame", { Size = UDim2.fromOffset(40, 22), Position = UDim2.new(1, -52, 0.5, -11), BackgroundColor3 = _cJ.panel3, Parent = _Ui })
	_NP(_Uk, 11)
	local _Ul = _NS(_Uk, _cJ.stroke, 1, 0.4)
	local _Um = _NF("Frame", { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = _cJ.text, Parent = _Uk })
	_NP(_Um, 9)
	local function _Un()
		local _Uo = _dO[_Ug]
		_Od(_Uk, 0.18, { BackgroundColor3 = _Uo and _cJ.accent or _cJ.panel3 })
		_Od(_Ul, 0.18, { Color = _Uo and _cJ.accentHi or _cJ.stroke })
		_Od(_Um, 0.28, { Position = _Uo and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2) }, Enum.EasingStyle.Back)
	end
	_Uj.MouseEnter:Connect(function()
		_ea.sound("hover")
	end)
	_Uj.MouseButton1Down:Connect(function()
		_Od(_Um, 0.08, { Size = UDim2.fromOffset(22, 18) })
	end)
	_Uj.MouseButton1Click:Connect(function()
		_Um.Size = UDim2.fromOffset(18, 18)
		_ex(_Ug, not _dO[_Ug])
		_ea.sound(_dO[_Ug] and "on" or "off")
	end)
	_Uj.MouseLeave:Connect(function()
		_Um.Size = UDim2.fromOffset(18, 18)
	end)
	_TO(_Ug, _Un)
	_Un()
	return _Ui
end

local function _Up(_Uq, _Ur, _Us, _Ut, _Uu, _Uv, _Uw)
	local _Ux = _Tl(_Uq, 52)
	table.insert(_ea.searchIndex, { text = _Ur, row = _Ux, name = _Ur })
	_PP({ Text = _Ur, FontFace = _cN, Size = UDim2.new(1, -110, 0, 18), Position = UDim2.fromOffset(12, 7), Parent = _Ux })
	local _Uy = _NF("Frame", { BackgroundColor3 = _cJ.panel2, Size = UDim2.fromOffset(70, 20), Position = UDim2.new(1, -82, 0, 6), Parent = _Ux })
	_NP(_Uy, 6)
	local _Uz = _PP({ Text = "", FontFace = _cN, TextSize = 11, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Uy })
	local _UA = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = _cJ.panel3, Size = UDim2.new(1, -28, 0, 6), Position = UDim2.fromOffset(14, 36), Parent = _Ux })
	_NP(_UA, 3)
	local _UB = _NF("Frame", { BackgroundColor3 = _dJ, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _UA })
	_NP(_UB, 3)
	_NF("UIGradient", { Color = ColorSequence.new(_cJ.accentDim:Lerp(_cJ.accent, 0.5), _cJ.accentHi), Parent = _UB })
	local _UC = _NF("Frame", { BackgroundColor3 = _cJ.text, Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Parent = _UA })
	_NP(_UC, 7)
	local _UD = _NS(_UC, _cJ.accent, 3, 1)
	local _UE = nil
	local function _UF(_UG)
		local _UH = _X((_UG.X - _UA.AbsolutePosition.X) / math.max(1, _UA.AbsoluteSize.X))
		local _UI = math.clamp(math.floor((_Ut + _UH * (_Uu - _Ut)) / _Uv + 0.5) * _Uv, _Ut, _Uu)
		if _UI ~= _UE then
			_UE = _UI
			_ea.sound("tick")
		end
		_ex(_Us, _UI)
	end
	_UA.InputBegan:Connect(function(_UJ)
		if _Qe(_UJ) then
			_UE = _dO[_Us]
			_Od(_UC, 0.12, { Size = UDim2.fromOffset(18, 18) })
			_Od(_UD, 0.12, { Transparency = 0.5 })
			_QS = function(_UK)
				_UF(_UK)
			end
			_UF(_UJ.Position)
		end
	end)
	_UA.InputEnded:Connect(function(_UL)
		if _Qe(_UL) then
			_Od(_UC, 0.2, { Size = UDim2.fromOffset(14, 14) }, Enum.EasingStyle.Back)
			_Od(_UD, 0.2, { Transparency = 1 })
		end
	end)
	_Ux.MouseLeave:Connect(function()
		if _QS == nil then
			_Od(_UC, 0.2, { Size = UDim2.fromOffset(14, 14) })
			_Od(_UD, 0.2, { Transparency = 1 })
		end
	end)
	local function _UM()
		local _UN = _X((_dO[_Us] - _Ut) / (_Uu - _Ut))
		_UB.Size = UDim2.fromScale(_UN, 1)
		_UC.Position = UDim2.fromScale(_UN, 0.5)
		_Uz.Text = _Uw and _Uw(_dO[_Us]) or string.format("%.2f", _dO[_Us])
	end
	_TO(_Us, _UM)
	_UM()
	return _Ux
end


do
	local _UO = nil
	function _ea.closeDropdown()
		if _UO then
			_UO:Destroy()
			_UO = nil
		end
	end
	function _ea.dropdown(_UP, _UQ, _UR, _US)
		_ea.closeDropdown()
		local _UT = _QY.Scale
		local _UU = math.max(180, _UP.AbsoluteSize.X / _UT)
		local _UV = 28
		local _UW = math.min(#_UQ * (_UV + 2) + 8, 300)
		local _UX = _NF("ScrollingFrame", {
			BackgroundColor3 = _cJ.side, BorderSizePixel = 0, ZIndex = 50, Size = UDim2.fromOffset(_UU, _UW),
			CanvasSize = UDim2.fromOffset(0, #_UQ * (_UV + 2) + 8), ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3,
			Parent = _QV,
		})
		_NF("UIScale", { Scale = _UT, Parent = _UX })
		_NP(_UX, 10)
		_NS(_UX, _cJ.accent, 1, 0.3)
		_NX(_UX, 4, 4, 4, 4)
		_NF("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _UX })
		
		local _UY, _UZ = _UP.AbsolutePosition, _UP.AbsoluteSize
		local _Va = _QV.AbsoluteSize
		local _Vb = _UY.Y + _UZ.Y + 4
		if _Vb + _UW * _UT > _Va.Y - 8 then
			_Vb = _UY.Y - _UW * _UT - 4
		end
		_UX.Position = UDim2.fromOffset(math.clamp(_UY.X, 4, _Va.X - _UU * _UT - 4), math.max(4, _Vb))
		local _Vc = 1
		for _Vd, _Ve in _UQ do
			local _Vf = _Ve == _UR
			if _Vf then
				_Vc = _Vd
			end
			_PV({
				Text = "  " .. tostring(_Ve), TextXAlignment = Enum.TextXAlignment.Left, TextSize = 12, ZIndex = 51, Radius = 6,
				Size = UDim2.new(1, 0, 0, _UV), LayoutOrder = _Vd, BackgroundColor3 = _Vf and _cJ.accentDim or _cJ.side,
				TextColor3 = _Vf and _cJ.accentHi or _cJ.text, Parent = _UX,
			}, function()
				_ea.closeDropdown()
				_US(_Ve)
			end)
		end
		_UX.CanvasPosition = Vector2.new(0, math.max(0, (_Vc - 3) * (_UV + 2)))
		_UO = _UX
		_UX.Size = UDim2.fromOffset(_UU, 0)
		_Od(_UX, 0.16, { Size = UDim2.fromOffset(_UU, _UW) })
		_ea.sound("pop")
	end
	_E(_h.InputBegan, function(_Vg)
		if _UO and _Qe(_Vg) then
			local _Vh = _Vg.Position
			local _Vi, _Vj = _UO.AbsolutePosition, _UO.AbsoluteSize
			if _Vh.X < _Vi.X or _Vh.X > _Vi.X + _Vj.X or _Vh.Y < _Vi.Y or _Vh.Y > _Vi.Y + _Vj.Y then
				task.defer(_ea.closeDropdown)
			end
		end
	end)
end

local function _Vk(_Vl, _Vm, _Vn, _Vo, _Vp)
	
	if type(_Vo) == "table" and #_Vo >= 2 and #_Vo <= 4 then
		local _Vq = 0
		for _Vr, _Vs in _Vo do
			_Vq += #tostring(_Vs)
		end
		if _Vq <= 30 then
			local _Vt = _Tl(_Vl, _Vp and 52 or 44)
			table.insert(_ea.searchIndex, { text = _Vm, row = _Vt, name = _Vm })
			local _Vu = _TY(_Vt, _Vm, _Vp and " " or nil, 270)
			local _Vv = _NF("Frame", { BackgroundColor3 = _cJ.bg, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = _Vt })
			_NP(_Vv, 15)
			_NX(_Vv, 2, 2, 2, 2)
			_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Vv })
			local _Vw = {}
			for _Vx, _Vy in _Vo do
				local _Vz = _PV({ Text = tostring(_Vy), TextSize = 12, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, Radius = 13, LayoutOrder = _Vx, BackgroundColor3 = _cJ.bg, Sound = "tab", Parent = _Vv }, function()
					_ex(_Vn, _Vy)
				end)
				_NX(_Vz, 0, 12, 0, 12)
				_Vw[_Vy] = _Vz
			end
			local function _VA()
				for _VB, _VC in _Vw do
					local _VD = _dO[_Vn] == _VB
					_PR(_VC, _VD and _cJ.pillOn or _cJ.bg, _VD and _cJ.pillOn or _cJ.panel2)
					_VC.TextColor3 = _VD and _cJ.pillOnText or _cJ.sub
					_VC.FontFace = _VD and _cO or _cN
				end
				if _Vu and _Vp then
					_Vu.Text = _Vp[_dO[_Vn]] or ""
				end
			end
			_TO(_Vn, _VA)
			_VA()
			return _Vt
		end
	end
	local _VE = _Tl(_Vl, _Vp and 52 or 40)
	table.insert(_ea.searchIndex, { text = _Vm, row = _VE, name = _Vm })
	local _VF = _TY(_VE, _Vm, _Vp and " " or nil, 224)
	local _VG = _NF("Frame", { Size = UDim2.fromOffset(206, 30), Position = UDim2.new(1, -214, 0.5, -15), BackgroundColor3 = _cJ.panel2, Parent = _VE })
	_NP(_VG, 8)
	_NS(_VG, _cJ.stroke, 1, 0.4)
	local function _VH()
		return type(_Vo) == "function" and _Vo() or _Vo
	end
	local function _VI(_VJ)
		local _VK = _VH()
		if #_VK == 0 then
			return
		end
		local _VL = table.find(_VK, _dO[_Vn]) or 1
		_ex(_Vn, _VK[(_VL - 1 + _VJ) % #_VK + 1])
	end
	local _VM = _PV({ Text = "‹", TextSize = 18, Size = UDim2.fromOffset(28, 30), BackgroundColor3 = _cJ.panel2, Sound = "tab", Parent = _VG }, function()
		_VI(-1)
	end)
	local _VN = _PV({ Text = "›", TextSize = 18, Size = UDim2.fromOffset(28, 30), Position = UDim2.new(1, -28, 0, 0), BackgroundColor3 = _cJ.panel2, Sound = "tab", Parent = _VG }, function()
		_VI(1)
	end)
	_Qg.put(_VM, "chevronLeft", 14)
	_Qg.put(_VN, "chevronRight", 14)
	
	local _VP = _PV({
		Text = "", FontFace = _cN, TextSize = 12, Size = UDim2.new(1, -60, 1, -6), Position = UDim2.fromOffset(30, 3),
		BackgroundColor3 = _cJ.panel2, Radius = 6, Sound = false, Parent = _VG,
	}, function()
		_ea.dropdown(_VG, _VH(), _dO[_Vn], function(_VO)
			_ex(_Vn, _VO)
		end)
	end)
	local function _VQ()
		_VP.Text = tostring(_dO[_Vn]) .. "  ▾"
		if _VF and _Vp then
			_VF.Text = _Vp[_dO[_Vn]] or ""
		end
	end
	_TO(_Vn, _VQ)
	_VQ()
	return _VE
end


do
	local _VR = nil
	function _ea.closeColorPicker()
		if _VR then
			_VR.gui:Destroy()
			_VR = nil
		end
	end
	function _ea.colorPicker(_VS, _VT, _VU)
		_ea.closeColorPicker()
		_ea.closeDropdown()
		local _VV = _QY.Scale
		local _VW, _VX = 252, 236
		local _VY = _NF("Frame", { BackgroundColor3 = _cJ.side, BorderSizePixel = 0, ZIndex = 60, Size = UDim2.fromOffset(_VW, _VX), Parent = _QV })
		_NF("UIScale", { Scale = _VV, Parent = _VY })
		_NP(_VY, 12)
		_NS(_VY, _cJ.accent, 1, 0.3)
		local _VZ, _Wa = _VS.AbsolutePosition, _VS.AbsoluteSize
		local _Wb = _QV.AbsoluteSize
		local _Wc = _VZ.Y + _Wa.Y + 6
		if _Wc + _VX * _VV > _Wb.Y - 8 then
			_Wc = _VZ.Y - _VX * _VV - 6
		end
		_VY.Position = UDim2.fromOffset(math.clamp(_VZ.X + _Wa.X - _VW * _VV, 4, _Wb.X - _VW * _VV - 4), math.max(4, _Wc))
		local _Wd, _We, _Wf = _VT:ToHSV()
		
		local _Wg = _NF("TextButton", { Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 61, Size = UDim2.fromOffset(196, 150), Position = UDim2.fromOffset(12, 12), Parent = _VY })
		_NP(_Wg, 8)
		local _Wh = _NF("Frame", { BorderSizePixel = 0, BackgroundColor3 = _dJ, ZIndex = 62, Size = UDim2.fromScale(1, 1), Parent = _Wg })
		_NP(_Wh, 8)
		_NF("UIGradient", { Transparency = NumberSequence.new(0, 1), Parent = _Wh })
		local _Wi = _NF("Frame", { BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 63, Size = UDim2.fromScale(1, 1), Parent = _Wg })
		_NP(_Wi, 8)
		_NF("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(1, 0), Parent = _Wi })
		local _Wj = _NF("Frame", { BackgroundTransparency = 1, ZIndex = 64, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), Parent = _Wg })
		_NP(_Wj, 7)
		_NS(_Wj, _dJ, 2, 0)
		
		local _Wk = _NF("TextButton", { Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = _dJ, ZIndex = 61, Size = UDim2.fromOffset(20, 150), Position = UDim2.fromOffset(220, 12), Parent = _VY })
		_NP(_Wk, 6)
		local _Wl = {}
		for _Wm = 0, 6 do
			table.insert(_Wl, ColorSequenceKeypoint.new(_Wm / 6, Color3.fromHSV((_Wm / 6) % 1, 1, 1)))
		end
		_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_Wl), Parent = _Wk })
		local _Wn = _NF("Frame", { BackgroundColor3 = _dJ, BorderSizePixel = 0, ZIndex = 62, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(26, 6), Position = UDim2.fromScale(0.5, 0), Parent = _Wk })
		_NP(_Wn, 3)
		_NS(_Wn, Color3.new(0, 0, 0), 1, 0.4)
		
		local _Wo = _NF("Frame", { BorderSizePixel = 0, BackgroundColor3 = _VT, ZIndex = 61, Size = UDim2.fromOffset(22, 44), Position = UDim2.fromOffset(12, 176), Parent = _VY })
		_NP(_Wo, 6)
		local _Wp = _NF("Frame", { BorderSizePixel = 0, BackgroundColor3 = _VT, ZIndex = 61, Size = UDim2.fromOffset(30, 44), Position = UDim2.fromOffset(36, 176), Parent = _VY })
		_NP(_Wp, 6)
		local _Wq = _TB(_VY, "#RRGGBB", UDim2.fromOffset(86, 28), UDim2.fromOffset(76, 184))
		_Wq.ZIndex = 61
		local _Wr = _PV({ Text = "Done", TextSize = 12, ZIndex = 61, Size = UDim2.fromOffset(70, 28), Position = UDim2.fromOffset(170, 184), BackgroundColor3 = _cJ.accent, Parent = _VY }, function()
			_ea.closeColorPicker()
		end)
		_Wr.ZIndex = 61
		local _Ws = 0
		local _Wt = false
		local function _Wu(_Wv)
			local _Ww = Color3.fromHSV(_Wd, _We, _Wf)
			_Wg.BackgroundColor3 = Color3.fromHSV(_Wd, 1, 1)
			_Wj.Position = UDim2.fromScale(_We, 1 - _Wf)
			_Wj.BackgroundColor3 = _Ww
			_Wn.Position = UDim2.fromScale(0.5, _Wd)
			_Wp.BackgroundColor3 = _Ww
			_Wq.Text = "#" .. _Ww:ToHex():upper()
			if _Wv then
				
				if os.clock() - _Ws > 0.05 then
					_Ws = os.clock()
					_VU(_Ww)
				elseif not _Wt then
					_Wt = true
					task.delay(0.06, function()
						_Wt = false
						if _VR and _VR.gui == _VY then
							_Ws = os.clock()
							_VU(Color3.fromHSV(_Wd, _We, _Wf))
						end
					end)
				end
			end
		end
		local _Wx = nil
		local function _Wy(_Wz)
			if _Wx == _Wg then
				local _WA, _WB = _Wg.AbsolutePosition, _Wg.AbsoluteSize
				_We = math.clamp((_Wz.X - _WA.X) / _WB.X, 0, 1)
				_Wf = 1 - math.clamp((_Wz.Y - _WA.Y) / _WB.Y, 0, 1)
			elseif _Wx == _Wk then
				local _WC, _WD = _Wk.AbsolutePosition, _Wk.AbsoluteSize
				_Wd = math.clamp((_Wz.Y - _WC.Y) / _WD.Y, 0, 0.999)
			end
			_Wu(true)
		end
		for _WE, _WF in { _Wg, _Wk } do
			_WF.InputBegan:Connect(function(_WG)
				if _Qe(_WG) then
					_Wx = _WF
					_Wy(_WG.Position)
				end
			end)
		end
		local _WI = _h.InputChanged:Connect(function(_WH)
			if _Wx and (_WH.UserInputType == Enum.UserInputType.MouseMovement or _WH.UserInputType == Enum.UserInputType.Touch) then
				_Wy(_WH.Position)
			end
		end)
		local _WK = _h.InputEnded:Connect(function(_WJ)
			if _Wx and _Qe(_WJ) then
				_Wx = nil
				_ea.sound("tick")
			end
		end)
		_VY.Destroying:Connect(function()
			_WI:Disconnect()
			_WK:Disconnect()
		end)
		_Wq.FocusLost:Connect(function()
			local _WL = _Wq.Text:gsub("#", ""):gsub("%s", "")
			if #_WL == 6 and _WL:match("^%x+$") then
				_Wd, _We, _Wf = Color3.fromHex(_WL):ToHSV()
				_Wu(true)
			else
				_Wu(false)
			end
		end)
		_Wu(false)
		_VR = { gui = _VY }
		_VY.Size = UDim2.fromOffset(_VW, 0)
		_VY.ClipsDescendants = true
		_Od(_VY, 0.16, { Size = UDim2.fromOffset(_VW, _VX) })
		_ea.sound("pop")
	end
	_E(_h.InputBegan, function(_WM)
		if _VR and _Qe(_WM) then
			local _WN = _WM.Position
			local _WO, _WP = _VR.gui.AbsolutePosition, _VR.gui.AbsoluteSize
			if _WN.X < _WO.X or _WN.X > _WO.X + _WP.X or _WN.Y < _WO.Y or _WN.Y > _WO.Y + _WP.Y then
				local _WQ = _VR.gui
				task.defer(function()
					if _VR and _VR.gui == _WQ then
						_ea.closeColorPicker()
					end
				end)
			end
		end
	end)
end



do
	local _WR = {}
	function _ea.wheelRow(_WS)
		table.insert(_WR, _WS)
	end
	local function _WT(_WU, _WV)
		local _WW, _WX = _WU.AbsolutePosition, _WU.AbsoluteSize
		return _WV.X >= _WW.X and _WV.X <= _WW.X + _WX.X and _WV.Y >= _WW.Y and _WV.Y <= _WW.Y + _WX.Y
	end
	local function _WY(_WZ)
		local _Xa = _WZ
		while _Xa and _Xa ~= _QV do
			if _Xa:IsA("GuiObject") and not _Xa.Visible then
				return false
			end
			_Xa = _Xa.Parent
		end
		return _Xa == _QV and _QV.Enabled
	end
	local function _Xb(_Xc)
		for _Xd, _Xe in _WR do
			if _Xe.Parent and _Xe.AbsoluteCanvasSize.X > _Xe.AbsoluteWindowSize.X + 1 and _WT(_Xe, _Xc) and _WY(_Xe) then
				return _Xe
			end
		end
		return nil
	end
	local _Xf = nil 
	local function _Xg()
		if _Xf then
			_Xf.ScrollingEnabled = true
			_Xf = nil
		end
	end
	local function _Xh(_Xi, _Xj)
		local _Xk = _Xi.CanvasPosition.X
		local _Xl = _Xi.AbsoluteCanvasSize.X - _Xi.AbsoluteWindowSize.X
		return (_Xj < 0 and _Xk > 0.5) or (_Xj > 0 and _Xk < _Xl - 0.5)
	end
	_E(_h.InputChanged, function(_Xm)
		if _Xm.UserInputType == Enum.UserInputType.MouseMovement then
			local _Xn = _Xb(_Xm.Position)
			local _Xo = _Xn and _Xn:FindFirstAncestorOfClass("ScrollingFrame")
			if _Xo ~= _Xf then
				_Xg()
				if _Xo then
					_Xf = _Xo
					_Xo.ScrollingEnabled = false
				end
			end
		elseif _Xm.UserInputType == Enum.UserInputType.MouseWheel then
			local _Xp = _Xb(_Xm.Position)
			if not _Xp then
				_Xg()
				return
			end
			
			local _Xq = -_Xm.Position.Z
			if _Xq == 0 then
				return
			end
			_Xq = _Xq > 0 and 1 or -1
			if not _Xh(_Xp, _Xq) then
				
				_Xg()
				return
			end
			local _Xr = _Xp.AbsoluteCanvasSize.X - _Xp.AbsoluteWindowSize.X
			local _Xs = math.clamp((_Xp:GetAttribute("WheelGoal") or _Xp.CanvasPosition.X) + _Xq * 120, 0, _Xr)
			_Xp:SetAttribute("WheelGoal", _Xs)
			_Od(_Xp, 0.18, { CanvasPosition = Vector2.new(_Xs, 0) })
			task.delay(0.2, function()
				if _Xp:GetAttribute("WheelGoal") == _Xs then
					_Xp:SetAttribute("WheelGoal", nil)
				end
			end)
		end
	end)
end
local function _Xt(_Xu, _Xv, _Xw, _Xx)
	local _Xy = _Tl(_Xu, 64)
	table.insert(_ea.searchIndex, { text = _Xv, row = _Xy, name = _Xv })
	_PP({ Text = _Xv, FontFace = _cN, Size = UDim2.new(1, -150, 0, 18), Position = UDim2.fromOffset(12, 7), Parent = _Xy })
	local _Xz = _TB(_Xy, "#RRGGBB", UDim2.fromOffset(92, 24), UDim2.new(1, -104, 0, 5))
	local _XA = {}
	local _XB
	local function _XC()
		local _XD = _bt(_dO[_Xw])
		_Xz.Text = _XD
		if _XB then
			_XB.BackgroundColor3 = _dO[_Xw]
		end
		for _XE, _XF in _XA do
			_XF.stroke.Transparency = _XF.hex == _XD and 0 or 1
		end
	end
	local function _XG(_XH)
		_ex(_Xw, _XH)
		if _Xx then
			_Xx()
		end
	end
	for _XI, _XJ in _dG do
		local _XK = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = _XJ, Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(12 + (_XI - 1) * 27, 36), Parent = _Xy })
		_NP(_XK, 10)
		local _XL = _NS(_XK, _cJ.text, 2, 1)
		_XK.MouseButton1Click:Connect(function()
			_ea.sound("click")
			_XG(_XJ)
		end)
		_XK.MouseEnter:Connect(function()
			_ea.sound("hover")
		end)
		table.insert(_XA, { hex = _bt(_XJ), stroke = _XL })
	end
	
	local _XM = _NF("TextButton", { Text = "+", FontFace = _cO, TextSize = 14, TextColor3 = _dJ, AutoButtonColor = false, BackgroundColor3 = _dJ, Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(12 + #_dG * 27, 36), Parent = _Xy })
	_NP(_XM, 10)
	do
		local _XN = {}
		for _XO = 0, 6 do
			table.insert(_XN, ColorSequenceKeypoint.new(_XO / 6, Color3.fromHSV((_XO / 6) % 1, 0.75, 1)))
		end
		_NF("UIGradient", { Rotation = 45, Color = ColorSequence.new(_XN), Parent = _XM })
		_NF("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = _XM })
	end
	_XB = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = _dO[_Xw], Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -134, 0, 5), Parent = _Xy })
	_NP(_XB, 6)
	_NS(_XB, _cJ.stroke, 1, 0)
	local function _XP()
		_ea.sound("click")
		_ea.colorPicker(_Xy, _dO[_Xw], _XG)
	end
	_XM.MouseButton1Click:Connect(_XP)
	_XB.MouseButton1Click:Connect(_XP)
	_XM.MouseEnter:Connect(function()
		_ea.sound("hover")
	end)	_Xz.FocusLost:Connect(function()
		local _XQ = _Xz.Text:gsub("#", ""):gsub("%s", "")
		
		if #_XQ == 6 and _XQ:match("^%x+$") and ("#" .. _XQ:upper()) ~= _bt(_dO[_Xw]) then
			_XG(Color3.fromHex(_XQ))
		end
		_XC()
	end)
	_TO(_Xw, _XC)
	_XC()
	return _Xy
end

local function _XR(_XS, _XT)
	local _XU = _NF("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _XS })
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _XU })
	local _XV = {}
	for _XW, _XX in _XT do
		_XV[_XW] = _PV({
			Text = _XX[1], Size = UDim2.fromOffset(_XX.width or 110, 32), LayoutOrder = _XW, BackgroundColor3 = _XX.color or _cJ.panel2,
			TextColor3 = _XX.textColor or _cJ.text, TextSize = 12, Parent = _XU,
		}, _XX[2])
	end
	return _XU, _XV
end

local function _XY(_XZ)
	return string.format("%d%%", math.floor(_XZ * 100 + 0.5))
end
local function _Ya(_Yb)
	return string.format("%.1f st", _Yb)
end
local function _Yc()
	_ex("look", "Custom")
end


local _Yd = _Tg("Overview", "Home", "Quick switches, sliders and timing. The player is on the card to the left.")
local _Ye = _Tl(_Yd, 96)
_Ye.Visible = false 
local _Yf = _NF("Frame", { Size = UDim2.fromOffset(72, 72), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = _dJ, ClipsDescendants = true, Parent = _Ye })
_NP(_Yf, 8)
local _Yg = _NF("UIGradient", { Rotation = 45, Color = ColorSequence.new(_cJ.accentDim, _cJ.panel2), Parent = _Yf })
local _Yh = _PP({ Text = "♪", FontFace = _cO, TextSize = 26, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Yf })
local _Yi = _NF("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = "", ScaleType = Enum.ScaleType.Crop, Parent = _Yf })
_NP(_Yi, 8)
local _Yj = _PP({ Text = "Nothing playing", FontFace = _cO, TextSize = 16, Size = UDim2.new(1, -108, 0, 20), Position = UDim2.fromOffset(96, 12), Parent = _Ye })
local _Yk = _PP({ Text = "Pick a song in Music, or play Spotify", TextColor3 = _cJ.sub, TextSize = 12, Size = UDim2.new(1, -108, 0, 16), Position = UDim2.fromOffset(96, 33), Parent = _Ye })
local _Yl = _NF("Frame", { Size = UDim2.fromOffset(96, 16), Position = UDim2.fromOffset(96, 53), BackgroundColor3 = _bF(30, 70, 50), Parent = _Ye })
_NP(_Yl, 4)
local _Ym = _PP({ Text = "• Lyrics synced", FontFace = _cN, TextSize = 10, TextColor3 = _cJ.good, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Yl })
local _Yn = _PP({ Text = "0:00 / 0:00", TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(120, 16), Position = UDim2.fromOffset(200, 53), Parent = _Ye })
local _Yo = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = _cJ.panel3, Size = UDim2.new(1, -108, 0, 4), Position = UDim2.fromOffset(96, 78), Parent = _Ye })
_NP(_Yo, 2)
local _Yp = _NF("Frame", { BackgroundColor3 = _cJ.accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _Yo })
_NP(_Yp, 2)
local _Yq = _NF("Frame", { BackgroundColor3 = _cJ.text, Size = UDim2.fromOffset(10, 10), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Parent = _Yo })
_NP(_Yq, 5)
local function _Yr(_Ys)
	local _Yt = _dT.duration()
	if _Yt > 0 then
		_dT.seek(_X((_Ys.X - _Yo.AbsolutePosition.X) / math.max(1, _Yo.AbsoluteSize.X)) * _Yt)
	end
end
_Yo.InputBegan:Connect(function(_Yu)
	if _Qe(_Yu) then
		_QS = _Yr
		_Yr(_Yu.Position)
	end
end)
local _Yv = _Tx(_Yd, "", _cJ.dim)

local _Yw = _Tl(_Yd, 58)
_Yw.Visible = false
_NF("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center,
	VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Yw,
})
local function _Yx(_Yy, _Yz, _YA, _YB)
	return _PV({ Text = _Yy, TextSize = _YA == 44 and 17 or 14, Size = UDim2.fromOffset(_YA, _YA), Radius = _YA // 2, BackgroundColor3 = _cJ.panel2, LayoutOrder = _Yz, Parent = _Yw }, _YB)
end
local _YC = _Yx("⇄", 1, 34, function()
	_ex("shuffle", not _dO.shuffle)
end)
_Qg.put(_YC, "shuffle", 16)
do
	local _YD = _Yx("◀◀", 2, 34, function()
		_dU.prev()
	end)
	_YD.TextSize = 13
	_Qg.put(_YD, "prev", 14)
end
local _YE = _Yx("▶", 3, 44, function()
	_dT.toggle()
end)
_PR(_YE, _cJ.accent, _cJ.accentHi)
_Qg.pauseBars(_YE, 16)
_Qg.put(_Yx("■", 4, 34, function()
	_dT.stop()
end), "stop", 13)
do
	local _YF = _Yx("▶▶", 5, 34, function()
		_dU.next()
	end)
	_YF.TextSize = 13
	_Qg.put(_YF, "next", 14)
end
local _YH = _Yx("∞", 6, 34, function()
	local _YG = table.find(_dD, _dO.repeatMode) or 1
	_ex("repeatMode", _dD[_YG % #_dD + 1])
end)
_Qg.put(_YH, "repeat", 16)
_Up(_Yd, "Volume", "volume", 0, 2, 0.01, _XY).Visible = false
local _YI = _Tl(_Yd, 66)
_YI.Visible = false
_PP({ Text = "NOW SINGING", FontFace = _cO, TextSize = 9, TextColor3 = _cJ.dim, Size = UDim2.new(1, -24, 0, 12), Position = UDim2.fromOffset(12, 8), Parent = _YI })
local _YJ = _PP({ Text = "♪", FontFace = _cO, TextSize = 15, TextColor3 = _cJ.accentHi, Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 22), Parent = _YI })
local _YK = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(12, 44), Parent = _YI })


do
	local _YL = _Tl(_Yd, 128)
	_PP({ Text = "LYRICS TIMING FOR THIS SONG", FontFace = _cO, TextSize = 9, TextColor3 = _cJ.dim, Size = UDim2.new(1, -110, 0, 12), Position = UDim2.fromOffset(12, 8), Parent = _YL })
	local _YM = _PP({ Text = "", FontFace = _cN, TextSize = 11, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(150, 12), Position = UDim2.new(1, -162, 0, 8), Parent = _YL })
	local _YN = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 24), Parent = _YL })
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _YN })
	local _YO = {
		{ "Later 0.5", -0.5 }, { "Later 0.1", -0.1 }, { "TAP", 0 }, { "Sooner 0.1", 0.1 }, { "Sooner 0.5", 0.5 }, { "Reset", nil },
	}
	for _YP, _YQ in _YO do
		local _YR = _YQ[1] == "TAP"
		local _YS = _PV({
			Text = _YQ[1], TextSize = 11, Size = UDim2.new(1 / #_YO, -5, 1, 0), LayoutOrder = _YP,
			BackgroundColor3 = _YR and _cJ.accent or _cJ.panel2, Parent = _YN,
		}, function()
			if _YR then
				_dW.tap()
			elseif _YQ[2] then
				_dW.nudge(_YQ[2])
			else
				_dW.reset()
			end
		end)
		if _YR then
			_PR(_YS, _cJ.accent, _cJ.accentHi)
		end
	end
	
	local _YT = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 58), Parent = _YL })
	local _YU = _PP({ Text = "", TextSize = 10, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(1, -150, 1, 0), Position = UDim2.fromOffset(150, 0), Parent = _YT })
	local _YV
	_YV = _PV({ Text = "Other lyrics versions", TextSize = 11, Size = UDim2.fromOffset(142, 28), BackgroundColor3 = _cJ.panel2, Parent = _YT }, function()
		local _YW = _dT.song()
		if not _YW then
			_ea.toast("Pick a song first")
			return
		end
		if not _ei.available then
			_ea.toast("Online lookup is not available here")
			return
		end
		if _ea.versionsBusy then
			return
		end
		_ea.versionsBusy = true
		_YV.Text = "Searching…"
		task.spawn(function()
			local _YX = _dT.duration()
			local _YY, _YZ = pcall(_ei.versions, _YW.title, _YW.mainArtist or _YW.artist, _YX)
			_ea.versionsBusy = false
			_YV.Text = "Other lyrics versions"
			if not _YY or type(_YZ) ~= "table" or #_YZ == 0 then
				_ea.toast("No other timed lyrics found for this song")
				return
			end
			local _Za = {}
			for _Zb, _Zc in _YZ do
				local _Zd = _Zc.dur and _bm(_Zc.dur) or "?:??"
				local _Ze = ""
				if _Zc.dur and _YX > 0 then
					local _Zf = _Zc.dur - _YX
					_Ze = math.abs(_Zf) < 2 and " ✓ same length" or ("  (%s%ds)"):format(_Zf > 0 and "+" or "-", math.floor(math.abs(_Zf) + 0.5))
				end
				_Za[_Zb] = ("%d. %s %s · %s%s · %s"):format(_Zb, _Zc.source, _Zc.kind == "word" and "word-timed" or "line-timed", _Zd, _Ze, _Zc.name)
			end
			_ea.dropdown(_YL, _Za, nil, function(_Zg)
				local _Zh = table.find(_Za, _Zg)
				local _Zi = _Zh and _YZ[_Zh]
				if not _Zi or _dT.song() ~= _YW then
					return
				end
				_dU.setLyrics(_YW, "# Lyrics3D: version picked by you (" .. _Zi.source .. ")\n" .. _Zi.text)
				local _Zj = _dW.songKey(_YW)
				if _Zj then
					_dO.songOffsets[_Zj] = nil
					_dO.songRates[_Zj] = nil
					_dW.taps[_Zj] = nil
				end
				_dW.forceJump = true
				
				
				local _Zk = "Using version " .. _Zh .. ". Tap along if it's still a little off."
				if not _YW.spotify and not _dT.preview and _Zi.dur and _YX > 0 then
					local _Zl = _Zi.dur / _YX
					if math.abs(_Zl - 1) > 0.025 and _Zl > 0.7 and _Zl < 1.45 then
						_dW.setRate(_YW, _Zl)
						_Zk = ("Using version %d, stretched to fit (this upload plays at %.2fx)."):format(_Zh, _Zl)
					end
				end
				_eb.schedule()
				_ep("songsync")
				_ea.toast(_Zk)
			end)
		end)
	end)
	_PP({
		Text = "Lyrics late or early? Press TAP (or the ' key) the moment you hear a line start, on 3 or more lines through the song: it works out the timing, and the speed of sped-up songs. Wrong words? Try another version.",
		TextSize = 10, TextColor3 = _cJ.dim, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		Size = UDim2.new(1, -24, 0, 34), Position = UDim2.fromOffset(12, 90), Parent = _YL,
	})
	local function _Zm()
		local _Zn = _dT.song()
		local _Zo = _dW.songKey(_Zn)
		if not _Zo then
			_YM.Text = "no song"
			_YU.Text = ""
			return
		end
		local _Zp = _dW.songOffset(_Zn)
		local _Zq = _dW.songRate(_Zn)
		_YM.Text = (_Zp == 0 and "as in the file" or ("%+.2fs %s"):format(_Zp, _Zp > 0 and "sooner" or "later")) .. (_Zq ~= 1 and ("  ·  %.3fx"):format(_Zq) or "")
		local _Zr = {}
		local _Zs = _dW.taps[_Zo]
		if _Zs and #_Zs > 0 then
			table.insert(_Zr, #_Zs .. (#_Zs == 1 and " tap" or " taps"))
		end
		if _ej.active then
			local _Zt = _ej.clockWin
			if _dO.spotifyClock ~= "Precise" then
				table.insert(_Zr, "Spotify timing: smooth")
			elseif _Zt and _Zt.song == _Zn then
				table.insert(_Zr, ("Spotify timing ±%.2fs"):format(math.max(0.01, (_Zt.hi - _Zt.lo) / 2)))
			else
				table.insert(_Zr, "Spotify timing: settling…")
			end
		end
		_YU.Text = table.concat(_Zr, "  ·  ")
	end
	_em("songsync", _Zm)
	_em("song", _Zm)
	_Zm()
	task.spawn(function()
		while _x.alive do
			task.wait(1)
			if _YL.Parent and _YL.AbsoluteSize.Y > 0 and _QV.Enabled then
				_Zm()
			end
		end
	end)end


;(function()
	local _Zu = _NF("Frame", { BackgroundColor3 = _cJ.accentDim, Size = UDim2.new(1, 0, 0, 64), LayoutOrder = -10, Parent = _Yd })
	_NP(_Zu, 14)
	_NS(_Zu, _cJ.accent, 1, 0.3)
	_PP({ Text = "Connect your Spotify", FontFace = _cO, TextSize = 15, Size = UDim2.new(1, -170, 0, 20), Position = UDim2.fromOffset(14, 12), Parent = _Zu })
	_PP({ Text = "Then the lyrics follow whatever you play. Takes about 2 minutes, once.", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(14, 34), Parent = _Zu })
	local _Zv = _PV({ Text = "Connect  →", FontFace = _cO, TextSize = 13, Size = UDim2.fromOffset(130, 36), Position = UDim2.new(1, -144, 0.5, -18), Radius = 18, BackgroundColor3 = _cJ.accent, TextColor3 = _dJ, Parent = _Zu }, function()
		_ea.openTab("Spotify")
	end)
	_PR(_Zv, _cJ.accent, _cJ.accentHi)
	local function _Zw()
		_Zu.Visible = not _ej.connected()
	end
	_em("spotify", _Zw)
	_Zw()
end)()


do
	_Tq(_Yd, "Quick switches")
	local function _Zx(_Zy, _Zz, _ZA, _ZB, _ZC)
		local _ZD = _PV({
			Text = _Zz, TextSize = 12, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, Radius = 15,
			BackgroundColor3 = _cJ.panel2, LayoutOrder = _ZC or 0, Sound = false, Parent = _Zy,
		}, _ZB)
		_NX(_ZD, 0, 14, 0, 14)
		local _ZE = _NS(_ZD, _cJ.stroke, 1, 0.4)
		local function _ZF()
			local _ZG = _ZA()
			_PR(_ZD, _ZG and _cJ.accent or _cJ.panel2, _ZG and _cJ.accentHi or _cJ.panel3)
			_ZD.TextColor3 = _ZG and _dJ or _cJ.sub
			_ZE.Color = _ZG and _cJ.accentHi or _cJ.stroke
		end
		_ZF()
		return _ZD, _ZF
	end
	local function _ZH(_ZI)
		local _ZJ = _NF("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, _ZI), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			ScrollBarImageColor3 = _cJ.panel3, ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.new(), LayoutOrder = _Tc(), Parent = _Yd,
		})
		_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center, Parent = _ZJ })
		_NX(_ZJ, 2, 2, 4, 2)
		_ea.wheelRow(_ZJ)
		return _ZJ
	end
	
	local _ZK = _ZH(38)
	for _ZL, _ZM in {
		{ "Lyrics", "lyricsEnabled" }, { "Album art in sky", "skyArt" }, { "Move with music", "musicReactive" },
		{ "Visualizer", "visualizer" }, { "Ground glow", "groundGlow" }, { "Top HUD", "hudBar" }, { "Above ground", "aboveGround" }, { "Avoid walls", "avoidWalls" }, { "Dodge blocks", "dodgeBlocks" }, { "React to me", "reactToYou" }, { "Menu sounds", "uiSounds" },
	} do
		local _ZN, _ZO = _Zx(_ZK, _ZM[1], function()
			return _dO[_ZM[2]]
		end, function()
			_ex(_ZM[2], not _dO[_ZM[2]])
			_ea.sound(_dO[_ZM[2]] and "on" or "off")
		end, _ZL)
		_TO(_ZM[2], _ZO)
	end
	
	_Tx(_Yd, "Quick style", _cJ.dim)
	local _ZP = _ZH(38)
	local _ZQ = { glow = true, outline = true, shadow = true, useGradient = true, rainbow = true, shimmer = true, wobble = true }
	for _ZR, _ZS in {
		{ "3D text", "text3D" }, { "Glow", "glow" }, { "Outline", "outline" }, { "Shadow", "shadow" }, { "Gradient", "useGradient" },
		{ "Rainbow", "rainbow" }, { "Shine", "shimmer" }, { "Wobble", "wobble" }, { "Highlight sung", "highlightSung" },
		{ "Dim upcoming", "karaokeDim" }, { "Bigger chorus", "chorusBoost" }, { "Small ad-libs", "adlibStyle" }, { "Follow view", "followView" },
	} do
		local _ZT, _ZU = _Zx(_ZP, _ZS[1], function()
			return _dO[_ZS[2]]
		end, function()
			_ex(_ZS[2], not _dO[_ZS[2]])
			if _ZQ[_ZS[2]] then
				_ex("look", "Custom")
			end
			_ea.sound(_dO[_ZS[2]] and "on" or "off")
		end, _ZR)
		_TO(_ZS[2], _ZU)
	end
	_Tx(_Yd, "Quick effects", _cJ.dim)
	local _ZV = _ZH(38)
	for _ZW, _ZX in {
		{ "Fireworks", "chorusFireworks" }, { "Sky beams", "skyBeams" }, { "Sparks", "wordBurst" }, { "Shockwave", "shockwave" },
		{ "Confetti", "songConfetti" }, { "Song intro", "songIntro" }, { "Aura", "aura" }, { "Camera shake", "cameraShake" },
		{ "Sky effects", "skyParticles" }, { "Sky pulse", "skyBeat" }, { "Swear colour", "swearRed" },
	} do
		if _dH[_ZX[2]] == nil then
			continue
		end
		local _ZY, _ZZ = _Zx(_ZV, _ZX[1], function()
			return _dO[_ZX[2]]
		end, function()
			_ex(_ZX[2], not _dO[_ZX[2]])
			_ea.sound(_dO[_ZX[2]] and "on" or "off")
		end, _ZW)
		_TO(_ZX[2], _ZZ)
	end
	
	_Tx(_Yd, "Display", _cJ.dim)
	local _baa = _ZH(38)
	for _bab, _bac in _dz do
		local _bad, _bae = _Zx(_baa, _bac, function()
			return _dO.display == _bac
		end, function()
			_ex("display", _bac)
			_ea.sound("tab")
		end, _bab)
		_TO("display", _bae)
	end
	
	_Tx(_Yd, "Look", _cJ.dim)
	local _baf = _ZH(48)
	for _bag, _bah in _dv do
		local _bai = _PV({ Text = "", Size = UDim2.fromOffset(112, 40), Radius = 9, BackgroundColor3 = _cJ.panel2, LayoutOrder = _bag, Sound = "tab", Parent = _baf }, function()
			_eg.apply(_bah.name)
		end)
		local _baj = _PP({ Text = _bah.name, FontFace = _dt(_bah.font), TextSize = 15, TextColor3 = _bah.color2 and _dJ or _bah.color, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bai })
		if _bah.color2 then
			_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_bah.color, _bah.color2), Parent = _baj })
		end
		if _bah.outline then
			_NF("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Color = _bah.outline, Thickness = 1.5, Parent = _baj })
		end
		local _bak = _NS(_bai, _cJ.accentHi, 2, 1)
		local function _bal()
			_bak.Transparency = _dO.look == _bah.name and 0 or 1
		end
		_TO("look", _bal)
		_bal()
	end
	
	_Tx(_Yd, "Sky", _cJ.dim)
	local _bam = _ZH(58)
	for _ban, _bao in _tB do
		local _bap = _NF("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromOffset(96, 50), BackgroundColor3 = _dJ, LayoutOrder = _ban, Parent = _bam })
		_NP(_bap, 9)
		_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_bao.thumb[1], _bao.thumb[2]), Parent = _bap })
		_PP({ Text = _bao.name, FontFace = _cO, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Bottom, Size = UDim2.new(1, 0, 1, -5), TextStrokeTransparency = 0.5, Parent = _bap })
		local _baq = _NS(_bap, _dJ, 2, 1)
		_bap.MouseEnter:Connect(function()
			_ea.sound("hover")
		end)
		_bap.MouseButton1Click:Connect(function()
			_ea.sound("tab")
			_ex("sky", _bao.name)
		end)
		local function _bar()
			_baq.Transparency = _dO.sky == _bao.name and 0 or 1
		end
		_TO("sky", _bar)
		_bar()
	end
end


;(function()
	local function _bas(_bat)
		return ("%.1f studs"):format(_bat)
	end
	local function _bau(_bav)
		return math.floor(_bav * 100 + 0.5) .. "%"
	end
	local function _baw(_bax)
		return ("%.2fx"):format(_bax)
	end
	_Tq(_Yd, "Quick tune")
	_Vk(_Yd, "Animation", "animation", _dB, _dC)
	_Xt(_Yd, "Lyrics colour", "textColor", _Yc)
	_Up(_Yd, "Lyrics size", "textSize", 0.8, 8, 0.1, _bas)
	_Up(_Yd, "Distance", "distance", 8, 90, 1, _bas)
	_Up(_Yd, "Height", "height", -4, 30, 0.5, _bas)
	_Up(_Yd, "Sky height", "skyAltitude", 15, 200, 5, _bas)
	_Up(_Yd, "Surround copies", "surroundCount", 2, 6, 1, function(_bay)
		return _bay .. " copies"
	end)
	_Up(_Yd, "Earlier lines shown (Trail)", "trailLength", 1, 6, 1, function(_baz)
		return _baz .. (_baz == 1 and " line" or " lines")
	end)
	_Up(_Yd, "Earlier line stays", "linger", 0.3, 8, 0.1, function(_baA)
		return ("%.1f s"):format(_baA)
	end)
	_Up(_Yd, "Animation speed", "animSpeed", 0.25, 3, 0.05, _baw)
	_Up(_Yd, "See-through", "textTransparency", 0, 0.9, 0.01, _bau)
	_Tq(_Yd, "Fine tune")
	_Up(_Yd, "Line width", "lineWidth", 0.5, 2, 0.05, _baw)
	_Up(_Yd, "Word spacing", "wordGap", 0.4, 2.5, 0.05, _baw)
	_Up(_Yd, "Lean back", "textTilt", -45, 45, 1, function(_baB)
		return _baB .. "°"
	end)
	_Up(_Yd, "3D depth", "depth3D", 0.04, 0.5, 0.01, _bau)
	_Up(_Yd, "Pop-in size", "popScale", 0, 2, 0.05, _bau)
	_Up(_Yd, "Effect strength", "fxIntensity", 0.3, 2, 0.05, _bau)
end)()


do
	local _baC = _PP({
		Text = "", FontFace = _cN, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, TextTransparency = 1,
		BackgroundColor3 = _cJ.side, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -90), Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 20, Parent = _QV,
	})
	_NP(_baC, 18)
	_NX(_baC, 0, 18, 0, 18)
	local _baD = _NS(_baC, _cJ.accent, 1, 1)
	local _baE = 0
	function _ea.toast(_baF)
		_baE += 1
		local _baG = _baE
		_baC.Text = _baF
		_baC.Position = UDim2.new(0.5, 0, 1, -78)
		_Od(_baC, 0.25, { TextTransparency = 0, BackgroundTransparency = 0.05, Position = UDim2.new(0.5, 0, 1, -90) }, Enum.EasingStyle.Back)
		_Od(_baD, 0.25, { Transparency = 0.3 })
		_ea.sound("pop")
		task.delay(2.4, function()
			if _baG == _baE then
				_Od(_baC, 0.4, { TextTransparency = 1, BackgroundTransparency = 1 })
				_Od(_baD, 0.4, { Transparency = 1 })
			end
		end)
	end
end


local _baH = _Tg("Playlist", "Playlist", "Your music folder and Roblox audio IDs.")
_Tq(_baH, "Your music folder")
if _O.localAudio then
	_Tx(_baH, "Put .mp3 / .ogg / .wav files in  workspace/" .. _R .. "  (inside your executor's folder). New files show up here by themselves. Subfolders become playlists. Name files \"Artist - Title.mp3\" so lyrics can be found online.", _cJ.sub)
	local _baI
	local function _baJ()
		if not _ei.available then
			_baI.Text = "Online lookup is not available in this environment."
			return
		end
		local _baK = {}
		for _baL, _baM in _dR.songs do
			if _baM.path and #_baM.parsed.lines == 0 then
				table.insert(_baK, _baM)
			end
		end
		if #_baK == 0 then
			_baI.Text = "Every song in your folder already has lyrics."
			_baI.TextColor3 = _cJ.good
			return
		end
		local _baN = 0
		for _baO, _baP in _baK do
			_baI.Text = ("Searching lyrics %d / %d: %s"):format(_baO, #_baK, _baP.title)
			_baI.TextColor3 = _cJ.sub
			if _ei.fetch(_baP) then
				_baN += 1
			end
			task.wait(0.3)
		end
		_baI.Text = ("Done: lyrics found for %d of %d songs."):format(_baN, #_baK)
		_baI.TextColor3 = _baN > 0 and _cJ.good or _cJ.warn
	end
	_XR(_baH, {
		{ "Rescan folder", function()
			local _baQ, _baR = _eh.scan()
			_baI.Text = ("Rescanned: %d new, %d removed, %d songs in total."):format(_baQ, _baR, #_dR.songs)
			_baI.TextColor3 = _cJ.good
		end, width = 140, color = _cJ.accent },
		{ "♫  Find all lyrics", function()
			task.spawn(_baJ)
		end, width = 140 },
	})
	_Ud(_baH, "Watch folder", "autoScan", "Check the folder every few seconds for new or deleted songs.")
	_baI = _Tx(_baH, "", _cJ.dim)
else
	_Tx(_baH, "Your environment has no file functions (listfiles / getcustomasset), so the music folder is off. Add Roblox audio IDs below instead.", _cJ.warn)
end
_Tq(_baH, "Add Roblox audio ID")
do
local _baS = _Tl(_baH, 124)
local _baT = _TB(_baS, "Audio asset ID (0 = lyrics preview)", UDim2.new(0.5, -18, 0, 30), UDim2.fromOffset(12, 12))
local _baU = _TB(_baS, "Artwork image ID (optional)", UDim2.new(0.5, -18, 0, 30), UDim2.new(0.5, 6, 0, 12))
local _baV = _TB(_baS, "Title (blank = fetch from asset)", UDim2.new(0.5, -18, 0, 30), UDim2.fromOffset(12, 50))
local _baW = _TB(_baS, "Artist (optional)", UDim2.new(0.5, -18, 0, 30), UDim2.new(0.5, 6, 0, 50))
local _baX = _PP({
	Text = "Use audio this experience is allowed to play.", TextSize = 11, TextColor3 = _cJ.dim, TextWrapped = true,
	TextTruncate = Enum.TextTruncate.None, Size = UDim2.new(1, -164, 0, 28), Position = UDim2.fromOffset(12, 88), Parent = _baS,
})
_PV({ Text = "+ Add to playlist", BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(140, 28), Position = UDim2.new(1, -152, 0, 88), Parent = _baS }, function()
	local _baY = _bh(_baT.Text)
	local _baZ = _baY:match("(%d+)")
	if _baY == "" or not _baZ then
		_baX.Text = "Enter a numeric Roblox audio asset ID (or 0 for a silent lyrics preview)."
		_baX.TextColor3 = _cJ.danger
		return
	end
	local _bba = _bh(_baU.Text):match("(%d+)")
	local _bbb = _dU.add({ assetId = tonumber(_baZ), title = _baV.Text, artist = _baW.Text, art = _bba and tonumber(_bba) or 0 })
	_baX.Text = ('Added "%s". Add its lyrics with the Aa button.'):format(_bbb.title)
	_baX.TextColor3 = _cJ.good
	_baT.Text, _baU.Text, _baV.Text, _baW.Text = "", "", "", ""
end)
end
_Tq(_baH, "Songs")
local _bbc = _Tl(_baH, 42)
local _bbd = _TB(_bbc, "Search title, artist or ID…", UDim2.new(1, -16, 0, 28), UDim2.fromOffset(8, 7))
local _bbe = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _baH })
_NF("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bbe })


do
local _bbf = _Tg("Lyrics", "Lyrics", "Synced lyrics in 3D in the sky.")
_Tq(_bbf, "General")
_Ud(_bbf, "Lyrics enabled", "lyricsEnabled", "Show the current song's lyrics while you play.")
_Ud(_bbf, "Find lyrics online", "autoLyrics", "Songs without lyrics are looked up on lrclib.net when they play.")
_Ud(_bbf, "Word-perfect timing", "wordSyncLyrics", "First looks for lyrics with every word timed (NetEase Cloud Music; sends the song name there).")
_Vk(_bbf, "Display", "display", _dz, _dA)
_Vk(_bbf, "Animation", "animation", _dB, _dC)
_Ud(_bbf, "Emphasis on key words", "emphasis", "Shouted words (CAPS or !), hooks like yeah / oh, and words repeated in a line pop and shake as they're sung.")
_Ud(_bbf, "Lyrics react to you", "reactToYou", "Walk through the words and they get pushed aside and tip back, then drift home.")
_Ud(_bbf, "Words move around blocks", "dodgeBlocks", "Words that would sit inside a wall, pillar or any solid block slide out to its nearest side, and move back when there's room.")
_Ud(_bbf, "Ballad echoes", "balladEcho", "In the Ballad style, faded copies of the last line drift away behind the new one.")
_XR(_bbf, {
	{ "Sync wizard (15 s)", function()
		if _ea.syncWizard then
			_ea.syncWizard()
		end
	end, width = 170, color = _cJ.accent },
})
_Ud(_bbf, "Use real genres for Auto", "genreVibe", "Auto (song vibe) picks Rap, R&B, Ballad or Pop from the song's real genre (looked up on Apple's iTunes search, or Spotify when it has one). Off, or no genre found: from how fast the words come.")
_Ud(_bbf, "Follow view", "followView", "On: the lyrics move with you when you turn. Off: they stay where they appeared.")
_Ud(_bbf, "Dim upcoming words", "karaokeDim", "In Whole line, words not sung yet stay faded.")
_Up(_bbf, "Sync offset, all songs (+ = earlier)", "syncOffset", -8, 8, 0.05, function(_bbg)
	return string.format("%+.2fs", _bbg)
end)
_Vk(_bbf, "Spotify timing", "spotifyClock", { "Precise", "Smooth" }, {
	Precise = "Precise: works out exactly where Spotify is from many answers, so slow answers can't make the lyrics wobble.",
	Smooth = "Smooth: eases toward each answer from Spotify (the old way).",
})
_Vk(_bbf, "Estimated word timing", "wordTiming", _dE)
_Tx(_bbf, "Lines with <mm:ss.xx> word stamps pop in exactly on time. Lines without them use an estimate spread over the line, which will not match the singer perfectly.")
_Tq(_bbf, "Look")
local _bbh = _NF("Frame", { Size = UDim2.new(1, 0, 0, 86), BackgroundColor3 = _dJ, LayoutOrder = _Tc(), Parent = _bbf })
_NP(_bbh, 8)
local _bbi = _NF("UIGradient", { Rotation = 100, Color = ColorSequence.new(_bF(74, 30, 120), _bF(150, 30, 70)), Parent = _bbh })
local _bbj = _PP({ Text = "This is how your lyrics look", TextSize = 22, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bbh })
local _bbk = _NF("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Thickness = 2, Parent = _bbj })
local _bbl = _NF("UIGradient", { Rotation = 90, Parent = _bbj })
local _bbm = _TI(_bbf, 3, 34)
for _bbn, _bbo in _dv do
	local _bbp = _PV({ Text = "", Size = UDim2.new(), LayoutOrder = _bbn, BackgroundColor3 = _cJ.panel2, Parent = _bbm }, function()
		_eg.apply(_bbo.name)
	end)
	local _bbq = _PP({ Text = _bbo.name, FontFace = _dt(_bbo.font), TextSize = 15, TextColor3 = _bbo.color2 and _dJ or _bbo.color, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bbp })
	if _bbo.color2 then
		_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_bbo.color, _bbo.color2), Parent = _bbq })
	end
	if _bbo.outline then
		_NF("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Color = _bbo.outline, Thickness = 1.5, Parent = _bbq })
	end
	local _bbr = _NS(_bbp, _cJ.accent, 1.5, 1)
	_TO("look", function()
		local _bbs = _dO.look == _bbo.name
		_bbr.Transparency = _bbs and 0 or 1
		_PR(_bbp, _bbs and _cJ.accentDim or _cJ.panel2)
	end)
end
function _ea.refreshPreview()
	local _bbt, _bbu = _eg.colors()
	_bbj.FontFace = _dt(_dO.font)
	if _dO.useGradient then
		_bbj.TextColor3 = _dJ
		_bbl.Color = ColorSequence.new(_bbt, _bbu)
		_bbl.Enabled = true
	else
		_bbj.TextColor3 = _bbt
		_bbl.Enabled = false
	end
	_bbk.Enabled = _dO.outline or _dO.glow
	_bbk.Color = _dO.outline and _dO.outlineColor or _bbt
	_bbj.TextTransparency = _dO.textTransparency
	local _bbv = _tC[_dO.sky]
	if _bbv and _dO.sky ~= "Off" then
		_bbi.Color = ColorSequence.new(_bbv.thumb[1], _bbv.thumb[2])
	else
		_bbi.Color = ColorSequence.new(_bF(74, 30, 120), _bF(150, 30, 70))
	end
end
table.insert(_TR, _ea.refreshPreview)


local _bbw = _Tg("Styles", "Styles", "Fonts, colours and size of the lyrics.")
_Tq(_bbw, "Font (lyrics)")
local _bbx = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = _cJ.panel, LayoutOrder = _Tc(), Parent = _bbw })
_NP(_bbx, 14)
_NX(_bbx, 12, 12, 12, 12)
_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bbx })
for _bby, _bbz in _cP do
	local _bbA = _PV({ Text = _bbz, FontFace = _dt(_bbz), TextSize = 14, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, Radius = 15, LayoutOrder = _bby, BackgroundColor3 = _cJ.panel2, Parent = _bbx }, function()
		_ex("font", _bbz)
		_Yc()
	end)
	_NX(_bbA, 0, 14, 0, 14)
	local function _bbB()
		local _bbC = _dO.font == _bbz
		_PR(_bbA, _bbC and _cJ.pillOn or _cJ.panel2, _bbC and _cJ.pillOn or _cJ.panel3)
		_bbA.TextColor3 = _bbC and _cJ.pillOnText or _cJ.text
	end
	_TO("font", _bbB)
	_bbB()
end
_Tx(_bbw, "Your own fonts: put .ttf or .otf files in  workspace/Lyrics3D/Fonts  and run the script again. They show up here with a ★.", _cJ.dim)
_Tq(_bbw, "Colour")
_Xt(_bbw, "Colour", "textColor", _Yc)
_Ud(_bbw, "Gradient", "useGradient", "Blend from the colour above into a second colour.")
_Xt(_bbw, "Second colour", "color2", _Yc)
_Ud(_bbw, "Match the sky", "matchSky", "Tint the lyrics with the colour of the current sky mood.")
_Tq(_bbw, "Outline & shadow")
_Ud(_bbw, "Outline", "outline")
_Xt(_bbw, "Outline colour", "outlineColor", _Yc)
_Ud(_bbw, "Glow", "glow", "A soft glowing edge in the lyric colour.")
_Up(_bbw, "Outline / glow thickness", "outlineSize", 1, 8, 0.5, function(_bbD)
	return string.format("%.1f", _bbD)
end)
_Ud(_bbw, "Soft shadow", "shadow")
_Xt(_bbw, "Shadow colour", "shadowColor", _Yc)
_Tq(_bbw, "Effects")
_Ud(_bbw, "Rainbow", "rainbow", "Colours slowly cycle through the rainbow across the line.")
_Ud(_bbw, "Shine", "shimmer", "A bright shine sweeps across every word.")
_Ud(_bbw, "Highlight sung word", "highlightSung", "The word being sung lights up in the colour below (karaoke style).")
_Xt(_bbw, "Highlight colour", "highlightColor", _Yc)
_Ud(_bbw, "Wobble", "wobble", "Words float and sway gently, like they are underwater.")
_Tq(_bbw, "Size")
_Up(_bbw, "Lyrics size", "textSize", 0.8, 8, 0.1, _Ya)
_Up(_bbw, "Transparency", "textTransparency", 0, 0.9, 0.01, _XY)


function _ea.buildStylePreview()
	local _bbE = 92
	local _bbF = _NF("Frame", {
		Name = "StylePreview", Size = UDim2.new(1, -14, 0, _bbE - 8), Position = UDim2.fromOffset(2, 2),
		BackgroundColor3 = _bF(10, 9, 16), Visible = false, ZIndex = 3, Parent = _SZ,
	})
	_NP(_bbF, 12)
	_NS(_bbF, _cJ.stroke, 1, 0.2)
	
	_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_bF(52, 40, 86), _bF(14, 12, 24)), Parent = _bbF })
	local _bbG = _PP({ Text = "PREVIEW", FontFace = _cO, TextSize = 9, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(200, 12), Position = UDim2.fromOffset(12, 8), ZIndex = 4, Parent = _bbF })
	local _bbH = _PP({ Text = "", TextSize = 10, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(1, -24, 0, 12), Position = UDim2.fromOffset(12, 8), ZIndex = 4, Parent = _bbF })
	local _bbI = { "Sing", "it", "loud", "tonight" }
	local _bbJ = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 50), Position = UDim2.fromOffset(12, 26), ZIndex = 4, Parent = _bbF })
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 12), Parent = _bbJ })
	local _bbK = {}
	for _bbL, _bbM in _bbI do
		local _bbN = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 46), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = _bbL, ZIndex = 4, Parent = _bbJ })
		local _bbO = _PP({ Text = _bbM, TextSize = 34, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 4, Parent = _bbN })
		local _bbP = _PP({ Text = _bbM, TextSize = 34, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 5, Parent = _bbN })
		local _bbQ = _NF("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = _bbP })
		local _bbR = _NF("UIGradient", { Parent = _bbP })
		_bbK[_bbL] = { t = _bbP, shadow = _bbO, stroke = _bbQ, grad = _bbR }
	end
	local function _bbS()
		local _bbT = _dt(_dO.font)
		_bbH.Text = _dO.font .. ((_dO.look and _dO.look ~= "") and ("   ·   " .. _dO.look) or "")
		local _bbU, _bbV = _eg.colors()
		for _bbW, _bbX in _bbK do
			
			local _bbY = _dO.highlightSung and _bbW <= 2
			local _bbZ = _bbY and _dO.highlightColor or _bbU
			local _bca = _bbY and _dO.highlightColor or ((_dO.useGradient and _dO.color2) or _bbV or _bbU)
			_bbX.t.FontFace = _bbT
			_bbX.shadow.FontFace = _bbT
			_bbX.t.TextColor3 = _dJ
			_bbX.t.TextTransparency = _dO.textTransparency
			if _dO.rainbow and not _bbY then
				local _bcb = (_bbW - 1) / #_bbK
				_bbX.grad.Color = ColorSequence.new(Color3.fromHSV(_bcb, 0.6, 1), Color3.fromHSV((_bcb + 0.2) % 1, 0.6, 1))
			else
				_bbX.grad.Color = ColorSequence.new(_bbZ, (_dO.useGradient or _bbY) and _bca or _bbZ)
			end
			_bbX.grad.Rotation = 90
			local _bcc = math.clamp(_dO.outlineSize or 2, 1, 8)
			if _dO.outline then
				_bbX.stroke.Enabled = true
				_bbX.stroke.Color = _dO.outlineColor
				_bbX.stroke.Thickness = _bcc * 0.6
				_bbX.stroke.Transparency = _dO.textTransparency
			elseif _dO.glow then
				_bbX.stroke.Enabled = true
				_bbX.stroke.Color = _bbZ
				_bbX.stroke.Thickness = _bcc
				_bbX.stroke.Transparency = 0.6
			else
				_bbX.stroke.Enabled = false
			end
			_bbX.shadow.Visible = _dO.shadow ~= false
			_bbX.shadow.TextColor3 = _dO.shadowColor or _bF(12, 12, 18)
			_bbX.shadow.TextTransparency = 0.35 + _dO.textTransparency * 0.6
			local _bcd = math.clamp((_dO.shadowOffset or 4) * 0.5, 1, 4)
			_bbX.shadow.Position = UDim2.fromOffset(_bcd, _bcd)
		end
	end
	_em("settings", _bbS)
	_bbS()
	
	_E(_f.Heartbeat, function()
		if _bbF.Visible and _dO.shimmer then
			local _bce = (os.clock() * 0.8) % 1.6
			for _bcf, _bcg in _bbK do
				local _bch = math.abs(_bce - (_bcf - 0.5) / #_bbK)
				_bcg.t.TextColor3 = _bF(185, 185, 195):Lerp(_dJ, math.clamp(1 - _bch * 3, 0, 1))
			end
		end
	end)
	
	_bbw.Size = UDim2.new(1, 0, 1, -_bbE)
	_bbw.Position = UDim2.fromOffset(0, _bbE)
	_bbw:SetAttribute("TopOffset", _bbE)
	local function _bci()
		_bbF.Visible = _bbw.Visible
		if _bbF.Visible then
			_bbS()
		end
	end
	_bbw:GetPropertyChangedSignal("Visible"):Connect(_bci)
	_bci()
	return _bbG
end
_ea.buildStylePreview()


local _bcj = _Tg("Skies", "Skies", "Sky moods for your client: time of day, haze and aurora.")
local _bck = _TI(_bcj, 3, 74)
for _bcl, _bcm in _tB do
	local _bcn = _NF("TextButton", { Text = "", AutoButtonColor = false, LayoutOrder = _bcl, BackgroundColor3 = _dJ, Parent = _bck })
	_NP(_bcn, 8)
	_NF("UIGradient", { Rotation = 90, Color = ColorSequence.new(_bcm.thumb[1], _bcm.thumb[2]), Parent = _bcn })
	local _bco = _NF("Frame", { Size = UDim2.new(1, 0, 0, 22), Position = UDim2.new(0, 0, 1, -22), BackgroundColor3 = _bF(12, 10, 20), BackgroundTransparency = 0.25, Parent = _bcn })
	_NP(_bco, 8)
	_PP({ Text = "  " .. _bcm.name, FontFace = _cN, TextSize = 11, Size = UDim2.fromScale(1, 1), Parent = _bco })
	local _bcp = _NS(_bcn, _cJ.accentHi, 2, 1)
	_bcn.MouseButton1Click:Connect(function()
		_ex("sky", _bcm.name)
	end)
	_TO("sky", function()
		_bcp.Transparency = _dO.sky == _bcm.name and 0 or 1
	end)
end
_Tq(_bcj, "Sky effects")
_Ud(_bcj, "Weather and particles", "skyParticles", "Snow, rain, petals, embers, stars and fireflies on skies that have them.")
_Up(_bcj, "Particle amount", "particleRate", 0.2, 2, 0.05, _XY)
_Ud(_bcj, "Sky pulses with the beat", "skyBeat", "Aurora ribbons and the sky brighten on the beat (needs Beat pulse in HUD).")
_Tx(_bcj, "Sky moods change your own client's lighting, haze, stars and weather. Nobody else sees them, and choosing Off restores the game's original lighting. If the game runs its own day/night cycle the two may fight.")


local _bcq = _Tg("HUD", "HUD", "The lyric bar on your screen and other on-screen extras.")
_Tq(_bcq, "Lyric bar")
_Ud(_bcq, "Lyric bar", "hudBar", "The current line on your screen with the sung word highlighted.")
_Vk(_bcq, "Style", "hudStyle", { "Card", "Bar", "Minimal" }, {
	Card = "Cover, song name, the line and the next line.",
	Bar = "A slim pill with the time and the line.",
	Minimal = "Just the words, no background.",
})
_Vk(_bcq, "Position", "hudPosition", { "Top", "Bottom" })
_Up(_bcq, "Size", "hudScale", 0.7, 1.6, 0.05, _XY)
_Ud(_bcq, "Show the next line", "hudNext", "The line coming up, faded, under the current one (Card and Minimal).")
_Tq(_bcq, "Extras")
_Ud(_bcq, "Title card", "titleCard", "A \"now playing\" card in the sky before the first lyric.")
_Ud(_bcq, "Beat pulse", "beatPulse", "The sung word pulses with the music's loudness (needs real audio).")
end


do
local _bcr = _Tg("Editor", "Lyrics editor", "Write or paste timed lyrics for a song.")
local _bcs = _Tl(_bcr, 40)
_PP({ Text = "Editing", TextColor3 = _cJ.sub, Size = UDim2.fromOffset(60, 40), Position = UDim2.fromOffset(12, 0), Parent = _bcs })
local _bct = _NF("Frame", { Size = UDim2.new(1, -84, 0, 28), Position = UDim2.fromOffset(72, 6), BackgroundColor3 = _cJ.panel2, Parent = _bcs })
_NP(_bct, 7)
local _bcu = _PP({ Text = "No song", FontFace = _cN, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, -56, 1, 0), Position = UDim2.fromOffset(28, 0), Parent = _bct })
_Tx(_bcr, "Format: [mm:ss.xx] text. Optional: [start-end] explicit end, [00:10.00][01:20.00] repeats, <mm:ss.xx> word stamps, {word} / {line} / {scatter} per-line animation, [ti:] [ar:] [offset:ms] tags. An empty [mm:ss.xx] line ends the previous line. Tip: type the lines without times, play the song, put the cursor on a line and press Stamp in time with the singer.")
local _bcv = _Tl(_bcr, 230)
local _bcw = _NF("ScrollingFrame", {
	Size = UDim2.new(1, -16, 1, -16), Position = UDim2.fromOffset(8, 8), BackgroundColor3 = _cJ.bg, BorderSizePixel = 0,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3, Parent = _bcv,
})
_NP(_bcw, 8)
local _bcx = _NF("TextBox", {
	MultiLine = true, ClearTextOnFocusLost = false, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top, FontFace = Font.new(_cK("Inconsolata")), TextSize = 14, TextColor3 = _cJ.text, Text = "",
	PlaceholderText = "[00:05.20] I CAN SEE THE LIGHT\n[00:08.50] THE WORLD IS CHANGING\n[00:12.00] WE ARE ALIVE",
	PlaceholderColor3 = _cJ.dim, BackgroundTransparency = 1, Size = UDim2.new(1, -14, 0, 200),
	AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.fromOffset(6, 6), Parent = _bcw,
})
local _bcy
local _bcz = nil
local _bcA = 1
_bcx:GetPropertyChangedSignal("CursorPosition"):Connect(function()
	if _bcx.CursorPosition > 0 then
		_bcA = _bcx.CursorPosition
	end
end)

local function _bcB()
	if not _dR.editorUid then
		return nil
	end
	
	
	return _dR.byUid[_dR.editorUid] or _ej.byUid[_dR.editorUid]
end
local function _bcC(_bcD)
	local _bcE = #_bcD.lines
	local _bcF = 0
	for _bcG, _bcH in _bcD.lines do
		if _bcH.stamped then
			_bcF += 1
		end
	end
	local _bcI = {}
	if _bcE > 0 then
		table.insert(_bcI, ("✓ %d timed lines, sorted by time. %d with word stamps, %d with estimated word timing."):format(_bcE, _bcF, _bcE - _bcF))
	else
		table.insert(_bcI, "No timed lines.")
	end
	for _bcJ = 1, math.min(8, #_bcD.errors) do
		table.insert(_bcI, "• " .. _bcD.errors[_bcJ])
	end
	if #_bcD.errors > 8 then
		table.insert(_bcI, ("• …and %d more"):format(#_bcD.errors - 8))
	end
	return table.concat(_bcI, "\n"), (#_bcD.errors > 0 and _cJ.warn) or (_bcE > 0 and _cJ.good) or _cJ.sub
end

function _ea.loadEditor(_bcK)
	local _bcL = _bcB() or _dT.song() or _dR.songs[1]
	_dR.editorUid = _bcL and _bcL.uid or nil
	_bcu.Text = _bcL and _bcL.title or "No songs. Add one in Playlist."
	if not _bcK and _bcz == _dR.editorUid then
		return
	end
	_bcz = _dR.editorUid
	_bcx.Text = _bcL and _bcL.lyricsText or ""
	_bcA = 1
	if _bcy then
		if _bcL then
			local _bcM, _bcN = _bcC(_bcL.parsed)
			_bcy.Text = _bcM
			_bcy.TextColor3 = _bcN
		else
			_bcy.Text = ""
		end
	end
end

local function _bcO(_bcP)
	if #_dR.songs == 0 then
		return
	end
	local _bcQ = 1
	for _bcR, _bcS in _dR.songs do
		if _bcS.uid == _dR.editorUid then
			_bcQ = _bcR
		end
	end
	_dR.editorUid = _dR.songs[(_bcQ - 1 + _bcP) % #_dR.songs + 1].uid
	_ea.loadEditor(true)
end
_Qg.chevron("chevronLeft", _PV({ Text = "‹", TextSize = 18, Size = UDim2.fromOffset(28, 28), BackgroundColor3 = _cJ.panel2, Parent = _bct }, function()
	_bcO(-1)
end))
_Qg.chevron("chevronRight", _PV({ Text = "›", TextSize = 18, Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -28, 0, 0), BackgroundColor3 = _cJ.panel2, Parent = _bct }, function()
	_bcO(1)
end))

local function _bcT()
	local _bcU = _bcx.Text
	local _bcV = math.clamp(_bcA, 1, #_bcU + 1)
	local _bcW = 1
	for _bcX = _bcV - 1, 1, -1 do
		if _bcU:sub(_bcX, _bcX) == "\n" then
			_bcW = _bcX + 1
			break
		end
	end
	local _bcY = _bcU:find("\n", _bcW, true) or (#_bcU + 1)
	local _bcZ = _bcU:sub(_bcW, _bcY - 1):gsub("^%s*%[%d+:%d+%.?%d*%]%s*", "")
	local _bda = _bo(_dT.time())
	local _bdb = _bda .. " " .. _bcZ
	_bcU = _bcU:sub(1, _bcW - 1) .. _bdb .. _bcU:sub(_bcY)
	_bcx.Text = _bcU
	_bcA = math.min(_bcW + #_bdb + 1, #_bcU + 1)
	local _bdc = _bcB()
	local _bdd = _dT.song()
	if _bdc and (not _bdd or _bdc.uid ~= _bdd.uid) then
		_bcy.Text = "Stamped " .. _bda .. ", but the song playing is not the one you are editing."
		_bcy.TextColor3 = _cJ.warn
	else
		_bcy.Text = "Stamped " .. _bda .. ". Cursor moved to the next line."
		_bcy.TextColor3 = _cJ.sub
	end
end

_XR(_bcr, {
	{ "⏱  Stamp", _bcT, width = 92 },
	{ "Save & parse", function()
		local _bde = _bcB()
		if not _bde then
			_bcy.Text = "Add a song in the Playlist tab first."
			_bcy.TextColor3 = _cJ.danger
			return
		end
		local _bdf = _dU.setLyrics(_bde, _bcx.Text)
		local _bdg, _bdh = _bcC(_bdf)
		_bcy.Text = _bdg
		_bcy.TextColor3 = _bdh
	end, width = 110, color = _cJ.accent },
	{ "Revert", function()
		_ea.loadEditor(true)
	end, width = 76 },
	{ "Clear box", function()
		_bcx.Text = ""
		_bcy.Text = "Box cleared. Press Save & parse to remove this song's lyrics."
		_bcy.TextColor3 = _cJ.sub
	end, width = 86 },
	{ "Demo", function()
		_bcx.Text = _dN
		_bcy.Text = "Demo lyrics loaded into the box. Press Save & parse to keep them."
		_bcy.TextColor3 = _cJ.sub
	end, width = 64 },
})
_XR(_bcr, {
	{ "♫  Find online", function()
		local _bdi = _bcB()
		if not _bdi then
			return
		end
		_bcy.Text = "Searching lrclib.net for " .. _bdi.title .. "…"
		_bcy.TextColor3 = _cJ.sub
		task.spawn(function()
			local _bdj = (_bdi.uid == _dR.currentUid and not _dT.preview) and _eB.TimeLength or nil
			if _ei.fetch(_bdi, _bdj) then
				_ea.loadEditor(true)
				_bcy.Text = "Found and saved. " .. _bcy.Text
			else
				_bcy.Text = "Nothing found. Check the title/artist (file name \"Artist - Title\") or type the lyrics yourself."
				_bcy.TextColor3 = _cJ.warn
			end
		end)
	end, width = 130 },
})
_bcy = _Tx(_bcr, "", _cJ.sub)
_em("playlist", function()
	local _bdk = _bcB()
	_bcu.Text = _bdk and _bdk.title or "No song"
end)
end


do

(function()
local _bdl = _Tg("Spotify", "Connect", "Link your Spotify once. Then the lyrics follow whatever you play in the Spotify app.")
local _bdm = _Tg("SpotifyMusic", "Spotify search", "Search Spotify, play or queue songs, and see what's up next.")
local _bdn = _J("setclipboard", "toclipboard", "set_clipboard")
local function _bdo(_bdp, _bdq)
	if _bdn and pcall(_bdn, _bdp) then
		_ej.setStatus(_bdq .. " copied. Paste it with Ctrl+V.", _cJ.good)
		_ea.toast(_bdq .. " copied")
	else
		_ej.setStatus("Copying isn't supported here. Click the box, select the text and press Ctrl+C.", _cJ.warn)
	end
end


local _bdr = _Tl(_bdl, 104)
local _bds = _NF("Frame", { BackgroundColor3 = _cJ.dim, Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(16, 19), Parent = _bdr })
_NP(_bds, 6)
local _bdt = _PP({ Text = "", FontFace = _cO, TextSize = 18, Size = UDim2.new(1, -200, 0, 24), Position = UDim2.fromOffset(38, 12), Parent = _bdr })
local _bdu = _PP({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, TextWrapped = true, Size = UDim2.new(1, -200, 0, 32), Position = UDim2.fromOffset(38, 36), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bdr })
local _bdv = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, TextWrapped = true, Size = UDim2.new(1, -32, 0, 28), Position = UDim2.fromOffset(16, 72), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bdr })
local _bdw = false
local _bdx = _PV({ Text = "", TextSize = 12, FontFace = _cO, Size = UDim2.fromOffset(150, 34), Position = UDim2.new(1, -166, 0, 14), Radius = 17, Parent = _bdr })
_Ud(_bdl, "Spotify lyrics mode", "spotifyMode", "Show lyrics for the song playing in Spotify. Picking one of your own songs turns it off.")
if not _ej.available then
	_Tx(_bdl, "Your executor has no request() function, so Spotify can't be reached from here.", _cJ.danger)
end


local _bdy = _Tq(_bdl, "Set up (about 2 minutes, once)")
local _bdz = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bdl })
_NF("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bdz })
local function _bdA(_bdB, _bdC, _bdD, _bdE)
	local _bdF = _NF("Frame", { BackgroundColor3 = _cJ.panel, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = _bdB, Parent = _bdz })
	_NP(_bdF, 14)
	_NS(_bdF, _cJ.stroke, 1, 0.75)
	_NX(_bdF, 12, 14, 12, 14)
	_NF("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bdF })
	local _bdG = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 1, Parent = _bdF })
	local _bdH = _NF("Frame", { BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(26, 26), Parent = _bdG })
	_NP(_bdH, 13)
	_PP({ Text = tostring(_bdB), FontFace = _cO, TextSize = 13, TextColor3 = _dJ, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bdH })
	_PP({ Text = _bdC, FontFace = _cO, TextSize = 14, Size = UDim2.new(1, -40, 1, 0), Position = UDim2.fromOffset(36, 0), Parent = _bdG })
	_PP({
		Text = _bdD, RichText = true, TextSize = 12, TextColor3 = _cJ.sub, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, Parent = _bdF,
	})
	if _bdE then
		return _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, _bdE), LayoutOrder = 3, Parent = _bdF })
	end
end
_bdA(1, "Use your Premium account", "Spotify only lets new apps work for accounts with <b>Spotify Premium</b>. Use the same Spotify account you play music on.")
local _bdI = _bdA(2, "Create a Spotify app", "Open the <b>Spotify developer dashboard</b> in your browser (link below), log in, and press <b>Create app</b>.", 32)
local _bdJ = "https://developer.spotify.com/dashboard"
local _bdK = _TB(_bdI, "", UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
_bdK.Text = _bdJ
_bdK.TextEditable = false
local _bdL = _PV({ Text = "Copy link", TextSize = 12, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.accent, Parent = _bdI }, function()
	_bdo(_bdJ, "Dashboard link")
end)
_PR(_bdL, _cJ.accent, _cJ.accentHi)
local _bdM = _bdA(3, "Fill in the form", "<b>App name</b> and <b>App description</b>: anything, e.g. Lyrics3D.\n<b>Redirect URIs</b>: paste the address below <b>exactly</b> and press <b>Add</b>.\nUnder <i>Which API/SDKs are you planning to use?</i> tick <b>Web API</b>. Accept the terms and press <b>Save</b>.", 32)
local _bdN = _TB(_bdM, "", UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
_bdN.Text = _ej.REDIRECT
_bdN.TextEditable = false
local _bdO = _PV({ Text = "Copy address", TextSize = 12, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.accent, Parent = _bdM }, function()
	_bdo(_ej.REDIRECT, "Redirect URI")
end)
_PR(_bdO, _cJ.accent, _cJ.accentHi)
local _bdP = _bdA(4, "Copy your two keys", "In your new app press <b>Settings</b>. Copy the <b>Client ID</b>, then press <b>View client secret</b> and copy that too. Paste them here (they're saved on this PC only).", 68)
local _bdQ = _TB(_bdP, "Client ID", UDim2.new(1, 0, 0, 30), UDim2.fromOffset(0, 1))
_bdQ.Text = _ej.creds.clientId
local _bdR = _TB(_bdP, _ej.creds.clientSecret ~= "" and "Client secret (saved, type to replace)" or "Client secret", UDim2.new(1, 0, 0, 30), UDim2.fromOffset(0, 37))
local function _bdS()
	local _bdT, _bdU = _bh(_bdQ.Text), _bh(_bdR.Text)
	if _bdT ~= "" then
		_ej.creds.clientId = _bdT
	end
	if _bdU ~= "" then
		_ej.creds.clientSecret = _bdU
		_bdR.Text = ""
		_bdR.PlaceholderText = "Client secret (saved, type to replace)"
	end
	_ej.saveCreds()
	if _ej.creds.clientId == "" or _ej.creds.clientSecret == "" then
		_ej.setStatus("Step 4: paste both the Client ID and the Client secret first.", _cJ.warn)
		return false
	end
	return true
end
local _bdV = _bdA(5, "Log in to Spotify", "Press <b>Copy login link</b>, paste it into your browser's address bar, and press <b>Agree</b>.", 32)
local _bdW = _TB(_bdV, "Your login link appears here", UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
_bdW.TextEditable = false
local _bdY = _PV({ Text = "Copy login link", TextSize = 12, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.accent, Parent = _bdV }, function()
	if not _bdS() then
		return
	end
	local _bdX = _ej.authUrl()
	_bdW.Text = _bdX
	_bdo(_bdX, "Login link")
end)
_PR(_bdY, _cJ.accent, _cJ.accentHi)
local _bdZ = _bdA(6, "Paste the address back", "Your browser ends on a page that <b>doesn't load</b>. That's normal. Copy the <b>whole address</b> from the address bar (it starts with <i>http://127.0.0.1:8888/callback?code=</i>), paste it here and press <b>Connect</b>.", 32)
local _bea = _TB(_bdZ, "http://127.0.0.1:8888/callback?code=…", UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
local _bed = _PV({ Text = "Connect", TextSize = 13, FontFace = _cO, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.good, TextColor3 = _bF(10, 30, 18), Parent = _bdZ }, function()
	if not _bdS() then
		return
	end
	if not _bh(_bea.Text):find("code=", 1, true) then
		_ej.setStatus("Step 6: paste the whole address from your browser. It has code= in it.", _cJ.warn)
		return
	end
	_ej.setStatus("Connecting…", _cJ.sub)
	task.spawn(function()
		local _beb, _bec = _ej.connect(_bea.Text)
		if _beb then
			_bea.Text = ""
			_ej.setStatus("Connected! Play something in the Spotify app and the lyrics appear.", _cJ.good)
			_ea.toast("Spotify connected")
			if _dO.spotifyMode then
				_ej.setActive(true)
			else
				_ex("spotifyMode", true)
			end
		else
			_ej.setStatus(_bec, _cJ.danger)
		end
	end)
end)
_PR(_bed, _cJ.good, _cJ.good:Lerp(_dJ, 0.2))

local _bee = _Tq(_bdl, "If something goes wrong")
local _bef = _Tx(_bdl, table.concat({
	"• \"User not registered\" / access refused: in the dashboard open your app, go to User Management and add your Spotify account's name and email.",
	"• \"INVALID_CLIENT: Invalid redirect URI\": the Redirect URI in step 3 must match exactly (no space or extra slash). Fix it in the app's Settings and press Save.",
	"• \"No active device\": start playing a song in the Spotify app (on this PC or your phone) first.",
	"• Like says Spotify refused: press Copy login link and log in once more. Liking needs one extra permission.",
	"• Wrong keys: paste them again in step 4 and redo steps 5 and 6.",
}, "\n"), _cJ.sub)
_Tx(_bdl, "Your Client secret and Spotify login are saved in workspace/" .. _ej.FILE .. ". Don't share that file or show the secret in screenshots.", _cJ.warn)

local _beg = nil
local function _beh()
	local _bei = _ej.connected()
	_bdv.Text = _ej.status or ""
	_bdv.TextColor3 = _ej.statusColor or _cJ.sub
	_bds.BackgroundColor3 = _bei and _cJ.good or _cJ.warn
	_bdt.Text = _bei and ("Connected" .. (_beg and (" as " .. _beg) or "")) or "Not connected yet"
	_bdu.Text = _bei and (_ej.active and "Lyrics follow your Spotify. Play something in the Spotify app." or "Turn on Spotify lyrics mode below to use it.")
		or "Follow the 6 steps below once. After that, lyrics show for whatever you play in Spotify."
	_bdx.Text = _bei and (_bdw and "Hide setup steps" or "Setup steps") or "Start at step 1 ↓"
	_PR(_bdx, _bei and _cJ.panel2 or _cJ.accent, _bei and _cJ.panel3 or _cJ.accentHi)
	_bdx.TextColor3 = _bei and _cJ.text or _dJ
	local _bej = not _bei or _bdw
	_bdz.Visible, _bdy.Parent.Visible = _bej, _bej
	_bee.Parent.Visible, _bef.Visible = _bej, _bej
	if _bei and not _beg then
		_beg = false
		task.spawn(function()
			local _bek, _bel = _ej.api("GET", "/me")
			local _bem, _ben = pcall(_j.JSONDecode, _j, _bek == 200 and _bel or "")
			if _bem and type(_ben) == "table" and type(_ben.display_name) == "string" then
				_beg = _ben.display_name:sub(1, 40)
				_beh()
			end
		end)
	elseif not _bei then
		_beg = nil
	end
end
_bdx.MouseButton1Click:Connect(function()
	if _ej.connected() then
		_bdw = not _bdw
		_beh()
	else
		_bdl.CanvasPosition = Vector2.new(0, math.max(0, _bdz.AbsolutePosition.Y - _bdl.AbsolutePosition.Y + _bdl.CanvasPosition.Y - 40))
	end
end)
_em("spotify", _beh)
_beh()
_XR(_bdl, {
	{ "Disconnect", function()
		_ej.disconnect()
		_beh()
	end, width = 110 },
})


do
do
	local _beo = _Tl(_bdm, 44)
		_beo.Visible = false 
	local _bep = _PP({ Text = "", FontFace = _cN, TextSize = 12, Size = UDim2.new(1, -150, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _beo })
	local _beq
	local _ber, _bes = nil, nil
	local function _bet()
		_ek.likedNow = _bes == true
		_beq.Text = _bes and "♥  Liked" or "♡  Like"
		_PR(_beq, _bes and _cJ.accent or _cJ.panel2, _bes and _cJ.accentHi or nil)
	end
	function _ek.toggleLike()
		local _beu = _ej.active and _ej.song
		if not _beu or not _beu.trackId then
			_ea.toast("Turn on Spotify lyrics mode to like songs.")
			return
		end
		local _bev = not _bes
		task.spawn(function()
			local _bew, _bex = _ej.setLiked(_beu.trackId, _bev)
			if _bew then
				_bes = _bev
				_bet()
				_ea.toast(_bev and ("♥ Liked " .. _beu.title) or ("Removed " .. _beu.title .. " from Liked Songs"))
			else
				_ea.toast(tostring(_bex))
			end
		end)
	end
	_beq = _PV({ Text = "", TextSize = 12, Size = UDim2.fromOffset(120, 28), Position = UDim2.new(1, -130, 0.5, -14), Parent = _beo }, _ek.toggleLike)
	local function _bey()
		local _bez = _ej.active and _ej.song
		_bep.Text = _bez and (_bez.title .. "  ·  " .. _bez.artist) or "Spotify mode is off."
		if not _bez or _bez.trackId == _ber then
			_bet()
			return
		end
		_ber, _bes = _bez.trackId, nil
		_bet()
		task.spawn(function()
			local _beA = _ej.isLiked(_bez.trackId)
			if _ber == _bez.trackId then
				_bes = _beA == true
				_bet()
			end
		end)
	end
	_em("song", _bey)
	_em("spotify", _bey)
	_bey()
end

	_Tq(_bdm, "Search Spotify")
	local _beB = _Tl(_bdm, 44)
	local _beC = _TB(_beB, "Song or artist…", UDim2.new(1, -110, 0, 28), UDim2.fromOffset(8, 8))
	local _beD = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bdm })
	_NF("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _beD })
	local function _beE(_beF)
		for _beG, _beH in _beF:GetChildren() do
			if _beH:IsA("GuiObject") then
				_beH:Destroy()
			end
		end
	end
	local function _beI(_beJ, _beK, _beL, _beM)
		local _beN = _Tl(_beJ, 40)
		_beN.LayoutOrder = _beL
		local _beO = _NF("ImageLabel", { BackgroundColor3 = _cJ.panel2, Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(6, 5), ScaleType = Enum.ScaleType.Crop, Image = "", Parent = _beN })
		_NP(_beO, 5)
		_PP({ Text = _beK.title, FontFace = _cN, TextSize = 12, Size = UDim2.new(1, _beM and -186 or -56, 0, 16), Position = UDim2.fromOffset(44, 4), Parent = _beN })
		_PP({ Text = _beK.artist .. "  ·  " .. _bm(_beK.durationS), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, _beM and -186 or -56, 0, 14), Position = UDim2.fromOffset(44, 21), Parent = _beN })
		if _beM then
			local _beR = _PV({ Text = "▶ Play", TextSize = 11, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(64, 26), Position = UDim2.new(1, -136, 0.5, -13), Parent = _beN }, function()
				task.spawn(function()
					local _beP, _beQ = _ej.playUri(_beK.uri)
					_ea.toast(_beP and ("Playing " .. _beK.title) or tostring(_beQ))
				end)
			end)
			_PR(_beR, _cJ.accent, _cJ.accentHi)
			_PV({ Text = "+ Queue", TextSize = 11, Size = UDim2.fromOffset(64, 26), Position = UDim2.new(1, -68, 0.5, -13), Parent = _beN }, function()
				task.spawn(function()
					local _beS, _beT = _ej.queueUri(_beK.uri)
					_ea.toast(_beS and ("Queued " .. _beK.title) or tostring(_beT))
				end)
			end)
		end
		
		if _beK.artUrl and _beK.id and _O.localAudio then
			task.spawn(function()
				local _beU = _ej.CACHE_DIR .. "/s_" .. _ej.safeName(_beK.id):sub(1, 20) .. ".jpg"
				if not _fe(_beU) then
					local _beV, _beW = _ej.http("GET", _beK.artUrl)
					if _beV ~= 200 or type(_beW) ~= "string" or #_beW < 100 then
						return
					end
					_ej.ensureDir(_ej.CACHE_DIR)
					if not pcall(_O.write, _beU, _beW) then
						return
					end
				end
				local _beX, _beY = pcall(_eh.asset, _beU)
				if _beX and _beY and _beO.Parent then
					_beO.Image = _beY
				end
			end)
		end
		return _beN
	end
	local _beZ = false
	local function _bfa()
		if _beZ then
			return
		end
		if not _ej.active then
			_ea.toast("Turn on Spotify lyrics mode first.")
			return
		end
		_beZ = true
		_beE(_beD)
		_Tx(_beD, "Searching…", _cJ.dim)
		task.spawn(function()
			local _bfb, _bfc = _ej.search(_beC.Text)
			_beZ = false
			_beE(_beD)
			if not _bfb then
				_Tx(_beD, tostring(_bfc), _cJ.warn)
				return
			end
			if #_bfb == 0 then
				_Tx(_beD, "Nothing found.", _cJ.dim)
			end
			for _bfd, _bfe in _bfb do
				_beI(_beD, _bfe, _bfd, true)
			end
		end)
	end
	local _bff = _PV({ Text = "Search", TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(92, 28), Position = UDim2.new(1, -100, 0, 8), Parent = _beB }, _bfa)
	_PR(_bff, _cJ.accent, _cJ.accentHi)
	_beC.FocusLost:Connect(function(_bfg)
		if _bfg then
			_bfa()
		end
	end)

	_Tq(_bdm, "Up next")
	local _bfh = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bdm })
	_NF("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bfh })
	local function _bfi()
		_beE(_bfh)
		local _bfj = _ej.active and _ej.queue or {}
		if #_bfj == 0 then
			_Tx(_bfh, _ej.active and "Nothing queued (or Spotify hasn't said yet)." or "Turn on Spotify lyrics mode to see your queue.", _cJ.dim)
			return
		end
		for _bfk = 1, math.min(5, #_bfj) do
			if type(_bfj[_bfk]) == "table" then
				_beI(_bfh, _ej.trackInfo(_bfj[_bfk]), _bfk, false)
			end
		end
	end
	_em("spotifyQueue", _bfi)
	_bfi()
	_XR(_bdm, {
		{ "Refresh queue", function()
			task.spawn(pcall, _ej.prefetchNext)
		end, width = 130 },
	})
	_Tx(_bdm, "Like says Spotify refused? Go to Connect, press Copy login link and log in once more.", _cJ.dim)
end
end)()

end


do
local _bfl = _Tg("Settings", "Settings", "Menu, sounds, placement in the world and animation.")
_Tq(_bfl, "Menu")
_Ud(_bfl, "Auto-load in every game", "autoLoad", "Starts Lyrics3D by itself when you join any game (from the copy in your executor's autoexec folder). Off: only when you run it.")

_Ud(_bfl, "Fewer effects when the game lags", "autoQuality", "When the frame rate drops, particles, 3D layers and echoes are cut back until it recovers. Your settings don't change.")
_XR(_bfl, {
	{ "Show the tour again", function()
		if _ea.startTour then
			_ea.startTour()
		end
	end, width = 170 },
})
_Ud(_bfl, "Menu sounds", "uiSounds", "Soft clicks when you hover, click, switch and open or close the menu.")
_Up(_bfl, "Sound volume", "uiVolume", 0, 1, 0.05, _XY)
_Up(_bfl, "Menu size", "uiScaleMul", 0.7, 1.3, 0.05, _XY)
_TO("uiScaleMul", function()
	_QY.Scale = _QZ()
end)
_Ud(_bfl, "Blur behind menu", "menuBlur", "Softly blurs the world while this menu is open.")
_XR(_bfl, {
	{ "Center the menu", function()
		_dO.uiX, _dO.uiY = 0, 0
		_ea.restoreWindow()
		_eb.schedule()
	end, width = 150 },
})
_Tq(_bfl, "Online presence")
_Ud(_bfl, "Appear online to the owner", "shareOnline", "Lets the script's owner see your Roblox name and which game and server you're in, and join you. It's sent to a private relay only people who have this script share. Off: you're hidden.")
_Tq(_bfl, "About")
do
	local _bfm = _Tl(_bfl, 64)
	local _bfn = _NF("Frame", { Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = _dJ, Parent = _bfm })
	_NP(_bfn, 11)
	_NF("UIGradient", { Rotation = 45, Color = ColorSequence.new(_cJ.accentHi, _bF(90, 60, 200)), Parent = _bfn })
	_Qg.put(_PP({ Text = "♪", FontFace = _cO, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bfn }), "music", 20, _dJ)
	_PP({ Text = "Lyrics3D v3", FontFace = _cO, TextSize = 15, Size = UDim2.new(1, -80, 0, 18), Position = UDim2.fromOffset(64, 13), Parent = _bfm })
	_PP({ Text = "Made by KadenJPN", TextSize = 12, TextColor3 = _cJ.accentHi, Size = UDim2.new(1, -80, 0, 16), Position = UDim2.fromOffset(64, 33), Parent = _bfm })
end
_Tq(_bfl, "Placement")
_Ud(_bfl, "Keep lyrics out of walls", "avoidWalls", "When a wall or object is between you and the words, they slide in front of it (and shrink to match) so you can always read them.")
_Ud(_bfl, "Keep lyrics above the ground", "aboveGround", "Words never go lower than the bottom of your feet, so they don't sink into the floor you stand on.")
_XR(_bfl, {
	{ "Pin lyrics here", function()
		_dX.pinHere()
		_ex("display", "Fixed World")
	end, width = 140 },
})
_Up(_bfl, "Distance", "distance", 8, 90, 1, _Ya)
_Up(_bfl, "Height", "height", -4, 30, 0.5, _Ya)
_Up(_bfl, "Sky altitude", "skyAltitude", 15, 200, 5, _Ya)
_Up(_bfl, "Surround copies", "surroundCount", 2, 6, 1, function(_bfo)
	return tostring(math.floor(_bfo))
end)
_Up(_bfl, "Trail length (lines)", "trailLength", 1, 6, 1, function(_bfp)
	return tostring(math.floor(_bfp))
end)
_Up(_bfl, "Previous line lingers", "linger", 0.3, 8, 0.1, function(_bfq)
	return string.format("%.1fs", _bfq)
end)
_Up(_bfl, "Max visibility distance", "maxDistance", 50, 2000, 10, _Ya)
_Tq(_bfl, "Animation")
_Up(_bfl, "Animation speed", "animSpeed", 0.25, 3, 0.05, function(_bfr)
	return string.format("×%.2f", _bfr)
end)
_Up(_bfl, "Pop-in size", "popScale", 0, 2, 0.05, _XY)
_XR(_bfl, {
	{ "Reset all settings", function()
		for _bfs, _bft in _dH do
			
			
			if _bfs ~= "volume" and _bfs ~= "lastSong" and _bfs ~= "spotifyMode" and _bfs ~= "songOffsets" and _bfs ~= "songRates"
				and _bfs ~= "setups" and _bfs ~= "playCounts" and _bfs ~= "keys" and _bfs ~= "vibeSetups" and _bfs ~= "tourDone" then
				_ex(_bfs, if type(_bft) == "table" then table.clone(_bft) else _bft)
			end
		end
		
		_ea.restoreWindow()
		_QY.Scale = _QZ()
		if _ea.applyTheme then
			_ea.applyTheme()
		end
		_eb.schedule()
		_ea.toast("All settings reset, menu included")
	end, width = 150 },
})
end


do
local _bfu = _Tg("Effects", "Effects", "Album art in the sky, music-reactive lyrics and party effects.")
_Tq(_bfu, "One-click presets")
do
	local _bfv = {
		{ "Off", { musicReactive = false, chorusBoost = false, songIntro = false, chorusFireworks = false, wordBurst = false, cameraShake = false, visualizer = false, groundGlow = false, aura = false, shockwave = false, skyBeams = false, songConfetti = false } },
		{ "Subtle", { musicReactive = true, chorusBoost = true, songIntro = true, chorusFireworks = false, wordBurst = false, cameraShake = false, visualizer = false, groundGlow = true, aura = false, shockwave = false, skyBeams = false, songConfetti = false, fxIntensity = 0.7 } },
		{ "Concert", { musicReactive = true, chorusBoost = true, songIntro = true, chorusFireworks = true, wordBurst = true, cameraShake = false, visualizer = true, vizStyle = "Spectrum", groundGlow = true, aura = false, shockwave = true, skyBeams = true, songConfetti = true, fxIntensity = 1 } },
		{ "Party", { musicReactive = true, chorusBoost = true, songIntro = true, chorusFireworks = true, wordBurst = true, cameraShake = true, visualizer = true, vizStyle = "Pulse", groundGlow = true, aura = true, shockwave = true, skyBeams = true, songConfetti = true, fxIntensity = 1.4 } },
	}
	local _bfw = _NF("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bfu })
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bfw })
	for _bfx, _bfy in _bfv do
		local _bfB = _PV({ Text = _bfy[1], TextSize = 13, FontFace = _cO, Size = UDim2.new(0.25, -5, 1, 0), LayoutOrder = _bfx, Radius = 10, BackgroundColor3 = _bfx == 4 and _cJ.accent or _cJ.panel2, Parent = _bfw }, function()
			for _bfz, _bfA in _bfy[2] do
				_ex(_bfz, _bfA)
			end
			_ea.toast("Effects: " .. _bfy[1])
		end)
		if _bfx == 4 then
			_PR(_bfB, _cJ.accent, _cJ.accentHi)
		end
	end
	_Up(_bfu, "Effect strength", "fxIntensity", 0.3, 2, 0.05, _XY)
end
_Tq(_bfu, "Album art")
_Ud(_bfu, "Album art in the sky", "skyArt", "In Sky and Skybox, the cover hangs huge behind the lyrics and tints the sky.")
_Ud(_bfu, "Lyrics take the cover's colours", "coverColors", "Each song's lyrics are coloured from its album cover.")
_XR(_bfu, {
	{ "Switch to Skybox", function()
		_ex("display", "Skybox")
	end, width = 150, color = _cJ.accent },
	{ "Switch to Sky", function()
		_ex("display", "Sky")
	end, width = 130 },
})
_Tq(_bfu, "With the music")
_Ud(_bfu, "Move with the music", "musicReactive", "Words bounce and glow on the beat, and shake on drops. With Spotify the beat follows the sung words.")
_Ud(_bfu, "Bigger chorus", "chorusBoost", "Lines that come back (the chorus) are bigger and glow brighter.")
_Ud(_bfu, "Chorus spotlights", "skyBeams", "Spotlights sweep across the sky while the chorus is on.")
_Ud(_bfu, "Chorus fireworks", "chorusFireworks", "Fireworks in the sky the first time the chorus hits.")
_Ud(_bfu, "Song intro", "songIntro", "The title and artist sweep across the sky when the song changes.")
_Ud(_bfu, "Confetti on a new song", "songConfetti", "A burst of confetti in front of you when the song changes.")
_Ud(_bfu, "Word sparks", "wordBurst", "When a line ends, its words burst into sparks.")
_Ud(_bfu, "Drop shockwave", "shockwave", "A ring of light rushes out across the ground on drops.")
_Ud(_bfu, "Camera bump on drops", "cameraShake", "A small shake of your own camera on drops.")
_Tq(_bfu, "Around you")
_Ud(_bfu, "Visualizer", "visualizer", "Bars, lights or rings that move with the music.")
_Vk(_bfu, "Visualizer style", "vizStyle", { "Ring", "Spectrum", "Orbit", "Pulse" }, {
	Ring = "Bars in a circle on the ground around you.",
	Spectrum = "A row of bars in the sky under the lyrics.",
	Orbit = "Glowing lights circling you.",
	Pulse = "Rings of light pulse out from you on every beat.",
})
_Ud(_bfu, "Ground glow", "groundGlow", "A glow in the lyric colour on the ground beneath you.")
_Ud(_bfu, "Aura", "aura", "Sparkles rise around your character in the song's colours.")
_Tq(_bfu, "Lyrics text")
_Ud(_bfu, "Smaller ad-libs", "adlibStyle", "Words in brackets, like (yeah), are smaller and fainter.")
_Ud(_bfu, "Duet colours", "duetColors", "When the lyrics name who sings (\"Name: …\"), each singer gets a colour.")
_Ud(_bfu, "Latin letters", "romanize", "Russian, Ukrainian, Korean and Japanese kana lyrics are shown in Latin letters.")
_Ud(_bfu, "Clean mode", "cleanMode", "Swear words are shown as f*** (still red). Off: shown in full.")_Tx(_bfu, "Everything here happens only on your screen. Other players don't see it.")
end


do
local _bfC = _Tg("Library", "Library", "All lyrics, saved setups, hotkeys, sleep timer and your stats.")


do
_Tq(_bfC, "All lyrics (click a line to jump to it)")
local _bfD = _Tl(_bfC, 250)
local _bfE = _NF("ScrollingFrame", {
	Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y, Parent = _bfD,
})
_NF("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bfE })
local _bfF, _bfG, _bfH = {}, nil, nil
local function _bfI(_bfJ)
	local _bfK = {}
	for _bfL, _bfM in _bfJ.words do
		table.insert(_bfK, _cc.show(_bfM.text, _bJ.isBad(_bfM.text)))
	end
	return table.concat(_bfK, " ")
end
local function _bfN()
	for _bfO, _bfP in _bfF do
		_bfP.b:Destroy()
	end
	table.clear(_bfF)
	_bfH = nil
	local _bfQ = _dT.song()
	local _bfR = _bfQ and _bfQ.parsed and _bfQ.parsed.lines or {}
	_bfG = _bfQ and _bfQ.parsed
	if #_bfR == 0 then
		local _bfS = _PP({ Text = "  No lyrics for this song yet.", TextColor3 = _cJ.dim, TextSize = 12, Size = UDim2.new(1, -6, 0, 24), Parent = _bfE })
		_bfF[1] = { b = _bfS }
		return
	end
	for _bfT, _bfU in _bfR do
		local _bfV = _PV({ Text = "", Size = UDim2.new(1, -6, 0, 22), BackgroundColor3 = _cJ.panel, LayoutOrder = _bfT, Radius = 5, Parent = _bfE }, function()
			_dT.seek(math.max(0, _bfU.s - 0.1))
		end)
		_PP({ Text = _bm(_bfU.s), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(40, 22), Position = UDim2.fromOffset(6, 0), Parent = _bfV })
		local _bfW = _PP({
			Text = _bfI(_bfU), TextSize = 12, TextColor3 = _bfU.chorus and _cJ.text or _cJ.sub, FontFace = _bfU.chorus and _cN or _cM,
			Size = UDim2.new(1, -52, 1, 0), Position = UDim2.fromOffset(46, 0), Parent = _bfV,
		})
		_bfF[_bfT] = { b = _bfV, t = _bfW, chorus = _bfU.chorus }
	end
end
local function _bfX()
	local _bfY = _dW.index
	if _bfY == _bfH then
		return
	end
	local _bfZ = _bfH and _bfF[_bfH]
	if _bfZ and _bfZ.t then
		_bfZ.t.TextColor3 = _bfZ.chorus and _cJ.text or _cJ.sub
		_PR(_bfZ.b, _cJ.panel)
	end
	_bfH = _bfY
	local _bga = _bfY and _bfF[_bfY]
	if _bga and _bga.t then
		_bga.t.TextColor3 = _cJ.accentHi
		_PR(_bga.b, _cJ.accentDim)
		
		local _bgb = _bga.b.AbsolutePosition.Y - _bfE.AbsolutePosition.Y + _bfE.CanvasPosition.Y
		_bfE.CanvasPosition = Vector2.new(0, math.max(0, _bgb - 90))
	end
end
table.insert(_TR, function(_bgc)
	if _bgc == "romanize" or _bgc == "cleanMode" then
		_bfG = false
	end
end)
task.spawn(function()
	while _x.alive do
		if _QX.Visible and _bfC.Visible then
			local _bgd = _dT.song()
			local _bge = _bgd and _bgd.parsed
			if _bge ~= _bfG then
				_bfN()
			end
			_bfX()
		end
		task.wait(0.25)
	end
end)

end

do
_Tq(_bfC, "Saved setups (Alt + 1…9 switches)")
local _bgf = {
	volume = true, lastSong = true, spotifyMode = true, songOffsets = true, songRates = true, setups = true, playCounts = true, keys = true, sleepTimer = true,
	
	friendsView = true, autoLoad = true, vibeSwitch = true, vibeSetups = true, tourDone = true, menuTheme = true, albumMenu = true,
	uiX = true, uiY = true, fxCalmV1 = true, albumMenuV2 = true, reactV2 = true, menuAccentOn = true, menuAccent = true, menuSeeThrough = true, shareOnline = true,
}
local function _bgg()
	local _bgh = {}
	for _bgi in _dH do
		local _bgj = _dO[_bgi]
		if not _bgf[_bgi] then
			if typeof(_bgj) == "Color3" then
				_bgh[_bgi] = { c = { math.floor(_bgj.R * 255 + 0.5), math.floor(_bgj.G * 255 + 0.5), math.floor(_bgj.B * 255 + 0.5) } }
			elseif type(_bgj) ~= "table" then
				_bgh[_bgi] = _bgj
			end
		end
	end
	return _bgh
end


function _ek.applyValues(_bgk, _bgl)
	if type(_bgk) ~= "table" then
		return
	end
	for _bgm, _bgn in _bgk do
		local _bgo = type(_bgm) == "string" and _dH[_bgm]
		if _bgo ~= nil and not _bgf[_bgm] then
			if typeof(_bgo) == "Color3" then
				if type(_bgn) == "table" and type(_bgn.c) == "table" then
					_ex(_bgm, Color3.fromRGB(math.clamp(tonumber(_bgn.c[1]) or 255, 0, 255), math.clamp(tonumber(_bgn.c[2]) or 255, 0, 255), math.clamp(tonumber(_bgn.c[3]) or 255, 0, 255)))
				end
			elseif type(_bgo) == "number" and type(_bgn) == "number" then
				if _bgn == _bgn and math.abs(_bgn) < 1e6 then
					_ex(_bgm, _bgn)
				end
			elseif type(_bgo) == "string" and type(_bgn) == "string" then
				_ex(_bgm, _bgn:sub(1, 80))
			elseif type(_bgn) == type(_bgo) and type(_bgo) ~= "table" then
				_ex(_bgm, _bgn)
			end
		end
	end
	if _bgl then
		for _bgp, _bgq in _dH do
			if _bgk[_bgp] == nil and not _bgf[_bgp] and type(_bgq) ~= "table" and _dO[_bgp] ~= _bgq then
				_ex(_bgp, _bgq)
			end
		end
	end
end
function _ek.applySetup(_bgr)
	local _bgs = _dO.setups[_bgr]
	if type(_bgs) ~= "table" or type(_bgs.values) ~= "table" then
		return
	end
	_ek.applyValues(_bgs.values)
	_ea.toast("Setup: " .. tostring(_bgs.name))
end
local _bgt = _Tl(_bfC, 44)
local _bgu = _TB(_bgt, "Name for this setup (e.g. Party, Chill)", UDim2.new(1, -138, 0, 28), UDim2.fromOffset(8, 8))
local _bgv = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bfC })
_NF("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bgv })
local function _bgw()
	for _bgx, _bgy in _bgv:GetChildren() do
		if _bgy:IsA("GuiObject") then
			_bgy:Destroy()
		end
	end
	if #_dO.setups == 0 then
		_Tx(_bgv, "No setups yet. Set the lyrics up the way you like (display, look, sky, effects), name it and press Save.")
		return
	end
	for _bgz, _bgA in _dO.setups do
		local _bgB = _Tl(_bgv, 36)
		_bgB.LayoutOrder = _bgz
		_PP({ Text = (_bgz <= 9 and ("Alt+" .. _bgz .. "   ") or "") .. tostring(_bgA.name), FontFace = _cN, Size = UDim2.new(1, -170, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _bgB })
		local _bgC = _PV({ Text = "Use", TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(64, 26), Position = UDim2.new(1, -150, 0.5, -13), Parent = _bgB }, function()
			_ek.applySetup(_bgz)
		end)
		_PR(_bgC, _cJ.accent, _cJ.accentHi)
		_PV({ Text = "Update", TextSize = 12, Size = UDim2.fromOffset(46, 26), Position = UDim2.new(1, -82, 0.5, -13), Parent = _bgB }, function()
			_bgA.values = _bgg()
			_eb.schedule()
			_ea.toast("Saved over " .. tostring(_bgA.name))
		end)
		_Qg.cross(_PV({ Text = "", Size = UDim2.fromOffset(26, 26), Position = UDim2.new(1, -32, 0.5, -13), Hover = _cJ.danger, Parent = _bgB }, function()
			table.remove(_dO.setups, _bgz)
			_eb.schedule()
			_bgw()
		end), 10)
	end
end
local _bgE = _PV({ Text = "Save setup", TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(118, 28), Position = UDim2.new(1, -126, 0, 8), Parent = _bgt }, function()
	local _bgD = _bh(_bgu.Text)
	if _bgD == "" then
		_bgD = "Setup " .. (#_dO.setups + 1)
	end
	table.insert(_dO.setups, { name = _bgD:sub(1, 40), values = _bgg() })
	_bgu.Text = ""
	_eb.schedule()
	_bgw()
	_ea.toast("Saved setup: " .. _bgD)
end)
_PR(_bgE, _cJ.accent, _cJ.accentHi)
_bgw()


_Tq(_bfC, "Setup per song vibe")
_Ud(_bfC, "Switch setup with the song's vibe", "vibeSwitch", "When a song starts, its vibe (Pop, Rap, R&B or Ballad, as Auto works it out) picks the setup you saved for it below.")
local _bgF = {}
for _bgG, _bgH in { "Pop", "Rap", "R&B", "Ballad" } do
	local _bgI = _Tl(_bfC, 38)
	local _bgJ = _PP({ Text = "", FontFace = _cN, Size = UDim2.new(1, -190, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _bgI })
	local _bgK = _PV({ Text = "Save current", TextSize = 12, Size = UDim2.fromOffset(100, 26), Position = UDim2.new(1, -176, 0.5, -13), Parent = _bgI }, function()
		_dO.vibeSetups[_bgH] = _bgg()
		_eb.schedule()
		_bgF[_bgH]()
		_ea.toast("Saved your " .. _bgH .. " setup")
	end)
	_PR(_bgK, _cJ.accent, _cJ.accentHi)
	_PV({ Text = "Clear", TextSize = 12, Size = UDim2.fromOffset(62, 26), Position = UDim2.new(1, -70, 0.5, -13), Parent = _bgI }, function()
		_dO.vibeSetups[_bgH] = nil
		_eb.schedule()
		_bgF[_bgH]()
	end)
	_bgF[_bgH] = function()
		_bgJ.Text = _bgH .. "   ·   " .. (_dO.vibeSetups[_bgH] and "saved" or "not set (keeps what you have)")
		_bgJ.TextColor3 = _dO.vibeSetups[_bgH] and _cJ.text or _cJ.dim
	end
	_bgF[_bgH]()
end
task.spawn(function()
	local _bgL, _bgM = nil, nil
	while _x.alive do
		task.wait(1)
		local _bgN = _dT.song()
		if not _dO.vibeSwitch or not _bgN or #_bgN.parsed.lines == 0 then
			_bgL, _bgM = nil, nil
			continue
		end
		local _bgO = _dY.vibe(_bgN)
		
		if _bgN ~= _bgL or _bgO ~= _bgM then
			_bgL, _bgM = _bgN, _bgO
			local _bgP = _dO.vibeSetups[_bgO]
			if type(_bgP) == "table" then
				_ek.applyValues(_bgP)
				_ea.toast(_bgO .. " song: your " .. _bgO .. " setup")
			end
		end
	end
end)


_Tq(_bfC, "Share your setup")
do
	local _bgQ = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
	local function _bgR(_bgS)
		local _bgT = {}
		for _bgU = 1, #_bgS, 3 do
			local _bgV, _bgW, _bgX = _bgS:byte(_bgU, _bgU + 2)
			local _bgY = _bgV * 65536 + (_bgW or 0) * 256 + (_bgX or 0)
			local _bgZ = 2 + (_bgW and 1 or 0) + (_bgX and 1 or 0)
			for _bha = 1, _bgZ do
				local _bhb = bit32.extract(_bgY, 24 - _bha * 6, 6)
				table.insert(_bgT, _bgQ:sub(_bhb + 1, _bhb + 1))
			end
		end
		return table.concat(_bgT)
	end
	local function _bhc(_bhd)
		local _bhe, _bhf, _bhg = {}, 0, 0
		for _bhh = 1, #_bhd do
			local _bhi = _bgQ:find(_bhd:sub(_bhh, _bhh), 1, true)
			if not _bhi then
				return nil
			end
			_bhg = _bhg * 64 + (_bhi - 1)
			_bhf += 6
			if _bhf >= 8 then
				_bhf -= 8
				table.insert(_bhe, string.char(bit32.extract(_bhg, _bhf, 8)))
				_bhg = _bhg % (2 ^ _bhf)
			end
		end
		return table.concat(_bhe)
	end
	
	local function _bhj()
		local _bhk = {}
		for _bhl, _bhm in _bgg() do
			local _bhn = _dH[_bhl]
			if typeof(_bhn) == "Color3" then
				local _bho = _bhm.c
				if math.floor(_bhn.R * 255 + 0.5) ~= _bho[1] or math.floor(_bhn.G * 255 + 0.5) ~= _bho[2] or math.floor(_bhn.B * 255 + 0.5) ~= _bho[3] then
					_bhk[_bhl] = _bhm
				end
			elseif _bhm ~= _bhn then
				_bhk[_bhl] = _bhm
			end
		end
		return "L3D1." .. _bgR(_j:JSONEncode(_bhk))
	end
	local _bhp = _Tl(_bfC, 82)
	local _bhq = _TB(_bhp, "Paste a friend's code here", UDim2.new(1, -96, 0, 30), UDim2.fromOffset(10, 8))
	_bhq.ClearTextOnFocus = false
	local _bhw = _PV({ Text = "Use code", TextSize = 12, Size = UDim2.fromOffset(76, 30), Position = UDim2.new(1, -84, 0, 8), Parent = _bhp }, function()
		local _bhr = _bh(_bhq.Text):gsub("%s", "")
		local _bhs = _bhr:match("^L3D1%.([%w%-_]+)$")
		local _bht = _bhs and #_bhs < 20000 and _bhc(_bhs)
		local _bhu, _bhv = pcall(_j.JSONDecode, _j, _bht or "")
		if not _bhu or type(_bhv) ~= "table" then
			_ea.toast("That isn't a Lyrics3D code (they start with L3D1.)")
			return
		end
		_ek.applyValues(_bhv, true)
		_ea.toast("Setup copied from the code")
	end)
	_PR(_bhw, _cJ.accent, _cJ.accentHi)
	local _bhB = _PV({ Text = "Copy my code", TextSize = 12, Size = UDim2.fromOffset(120, 28), Position = UDim2.fromOffset(10, 46), Parent = _bhp }, function()
		local _bhx = _bhj()
		local _bhA = (function()
			local _bhy, _bhz = pcall(function()
				return getfenv(0).setclipboard or getfenv(0).toclipboard
			end)
			return _bhy and type(_bhz) == "function" and _bhz or nil
		end)()
		if _bhA and pcall(_bhA, _bhx) then
			_ea.toast("Your code is copied. Paste it to a friend.")
		else
			_bhq.Text = _bhx
			_ea.toast("Your code is in the box: select it and copy.")
		end
	end)
	_PP({ Text = "Your display, look, fonts, colours, sky and effects. Sharing settings and your songs are never in it.", TextSize = 10, TextColor3 = _cJ.dim, TextWrapped = true, Size = UDim2.new(1, -150, 0, 30), Position = UDim2.fromOffset(140, 45), Parent = _bhp })
	_ek.shareCode = _bhj
	_ek.b64dec = _bhc
end

end

do
_Tq(_bfC, "Hotkeys (click one, then press a key; Esc clears it)")
_ek.ACTIONS = {
	{ id = "menu", name = "Open / close this menu", default = "RightControl" },
	{ id = "play", name = "Play / pause", default = "BackSlash" },
	{ id = "fwd", name = "Forward 5 seconds", default = "RightBracket" },
	{ id = "back", name = "Back 5 seconds", default = "LeftBracket" },
	{ id = "next", name = "Next song", default = "PageDown" },
	{ id = "prev", name = "Previous song", default = "PageUp" },
	{ id = "sooner", name = "Lyrics sooner (this song)", default = "Equals" },
	{ id = "later", name = "Lyrics later (this song)", default = "Minus" },
	{ id = "tap", name = "Tap: a line starts now", default = "Quote" },
	{ id = "lyrics", name = "Lyrics on / off", default = "None" },
	{ id = "display", name = "Next display mode", default = "None" },
	{ id = "like", name = "Like the song (Spotify)", default = "None" },
	{ id = "mini", name = "Show / hide mini player", default = "None" },
	{ id = "react1", name = "React ❤️ (Friends' view)", default = "Comma" },
	{ id = "react2", name = "React 🔥 (Friends' view)", default = "Period" },
	{ id = "wizard", name = "Sync wizard", default = "None" },
}
function _ek.keyFor(_bhC)
	local _bhD = _dO.keys[_bhC]
	if _bhD == nil then
		for _bhE, _bhF in _ek.ACTIONS do
			if _bhF.id == _bhC then
				return _bhF.default
			end
		end
	end
	return _bhD
end
_ek.capturing = nil
local _bhG = {}
local function _bhH(_bhI)
	local _bhJ = _ek.keyFor(_bhI)
	return (_bhJ == nil or _bhJ == "None") and "—" or _bhJ
end
local function _bhK()
	for _bhL, _bhM in _bhG do
		_bhM.Text = _ek.capturing == _bhL and "Press a key…" or _bhH(_bhL)
		_PR(_bhM, _ek.capturing == _bhL and _cJ.accent or _cJ.panel2)
	end
end
_ek.refreshKeys = _bhK
local _bhN = _TI(_bfC, 2, 34)
for _bhO, _bhP in _ek.ACTIONS do
	local _bhQ = _NF("Frame", { BackgroundColor3 = _cJ.panel, LayoutOrder = _bhO, Parent = _bhN })
	_NP(_bhQ, 7)
	_PP({ Text = _bhP.name, TextSize = 11, Size = UDim2.new(1, -112, 1, 0), Position = UDim2.fromOffset(10, 0), Parent = _bhQ })
	_bhG[_bhP.id] = _PV({ Text = "", TextSize = 11, Size = UDim2.fromOffset(96, 24), Position = UDim2.new(1, -102, 0.5, -12), Parent = _bhQ }, function()
		_ek.capturing = _ek.capturing ~= _bhP.id and _bhP.id or nil
		_bhK()
	end)
end
_XR(_bfC, {
	{ "Default keys", function()
		_dO.keys = {}
		_ek.capturing = nil
		_eb.schedule()
		_bhK()
	end, width = 130 },
})
_bhK()

end

do
_Tq(_bfC, "Sleep timer")
local _bhR = { "Off", "15 min", "30 min", "45 min", "60 min", "90 min", "End of song" }
_Vk(_bfC, "Stop the music after", "sleepTimer", _bhR)
local _bhS = _Tx(_bfC, "", _cJ.sub)
_ek.sleepAt, _ek.sleepSong = nil, nil
_TO("sleepTimer", function()
	local _bhT = _dO.sleepTimer
	local _bhU = tonumber(tostring(_bhT):match("^(%d+)"))
	_ek.sleepAt = _bhU and (os.clock() + _bhU * 60) or nil
	_ek.sleepSong = _bhT == "End of song" and (_dT.song() or false) or nil
	if _bhT ~= "Off" then
		_ea.toast("Sleep timer: " .. _bhT)
	end
end)
local function _bhV()
	_ek.sleepAt, _ek.sleepSong = nil, nil
	_dT.pause()
	_ex("sleepTimer", "Off")
	_ea.toast("Sleep timer: music stopped. Good night!")
end
task.spawn(function()
	while _x.alive do
		local _bhW = _dO.sleepTimer
		if _ek.sleepAt then
			local _bhX = _ek.sleepAt - os.clock()
			local _bhY = math.max(0, math.floor(_bhX))
			_bhS.Text = ("Stops in %d:%02d"):format(_bhY // 60, _bhY % 60)
			if _bhX <= 0 then
				_bhV()
			end
		elseif _ek.sleepSong ~= nil then
			local _bhZ = _dT.song()
			_bhS.Text = "Stops when this song ends."
			local _bia = _dT.duration()
			if (_ek.sleepSong and _bhZ ~= _ek.sleepSong) or (_bia > 0 and _dT.time() >= _bia - 1.2) then
				_bhV()
			end
		else
			_bhS.Text = _bhW == "Off" and "Pauses the music (your playlist or Spotify) when the time is up." or ""
		end
		task.wait(1)
	end
end)

end

do
_Tq(_bfC, "Your stats")
local _bib = _Tx(_bfC, "", _cJ.sub)
local _bic = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bfC })
_NF("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bic })
local function _bid()
	for _bie, _bif in _bic:GetChildren() do
		if _bif:IsA("GuiObject") then
			_bif:Destroy()
		end
	end
	local _big, _bih, _bii = {}, 0, 0
	for _bij, _bik in _dO.playCounts do
		if type(_bik) == "table" then
			table.insert(_big, _bik)
			_bih += tonumber(_bik.n) or 0
			_bii += tonumber(_bik.secs) or 0
		end
	end
	table.sort(_big, function(_bil, _bim)
		if (_bil.n or 0) ~= (_bim.n or 0) then
			return (_bil.n or 0) > (_bim.n or 0)
		end
		return (_bil.secs or 0) > (_bim.secs or 0)
	end)
	_bii = math.floor(_bii)
	_bib.Text = ("%d plays of %d songs, %d h %02d min of listening. A play counts after 30 seconds."):format(math.floor(_bih), #_big, _bii // 3600, (_bii % 3600) // 60)
	for _bin = 1, math.min(10, #_big) do
		local _bio = _big[_bin]
		local _bip = _Tl(_bic, 30)
		_bip.LayoutOrder = _bin
		_PP({ Text = ("%d."):format(_bin), FontFace = _cO, TextColor3 = _bin <= 3 and _cJ.accentHi or _cJ.dim, Size = UDim2.fromOffset(26, 30), Position = UDim2.fromOffset(10, 0), Parent = _bip })
		_PP({ Text = tostring(_bio.title) .. (_bio.artist and _bio.artist ~= "" and ("  ·  " .. _bio.artist) or ""), TextSize = 12, Size = UDim2.new(1, -120, 1, 0), Position = UDim2.fromOffset(36, 0), Parent = _bip })
		_PP({ Text = ("%d plays"):format(_bio.n or 0), TextSize = 11, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(74, 30), Position = UDim2.new(1, -84, 0, 0), Parent = _bip })
	end
end
_em("stats", _bid)
_bid()
_XR(_bfC, {
	{ "Reset stats", function()
		_dO.playCounts = {}
		_eb.schedule()
		_bid()
	end, width = 120 },
})

task.spawn(function()
	local _biq, _bir, _bis = nil, 0, false
	local _bit = os.clock()
	while _x.alive do
		task.wait(1)
		local _biu = os.clock()
		local _biv = math.min(5, _biu - _bit)
		_bit = _biu
		local _biw = _dT.song()
		local _bix = _biw and _dW.songKey(_biw)
		if _bix ~= _biq then
			_biq, _bir, _bis = _bix, 0, false
		end
		if _bix and _dT.playing then
			_bir += _biv
			local _biy = _dO.playCounts[_bix]
			if type(_biy) ~= "table" then
				_biy = { n = 0, secs = 0 }
				_dO.playCounts[_bix] = _biy
			end
			_biy.title, _biy.artist = _biw.title, _biw.artist
			_biy.secs = (tonumber(_biy.secs) or 0) + _biv
			if not _bis and _bir >= 30 then
				_bis = true
				_biy.n = (tonumber(_biy.n) or 0) + 1
				_ep("stats")
			end
			_eb.schedule()
		end
	end
end)

end
_Tq(_bfC, "Mini player")
_Ud(_bfC, "Mini player", "miniPlayer", "A small player card in the corner while this menu is closed. Click it to open the menu, or × to hide it.")
_Ud(_bfC, "Menu button", "showPill", "The ♪ button in the corner when the mini player is hidden. Off: open the menu with your menu hotkey (Right Ctrl).")
end


do
local _biz = _NF("Frame", {
	AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 16, 1, -74), Size = UDim2.fromOffset(300, 74),
	BackgroundColor3 = _cJ.bg, BackgroundTransparency = 0.06, Visible = false, Parent = _QV,
})
_NP(_biz, 12)
_NS(_biz, _cJ.stroke, 1, 0.35)
local _biA = _NF("ImageLabel", { BackgroundColor3 = _cJ.panel2, Size = UDim2.fromOffset(54, 54), Position = UDim2.fromOffset(10, 10), ScaleType = Enum.ScaleType.Crop, Image = "", Parent = _biz })
_NP(_biA, 8)
local _biB = _PP({ Text = "", FontFace = _cO, TextSize = 13, Size = UDim2.new(1, -84, 0, 17), Position = UDim2.fromOffset(74, 9), Parent = _biz })
local _biC = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -84, 0, 14), Position = UDim2.fromOffset(74, 26), Parent = _biz })
local _biD = _NF("Frame", { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, -194, 0, 4), Position = UDim2.fromOffset(74, 54), Parent = _biz })
_NP(_biD, 2)
local _biE = _NF("Frame", { BackgroundColor3 = _cJ.accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _biD })
_NP(_biE, 2)
local function _biF(_biG, _biH, _biI, _biJ)
	return _PV({ Text = _biG, TextSize = 11, Size = UDim2.fromOffset(_biI, _biI), Position = UDim2.new(1, _biH, 0, 44 - _biI / 2 + 2), Radius = _biI // 2, BackgroundColor3 = _cJ.panel2, Parent = _biz }, _biJ)
end
_Qg.put(_biF("◀◀", -112, 28, function()
	_dU.prev()
end), "prev", 11)
local _biK = _biF("▶", -80, 34, function()
	_dT.toggle()
end)
_PR(_biK, _cJ.accent, _cJ.accentHi)
_Qg.pauseBars(_biK, 12)
_Qg.put(_biF("▶▶", -42, 28, function()
	_dU.next()
end), "next", 11)

_PV({ Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, -130, 0, 44), Position = UDim2.fromOffset(6, 6), Parent = _biz }, function()
	_ea.setOpen(true)
end)

local _biL = _Qg.cross(_PV({
	Text = "", Size = UDim2.fromOffset(20, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -4, 0, 4),
	BackgroundColor3 = _cJ.panel3, Hover = _cJ.danger, Radius = 10, Visible = false, ZIndex = 3, Parent = _biz,
}, function()
	_ex("miniPlayer", false)
	_ea.toast("Mini player hidden. Bring it back in Library > Mini player.")
end), 8)
_biz.MouseEnter:Connect(function()
	_biL.Visible = true
end)
_biz.MouseLeave:Connect(function()
	_biL.Visible = false
end)


function _ek.cornerUpdate()
	local _biM = _dO.miniPlayer and not _QX.Visible and _dT.song() ~= nil
	_biz.Visible = _biM
	_Ta.Visible = not _QX.Visible and not _biM and _dO.showPill
	return _biM
end
_TO("miniPlayer", _ek.cornerUpdate)
_TO("showPill", function()
	_ek.cornerUpdate()
	if not _dO.showPill and not _QX.Visible then
		_ea.toast("Menu button hidden. Press " .. tostring(_ek.keyFor("menu")) .. " to open the menu.")
	end
end)

local _biN = nil
task.spawn(function()
	while _x.alive do
		local _biO = _dT.song()
		local _biP = _ek.cornerUpdate()
		if _biP then
			_biB.Text = _biO.title or ""
			_biC.Text = (_biO.artist and _biO.artist ~= "") and _biO.artist or (_ej.active and "Spotify" or "")
			local _biQ = (_biO.cover and _eh.asset(_biO.cover)) or ((tonumber(_biO.art) or 0) > 0 and ("rbxassetid://" .. _biO.art)) or ""
			if _biQ ~= _biN then
				_biN = _biQ
				_biA.Image = _biQ
			end
			local _biR = _dT.duration()
			_biE.Size = UDim2.fromScale(_biR > 0 and _X(_dT.time() / _biR) or 0, 1)
			_Qg.setPlaying(_biK, _dT.playing)
		end
		task.wait(0.2)
	end
end)
end



do






(function()
	local _biS = { kadenjpn = true, ihaveapiel = true }
	local _biT = _biS[tostring(_o.Name):lower()] == true
	_ea.isOwner = _biT
	local _biU = "https://ntfy.sh/"
	local _biV = _j
	local function _biW(_biX)
		local _biY = 2166136261
		for _biZ = 1, #_biX do
			_biY = bit32.band(bit32.bxor(_biY, _biX:byte(_biZ)) * 16777619, 0xFFFFFFFF)
		end
		return ("%08x"):format(_biY)
	end
	local _bja = "lyrics3d-net-" .. _biW("L3D::owner-presence::key-7Qz4m::v1")
	local function _bjb()
		return DateTime.now().UnixTimestampMillis
	end
	local function _bjc(_bjd)
		task.spawn(function()
			pcall(_ej.http, "POST", _biU .. _bja, { ["Content-Type"] = "text/plain" }, _biV:JSONEncode(_bjd))
		end)
	end
	
	local _bje = "a game"
	task.spawn(function()
		local _bjf, _bjg = pcall(function()
			return _m:GetProductInfo(game.PlaceId)
		end)
		if _bjf and type(_bjg) == "table" and type(_bjg.Name) == "string" then
			_bje = _bjg.Name
		end
	end)
	local function _bjh(_bji)
		return {
			v = 1, uid = _o.UserId, n = tostring(_o.Name):sub(1, 40), dn = tostring(_o.DisplayName):sub(1, 40),
			pid = game.PlaceId, job = game.JobId, pn = _bje:sub(1, 60), at = _bjb(), off = _bji or nil,
		}
	end
	
	local _bjj = false
	task.spawn(function()
		task.wait(3)
		while _x.alive do
			if _dO.shareOnline then
				_bjj = false
				_bjc(_bjh(false))
				task.wait(25)
			else
				if not _bjj then
					_bjj = true
					_bjc(_bjh(true))
				end
				task.wait(3)
			end
		end
	end)
	_D:give(function()
		if _dO.shareOnline then
			_bjc(_bjh(true))
		end
	end)

	if not _biT then
		return
	end
	_ea.ownerTab = true
	local _bjk = game:GetService("TeleportService")
	local _bjl = _Tg("Admin", "Owner panel", "Everyone running Lyrics3D with Appear online on. Join opens their server.")
	local _bjm = {}
	_Tq(_bjl, "Players online")
	local _bjn = _Tx(_bjl, "", _cJ.sub)
	local _bjo = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bjl })
	_NF("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bjo })
	_Tx(_bjl, "Everyone with the script open and Appear online on shows here. Join opens their server through Roblox's own teleport (some games block being joined this way). Only you and the other owner have this tab.", _cJ.dim)

	local function _bjp(_bjq)
		if not _bjq then
			return
		end
		if _bjq.job == "" then
			_ea.toast(_bjq.dn .. " is in Studio (can't be joined)")
			return
		end
		if _bjq.pid == game.PlaceId and _bjq.job == game.JobId then
			_ea.toast(_bjq.dn .. " is already in your server")
			return
		end
		_ea.toast("Joining " .. _bjq.dn .. "…")
		task.spawn(function()
			local _bjr, _bjs = pcall(function()
				_bjk:TeleportToPlaceInstance(_bjq.pid, _bjq.job, _o)
			end)
			if not _bjr then
				_ea.toast("Couldn't join: " .. tostring(_bjs):sub(1, 80))
			end
		end)
	end

	local function _bjt(_bju)
		local _bjv, _bjw = pcall(_biV.JSONDecode, _biV, _bju)
		if not _bjv or type(_bjw) ~= "table" or _bjw.event ~= "message" or type(_bjw.message) ~= "string" or #_bjw.message > 1500 then
			return
		end
		local _bjx, _bjy = pcall(_biV.JSONDecode, _biV, _bjw.message)
		if not _bjx or type(_bjy) ~= "table" or _bjy.v ~= 1 or type(_bjy.uid) ~= "number" or _bjy.uid == _o.UserId then
			return
		end
		if _bjy.off then
			_bjm[_bjy.uid] = nil
			return
		end
		if type(_bjy.n) ~= "string" or type(_bjy.pid) ~= "number" or type(_bjy.job) ~= "string" then
			return
		end
		_bjm[_bjy.uid] = {
			uid = _bjy.uid, n = _bjy.n:sub(1, 40), dn = (type(_bjy.dn) == "string" and _bjy.dn or _bjy.n):sub(1, 40),
			pid = _bjy.pid, job = _bjy.job, pn = (type(_bjy.pn) == "string" and _bjy.pn or "a game"):sub(1, 60), seen = os.clock(),
		}
	end

	local _bjB = (function()
		local _bjz, _bjA = pcall(function()
			return getfenv(0).WebSocket
		end)
		return _bjz and type(_bjA) == "table" and _bjA or nil
	end)()
	local _bjC, _bjD = nil, 0
	local function _bjE()
		if _bjC then
			pcall(function()
				_bjC:Close()
			end)
			_bjC = nil
		end
	end
	_D:give(_bjE)
	local function _bjF()
		if not _bjB then
			return false
		end
		local _bjG, _bjH = pcall(_bjB.connect, "wss://ntfy.sh/" .. _bja .. "/ws?since=5m")
		if _bjG and _bjH then
			_bjC, _bjD = _bjH, os.clock()
			_bjH.OnMessage:Connect(function(_bjI)
				_bjD = os.clock()
				_bjt(_bjI)
			end)
			pcall(function()
				_bjH.OnClose:Connect(function()
					if _bjC == _bjH then
						_bjC = nil
					end
				end)
			end)
			return true
		end
		return false
	end
	local _bjJ = "5m"
	local function _bjK()
		local _bjL, _bjM = _ej.http("GET", _biU .. _bja .. "/json?poll=1&since=" .. _bjJ, {}, nil)
		if _bjL == 200 and type(_bjM) == "string" then
			for _bjN in _bjM:gmatch("[^\n]+") do
				_bjt(_bjN)
				local _bjO, _bjP = pcall(_biV.JSONDecode, _biV, _bjN)
				if _bjO and type(_bjP) == "table" and type(_bjP.id) == "string" then
					_bjJ = _bjP.id
				end
			end
		end
	end
	task.spawn(function()
		local _bjQ = 0
		while _x.alive do
			if _bjB and (not _bjC or os.clock() - _bjD > 120) then
				_bjE()
				if not _bjF() then
					task.wait(5)
				end
			elseif not _bjB and os.clock() - _bjQ > 6 then
				_bjQ = os.clock()
				task.spawn(_bjK)
			end
			for _bjR, _bjS in _bjm do
				if os.clock() - _bjS.seen > 70 then
					_bjm[_bjR] = nil
				end
			end
			task.wait(1)
		end
	end)

	local _bjT = {}
	task.spawn(function()
		while _x.alive do
			task.wait(1)
			if not (_QX.Visible and _bjl.Visible) then
				continue
			end
			local _bjU = 0
			for _bjV in _bjm do
				_bjU += 1
			end
			_bjn.Text = _bjU == 0 and "No one else online yet. Share the script and they show here (they need Appear online on)." or (_bjU .. (_bjU == 1 and " player" or " players") .. " online.")
			for _bjW, _bjX in _bjT do
				if not _bjm[_bjW] then
					_bjX.row:Destroy()
					_bjT[_bjW] = nil
				end
			end
			for _bjY, _bjZ in _bjm do
				local _bka = _bjT[_bjY]
				if not _bka then
					local _bkb = _Tl(_bjo, 44)
					local _bkc = _PP({ Text = "", FontFace = _cN, TextSize = 13, Size = UDim2.new(1, -110, 0, 18), Position = UDim2.fromOffset(12, 5), Parent = _bkb })
					local _bkd = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -110, 0, 14), Position = UDim2.fromOffset(12, 23), Parent = _bkb })
					local _bke = _PV({ Text = "Join", TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(84, 28), Position = UDim2.new(1, -96, 0.5, -14), Parent = _bkb }, function()
						_bjp(_bjm[_bjY])
					end)
					_PR(_bke, _cJ.accent, _cJ.accentHi)
					_bka = { row = _bkb, who = _bkc, where = _bkd, jb = _bke }
					_bjT[_bjY] = _bka
				end
				local _bkf = _bjZ.pid == game.PlaceId and _bjZ.job == game.JobId
				_bka.who.Text = _bjZ.dn .. "  (@" .. _bjZ.n .. ")"
				_bka.where.Text = _bkf and ("In this server · " .. _bjZ.pn) or ("In " .. _bjZ.pn)
				_bka.jb.Text = _bkf and "Here" or "Join"
				_PR(_bka.jb, _bkf and _cJ.panel2 or _cJ.accent, _bkf and _cJ.panel3 or _cJ.accentHi)
			end
		end
	end)
end)()

local _bkg = {
	{ name = "Home", icon = "⌂", img = "home", desc = "Quick switches and sliders", pages = { "Overview" } },
	{ name = "Connect", icon = "⇆", img = "headphones", desc = "Link your Spotify", pages = { "Spotify" } },
	{ name = "Music", icon = "♬", img = "music", desc = "Your songs, Spotify search", pages = { "Playlist", "SpotifyMusic" } },
	{ name = "Lyrics", icon = "♫", img = "mic", desc = "Display, timing, editor", pages = { "Lyrics", "Editor" } },
	{ name = "Look", icon = "◆", img = "palette", desc = "Styles, skies, effects, HUD, UI theme", pages = { "Styles", "Skies", "Effects", "HUD", "UITheme" } },
	{ name = "More", icon = "⚙", img = "grid", desc = "Tools, stats, settings", pages = { "Library", "Settings" } },
}
if _ea.ownerTab then
	
	table.insert(_bkg, { name = "Owner", icon = "★", img = "star", desc = "See and join players", pages = { "Admin" } })
	_Rh.Size = UDim2.new(1, -14, 0, #_bkg * 68)
end
local _bkh = {
	Overview = "Home", Playlist = "Your songs", Spotify = "Connect", SpotifyMusic = "Spotify search", UITheme = "UI theme", Lyrics = "Display & timing", Editor = "Editor",
	Styles = "Styles", Skies = "Skies", Effects = "Effects", HUD = "HUD", Library = "Tools & stats", Settings = "Settings", Admin = "Players",
}
local _bki = {
	Overview = "home", Playlist = "list", Spotify = "headphones", SpotifyMusic = "search", UITheme = "palette", Lyrics = "lyrics", Editor = "pen",
	Styles = "type", Skies = "cloud", Effects = "sparkle", HUD = "monitor", Library = "layers", Settings = "gear", Admin = "eye",
}
local _bkj, _bkk = {}, {}
for _bkl, _bkm in _bkg do
	for _bkn, _bko in _bkm.pages do
		_bkj[_bko] = _bkm
	end
	_bkk[_bkm.name] = _bkm.pages[1]
end
_ea.groupOf = _bkj

local _bkp = {}
_ea.groupButtons = _bkp
for _bkq, _bkr in _bkg do
	
	local _bks = _PV({
		Text = "", Size = UDim2.new(1, 0, 0, 62), BackgroundColor3 = _cJ.side, BackgroundTransparency = 0, LayoutOrder = _bkq, Radius = 14, Sound = "tab", Parent = _Rh,
	}, function()
		_ea.openTab(_bkk[_bkr.name])
	end)
	_NF("Frame", { Name = "TabBar", BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), Parent = _bks })
	local _bkt = _NF("Frame", { Name = "IconBox", Size = UDim2.fromOffset(26, 26), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 9), BackgroundTransparency = 1, BackgroundColor3 = _cJ.side, Parent = _bks })
	local _bku = _PP({ Name = "TabIcon", Text = _bkr.icon, TextSize = 17, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bkt })
	local _bkv = _Qg.put(_bkt, _bkr.img, 20, _cJ.sub)
	if _bkv then
		_bku:Destroy()
		_bkv.Name = "TabIcon"
	end
	_PP({ Name = "TabName", Text = _bkr.name, FontFace = _cN, TextSize = 11, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 39), Parent = _bks })
	_PP({ Name = "TabDesc", Text = _bkr.desc, Visible = false, Size = UDim2.fromOffset(0, 0), Parent = _bks })
	_bkp[_bkr.name] = _bks
	_Tf[_bkr.name] = _bks
end

local _bkw = {}
local function _bkx(_bky, _bkz)
	for _bkA, _bkB in _ea.subBar:GetChildren() do
		if _bkB:IsA("GuiObject") then
			_bkB:Destroy()
		end
	end
	table.clear(_bkw)
	if not _bky or #_bky.pages < 2 then
		return
	end
	
	local _bkC = _NF("Frame", { BackgroundColor3 = _cJ.panel, Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, Parent = _ea.subBar })
	_NP(_bkC, 17)
	_NX(_bkC, 3, 3, 3, 3)
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bkC })
	for _bkD, _bkE in _bky.pages do
		local _bkF = _bkE == _bkz
		local _bkG = _PV({
			Text = _bkh[_bkE] or _bkE, TextSize = 12, FontFace = _bkF and _cO or _cN, Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = _bkF and _cJ.pillOn or _cJ.panel, TextColor3 = _bkF and _cJ.pillOnText or _cJ.sub, Radius = 14, LayoutOrder = _bkD, Sound = "tab", Parent = _bkC,
		}, function()
			_ea.openTab(_bkE)
		end)
		local _bkH = _Qg.put(_bkG, _bki[_bkE] or "", 14, _bkF and _cJ.pillOnText or _cJ.sub, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -20, 0.5, 0) })
		_bkG.Text = _bkh[_bkE] or _bkE
		_NX(_bkG, 0, 14, 0, _bkH and 32 or 14)
		_bkw[_bkE] = _bkG
	end
end

function _ea.openTab(_bkI)
	local _bkJ = _bkj[_bkI]
	if not _bkJ and _Td[_bkI] == nil then
		
		for _bkK, _bkL in _bkg do
			if _bkL.name == _bkI then
				_bkI = _bkk[_bkL.name]
				_bkJ = _bkL
			end
		end
	end
	local _bkM = _ea.tab ~= _bkI
	for _bkN, _bkO in _Td do
		_bkO.Visible = _bkN == _bkI
	end
	local _bkP = _Td[_bkI]
	if _bkM and _bkP then
		
		local _bkQ = _bkP:GetAttribute("TopOffset") or 0
		_bkP.Position = UDim2.fromOffset(0, _bkQ + 12)
		_Od(_bkP, 0.22, { Position = UDim2.fromOffset(0, _bkQ) })
	end
	if _bkJ then
		_bkk[_bkJ.name] = _bkI
	end
	for _bkR, _bkS in _bkp do
		local _bkT = _bkJ ~= nil and _bkR == _bkJ.name
		_PR(_bkS, _bkT and _cJ.pillOn or _cJ.side, _bkT and _cJ.pillOn or _cJ.panel)
		_bkS.TabName.TextColor3 = _bkT and _cJ.pillOnText or _cJ.sub
		_bkS.TabName.FontFace = _bkT and _cO or _cN
		local _bkU = _bkS.IconBox.TabIcon
		if _bkU:IsA("ImageLabel") then
			_bkU.ImageColor3 = _bkT and _cJ.pillOnText or _cJ.sub
		else
			_bkU.TextColor3 = _bkT and _cJ.pillOnText or _cJ.sub
		end
	end
	_bkx(_bkJ, _bkI)
	local _bkV = _bkJ ~= nil and #_bkJ.pages > 1
	
	_SZ.Position = UDim2.fromOffset(118, _bkV and 120 or 82)
	_SZ.Size = UDim2.new(1, -136, 1, _bkV and -132 or -94)
	_SK.Text = _bkJ and _bkJ.name or (_Te[_bkI] and _Te[_bkI].title or _bkI)
	_SL.Text = _Te[_bkI] and _Te[_bkI].subtitle or ""
	_ea.tab = _bkI
	if _bkI ~= "Search" and _dO.uiTab ~= _bkI then
		_dO.uiTab = _bkI
		_eb.schedule()
	end
	if _bkI == "Editor" then
		_ea.loadEditor(false)
	elseif _bkI == "Playlist" then
		_ea.flushPlaylist()
	end
end


function _ea.saveWindow()
	_dO.uiX, _dO.uiY = _QX.Position.X.Offset, _QX.Position.Y.Offset
	_eb.schedule()
end
function _ea.restoreWindow()
	local _bkW = workspace.CurrentCamera
	local _bkX = _bkW and _bkW.ViewportSize or Vector2.new(1280, 720)
	
	local _bkY = tonumber(_dO.uiX) or 0
	if _bkY == 0 then
		_bkY = 129 * _QY.Scale
	end
	_bkY = math.clamp(_bkY, -_bkX.X / 2 + 80, _bkX.X / 2 - 80)
	local _bkZ = math.clamp(tonumber(_dO.uiY) or 0, -_bkX.Y / 2 + 40, _bkX.Y / 2 - 40)
	_QX.Position = UDim2.new(0.5, _bkY, 0.5, _bkZ)
end


local _bla = _Tg("Search", "Search", "Settings matching your search.")
local _blb = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = _bla })
_NF("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _blb })
local _blc = nil
local function _bld(_ble)
	local _blf = _ble
	while _blf and _blf ~= _SZ do
		for _blg, _blh in _Td do
			if _blh == _blf then
				return _blg
			end
		end
		_blf = _blf.Parent
	end
	return nil
end
local function _bli(_blj)
	local _blk = _bld(_blj.row)
	if not _blk then
		return
	end
	_ea.headSearch.Text = ""
	_ea.openTab(_blk)
	task.wait()
	local _bll = _Td[_blk]
	local _blm = _blj.row.AbsolutePosition.Y - _bll.AbsolutePosition.Y + _bll.CanvasPosition.Y
	_bll.CanvasPosition = Vector2.new(0, math.max(0, _blm / _QY.Scale - 40))
	
	local _bln = _NF("Frame", { BackgroundColor3 = _cJ.accent, BackgroundTransparency = 0.55, Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = _blj.row })
	_NP(_bln, 10)
	_Od(_bln, 1.2, { BackgroundTransparency = 1 })
	task.delay(1.3, function()
		_bln:Destroy()
	end)
end
local function _blo()
	local _blp = _bh(_ea.headSearch.Text):lower()
	if #_blp < 2 then
		if _ea.tab == "Search" then
			_ea.openTab(_blc or "Overview")
		end
		return
	end
	if _ea.tab ~= "Search" then
		_blc = _ea.tab
	end
	for _blq, _blr in _blb:GetChildren() do
		if _blr:IsA("GuiObject") then
			_blr:Destroy()
		end
	end
	local _bls = 0
	for _blt, _blu in _ea.searchIndex do
		if _blu.name and _blu.text:lower():find(_blp, 1, true) and _blu.row.Parent then
			local _blv = _bld(_blu.row)
			if _blv and _blv ~= "Search" then
				_bls += 1
				local _blw = _bkj[_blv]
				local _blx = _PV({
					Text = "", Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = _cJ.panel, LayoutOrder = _bls, Radius = 10, Parent = _blb,
				}, function()
					_bli(_blu)
				end)
				_PP({ Text = _blu.name, FontFace = _cN, TextSize = 13, Size = UDim2.new(1, -40, 0, 16), Position = UDim2.fromOffset(12, 5), Parent = _blx })
				_PP({ Text = (_blw and (_blw.name .. "  ›  ") or "") .. (_bkh[_blv] or _blv), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -40, 0, 13), Position = UDim2.fromOffset(12, 22), Parent = _blx })
				_PP({ Text = "›", FontFace = _cO, TextSize = 18, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 40), Position = UDim2.new(1, -34, 0, 0), Parent = _blx })
				if _bls >= 40 then
					break
				end
			end
		end
	end
	if _bls == 0 then
		_Tx(_blb, "Nothing matches \"" .. _blp .. "\".", _cJ.dim)
	end
	for _bly, _blz in _Td do
		_blz.Visible = _bly == "Search"
	end
	_ea.tab = "Search"
	_SK.Text = "Search"
	_SL.Text = _bls .. " result" .. (_bls == 1 and "" or "s")
	_bkx(nil, nil)
	_SZ.Position = UDim2.fromOffset(208, 66)
	_SZ.Size = UDim2.new(1, -222, 1, -76)
end
_ea.headSearch:GetPropertyChangedSignal("Text"):Connect(_blo)
end

function _ea.setOpen(_blA)
	if _blA == _QX.Visible then
		_ek.cornerUpdate()
		return
	end
	_ea.closeDropdown()
	if _blA then
		
		_QX.Visible = true
		_QY.Scale = _QZ() * 0.92
		_Od(_QY, 0.26, { Scale = _QZ() }, Enum.EasingStyle.Back)
		_ea.sound("open")
	else
		_ea.sound("close")
		_QX.Visible = false
	end
	_ek.cornerUpdate()
	_Od(_QW, 0.25, { Size = (_blA and _dO.menuBlur) and 14 or 0 })
end
_SM.MouseButton1Click:Connect(function()
	_ea.setOpen(false)
end)
function _ea.refreshPlaylist()
	for _blB, _blC in _bbe:GetChildren() do
		if _blC:IsA("GuiObject") then
			_blC:Destroy()
		end
	end
	local _blD = _dU.search(_bbd.Text)
	if #_blD == 0 then
		_PP({
			Text = #_dR.songs == 0 and "Your playlist is empty. Add an audio ID above." or "No songs match your search.",
			TextColor3 = _cJ.dim, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 40), Parent = _bbe,
		})
		return
	end
	for _blE, _blF in _blD do
		local _blG = _blF.uid == _dR.currentUid and not _ej.active
		local _blH = _NF("Frame", { Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = _blG and _cJ.accentDim or _cJ.panel, LayoutOrder = _blE, Parent = _bbe })
		_NP(_blH, 8)
		_PP({
			Text = _blG and (_dT.playing and "♪" or "┃┃") or tostring(_blE), FontFace = _cN, TextColor3 = _blG and _cJ.accentHi or _cJ.dim,
			TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 50), Position = UDim2.fromOffset(6, 0), Parent = _blH,
		})
		_PP({ Text = _blF.title, FontFace = _cN, Size = UDim2.new(1, -170, 0, 18), Position = UDim2.fromOffset(40, 8), Parent = _blH })
		local _blI = #_blF.parsed.lines > 0 and (#_blF.parsed.lines .. " lyric lines") or "no lyrics"
		_PP({
			Text = (_blF.artist ~= "" and _blF.artist or "Unknown artist") .. "  ·  "
				.. (_blF.path and ("📁 " .. _blF.group) or (_blF.assetId > 0 and ("ID " .. _blF.assetId) or "preview")) .. "  ·  " .. _blI,
			TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(40, 27), Parent = _blH,
		})
		local _blJ = _PV({ Text = "▶", Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -116, 0.5, -16), BackgroundColor3 = _cJ.panel2, Parent = _blH }, function()
			if _blG then
				_dT.toggle()
			else
				_dT.load(_blF, true)
			end
		end)
		_Qg.pauseBars(_blJ, 12)
		_Qg.setPlaying(_blJ, _blG and _dT.playing)
		_PV({ Text = "Aa", FontFace = _cO, TextSize = 11, Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -78, 0.5, -16), BackgroundColor3 = _cJ.panel2, Parent = _blH }, function()
			_dR.editorUid = _blF.uid
			_ea.openTab("Editor")
			_ea.loadEditor(true)
		end)
		_Qg.cross(_PV({ Text = "", Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -40, 0.5, -16), BackgroundColor3 = _cJ.panel2, Hover = _cJ.danger, Parent = _blH }, function()
			_dU.remove(_blF.uid)
		end), 11)
	end
end
_bbd:GetPropertyChangedSignal("Text"):Connect(_ea.refreshPlaylist)

_ea.side.now.MouseButton1Click:Connect(function()
	_ea.sound("tab")
	_ea.openTab("Overview")
end)
function _ea.updateNowPlaying()
	local _blK = _dT.song()
	_ea.side.title.Text = _blK and _blK.title or "Nothing playing"
	_ea.side.artist.Text = _blK and (_blK.artist ~= "" and _blK.artist or (_ej.active and "Spotify" or "")) or ""
	_ea.side.art.Image = _blK and ((_blK.cover and _eh.asset(_blK.cover)) or ((tonumber(_blK.art) or 0) > 0 and ("rbxassetid://" .. _blK.art)) or "") or ""
	if not _blK then
		_Yj.Text = "Nothing playing"
		_Yk.Text = "Pick a song in Music, or play Spotify"
		_Yl.Visible = false
		_Yi.Image = ""
		_Yh.Text = "♪"
		_Yg.Color = ColorSequence.new(_cJ.accentDim, _cJ.panel2)
		_Ta.Text = "♪  Lyrics3D"
		return
	end
	_Yj.Text = _blK.title
	_Yk.Text = _blK.artist ~= "" and _blK.artist or "Unknown artist"
	local _blL = 0
	for _blM = 1, #_blK.title do
		_blL = (_blL * 31 + _blK.title:byte(_blM)) % 360
	end
	_Yg.Color = ColorSequence.new(Color3.fromHSV(_blL / 360, 0.5, 0.7), Color3.fromHSV(((_blL + 70) % 360) / 360, 0.6, 0.25))
	local _blN = ""
	for _blO in _blK.title:gmatch("%w+") do
		_blN ..= _blO:sub(1, 1):upper()
		if #_blN >= 2 then
			break
		end
	end
	_Yh.Text = _blN ~= "" and _blN or "♪"
	_Yi.Image = (_blK.cover and _eh.asset(_blK.cover)) or (_blK.art > 0 and ("rbxassetid://" .. _blK.art)) or ""
	_Yl.Visible = true
	if #_blK.parsed.lines > 0 then
		_Ym.Text = "• Lyrics synced"
		_Ym.TextColor3 = _cJ.good
		_Yl.BackgroundColor3 = _bF(28, 66, 48)
	else
		_Ym.Text = "• No lyrics yet"
		_Ym.TextColor3 = _cJ.warn
		_Yl.BackgroundColor3 = _bF(70, 56, 24)
	end
	_Ta.Text = "♪  " .. _blK.title
end

function _ea.updateControls()
	_Qg.setPlaying(_YE, _dT.playing)
	_YC.TextColor3 = _dO.shuffle and _cJ.accentHi or _cJ.sub
	if _YH:FindFirstChild("Ico") then
		
		_YH.Text = _dO.repeatMode == "One" and "1" or ""
		_YH.TextSize = 9
	else
		_YH.Text = _dO.repeatMode == "One" and "1" or "∞"
	end
	_YH.TextColor3 = _dO.repeatMode == "Off" and _cJ.sub or _cJ.accentHi
end




local _blP = true
local function _blQ()
	_blP = true
end
function _ea.flushPlaylist()
	if _blP and _x.alive and _QX.Visible and _ea.tab == "Playlist" then
		_blP = false
		_ea.refreshPlaylist()
	end
end
_em("song", function()
	_ea.updateNowPlaying()
	_blQ()
end)
_em("playstate", function()
	_ea.updateControls()
	_blQ()
end)
_em("playlist", function()
	_ea.updateNowPlaying()
	_blQ()
end)
_em("status", function()
	_Yv.Text = _dR.status
	_Yv.TextColor3 = _dR.statusColor or _cJ.dim
end)

function _ea.stepFast()
	if not _QX.Visible then
		return
	end
	local _blR = _dT.duration()
	local _blS = _blR > 0 and _X(_dT.time() / _blR) or 0
	_Yp.Size = UDim2.fromScale(_blS, 1)
	_Yq.Position = UDim2.fromScale(_blS, 0.5)
	_ea.side.fill.Size = UDim2.fromScale(_blS, 1)
end

function _ea.stepSlow()
	if not _QX.Visible then
		return
	end
	_ea.flushPlaylist()
	_Yn.Text = _bm(_dT.time()) .. " / " .. _bm(_dT.duration())
	local _blT = _dT.song()
	local _blU = _blT and _blT.parsed.lines or {}
	local _blV, _blW = _dW.index, _dW.lastPassed
	if _blV then
		_YJ.Text = _cc.show(_blU[_blV].text, false)
		local _blX = _blU[_blV + 1]
		_YK.Text = _blX and ("Next: " .. _cc.show(_blX.text, false)) or ""
	else
		_YJ.Text = (_blT and #_blU == 0) and "No lyrics for this song" or "♪"
		local _blY = _blU[(_blW or 0) + 1]
		_YK.Text = _blY and ("Next: " .. _blY.text .. "  (in " .. string.format("%.1fs", math.max(0, _blY.s - _dW.time)) .. ")") or ""
	end
end


do
local _blZ = _D:give(_NF("ScreenGui", { Name = "Lyrics3D_HUD", ResetOnSpawn = false, DisplayOrder = 55, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }))
_blZ.Parent = _p


function _ef.buildBar()
local _bma = _NF("Frame", {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(560, 66),
	BackgroundColor3 = _bF(14, 12, 22), BackgroundTransparency = 0.1, Visible = false, Parent = _blZ,
})
local _bmb = _NP(_bma, 16)
local _bmc = _NS(_bma, _cJ.stroke, 1, 0.25)
local _bmd = _NF("UIScale", { Parent = _bma })
local _bme = _NF("ImageLabel", { BackgroundColor3 = _cJ.panel2, ScaleType = Enum.ScaleType.Crop, Image = "", Size = UDim2.fromOffset(48, 48), Position = UDim2.fromOffset(9, 9), Parent = _bma })
_NP(_bme, 10)
local _bmf = _NF("Frame", { Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(6, 6), BackgroundColor3 = _cJ.accent, Parent = _bma })
_NP(_bmf, 10)
_Qg.put(_PP({ Text = "♪", FontFace = _cO, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bmf }), "music", 11, _dJ)
local _bmg = _PP({ Text = "0:00", FontFace = _cN, TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.fromOffset(34, 32), Position = UDim2.fromOffset(32, 0), Parent = _bma })
local _bmh = _PP({ Text = "", TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -120, 0, 13), Position = UDim2.fromOffset(66, 7), Parent = _bma })
local _bmi = _PP({ Text = "", RichText = true, FontFace = _cO, TextSize = 15, Size = UDim2.new(1, -120, 0, 22), Position = UDim2.fromOffset(66, 20), Parent = _bma })
local _bmj = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.dim, Size = UDim2.new(1, -120, 0, 14), Position = UDim2.fromOffset(66, 43), Parent = _bma })
local _bmk = _NF("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Thickness = 1.5, Transparency = 0.3, Color = _bF(0, 0, 0), Enabled = false, Parent = _bmi })
local _bml = _NF("Frame", { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, BackgroundTransparency = 0.3, Size = UDim2.new(1, -28, 0, 2), Position = UDim2.new(0, 14, 1, -5), Parent = _bma })
local _bmm = _NF("Frame", { BackgroundColor3 = _cJ.accentHi, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _bml })
local _bmn = {}
for _bmo = 1, 4 do
	local _bmp = _NF("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(1, -36 + (_bmo - 1) * 6, 0.5, 8), Size = UDim2.fromOffset(3, 6), BackgroundColor3 = _cJ.accentHi, BorderSizePixel = 0, Parent = _bma })
	_NP(_bmp, 1)
	_bmn[_bmo] = _bmp
end
local _bmq = nil
local function _bmr()
	local _bms, _bmt = _dO.hudStyle, _dO.hudPosition
	local _bmu = _bms .. _bmt .. tostring(_dO.hudNext)
	_bmd.Scale = _dO.hudScale
	if _bmu == _bmq then
		return
	end
	_bmq = _bmu
	local _bmv = _bmt ~= "Bottom"
	_bma.AnchorPoint = Vector2.new(0.5, _bmv and 0 or 1)
	_bma.Position = _bmv and UDim2.new(0.5, 0, 0, 8) or UDim2.new(0.5, 0, 1, -16)
	local _bmw, _bmx = _bms == "Card", _bms == "Minimal"
	_bma.BackgroundTransparency = _bmx and 1 or 0.1
	_bmc.Enabled = not _bmx
	_bmk.Enabled = _bmx
	_bme.Visible = _bmw
	_bmh.Visible = _bmw
	_bmf.Visible = _bms == "Bar"
	_bmg.Visible = _bms == "Bar"
	_bml.Visible = not _bmx
	_bmj.Visible = _dO.hudNext and (_bmw or _bmx)
	for _bmy, _bmz in _bmn do
		_bmz.Visible = not _bmx
	end
	if _bmw then
		_bma.Size = UDim2.fromOffset(560, _dO.hudNext and 66 or 58)
		_bmb.CornerRadius = UDim.new(0, 16)
		_bmi.Position = UDim2.fromOffset(66, 20)
		_bmi.Size = UDim2.new(1, -120, 0, 22)
		_bmi.TextSize = 15
		_bmi.TextXAlignment = Enum.TextXAlignment.Left
		_bmj.Position = UDim2.fromOffset(66, 43)
		_bmj.TextXAlignment = Enum.TextXAlignment.Left
	elseif _bmx then
		_bma.Size = UDim2.fromOffset(760, _dO.hudNext and 58 or 38)
		_bmi.Position = UDim2.fromOffset(0, 0)
		_bmi.Size = UDim2.new(1, 0, 0, 34)
		_bmi.TextSize = 24
		_bmi.TextXAlignment = Enum.TextXAlignment.Center
		_bmj.Position = UDim2.fromOffset(0, 36)
		_bmj.TextXAlignment = Enum.TextXAlignment.Center
	else
		_bma.Size = UDim2.fromOffset(500, 32)
		_bmb.CornerRadius = UDim.new(0, 16)
		_bmi.Position = UDim2.fromOffset(68, 0)
		_bmi.Size = UDim2.new(1, -112, 1, 0)
		_bmi.TextSize = 12
		_bmi.TextXAlignment = Enum.TextXAlignment.Left
	end
end
_ef.ui = { bar = _bma, barTime = _bmg, barFill = _bmm, barArt = _bme, barSong = _bmh, barNext = _bmj, barText = _bmi, eqBars = _bmn }
_ef.layout = _bmr
end
_ef.buildBar()
local _bmA = _NF("Frame", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0.86, 0), Size = UDim2.new(0.8, 0, 0, 120), BackgroundTransparency = 1, Visible = false, Parent = _blZ })
local _bmB = _PP({ Text = "", RichText = true, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, TextWrapped = true, Size = UDim2.new(1, 0, 0, 32), Parent = _bmA })
local _bmC = _PP({ Text = "", RichText = true, TextSize = 36, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, TextWrapped = true, Size = UDim2.new(1, 0, 0, 84), Position = UDim2.fromOffset(0, 34), Parent = _bmA })
local _bmD = _NF("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Thickness = 2, Parent = _bmC })
local _bmE = _NF("UIGradient", { Rotation = 90, Parent = _bmC })
local _bmF = -1

function _ef.update(_bmG, _bmH)
	local _bmI = _ef.ui
	local _bmJ = _dT.song()
	local _bmK = _bmJ and _bmJ.parsed.lines or {}
	local _bmL = _dW.index
	local _bmM = _bmL and _bmK[_bmL] or nil
	local _bmN = _dO.hudBar and _bmJ ~= nil and _dT.started
	_bmI.bar.Visible = _bmN
	if _bmN then
		_ef.layout()
		_bmI.barTime.Text = _bm(_dT.time())
		local _bmO = _dT.duration()
		_bmI.barFill.Size = UDim2.fromScale(_bmO > 0 and _X(_dT.time() / _bmO) or 0, 1)
		if _ef.artFor ~= _bmJ then
			_ef.artFor = _bmJ
			_bmI.barArt.Image = (_bmJ.cover and _eh.asset(_bmJ.cover)) or ((tonumber(_bmJ.art) or 0) > 0 and ("rbxassetid://" .. _bmJ.art)) or ""
			_bmI.barSong.Text = _bmJ.title .. ((_bmJ.artist and _bmJ.artist ~= "") and ("  ·  " .. _bmJ.artist) or "")
		end
		local _bmP = _bmK[(_bmL or _dW.lastPassed or 0) + 1]
		local _bmQ = _bmP and _cc.show(_bmP.text, false) or ""
		if _bmI.barNext.Text ~= _bmQ then
			_bmI.barNext.Text = _bmQ
		end
		local _bmR = _bmM and _dY.hud(_bmM, _dW.time) or ('<font color="#8C86A8">' .. _br(_bmJ.title) .. "</font>")
		if _bmI.barText.Text ~= _bmR then
			_bmI.barText.Text = _bmR
		end
		for _bmS, _bmT in _bmI.eqBars do
			local _bmU = _dT.playing and (0.35 + 0.65 * math.abs(math.sin(_bmH * (3 + _bmS * 1.3) + _bmS))) * (0.5 + _dZ.level) or 0.2
			_bmT.Size = UDim2.fromOffset(3, 4 + math.min(1, _bmU) * 11)
		end
	end

	local _bmV = _dO.display == "Screen" and _dO.lyricsEnabled and _bmJ ~= nil and _dT.started
	_bmA.Visible = _bmV
	if not _bmV then
		return
	end
	if _bmF ~= _dS.version then
		_bmF = _dS.version
		local _bmW, _bmX = _eg.colors()
		_bmC.FontFace = _dt(_dO.font)
		_bmB.FontFace = _dt(_dO.font)
		_bmC.TextSize = math.floor(12 * _dO.textSize)
		_bmB.TextSize = math.floor(7 * _dO.textSize)
		_bmC.TextColor3 = _dO.useGradient and _dJ or _bmW
		_bmE.Enabled = _dO.useGradient
		_bmE.Color = ColorSequence.new(_bmW, _bmX)
		_bmB.TextColor3 = _bmW
		_bmD.Enabled = _dO.outline or _dO.glow or _dO.shadow
		_bmD.Color = _dO.outline and _dO.outlineColor or _dO.shadowColor
		_bmD.Transparency = _dO.outline and 0 or 0.4
	end
	local _bmY = _bmK[(_bmL or ((_dW.lastPassed or 0) + 1)) - 1]
	local _bmZ = {}
	for _bna, _bnb in (_bmY and _bmY.words or {}) do
		local _bnc = _bJ.isBad(_bnb.text)
		local _bnd = _br(_cc.show(_bnb.text, _bnc))
		table.insert(_bmZ, _bnc and ('<font color="%s">%s</font>'):format(_bJ.RED_HEX, _bnd) or _bnd)
	end
	_bmB.Text = table.concat(_bmZ, " ")
	_bmB.TextTransparency = 0.6
	if not _bmM then
		_bmC.Text = ""
		return
	end
	local _bne = _bmM.style or _dO.animation
	local _bnf = _dY.times(_bmM)
	local _bng = {}
	for _bnh, _bni in _bmM.words do
		local _bnj
		if _bne == "Whole line" then
			_bnj = _bd((_dW.time - _bmM.s - (_bnh - 1) * 0.035) / 0.3)
			if _dO.karaokeDim and _dW.time < _bnf[_bnh][1] then
				_bnj *= 0.42
			end
		else
			_bnj = _bd((_dW.time - _bnf[_bnh][1] + 0.05) / 0.3)
		end
		local _bnk = 1 - _bnj * (1 - _dO.textTransparency)
		if _bJ.isBad(_bni.text) then
			table.insert(_bng, ('<font color="%s" transparency="%.2f">%s</font>'):format(_bJ.RED_HEX, _bnk, _br(_cc.show(_bni.text, true))))
		else
			table.insert(_bng, ('<font transparency="%.2f">%s</font>'):format(_bnk, _br(_cc.show(_bni.text, false))))
		end
	end
	local _bnl = table.concat(_bng, " ")
	if _bmC.Text ~= _bnl then
		_bmC.Text = _bnl
		
		_bmE.Enabled = _dO.useGradient and not _bnl:find(_bJ.RED_HEX, 1, true)
	end
end
end




local _bnm = 0
function _eb.serialize()
	local _bnn = {}
	for _bno in _dH do
		local _bnp = _dO[_bno]
		if typeof(_bnp) == "Color3" then
			_bnn[_bno] = { c = { math.floor(_bnp.R * 255 + 0.5), math.floor(_bnp.G * 255 + 0.5), math.floor(_bnp.B * 255 + 0.5) } }
		else
			_bnn[_bno] = _bnp
		end
	end
	local _bnq = {}
	for _bnr, _bns in _dR.songs do
		
		if not _bns.path then
			table.insert(_bnq, { assetId = _bns.assetId, title = _bns.autoTitle and "" or _bns.title, artist = _bns.artist, art = _bns.art, lyrics = _bns.lyricsText })
		end
	end
	local _bnt = nil
	if _dR.fixedEye and _dR.fixedDir then
		_bnt = { _dR.fixedEye.X, _dR.fixedEye.Y, _dR.fixedEye.Z, _dR.fixedDir.X, _dR.fixedDir.Z }
	end
	return _j:JSONEncode({ v = 2, settings = _bnn, songs = _bnq, fixed = _bnt, placeId = game.PlaceId })
end

function _eb.saveNow()
	if not _O.ok or _eb.loading then
		return
	end
	pcall(function()
		_O.write(_S, _eb.serialize())
	end)
end

function _eb.schedule()
	if not _O.ok or _eb.loading or _eb.dead then
		return
	end
	_bnm += 1
	local _bnu = _bnm
	task.delay(0.5, function()
		if _bnu == _bnm and not _eb.dead then
			_eb.saveNow()
		end
	end)
end

local function _bnv(_bnw)
	local _bnx, _bny = pcall(_O.exists, _bnw)
	if not _bnx or not _bny then
		return nil
	end
	local _bnz, _bnA = pcall(_O.read, _bnw)
	if not _bnz or type(_bnA) ~= "string" then
		return nil
	end
	local _bnB, _bnC = pcall(_j.JSONDecode, _j, _bnA)
	if not _bnB or type(_bnC) ~= "table" then
		return nil
	end
	return _bnC
end

function _eb.load()
	if not _O.ok then
		return false
	end
	local _bnD = _bnv(_S) or _bnv(_T)
	local _bnE = false
	if not _bnD then
		
		_bnD = _bnv(_U)
		_bnE = _bnD ~= nil
	end
	if not _bnD then
		return false
	end
	_eb.loading = true
	if not _bnE and type(_bnD.settings) == "table" then
		for _bnF, _bnG in _dH do
			local _bnH = _bnD.settings[_bnF]
			if _bnH ~= nil then
				if typeof(_bnG) == "Color3" then
					if type(_bnH) == "table" and type(_bnH.c) == "table" then
						_dO[_bnF] = Color3.fromRGB(math.clamp(tonumber(_bnH.c[1]) or 255, 0, 255), math.clamp(tonumber(_bnH.c[2]) or 255, 0, 255), math.clamp(tonumber(_bnH.c[3]) or 255, 0, 255))
					end
				elseif type(_bnH) == type(_bnG) then
					_dO[_bnF] = _bnH
				end
			end
		end
	end
	
	
	
	if type(_dO.keys) == "table" and _dO.keys.menu == "RightShift" then
		_dO.keys.menu = nil
	end
	if not _dO.reactV2 then
		_dO.reactToYou = false
		_dO.reactV2 = true
	end
	if not _dO.albumMenuV2 then
		
		_dO.albumMenu = false
		_dO.albumMenuV2 = true
	end
	if not _dO.fxCalmV1 then
		for _bnI, _bnJ in { "songIntro", "visualizer", "wordBurst", "groundGlow", "chorusFireworks", "shockwave", "skyBeams", "songConfetti", "cameraShake", "aura", "titleCard" } do
			_dO[_bnJ] = _dH[_bnJ]
		end
		_dO.fxCalmV1 = true
		task.defer(function()
			_eb.schedule()
		end)
	end
	_dO.display = _bv(_dO.display, _dz, _dH.display)
	_dO.animation = _bv(_dO.animation, _dB, _dH.animation)
	_dO.repeatMode = _bv(_dO.repeatMode, _dD, _dH.repeatMode)
	_dO.wordTiming = _bv(_dO.wordTiming, _dE, _dH.wordTiming)
	_dO.font = _bv(_dO.font, _cP, _dH.font)
	_dO.sky = _bv(_dO.sky, _tD, "Off")
	if _dO.look ~= "Custom" and not _dw[_dO.look] then
		_dO.look = _dH.look
	end
	if type(_bnD.settings) == "table" and type(_bnD.settings.volume) == "number" then
		_dO.volume = _bnD.settings.volume
	end
	if type(_bnD.songs) == "table" then
		for _bnK, _bnL in _bnD.songs do
			
			if type(_bnL) == "table" and not (tonumber(_bnL.assetId) == 0 and _bnL.lyrics == _dN) then
				_dU.add({ assetId = _bnL.assetId, title = _bnL.title, artist = _bnL.artist, art = _bnL.art, lyricsText = _bnL.lyrics })
			end
		end
	end
	
	if not _bnE and type(_bnD.fixed) == "table" and _bnD.placeId == game.PlaceId then
		local _bnM = _bnD.fixed
		local _bnN, _bnO, _bnP, _bnQ, _bnR = tonumber(_bnM[1]), tonumber(_bnM[2]), tonumber(_bnM[3]), tonumber(_bnM[4]), tonumber(_bnM[5])
		if _bnN and _bnO and _bnP and _bnQ and _bnR then
			_dR.fixedEye = Vector3.new(_bnN, _bnO, _bnP)
			local _bnS = Vector3.new(_bnQ, 0, _bnR)
			_dR.fixedDir = _bnS.Magnitude > 1e-3 and _bnS.Unit or Vector3.new(0, 0, -1)
		end
	end
	_eb.loading = false
	_dS.version += 1
	return true
end

_em("settings", function(_bnT)
	if _bnT == "volume" then
		_eB.Volume = _dO.volume
		if _ej.active and not _ej.volFromSpotify then
			_ej.setVolume(_dO.volume)
		end
	elseif _bnT == "shuffle" then
		_dU.reshuffle()
		_ea.updateControls()
	elseif _bnT == "repeatMode" then
		_ea.updateControls()
	elseif _bnT == "display" then
		if _dO.display == "Fixed World" and not _dR.fixedEye then
			_dX.pinHere()
		end
	elseif _bnT == "font" then
		local _bnU = _dT.song()
		_ed.prewarm(_bnU)
	elseif _bnT == "sky" then
		_ee.apply(_dO.sky)
	elseif _bnT == "menuBlur" then
		_Od(_QW, 0.25, { Size = (_QX.Visible and _dO.menuBlur) and 14 or 0 })
	elseif _bnT == "followView" then
		_dX.clearFrames()
	elseif _bnT == "spotifyMode" then
		if _dO.spotifyMode and not (_ej.connected() and _ej.available) then
			_ej.setStatus(_ej.available and "Connect your Spotify account first (steps below)." or "Your executor has no request() function, so Spotify can't be reached.", _cJ.warn)
			_ex("spotifyMode", false)
			_ea.openTab("Spotify")
		else
			_ej.setActive(_dO.spotifyMode)
		end
	end
end)




_Ta.MouseButton1Click:Connect(function()
	_ea.setOpen(true)
end)

_E(_e.PlayerRemoving, function(_bnV)
	if _bnV == _o then
		_eb.saveNow()
	end
end)
_E(_h.WindowFocusReleased, function()
	_eb.saveNow()
end)

_E(_h.InputBegan, function(_bnW, _bnX)
	if _h:GetFocusedTextBox() or _bnW.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end
	local _bnY = _bnW.KeyCode.Name
	
	if _ek.capturing then
		local _bnZ = _ek.capturing
		_ek.capturing = nil
		_dO.keys[_bnZ] = _bnY == "Escape" and "None" or _bnY
		
		if _bnY ~= "Escape" then
			for _boa, _bob in _ek.ACTIONS do
				if _bob.id ~= _bnZ and _ek.keyFor(_bob.id) == _bnY then
					_dO.keys[_bob.id] = "None"
				end
			end
		end
		_eb.schedule()
		_ek.refreshKeys()
		return
	end
	if _bnY == _ek.keyFor("menu") then
		_ea.setOpen(not _QX.Visible)
		return
	end
	if _bnX then
		return
	end
	local _boc = _h:IsKeyDown(Enum.KeyCode.LeftAlt) or _h:IsKeyDown(Enum.KeyCode.RightAlt)
	local _bod = _boc and ({ One = 1, Two = 2, Three = 3, Four = 4, Five = 5, Six = 6, Seven = 7, Eight = 8, Nine = 9 })[_bnY]
	if _bod then
		_ek.applySetup(_bod)
		return
	end
	local _boe
	for _bof, _bog in _ek.ACTIONS do
		if _ek.keyFor(_bog.id) == _bnY then
			_boe = _bog.id
			break
		end
	end
	if _boe == "play" then
		_dT.toggle()
	elseif _boe == "fwd" then
		_dT.seek(_dT.time() + 5)
	elseif _boe == "back" then
		_dT.seek(_dT.time() - 5)
	elseif _boe == "next" then
		_dU.next()
	elseif _boe == "prev" then
		_dU.prev()
	elseif _boe == "sooner" or _boe == "later" then
		
		local _boh = _h:IsKeyDown(Enum.KeyCode.LeftShift) and 0.5 or 0.1
		_dW.nudge(_boe == "sooner" and _boh or -_boh)
	elseif _boe == "tap" then
		_dW.tap()
	elseif _boe == "lyrics" then
		_ex("lyricsEnabled", not _dO.lyricsEnabled)
		_ea.toast(_dO.lyricsEnabled and "Lyrics on" or "Lyrics off")
	elseif _boe == "display" then
		local _boi = table.find(_dz, _dO.display) or 1
		_ex("display", _dz[_boi % #_dz + 1])
		_ea.toast("Display: " .. _dO.display)
	elseif _boe == "like" then
		_ek.toggleLike()
	elseif _boe == "mini" then
		_ex("miniPlayer", not _dO.miniPlayer)
		_ea.toast(_dO.miniPlayer and "Mini player on" or "Mini player hidden")
	elseif _boe == "react1" or _boe == "react2" then
		if _ea.Friends then
			_ea.Friends.react(_boe == "react1" and "❤️" or "🔥")
		end
	elseif _boe == "wizard" then
		if _ea.syncWizard then
			_ea.syncWizard()
		end
	end
end)




local _boj = false











;(function()
	local _bok = { list = {}, lyrics = {}, status = "Off" }
	_ea.Friends = _bok
	local _bol = "https://ntfy.sh/"
	local function _bom(_bon)
		local _boo, _bop = 2166136261, 5381
		for _boq = 1, #_bon do
			local _bor = _bon:byte(_boq)
			_boo = bit32.band(bit32.bxor(_boo, _bor) * 16777619, 0xFFFFFFFF)
			_bop = bit32.band(_bop * 33 + _bor, 0xFFFFFFFF)
		end
		return ("%08x%08x"):format(_boo, _bop)
	end
	local _bos = game.JobId
	local _bot = _bos ~= "" and ("lyrics3d-" .. _bom("room:" .. _bos)) or nil
	local function _bou(_bov)
		return _bom("who:" .. _bos .. ":" .. tostring(_bov.UserId)):sub(1, 12)
	end
	local _bow = _bou(_o)
	_bok.topic, _bok.idOf = _bot, _bou
	local _box = _NF("Folder", { Name = "Lyrics3D_Friends", Parent = _p })
	_D:give(_box)
	local function _boy()
		return DateTime.now().UnixTimestampMillis
	end

	
	local _boz, _boA, _boB, _boC, _boD = 0, nil, nil, 0, 0
	local function _boE(_boF)
		task.spawn(function()
			pcall(_ej.http, "POST", _bol .. _bot, { ["Content-Type"] = "text/plain" }, _j:JSONEncode(_boF))
		end)
	end
	local function _boG()
		local _boH = _dT.song()
		if not _boH then
			return nil
		end
		local _boI = type(_boH.artUrl) == "string" and _boH.artUrl:sub(1, 24) == "https://i.scdn.co/image/" and #_boH.artUrl < 120 and _boH.artUrl or nil
		return {
			v = 1, id = _bow, t = tostring(_boH.title or ""):sub(1, 100), a = tostring(_boH.mainArtist or _boH.artist or ""):sub(1, 100),
			d = math.floor(_dT.duration() * 10) / 10, p = math.floor(_dT.time() * 100) / 100, pl = _dT.playing and true or false, at = _boy(),
			u = _boH.spotify and type(_boH.trackId) == "string" and _boH.trackId:match("^%w+$") and ("spotify:track:" .. _boH.trackId) or nil,
			rb = (tonumber(_boH.assetId) or 0) > 0 and tonumber(_boH.assetId) or nil, img = _boI,
		}
	end
	function _bok.sendOff()
		if _bot and _boA ~= "off" then
			_boA = "off"
			_boE({ v = 1, id = _bow, off = true, at = _boy() })
		end
	end
	local function _boJ()
		local _boK = _boG()
		local _boL = _boK and (_boK.t .. "|" .. _boK.a) or "none"
		local _boM = os.clock()
		
		local _boN = _boC + (_boB and (_boM - _boD) or 0)
		local _boO = _boL ~= _boA or (_boK and _boK.pl ~= _boB) or (_boK and math.abs(_boK.p - _boN) > 2.5)
		if (_boO and _boM - _boz > 2) or _boM - _boz > 25 then
			_boz, _boA, _boD = _boM, _boL, _boM
			_boB, _boC = _boK and _boK.pl or false, _boK and _boK.p or 0
			_boE(_boK or { v = 1, id = _bow, off = true, at = _boy() })
		end
	end

	
	local function _boP(_boQ)
		for _boR, _boS in _e:GetPlayers() do
			if _boS ~= _o and _bou(_boS) == _boQ then
				return _boS
			end
		end
	end
	local function _boT(_boU, _boV, _boW)
		local _boX = _boU .. "|" .. _boV
		if _bok.lyrics[_boX] ~= nil then
			return
		end
		_bok.lyrics[_boX] = false
		task.spawn(function()
			local _boY, _boZ = nil, math.huge
			for _bpa, _bpb in searchLrclib("track_name=" .. _gF(_boU) .. (_boV ~= "" and ("&artist_name=" .. _gF(_boV)) or "")) do
				if type(_bpb) == "table" and type(_bpb.syncedLyrics) == "string" and _bpb.syncedLyrics ~= "" then
					local _bpc = (_boW and _boW > 0 and tonumber(_bpb.duration)) and math.abs(tonumber(_bpb.duration) - _boW) or 500
					if _bpc < _boZ then
						_boY, _boZ = _bpb.syncedLyrics, _bpc
					end
				end
			end
			if _boY then
				local _bpd, _bpe = pcall(_dV.parse, _boY)
				_bok.lyrics[_boX] = _bpd and _bpe or false
			end
		end)
	end
	local function _bpf(_bpg)
		local _bph, _bpi = pcall(_j.JSONDecode, _j, _bpg)
		if not _bph or type(_bpi) ~= "table" or _bpi.event ~= "message" or type(_bpi.message) ~= "string" or #_bpi.message > 2000 then
			return
		end
		local _bpj, _bpk = pcall(_j.JSONDecode, _j, _bpi.message)
		if not _bpj or type(_bpk) ~= "table" or _bpk.v ~= 1 or type(_bpk.id) ~= "string" or _bpk.id == _bow then
			return
		end
		local _bpl = _boP(_bpk.id)
		if not _bpl then
			return
		end
		local _bpm = tonumber(_bpk.at) or _boy()
		local _bpn = _bok.list[_bpk.id]
		if _bpn and _bpn.at > _bpm then
			return 
		end
		if _bpk.off then
			_bok.list[_bpk.id] = nil
			return
		end
		if type(_bpk.r) == "string" then
			if _bok.EMOJI[_bpk.r] then
				_bok.float(_bpl, _bpk.r)
			end
			return
		end
		local _bpo, _bpp = tostring(_bpk.t or ""):sub(1, 100), tostring(_bpk.a or ""):sub(1, 100)
		local _bpq, _bpr = tonumber(_bpk.p) or 0, tonumber(_bpk.d) or 0
		if _bpo == "" or _bpq ~= _bpq or _bpr ~= _bpr then
			return
		end
		local _bps = type(_bpk.u) == "string" and _bpk.u:match("^spotify:track:%w+$") or nil
		local _bpt = type(_bpk.img) == "string" and _bpk.img:sub(1, 24) == "https://i.scdn.co/image/" and #_bpk.img < 120 and _bpk.img:match("^[%w%.:/_%-]+$") or nil
		local _bpu = tonumber(_bpk.rb)
		_bok.list[_bpk.id] = {
			player = _bpl, title = _bpo, artist = _bpp, d = _bpr, p = _bpq, playing = _bpk.pl == true, at = _bpm, seen = os.clock(),
			u = _bps, img = _bpt, rb = _bpu and _bpu > 0 and _bpu < 1e15 and math.floor(_bpu) or nil,
		}
		_boT(_bpo, _bpp, _bpr)
	end

	local _bpv
	local function _bpw()
		if _bpv then
			pcall(function()
				_bpv:Close()
			end)
			_bpv = nil
		end
	end
	_D:give(_bpw)
	local _bpz = (function()
		local _bpx, _bpy = pcall(function()
			return getfenv(0).WebSocket
		end)
		return _bpx and type(_bpy) == "table" and _bpy or nil
	end)()
	local _bpA = 0
	local function _bpB()
		
		if _bpz then
			local _bpC, _bpD = pcall(_bpz.connect, "wss://ntfy.sh/" .. _bot .. "/ws?since=2m")
			if _bpC and _bpD then
				_bpv = _bpD
				_bpA = os.clock()
				_bpD.OnMessage:Connect(function(_bpE)
					_bpA = os.clock()
					if _dO.friendsView then
						_bpf(_bpE)
					end
				end)
				pcall(function()
					_bpD.OnClose:Connect(function()
						if _bpv == _bpD then
							_bpv = nil
						end
					end)
				end)
				return true
			end
		end
		return false
	end
	local _bpF = "2m"
	local function _bpG()
		local _bpH, _bpI = _ej.http("GET", _bol .. _bot .. "/json?poll=1&since=" .. _bpF, {}, nil)
		if _bpH == 200 and type(_bpI) == "string" then
			for _bpJ in _bpI:gmatch("[^\n]+") do
				_bpf(_bpJ)
				local _bpK, _bpL = pcall(_j.JSONDecode, _j, _bpJ)
				if _bpK and type(_bpL) == "table" and type(_bpL.id) == "string" then
					_bpF = _bpL.id
				end
			end
		end
	end

	
	local _bpM = {}
	local function _bpN(_bpO, _bpP)
		local _bpQ = _bpM[_bpO]
		if _bpQ and _bpQ.gui.Parent then
			return _bpQ
		end
		local _bpR = _NF("BillboardGui", { Name = "Listener", Size = UDim2.fromOffset(300, 150), StudsOffset = Vector3.new(0, 4.6, 0), LightInfluence = 0, ResetOnSpawn = false, Parent = _box })
		
		local _bpS = _NF("Frame", { BackgroundColor3 = _cJ.bg, BackgroundTransparency = 1, Size = UDim2.fromOffset(250, 72), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Parent = _bpR })
		_NP(_bpS, 14)
		local _bpT = _NF("UIStroke", { Color = _cJ.stroke, Transparency = 1, Parent = _bpS })
		local _bpU = _NF("ImageLabel", { BackgroundColor3 = _cJ.panel2, BackgroundTransparency = 1, ImageTransparency = 1, Size = UDim2.fromOffset(56, 56), Position = UDim2.fromOffset(8, 8), ScaleType = Enum.ScaleType.Crop, Parent = _bpS })
		_NP(_bpU, 10)
		local _bpV = _PP({ Text = "", FontFace = _cO, TextSize = 14, TextTransparency = 1, Size = UDim2.new(1, -80, 0, 18), Position = UDim2.fromOffset(72, 9), Parent = _bpS })
		local _bpW = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, TextTransparency = 1, Size = UDim2.new(1, -80, 0, 14), Position = UDim2.fromOffset(72, 28), Parent = _bpS })
		local _bpX = _NF("Frame", { BackgroundColor3 = _cJ.panel3, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, -84, 0, 4), Position = UDim2.fromOffset(72, 52), Parent = _bpS })
		local _bpY = _NF("Frame", { BackgroundColor3 = _dJ, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _bpX })
		local _bpZ = _PP({
			Text = "", FontFace = _cO, TextSize = 20, TextColor3 = _dJ, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Bottom, Size = UDim2.new(1, 0, 1, -16), Parent = _bpR,
		})
		_NF("UIStroke", { Thickness = 1.5, Transparency = 0.4, Color = Color3.new(0, 0, 0), Parent = _bpZ })
		local _bqa = _PP({ Text = "", FontFace = _cN, TextSize = 12, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 15), Position = UDim2.new(0, 0, 1, -15), Parent = _bpR })
		_NF("UIStroke", { Thickness = 1, Transparency = 0.5, Color = Color3.new(0, 0, 0), Parent = _bqa })
		_bpQ = { gui = _bpR, line = _bpZ, song = _bqa, card = { f = _bpS, stroke = _bpT, art = _bpU, title = _bpV, artist = _bpW, bar = _bpX, fill = _bpY }, cardA = 0 }
		_bpM[_bpO] = _bpQ
		return _bpQ
	end
	local function _bqb()
		for _bqc, _bqd in _bpM do
			_bqd.gui:Destroy()
			_bpM[_bqc] = nil
		end
	end
	local function _bqe()
		local _bqf = workspace.CurrentCamera
		local _bqg = _boy()
		for _bqh, _bqi in _bok.list do
			local _bqj = _bqi.player
			local _bqk = _bqj.Parent and _bqj.Character
			local _bql = _bqk and _bqk:FindFirstChild("Head")
			
			if not _bqj.Parent or os.clock() - _bqi.seen > 70 then
				_bok.list[_bqh] = nil
				continue
			end
			local _bqm = _bpN(_bqh, _bqj)
			_bqm.gui.Adornee = _bql
			_bqm.gui.MaxDistance = _dO.friendsRange
			_bqm.gui.Enabled = _bql ~= nil and _bqf ~= nil
			local _bqn = _bqi.p + (_bqi.playing and math.max(0, (_bqg - _bqi.at) / 1000) or 0)
			local _bqo = _bok.lyrics[_bqi.title .. "|" .. _bqi.artist]
			local _bqp = ""
			if _bqo and _bqi.playing then
				for _bqq, _bqr in _bqo.lines do
					if _bqr.s <= _bqn then
						_bqp = _bqr.text
					else
						break
					end
				end
			end
			_bqm.line.Text = _bqp ~= "" and _cc.show(_bqp, false) or ""
			_bqm.song.Text = (_bok.follow == _bqh and "↪ following · " or "") .. (_bqi.playing and "♪ " or "❚❚ ") .. _bqi.title .. (_bqi.artist ~= "" and (" – " .. _bqi.artist) or "")
			
			local _bqs = false
			if _bql and _bqf then
				local _bqt = _bql.Position - _bqf.CFrame.Position
				_bqs = _bqt.Magnitude < _dO.friendsRange and _bqf.CFrame.LookVector:Dot(_bqt.Unit) > 0.985
			end
			if _bqs then
				_bqi.gazeAt = _bqi.gazeAt or os.clock()
			else
				_bqi.gazeAt = nil
			end
			local _bqu = (_bqi.gazeAt and os.clock() - _bqi.gazeAt > 0.8) and 1 or 0
			_bqm.cardA += (_bqu - _bqm.cardA) * 0.25
			local _bqv = _bqm.cardA < 0.02 and 0 or _bqm.cardA
			local _bqw = _bqm.card
			_bqw.f.BackgroundTransparency = 1 - _bqv * 0.92
			_bqw.stroke.Transparency = 1 - _bqv * 0.6
			_bqw.title.TextTransparency, _bqw.artist.TextTransparency = 1 - _bqv, 1 - _bqv
			_bqw.bar.BackgroundTransparency, _bqw.fill.BackgroundTransparency = 1 - _bqv, 1 - _bqv
			_bqw.art.BackgroundTransparency = 1 - _bqv
			if _bqv > 0 then
				_bqw.title.Text = _bqi.title
				_bqw.artist.Text = _bqi.artist
				_bqw.fill.Size = UDim2.fromScale(_bqi.d > 0 and _X(_bqn / _bqi.d) or 0, 1)
				local _bqx = _bqi.img and _bok.cover(_bqi.img)
				_bqw.art.Image = _bqx or ""
				_bqw.art.ImageTransparency = _bqx and (1 - _bqv) or 1
			end
		end
		for _bqy, _bqz in _bpM do
			if not _bok.list[_bqy] then
				_bqz.gui:Destroy()
				_bpM[_bqy] = nil
			end
		end
	end

	
	local _bqA = {}
	function _bok.cover(_bqB)
		local _bqC = _bqA[_bqB]
		if _bqC ~= nil then
			return _bqC or nil
		end
		_bqA[_bqB] = false
		if _O.localAudio then
			task.spawn(function()
				local _bqD, _bqE = _ej.http("GET", _bqB)
				if _bqD == 200 and type(_bqE) == "string" and #_bqE > 100 and #_bqE < 2e6 then
					ensureDir(_ej.CACHE_DIR)
					local _bqF = _ej.CACHE_DIR .. "/f_" .. _bom(_bqB):sub(1, 10) .. ".jpg"
					if pcall(_O.write, _bqF, _bqE) then
						_bqA[_bqB] = _eh.asset(_bqF) or false
					end
				end
			end)
		end
		return nil
	end

	
	_bok.EMOJI = { ["❤️"] = true, ["🔥"] = true, ["😂"] = true, ["👏"] = true, ["😭"] = true, ["✨"] = true }
	function _bok.float(_bqG, _bqH)
		local _bqI = _bqG.Character and _bqG.Character:FindFirstChild("Head")
		if not _bqI then
			return
		end
		local _bqJ = (math.random() - 0.5) * 2
		local _bqK = _NF("BillboardGui", { Size = UDim2.fromOffset(56, 56), StudsOffset = Vector3.new(_bqJ, 3, 0), LightInfluence = 0, AlwaysOnTop = true, MaxDistance = _dO.friendsRange, Adornee = _bqI, Parent = _box })
		local _bqL = _PP({ Text = _bqH, TextSize = 40, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bqK })
		task.spawn(function()
			local _bqM = os.clock()
			while os.clock() - _bqM < 2.2 and _bqK.Parent do
				local _bqN = (os.clock() - _bqM) / 2.2
				_bqK.StudsOffset = Vector3.new(_bqJ + math.sin(_bqN * 9) * 0.3, 3 + _bqN * 5, 0)
				_bqL.TextTransparency = _bqN < 0.6 and 0 or (_bqN - 0.6) / 0.4
				_bqL.TextSize = 40 * (_bqN < 0.12 and (0.5 + _bqN / 0.12 * 0.6) or 1.1 - _bqN * 0.2)
				task.wait()
			end
			_bqK:Destroy()
		end)
	end
	local _bqO = 0
	function _bok.react(_bqP)
		if os.clock() - _bqO < 1.2 then
			return
		end
		_bqO = os.clock()
		_bok.float(_o, _bqP)
		if _dO.friendsView and _bot then
			_boE({ v = 1, id = _bow, r = _bqP, at = _boy() })
		else
			_ea.toast("Turn on Friends' view so other listeners see your reactions")
		end
	end

	
	
	_bok.follow = nil
	local _bqQ = 0
	local function _bqR()
		local _bqS = _bok.follow and _bok.list[_bok.follow]
		if not _bqS then
			return
		end
		if os.clock() - _bqQ < 3 then
			return
		end
		local _bqT = _bqS.p + (_bqS.playing and math.max(0, (_boy() - _bqS.at) / 1000) or 0)
		local _bqU = _dT.song()
		local _bqV
		if _bqS.u then
			_bqV = _ej.active and _bqU and _bqU.trackId and ("spotify:track:" .. _bqU.trackId) == _bqS.u
		elseif _bqS.rb then
			_bqV = _bqU and _bqU.assetId == _bqS.rb
		else
			_bqV = _bqU and normName(_bqU.title) == normName(_bqS.title)
		end
		if not _bqV then
			_bqQ = os.clock() + 2
			if _bqS.u then
				if not _ej.connected() then
					_ea.toast("They're playing on Spotify. Log in to Spotify to follow along.")
					_bok.follow = nil
					return
				end
				if not _ej.active then
					_ex("spotifyMode", true)
				end
				task.spawn(function()
					_ej.playUri(_bqS.u)
					task.wait(1.5)
					_dT.seek(_bqT + 1.5)
				end)
			else
				local _bqW
				for _bqX, _bqY in _dR.songs do
					if (_bqS.rb and _bqY.assetId == _bqS.rb) or normName(_bqY.title) == normName(_bqS.title) then
						_bqW = _bqY
						break
					end
				end
				if _bqW then
					_dT.load(_bqW, true)
					task.delay(1, function()
						_dT.seek(_bqT + 1)
					end)
				else
					_ea.toast("You don't have \"" .. _bqS.title .. "\" in your songs, so you can't follow this one.")
					_bok.follow = nil
				end
			end
			return
		end
		if _bqS.playing ~= _dT.playing then
			_bqQ = os.clock()
			if _bqS.playing then
				_dT.play()
			else
				_dT.pause()
			end
		elseif _bqS.playing and math.abs(_dT.time() - _bqT) > 1.5 then
			_bqQ = os.clock()
			_dT.seek(_bqT)
		end
	end

	
	task.spawn(function()
		local _bqZ = false
		local _bra = 0
		while _x.alive do
			task.wait(0.2)
			if not _bot then
				_bok.status = "Needs a live server (not in Studio)"
				continue
			end
			if not _dO.friendsView then
				if _bqZ then
					_bqZ = false
					_bok.follow = nil
					_bok.sendOff()
					_bpw()
					table.clear(_bok.list)
					_bqb()
				end
				_bok.status = "Off"
				continue
			end
			if not _bqZ then
				_bqZ = true
				_boA, _boz = nil, 0
			end
			
			if _bpz and (not _bpv or os.clock() - _bpA > 120) then
				_bpw()
				if not _bpB() then
					task.wait(5)
				end
			elseif not _bpz and os.clock() - _bra > 8 then
				_bra = os.clock()
				task.spawn(_bpG)
			end
			_boJ()
			_bqe()
			if _bok.follow then
				if not _bok.list[_bok.follow] then
					_bok.follow = nil
					_ea.toast("Stopped following: they left or stopped sharing")
				else
					_bqR()
				end
			end
			local _brb = 0
			for _brc in _bok.list do
				_brb += 1
			end
			_bok.status = _brb == 0 and "On · no other listeners here yet" or ("On · " .. _brb .. (_brb == 1 and " listener" or " listeners") .. " in this server")
		end
	end)
	_D:give(function()
		if _dO.friendsView then
			_bok.sendOff()
		end
	end)

	
	_Tq(sePage, "Friends' view")
	_Ud(sePage, "Friends' view", "friendsView", "See the lyrics of other players near you who also run Lyrics3D with this on, above their heads. They see yours too.")
	_Up(sePage, "How far away", "friendsRange", 20, 300, 10, function(_brd)
		return _brd .. " studs"
	end)
	local _bre = _Tl(sePage, 34)
	local _brf = _PP({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _bre })
	_Tx(sePage, "When it's on, your song name, artist, where you are in it, and its Spotify link or audio id and cover link are sent to ntfy.sh (a free public relay) about every 25 s and when you react, with an id only players in this server can match to you. No name or settings are sent, and nothing is sent while it's off.", _cJ.dim)
	
	local _brg = _Tl(sePage, 46)
	_PP({ Text = "React", FontFace = _cN, Size = UDim2.fromOffset(70, 46), Position = UDim2.fromOffset(12, 0), Parent = _brg })
	local _brh = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -90, 1, 0), Position = UDim2.fromOffset(80, 0), Parent = _brg })
	_NF("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 6), Parent = _brh })
	for _bri, _brj in { "❤️", "🔥", "😂", "👏", "😭", "✨" } do
		_PV({ Text = _brj, TextSize = 18, Size = UDim2.fromOffset(36, 32), Radius = 16, Parent = _brh }, function()
			_bok.react(_brj)
		end)
	end
	
	local _brk = _NF("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tc(), Parent = sePage })
	_NF("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _brk })
	local _brl = {}
	task.spawn(function()
		while _x.alive do
			task.wait(1)
			if not _QX.Visible then
				continue
			end
			for _brm, _brn in _brl do
				if not _bok.list[_brm] then
					_brn.row:Destroy()
					_brl[_brm] = nil
				end
			end
			for _bro, _brp in _bok.list do
				local _brq = _brl[_bro]
				if not _brq then
					local _brr = _Tl(_brk, 40)
					local _brs = _PP({ Text = "", TextSize = 12, Size = UDim2.new(1, -120, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _brr })
					local _brt = _PV({ Text = "", TextSize = 12, Size = UDim2.fromOffset(94, 26), Position = UDim2.new(1, -102, 0.5, -13), Parent = _brr }, function()
						_bok.follow = _bok.follow ~= _bro and _bro or nil
						_ea.toast(_bok.follow and ("Following " .. _brp.player.DisplayName) or "Stopped following")
					end)
					_brq = { row = _brr, lbl = _brs, fb = _brt }
					_brl[_bro] = _brq
				end
				_brq.lbl.Text = _brp.player.DisplayName .. "   ♪ " .. _brp.title .. (_brp.artist ~= "" and (" – " .. _brp.artist) or "")
				local _bru = _bok.follow == _bro
				_brq.fb.Text = _bru and "Following" or "Follow"
				_PR(_brq.fb, _bru and _cJ.accent or _cJ.panel2, _bru and _cJ.accentHi or nil)
			end
		end
	end)
	task.spawn(function()
		while _x.alive do
			_brf.Text = "Status: " .. _bok.status
			task.wait(1)
		end
	end)
end)()



;(function()
	local _brv, _brw, _brx, _bry = 0, os.clock(), 0, 0
	_E(_f.RenderStepped, function()
		_brv += 1
		local _brz = os.clock()
		if _brz - _brw < 2 then
			return
		end
		local _brA = _brv / (_brz - _brw)
		_brv, _brw = 0, _brz
		if not _dO.autoQuality then
			_dZ.quality = 1
			return
		end
		local _brB = _dZ.quality
		if _brA < 24 then
			_brx += 1
			_bry = 0
			if _brx >= 2 and _brB > 0.25 then
				_dZ.quality = 0.25
			end
		elseif _brA < 38 then
			_brx += 1
			_bry = 0
			if _brx >= 2 and _brB > 0.5 then
				_dZ.quality = 0.5
			end
		elseif _brA > 52 then
			_brx = 0
			_bry += 1
			if _bry >= 3 and _brB < 1 then
				_dZ.quality = math.min(1, _brB * 2)
				_bry = 0
			end
		end
		if _dZ.quality ~= _brB then
			_ea.toast(_dZ.quality < _brB and "The game is lagging: fewer effects for now" or (_dZ.quality >= 1 and "Smooth again: all effects back" or "Bringing effects back"))
		end
	end)
end)()



;(function()
	local function _brC(_brD)
		return _ea.groupButtons and _ea.groupButtons[_brD]
	end
	local function _brE()
		local _brF = {
			{ get = function() return _QX end, title = "Welcome to Lyrics3D", text = "Synced lyrics in 3D all around you, for the songs you play. This tour takes about a minute. Press Next, or Skip any time." },
			{ get = function() return _ea.npPanel end, title = "Now Playing", text = "The cover with the line being sung on it, the seek bar, volume, ♡ like, and the controls." },
			{ get = function() return _Re end, title = "Sections", text = "Home, Connect, Music, Lyrics, Look and More. Click one to open it." },
			{ go = "Overview", get = function() return _SZ end, title = "Home", text = "Quick switches and sliders for what you change most: display, look, size, distance, height, sky and more." },
			{ go = "Spotify", get = function() return _brC("Connect") end, title = "Connect", text = "Link your Spotify once (about 2 minutes). Then the lyrics follow whatever you play in the Spotify app." },
			{ go = "Playlist", get = function() return _brC("Music") end, title = "Music", text = "Your own songs and Roblox audio IDs, plus Spotify search and your queue." },
			{ go = "Lyrics", get = function() return _brC("Lyrics") end, title = "Lyrics", text = "Display mode, animation style and timing. Lyrics early or late? Use the Sync wizard there, or tap ' when a line starts." },
			{ go = "Styles", get = function() return _brC("Look") end, title = "Look", text = "Fonts, colours, 3D text, skies and effects. UI theme (the last page) changes how this menu looks." },
			{ go = "Library", get = function() return _brC("More") end, title = "More", text = "Saved setups, share codes, hotkeys, Friends' view and other settings." },
			{ get = function() return searchWrap end, title = "Search", text = "Can't find something? Type here and it finds any setting." },
			{ get = function() return _QX end, title = "Keys", text = "Right Ctrl opens and closes this menu.   '   taps the timing.   ,   and   .   send reactions. Change keys in More › Tools & stats." },
		}
		if _ej.connected() then
			table.insert(_brF, { go = "Overview", get = function() return _QX end, title = "You're all set", text = "Spotify is connected. Play something and enjoy!" })
		else
			table.insert(_brF, { go = "Spotify", get = function() return _SZ end, title = "Last step: connect Spotify", text = "Follow the 6 steps on this page. You only do it once." })
		end
		return _brF
	end
	local _brG
	function _ea.startTour()
		if _brG then
			_brG:Destroy()
		end
		_ea.setOpen(true)
		local _brH = _brE()
		_brG = _NF("Frame", { Name = "Tour", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 200, Parent = _QV })
		local _brI = _NF("Frame", { BackgroundTransparency = 1, ZIndex = 201, Parent = _brG })
		_NP(_brI, 18)
		_NF("UIStroke", { Color = _cJ.accentHi, Thickness = 2.5, Parent = _brI })
		local _brJ = _NF("Frame", { BackgroundColor3 = _cJ.pillOn, Size = UDim2.fromOffset(300, 136), ZIndex = 202, Parent = _brG })
		_NP(_brJ, 14)
		local _brK = _PP({ Text = "", FontFace = _cO, TextSize = 15, TextColor3 = _cJ.pillOnText, ZIndex = 203, Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 10), Parent = _brJ })
		local _brL = _PP({ Text = "", TextSize = 12, TextColor3 = _cJ.pillOnText, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, ZIndex = 203, Size = UDim2.new(1, -24, 0, 62), Position = UDim2.fromOffset(12, 32), TextYAlignment = Enum.TextYAlignment.Top, Parent = _brJ })
		local _brM = _PP({ Text = "", TextSize = 11, TextColor3 = _cJ.pillOnText, TextTransparency = 0.4, ZIndex = 203, Size = UDim2.fromOffset(60, 28), Position = UDim2.new(0, 12, 1, -36), Parent = _brJ })
		local _brN = 0
		local function _brO()
			if _brG then
				_brG:Destroy()
				_brG = nil
			end
			_ex("tourDone", true)
			
			if not _ej.connected() then
				_ea.openTab("Spotify")
				_ea.toast("Next: connect your Spotify (6 short steps)")
			end
		end
		local _brP
		local function _brQ()
			_brN += 1
			local _brR = _brH[_brN]
			if not _brR then
				_brO()
				return
			end
			if _brR.go then
				_ea.openTab(_brR.go)
			end
			task.wait(0.06)
			if not _brG then
				return
			end
			local _brS = _brR.get() or _QX
			local _brT = _brS.AbsolutePosition - _QV.AbsolutePosition
			local _brU = _brS.AbsoluteSize
			_brI.Position = UDim2.fromOffset(_brT.X - 4, _brT.Y - 4)
			_brI.Size = UDim2.fromOffset(_brU.X + 8, _brU.Y + 8)
			_brK.Text = _brR.title
			_brL.Text = _brR.text
			_brM.Text = _brN .. " / " .. #_brH
			_brP.Text = _brN == #_brH and "Done" or "Next"
			
			local _brV = _QV.AbsoluteSize
			local _brW, _brX = 300, 136
			local _brY, _brZ = _brT.X + _brU.X + 14, _brT.Y
			if _brY + _brW > _brV.X then
				_brY = _brT.X - _brW - 14
			end
			if _brY < 0 then
				_brY, _brZ = _brT.X + 14, _brT.Y + _brU.Y + 10
			end
			if _brZ + _brX > _brV.Y then
				_brZ = _brT.Y + _brU.Y - _brX - 14
			end
			_brJ.Position = UDim2.fromOffset(math.clamp(_brY, 6, _brV.X - _brW - 6), math.clamp(_brZ, 6, _brV.Y - _brX - 6))
		end
		_brP = _PV({ Text = "Next", TextSize = 12, Size = UDim2.fromOffset(70, 28), Position = UDim2.new(1, -82, 1, -38), BackgroundColor3 = _cJ.accent, TextColor3 = _dJ, ZIndex = 203, Parent = _brJ }, function()
			task.spawn(_brQ)
		end)
		_PV({ Text = "Skip", TextSize = 12, Size = UDim2.fromOffset(56, 28), Position = UDim2.new(1, -144, 1, -38), BackgroundColor3 = _cJ.panel3, ZIndex = 203, Parent = _brJ }, _brO)
		task.spawn(_brQ)
	end
	_D:give(function()
		if _brG then
			_brG:Destroy()
		end
	end)
	
	task.spawn(function()
		task.wait(2)
		if _x.alive and not _dO.tourDone then
			_ea.startTour()
		end
	end)
end)()

;(function()
	local _bsa
	function _ea.syncWizard()
		if _bsa then
			return
		end
		local _bsb = _dT.song()
		if not _bsb or #_bsb.parsed.lines == 0 then
			_ea.toast("Play a song that has lyrics first")
			return
		end
		local _bsc = _dW.songKey(_bsb)
		if not _bsc then
			_ea.toast("Pick a song first")
			return
		end
		_ea.setOpen(true)
		_bsa = _NF("Frame", { BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, Size = UDim2.fromScale(1, 1), ZIndex = 150, Parent = _QX })
		_NP(_bsa, 22)
		local _bsd = _NF("Frame", { BackgroundColor3 = _cJ.panel, Size = UDim2.fromOffset(360, 250), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 151, Parent = _bsa })
		_NP(_bsd, 18)
		_NS(_bsd, _cJ.stroke, 1, 0.3)
		_PP({ Text = "Sync wizard", FontFace = _cO, TextSize = 20, ZIndex = 152, Size = UDim2.new(1, -32, 0, 26), Position = UDim2.fromOffset(16, 14), Parent = _bsd })
		local _bse = _PP({
			Text = "Tap the moment each new line starts (Space or the button). 15 seconds.", TextSize = 12, TextColor3 = _cJ.sub, TextWrapped = true,
			ZIndex = 152, Size = UDim2.new(1, -32, 0, 34), Position = UDim2.fromOffset(16, 42), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bsd,
		})
		local _bsf = _PP({ Text = "", FontFace = _cO, TextSize = 14, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 152, Size = UDim2.new(1, -32, 0, 20), Position = UDim2.fromOffset(16, 80), Parent = _bsd })
		local _bsg
		local _bsh, _bsi, _bsj = 0, nil, false
		local _bsk = game:GetService("ContextActionService")
		local function _bsl()
			pcall(_bsk.UnbindAction, _bsk, "Lyrics3D_WizardTap")
			if _bsa then
				_bsa:Destroy()
				_bsa = nil
			end
		end
		local function _bsm()
			if _bsj then
				return
			end
			if not _bsi then
				_bsi = os.clock()
				_dW.taps[_bsc] = {}
				if not _dT.playing then
					_dT.play()
				end
			end
			_bsh += 1
			_dW.tap()
			_bsg.Text = "TAP  (" .. _bsh .. ")"
			_Od(_bsg, 0.05, { Size = UDim2.fromOffset(196, 64) })
			task.delay(0.06, function()
				if _bsg.Parent then
					_Od(_bsg, 0.15, { Size = UDim2.fromOffset(200, 68) })
				end
			end)
		end
		_bsg = _PV({ Text = "TAP to start", FontFace = _cO, TextSize = 20, Size = UDim2.fromOffset(200, 68), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 108), Radius = 34, BackgroundColor3 = _cJ.accent, TextColor3 = _dJ, ZIndex = 152, Parent = _bsd }, _bsm)
		local _bsn = _NF("Frame", { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, -32, 0, 4), Position = UDim2.fromOffset(16, 190), ZIndex = 152, Parent = _bsd })
		local _bso = _NF("Frame", { BackgroundColor3 = _cJ.accentHi, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), ZIndex = 153, Parent = _bsn })
		local _bsp = _PV({ Text = "Cancel", TextSize = 12, Size = UDim2.fromOffset(80, 28), Position = UDim2.new(1, -96, 1, -40), ZIndex = 152, Parent = _bsd }, _bsl)
		
		_bsk:BindActionAtPriority("Lyrics3D_WizardTap", function(_bsq, _bsr)
			if _bsr == Enum.UserInputState.Begin then
				_bsm()
			end
			return Enum.ContextActionResult.Sink
		end, false, 3000, Enum.KeyCode.Space)
		task.spawn(function()
			while _bsa and not _bsj do
				task.wait(0.05)
				local _bss = _dW.index
				local _bst = _bss and _bsb.parsed.lines[_bss]
				_bsf.Text = _bst and _cc.show(_bst.text, false) or "♪"
				if _bsi then
					local _bsu = (os.clock() - _bsi) / 15
					_bso.Size = UDim2.fromScale(_X(_bsu), 1)
					if _bsu >= 1 then
						_bsj = true
						pcall(_bsk.UnbindAction, _bsk, "Lyrics3D_WizardTap")
						local _bsv = _dO.songOffsets[_bsc] or 0
						local _bsw = _dW.songRate(_bsb)
						if _bsh == 0 then
							_bse.Text = "No taps, so nothing changed."
						else
							_bse.Text = ("Done: %d taps. Lyrics now %s%s for this song."):format(
								_bsh, math.abs(_bsv) < 0.01 and "on time" or ("%.2fs %s"):format(math.abs(_bsv), _bsv > 0 and "earlier" or "later"),
								math.abs(_bsw - 1) > 0.001 and (", speed %.3fx"):format(_bsw) or "")
						end
						_bsg.Text = "Again"
						_bsg.Visible = true
						_bsp.Text = "Done"
						_bsf.Text = ""
						_eb.schedule()
						_ep("songsync")
					end
				end
			end
		end)
		_D:give(_bsl)
		
		_bsg.MouseButton1Click:Connect(function()
			if _bsj then
				_bsl()
				task.defer(_ea.syncWizard)
			end
		end)
	end
end)()



;(function()
	local _bsx = {
		Midnight = {
			bg = _bF(17, 16, 23), side = _bF(22, 21, 30), panel = _bF(29, 28, 39), panel2 = _bF(39, 37, 51), panel3 = _bF(60, 57, 76), stroke = _bF(50, 48, 64),
			text = _bF(242, 240, 250), sub = _bF(170, 166, 190), dim = _bF(112, 108, 132), accent = _bF(139, 92, 246), accentHi = _bF(176, 146, 255), accentDim = _bF(52, 40, 92),
			pillOn = _bF(238, 235, 250), pillOnText = _bF(24, 22, 34), winA = _bF(26, 23, 38), winB = _bF(13, 12, 18), npA = _bF(24, 22, 33), npB = _bF(14, 13, 19),
		},
		Light = {
			bg = _bF(244, 243, 248), side = _bF(232, 230, 240), panel = _bF(254, 254, 255), panel2 = _bF(236, 234, 243), panel3 = _bF(212, 208, 225), stroke = _bF(218, 215, 229),
			text = _bF(28, 26, 38), sub = _bF(86, 82, 104), dim = _bF(138, 134, 156), accent = _bF(124, 77, 240), accentHi = _bF(150, 110, 255), accentDim = _bF(224, 213, 255),
			pillOn = _bF(30, 28, 40), pillOnText = _bF(250, 249, 255), winA = _bF(250, 248, 255), winB = _bF(234, 232, 242), npA = _bF(250, 249, 255), npB = _bF(230, 228, 240),
		},
		Sakura = {
			bg = _bF(28, 18, 26), side = _bF(36, 22, 33), panel = _bF(46, 28, 42), panel2 = _bF(60, 37, 55), panel3 = _bF(88, 55, 80), stroke = _bF(74, 46, 66),
			text = _bF(255, 238, 246), sub = _bF(226, 180, 205), dim = _bF(160, 120, 145), accent = _bF(255, 120, 175), accentHi = _bF(255, 165, 205), accentDim = _bF(100, 40, 72),
			pillOn = _bF(255, 232, 242), pillOnText = _bF(50, 20, 38), winA = _bF(48, 26, 42), winB = _bF(20, 12, 18), npA = _bF(44, 26, 40), npB = _bF(22, 13, 20),
		},
		Ocean = {
			bg = _bF(12, 20, 30), side = _bF(15, 26, 38), panel = _bF(20, 34, 50), panel2 = _bF(28, 46, 66), panel3 = _bF(45, 70, 98), stroke = _bF(36, 58, 82),
			text = _bF(232, 244, 255), sub = _bF(160, 190, 215), dim = _bF(100, 130, 158), accent = _bF(56, 170, 255), accentHi = _bF(120, 200, 255), accentDim = _bF(20, 62, 100),
			pillOn = _bF(225, 242, 255), pillOnText = _bF(10, 28, 44), winA = _bF(16, 36, 56), winB = _bF(8, 14, 22), npA = _bF(16, 32, 50), npB = _bF(9, 15, 24),
		},
		Mono = {
			bg = _bF(16, 16, 16), side = _bF(22, 22, 22), panel = _bF(30, 30, 30), panel2 = _bF(40, 40, 40), panel3 = _bF(62, 62, 62), stroke = _bF(52, 52, 52),
			text = _bF(240, 240, 240), sub = _bF(170, 170, 170), dim = _bF(110, 110, 110), accent = _bF(150, 150, 150), accentHi = _bF(200, 200, 200), accentDim = _bF(66, 66, 66),
			pillOn = _bF(240, 240, 240), pillOnText = _bF(20, 20, 20), winA = _bF(26, 26, 26), winB = _bF(12, 12, 12), npA = _bF(24, 24, 24), npB = _bF(13, 13, 13),
		},
	}
	_ea.THEMES = { "Midnight", "Light", "Sakura", "Ocean", "Mono" }
	local function _bsy(_bsz)
		return math.floor(_bsz.R * 255 + 0.5) .. "," .. math.floor(_bsz.G * 255 + 0.5) .. "," .. math.floor(_bsz.B * 255 + 0.5)
	end
	local function _bsA(_bsB)
		local function _bsC(_bsD)
			return _bsB[_bsy(_bsD)]
		end
		for _bsE, _bsF in _QV:GetDescendants() do
			local _bsG
			if _bsF:IsA("GuiObject") then
				_bsG = _bsC(_bsF.BackgroundColor3)
				if _bsG then
					_bsF.BackgroundColor3 = _bsG
				end
				if _bsF:IsA("TextLabel") or _bsF:IsA("TextButton") or _bsF:IsA("TextBox") then
					_bsG = _bsC(_bsF.TextColor3)
					if _bsG then
						_bsF.TextColor3 = _bsG
					end
					if _bsF:IsA("TextBox") then
						_bsG = _bsC(_bsF.PlaceholderColor3)
						if _bsG then
							_bsF.PlaceholderColor3 = _bsG
						end
					end
				elseif _bsF:IsA("ImageLabel") or _bsF:IsA("ImageButton") then
					_bsG = _bsC(_bsF.ImageColor3)
					if _bsG then
						_bsF.ImageColor3 = _bsG
					end
				elseif _bsF:IsA("ScrollingFrame") then
					_bsG = _bsC(_bsF.ScrollBarImageColor3)
					if _bsG then
						_bsF.ScrollBarImageColor3 = _bsG
					end
				end
				for _bsH, _bsI in { "BaseColor", "HoverColor" } do
					local _bsJ = _bsF:GetAttribute(_bsI)
					if typeof(_bsJ) == "Color3" then
						_bsG = _bsC(_bsJ)
						if _bsG then
							_bsF:SetAttribute(_bsI, _bsG)
						end
					end
				end
			elseif _bsF:IsA("UIStroke") then
				_bsG = _bsC(_bsF.Color)
				if _bsG then
					_bsF.Color = _bsG
				end
			elseif _bsF:IsA("UIGradient") then
				local _bsK, _bsL = {}, false
				for _bsM, _bsN in _bsF.Color.Keypoints do
					local _bsO = _bsC(_bsN.Value)
					_bsL = _bsL or _bsO ~= nil
					table.insert(_bsK, ColorSequenceKeypoint.new(_bsN.Time, _bsO or _bsN.Value))
				end
				if _bsL then
					_bsF.Color = ColorSequence.new(_bsK)
				end
			end
		end
	end
	local _bsP = nil
	function _ea.applyTheme()
		local _bsQ = _bsx[_dO.menuTheme] or _bsx.Midnight
		local _bsR = table.clone(_bsQ)
		
		local _bsS = (_dO.albumMenu and _ek.c1) or (_dO.menuAccentOn and _dO.menuAccent) or nil
		if _bsS then
			local _bsT, _bsU = _bsS:ToHSV()
			local _bsV = _dO.menuTheme == "Light"
			_bsR.accent = Color3.fromHSV(_bsT, math.clamp(_bsU, 0.45, 0.85), _bsV and 0.75 or 0.95)
			_bsR.accentHi = _bsR.accent:Lerp(_dJ, 0.3)
			_bsR.accentDim = _bsV and _bsR.accent:Lerp(_dJ, 0.78) or _bsR.accent:Lerp(Color3.new(0, 0, 0), 0.62)
		end
		local _bsW = ""
		for _bsX, _bsY in _bsR do
			_bsW ..= _bsX .. _bsy(_bsY)
		end
		if _bsW == _bsP then
			return
		end
		_bsP = _bsW
		local _bsZ = {}
		for _bta, _btb in _bsR do
			local _btc = _cJ[_bta]
			
			local _btd = typeof(_btc) == "Color3" and _bsy(_btc)
			if _btd and _btd ~= _bsy(_btb) and _btd ~= "255,255,255" and _btd ~= "0,0,0" then
				_bsZ[_btd] = _btb
			end
		end
		if next(_bsZ) then
			_bsA(_bsZ)
		end
		for _bte, _btf in _bsR do
			_cJ[_bte] = _btf
		end
	end
	_em("settings", function(_btg)
		if _btg == "menuTheme" or _btg == "albumMenu" or _btg == "menuAccentOn" or _btg == "menuAccent" then
			_ea.applyTheme()
		end
	end)
	_em("coverColors", function()
		if _dO.albumMenu then
			_ea.applyTheme()
		end
	end)
	task.defer(_ea.applyTheme)
	
	local _bth = _Tg("UITheme", "UI theme", "How this menu looks: theme, accent colour, see-through and size.")
	_Tq(_bth, "Theme")
	
	local function _bti(_btj)
		local function _btk(_btl)
			_btl = math.floor(_btl * 255 + 0.5)
			return _btl >= 128 and _btl - 1 or _btl + 1
		end
		return Color3.fromRGB(_btk(_btj.R), _btk(_btj.G), _btk(_btj.B))
	end
	local _btm = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = _Tc(), Parent = _bth })
	_NF("UIGridLayout", { CellSize = UDim2.new(1 / 3, -6, 0, 96), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _btm })
	for _btn, _bto in _ea.THEMES do
		local _btp = _bsx[_bto]
		local _btq = _NF("TextButton", { Text = "", AutoButtonColor = false, BackgroundColor3 = _bti(_btp.bg), LayoutOrder = _btn, Parent = _btm })
		_NP(_btq, 14)
		local _btr = _NF("UIStroke", { Color = _cJ.accentHi, Thickness = 2.5, Transparency = 1, Parent = _btq })
		local _bts = _NF("UIStroke", { Color = _bti(_btp.stroke), Thickness = 1, Parent = _NF("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = _btq }) })
		local _btt = _NF("Frame", { BackgroundColor3 = _bti(_btp.side), Size = UDim2.new(0, 18, 1, -16), Position = UDim2.fromOffset(8, 8), Parent = _btq })
		_NP(_btt, 6)
		local _btu = _NF("Frame", { BackgroundColor3 = _bti(_btp.pillOn), Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(3, 6), Parent = _btt })
		_NP(_btu, 4)
		local _btv = _NF("Frame", { BackgroundColor3 = _bti(_btp.panel), Size = UDim2.new(1, -42, 0, 26), Position = UDim2.fromOffset(32, 8), Parent = _btq })
		_NP(_btv, 6)
		local _btw = _NF("Frame", { BackgroundColor3 = _bti(_btp.accent), Size = UDim2.fromOffset(20, 11), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Parent = _btv })
		_NP(_btw, 6)
		_PP({ Text = "Aa", FontFace = _cO, TextSize = 12, TextColor3 = _bti(_btp.text), Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(6, 0), Parent = _btv })
		_PP({ Text = _bto, FontFace = _cO, TextSize = 13, TextColor3 = _bti(_btp.text), Size = UDim2.new(1, -42, 0, 18), Position = UDim2.new(0, 34, 1, -50), Parent = _btq })
		local _btx = _PP({ Text = "", TextSize = 10, TextColor3 = _bti(_btp.sub), Size = UDim2.new(1, -42, 0, 14), Position = UDim2.new(0, 34, 1, -30), Parent = _btq })
		_btq.MouseButton1Click:Connect(function()
			_ea.sound("tab")
			_ex("menuTheme", _bto)
		end)
		local function _bty()
			local _btz = _dO.menuTheme == _bto
			_btr.Transparency = _btz and 0 or 1
			_bts.Transparency = _btz and 1 or 0
			_btx.Text = _btz and "✓ in use" or "Click to use"
		end
		_TO("menuTheme", _bty)
		_bty()
	end
	_Tq(_bth, "Accent colour")
	_Ud(_bth, "Follow the album cover", "albumMenu", "The accent colour changes to match the cover of each song. Off: the theme's own colour (or yours, below).")
	_Ud(_bth, "Use my own accent colour", "menuAccentOn", "Pick the colour for buttons, switches and highlights yourself.")
	_Xt(_bth, "My accent colour", "menuAccent")
	_Tx(_bth, "When both are on, the album cover wins while a song with a cover plays.", _cJ.dim)
	_Tq(_bth, "Window")
	_Up(_bth, "See-through", "menuSeeThrough", 0, 0.6, 0.01, function(_btA)
		return math.floor(_btA * 100 + 0.5) .. "%"
	end)
	_Up(_bth, "Menu size", "uiScaleMul", 0.7, 1.3, 0.05, function(_btB)
		return math.floor(_btB * 100 + 0.5) .. "%"
	end)
	_Ud(_bth, "Blur behind menu", "menuBlur", "Softly blurs the world while this menu is open.")
	_Ud(_bth, "Menu sounds", "uiSounds", "Soft clicks when you hover, click, switch and open or close the menu.")
	_XR(_bth, {
		{ "Back to Midnight", function()
			_ex("menuTheme", "Midnight")
			_ex("albumMenu", false)
			_ex("menuAccentOn", false)
			_ex("menuSeeThrough", _dH.menuSeeThrough)
		end, width = 150 },
	})
	_TO("menuSeeThrough", function()
		local _btC = _dO.menuSeeThrough
		_QX.BackgroundTransparency = _btC
		if _ea.npPanel then
			_ea.npPanel.BackgroundTransparency = _btC
		end
		_Re.BackgroundTransparency = math.min(0.9, 0.1 + _btC * 0.8)
	end)
end)()

local function _btD()
	if _boj then
		return
	end
	_boj = true
	_x.alive = false
	_eb.saveNow()
	_eb.dead = true
	pcall(function()
		_eB:Stop()
	end)
	pcall(_ee.restore)
	_QS = nil
	_D:clean()
	for _btE, _btF in { _u, _G } do
		if _btF.__Lyrics3D_Cleanup == _btD then
			_btF.__Lyrics3D_Cleanup = nil
		end
	end
end
_u.__Lyrics3D_Cleanup = _btD
_G.__Lyrics3D_Cleanup = _btD


_u.__Lyrics3D_Modules = function()
	return { Player = _dT, Spotify = _ej, Sync = _dW, Extras = _ek, Parser = _dV, FX = _dZ, UI = _ea, S = _dO, setSetting = _ex, emit = _ep, Online = _ei, Playlist = _dU, Friends = _ea.Friends }
end
_u.__Lyrics3D_Debug = function()
	local _btG = _dT.song()
	return {
		spotifyActive = _ej.active, playing = _dT.playing, song = _btG and _btG.title,
		time = _dT.time(), syncTime = _dW.time, globalOffset = _dO.syncOffset, songOffset = _dW.songOffset(_btG),
		rtt = _ej.stats.rtt, err = _ej.stats.err, minRtt = _ej.minRtt,
		lines = _btG and #_btG.parsed.lines or 0,
	}
end
_D:give(function()
	_u.__Lyrics3D_Debug = nil
	_u.__Lyrics3D_Modules = nil
end)
_SN.MouseButton1Click:Connect(_btD)

_E(_e.PlayerRemoving, function(_btH)
	if _btH == _o then
		_btD()
	end
end)
_E(_o.CharacterAdded, function()
	
	_dX.resetView()
end)
_E(workspace:GetPropertyChangedSignal("CurrentCamera"), function()
	if workspace.CurrentCamera then
		_QW.Parent = workspace.CurrentCamera
	end
end)
if typeof(script) == "Instance" then
	_E(script.Destroying, _btD)
end




_eh.ensure()
do
	
	local _btI, _btJ = pcall(_eb.load)
	if not _btI then
		warn("[Lyrics3D] Could not read the saved settings: " .. tostring(_btJ))
	end
end
_eb.loading = true
_eh.scan()
if #_dR.songs == 0 then
	_dU.add({ assetId = 0, lyricsText = _dN })
end
_eb.loading = false


if _O.localAudio then
	task.spawn(function()
		while _x.alive do
			task.wait(4)
			if _x.alive and _dO.autoScan then
				local _btK = _eh.scan()
				if _btK > 0 and not _ej.active then
					_eu(("Added %d new song%s from your folder."):format(_btK, _btK == 1 and "" or "s"), _cJ.good)
				end
			end
		end
	end)
end
_eB.Volume = _dO.volume
for _btL, _btM in _TN do
	for _btN, _btO in _btM do
		_btO()
	end
end
_ea.refreshPreview()
if _dO.sky ~= "Off" then
	_ee.apply(_dO.sky)
end

_ea.restoreWindow()
_ea.openTab(_Td[_dO.uiTab] and _dO.uiTab ~= "Search" and _dO.uiTab or "Overview")
_ea.initSounds()
_QX.Visible = false
_ea.setOpen(true)
_ea.updateControls()
_ea.refreshPlaylist()
do
	local _btP = _dR.songs[1]
	for _btQ, _btR in _dR.songs do
		if _dO.lastSong ~= "" and (_btR.key == _dO.lastSong or tostring(_btR.assetId) == _dO.lastSong) then
			_btP = _btR
			break
		end
	end
	if _btP then
		_dT.load(_btP, false)
	end
end
if not _O.ok then
	_eu("Ready. Playlist lasts for this session (no file access here).", _cJ.sub)
elseif _O.localAudio and next(_dR.byPath) == nil then
	
	_eu("Drop mp3s into workspace/" .. _R .. " and they will appear in the Playlist tab.", _cJ.sub)
end
if _dO.spotifyMode then
	if _ej.connected() and _ej.available then
		_ej.setActive(true)
	else
		
		_ex("spotifyMode", false)
	end
end




local _btS = 0
local _btT = "Lyrics3D_Render"
pcall(_f.UnbindFromRenderStep, _f, _btT)
_D:give(function()
	pcall(_f.UnbindFromRenderStep, _f, _btT)
end)
_f:BindToRenderStep(_btT, Enum.RenderPriority.Camera.Value + 1, function(_btU)
	if not _x.alive then
		return
	end
	_btU = math.min(_btU, 0.1)
	local _btV = os.clock()
	_dT.step(_btU)
	_dW.update(_btU)
	_dZ.update(_btU, _btV)
	_dX.update(_btU, _btV)
	_dX.updateCard(_btU, _btV)
	_ef.update(_btU, _btV)
	_ee.update(_btU, _btV)
	_ek.update(_btU, _btV)
	_ea.stepFast()
	_btS += _btU
	if _btS >= 0.1 then
		_btS = 0
		_ea.stepSlow()
	end
end)
