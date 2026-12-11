--!nonstrict








local _a = false
if _a then
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	while not game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer do
		task.wait(0.1)
	end
	local _b = true
	pcall(function()
		local _c = getfenv(0).readfile
		local _d = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101)):JSONDecode(_c(string.char(76,121,114,105,99,115,51,68,47,115,101,116,116,105,110,103,115,46,106,115,111,110)))
		if type(_d) == string.char(116,97,98,108,101) and type(_d.settings) == string.char(116,97,98,108,101) and _d.settings.autoLoad == false then
			_b = false
		end
	end)
	if not _b then
		return
	end
	task.wait(2)
end
local _e = game:GetService(string.char(80,108,97,121,101,114,115))
local _f = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _g = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _h = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _i = game:GetService(string.char(83,111,117,110,100,83,101,114,118,105,99,101))
local _j = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _k = game:GetService(string.char(84,101,120,116,83,101,114,118,105,99,101))
local _l = game:GetService(string.char(67,111,110,116,101,110,116,80,114,111,118,105,100,101,114))
local _m = game:GetService(string.char(77,97,114,107,101,116,112,108,97,99,101,83,101,114,118,105,99,101))
local _n = game:GetService(string.char(76,105,103,104,116,105,110,103))

local _o = _e.LocalPlayer
local _p = _o:WaitForChild(string.char(80,108,97,121,101,114,71,117,105))




local _u = (function()
	local _q, _r = pcall(function()
		return getfenv(0).getgenv
	end)
	if _q and type(_r) == string.char(102,117,110,99,116,105,111,110) then
		local _s, _t = pcall(_r)
		if _s and type(_t) == string.char(116,97,98,108,101) then
			return _t
		end
	end
	return _G
end)()
for _v, _w in { _u, _G } do
	if type(_w.__Lyrics3D_Cleanup) == string.char(102,117,110,99,116,105,111,110) then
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
		if _C == string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110) then
			_B:Disconnect()
		elseif _C == string.char(73,110,115,116,97,110,99,101) then
			pcall(_B.Destroy, _B)
		elseif _C == string.char(102,117,110,99,116,105,111,110) then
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
		if _M and type(_N) == string.char(102,117,110,99,116,105,111,110) then
			return _N
		end
	end
	return nil
end
local _O = {
	write = _J(string.char(119,114,105,116,101,102,105,108,101)),
	read = _J(string.char(114,101,97,100,102,105,108,101)),
	exists = _J(string.char(105,115,102,105,108,101)),
	isfolder = _J(string.char(105,115,102,111,108,100,101,114)),
	makefolder = _J(string.char(109,97,107,101,102,111,108,100,101,114)),
	list = _J(string.char(108,105,115,116,102,105,108,101,115)),
	asset = _J(string.char(103,101,116,99,117,115,116,111,109,97,115,115,101,116), string.char(103,101,116,115,121,110,97,115,115,101,116)),
	request = _J(string.char(114,101,113,117,101,115,116), string.char(104,116,116,112,95,114,101,113,117,101,115,116)),
}
do
	local _P = _I.syn
	if not _O.request and type(_P) == string.char(116,97,98,108,101) and type(_P.request) == string.char(102,117,110,99,116,105,111,110) then
		_O.request = _P.request
	end
end
_O.ok = _O.write ~= nil and _O.read ~= nil and _O.exists ~= nil
_O.folders = _O.ok and _O.isfolder ~= nil and _O.makefolder ~= nil and _O.list ~= nil
_O.localAudio = _O.folders and _O.asset ~= nil

local _Q = string.char(76,121,114,105,99,115,51,68)
local _R = _Q .. string.char(47,83,111,110,103,115)
local _S = _O.folders and (_Q .. string.char(47,115,101,116,116,105,110,103,115,46,106,115,111,110)) or string.char(76,121,114,105,99,115,51,68,95,118,51,46,106,115,111,110)
local _T = string.char(76,121,114,105,99,115,51,68,95,118,50,46,106,115,111,110)
local _U = string.char(76,121,114,105,99,115,51,68,95,100,97,116,97,46,106,115,111,110)
local _V = { mp3 = true, ogg = true, wav = true }
local _W = { string.char(112,110,103), string.char(106,112,103), string.char(106,112,101,103) }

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
	return (_bi:gsub(string.char(94,37,115,43), ""):gsub(string.char(37,115,43,36), ""))
end
local function _bj(_bk, _bl)
	return math.floor(_bk / _bl + 0.5) * _bl
end
local function _bm(_bn)
	_bn = math.max(0, _bn or 0)
	return string.format(string.char(37,100,58,37,48,50,100), math.floor(_bn / 60), math.floor(_bn % 60))
end
local function _bo(_bp)
	_bp = math.max(0, _bp)
	local _bq = math.floor(_bp / 60)
	return string.format(string.char(91,37,48,50,100,58,37,48,53,46,50,102,93), _bq, _bp - _bq * 60)
end
local function _br(_bs)
	return (_bs:gsub(string.char(38), string.char(38,97,109,112,59)):gsub(string.char(60), string.char(38,108,116,59)):gsub(string.char(62), string.char(38,103,116,59)):gsub(string.char(34), string.char(38,113,117,111,116,59)))
end
local function _bt(_bu)
	return string.format(string.char(35,37,48,50,88,37,48,50,88,37,48,50,88), math.floor(_bu.R * 255 + 0.5), math.floor(_bu.G * 255 + 0.5), math.floor(_bu.B * 255 + 0.5))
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
	for _bE in _bC:gmatch(string.char(37,83,43)) do
		table.insert(_bD, { text = _bE })
	end
	return _bD
end
local function _bF(_bG, _bH, _bI)
	return Color3.fromRGB(_bG, _bH, _bI)
end




local _bJ = { RED = _bF(255, 48, 48), RED_HEX = string.char(35,70,70,51,48,51,48) }
do
	local _bK = {}
	for _bL, _bM in {
		string.char(97,115,115), string.char(97,115,115,101,115), string.char(97,115,115,104,111,108,101), string.char(97,115,115,104,111,108,101,115), string.char(100,117,109,98,97,115,115), string.char(106,97,99,107,97,115,115), string.char(98,97,100,97,115,115), string.char(115,109,97,114,116,97,115,115), string.char(100,97,109,110), string.char(100,97,109,110,101,100), string.char(103,111,100,100,97,109,110),
		string.char(100,105,99,107), string.char(100,105,99,107,115), string.char(104,111,101), string.char(104,111,101,115), string.char(99,111,99,107), string.char(99,111,99,107,115), string.char(112,105,115,115), string.char(112,105,115,115,101,100), string.char(116,105,116,115), string.char(116,105,116,116,105,101,115), string.char(116,119,97,116), string.char(119,97,110,107,101,114), string.char(112,114,105,99,107),
		string.char(102,97,103), string.char(102,97,103,115), string.char(114,101,116,97,114,100), string.char(114,101,116,97,114,100,101,100), string.char(116,104,111,116), string.char(116,104,111,116,115),
	} do
		_bK[_bM] = true
	end
	local _bN = { string.char(102,117,99,107), string.char(102,117,107), string.char(115,104,105,116), string.char(98,105,116,99,104), string.char(98,105,97,116,99,104), string.char(99,117,110,116), string.char(110,105,103,103), string.char(109,111,116,104,101,114,102), string.char(112,117,115,115,121), string.char(119,104,111,114,101), string.char(115,108,117,116), string.char(102,97,103,103,111,116), string.char(98,97,115,116,97,114,100), string.char(100,105,99,107,104,101,97,100) }
	local _bO = {
		string.char(102,117,99,107), string.char(102,117,99,107,115), string.char(102,117,99,107,105,110,103), string.char(102,117,99,107,105,110), string.char(102,117,99,107,101,100), string.char(102,117,99,107,101,114), string.char(102,117,99,107,101,114,115), string.char(109,111,116,104,101,114,102,117,99,107,101,114), string.char(109,111,116,104,101,114,102,117,99,107,101,114,115), string.char(109,111,116,104,101,114,102,117,99,107,105,110),
		string.char(115,104,105,116), string.char(115,104,105,116,115), string.char(115,104,105,116,116,121), string.char(98,117,108,108,115,104,105,116), string.char(98,105,116,99,104), string.char(98,105,116,99,104,101,115), string.char(97,115,115), string.char(97,115,115,104,111,108,101), string.char(100,97,109,110), string.char(103,111,100,100,97,109,110), string.char(100,105,99,107), string.char(112,117,115,115,121),
		string.char(104,111,101), string.char(104,111,101,115), string.char(119,104,111,114,101), string.char(98,97,115,116,97,114,100), string.char(99,111,99,107), string.char(112,105,115,115), string.char(112,105,115,115,101,100), string.char(115,108,117,116),
	}

	local function _bP(_bQ)
		return (_bQ:lower():gsub(string.char(91,94,37,97,37,42,93), ""))
	end

	function _bJ.isBad(_bR)
		local _bS = _bP(_bR)
		if _bS == "" then
			return false
		end
		if _bS:find(string.char(42), 1, true) then
			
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
		if not _bW:find(string.char(37,97)) then
			return _bW
		end
		local _bX = string.char(94) .. _bW:lower():gsub(string.char(37,42), string.char(37,37,97)) .. string.char(36)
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
		
		if not _bW:find(string.char(37,108)) and select(2, _bW:gsub(string.char(37,117), "")) > 1 then
			_bY = _bY:upper()
		elseif _bW:sub(1, 1):match(string.char(37,117)) then
			_bY = _bY:sub(1, 1):upper() .. _bY:sub(2)
		end
		return _bY
	end

	function _bJ.restore(_cb)
		if not _cb:find(string.char(42), 1, true) then
			return _cb
		end
		return (_cb:gsub(string.char(91,37,97,37,42,93,42,37,42,91,37,97,37,42,93,42), _bV))
	end
end



local _cc = { cache = {} }
do
	local _cd = {}
	local _ce = {
		string.char(208,176), string.char(97), string.char(208,177), string.char(98), string.char(208,178), string.char(118), string.char(208,179), string.char(103), string.char(208,180), string.char(100), string.char(208,181), string.char(101), string.char(209,145), string.char(121,111), string.char(208,182), string.char(122,104), string.char(208,183), string.char(122), string.char(208,184), string.char(105), string.char(208,185), string.char(121),
		string.char(208,186), string.char(107), string.char(208,187), string.char(108), string.char(208,188), string.char(109), string.char(208,189), string.char(110), string.char(208,190), string.char(111), string.char(208,191), string.char(112), string.char(209,128), string.char(114), string.char(209,129), string.char(115), string.char(209,130), string.char(116), string.char(209,131), string.char(117), string.char(209,132), string.char(102),
		string.char(209,133), string.char(107,104), string.char(209,134), string.char(116,115), string.char(209,135), string.char(99,104), string.char(209,136), string.char(115,104), string.char(209,137), string.char(115,104,99,104), string.char(209,138), "", string.char(209,139), string.char(121), string.char(209,140), "", string.char(209,141), string.char(101), string.char(209,142), string.char(121,117), string.char(209,143), string.char(121,97),
		string.char(209,150), string.char(105), string.char(209,151), string.char(121,105), string.char(209,148), string.char(121,101), string.char(210,145), string.char(103),
	}
	local _cf = (string.char(208,144,208,145,208,146,208,147,208,148,208,149,208,129,208,150,208,151,208,152,208,153,208,154,208,155,208,156,208,157,208,158,208,159,208,160,208,161,208,162,208,163,208,164,208,165,208,166,208,167,208,168,208,169,208,170,208,171,208,172,208,173,208,174)..string.char(208,175,208,134,208,135,208,132,210,144))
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
		string.char(227,129,130), string.char(97), string.char(227,129,132), string.char(105), string.char(227,129,134), string.char(117), string.char(227,129,136), string.char(101), string.char(227,129,138), string.char(111), string.char(227,129,139), string.char(107,97), string.char(227,129,141), string.char(107,105), string.char(227,129,143), string.char(107,117), string.char(227,129,145), string.char(107,101), string.char(227,129,147), string.char(107,111),
		string.char(227,129,149), string.char(115,97), string.char(227,129,151), string.char(115,104,105), string.char(227,129,153), string.char(115,117), string.char(227,129,155), string.char(115,101), string.char(227,129,157), string.char(115,111), string.char(227,129,159), string.char(116,97), string.char(227,129,161), string.char(99,104,105), string.char(227,129,164), string.char(116,115,117), string.char(227,129,166), string.char(116,101), string.char(227,129,168), string.char(116,111),
		string.char(227,129,170), string.char(110,97), string.char(227,129,171), string.char(110,105), string.char(227,129,172), string.char(110,117), string.char(227,129,173), string.char(110,101), string.char(227,129,174), string.char(110,111), string.char(227,129,175), string.char(104,97), string.char(227,129,178), string.char(104,105), string.char(227,129,181), string.char(102,117), string.char(227,129,184), string.char(104,101), string.char(227,129,187), string.char(104,111),
		string.char(227,129,190), string.char(109,97), string.char(227,129,191), string.char(109,105), string.char(227,130,128), string.char(109,117), string.char(227,130,129), string.char(109,101), string.char(227,130,130), string.char(109,111), string.char(227,130,132), string.char(121,97), string.char(227,130,134), string.char(121,117), string.char(227,130,136), string.char(121,111),
		string.char(227,130,137), string.char(114,97), string.char(227,130,138), string.char(114,105), string.char(227,130,139), string.char(114,117), string.char(227,130,140), string.char(114,101), string.char(227,130,141), string.char(114,111), string.char(227,130,143), string.char(119,97), string.char(227,130,146), string.char(111), string.char(227,130,147), string.char(110),
		string.char(227,129,140), string.char(103,97), string.char(227,129,142), string.char(103,105), string.char(227,129,144), string.char(103,117), string.char(227,129,146), string.char(103,101), string.char(227,129,148), string.char(103,111), string.char(227,129,150), string.char(122,97), string.char(227,129,152), string.char(106,105), string.char(227,129,154), string.char(122,117), string.char(227,129,156), string.char(122,101), string.char(227,129,158), string.char(122,111),
		string.char(227,129,160), string.char(100,97), string.char(227,129,162), string.char(106,105), string.char(227,129,165), string.char(122,117), string.char(227,129,167), string.char(100,101), string.char(227,129,169), string.char(100,111), string.char(227,129,176), string.char(98,97), string.char(227,129,179), string.char(98,105), string.char(227,129,182), string.char(98,117), string.char(227,129,185), string.char(98,101), string.char(227,129,188), string.char(98,111),
		string.char(227,129,177), string.char(112,97), string.char(227,129,180), string.char(112,105), string.char(227,129,183), string.char(112,117), string.char(227,129,186), string.char(112,101), string.char(227,129,189), string.char(112,111), string.char(227,130,131), string.char(121,97), string.char(227,130,133), string.char(121,117), string.char(227,130,135), string.char(121,111), string.char(227,129,129), string.char(97), string.char(227,129,131), string.char(105),
		string.char(227,129,133), string.char(117), string.char(227,129,135), string.char(101), string.char(227,129,137), string.char(111), string.char(227,130,148), string.char(118,117),
	}
	for _cn = 1, #_cm, 2 do
		_cd[_cm[_cn]] = _cm[_cn + 1]
		local _co = utf8.codepoint(_cm[_cn])
		_cd[utf8.char(_co + 0x60)] = _cm[_cn + 1] 
	end
	_cd[string.char(227,131,188)] = string.char(45)
	_cd[string.char(227,128,129)] = string.char(44)
	_cd[string.char(227,128,130)] = string.char(46)
	
	local _cp = { string.char(103), string.char(107,107), string.char(110), string.char(100), string.char(116,116), string.char(114), string.char(109), string.char(98), string.char(112,112), string.char(115), string.char(115,115), "", string.char(106), string.char(106,106), string.char(99,104), string.char(107), string.char(116), string.char(112), string.char(104) }
	local _cq = { string.char(97), string.char(97,101), string.char(121,97), string.char(121,97,101), string.char(101,111), string.char(101), string.char(121,101,111), string.char(121,101), string.char(111), string.char(119,97), string.char(119,97,101), string.char(111,101), string.char(121,111), string.char(117), string.char(119,111), string.char(119,101), string.char(119,105), string.char(121,117), string.char(101,117), string.char(117,105), string.char(105) }
	local _cr = { "", string.char(107), string.char(107), string.char(107), string.char(110), string.char(110), string.char(110), string.char(116), string.char(108), string.char(107), string.char(109), string.char(108), string.char(108), string.char(108), string.char(112), string.char(108), string.char(109), string.char(112), string.char(112), string.char(116), string.char(116), string.char(110,103), string.char(116), string.char(116), string.char(107), string.char(116), string.char(112), string.char(116) }
	local _cs = { [string.char(227,129,163)] = true, [string.char(227,131,131)] = true }
	local _ct = { [string.char(227,130,131)] = string.char(97), [string.char(227,130,133)] = string.char(117), [string.char(227,130,135)] = string.char(111), [string.char(227,131,163)] = string.char(97), [string.char(227,131,165)] = string.char(117), [string.char(227,131,167)] = string.char(111) }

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
				_cw[#_cw] = (_cD:sub(-1) == string.char(105) and #_cD > 1) and (_cD:sub(1, -2):gsub(string.char(115,104,105,36), string.char(115,104)):gsub(string.char(99,104,105,36), string.char(99,104)):gsub(string.char(106,105,36), string.char(106)) .. (_cD:match(string.char(94,91,115,99,93,104)) and "" or string.char(121))) or _cD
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
		if _cG.romanize and _cE:find(string.char(91,128,45,255,93)) then
			_cE = _cc.roman(_cE)
		end
		if _cF and _cG.cleanMode then
			local _cH = true
			_cE = _cE:gsub(string.char(37,97), function(_cI)
				if _cH then
					_cH = false
					return _cI
				end
				return string.char(42)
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
	return string.char(114,98,120,97,115,115,101,116,58,47,47,102,111,110,116,115,47,102,97,109,105,108,105,101,115,47) .. _cL .. string.char(46,106,115,111,110)
end
local _cM = Font.new(_cK(string.char(71,111,116,104,97,109,83,83,109)), Enum.FontWeight.Regular)
local _cN = Font.new(_cK(string.char(71,111,116,104,97,109,83,83,109)), Enum.FontWeight.Medium)
local _cO = Font.new(_cK(string.char(71,111,116,104,97,109,83,83,109)), Enum.FontWeight.Bold)




local _cP, _cQ = {}, {}
do
local _cR = {
	{ string.char(77,111,110,116,115,101,114,114,97,116), string.char(77,111,110,116,115,101,114,114,97,116), Enum.FontWeight.Bold },
	{ string.char(77,111,110,116,115,101,114,114,97,116,32,73,116), string.char(77,111,110,116,115,101,114,114,97,116), Enum.FontWeight.Bold, Enum.FontStyle.Italic },
	{ string.char(78,117,110,105,116,111), string.char(78,117,110,105,116,111), Enum.FontWeight.ExtraBold },
	{ string.char(70,114,101,100,111,107,97), string.char(70,114,101,100,111,107,97,79,110,101), Enum.FontWeight.Regular },
	{ string.char(66,117,105,108,100,101,114), string.char(66,117,105,108,100,101,114,83,97,110,115), Enum.FontWeight.Heavy },
	{ string.char(71,111,116,104,97,109), string.char(71,111,116,104,97,109,83,83,109), Enum.FontWeight.Bold },
	{ string.char(85,98,117,110,116,117), string.char(85,98,117,110,116,117), Enum.FontWeight.Bold },
	{ string.char(84,105,116,105,108,108,105,117,109), string.char(84,105,116,105,108,108,105,117,109,87,101,98), Enum.FontWeight.Bold },
	{ string.char(79,115,119,97,108,100), string.char(79,115,119,97,108,100), Enum.FontWeight.Bold },
	{ string.char(83,101,114,105,102), string.char(77,101,114,114,105,119,101,97,116,104,101,114), Enum.FontWeight.Bold, Enum.FontStyle.Italic },
	{ string.char(83,99,114,105,112,116), string.char(75,97,108,97,109), Enum.FontWeight.Bold },
	{ string.char(72,97,110,100,119,114,105,116,116,101,110), string.char(73,110,100,105,101,70,108,111,119,101,114), Enum.FontWeight.Regular },
	{ string.char(65,109,97,116,105,99), string.char(65,109,97,116,105,99,83,67), Enum.FontWeight.Bold },
	{ string.char(77,97,114,107,101,114), string.char(80,101,114,109,97,110,101,110,116,77,97,114,107,101,114), Enum.FontWeight.Regular },
	{ string.char(66,97,110,103,101,114,115), string.char(66,97,110,103,101,114,115), Enum.FontWeight.Regular },
	{ string.char(76,117,99,107,105,101,115,116), string.char(76,117,99,107,105,101,115,116,71,117,121), Enum.FontWeight.Regular },
	{ string.char(68,101,110,107), string.char(68,101,110,107,79,110,101), Enum.FontWeight.Regular },
	{ string.char(71,111,116,104,105,99), string.char(71,114,101,110,122,101,71,111,116,105,115,99,104), Enum.FontWeight.Bold },
	{ string.char(80,105,120,101,108), string.char(80,114,101,115,115,83,116,97,114,116,50,80), Enum.FontWeight.Regular },
	{ string.char(77,105,99,104,114,111,109,97), string.char(77,105,99,104,114,111,109,97), Enum.FontWeight.Regular },
	{ string.char(90,101,107,116,111,110), string.char(90,101,107,116,111,110), Enum.FontWeight.Regular },
	{ string.char(74,117,114,97), string.char(74,117,114,97), Enum.FontWeight.Bold },
	{ string.char(67,114,101,101,112,115,116,101,114), string.char(67,114,101,101,112,115,116,101,114), Enum.FontWeight.Regular },
	{ string.char(77,111,110,111), string.char(73,110,99,111,110,115,111,108,97,116,97), Enum.FontWeight.Bold },
	{ string.char(82,111,98,111,116,111), string.char(82,111,98,111,116,111), Enum.FontWeight.Bold },
	{ string.char(67,111,110,100,101,110,115,101,100), string.char(82,111,98,111,116,111,67,111,110,100,101,110,115,101,100), Enum.FontWeight.Bold },
	{ string.char(65,114,105,109,111), string.char(65,114,105,109,111), Enum.FontWeight.Bold },
	{ string.char(83,111,117,114,99,101,32,83,97,110,115), string.char(83,111,117,114,99,101,83,97,110,115,80,114,111), Enum.FontWeight.Bold },
	{ string.char(74,111,115,101,102,105,110), string.char(74,111,115,101,102,105,110,83,97,110,115), Enum.FontWeight.Bold },
	{ string.char(87,105,100,101), string.char(66,117,105,108,100,101,114,69,120,116,101,110,100,101,100), Enum.FontWeight.Bold },
	{ string.char(83,97,114,112,97,110,99,104), string.char(83,97,114,112,97,110,99,104), Enum.FontWeight.Bold },
	{ string.char(84,121,112,101,119,114,105,116,101,114), string.char(83,112,101,99,105,97,108,69,108,105,116,101), Enum.FontWeight.Regular },
	{ string.char(70,97,110,99,121), string.char(70,111,110,100,97,109,101,110,116,111), Enum.FontWeight.Regular },
	{ string.char(67,108,97,115,115,105,99), string.char(65,99,99,97,110,116,104,105,115,65,68,70,83,116,100), Enum.FontWeight.Bold },
	{ string.char(66,97,108,116,104,97,122,97,114), string.char(66,97,108,116,104,97,122,97,114), Enum.FontWeight.Regular },
	{ string.char(67,111,109,105,99,32,78,101,117,101), string.char(67,111,109,105,99,78,101,117,101,65,110,103,117,108,97,114), Enum.FontWeight.Bold },
	{ string.char(80,97,116,114,105,99,107), string.char(80,97,116,114,105,99,107,72,97,110,100), Enum.FontWeight.Regular },
	{ string.char(71,117,114,117), string.char(71,117,114,117), Enum.FontWeight.Regular },
	{ string.char(67,111,100,101), string.char(82,111,98,111,116,111,77,111,110,111), Enum.FontWeight.Bold },
}
for _cS, _cT in _cR do
	table.insert(_cP, _cT[1])
	_cQ[_cT[1]] = Font.new(_cK(_cT[2]), _cT[3], _cT[4] or Enum.FontStyle.Normal)
end



if _O.ok and _O.asset and _O.list and _O.write then
	pcall(function()
		local _cU = _Q .. string.char(47,70,111,110,116,115)
		if _O.folders then
			for _cV, _cW in { _Q, _cU, _Q .. string.char(47,99,97,99,104,101) } do
				local _cX, _cY = pcall(_O.isfolder, _cW)
				if not (_cX and _cY) then
					pcall(_O.makefolder, _cW)
				end
			end
		end
		local _cZ, _da = pcall(_O.list, _cU)
		if not _cZ or type(_da) ~= string.char(116,97,98,108,101) then
			return
		end
		table.sort(_da)
		local _db = 0
		for _dc, _dd in _da do
			local _de = tostring(_dd):gsub(string.char(92), string.char(47)):match(string.char(40,91,94,47,93,43,41,36)) or ""
			local _df, _dg = _de:match(string.char(94,40,46,43,41,37,46,40,37,119,43,41,36))
			_dg = _dg and _dg:lower()
			if not _df or (_dg ~= string.char(116,116,102) and _dg ~= string.char(111,116,102)) or _df:sub(1, 1) == string.char(95) then
				continue
			end
			local _dh = _cU .. string.char(47) .. _de
			local _di, _dj = pcall(_O.asset, _dh)
			if not (_di and type(_dj) == string.char(115,116,114,105,110,103) and _dj ~= "") then
				
				local _dk, _dl = pcall(_O.read, _dh)
				if _dk and type(_dl) == string.char(115,116,114,105,110,103) and #_dl > 0 then
					local _dm = _Q .. string.char(47,99,97,99,104,101,47,102) .. (_db + 1) .. string.char(46) .. _dg
					pcall(_O.write, _dm, _dl)
					_di, _dj = pcall(_O.asset, _dm)
				end
			end
			if _di and type(_dj) == string.char(115,116,114,105,110,103) and _dj ~= "" then
				_db += 1
				local _dn = _Q .. string.char(47,99,97,99,104,101,47,102,111,110,116,102,97,109) .. _db .. string.char(46,106,115,111,110)
				local _do = _j:JSONEncode({ name = string.char(76,121,114,105,99,115,51,68,67,117,115,116,111,109) .. _db, faces = { { name = string.char(82,101,103,117,108,97,114), weight = 400, style = string.char(110,111,114,109,97,108), assetId = _dj } } })
				pcall(_O.write, _dn, _do)
				local _dp, _dq = pcall(_O.asset, _dn)
				if _dp and type(_dq) == string.char(115,116,114,105,110,103) and _dq ~= "" then
					local _dr = _df:gsub(string.char(91,95,37,45,93,43), string.char(32)):gsub(string.char(37,115,43), string.char(32))
					if utf8.len(_dr) and utf8.len(_dr) > 13 then
						_dr = _dr:sub(1, utf8.offset(_dr, 13) - 1)
					end
					local _ds = string.char(226,152,133,32) .. _dr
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
	{ name = string.char(76,97,118,101,110,100,101,114), font = string.char(77,111,110,116,115,101,114,114,97,116), color = _bF(228, 216, 255), color2 = _bF(184, 158, 255), shadow = _bF(40, 24, 86) },
	{ name = string.char(68,114,101,97,109,121), font = string.char(77,111,110,116,115,101,114,114,97,116,32,73,116), color = _bF(255, 216, 240), color2 = _bF(198, 182, 255), shadow = _bF(70, 30, 80) },
	{ name = string.char(67,108,101,97,110), font = string.char(77,111,110,116,115,101,114,114,97,116), color = _bF(255, 255, 255), shadow = _bF(12, 12, 18) },
	{ name = string.char(67,111,109,105,99), font = string.char(66,97,110,103,101,114,115), color = _bF(255, 226, 77), outline = _bF(25, 18, 10), shadow = _bF(25, 18, 10) },
	{ name = string.char(83,99,114,105,112,116), font = string.char(83,99,114,105,112,116), color = _bF(255, 138, 170), color2 = _bF(255, 198, 216), shadow = _bF(80, 20, 40) },
	{ name = string.char(73,99,101), font = string.char(78,117,110,105,116,111), color = _bF(228, 248, 255), color2 = _bF(140, 214, 255), shadow = _bF(16, 40, 70) },
	{ name = string.char(82,111,121,97,108), font = string.char(71,111,116,104,105,99), color = _bF(255, 222, 140), color2 = _bF(182, 142, 255), shadow = _bF(40, 20, 60) },
	{ name = string.char(78,101,111,110), font = string.char(70,114,101,100,111,107,97), color = _bF(124, 255, 234), outline = _bF(0, 200, 190), glow = true, shadow = _bF(0, 40, 50) },
	{ name = string.char(66,111,108,100), font = string.char(66,117,105,108,100,101,114), color = _bF(255, 255, 255), outline = _bF(20, 18, 30), shadow = _bF(0, 0, 0) },
	{ name = string.char(82,101,116,114,111), font = string.char(80,105,120,101,108), color = _bF(255, 184, 107), color2 = _bF(255, 107, 213), shadow = _bF(60, 20, 60) },
	{ name = string.char(83,117,110,115,101,116), font = string.char(70,114,101,100,111,107,97), color = _bF(255, 196, 96), color2 = _bF(255, 94, 138), shadow = _bF(70, 20, 30) },
	{ name = string.char(71,97,108,97,120,121), font = string.char(77,111,110,116,115,101,114,114,97,116), color = _bF(204, 172, 255), color2 = _bF(110, 200, 255), shadow = _bF(20, 14, 60) },
	{ name = string.char(71,97,109,101,114), font = string.char(76,117,99,107,105,101,115,116), color = _bF(140, 255, 107), outline = _bF(15, 40, 10), shadow = _bF(0, 0, 0) },
	{ name = string.char(71,104,111,115,116), font = string.char(72,97,110,100,119,114,105,116,116,101,110), color = _bF(255, 255, 255), transparency = 0.35, shadow = _bF(30, 30, 40) },
	{ name = string.char(71,111,108,100), font = string.char(83,101,114,105,102), color = _bF(255, 228, 140), color2 = _bF(217, 160, 59), shadow = _bF(50, 30, 0) },
	{ name = string.char(71,108,105,116,99,104), font = string.char(90,101,107,116,111,110), color = _bF(255, 77, 141), shadow = _bF(0, 230, 255), shadowOffset = 8 },
	{ name = string.char(67,121,98,101,114), font = string.char(77,105,99,104,114,111,109,97), color = _bF(107, 227, 255), color2 = _bF(179, 107, 255), outline = _bF(60, 80, 200), glow = true, shadow = _bF(10, 10, 40) },
	{ name = string.char(70,105,114,101), font = string.char(66,97,110,103,101,114,115), color = _bF(255, 214, 94), color2 = _bF(255, 78, 46), outline = _bF(60, 10, 0), shadow = _bF(50, 10, 0) },
	{ name = string.char(82,97,105,110,98,111,119), font = string.char(70,114,101,100,111,107,97), color = _bF(255, 255, 255), rainbow = true, shadow = _bF(30, 20, 50) },
	{ name = string.char(83,104,105,110,101), font = string.char(77,111,110,116,115,101,114,114,97,116), color = _bF(255, 232, 170), color2 = _bF(214, 160, 70), shimmer = true, shadow = _bF(50, 30, 0) },
	{ name = string.char(75,97,114,97,111,107,101), font = string.char(66,117,105,108,100,101,114), color = _bF(235, 235, 245), highlight = _bF(255, 214, 94), outline = _bF(20, 18, 30), shadow = _bF(0, 0, 0) },
	{ name = string.char(68,114,101,97,109,32,80,111,112), font = string.char(78,117,110,105,116,111), color = _bF(255, 200, 240), color2 = _bF(160, 200, 255), shimmer = true, wobble = true, shadow = _bF(60, 30, 90) },
	{ name = string.char(86,97,112,111,114), font = string.char(77,105,99,104,114,111,109,97), color = _bF(255, 120, 220), color2 = _bF(90, 230, 255), glow = true, highlight = _bF(255, 255, 255), shadow = _bF(30, 0, 50) },
	{ name = string.char(67,111,116,116,111,110,32,67,97,110,100,121), font = string.char(78,117,110,105,116,111), color = _bF(255, 196, 232), color2 = _bF(170, 220, 255), shimmer = true, shadow = _bF(70, 40, 90) },
	{ name = string.char(84,111,120,105,99), font = string.char(68,101,110,107), color = _bF(190, 255, 70), color2 = _bF(80, 220, 40), outline = _bF(20, 50, 0), glow = true, shadow = _bF(0, 30, 0) },
	{ name = string.char(79,99,101,97,110), font = string.char(78,117,110,105,116,111), color = _bF(150, 235, 255), color2 = _bF(40, 130, 255), shadow = _bF(0, 30, 70) },
	{ name = string.char(66,108,111,111,100,32,77,111,111,110), font = string.char(71,111,116,104,105,99), color = _bF(255, 110, 100), color2 = _bF(150, 0, 25), shadow = _bF(30, 0, 0) },
	{ name = string.char(77,105,110,116), font = string.char(70,114,101,100,111,107,97), color = _bF(205, 255, 228), color2 = _bF(100, 230, 190), shadow = _bF(10, 60, 50) },
	{ name = string.char(77,111,110,111), font = string.char(77,111,110,111), color = _bF(235, 235, 235), outline = _bF(0, 0, 0), shadow = _bF(0, 0, 0) },
	{ name = string.char(80,101,97,99,104), font = string.char(78,117,110,105,116,111), color = _bF(255, 222, 190), color2 = _bF(255, 150, 140), shadow = _bF(80, 40, 30) },
	{ name = string.char(77,111,111,110,108,105,103,104,116), font = string.char(84,105,116,105,108,108,105,117,109), color = _bF(225, 232, 255), color2 = _bF(130, 145, 255), glow = true, shadow = _bF(10, 15, 50) },
	{ name = string.char(76,97,118,97), font = string.char(76,117,99,107,105,101,115,116), color = _bF(255, 238, 120), color2 = _bF(255, 60, 0), outline = _bF(70, 10, 0), shadow = _bF(40, 0, 0) },
	{ name = string.char(77,97,116,114,105,120), font = string.char(77,111,110,111), color = _bF(110, 255, 140), glow = true, highlight = _bF(220, 255, 220), shadow = _bF(0, 30, 0) },
	{ name = string.char(66,117,98,98,108,101,103,117,109), font = string.char(70,114,101,100,111,107,97), color = _bF(255, 130, 205), outline = _bF(255, 255, 255), shadow = _bF(120, 20, 80) },
	{ name = string.char(67,104,114,111,109,101), font = string.char(77,105,99,104,114,111,109,97), color = _bF(245, 245, 252), color2 = _bF(130, 140, 165), shimmer = true, shadow = _bF(20, 20, 30) },
	{ name = string.char(78,111,114,116,104,101,114,110), font = string.char(77,111,110,116,115,101,114,114,97,116), color = _bF(130, 255, 210), color2 = _bF(185, 125, 255), shimmer = true, shadow = _bF(10, 30, 50) },
	{ name = string.char(72,111,114,114,111,114), font = string.char(67,114,101,101,112,115,116,101,114), color = _bF(230, 40, 40), color2 = _bF(120, 0, 0), shadow = _bF(0, 0, 0), wobble = true },
	{ name = string.char(83,116,114,101,101,116), font = string.char(77,97,114,107,101,114), color = _bF(255, 255, 255), outline = _bF(20, 20, 30), highlight = _bF(255, 214, 60), shadow = _bF(0, 0, 0) },
	{ name = string.char(89,50,75), font = string.char(74,117,114,97), color = _bF(210, 170, 255), color2 = _bF(120, 255, 255), glow = true, shadow = _bF(30, 0, 60) },
	{ name = string.char(65,110,105,109,101), font = string.char(76,117,99,107,105,101,115,116), color = _bF(255, 255, 255), outline = _bF(255, 70, 140), highlight = _bF(255, 230, 90), shadow = _bF(60, 0, 30) },
	{ name = string.char(76,111,45,102,105), font = string.char(72,97,110,100,119,114,105,116,116,101,110), color = _bF(255, 236, 214), color2 = _bF(220, 190, 255), wobble = true, shadow = _bF(40, 30, 50) },
	{ name = string.char(83,112,111,116,108,105,103,104,116), font = string.char(79,115,119,97,108,100), color = _bF(255, 255, 255), highlight = _bF(30, 215, 96), outline = _bF(0, 0, 0), shadow = _bF(0, 0, 0) },
	{ name = string.char(84,121,112,101,119,114,105,116,101,114), font = string.char(84,121,112,101,119,114,105,116,101,114), color = _bF(40, 36, 32), outline = _bF(250, 244, 230), shadow = _bF(250, 244, 230), shadowOffset = 3 },
	{ name = string.char(70,97,105,114,121,116,97,108,101), font = string.char(70,97,110,99,121), color = _bF(255, 240, 200), color2 = _bF(255, 180, 220), shimmer = true, shadow = _bF(60, 30, 70) },
	{ name = string.char(72,101,97,100,108,105,110,101), font = string.char(67,111,110,100,101,110,115,101,100), color = _bF(255, 255, 255), outline = _bF(200, 20, 40), highlight = _bF(255, 230, 0), shadow = _bF(0, 0, 0) },
	{ name = string.char(87,105,100,101,32,78,101,111,110), font = string.char(87,105,100,101), color = _bF(255, 90, 200), outline = _bF(255, 0, 150), glow = true, shadow = _bF(40, 0, 40) },
	{ name = string.char(78,111,116,101,98,111,111,107), font = string.char(80,97,116,114,105,99,107), color = _bF(40, 70, 170), color2 = _bF(80, 120, 230), outline = _bF(255, 255, 255), shadow = _bF(200, 210, 230) },
	{ name = string.char(69,108,101,103,97,110,116), font = string.char(67,108,97,115,115,105,99), color = _bF(250, 245, 235), color2 = _bF(210, 190, 150), shadow = _bF(20, 15, 10) },
	{ name = string.char(65,114,99,97,100,101), font = string.char(80,105,120,101,108), color = _bF(255, 255, 255), outline = _bF(255, 40, 120), highlight = _bF(60, 255, 120), shadow = _bF(30, 0, 60) },
	{ name = string.char(77,105,110,105,109,97,108), font = string.char(74,111,115,101,102,105,110), color = _bF(245, 245, 250), shadow = _bF(0, 0, 0), shadowOffset = 2 },
	{ name = string.char(83,97,107,117,114,97), font = string.char(78,117,110,105,116,111), color = _bF(255, 214, 230), color2 = _bF(255, 150, 190), glow = true, shadow = _bF(90, 30, 60) },
	{ name = string.char(72,111,108,111,103,114,97,109), font = string.char(83,97,114,112,97,110,99,104), color = _bF(150, 255, 255), color2 = _bF(200, 150, 255), shimmer = true, glow = true, transparency = 0.15, shadow = _bF(0, 30, 50) },
	{ name = string.char(67,97,110,100,121), font = string.char(67,111,109,105,99,32,78,101,117,101), color = _bF(255, 255, 255), outline = _bF(255, 80, 160), rainbow = true, shadow = _bF(80, 0, 50) },
	{ name = string.char(84,101,114,109,105,110,97,108), font = string.char(67,111,100,101), color = _bF(80, 255, 120), outline = _bF(0, 40, 0), highlight = _bF(255, 255, 255), shadow = _bF(0, 0, 0) },
	{ name = string.char(83,116,111,114,121,98,111,111,107), font = string.char(66,97,108,116,104,97,122,97,114), color = _bF(255, 236, 200), color2 = _bF(230, 170, 110), shadow = _bF(50, 25, 10) },
	{ name = string.char(83,117,110,114,105,115,101), font = string.char(82,111,98,111,116,111), color = _bF(255, 238, 150), color2 = _bF(255, 120, 90), shimmer = true, shadow = _bF(70, 20, 20) },
	{ name = string.char(68,101,101,112,32,83,101,97), font = string.char(71,117,114,117), color = _bF(120, 230, 255), color2 = _bF(30, 90, 200), glow = true, shadow = _bF(0, 10, 40) },
	{ name = string.char(80,97,115,116,101,108), font = string.char(85,98,117,110,116,117), color = _bF(255, 220, 240), color2 = _bF(200, 235, 255), rainbow = false, shimmer = true, shadow = _bF(90, 80, 110) },
}
local _dw = {}
for _dx, _dy in _dv do
	_dw[_dy.name] = _dy
end


local _dz = {
	string.char(70,108,111,97,116,105,110,103), string.char(83,107,121), string.char(83,99,114,101,101,110), string.char(65,98,111,118,101,32,80,108,97,121,101,114), string.char(83,107,121,98,111,120),
	string.char(83,117,114,102,97,99,101), string.char(65,110,103,108,101,100,32,83,117,114,102,97,99,101), string.char(71,114,111,117,110,100), string.char(83,104,111,117,108,100,101,114), string.char(78,101,111,110,32,83,105,103,110), string.char(71,114,111,117,110,100,32,82,105,110,103), string.char(80,97,112,101,114,32,78,111,116,101,115),
	string.char(70,105,120,101,100,32,87,111,114,108,100), string.char(83,117,114,114,111,117,110,100), string.char(84,114,97,105,108), string.char(87,97,108,108), string.char(67,105,110,101,109,97), string.char(79,114,98,105,116), string.char(72,101,108,105,120), string.char(82,97,105,110),
}
local _dA = {
	Floating = (string.char(70,108,111,97,116,105,110,103,58,32,116,104,101,32,108,121,114,105,99,115,32,102,108,111,97,116,32,114,105,103,104,116,32,105,110,32,102,114,111,110,116,32,111,102,32,121,111,117,44,32,119,104,101,114,101,118,101,114,32,121,111,117,32,108)..string.char(111,111,107,46)),
	Sky = string.char(83,107,121,58,32,116,104,101,32,108,121,114,105,99,115,32,97,114,101,32,119,114,105,116,116,101,110,32,98,105,103,32,105,110,116,111,32,116,104,101,32,115,107,121,32,97,98,111,118,101,32,121,111,117,46),
	Screen = string.char(83,99,114,101,101,110,58,32,116,104,101,32,108,121,114,105,99,115,32,115,105,116,32,102,105,120,101,100,32,111,110,32,121,111,117,114,32,115,99,114,101,101,110,44,32,108,105,107,101,32,115,117,98,116,105,116,108,101,115,46),
	[string.char(65,98,111,118,101,32,80,108,97,121,101,114)] = string.char(65,98,111,118,101,32,112,108,97,121,101,114,58,32,97,32,115,109,97,108,108,32,97,114,99,32,111,102,32,108,121,114,105,99,115,32,111,118,101,114,32,121,111,117,114,32,104,101,97,100,46),
	[string.char(70,105,120,101,100,32,87,111,114,108,100)] = (string.char(70,105,120,101,100,32,119,111,114,108,100,58,32,108,121,114,105,99,115,32,115,116,97,121,32,119,104,101,114,101,32,121,111,117,32,112,105,110,110,101,100,32,116,104,101,109,46,32,87,97,108,107,32,97,119,97,121,32,97,110,100,32,99,111)..string.char(109,101,32,98,97,99,107,46)),
	Surround = string.char(83,117,114,114,111,117,110,100,58,32,99,111,112,105,101,115,32,111,102,32,116,104,101,32,108,121,114,105,99,115,32,99,105,114,99,108,101,32,97,108,108,32,97,114,111,117,110,100,32,121,111,117,46),
	Trail = (string.char(84,114,97,105,108,58,32,101,97,114,108,105,101,114,32,108,105,110,101,115,32,115,116,97,121,32,115,116,97,99,107,101,100,32,97,98,111,118,101,32,116,104,101,32,99,117,114,114,101,110,116,32,111,110,101,32,102,111,114,32,97,32,119,104)..string.char(105,108,101,46)),
	Wall = string.char(87,97,108,108,58,32,97,32,102,108,97,116,44,32,115,116,114,97,105,103,104,116,32,115,105,103,110,32,105,110,32,102,114,111,110,116,32,111,102,32,121,111,117,32,105,110,115,116,101,97,100,32,111,102,32,97,32,99,117,114,118,101,46),
	Cinema = string.char(67,105,110,101,109,97,58,32,97,32,104,117,103,101,32,102,108,97,116,32,115,99,114,101,101,110,32,102,97,114,32,97,104,101,97,100,44,32,108,105,107,101,32,97,32,100,114,105,118,101,45,105,110,32,109,111,118,105,101,46),
	Orbit = string.char(79,114,98,105,116,58,32,116,104,101,32,108,121,114,105,99,115,32,115,108,111,119,108,121,32,99,105,114,99,108,101,32,97,114,111,117,110,100,32,121,111,117,46),
	Helix = string.char(72,101,108,105,120,58,32,101,97,99,104,32,119,111,114,100,32,115,116,101,112,115,32,117,112,32,97,32,115,112,105,114,97,108,32,116,104,97,116,32,119,105,110,100,115,32,97,114,111,117,110,100,32,121,111,117,46),
	Rain = string.char(82,97,105,110,58,32,119,111,114,100,115,32,100,114,111,112,32,102,114,111,109,32,116,104,101,32,115,107,121,32,105,110,116,111,32,112,108,97,99,101,44,32,111,108,100,32,108,105,110,101,115,32,102,97,108,108,32,97,119,97,121,46),
	Skybox = (string.char(83,107,121,98,111,120,58,32,103,105,97,110,116,32,108,121,114,105,99,115,32,112,97,105,110,116,101,100,32,111,110,32,116,104,101,32,115,107,121,44,32,103,108,105,100,105,110,103,32,116,111,32,119,104,101,114,101,118,101,114,32,121,111,117)..string.char(32,108,111,111,107,46)),
	Surface = (string.char(83,117,114,102,97,99,101,58,32,101,97,99,104,32,108,105,110,101,32,105,115,32,112,97,105,110,116,101,100,32,102,108,97,116,32,111,110,116,111,32,119,104,97,116,101,118,101,114,32,121,111,117,39,114,101,32,108,111,111,107,105,110,103,32)..string.char(97,116,32,40,97,32,119,97,108,108,44,32,116,104,101,32,102,108,111,111,114,44,32,116,104,101,32,99,101,105,108,105,110,103,41,32,97,110,100,32,115,116,97,121,115,32,116,104,101,114,101,46)),
	[string.char(65,110,103,108,101,100,32,83,117,114,102,97,99,101)] = (string.char(65,110,103,108,101,100,32,115,117,114,102,97,99,101,58,32,101,97,99,104,32,108,105,110,101,32,105,115,32,102,105,120,101,100,32,119,104,101,114,101,32,121,111,117,32,108,111,111,107,44,32,116,105,108,116,101,100,32,111,117,116,32,102,114)..string.char(111,109,32,116,104,101,32,119,97,108,108,32,116,111,119,97,114,100,32,121,111,117,32,108,105,107,101,32,97,32,115,105,103,110,46)),
	Ground = (string.char(71,114,111,117,110,100,58,32,101,97,99,104,32,108,105,110,101,32,105,115,32,119,114,105,116,116,101,110,32,111,110,32,116,104,101,32,102,108,111,111,114,32,97,104,101,97,100,32,111,102,32,121,111,117,44,32,114,101,97,100,105,110,103,32)..string.char(97,119,97,121,32,102,114,111,109,32,121,111,117,46)),
	Shoulder = string.char(83,104,111,117,108,100,101,114,58,32,115,109,97,108,108,32,108,121,114,105,99,115,32,102,108,111,97,116,105,110,103,32,106,117,115,116,32,98,101,115,105,100,101,32,121,111,117,114,32,99,104,97,114,97,99,116,101,114,46),
	[string.char(78,101,111,110,32,83,105,103,110)] = (string.char(78,101,111,110,32,115,105,103,110,58,32,101,97,99,104,32,108,105,110,101,32,108,105,103,104,116,115,32,117,112,32,108,101,116,116,101,114,32,98,121,32,108,101,116,116,101,114,32,111,110,32,116,104,101,32,119,97,108,108,32,121,111,117,32)..string.char(108,111,111,107,32,97,116,44,32,103,108,111,119,105,110,103,32,97,110,100,32,102,108,105,99,107,101,114,105,110,103,32,108,105,107,101,32,97,32,115,104,111,112,32,115,105,103,110,46)),
	[string.char(71,114,111,117,110,100,32,82,105,110,103)] = (string.char(71,114,111,117,110,100,32,114,105,110,103,58,32,116,104,101,32,108,105,110,101,32,119,114,97,112,115,32,97,114,111,117,110,100,32,121,111,117,32,105,110,32,97,32,99,105,114,99,108,101,32,111,110,32,116,104,101,32,102,108,111,111,114,44)..string.char(32,97,110,100,32,119,97,108,107,115,32,119,105,116,104,32,121,111,117,46)),
	[string.char(80,97,112,101,114,32,78,111,116,101,115)] = (string.char(80,97,112,101,114,32,110,111,116,101,115,58,32,101,97,99,104,32,108,105,110,101,32,105,115,32,97,32,115,116,105,99,107,121,32,110,111,116,101,32,116,104,97,116,32,115,108,97,112,115,32,111,110,116,111,32,116,104,101,32,119,97,108,108)..string.char(32,121,111,117,32,108,111,111,107,32,97,116,32,97,110,100,32,112,101,101,108,115,32,111,102,102,32,108,97,116,101,114,46)),
}
local _dB = { string.char(87,111,114,100,32,98,121,32,119,111,114,100), string.char(87,104,111,108,101,32,108,105,110,101), string.char(65,117,116,111,32,40,115,111,110,103,32,118,105,98,101,41), string.char(80,111,112), string.char(82,97,112), string.char(82,38,66), string.char(66,97,108,108,97,100), string.char(82,111,99,107), string.char(83,99,97,116,116,101,114), string.char(84,121,112,101,119,114,105,116,101,114), string.char(66,111,117,110,99,101), string.char(90,111,111,109), string.char(87,97,118,101), string.char(83,112,105,110), string.char(71,108,105,116,99,104) }
local _dC = {
	[string.char(65,117,116,111,32,40,115,111,110,103,32,118,105,98,101,41)] = (string.char(80,105,99,107,115,32,80,111,112,44,32,82,111,99,107,44,32,82,97,112,44,32,82,38,66,32,111,114,32,66,97,108,108,97,100,32,102,111,114,32,101,97,99,104,32,115,111,110,103,32,102,114,111,109,32,105,116,115,32,103,101,110,114,101)..string.char(32,111,114,32,104,111,119,32,102,97,115,116,32,105,116,39,115,32,115,117,110,103,46)),
	Pop = string.char(80,111,112,58,32,115,111,102,116,32,97,110,100,32,98,111,117,110,99,121,44,32,119,111,114,100,115,32,103,114,111,119,32,105,110,32,103,101,110,116,108,121,32,97,110,100,32,102,108,111,97,116,32,117,112,46),
	Rap = (string.char(82,97,112,58,32,114,97,119,32,97,110,100,32,113,117,105,99,107,44,32,119,111,114,100,115,32,115,110,97,112,32,105,110,32,102,114,111,109,32,116,104,101,32,115,105,100,101,32,97,110,100,32,111,108,100,32,108,105,110,101,115,32,118,97)..string.char(110,105,115,104,32,102,97,115,116,46)),
	[string.char(82,38,66)] = (string.char(82,38,66,58,32,107,97,114,97,111,107,101,44,32,116,104,101,32,119,104,111,108,101,32,108,105,110,101,32,119,97,105,116,115,32,102,97,100,101,100,32,97,110,100,32,101,97,99,104,32,119,111,114,100,32,108,105,103,104,116,115,32,117,112)..string.char(32,97,115,32,105,116,39,115,32,115,117,110,103,46)),
	Ballad = (string.char(66,97,108,108,97,100,58,32,115,108,111,119,44,32,119,111,114,100,115,32,100,114,105,102,116,32,105,110,32,115,111,102,116,108,121,32,97,110,100,32,111,108,100,32,108,105,110,101,115,32,102,97,100,101,32,97,119,97,121,32,116,111,32,116)..string.char(104,101,32,115,105,100,101,46)),
	Rock = string.char(82,111,99,107,58,32,112,117,110,99,104,121,44,32,119,111,114,100,115,32,115,110,97,112,32,105,110,32,104,97,114,100,32,119,105,116,104,32,97,32,108,105,116,116,108,101,32,107,105,99,107,46),
	[string.char(87,111,114,100,32,98,121,32,119,111,114,100)] = string.char(69,97,99,104,32,119,111,114,100,32,112,111,112,115,32,105,110,116,111,32,116,104,101,32,115,107,121,32,116,104,101,32,109,111,109,101,110,116,32,105,116,32,105,115,32,115,117,110,103,46),
	[string.char(87,104,111,108,101,32,108,105,110,101)] = string.char(84,104,101,32,119,104,111,108,101,32,108,105,110,101,32,97,112,112,101,97,114,115,32,97,116,32,111,110,99,101,59,32,119,111,114,100,115,32,108,105,103,104,116,32,117,112,32,97,115,32,116,104,101,121,32,97,114,101,32,115,117,110,103,46),
	Scatter = string.char(87,111,114,100,115,32,108,97,110,100,32,97,116,32,114,97,110,100,111,109,32,115,112,111,116,115,32,97,110,100,32,115,105,122,101,115,32,97,114,111,117,110,100,32,121,111,117,114,32,118,105,101,119,46),
	Typewriter = string.char(69,97,99,104,32,119,111,114,100,32,116,121,112,101,115,32,105,116,115,101,108,102,32,111,117,116,32,108,101,116,116,101,114,32,98,121,32,108,101,116,116,101,114,32,97,115,32,105,116,32,105,115,32,115,117,110,103,46),
	Bounce = string.char(87,111,114,100,115,32,100,114,111,112,32,105,110,32,102,114,111,109,32,97,98,111,118,101,32,97,110,100,32,98,111,117,110,99,101,32,105,110,116,111,32,112,108,97,99,101,46),
	Zoom = string.char(87,111,114,100,115,32,102,108,121,32,105,110,32,102,114,111,109,32,104,117,103,101,32,116,111,32,110,111,114,109,97,108,32,115,105,122,101,46),
	Wave = string.char(87,111,114,100,115,32,112,111,112,32,105,110,44,32,116,104,101,110,32,116,104,101,32,108,105,110,101,32,107,101,101,112,115,32,103,101,110,116,108,121,32,119,97,118,105,110,103,46),
	Spin = string.char(69,97,99,104,32,119,111,114,100,32,115,112,105,110,115,32,97,114,111,117,110,100,32,111,110,99,101,32,97,115,32,105,116,32,97,112,112,101,97,114,115,46),
	Glitch = string.char(87,111,114,100,115,32,102,108,105,99,107,101,114,32,97,110,100,32,106,105,116,116,101,114,32,105,110,32,108,105,107,101,32,97,32,98,114,111,107,101,110,32,115,99,114,101,101,110,46),
}
local _dD = { string.char(79,102,102), string.char(65,108,108), string.char(79,110,101) }
local _dE = { string.char(66,121,32,76,101,110,103,116,104), string.char(69,118,101,110) }


local _dF = {
	word = string.char(87,111,114,100,32,98,121,32,119,111,114,100), words = string.char(87,111,114,100,32,98,121,32,119,111,114,100), wordbyword = string.char(87,111,114,100,32,98,121,32,119,111,114,100), karaoke = string.char(87,111,114,100,32,98,121,32,119,111,114,100),
	letter = string.char(84,121,112,101,119,114,105,116,101,114), letters = string.char(84,121,112,101,119,114,105,116,101,114), typewriter = string.char(84,121,112,101,119,114,105,116,101,114), type = string.char(84,121,112,101,119,114,105,116,101,114),
	line = string.char(87,104,111,108,101,32,108,105,110,101), wholeline = string.char(87,104,111,108,101,32,108,105,110,101), whole = string.char(87,104,111,108,101,32,108,105,110,101), fade = string.char(87,104,111,108,101,32,108,105,110,101),
	rise = string.char(87,104,111,108,101,32,108,105,110,101), slide = string.char(87,104,111,108,101,32,108,105,110,101),
	scatter = string.char(83,99,97,116,116,101,114), cloud = string.char(83,99,97,116,116,101,114),
	bounce = string.char(66,111,117,110,99,101), drop = string.char(66,111,117,110,99,101), zoom = string.char(90,111,111,109), wave = string.char(87,97,118,101), spin = string.char(83,112,105,110), glitch = string.char(71,108,105,116,99,104),
}

local _dG = {
	_bF(255, 255, 255), _bF(228, 216, 255), _bF(184, 158, 255), _bF(255, 138, 170), _bF(255, 214, 94),
	_bF(124, 255, 234), _bF(140, 214, 255), _bF(140, 255, 107), _bF(255, 94, 138),
}

local _dH = {
	lyricsEnabled = true,
	display = string.char(70,108,111,97,116,105,110,103),
	animation = string.char(87,111,114,100,32,98,121,32,119,111,114,100),
	followView = true,
	karaokeDim = true,
	syncOffset = 0,
	syncLock = true, 
	songOffsets = {}, 
	songRates = {}, 
	spotifyClock = string.char(80,114,101,99,105,115,101), 
	wordTiming = string.char(66,121,32,76,101,110,103,116,104),
	look = string.char(76,97,118,101,110,100,101,114),
	font = string.char(77,111,110,116,115,101,114,114,97,116),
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
	fadeSpeed = 1, 
	reveal = string.char(78,111,114,109,97,108), 
	exitStyle = string.char(65,117,116,111), 
	rainbowMode = string.char(70,108,111,119), 
	maxDistance = 800,
	animSpeed = 1,
	popScale = 1,
	beatPulse = true,
	hudBar = true,
	titleCard = false,
	menuBlur = true,
	sky = string.char(79,102,102),
	volume = 0.6,
	shuffle = false,
	repeatMode = string.char(65,108,108),
	autoLyrics = true,
	autoScan = true,
	lastSong = "",
	spotifyMode = false,
	wordSyncLyrics = true, 
	
	skyArt = true, 
	artBackdrop = false, 
	musicReactive = true, 
	beatStrength = 1, 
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
	menuTheme = string.char(77,105,100,110,105,103,104,116), 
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
	uiTab = string.char(79,118,101,114,118,105,101,119), 
	uiX = 0, 
	uiY = 0,
	
	hudStyle = string.char(67,97,114,100), 
	hudPosition = string.char(84,111,112), 
	hudScale = 1,
	hudNext = true, 
	
	vizStyle = string.char(82,105,110,103), 
	aura = false, 
	shockwave = false, 
	skyBeams = false, 
	songConfetti = false, 
	fxIntensity = 1, 
	fxCalmV1 = false, 
	coverColors = false, 
	sleepTimer = string.char(79,102,102),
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
	string.char(91,116,105,58,78,101,111,110,32,83,107,121,108,105,110,101,32,40,76,121,114,105,99,115,51,68,32,68,101,109,111,41,93),
	string.char(91,97,114,58,76,121,114,105,99,115,51,68,93),
	string.char(91,48,48,58,48,52,46,48,48,93,32,73,32,67,65,78,32,83,69,69,32,84,72,69,32,76,73,71,72,84),
	string.char(91,48,48,58,48,55,46,53,48,93,32,84,72,69,32,87,79,82,76,68,32,73,83,32,67,72,65,78,71,73,78,71),
	string.char(91,48,48,58,49,49,46,48,48,93,32,87,69,32,65,82,69,32,65,76,73,86,69),
	(string.char(91,48,48,58,49,52,46,53,48,93,32,60,48,48,58,49,52,46,53,48,62,69,118,101,114,121,32,60,48,48,58,49,53,46,49,48,62,115,105,110,103,108,101,32,60,48,48,58,49,53,46,56,48,62,119,111,114,100,32,60,48,48,58,49)..string.char(54,46,53,48,62,114,105,103,104,116,32,60,48,48,58,49,55,46,48,48,62,111,110,32,60,48,48,58,49,55,46,53,48,62,116,105,109,101,32,60,48,48,58,49,56,46,55,48,62)),
	string.char(91,48,48,58,49,57,46,48,48,93,32,83,117,109,109,101,114,32,97,102,116,101,114,32,104,105,103,104,32,115,99,104,111,111,108,32,119,104,101,110,32,119,101,32,102,105,114,115,116,32,109,101,116),
	string.char(91,48,48,58,50,51,46,53,48,93,32,87,97,108,107,32,97,114,111,117,110,100,32,109,101,44,32,73,39,109,32,102,108,111,97,116,105,110,103,32,105,110,32,116,104,101,32,115,107,121,32,123,108,105,110,101,125),
	string.char(91,48,48,58,50,56,46,48,48,93,32,76,111,111,107,32,117,112,44,32,116,104,101,32,115,116,97,114,115,32,97,114,101,32,115,105,110,103,105,110,103,32,98,97,99,107,32,123,115,99,97,116,116,101,114,125),
	string.char(91,48,48,58,51,50,46,53,48,93,32,87,111,114,100,32,98,121,32,119,111,114,100,32,116,104,101,32,110,105,103,104,116,32,117,110,102,111,108,100,115),
	string.char(91,48,48,58,51,55,46,48,48,93,32,68,114,111,112,32,121,111,117,114,32,109,112,51,115,32,105,110,32,119,111,114,107,115,112,97,99,101,47,76,121,114,105,99,115,51,68,47,83,111,110,103,115),
	string.char(91,48,48,58,52,50,46,48,48,93),
}, string.char(10))




local _dO = {}
for _dP, _dQ in _dH do
	
	_dO[_dP] = if type(_dQ) == string.char(116,97,98,108,101) then table.clone(_dQ) else _dQ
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
	status = string.char(73,100,108,101),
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
	_ep(string.char(115,116,97,116,117,115))
end
local function _ex(_ey, _ez)
	if _dO[_ey] == _ez then
		return
	end
	_dO[_ey] = _ez
	_dS.version += 1
	_ep(string.char(115,101,116,116,105,110,103,115), _ey, _ez)
	_eb.schedule()
end




local _eA = _D:give(Instance.new(string.char(70,111,108,100,101,114)))
_eA.Name = string.char(76,121,114,105,99,115,51,68,95,87,111,114,108,100)
_eA.Parent = workspace

local _eB = _D:give(Instance.new(string.char(83,111,117,110,100)))
_eB.Name = string.char(76,121,114,105,99,115,51,68,95,65,117,100,105,111)
_eB.Looped = false
_eB.Volume = _dO.volume
_eB.Parent = _i



_ed.cache = {}
_ed.queued = {}
_ed.queue = {}
_ed.count = 0
function _ed.get(_eC)
	local _eD = _dO.font .. string.char(0) .. _eC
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
	local _eK = Instance.new(string.char(71,101,116,84,101,120,116,66,111,117,110,100,115,80,97,114,97,109,115))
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
		if not _eP or type(_eQ) ~= string.char(116,97,98,108,101) then
			return
		end
		local _eR = false
		if _eO.autoTitle and type(_eQ.Name) == string.char(115,116,114,105,110,103) and _eQ.Name ~= "" then
			_eO.title = _eQ.Name
			_eO.autoTitle = false
			_eR = true
		end
		if _eO.artist == "" and type(_eQ.Creator) == string.char(116,97,98,108,101) and type(_eQ.Creator.Name) == string.char(115,116,114,105,110,103) then
			_eO.artist = _eQ.Creator.Name
			_eR = true
		end
		if _eR and _dR.byUid[_eO.uid] then
			_ep(string.char(112,108,97,121,108,105,115,116))
			if _eO.uid == _dR.currentUid then
				_ep(string.char(115,111,110,103), _eO)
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
	return (_eU:gsub(string.char(92), string.char(47)):gsub(string.char(47,43,36), ""))
end
local function _eV(_eW)
	return (_eW:gsub(string.char(37,46,91,37,119,93,43,36), ""))
end

do
local _eX = table.concat({
	string.char(76,89,82,73,67,83,51,68,32,77,85,83,73,67,32,70,79,76,68,69,82),
	"",
	string.char(49,46,32,80,117,116,32,46,109,112,51,32,47,32,46,111,103,103,32,47,32,46,119,97,118,32,102,105,108,101,115,32,105,110,32,116,104,101,32,83,111,110,103,115,32,102,111,108,100,101,114,46),
	(string.char(50,46,32,84,104,101,121,32,97,112,112,101,97,114,32,105,110,32,116,104,101,32,112,108,97,121,108,105,115,116,32,98,121,32,116,104,101,109,115,101,108,118,101,115,32,119,104,105,108,101,32,116,104,101,32,115,99,114,105,112,116,32,114,117)..string.char(110,115,46)),
	(string.char(51,46,32,83,117,98,102,111,108,100,101,114,115,32,111,102,32,83,111,110,103,115,32,98,101,99,111,109,101,32,112,108,97,121,108,105,115,116,115,32,40,83,111,110,103,115,47,67,104,105,108,108,47,115,111,110,103,46,109,112,51,32,115,104)..string.char(111,119,115,32,97,115,32,67,104,105,108,108,41,46)),
	(string.char(52,46,32,78,97,109,101,32,115,111,110,103,115,32,39,65,114,116,105,115,116,32,45,32,84,105,116,108,101,46,109,112,51,39,32,115,111,32,108,121,114,105,99,115,32,99,97,110,32,98,101,32,102,111,117,110,100,32,111,110,108,105,110,101)..string.char(32,97,117,116,111,109,97,116,105,99,97,108,108,121,46)),
	(string.char(53,46,32,76,121,114,105,99,115,32,102,111,117,110,100,32,111,110,108,105,110,101,32,97,114,101,32,115,97,118,101,100,32,97,115,32,39,65,114,116,105,115,116,32,45,32,84,105,116,108,101,46,108,114,99,39,32,110,101,120,116,32,116,111)..string.char(32,116,104,101,32,115,111,110,103,46)),
	(string.char(32,32,32,89,111,117,32,99,97,110,32,97,108,115,111,32,112,117,116,32,121,111,117,114,32,111,119,110,32,46,108,114,99,32,111,114,32,46,116,120,116,32,108,121,114,105,99,115,32,116,104,101,114,101,32,119,105,116,104,32,116,104,101,32)..string.char(115,97,109,101,32,110,97,109,101,46)),
	(string.char(54,46,32,67,111,118,101,114,32,97,114,116,58,32,39,65,114,116,105,115,116,32,45,32,84,105,116,108,101,46,112,110,103,39,32,47,32,39,46,106,112,103,39,32,110,101,120,116,32,116,111,32,116,104,101,32,115,111,110,103,44,32,111,114)..string.char(32,99,111,118,101,114,46,112,110,103,32,105,110,32,116,104,101,32,102,111,108,100,101,114,46)),
}, string.char(10))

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
	local _fc, _fd = pcall(_O.exists, _Q .. string.char(47,82,69,65,68,77,69,46,116,120,116))
	if _fc and not _fd then
		pcall(_O.write, _Q .. string.char(47,82,69,65,68,77,69,46,116,120,116), _eX)
	end
end
end

local function _fe(_ff)
	local _fg, _fh = pcall(_O.exists, _ff)
	return _fg and _fh == true
end


do
local _fi = { string.char(111,102,102,105,99,105,97,108), string.char(108,121,114,105,99), string.char(97,117,100,105,111), string.char(118,105,100,101,111), string.char(118,105,115,117,97,108,105), string.char(104,100), string.char(52,107), string.char(114,101,109,97,115,116,101,114), string.char(101,120,112,108,105,99,105,116), string.char(99,108,101,97,110), string.char(109,118), string.char(109,47,118), string.char(112,114,111,100) }
local function _fj(_fk)
	local _fl = _fk:lower()
	for _fm, _fn in _fi do
		if _fl:find(string.char(37,102,91,37,119,93) .. _fn:gsub(string.char(47), string.char(37,37,47))) then
			return ""
		end
	end
	return nil
end
function _eh.splitName(_fo)
	local _fp = _fo:gsub(string.char(95), string.char(32))
	_fp = _fp:gsub(string.char(37,115,42,37,98,40,41), _fj)
	_fp = _fp:gsub(string.char(37,115,42,37,98,91,93), _fj)
	_fp = _fp:gsub(string.char(94,37,100,37,100,63,37,100,63,37,115,42,91,37,46,37,45,93,37,115,43), "")
	_fp = _bh(_fp:gsub(string.char(37,115,43), string.char(32)))
	for _fq, _fr in { string.char(32,45,32), string.char(32,226,128,147,32), string.char(32,226,128,148,32), string.char(32,126,32) } do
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
	for _fx, _fy in { string.char(46,108,114,99), string.char(46,116,120,116) } do
		local _fz = _fw .. _fy
		if _fe(_fz) then
			local _fA, _fB = pcall(_O.read, _fz)
			if _fA and type(_fB) == string.char(115,116,114,105,110,103) and _fB ~= "" then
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
	local _fE = _fC.lyricsFile or (_eV(_fC.path) .. string.char(46,108,114,99))
	local _fF = pcall(_O.write, _fE, _fD)
	if _fF then
		_fC.lyricsFile = _fE
	end
	return _fF
end

function _eh.findCover(_fG)
	local _fH = _eV(_fG)
	for _fI, _fJ in _W do
		if _fe(_fH .. string.char(46) .. _fJ) then
			return _fH .. string.char(46) .. _fJ
		end
	end
	local _fK = _fG:match(string.char(94,40,46,42,41,91,47,92,93,91,94,47,92,93,43,36)) or ""
	for _fL, _fM in _W do
		local _fN = _fK .. string.char(47,99,111,118,101,114,46) .. _fM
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
	if not (_fR and type(_fS) == string.char(115,116,114,105,110,103) and _fS ~= "") and _O.ok and _O.folders then
		
		
		
		local _fT = (_fP:match(string.char(37,46,40,37,119,43,41,36)) or string.char(98,105,110)):lower()
		local _fU = 5381
		for _fV = 1, #_fP do
			_fU = (_fU * 33 + _fP:byte(_fV)) % 4294967296
		end
		local _fW = _Q .. string.char(47,99,97,99,104,101,47,97) .. string.format(string.char(37,48,56,120), _fU) .. string.char(46) .. _fT
		if not _fe(_fW) then
			local _fX, _fY = pcall(_O.read, _fP)
			if _fX and type(_fY) == string.char(115,116,114,105,110,103) and #_fY > 0 then
				local _fZ, _ga = pcall(_O.isfolder, _Q .. string.char(47,99,97,99,104,101))
				if not (_fZ and _ga) then
					pcall(_O.makefolder, _Q .. string.char(47,99,97,99,104,101))
				end
				pcall(_O.write, _fW, _fY)
			end
		end
		_fR, _fS = pcall(_O.asset, _fW)
	end
	if _fR and type(_fS) == string.char(115,116,114,105,110,103) and _fS ~= "" then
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
		if not _gj or type(_gk) ~= string.char(116,97,98,108,101) then
			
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
			if type(_gp) ~= string.char(115,116,114,105,110,103) then
				continue
			end
			local _gq = (_gp:match(string.char(37,46,40,37,119,43,41,36)) or ""):lower()
			if _V[_gq] then
				local _gr = _eT(_gp)
				_ge[_gr] = true
				if not _dR.byPath[_gr] then
					local _gs = _gr:match(string.char(40,91,94,47,93,43,41,37,46,37,119,43,36)) or _gr
					local _gt, _gu = _eh.splitName(_gs)
					local _gv, _gw = _eh.readLyrics(_gp)
					local _gx = _dU.add({
						path = _gp, key = _gr, group = _gi, title = _gu, artist = _gt,
						lyricsText = _gv, cover = _eh.findCover(_gp),
					})
					_gx.lyricsFile = _gw
					_gb += 1
				end
			elseif _gq == "" or not (_gq == string.char(108,114,99) or _gq == string.char(116,120,116) or table.find(_W, _gq)) then
				local _gy, _gz = pcall(_O.isfolder, _gp)
				if _gy and _gz then
					table.insert(_gn, _gp)
				end
			end
		end
		if _gh < 2 then
			for _gA, _gB in _gn do
				_gf(_gB, _gh + 1, _eT(_gB):match(string.char(40,91,94,47,93,43,41,36)) or _gi)
			end
		end
	end
	if not pcall(_gf, _R, 0, string.char(83,111,110,103,115)) then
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
	return (_gG:gsub(string.char(91,94,37,119,37,45,95,37,46,126,93), function(_gH)
		return string.format(string.char(37,37,37,48,50,88), _gH:byte())
	end))
end

do
local function _gI(_gJ)
	if _O.request then
		local _gK, _gL = pcall(_O.request, {
			Url = _gJ, Method = string.char(71,69,84),
			Headers = { [string.char(85,115,101,114,45,65,103,101,110,116)] = string.char(76,121,114,105,99,115,51,68,32,118,51,32,40,82,111,98,108,111,120,32,108,121,114,105,99,115,32,112,108,97,121,101,114,41), [string.char(65,99,99,101,112,116)] = string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110) },
		})
		if _gK and type(_gL) == string.char(116,97,98,108,101) and type(_gL.Body) == string.char(115,116,114,105,110,103) then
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
	if _gN and type(_gO) == string.char(115,116,114,105,110,103) then
		return _gO
	end
	return nil
end

do
	local _gP, _gQ = pcall(function()
		return game.HttpGet
	end)
	_ei.available = _O.request ~= nil
		or (_gP and type(_gQ) == string.char(102,117,110,99,116,105,111,110) and _J(string.char(105,100,101,110,116,105,102,121,101,120,101,99,117,116,111,114), string.char(103,101,116,101,120,101,99,117,116,111,114,110,97,109,101), string.char(103,101,116,103,101,110,118)) ~= nil)
end

local function _gR(_gS)
	local _gT = _gI(string.char(104,116,116,112,115,58,47,47,108,114,99,108,105,98,46,110,101,116,47,97,112,105,47,115,101,97,114,99,104,63) .. _gS)
	if not _gT then
		return {}
	end
	local _gU, _gV = pcall(_j.JSONDecode, _j, _gT)
	return (_gU and type(_gV) == string.char(116,97,98,108,101)) and _gV or {}
end


local function _gW(_gX, _gY)
	local _gZ = {}
	for _ha in (_gX .. string.char(10)):gmatch(string.char(40,91,94,10,93,42,41,10)) do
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
	local _he = { (string.char(35,32,69,115,116,105,109,97,116,101,100,32,116,105,109,105,110,103,32,40,110,111,32,115,121,110,99,101,100,32,108,121,114,105,99,115,32,102,111,117,110,100,41,46,32,70,105,120,32,108,105,110,101,115,32,119,105,116,104,32,83,116,97,109)..string.char(112,32,105,110,32,116,104,101,32,69,100,105,116,111,114,46)) }
	for _hf, _hg in _gZ do
		table.insert(_he, _bo(_hc + (_hd - _hc) * (_hf - 1) / #_gZ) .. string.char(32) .. _hg)
	end
	return table.concat(_he, string.char(10))
end






local function _hh(_hi)
	_hi = tostring(_hi or ""):lower()
	_hi = _hi:gsub(string.char(37,98,40,41), ""):gsub(string.char(37,98,91,93), ""):gsub(string.char(37,115,43,37,45,37,115,43,46,42,36), "")
	return (_hi:gsub(string.char(91,37,112,37,115,93), ""))
end

local function _hj(_hk)
	local _hl = math.max(0, math.floor(_hk / 10 + 0.5))
	return (string.char(37,48,50,100,58,37,48,53,46,50,102)):format(_hl // 6000, (_hl % 6000) / 100)
end


local _hm = { string.char(228,189,156,232,175,141), string.char(228,189,156,230,155,178), string.char(231,188,150,230,155,178), string.char(229,136,182,228,189,156), string.char(230,183,183,233,159,179), string.char(230,175,141,229,184,166), string.char(229,144,137,228,187,150), string.char(229,146,140,229,163,176), string.char(229,189,149,233,159,179), string.char(231,155,145,229,136,182), string.char(229,135,186,229,147,129), string.char(232,175,141,239,188,154), string.char(230,155,178,239,188,154) }

local function _hn(_ho)
	local _hp, _hq = {}, 0
	for _hr in (_ho .. string.char(10)):gmatch(string.char(40,91,94,10,93,42,41,10)) do
		local _hs, _ht, _hu = _hr:match(string.char(94,37,91,40,37,100,43,41,44,40,37,100,43,41,37,93,40,46,42,41,36))
		if _hs then
			
			
			local _hv, _hw, _hx = {}, nil, ""
			
			local _hy, _hz = {}, 1
			while true do
				local _hA, _hB, _hC = _hu:find(string.char(37,40,40,37,100,43,41,44,37,100,43,44,37,100,43,37,41), _hz)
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
				if _hG:match(string.char(37,115,36)) then
					local _hH = _bh(_hx)
					if _hH ~= "" then
						table.insert(_hv, (string.char(60,37,115,62,37,115)):format(_hj(_hw), _hH))
					end
					_hw, _hx = nil, ""
				end
			end
			if _hw and _bh(_hx) ~= "" then
				table.insert(_hv, (string.char(60,37,115,62,37,115)):format(_hj(_hw), _bh(_hx)))
			end
			local _hI = table.concat(_hv, string.char(32))
			local _hJ = false
			for _hK, _hL in _hm do
				if _hI:find(_hL, 1, true) then
					_hJ = true
					break
				end
			end
			if #_hv > 0 and not _hJ then
				local _hM = tonumber(_hs)
				table.insert(_hp, (string.char(91,37,115,45,37,115,93,32,37,115)):format(_hj(_hM), _hj(_hM + math.max(50, tonumber(_ht))), _hI))
				_hq += 1
			end
		end
	end
	return _hq > 0 and table.concat(_hp, string.char(10)) or nil
end

function _ei.findWordSynced(_hN, _hO, _hP)
	_hN, _hO = _hN or "", _hO or ""
	if _hN == "" then
		return nil
	end
	local _hQ = _gF(_hO ~= "" and (_hN .. string.char(32) .. _hO) or _hN)
	local _hR = _gI(string.char(104,116,116,112,115,58,47,47,109,117,115,105,99,46,49,54,51,46,99,111,109,47,97,112,105,47,99,108,111,117,100,115,101,97,114,99,104,47,112,99,63,115,61) .. _hQ .. string.char(38,116,121,112,101,61,49,38,108,105,109,105,116,61,49,48))
	if not _hR then
		return nil
	end
	local _hS, _hT = pcall(_j.JSONDecode, _j, _hR)
	local _hU = _hS and type(_hT) == string.char(116,97,98,108,101) and type(_hT.result) == string.char(116,97,98,108,101) and _hT.result.songs
	if type(_hU) ~= string.char(116,97,98,108,101) then
		return nil
	end
	local _hV, _hW = _hh(_hN), _hh(_hO)
	local _hX = {}
	for _hY, _hZ in _hU do
		if type(_hZ) ~= string.char(116,97,98,108,101) or not _hZ.id then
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
		for _ic, _id in (type(_hZ.ar) == string.char(116,97,98,108,101) and _hZ.ar or {}) do
			local _ie = _hh(type(_id) == string.char(116,97,98,108,101) and _id.name or "")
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
		local _ik = _gI(((string.char(104,116,116,112,115,58,47,47,109,117,115,105,99,46,49,54,51,46,99,111,109,47,97,112,105,47,115,111,110,103,47,108,121,114,105,99,47,118,49,63,105,100,61,37,115,38,108,118,61,49,38,121,118,61,49,38,116,118,61,48,38,114,118,61)..string.char(48,38,107,118,61,48))):format(tostring(_hX[_ij].id)))
		local _il, _im = pcall(_j.JSONDecode, _j, _ik or "")
		local _in = _il and type(_im) == string.char(116,97,98,108,101) and type(_im.yrc) == string.char(116,97,98,108,101) and _im.yrc.lyric
		if type(_in) == string.char(115,116,114,105,110,103) and _in ~= "" then
			local _io = _hn(_in)
			if _io then
				return (string.char(91,116,105,58,37,115,93,10,91,97,114,58,37,115,93,10)):format(_hN, _hO) .. _io
			end
		end
		task.wait(0.15)
	end
	return nil
end






local function _ip(_iq, _ir)
	local _is, _it = {}, {}
	for _iu in (_iq .. string.char(10)):gmatch(string.char(40,91,94,10,93,42,41,10)) do
		local _iv, _iw = _iu:match(string.char(94,37,91,40,37,100,43,41,58,40,37,100,43,37,46,63,37,100,42,41))
		if _iv then
			local _ix = _iu:gsub(string.char(94,37,91,91,94,37,93,93,42,37,93), "")
			if _ir then
				_ix = _ix:gsub(string.char(60,91,94,62,93,42,62), "")
			end
			local _iy = _hh(_ix)
			if _iy ~= "" then
				_is[_iy] = (_is[_iy] or 0) + 1
				
				_it[_iy .. string.char(35) .. _is[_iy]] = tonumber(_iv) * 60 + tonumber(_iw)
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
		return string.char(35,32,76,121,114,105,99,115,51,68,58,32,119,111,114,100,32,116,105,109,105,110,103,32,99,104,101,99,107,101,100,32,97,103,97,105,110,115,116,32,108,114,99,108,105,98,32,40,115,97,109,101,32,114,101,99,111,114,100,105,110,103,41,10) .. _iz
	end
	return ((string.char(35,32,76,121,114,105,99,115,51,68,58,32,119,111,114,100,32,116,105,109,105,110,103,32,115,104,105,102,116,101,100,32,37,43,46,50,102,115,32,116,111,32,109,97,116,99,104,32,116,104,105,115,32,114,101,108,101,97,115,101,10,91,111,102)..string.char(102,115,101,116,58,37,100,93,10))):format(-_iG, math.floor(_iG * 1000 + 0.5)) .. _iz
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
		local _iW = _gI(((string.char(104,116,116,112,115,58,47,47,108,114,99,108,105,98,46,110,101,116,47,97,112,105,47,103,101,116,63,116,114,97,99,107,95,110,97,109,101,61,37,115,38,97,114,116,105,115,116,95,110,97,109,101,61,37,115,38,97,108,98,117,109,95,110,97)..string.char(109,101,61,37,115,38,100,117,114,97,116,105,111,110,61,37,100))):format(
			_gF(_iS), _gF(_iT), _gF(_iV), math.floor(_iU + 0.5)))
		if _iW then
			local _iX, _iY = pcall(_j.JSONDecode, _j, _iW)
			if _iX and type(_iY) == string.char(116,97,98,108,101) and type(_iY.syncedLyrics) == string.char(115,116,114,105,110,103) and _iY.syncedLyrics ~= "" then
				return (string.char(91,116,105,58,37,115,93,10,91,97,114,58,37,115,93,10)):format(tostring(_iY.trackName or _iS), tostring(_iY.artistName or _iT)) .. _iY.syncedLyrics
			end
		end
	end
	local _iZ = {}
	if _iT ~= "" then
		table.insert(_iZ, string.char(116,114,97,99,107,95,110,97,109,101,61) .. _gF(_iS) .. string.char(38,97,114,116,105,115,116,95,110,97,109,101,61) .. _gF(_iT))
		table.insert(_iZ, string.char(113,61) .. _gF(_iT .. string.char(32) .. _iS))
	end
	table.insert(_iZ, string.char(113,61) .. _gF(_iS))

	local _ja, _jb = nil, -math.huge
	for _jc, _jd in _iZ do
		for _je, _jf in _gR(_jd) do
			if type(_jf) ~= string.char(116,97,98,108,101) or _jf.instrumental then
				continue
			end
			local _jg = type(_jf.syncedLyrics) == string.char(115,116,114,105,110,103) and _jf.syncedLyrics ~= ""
			local _jh = type(_jf.plainLyrics) == string.char(115,116,114,105,110,103) and _jf.plainLyrics ~= ""
			if not _jg and not _jh then
				continue
			end
			local _ji = _jg and 100 or 0
			if _iU and _iU > 0 and tonumber(_jf.duration) then
				_ji -= math.min(60, math.abs(tonumber(_jf.duration) - _iU) * 2)
			end
			if type(_jf.trackName) == string.char(115,116,114,105,110,103) and _jf.trackName:lower() == _iS:lower() then
				_ji += 15
			end
			if _iT ~= "" and type(_jf.artistName) == string.char(115,116,114,105,110,103) and _jf.artistName:lower():find(_iT:lower(), 1, true) then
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
	local _jj = (string.char(91,116,105,58,37,115,93,10,91,97,114,58,37,115,93,10)):format(tostring(_ja.trackName or _iS), tostring(_ja.artistName or _iT))
	if type(_ja.syncedLyrics) == string.char(115,116,114,105,110,103) and _ja.syncedLyrics ~= "" then
		return _jj .. _ja.syncedLyrics
	end
	local _jk = _gW(_ja.plainLyrics, _iU)
	return _jk and (_jj .. _jk) or nil
end




function _ei.versions(_jl, _jm, _jn)
	_jl, _jm = _jl or "", _jm or ""
	local _jo, _jp = {}, {}
	local function _jq(_jr)
		local _js = _jr.text:gsub(string.char(37,115,43), ""):sub(1, 400)
		if _jp[_js] then
			return
		end
		_jp[_js] = true
		_jr.diff = (_jn and _jn > 0 and _jr.dur) and math.abs(_jr.dur - _jn) or 999
		table.insert(_jo, _jr)
	end
	local _jt = {}
	if _jm ~= "" then
		table.insert(_jt, string.char(116,114,97,99,107,95,110,97,109,101,61) .. _gF(_jl) .. string.char(38,97,114,116,105,115,116,95,110,97,109,101,61) .. _gF(_jm))
		table.insert(_jt, string.char(113,61) .. _gF(_jm .. string.char(32) .. _jl))
	end
	table.insert(_jt, string.char(113,61) .. _gF(_jl))
	for _ju, _jv in _jt do
		for _jw, _jx in _gR(_jv) do
			if type(_jx) == string.char(116,97,98,108,101) and type(_jx.syncedLyrics) == string.char(115,116,114,105,110,103) and _jx.syncedLyrics ~= "" then
				_jq({
					source = string.char(108,114,99,108,105,98), kind = string.char(108,105,110,101), dur = tonumber(_jx.duration),
					name = tostring(_jx.trackName or _jl) .. string.char(32,226,128,147,32) .. tostring(_jx.artistName or _jm),
					text = (string.char(91,116,105,58,37,115,93,10,91,97,114,58,37,115,93,10)):format(tostring(_jx.trackName or _jl), tostring(_jx.artistName or _jm)) .. _jx.syncedLyrics,
				})
			end
		end
		task.wait(0.15)
	end
	
	local _jy = _gI(string.char(104,116,116,112,115,58,47,47,109,117,115,105,99,46,49,54,51,46,99,111,109,47,97,112,105,47,99,108,111,117,100,115,101,97,114,99,104,47,112,99,63,115,61) .. _gF(_jm ~= "" and (_jl .. string.char(32) .. _jm) or _jl) .. string.char(38,116,121,112,101,61,49,38,108,105,109,105,116,61,56))
	local _jz, _jA = pcall(_j.JSONDecode, _j, _jy or "")
	local _jB = _jz and type(_jA) == string.char(116,97,98,108,101) and type(_jA.result) == string.char(116,97,98,108,101) and _jA.result.songs
	local _jC = _hh(_jl)
	local _jD = 0
	for _jE, _jF in (type(_jB) == string.char(116,97,98,108,101) and _jB or {}) do
		if _jD >= 4 then
			break
		end
		if type(_jF) ~= string.char(116,97,98,108,101) or not _jF.id or not _hh(_jF.name):find(_jC, 1, true) then
			continue
		end
		_jD += 1
		local _jG = _gI(((string.char(104,116,116,112,115,58,47,47,109,117,115,105,99,46,49,54,51,46,99,111,109,47,97,112,105,47,115,111,110,103,47,108,121,114,105,99,47,118,49,63,105,100,61,37,115,38,108,118,61,49,38,121,118,61,49,38,116,118,61,48,38,114,118,61)..string.char(48,38,107,118,61,48))):format(tostring(_jF.id)))
		local _jH, _jI = pcall(_j.JSONDecode, _j, _jG or "")
		local _jJ = tonumber(_jF.dt) and tonumber(_jF.dt) / 1000 or nil
		local _jK = type(_jF.ar) == string.char(116,97,98,108,101) and type(_jF.ar[1]) == string.char(116,97,98,108,101) and tostring(_jF.ar[1].name) or _jm
		local _jL = (string.char(91,116,105,58,37,115,93,10,91,97,114,58,37,115,93,10)):format(tostring(_jF.name), _jK)
		if _jH and type(_jI) == string.char(116,97,98,108,101) then
			local _jM = type(_jI.yrc) == string.char(116,97,98,108,101) and _jI.yrc.lyric
			local _jN = type(_jM) == string.char(115,116,114,105,110,103) and _jM ~= "" and _hn(_jM)
			if _jN then
				_jq({ source = string.char(78,101,116,69,97,115,101), kind = string.char(119,111,114,100), dur = _jJ, name = tostring(_jF.name) .. string.char(32,226,128,147,32) .. _jK, text = _jL .. _jN })
			end
			local _jO = type(_jI.lrc) == string.char(116,97,98,108,101) and _jI.lrc.lyric
			if type(_jO) == string.char(115,116,114,105,110,103) and _jO:find(string.char(37,91,37,100,43,58,37,100)) then
				_jq({ source = string.char(78,101,116,69,97,115,101), kind = string.char(108,105,110,101), dur = _jJ, name = tostring(_jF.name) .. string.char(32,226,128,147,32) .. _jK, text = _jL .. _jO })
			end
		end
		task.wait(0.15)
	end
	
	table.sort(_jo, function(_jP, _jQ)
		
		local _jR, _jS = _jP.diff < 2 and 0 or math.floor(_jP.diff + 0.5), _jQ.diff < 2 and 0 or math.floor(_jQ.diff + 0.5)
		if _jR ~= _jS then
			return _jR < _jS
		end
		return _jP.kind == string.char(119,111,114,100) and _jQ.kind ~= string.char(119,111,114,100)
	end)
	return _jo
end


function _ei.genreOf(_jT, _jU)
	_jT, _jU = _jT or "", _jU or ""
	if _jT == "" then
		return nil
	end
	local _jV = _gI(string.char(104,116,116,112,115,58,47,47,105,116,117,110,101,115,46,97,112,112,108,101,46,99,111,109,47,115,101,97,114,99,104,63,101,110,116,105,116,121,61,115,111,110,103,38,108,105,109,105,116,61,53,38,116,101,114,109,61) .. _gF((_jU ~= "" and (_jU .. string.char(32)) or "") .. _jT))
	local _jW, _jX = pcall(_j.JSONDecode, _j, _jV or "")
	local _jY = _jW and type(_jX) == string.char(116,97,98,108,101) and _jX.results
	if type(_jY) ~= string.char(116,97,98,108,101) then
		return nil
	end
	local _jZ = _hh(_jT)
	for _ka, _kb in _jY do
		if type(_kb) == string.char(116,97,98,108,101) and type(_kb.primaryGenreName) == string.char(115,116,114,105,110,103) and _hh(_kb.trackName):find(_jZ, 1, true) then
			return _kb.primaryGenreName
		end
	end
	local _kc = _jY[1]
	return type(_kc) == string.char(116,97,98,108,101) and type(_kc.primaryGenreName) == string.char(115,116,114,105,110,103) and _kc.primaryGenreName or nil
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






_ej.REDIRECT = string.char(104,116,116,112,58,47,47,49,50,55,46,48,46,48,46,49,58,56,56,56,56,47,99,97,108,108,98,97,99,107)
_ej.SCOPES = (string.char(117,115,101,114,45,114,101,97,100,45,99,117,114,114,101,110,116,108,121,45,112,108,97,121,105,110,103,32,117,115,101,114,45,114,101,97,100,45,112,108,97,121,98,97,99,107,45,115,116,97,116,101,32,117,115,101,114,45,109,111,100,105,102,121)..string.char(45,112,108,97,121,98,97,99,107,45,115,116,97,116,101,32,117,115,101,114,45,108,105,98,114,97,114,121,45,114,101,97,100,32,117,115,101,114,45,108,105,98,114,97,114,121,45,109,111,100,105,102,121))
_ej.FILE = _O.folders and (_Q .. string.char(47,115,112,111,116,105,102,121,46,106,115,111,110)) or string.char(76,121,114,105,99,115,51,68,95,115,112,111,116,105,102,121,46,106,115,111,110)
_ej.LYRICS_DIR = _Q .. string.char(47,83,112,111,116,105,102,121,76,121,114,105,99,115)
_ej.CACHE_DIR = _Q .. string.char(47,99,97,99,104,101)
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
_ej.status = string.char(78,111,116,32,99,111,110,110,101,99,116,101,100,46,32,70,111,108,108,111,119,32,116,104,101,32,115,101,116,117,112,32,115,116,101,112,115,32,98,101,108,111,119,46)
_ej.statusColor = nil
_ej.suppressReload = false
_ej.byUid = {}
_ej.holdUntil = 0
_ej.seekToken = 0
_ej.statusStale = true
_ej.refreshing = false
_ej.refreshError = nil

do
local _kj = string.char(65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,48,49,50,51,52,53,54,55,56,57,43,47)
local function _kk(_kl)
	local _km = {}
	for _kn = 1, #_kl, 3 do
		local _ko, _kp, _kq = _kl:byte(_kn, _kn + 2)
		local _kr = _ko * 65536 + (_kp or 0) * 256 + (_kq or 0)
		local _ks, _kt, _ku, _kv = _kr // 262144 % 64, _kr // 4096 % 64, _kr // 64 % 64, _kr % 64
		table.insert(_km, _kj:sub(_ks + 1, _ks + 1) .. _kj:sub(_kt + 1, _kt + 1)
			.. (_kp and _kj:sub(_ku + 1, _ku + 1) or string.char(61)) .. (_kq and _kj:sub(_kv + 1, _kv + 1) or string.char(61)))
	end
	return table.concat(_km)
end

local function _kw(_kx, _ky)
	if type(_kx) ~= string.char(116,97,98,108,101) then
		return nil
	end
	_ky = _ky:lower()
	for _kz, _kA in _kx do
		if type(_kz) == string.char(115,116,114,105,110,103) and _kz:lower() == _ky then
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
	return (tostring(_kG):gsub(string.char(91,94,37,119,93), ""))
end
_ej.ensureDir, _ej.safeName = _kB, _kF

function _ej.setStatus(_kH, _kI)
	_ej.status, _ej.statusColor = _kH, _kI
	
	_ej.statusStale = true
	if _ej.active then
		_eu(_kH, _kI)
	end
	_ep(string.char(115,112,111,116,105,102,121))
end

function _ej.songStatus(_kJ)
	if #_kJ.parsed.lines > 0 then
		_ej.setStatus(string.char(83,112,111,116,105,102,121,58,32) .. _kJ.title .. string.char(32,194,183,32,108,121,114,105,99,115,32,114,101,97,100,121,46), _cJ.good)
	else
		_ej.setStatus(string.char(83,112,111,116,105,102,121,58,32,110,111,32,108,121,114,105,99,115,32,102,111,117,110,100,32,102,111,114,32) .. _kJ.title .. string.char(46,32,89,111,117,32,99,97,110,32,97,100,100,32,116,104,101,109,32,105,110,32,116,104,101,32,69,100,105,116,111,114,32,116,97,98,46), _cJ.warn)
	end
	_ej.statusStale = false
end

function _ej.http(_kK, _kL, _kM, _kN)
	if not _O.request then
		return nil, string.char(89,111,117,114,32,101,120,101,99,117,116,111,114,32,104,97,115,32,110,111,32,114,101,113,117,101,115,116,40,41,32,102,117,110,99,116,105,111,110,46)
	end
	local _kO, _kP = pcall(_O.request, { Url = _kL, Method = _kK, Headers = _kM or {}, Body = _kN })
	if not _kO or type(_kP) ~= string.char(116,97,98,108,101) then
		return nil, string.char(67,111,117,108,100,32,110,111,116,32,114,101,97,99,104,32,83,112,111,116,105,102,121,46)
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
	if _kQ and type(_kR) == string.char(116,97,98,108,101) then
		for _kS in _ej.creds do
			if type(_kR[_kS]) == string.char(115,116,114,105,110,103) then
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
	return (string.char(104,116,116,112,115,58,47,47,97,99,99,111,117,110,116,115,46,115,112,111,116,105,102,121,46,99,111,109,47,97,117,116,104,111,114,105,122,101,63,114,101,115,112,111,110,115,101,95,116,121,112,101,61,99,111,100,101,38,115,104,111,119,95,100)..string.char(105,97,108,111,103,61,116,114,117,101))
		.. string.char(38,99,108,105,101,110,116,95,105,100,61) .. _gF(_ej.creds.clientId)
		.. string.char(38,115,99,111,112,101,61) .. _gF(_ej.SCOPES)
		.. string.char(38,114,101,100,105,114,101,99,116,95,117,114,105,61) .. _gF(_ej.REDIRECT)
end

function _ej.tokenRequest(_kT)
	local _kU = _ej.creds
	if _kU.clientId == "" or _kU.clientSecret == "" then
		return false, string.char(69,110,116,101,114,32,121,111,117,114,32,67,108,105,101,110,116,32,73,68,32,97,110,100,32,67,108,105,101,110,116,32,115,101,99,114,101,116,32,102,105,114,115,116,46)
	end
	local _kV, _kW = _ej.http(string.char(80,79,83,84), string.char(104,116,116,112,115,58,47,47,97,99,99,111,117,110,116,115,46,115,112,111,116,105,102,121,46,99,111,109,47,97,112,105,47,116,111,107,101,110), {
		[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] = string.char(97,112,112,108,105,99,97,116,105,111,110,47,120,45,119,119,119,45,102,111,114,109,45,117,114,108,101,110,99,111,100,101,100),
		[string.char(65,117,116,104,111,114,105,122,97,116,105,111,110)] = string.char(66,97,115,105,99,32) .. _kk(_kU.clientId .. string.char(58) .. _kU.clientSecret),
	}, _kT)
	if not _kV then
		return false, tostring(_kW)
	end
	local _kX, _kY = pcall(_j.JSONDecode, _j, _kW or "")
	if _kV ~= 200 or not _kX or type(_kY) ~= string.char(116,97,98,108,101) or type(_kY.access_token) ~= string.char(115,116,114,105,110,103) then
		local _kZ = (_kX and type(_kY) == string.char(116,97,98,108,101) and (_kY.error_description or _kY.error)) or (string.char(72,84,84,80,32) .. _kV)
		return false, tostring(_kZ)
	end
	_ej.accessToken = _kY.access_token
	_ej.tokenExpires = os.clock() + (tonumber(_kY.expires_in) or 3600) - 60
	if type(_kY.refresh_token) == string.char(115,116,114,105,110,103) and _kY.refresh_token ~= "" then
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
		return false, string.char(78,111,116,32,99,111,110,110,101,99,116,101,100,32,116,111,32,83,112,111,116,105,102,121,46)
	end
	
	if _ej.refreshing then
		local _la = os.clock()
		while _ej.refreshing and os.clock() - _la < 20 do
			task.wait(0.1)
		end
		if _ej.accessToken and os.clock() < _ej.tokenExpires then
			return true
		end
		return false, _ej.refreshError or string.char(67,111,117,108,100,32,110,111,116,32,114,101,102,114,101,115,104,32,116,104,101,32,83,112,111,116,105,102,121,32,108,111,103,105,110,46)
	end
	_ej.refreshing = true
	local _lb, _lc, _ld = pcall(_ej.tokenRequest, string.char(103,114,97,110,116,95,116,121,112,101,61,114,101,102,114,101,115,104,95,116,111,107,101,110,38,114,101,102,114,101,115,104,95,116,111,107,101,110,61) .. _gF(_ej.creds.refreshToken))
	_ej.refreshing = false
	if _lb and _lc then
		_ej.refreshError = nil
		return true
	end
	_ej.refreshError = string.char(67,111,117,108,100,32,110,111,116,32,114,101,102,114,101,115,104,32,116,104,101,32,83,112,111,116,105,102,121,32,108,111,103,105,110,32,40) .. tostring(if _lb then _ld else _lc)
		.. string.char(41,46,32,73,102,32,116,104,105,115,32,107,101,101,112,115,32,104,97,112,112,101,110,105,110,103,44,32,108,111,103,32,105,110,32,97,103,97,105,110,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,116,97,98,46)
	return false, _ej.refreshError
end


function _ej.connect(_le)
	_le = _bh(_le or "")
	local _lf = _le:match(string.char(91,63,38,93,101,114,114,111,114,61,40,91,94,38,35,37,115,93,43,41))
	if _lf then
		return false, string.char(83,112,111,116,105,102,121,32,115,97,105,100,58,32) .. _lf .. string.char(46,32,84,114,121,32,116,104,101,32,108,111,103,105,110,32,108,105,110,107,32,97,103,97,105,110,32,97,110,100,32,112,114,101,115,115,32,65,103,114,101,101,46)
	end
	local _lg = _le:match(string.char(91,63,38,93,99,111,100,101,61,40,91,94,38,35,37,115,93,43,41)) or (_le:match(string.char(94,91,37,119,37,45,95,93,43,36)) and _le)
	if not _lg or #_lg < 20 then
		return false, string.char(80,97,115,116,101,32,116,104,101,32,119,104,111,108,101,32,97,100,100,114,101,115,115,32,102,114,111,109,32,121,111,117,114,32,98,114,111,119,115,101,114,46,32,73,116,32,99,111,110,116,97,105,110,115,32,63,99,111,100,101,61,226,128,166)
	end
	local _lh, _li = _ej.tokenRequest(string.char(103,114,97,110,116,95,116,121,112,101,61,97,117,116,104,111,114,105,122,97,116,105,111,110,95,99,111,100,101,38,99,111,100,101,61) .. _gF(_lg)
		.. string.char(38,114,101,100,105,114,101,99,116,95,117,114,105,61) .. _gF(_ej.REDIRECT))
	if not _lh then
		return false, string.char(67,111,117,108,100,32,110,111,116,32,99,111,110,110,101,99,116,58,32) .. tostring(_li) .. string.char(46,32,67,111,100,101,115,32,111,110,108,121,32,119,111,114,107,32,111,110,99,101,44,32,115,111,32,103,101,116,32,97,32,102,114,101,115,104,32,111,110,101,32,119,105,116,104,32,116,104,101,32,108,111,103,105,110,32,108,105,110,107,46)
	end
	return true
end

function _ej.disconnect()
	_ej.creds.refreshToken = ""
	_ej.accessToken = nil
	_ej.tokenExpires = 0
	_ej.saveCreds()
	_ex(string.char(115,112,111,116,105,102,121,77,111,100,101), false)
	_ej.setStatus((string.char(68,105,115,99,111,110,110,101,99,116,101,100,46,32,89,111,117,114,32,67,108,105,101,110,116,32,73,68,32,97,110,100,32,115,101,99,114,101,116,32,97,114,101,32,107,101,112,116,59,32,108,111,103,32,105,110,32,97,103,97,105,110,32,116)..string.char(111,32,114,101,99,111,110,110,101,99,116,46)), nil)
end

function _ej.api(_lj, _lk, _ll)
	local _lm, _ln = _ej.ensureToken()
	if not _lm then
		return nil, _ln
	end
	local function _lo()
		
		local _lp = { [string.char(65,117,116,104,111,114,105,122,97,116,105,111,110)] = string.char(66,101,97,114,101,114,32) .. tostring(_ej.accessToken or "") }
		
		if _ll and _ll ~= "" then
			_lp[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] = string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110)
		end
		return _ej.http(_lj, string.char(104,116,116,112,115,58,47,47,97,112,105,46,115,112,111,116,105,102,121,46,99,111,109,47,118,49) .. _lk, _lp, _ll)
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
		return _ej.LYRICS_DIR .. string.char(47) .. _kF(_lt.trackId) .. string.char(46,108,114,99)
	end
	
	return string.char(76,121,114,105,99,115,51,68,95,115,112,111,116,105,102,121,95) .. _kF(_lt.trackId) .. string.char(46,108,114,99)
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
			if _lz and type(_lA) == string.char(115,116,114,105,110,103) and _lA ~= "" then
				_lx = _lA
			end
		end
		if _lx then
			_lw.lyricsText = _lx
			_lw.parsed = _dV.parse(_lx)
			_ed.prewarm(_lw)
			_dW.forceJump = true
		elseif _dO.autoLyrics then
			
			_ej.setStatus(string.char(83,101,97,114,99,104,105,110,103,32,108,121,114,105,99,115,32,102,111,114,32) .. _lw.title .. string.char(226,128,166), _cJ.sub)
			local _lB, _lC = pcall(_ei.findLine, _lw.title, _lw.mainArtist, _lw.durationS, _lw.album)
			if _lB and _lC then
				_ej.saveLyrics(_lw, _lC)
				_lx = _lC
			end
		end
		_lw.lyricsTried = true
		if _ej.song == _lw then
			_ej.songStatus(_lw)
			_ep(string.char(115,111,110,103), _lw)
		end
		
		
		if _lx and _dO.autoLyrics and _dO.wordSyncLyrics and not _lx:find(string.char(35,32,76,121,114,105,99,115,51,68,58), 1, true) and not _lw.wordTried then
			_lw.wordTried = true
			local _lD, _lE = pcall(_ej.upgradeWords, _lw, _lx)
			if _lD and _lE and _ej.song == _lw then
				_ej.songStatus(_lw)
				_ep(string.char(115,111,110,103), _lw)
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
	local _lK = _lJ:find(string.char(60,37,115,42,37,100,43,58,37,100)) ~= nil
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
		
		_ej.saveLyrics(_lI, (string.char(35,32,76,121,114,105,99,115,51,68,58,32,119,111,114,100,32,116,105,109,105,110,103,32,100,105,100,110,39,116,32,109,97,116,99,104,32,116,104,105,115,32,114,101,108,101,97,115,101,44,32,117,115,105,110,103,32,108,105,110,101,32,116,105)..string.char(109,105,110,103,10)) .. _lL)
		return true
	end
	
	_lF(_lI, (_lK and string.char(35,32,76,121,114,105,99,115,51,68,58,32,119,111,114,100,32,116,105,109,105,110,103,32,40,99,111,117,108,100,32,110,111,116,32,98,101,32,99,104,101,99,107,101,100,41,10) or string.char(35,32,76,121,114,105,99,115,51,68,58,32,110,111,32,119,111,114,100,32,116,105,109,105,110,103,32,102,111,117,110,100,10)) .. _lJ)
	return false
end


function _ej.prefetchNext()
	local _lR, _lS = _ej.api(string.char(71,69,84), string.char(47,109,101,47,112,108,97,121,101,114,47,113,117,101,117,101))
	if _lR ~= 200 or type(_lS) ~= string.char(115,116,114,105,110,103) then
		return
	end
	local _lT, _lU = pcall(_j.JSONDecode, _j, _lS)
	local _lV = _lT and type(_lU) == string.char(116,97,98,108,101) and type(_lU.queue) == string.char(116,97,98,108,101) and _lU.queue[1]
	_ej.queue = _lT and type(_lU) == string.char(116,97,98,108,101) and type(_lU.queue) == string.char(116,97,98,108,101) and _lU.queue or {}
	_ep(string.char(115,112,111,116,105,102,121,81,117,101,117,101))
	if type(_lV) == string.char(116,97,98,108,101) and _lV.type ~= string.char(101,112,105,115,111,100,101) then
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
		local _lY, _lZ = _ej.http(string.char(71,69,84), _lX.artUrl)
		if _lY == 200 and type(_lZ) == string.char(115,116,114,105,110,103) and #_lZ > 100 then
			_kB(_ej.CACHE_DIR)
			local _ma = _ej.CACHE_DIR .. string.char(47) .. _kF(_lX.trackId) .. string.char(46,106,112,103)
			if pcall(_O.write, _ma, _lZ) then
				_lX.cover = _ma
				if _ej.song == _lX then
					_ep(string.char(115,111,110,103), _lX)
				end
			end
		end
	end)
end

function _ej.songFor(_mb)
	local _mc = tostring(_mb.id or _mb.uri or _mb.name or string.char(117,110,107,110,111,119,110))
	local _md = _ej.songs[_mc]
	if _md then
		return _md
	end
	_ej.uidCounter += 1
	local _me, _mf = {}, {}
	if type(_mb.artists) == string.char(116,97,98,108,101) then
		for _mg, _mh in _mb.artists do
			if type(_mh) == string.char(116,97,98,108,101) and type(_mh.name) == string.char(115,116,114,105,110,103) then
				table.insert(_me, _mh.name)
				if type(_mh.id) == string.char(115,116,114,105,110,103) then
					table.insert(_mf, _mh.id)
				end
			end
		end
	end
	_md = {
		uid = -_ej.uidCounter, spotify = true, trackId = _mc,
		title = tostring(_mb.name or string.char(85,110,107,110,111,119,110)), artist = table.concat(_me, string.char(44,32)), mainArtist = _me[1] or "",
		assetId = 0, art = 0, group = string.char(83,112,111,116,105,102,121), durationS = (tonumber(_mb.duration_ms) or 0) / 1000,
		lyricsText = "", parsed = _dV.parse(""),
		album = type(_mb.album) == string.char(116,97,98,108,101) and type(_mb.album.name) == string.char(115,116,114,105,110,103) and _mb.album.name or "",
		artistIds = _mf,
	}
	local _mi = type(_mb.album) == string.char(116,97,98,108,101) and _mb.album.images
	if type(_mi) == string.char(116,97,98,108,101) and #_mi > 0 then
		local _mj = _mi[math.min(2, #_mi)]
		_md.artUrl = type(_mj) == string.char(116,97,98,108,101) and _mj.url or nil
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
			local _mo, _mp = _ej.api(string.char(71,69,84), string.char(47,97,114,116,105,115,116,115,63,105,100,115,61) .. table.concat(_ml, string.char(44)))
			local _mq, _mr = pcall(_j.JSONDecode, _j, _mo == 200 and _mp or "")
			if _mq and type(_mr) == string.char(116,97,98,108,101) and type(_mr.artists) == string.char(116,97,98,108,101) then
				for _ms, _mt in _mr.artists do
					if type(_mt) == string.char(116,97,98,108,101) and type(_mt.id) == string.char(115,116,114,105,110,103) then
						_ej.genreCache[_mt.id] = type(_mt.genres) == string.char(116,97,98,108,101) and _mt.genres or {}
					end
				end
			end
		end
		local _mu = {}
		for _mv, _mw in _mk.artistIds do
			for _mx, _my in _ej.genreCache[_mw] or {} do
				if type(_my) == string.char(115,116,114,105,110,103) and not table.find(_mu, _my) then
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
				
				local _mE = _ej.api(string.char(80,85,84), string.char(47,109,101,47,112,108,97,121,101,114,47,118,111,108,117,109,101,63,118,111,108,117,109,101,95,112,101,114,99,101,110,116,61) .. _mD, "")
				if _mE == 403 or _mE == 404 then
					_ej.setStatus((string.char(84,104,105,115,32,83,112,111,116,105,102,121,32,100,101,118,105,99,101,32,100,111,101,115,110,39,116,32,97,108,108,111,119,32,105,116,115,32,118,111,108,117,109,101,32,116,111,32,98,101,32,99,104,97,110,103,101,100,32,102,114,111,109,32)..string.char(104,101,114,101,46)), _cJ.warn)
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
		_ep(string.char(112,108,97,121,115,116,97,116,101))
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
		if _na and _nc and _dO.spotifyClock == string.char(80,114,101,99,105,115,101) then
			_ej.clockSample(_nd, _mZ, _nb, _nc)
		end
		_dW.forceJump = true
		_ej.loadLyrics(_nd)
		_ej.loadArt(_nd)
		_ej.loadGenres(_nd)
		_ep(string.char(115,111,110,103), _nd)
	elseif os.clock() >= _ej.holdUntil then
		
		
		local _ne = _mZ - _ej.time()
		_mI(_ej.stats.err, _ne)
		if _na ~= _ej.isPlaying or not _na or math.abs(_ne) > 1.5 then
			
			_ej.progress, _ej.progressAt = _mZ, _nb
			_ej.clockWin = nil
			if _na and _nc and _dO.spotifyClock == string.char(80,114,101,99,105,115,101) then
				_ej.clockSample(_ej.song, _mZ, _nb, _nc)
			end
		elseif _dO.spotifyClock == string.char(80,114,101,99,105,115,101) and _nc then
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
	local _ni, _nj, _nk = _ej.api(string.char(71,69,84), string.char(47,109,101,47,112,108,97,121,101,114,47,99,117,114,114,101,110,116,108,121,45,112,108,97,121,105,110,103))
	local _nl = os.clock()
	if _ni == nil then
		_ej.setStatus(tostring(_nj or string.char(83,112,111,116,105,102,121,32,105,115,32,110,111,116,32,114,101,97,99,104,97,98,108,101,46)), _cJ.danger)
		return 10
	end
	if _ni == 429 then
		local _nm = tonumber(_kw(_nk, string.char(114,101,116,114,121,45,97,102,116,101,114))) or 15
		_ej.setStatus((string.char(83,112,111,116,105,102,121,32,97,115,107,101,100,32,117,115,32,116,111,32,115,108,111,119,32,100,111,119,110,46,32,84,114,121,105,110,103,32,97,103,97,105,110,32,105,110,32,37,100,115,46)):format(_nm), _cJ.warn)
		return math.max(5, _nm)
	end
	if _ni == 401 or _ni == 403 then
		_ej.setStatus(string.char(83,112,111,116,105,102,121,32,114,101,102,117,115,101,100,32,97,99,99,101,115,115,32,40) .. _ni .. (string.char(41,46,32,89,111,117,32,110,101,101,100,32,80,114,101,109,105,117,109,44,32,97,110,100,32,121,111,117,114,32,97,99,99,111,117,110,116,32,109,97,121,32,110,101,101,100,32,97,100,100,105,110,103,32,117,110,100,101,114,32,85,115,101,114)..string.char(32,77,97,110,97,103,101,109,101,110,116,32,105,110,32,116,104,101,32,100,101,118,101,108,111,112,101,114,32,100,97,115,104,98,111,97,114,100,46,32,84,104,101,110,32,114,101,99,111,110,110,101,99,116,46)), _cJ.danger)
		return 20
	end
	if _ni == 204 or (_ni == 200 and (_nj == nil or _nj == "")) then
		_ej.apply(nil)
		_ej.setStatus(string.char(67,111,110,110,101,99,116,101,100,46,32,78,111,116,104,105,110,103,32,105,115,32,112,108,97,121,105,110,103,32,105,110,32,83,112,111,116,105,102,121,32,114,105,103,104,116,32,110,111,119,46), _cJ.sub)
		return 6
	end
	if _ni ~= 200 then
		_ej.setStatus(string.char(83,112,111,116,105,102,121,32,101,114,114,111,114,32) .. _ni .. string.char(46,32,82,101,116,114,121,105,110,103,226,128,166), _cJ.warn)
		return 10
	end
	local _nn, _no = pcall(_j.JSONDecode, _j, _nj)
	if not _nn or type(_no) ~= string.char(116,97,98,108,101) then
		return 6
	end
	if type(_no.item) ~= string.char(116,97,98,108,101) then
		_ej.apply(nil)
		_ej.setStatus((string.char(67,111,110,110,101,99,116,101,100,46,32,83,112,111,116,105,102,121,32,105,115,32,112,108,97,121,105,110,103,32,115,111,109,101,116,104,105,110,103,32,119,105,116,104,111,117,116,32,116,114,97,99,107,32,105,110,102,111,32,40,97,110,32,97)..string.char(100,32,111,114,32,97,32,112,111,100,99,97,115,116,41,46)), _cJ.sub)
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
	if _no.is_playing and _dO.spotifyClock == string.char(80,114,101,99,105,115,101) and _nt and _nt.n < 8 then
		return 0.5
	end
	return _no.is_playing and 1 or 3
end

function _ej.control(_nu, _nv)
	if not _ej.active then
		return
	end
	if _nu == string.char(112,108,97,121) or _nu == string.char(112,97,117,115,101) then
		_ej.progress, _ej.progressAt = _ej.time(), os.clock()
		_ej.isPlaying = _nu == string.char(112,108,97,121)
		_ej.clockWin = nil
		_ej.syncPlayer()
	elseif _nu == string.char(115,101,101,107) then
		_ej.progress, _ej.progressAt = _nv, os.clock()
		_ej.clockWin = nil
		_dW.forceJump = true
	end
	_ej.holdUntil = os.clock() + 2
	local _nw
	if _nu == string.char(115,101,101,107) then
		_ej.seekToken += 1
		_nw = _ej.seekToken
	end
	task.spawn(function()
		local _nx, _ny = string.char(80,85,84), nil
		if _nu == string.char(112,108,97,121) then
			_ny = string.char(47,109,101,47,112,108,97,121,101,114,47,112,108,97,121)
		elseif _nu == string.char(112,97,117,115,101) then
			_ny = string.char(47,109,101,47,112,108,97,121,101,114,47,112,97,117,115,101)
		elseif _nu == string.char(110,101,120,116) then
			_nx, _ny = string.char(80,79,83,84), string.char(47,109,101,47,112,108,97,121,101,114,47,110,101,120,116)
		elseif _nu == string.char(112,114,101,118,105,111,117,115) then
			_nx, _ny = string.char(80,79,83,84), string.char(47,109,101,47,112,108,97,121,101,114,47,112,114,101,118,105,111,117,115)
		elseif _nu == string.char(115,101,101,107) then
			
			
			task.wait(0.3)
			if _nw ~= _ej.seekToken or not _ej.active then
				return
			end
			_ny = string.char(47,109,101,47,112,108,97,121,101,114,47,115,101,101,107,63,112,111,115,105,116,105,111,110,95,109,115,61) .. math.floor(math.max(0, _nv) * 1000)
		end
		if not _ny then
			return
		end
		_ej.holdUntil = os.clock() + 2
		local _nz, _nA = _ej.api(_nx, _ny, "")
		if _nz == nil then
			_ej.setStatus(tostring(_nA or string.char(83,112,111,116,105,102,121,32,105,115,32,110,111,116,32,114,101,97,99,104,97,98,108,101,46)), _cJ.danger)
		elseif _nz == 404 then
			_ej.setStatus((string.char(78,111,32,97,99,116,105,118,101,32,83,112,111,116,105,102,121,32,100,101,118,105,99,101,46,32,83,116,97,114,116,32,112,108,97,121,105,110,103,32,115,111,109,101,116,104,105,110,103,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121)..string.char(32,97,112,112,32,102,105,114,115,116,46)), _cJ.warn)
		elseif _nz == 403 then
			_ej.setStatus(string.char(83,112,111,116,105,102,121,32,100,105,100,110,39,116,32,97,108,108,111,119,32,116,104,97,116,32,99,111,110,116,114,111,108,46,32,73,116,32,110,101,101,100,115,32,80,114,101,109,105,117,109,46), _cJ.warn)
		end
		if _nz ~= 200 and _nz ~= 202 and _nz ~= 204 then
			
			_ej.holdUntil = 0
		end
		_ej.nextPoll = os.clock() + 0.7
	end)
end

local function _nB(_nC)
	local _nD = {}
	for _nE, _nF in (type(_nC.artists) == string.char(116,97,98,108,101) and _nC.artists or {}) do
		if type(_nF) == string.char(116,97,98,108,101) and type(_nF.name) == string.char(115,116,114,105,110,103) then
			table.insert(_nD, _nF.name)
		end
	end
	local _nG = type(_nC.album) == string.char(116,97,98,108,101) and type(_nC.album.images) == string.char(116,97,98,108,101) and _nC.album.images
	return {
		uri = _nC.uri, id = _nC.id, title = tostring(_nC.name or string.char(63)), artist = table.concat(_nD, string.char(44,32)),
		durationS = (tonumber(_nC.duration_ms) or 0) / 1000,
		artUrl = _nG and (_nG[#_nG] or _nG[1]) and (_nG[#_nG] or _nG[1]).url or nil,
	}
end
_ej.trackInfo = _nB

local function _nH(_nI)
	if _nI == nil then
		return string.char(83,112,111,116,105,102,121,32,105,115,32,110,111,116,32,114,101,97,99,104,97,98,108,101,46)
	elseif _nI == 404 then
		return (string.char(78,111,32,97,99,116,105,118,101,32,83,112,111,116,105,102,121,32,100,101,118,105,99,101,46,32,83,116,97,114,116,32,112,108,97,121,105,110,103,32,115,111,109,101,116,104,105,110,103,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121)..string.char(32,97,112,112,32,102,105,114,115,116,46))
	elseif _nI == 403 then
		return (string.char(83,112,111,116,105,102,121,32,114,101,102,117,115,101,100,46,32,78,101,101,100,115,32,80,114,101,109,105,117,109,32,40,97,110,100,32,102,111,114,32,76,105,107,101,58,32,108,111,103,32,105,110,32,97,103,97,105,110,32,119,105,116,104,32)..string.char(67,111,112,121,32,108,111,103,105,110,32,108,105,110,107,41,46))
	elseif _nI == 401 then
		return string.char(83,112,111,116,105,102,121,32,108,111,103,105,110,32,101,120,112,105,114,101,100,46,32,76,111,103,32,105,110,32,97,103,97,105,110,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,116,97,98,46)
	end
	return string.char(83,112,111,116,105,102,121,32,97,110,115,119,101,114,101,100,32) .. tostring(_nI) .. string.char(46)
end


function _ej.search(_nJ)
	_nJ = _bh(_nJ or "")
	if _nJ == "" then
		return {}
	end
	local _nK, _nL = _ej.api(string.char(71,69,84), string.char(47,115,101,97,114,99,104,63,116,121,112,101,61,116,114,97,99,107,38,108,105,109,105,116,61,56,38,113,61) .. _gF(_nJ))
	if _nK ~= 200 then
		return nil, _nH(_nK)
	end
	local _nM, _nN = pcall(_j.JSONDecode, _j, _nL)
	local _nO = _nM and type(_nN) == string.char(116,97,98,108,101) and type(_nN.tracks) == string.char(116,97,98,108,101) and _nN.tracks.items
	local _nP = {}
	for _nQ, _nR in (type(_nO) == string.char(116,97,98,108,101) and _nO or {}) do
		if type(_nR) == string.char(116,97,98,108,101) and _nR.uri then
			table.insert(_nP, _nB(_nR))
		end
	end
	return _nP
end

function _ej.playUri(_nS)
	local _nT = _ej.api(string.char(80,85,84), string.char(47,109,101,47,112,108,97,121,101,114,47,112,108,97,121), _j:JSONEncode({ uris = { _nS } }))
	_ej.nextPoll = os.clock() + 0.8
	if _nT == 200 or _nT == 202 or _nT == 204 then
		return true
	end
	return false, _nH(_nT)
end

function _ej.queueUri(_nU)
	local _nV = _ej.api(string.char(80,79,83,84), string.char(47,109,101,47,112,108,97,121,101,114,47,113,117,101,117,101,63,117,114,105,61) .. _gF(_nU), "")
	if _nV == 200 or _nV == 202 or _nV == 204 then
		task.delay(0.6, function()
			pcall(_ej.prefetchNext)
		end)
		return true
	end
	return false, _nH(_nV)
end


function _ej.isLiked(_nW)
	local _nX, _nY = _ej.api(string.char(71,69,84), string.char(47,109,101,47,116,114,97,99,107,115,47,99,111,110,116,97,105,110,115,63,105,100,115,61) .. _gF(_nW))
	if _nX ~= 200 then
		return nil, _nH(_nX)
	end
	local _nZ, _oa = pcall(_j.JSONDecode, _j, _nY)
	return _nZ and type(_oa) == string.char(116,97,98,108,101) and _oa[1] == true
end

function _ej.setLiked(_ob, _oc)
	local _od = _ej.api(_oc and string.char(80,85,84) or string.char(68,69,76,69,84,69), string.char(47,109,101,47,116,114,97,99,107,115,63,105,100,115,61) .. _gF(_ob), "")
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
		_ej.setStatus(string.char(67,111,110,110,101,99,116,105,110,103,32,116,111,32,83,112,111,116,105,102,121,226,128,166), _cJ.sub)
		_ep(string.char(115,111,110,103), _ej.song)
		_ep(string.char(112,108,97,121,115,116,97,116,101))
	else
		_dT.playing, _dT.started = false, false
		local _of = _dR.currentUid and _dR.byUid[_dR.currentUid]
		if _of and not _ej.suppressReload then
			_dT.load(_of, false)
		else
			_ep(string.char(115,111,110,103), _of)
			_ep(string.char(112,108,97,121,115,116,97,116,101))
		end
		_ej.setStatus(_ej.connected() and string.char(67,111,110,110,101,99,116,101,100,46,32,83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101,32,105,115,32,111,102,102,46) or _ej.status, nil)
	end
end

_ej.loadCreds()
if _ej.connected() then
	_ej.status = string.char(67,111,110,110,101,99,116,101,100,46,32,84,117,114,110,32,111,110,32,83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101,32,116,111,32,117,115,101,32,105,116,46)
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
		_ex(string.char(115,112,111,116,105,102,121,77,111,100,101), false)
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
			_eu(string.char(67,111,117,108,100,32,110,111,116,32,111,112,101,110,32) .. _op.key .. string.char(46,32,73,115,32,116,104,101,32,102,105,108,101,32,115,116,105,108,108,32,116,104,101,114,101,63), _cJ.danger)
			_ep(string.char(115,111,110,103), _op)
			_ep(string.char(112,108,97,121,115,116,97,116,101))
			return
		end
	elseif _op.assetId > 0 then
		_ot = string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _op.assetId
	end
	if not _ot then
		_dT.preview = true
		_dT.loaded = true
		_eB.SoundId = ""
		_eu((string.char(76,121,114,105,99,115,32,112,114,101,118,105,101,119,58,32,110,111,32,97,117,100,105,111,32,40,73,68,32,48,41,46,32,65,32,115,105,108,101,110,116,32,99,108,111,99,107,32,100,114,105,118,101,115,32,116,104,101,32,108,121,114,105,99)..string.char(115,46)), _cJ.warn)
	else
		_dT.preview = false
		_dT.loaded = false
		_eB.SoundId = _ot
		_eB.TimePosition = 0
		_eu(_op.path and string.char(76,111,97,100,105,110,103,32,102,105,108,101,226,128,166) or string.char(76,111,97,100,105,110,103,32,97,117,100,105,111,226,128,166), _cJ.sub)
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
				_eu((_op.path and string.char(80,108,97,121,105,110,103,32,102,114,111,109,32,121,111,117,114,32,102,111,108,100,101,114,32,194,183,32) or string.char(65,117,100,105,111,32,108,111,97,100,101,100,32,194,183,32)) .. _bm(_eB.TimeLength), _cJ.good)
				if #_op.parsed.lines == 0 and _dO.autoLyrics and not _op.lyricsTried and _ei.available then
					_eu(string.char(83,101,97,114,99,104,105,110,103,32,108,121,114,105,99,115,32,102,111,114,32) .. _op.title .. string.char(226,128,166), _cJ.sub)
					local _ov = _ei.fetch(_op, _eB.TimeLength)
					if _or == _dT.token then
						if _ov then
							_eu(string.char(76,121,114,105,99,115,32,102,111,117,110,100,32,111,110,108,105,110,101,32,97,110,100,32,115,97,118,101,100,32,110,101,120,116,32,116,111,32,116,104,101,32,115,111,110,103,46), _cJ.good)
						else
							_eu((string.char(78,111,32,108,121,114,105,99,115,32,102,111,117,110,100,32,111,110,108,105,110,101,46,32,65,100,100,32,116,104,101,109,32,105,110,32,116,104,101,32,69,100,105,116,111,114,32,116,97,98,32,40,111,114,32,97,32,46,108,114,99,32,102,105)..string.char(108,101,41,46)), _cJ.warn)
						end
					end
				end
			elseif _op.path then
				_eu(string.char(84,104,105,115,32,102,105,108,101,32,100,105,100,32,110,111,116,32,108,111,97,100,46,32,84,114,121,32,99,111,110,118,101,114,116,105,110,103,32,105,116,32,116,111,32,46,109,112,51,32,111,114,32,46,111,103,103,46), _cJ.danger)
			else
				_eu((string.char(65,117,100,105,111,32,102,97,105,108,101,100,32,116,111,32,108,111,97,100,46,32,73,116,32,109,97,121,32,98,101,32,112,114,105,118,97,116,101,32,111,114,32,110,111,116,32,97,108,108,111,119,101,100,32,105,110,32,116,104,105,115,32,101)..string.char(120,112,101,114,105,101,110,99,101,46)), _cJ.danger)
			end
			_ep(string.char(112,108,97,121,115,116,97,116,101))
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
	_ep(string.char(115,111,110,103), _op)
	_ep(string.char(112,108,97,121,115,116,97,116,101))
	if _oq then
		_dT.play()
	end
end

function _dT.play()
	if _ej.active then
		_ej.control(string.char(112,108,97,121))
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
	_ep(string.char(112,108,97,121,115,116,97,116,101))
end

function _dT.pause()
	if _ej.active then
		_ej.control(string.char(112,97,117,115,101))
		return
	end
	if not _dT.playing then
		return
	end
	if not _dT.preview then
		_eB:Pause()
	end
	_dT.playing = false
	_ep(string.char(112,108,97,121,115,116,97,116,101))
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
		_ej.control(string.char(112,97,117,115,101))
		return
	end
	_eB:Stop()
	_eB.TimePosition = 0
	_dT.previewTime = 0
	_dT.playing, _dT.started = false, false
	_ep(string.char(112,108,97,121,115,116,97,116,101))
end

function _dT.seek(_oC)
	local _oD = _dT.duration()
	if _ej.active then
		if _oD > 0 then
			_ej.control(string.char(115,101,101,107), math.clamp(_oC, 0, math.max(0, _oD - 0.5)))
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
	if _dO.repeatMode == string.char(79,110,101) then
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
		title = type(_oP.title) == string.char(115,116,114,105,110,103) and _bh(_oP.title) or "",
		artist = type(_oP.artist) == string.char(115,116,114,105,110,103) and _bh(_oP.artist) or "",
		art = math.max(0, math.floor(tonumber(_oP.art) or 0)),
		lyricsText = type(_oP.lyricsText) == string.char(115,116,114,105,110,103) and _oP.lyricsText or "",
		path = _oP.path,
		key = _oP.key or (_oP.path and _eT(_oP.path)) or nil,
		group = _oP.group or string.char(82,111,98,108,111,120,32,97,117,100,105,111),
		cover = _oP.cover,
	}
	_dR.nextUid += 1
	_oQ.parsed = _dV.parse(_oQ.lyricsText)
	if _oQ.path then
		_dR.byPath[_oQ.key] = _oQ
		if _oQ.title == "" then
			_oQ.title = _oQ.key:match(string.char(40,91,94,47,93,43,41,37,46,37,119,43,36)) or _oQ.key
		end
	end
	if _oQ.title == "" then
		_oQ.autoTitle = true
		_oQ.title = _oQ.parsed.meta.title or (_oQ.assetId > 0 and (string.char(65,117,100,105,111,32) .. _oQ.assetId) or string.char(85,110,116,105,116,108,101,100,32,112,114,101,118,105,101,119))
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
	_ep(string.char(112,108,97,121,108,105,115,116))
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
			_eu(string.char(73,100,108,101))
			_ep(string.char(115,111,110,103), nil)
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
	_ep(string.char(112,108,97,121,108,105,115,116))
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
		if _oX and _dO.repeatMode == string.char(79,102,102) then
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
		_ej.control(string.char(110,101,120,116))
		return
	end
	_dU.step(1, false)
end

function _dU.prev()
	if _ej.active then
		_ej.control(string.char(112,114,101,118,105,111,117,115))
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
			_ep(string.char(115,111,110,103), _pi)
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
		_ep(string.char(115,111,110,103), _pi)
	end
	_ep(string.char(112,108,97,121,108,105,115,116))
	_eb.schedule()
	return _pi.parsed
end




do
local function _pk(_pl)
	_pl = _bh(_pl)
	local _pm, _pn, _po = _pl:match(string.char(94,40,37,100,43,41,58,40,37,100,43,41,58,40,37,100,43,37,46,63,37,100,42,41,36))
	if not _pm then
		_pn, _po = _pl:match(string.char(94,40,37,100,43,41,58,40,37,100,43,37,46,63,37,100,42,41,36))
	end
	if not _pn then
		return nil, (string.char(105,110,118,97,108,105,100,32,116,105,109,101,115,116,97,109,112,32,34,37,115,34,32,40,117,115,101,32,109,109,58,115,115,46,120,120,41)):format(_pl)
	end
	local _pp, _pq = tonumber(_po), tonumber(_pn)
	if not _pp or not _pq then
		return nil, (string.char(105,110,118,97,108,105,100,32,116,105,109,101,115,116,97,109,112,32,34,37,115,34)):format(_pl)
	end
	if _pp >= 60 then
		return nil, (string.char(115,101,99,111,110,100,115,32,109,117,115,116,32,98,101,32,98,101,108,111,119,32,54,48,32,105,110,32,34,37,115,34)):format(_pl)
	end
	if _pm and _pq >= 60 then
		return nil, (string.char(109,105,110,117,116,101,115,32,109,117,115,116,32,98,101,32,98,101,108,111,119,32,54,48,32,105,110,32,34,37,115,34)):format(_pl)
	end
	return (tonumber(_pm) or 0) * 3600 + _pq * 60 + _pp
end


_dV.DUET_COLORS = { _bF(120, 200, 255), _bF(255, 130, 200), _bF(255, 214, 110), _bF(140, 255, 170) }
function _dV.parse(_pr)
	local _ps = { lines = {}, errors = {}, meta = {} }
	local _pt = {}
	local _pu = 0
	local _pv = 0
	_pr = (_pr or ""):gsub(string.char(13,10), string.char(10)):gsub(string.char(13), string.char(10))
	_pr = _bJ.restore(_pr)

	for _pw in (_pr .. string.char(10)):gmatch(string.char(40,91,94,10,93,42,41,10)) do
		_pv += 1
		local _px = _bh(_pw)
		if _px == "" or _px:sub(1, 1) == string.char(35) or _px:sub(1, 2) == string.char(47,47) then
			continue
		end

		local _py, _pz = _px:match(string.char(94,37,91,40,37,97,43,41,37,115,42,58,40,46,42,41,37,93,36))
		if _py then
			_py = _py:lower()
			_pz = _bh(_pz)
			if _py == string.char(116,105) then
				_ps.meta.title = _pz
			elseif _py == string.char(97,114) then
				_ps.meta.artist = _pz
			elseif _py == string.char(97,108) then
				_ps.meta.album = _pz
			elseif _py == string.char(111,102,102,115,101,116) then
				local _pA = tonumber(_pz)
				if _pA then
					_pu = _pA / 1000
				else
					table.insert(_ps.errors, (string.char(76,105,110,101,32,37,100,58,32,91,111,102,102,115,101,116,58,93,32,110,101,101,100,115,32,97,32,110,117,109,98,101,114,32,111,102,32,109,105,108,108,105,115,101,99,111,110,100,115)):format(_pv))
				end
			end
			continue
		end

		local _pB, _pC, _pD = {}, _px, nil
		while true do
			local _pE, _pF = _pC:match(string.char(94,37,91,40,91,94,37,93,93,42,41,37,93,37,115,42,40,46,42,41,36))
			if not _pE then
				break
			end
			local _pG, _pH = _pE:match(string.char(94,40,91,94,37,45,93,43,41,37,45,40,46,43,41,36))
			local _pI, _pJ, _pK
			if _pG then
				_pI, _pK = _pk(_pG)
				if _pI then
					_pJ, _pK = _pk(_pH)
				end
				if _pI and _pJ and _pJ <= _pI then
					_pK = string.char(101,110,100,32,116,105,109,101,32,109,117,115,116,32,98,101,32,97,102,116,101,114,32,115,116,97,114,116,32,116,105,109,101)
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
			table.insert(_ps.errors, (string.char(76,105,110,101,32,37,100,58,32,37,115)):format(_pv, _pD))
			continue
		end
		if #_pB == 0 then
			table.insert(_ps.errors, (string.char(76,105,110,101,32,37,100,58,32,109,105,115,115,105,110,103,32,91,109,109,58,115,115,46,120,120,93,32,116,105,109,101,115,116,97,109,112)):format(_pv))
			continue
		end

		local _pL
		local _pM, _pN = _pC:match(string.char(94,40,46,45,41,37,115,42,123,37,115,42,40,91,37,97,32,93,43,41,37,115,42,125,37,115,42,36))
		if _pM then
			local _pO = _dF[(_pN:lower():gsub(string.char(37,115), ""))]
			if _pO then
				_pL = _pO
			else
				table.insert(_ps.errors, (string.char(76,105,110,101,32,37,100,58,32,117,110,107,110,111,119,110,32,115,116,121,108,101,32,123,37,115,125,32,105,103,110,111,114,101,100)):format(_pv, _pN))
			end
			_pC = _pM
		end

		local _pP, _pQ = {}, false
		if _pC:find(string.char(60,37,115,42,37,100,43,58,37,100)) then
			_pQ = true
			local _pR = {}
			local _pS = _pC:match(string.char(94,40,91,94,60,93,42,41))
			if _pS and _bh(_pS) ~= "" then
				table.insert(_pR, { t = nil, words = _bB(_pS) })
			end
			for _pT, _pU in _pC:gmatch(string.char(60,40,91,94,62,93,42,41,62,40,91,94,60,93,42,41)) do
				local _pV, _pW = _pk(_pT)
				if not _pV then
					_pD = _pW
					break
				end
				table.insert(_pR, { t = _pV, words = _bB(_pU) })
			end
			if _pD then
				table.insert(_ps.errors, (string.char(76,105,110,101,32,37,100,58,32,119,111,114,100,32,115,116,97,109,112,32,37,115)):format(_pv, _pD))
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
		local _qg = table.concat(_qd, string.char(32))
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
			if _qJ[_qK].text:sub(-1) == string.char(58) then
				local _qL = {}
				for _qM = 1, _qK do
					table.insert(_qL, _qJ[_qM].text)
				end
				local _qN = table.concat(_qL, string.char(32)):sub(1, -2)
				if _qN:lower():match(string.char(94,118,37,100,36)) or (#_qN <= 24 and _qN:match(string.char(94,91,37,117,37,40,37,91,93))) then
					local _qO = _qN:lower():gsub(string.char(91,37,112,37,115,93), "")
					if _qO ~= string.char(97,108,108) and _qO ~= string.char(98,111,116,104) and not _qE[_qO] then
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
				_qR.text = table.concat(_qV, string.char(32))
			end
			_qR.singerColor = _qP
		end
	end
	local _qY = {}
	for _qZ, _ra in _ps.lines do
		_ra.key = _ra.text:lower():gsub(string.char(37,98,40,41), ""):gsub(string.char(91,37,112,37,115,93), "")
		_qY[_ra.key] = (_qY[_ra.key] or 0) + 1
	end
	for _rb, _rc in _ps.lines do
		_rc.chorus = _rc.key ~= "" and _qY[_rc.key] >= 2 and #_rc.words >= 3
		local _rd = _ps.lines[_rb - 1]
		_rc.chorusStart = _rc.chorus and not (_rd and _rd.chorus)
		
		local _re = 0
		for _rf, _rg in _rc.words do
			local _rh = select(2, _rg.text:gsub(string.char(37,40), ""))
			local _ri = select(2, _rg.text:gsub(string.char(37,41), ""))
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
		return string.char(115,112,58) .. tostring(_rp.trackId)
	end
	if type(_rp.key) == string.char(115,116,114,105,110,103) and _rp.key ~= "" then
		return string.char(102,58) .. _rp.key
	end
	if tonumber(_rp.assetId) and _rp.assetId > 0 then
		return string.char(105,100,58) .. _rp.assetId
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
	_ep(string.char(115,111,110,103,115,121,110,99))
end

function _dW.nudge(_ry)
	local _rz = _dT.song()
	local _rA = _dW.songKey(_rz)
	if not _rA then
		_ea.toast(string.char(80,105,99,107,32,97,32,115,111,110,103,32,102,105,114,115,116))
		return
	end
	local _rB = math.clamp(_bj(_dW.songOffset(_rz) + _ry, 0.01), -60, 60)
	_dO.songOffsets[_rA] = if math.abs(_rB) < 0.005 then nil else _rB
	_eb.schedule()
	_ep(string.char(115,111,110,103,115,121,110,99))
	_ea.toast((string.char(76,121,114,105,99,115,32,102,111,114,32,116,104,105,115,32,115,111,110,103,58,32,37,43,46,50,102,115,32,32,40,37,115,41)):format(_rB, _rB > 0 and string.char(115,111,111,110,101,114) or (_rB < 0 and string.char(108,97,116,101,114) or string.char(97,115,32,105,110,32,116,104,101,32,102,105,108,101))))
end


function _dW.setOffset(_rC, _rD)
	local _rE = _dW.songKey(_rC)
	if not _rE then
		return
	end
	_rD = math.clamp(_bj(_rD, 0.01), -60, 60)
	_dO.songOffsets[_rE] = if math.abs(_rD) < 0.005 then nil else _rD
	_eb.schedule()
	_ep(string.char(115,111,110,103,115,121,110,99))
end



function _dW.calibrateGlobal()
	local _rF = _dT.song()
	if not _dW.songKey(_rF) then
		_ea.toast(string.char(80,108,97,121,32,97,32,115,111,110,103,32,102,105,114,115,116))
		return
	end
	local _rG = _dW.songOffset(_rF)
	if math.abs(_rG) < 0.01 then
		_ea.toast(string.char(78,117,100,103,101,32,116,104,105,115,32,115,111,110,103,32,117,110,116,105,108,32,105,116,39,115,32,115,112,111,116,32,111,110,44,32,116,104,101,110,32,99,97,108,105,98,114,97,116,101))
		return
	end
	_dO.syncOffset = _bj(math.clamp(_dO.syncOffset + _rG, -30, 30), 0.01)
	local _rH = _dW.songKey(_rF)
	if _rH then
		_dO.songOffsets[_rH] = nil
	end
	_eb.schedule()
	_ep(string.char(115,111,110,103,115,121,110,99))
	_dW.resync()
	_ea.toast((string.char(83,112,111,116,105,102,121,32,100,101,108,97,121,32,99,97,108,105,98,114,97,116,101,100,32,45,32,97,108,108,32,115,111,110,103,115,32,115,104,105,102,116,101,100,32,37,43,46,50,102,115)):format(_dO.syncOffset))
end







_dW.taps = {}
function _dW.tap()
	local _rI = _dT.song()
	if not _rI or #_rI.parsed.lines == 0 or not _dT.playing then
		_ea.toast(string.char(80,108,97,121,32,97,32,115,111,110,103,32,119,105,116,104,32,108,121,114,105,99,115,44,32,116,104,101,110,32,116,97,112,32,39,32,119,104,101,110,32,97,32,108,105,110,101,32,115,116,97,114,116,115))
		return
	end
	local _rJ = _dW.songKey(_rI)
	if not _rJ then
		_ea.toast(string.char(80,105,99,107,32,97,32,115,111,110,103,32,102,105,114,115,116))
		return
	end
	local _rK = _dW.time
	local _rL
	for _rM, _rN in _rI.parsed.lines do
		local _rO = _rN.s - _rK
		if math.abs(_rO) <= 12 and (not _rL or math.abs(_rO - 0) < math.abs(_rL.s - _rK)) then
			_rL = _rN
		end
	end
	if not _rL then
		_ea.toast(string.char(78,111,32,108,121,114,105,99,32,108,105,110,101,32,110,101,97,114,32,104,101,114,101,46,32,84,97,112,32,114,105,103,104,116,32,97,115,32,97,32,108,105,110,101,32,115,116,97,114,116,115))
		return
	end
	local _rP = _dW.taps[_rJ] or {}
	_dW.taps[_rJ] = _rP
	
	for _rQ = #_rP, 1, -1 do
		if _rP[_rQ].l == _rL.s then
			table.remove(_rP, _rQ)
		end
	end
	table.insert(_rP, { p = _dT.time(), l = _rL.s })
	if #_rP > 16 then
		table.remove(_rP, 1)
	end
	_dW.solve(_rI)
end

function _dW.solve(_rR)
	local _rS = _dW.songKey(_rR)
	local _rT = _rS and _dW.taps[_rS]
	if not _rT or #_rT == 0 then
		return
	end
	local _rU = _dO.syncOffset
	local _rV = _dW.songRate(_rR)
	local _rW, _rX = math.huge, -math.huge
	for _rY, _rZ in _rT do
		_rW, _rX = math.min(_rW, _rZ.p), math.max(_rX, _rZ.p)
	end
	local _sa = false
	if #_rT >= 3 and _rX - _rW >= 20 then
		
		
		local _sb = _rT
		local _sc, _sd
		for _se = 1, 2 do
			local _sf, _sg, _sh, _si, _sj = 0, 0, 0, 0, 0
			for _sk, _sl in _sb do
				_sf += 1
				_sg += _sl.p
				_sh += _sl.l
				_si += _sl.p * _sl.p
				_sj += _sl.p * _sl.l
			end
			local _sm = _sf * _si - _sg * _sg
			if _sf < 3 or math.abs(_sm) < 1e-6 then
				break
			end
			_sc = (_sf * _sj - _sg * _sh) / _sm
			_sd = (_sh - _sc * _sg) / _sf
			if _se == 1 then
				local _sn = {}
				for _so, _sp in _sb do
					if math.abs(_sc * _sp.p + _sd - _sp.l) <= 0.6 then
						table.insert(_sn, _sp)
					end
				end
				_sb = _sn
			end
		end
		if _sc and _sd and _sc > 0.6 and _sc < 1.7 then
			if math.abs(_sc - 1) < 0.012 then
				
				_rV = 1
			else
				_rV = _sc
				_sa = true
			end
		end
	end
	
	local _sq = {}
	for _sr, _ss in _rT do
		table.insert(_sq, _ss.l - _rV * _ss.p - _rU)
	end
	table.sort(_sq)
	local _st = _sq[math.ceil(#_sq / 2)]
	if #_sq % 2 == 0 then
		_st = (_sq[#_sq / 2] + _sq[#_sq / 2 + 1]) / 2
	end
	_st = math.clamp(_bj(_st, 0.01), -15, 15)
	_dO.songOffsets[_rS] = if math.abs(_st) < 0.005 then nil else _st
	_dW.setRate(_rR, _rV)
	if _sa then
		_ea.toast(((string.char(84,97,112,32,37,100,58,32,115,112,101,101,100,32,37,46,51,102,120,44,32,115,104,105,102,116,32,37,43,46,50,102,115,46,32,75,101,101,112,32,116,97,112,112,105,110,103,32,108,105,110,101,115,32,116,111,32,102,105,110,101,45,116,117)..string.char(110,101,46))):format(#_rT, _rV, _st))
	else
		_ea.toast(((string.char(84,97,112,32,37,100,58,32,108,121,114,105,99,115,32,37,43,46,50,102,115,46,32,84,97,112,32,51,43,32,108,105,110,101,115,32,97,99,114,111,115,115,32,116,104,101,32,115,111,110,103,32,116,111,32,97,108,115,111,32,102,105,120,32)..string.char(116,104,101,32,115,112,101,101,100,46))):format(#_rT, _st))
	end
end

function _dW.reset()
	local _su = _dW.songKey(_dT.song())
	if _su then
		_dO.songOffsets[_su] = nil
		_dO.songRates[_su] = nil
		_dW.taps[_su] = nil
		_eb.schedule()
		_ep(string.char(115,111,110,103,115,121,110,99))
		_ea.toast(string.char(83,121,110,99,32,102,111,114,32,116,104,105,115,32,115,111,110,103,32,114,101,115,101,116))
	end
end



function _dW.resync()
	_dW.forceJump = true
	if _ej then
		_ej.clockWin = nil
		_ej.minRtt = nil
		_ej.nextPoll = 0 
	end
	if _ea and _ea.toast then _ea.toast(string.char(82,101,115,121,110,99,101,100,32,116,111,32,116,104,101,32,115,111,110,103)) end
end

function _dW.update(_sv)
	local _sw = _dT.song()
	
	local _sx = _sw and _dW.songKey(_sw) or nil
	if _sx ~= _dW.lastKey then
		_dW.lastKey = _sx
		_dW.forceJump = true
	end
	local _sy = _dW.songRate(_sw)
	local _sz = _dT.time() * _sy + _dO.syncOffset + _dW.songOffset(_sw)
	
	_dW.drift = _dT.playing and (_sz - _dW.time) or 0
	local _sA = _dW.time + (_dT.playing and _sv * _sy or 0)
	
	
	_dW.jumped = _dW.forceJump or math.abs(_sz - _sA) > (_dO.syncLock and 0.5 or 0.75)
	_dW.forceJump = false
	if _dW.jumped or not _dT.playing then
		_dW.time = _sz
	else
		
		
		
		
		local _sB = (_dO.syncLock and math.abs(_sz - _sA) > 0.3) and 12 or 4
		_dW.time = _sA + (_sz - _sA) * math.min(1, _sv * _sB)
	end
	_sz = _dW.time
	if _sw then
		_dW.index, _dW.lastPassed = _dW.find(_sw.parsed.lines, _sz)
	else
		_dW.index, _dW.lastPassed = nil, nil
	end
end






function _dY.vibe(_sC)
	if not _sC or not _sC.parsed then
		return string.char(80,111,112)
	end
	if _sC._vibe and _sC._vibeFor == _sC.parsed and _sC._vibeG == _dO.genreVibe then
		return _sC._vibe
	end
	
	if _dO.genreVibe and not _sC.genres then
		if _sC.spotify then
			_ej.loadGenres(_sC)
		else
			_ei.loadGenres(_sC)
		end
	end
	if _dO.genreVibe and _sC.genres and #_sC.genres > 0 then
		local _sD = table.concat(_sC.genres, string.char(32,124,32)):lower()
		local _sE
		for _sF, _sG in {
			{ string.char(82,97,112), { string.char(114,97,112), string.char(104,105,112,32,104,111,112), string.char(116,114,97,112), string.char(100,114,105,108,108), string.char(103,114,105,109,101), string.char(112,104,111,110,107) } },
			{ string.char(82,38,66), { string.char(114,38,98), string.char(115,111,117,108), string.char(110,101,111,32,115,111,117,108), string.char(102,117,110,107) } },
				{ string.char(82,111,99,107), { string.char(114,111,99,107), string.char(109,101,116,97,108), string.char(112,117,110,107), string.char(101,109,111), string.char(103,114,117,110,103,101), string.char(104,97,114,100,99,111,114,101), string.char(115,99,114,101,97,109,111) } },
			{ string.char(66,97,108,108,97,100), { string.char(98,97,108,108,97,100), string.char(97,99,111,117,115,116,105,99), string.char(115,105,110,103,101,114,45,115,111,110,103,119,114,105,116,101,114), string.char(115,105,110,103,101,114,47,115,111,110,103,119,114,105,116,101,114), string.char(102,111,108,107), string.char(112,105,97,110,111), string.char(115,111,102,116), string.char(108,117,108,108,97,98,121), string.char(99,108,97,115,115,105,99,97,108), string.char(99,111,117,110,116,114,121), string.char(106,97,122,122) } },
			{ string.char(80,111,112), { string.char(112,111,112), string.char(100,97,110,99,101), string.char(101,100,109), string.char(104,111,117,115,101), string.char(101,108,101,99,116,114,111), string.char(105,110,100,105,101), string.char(97,108,116,101,114,110,97,116,105,118,101), string.char(108,97,116,105,110), string.char(114,101,103,103,97,101) } },
		} do
			for _sH, _sI in _sG[2] do
				if _sD:find(_sI, 1, true) then
					_sE = _sG[1]
					break
				end
			end
			if _sE then
				break
			end
		end
		if _sE then
			_sC._vibe, _sC._vibeFor, _sC._vibeG, _sC.vibeFrom = _sE, _sC.parsed, _dO.genreVibe, _sC.genres[1]
			return _sE
		end
	end
	local _sJ, _sK, _sL, _sM = 0, 0, 0, 0
	for _sN, _sO in _sC.parsed.lines do
		local _sP = math.min(_sO.e - _sO.s, 8)
		if _sP > 0.3 and #_sO.words > 0 then
			_sJ += #_sO.words
			_sK += _sP
			_sM += 1
			if _sO.stamped then
				_sL += 1
			end
		end
	end
	local _sQ = _sK > 0 and _sJ / _sK or 2
	local _sR = string.char(80,111,112)
	if _sQ >= 3.1 then
		_sR = string.char(82,97,112)
	elseif _sQ <= 1.55 then
		_sR = string.char(66,97,108,108,97,100)
	elseif _sM > 0 and _sL / _sM > 0.6 and _sQ < 2.3 then
		_sR = string.char(82,38,66)
	end
	_sC._vibe, _sC._vibeFor, _sC._vibeG, _sC.vibeFrom = _sR, _sC.parsed, _dO.genreVibe, nil
	return _sR
end

function _dY.times(_sS)
	if _sS._wt and _sS._wtMode == _dO.wordTiming then
		return _sS._wt
	end
	local _sT, _sU = _sS.words, {}
	if _sS.stamped then
		for _sV, _sW in _sT do
			_sU[_sV] = { _sW.t or _sS.s, _sW.e or _sS.e }
		end
	else
		
		
		
		
		
		
		local _sX, _sY, _sZ = {}, 0, 0
		for _ta, _tb in _sT do
			local _tc = _tb.text:lower()
			local _td = 0
			for _te in _tc:gmatch(string.char(91,97,101,105,111,117,121,93,43)) do
				_td += 1
			end
			if _td > 1 and _tc:match(string.char(91,94,97,101,105,111,117,121,93,101,36)) and not _tc:match(string.char(108,101,36)) then
				_td -= 1 
			end
			if _td == 0 then
				_td = math.max(1, math.ceil((utf8.len(_tb.text) or #_tb.text) / 3))
			end
			_sZ += _td
			local _tf = _dO.wordTiming == string.char(69,118,101,110) and 1 or (_td + 0.4)
			_sX[_ta] = _tf
			_sY += _tf
		end
		
		
		local _tg = _sS.e - _sS.s
		local _th = math.min(_tg * 0.9, math.max(0.8, _sZ * 0.3 + 0.4, _tg * 0.6))
		local _ti = _sS.s
		for _tj = 1, #_sT do
			local _tk = _th * _sX[_tj] / math.max(_sY, 1e-6)
			_sU[_tj] = { _ti, _ti + _tk }
			_ti += _tk
		end
	end
	_sS._wt, _sS._wtMode = _sU, _dO.wordTiming
	return _sU
end

function _dY.currentWord(_tl, _tm)
	local _tn = _dY.times(_tl)
	local _to = 0
	for _tp = 1, #_tn do
		if _tm >= _tn[_tp][1] then
			_to = _tp
		end
	end
	return _to, _tn
end


function _dY.hud(_tq, _tr)
	local _ts = _tq.words
	local _tt, _tu = _dY.currentWord(_tq, _tr)
	local _tv = math.max(1, _tt - 4)
	local _tw = math.min(#_ts, _tv + 9)
	local _tx = {}
	if _tv > 1 then
		table.insert(_tx, string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,35,56,67,56,54,65,56,34,62,226,128,166,60,47,102,111,110,116,62))
	end
	for _ty = _tv, _tw do
		local _tz = _bJ.isBad(_ts[_ty].text)
		local _tA = _br(_cc.show(_ts[_ty].text, _tz))
		if _ty == _tt and _tr < _tu[_ty][2] + 0.15 then
			table.insert(_tx, ((string.char(60,109,97,114,107,32,99,111,108,111,114,61,34,37,115,34,32,116,114,97,110,115,112,97,114,101,110,99,121,61,34,48,46,48,53,34,62,60,102,111,110,116,32,99,111,108,111,114,61,34,37,115,34,62,32,37,115,32,60,47,102,111,110,116)..string.char(62,60,47,109,97,114,107,62))):format(_bt(_cJ.accent), _tz and _bJ.RED_HEX or string.char(35,70,70,70,70,70,70), _tA))
		elseif _tz then
			table.insert(_tx, (string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,37,115,34,62,37,115,60,47,102,111,110,116,62)):format(_bJ.RED_HEX, _tA))
		elseif _ty <= _tt then
			table.insert(_tx, string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,35,70,70,70,70,70,70,34,62) .. _tA .. string.char(60,47,102,111,110,116,62))
		else
			table.insert(_tx, string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,35,56,67,56,54,65,56,34,62) .. _tA .. string.char(60,47,102,111,110,116,62))
		end
	end
	if _tw < #_ts then
		table.insert(_tx, string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,35,56,67,56,54,65,56,34,62,226,128,166,60,47,102,111,110,116,62))
	end
	return table.concat(_tx, string.char(32))
end




_dZ.beat = 0
_dZ.avg = 0
_dZ.lastBeat = 0
_dZ.level = 0
_dZ.drop = 0 
_dZ.wordEnergy = 0
_dZ.quality = 1 
function _dZ.update(_tB, _tC)
	local _tD = 0
	local _tE = not _ej.active and not _dT.preview and _dT.playing
	if _tE then
		_tD = _eB.PlaybackLoudness
	end
	_dZ.avg = _Z(_dZ.avg, _tD, 1 - math.exp(-_tB * 1.5))
	if _tE then
		_dZ.level = _Z(_dZ.level, math.clamp(_tD / 500, 0, 1), 1 - math.exp(-_tB * 12))
		if (_dO.beatPulse or _dO.musicReactive) and _tD > 40 and _tD > _dZ.avg * 1.35 and _tC - _dZ.lastBeat > 0.22 then
			_dZ.lastBeat = _tC
			_dZ.beat = 1
			if _tD > _dZ.avg * 2 and _tD > 300 then
				_dZ.hitDrop(0.8)
			end
		end
	else
		
		_dZ.wordEnergy *= math.exp(-_tB * 0.8)
		local _tF = _ej.active and _ej.isPlaying
		_dZ.level = _Z(_dZ.level, _tF and math.clamp(_dZ.wordEnergy / 6, 0.15, 1) or 0, 1 - math.exp(-_tB * 4))
	end
	_dZ.beat *= math.exp(-_tB * 7)
	_dZ.drop *= math.exp(-_tB * 2.2)
end

function _dZ.hitDrop(_tG)
	_dZ.drop = math.max(_dZ.drop, _tG)
	_ep(string.char(100,114,111,112), _tG)
end


function _dZ.kick(_tH, _tI)
	_dZ.wordEnergy += 1
	if _ej.active or _dT.preview then
		_dZ.beat = math.max(_dZ.beat, 0.75)
	end
	if _tI == 1 and _tH and _tH.chorusStart then
		_dZ.hitDrop(1)
		_ep(string.char(99,104,111,114,117,115), _tH)
	end
end

local _tJ = {
	{ name = string.char(79,102,102), thumb = { _bF(70, 70, 82), _bF(36, 36, 44) } },
	{
		name = string.char(83,117,110,115,101,116), clock = 17.6, thumb = { _bF(255, 196, 120), _bF(240, 110, 80) }, accent = _bF(255, 230, 205),
		atmo = { Color = _bF(255, 178, 120), Decay = _bF(255, 112, 72), Density = 0.34, Haze = 2.2, Glare = 0.7, Offset = 0.12 },
		tint = _bF(255, 234, 216), saturation = 0.12, ambient = _bF(150, 112, 92),
	},
	{
		name = string.char(71,111,108,100,101,110,32,72,111,117,114), clock = 16.8, thumb = { _bF(255, 222, 150), _bF(230, 150, 70) }, accent = _bF(255, 240, 200),
		atmo = { Color = _bF(255, 212, 150), Decay = _bF(240, 150, 80), Density = 0.3, Haze = 1.8, Glare = 1, Offset = 0.1 },
		tint = _bF(255, 242, 222), saturation = 0.1, ambient = _bF(150, 125, 95),
	},
	{
		name = string.char(80,105,110,107,32,68,117,115,107), clock = 18.2, thumb = { _bF(255, 170, 210), _bF(140, 90, 200) }, accent = _bF(255, 214, 236),
		atmo = { Color = _bF(255, 170, 205), Decay = _bF(150, 82, 192), Density = 0.34, Haze = 2, Glare = 0.4, Offset = 0.1 },
		tint = _bF(255, 228, 244), saturation = 0.15, ambient = _bF(150, 115, 150),
	},
	{
		name = string.char(65,117,114,111,114,97), clock = 0.5, thumb = { _bF(150, 80, 255), _bF(40, 20, 110) }, accent = _bF(220, 204, 255),
		atmo = { Color = _bF(110, 70, 205), Decay = _bF(40, 20, 112), Density = 0.36, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(228, 214, 255), saturation = 0.2, ambient = _bF(150, 140, 192),
		aurora = { _bF(120, 60, 255), _bF(232, 80, 222), _bF(70, 120, 255) },
	},
	{
		name = string.char(67,114,105,109,115,111,110), clock = 0.5, thumb = { _bF(230, 40, 90), _bF(70, 10, 30) }, accent = _bF(255, 196, 212),
		atmo = { Color = _bF(170, 40, 82), Decay = _bF(90, 10, 42), Density = 0.36, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 220, 228), saturation = 0.18, ambient = _bF(170, 140, 150),
		aurora = { _bF(255, 40, 92), _bF(255, 96, 146), _bF(160, 20, 82) },
	},
	{
		name = string.char(71,97,108,97,120,121), clock = 0, thumb = { _bF(80, 130, 255), _bF(40, 20, 100) }, accent = _bF(196, 214, 255),
		atmo = { Color = _bF(62, 62, 165), Decay = _bF(20, 10, 62), Density = 0.35, Haze = 1.4, Glare = 0, Offset = 0.05 },
		tint = _bF(214, 224, 255), saturation = 0.18, ambient = _bF(135, 142, 190),
		aurora = { _bF(80, 140, 255), _bF(150, 80, 255), _bF(60, 222, 255) },
	},
	{
		name = string.char(77,105,100,110,105,103,104,116), clock = 23, thumb = { _bF(40, 50, 100), _bF(8, 10, 24) }, accent = _bF(206, 216, 255),
		atmo = { Color = _bF(40, 48, 92), Decay = _bF(10, 12, 30), Density = 0.32, Haze = 1, Glare = 0, Offset = 0.05 },
		tint = _bF(222, 228, 255), saturation = 0, ambient = _bF(120, 125, 160),
	},
	{
		name = string.char(83,116,97,114,114,121,32,78,105,103,104,116), clock = 0, thumb = { _bF(40, 50, 110), _bF(4, 4, 18) }, accent = _bF(225, 232, 255),
		atmo = { Color = _bF(30, 36, 80), Decay = _bF(6, 8, 24), Density = 0.28, Haze = 0.6, Glare = 0, Offset = 0.05 },
		tint = _bF(225, 230, 255), saturation = 0.05, ambient = _bF(110, 115, 160), stars = 5000,
		particles = { string.char(115,116,97,114,115), string.char(102,105,114,101,102,108,105,101,115) },
	},
	{
		name = string.char(83,110,111,119,102,97,108,108), clock = 14.5, thumb = { _bF(235, 244, 255), _bF(140, 170, 215) }, accent = _bF(236, 245, 255),
		atmo = { Color = _bF(220, 230, 245), Decay = _bF(170, 190, 220), Density = 0.38, Haze = 2.5, Glare = 0, Offset = 0.1 },
		tint = _bF(236, 242, 255), saturation = -0.1, ambient = _bF(170, 180, 200), particles = { string.char(115,110,111,119) },
	},
	{
		name = string.char(83,97,107,117,114,97), clock = 16, thumb = { _bF(255, 196, 220), _bF(240, 110, 165) }, accent = _bF(255, 226, 238),
		atmo = { Color = _bF(255, 200, 220), Decay = _bF(240, 140, 180), Density = 0.3, Haze = 1.8, Glare = 0.5, Offset = 0.1 },
		tint = _bF(255, 236, 244), saturation = 0.15, ambient = _bF(170, 135, 150), particles = { string.char(112,101,116,97,108,115) },
	},
	{
		name = string.char(83,116,111,114,109), clock = 13, thumb = { _bF(100, 110, 130), _bF(25, 28, 38) }, accent = _bF(214, 222, 236),
		atmo = { Color = _bF(110, 120, 135), Decay = _bF(60, 65, 80), Density = 0.45, Haze = 3, Glare = 0, Offset = 0.05 },
		tint = _bF(212, 220, 236), saturation = -0.25, ambient = _bF(90, 95, 110), particles = { string.char(114,97,105,110) }, lightning = true,
	},
	{
		name = string.char(78,101,111,110,32,67,105,116,121), clock = 21, thumb = { _bF(255, 60, 200), _bF(30, 190, 255) }, accent = _bF(255, 196, 246),
		atmo = { Color = _bF(140, 40, 160), Decay = _bF(30, 140, 200), Density = 0.36, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(245, 222, 255), saturation = 0.3, ambient = _bF(150, 120, 170),
		aurora = { _bF(255, 60, 200), _bF(60, 220, 255), _bF(170, 80, 255) },
	},
	{
		name = string.char(73,110,102,101,114,110,111), clock = 18.8, thumb = { _bF(255, 130, 40), _bF(90, 10, 10) }, accent = _bF(255, 212, 172),
		atmo = { Color = _bF(200, 80, 40), Decay = _bF(110, 20, 10), Density = 0.4, Haze = 2.4, Glare = 0.3, Offset = 0.08 },
		tint = _bF(255, 226, 206), saturation = 0.2, ambient = _bF(170, 110, 90), particles = { string.char(101,109,98,101,114,115) },
	},
	{
		name = string.char(83,117,110,114,105,115,101), clock = 6.4, thumb = { _bF(255, 210, 170), _bF(120, 170, 230) }, accent = _bF(255, 236, 220),
		atmo = { Color = _bF(255, 200, 170), Decay = _bF(140, 170, 230), Density = 0.3, Haze = 1.6, Glare = 0.8, Offset = 0.1 },
		tint = _bF(255, 240, 230), saturation = 0.08, ambient = _bF(150, 135, 130), particles = { string.char(100,117,115,116) },
	},
	{
		name = string.char(79,99,101,97,110,32,68,101,101,112), clock = 12, thumb = { _bF(40, 140, 200), _bF(5, 20, 60) }, accent = _bF(190, 235, 255),
		atmo = { Color = _bF(40, 110, 170), Decay = _bF(5, 25, 70), Density = 0.5, Haze = 2.6, Glare = 0, Offset = 0.02 },
		tint = _bF(200, 230, 255), saturation = 0.1, ambient = _bF(70, 110, 150), particles = { string.char(98,117,98,98,108,101,115) },
	},
	{
		name = string.char(66,108,111,111,100,32,77,111,111,110), clock = 0, thumb = { _bF(170, 20, 30), _bF(20, 0, 5) }, accent = _bF(255, 190, 190),
		atmo = { Color = _bF(120, 15, 25), Decay = _bF(40, 0, 8), Density = 0.4, Haze = 1.8, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 205, 205), saturation = 0.1, ambient = _bF(140, 70, 75), stars = 3000, particles = { string.char(101,109,98,101,114,115) },
	},
	{
		name = string.char(86,97,112,111,114,119,97,118,101), clock = 19.5, thumb = { _bF(255, 110, 210), _bF(60, 220, 255) }, accent = _bF(255, 210, 250),
		atmo = { Color = _bF(255, 120, 210), Decay = _bF(70, 200, 255), Density = 0.32, Haze = 1.8, Glare = 0.4, Offset = 0.08 },
		tint = _bF(255, 230, 255), saturation = 0.3, ambient = _bF(170, 130, 180),
		aurora = { _bF(255, 90, 210), _bF(90, 230, 255), _bF(255, 200, 90) },
	},
	{
		name = string.char(70,111,103,103,121,32,70,111,114,101,115,116), clock = 8, thumb = { _bF(150, 175, 150), _bF(40, 60, 45) }, accent = _bF(225, 240, 225),
		atmo = { Color = _bF(170, 190, 170), Decay = _bF(70, 95, 75), Density = 0.55, Haze = 3, Glare = 0, Offset = 0.02 },
		tint = _bF(232, 242, 232), saturation = -0.15, ambient = _bF(110, 125, 110), particles = { string.char(102,105,114,101,102,108,105,101,115) },
	},
	{
		name = string.char(68,101,115,101,114,116,32,72,101,97,116), clock = 13.5, thumb = { _bF(255, 205, 130), _bF(200, 110, 50) }, accent = _bF(255, 236, 205),
		atmo = { Color = _bF(255, 200, 140), Decay = _bF(220, 130, 70), Density = 0.42, Haze = 2.8, Glare = 1.2, Offset = 0.1 },
		tint = _bF(255, 240, 215), saturation = 0.15, ambient = _bF(170, 140, 110), particles = { string.char(100,117,115,116) },
	},
	{
		name = string.char(65,114,99,116,105,99,32,76,105,103,104,116,115), clock = 1, thumb = { _bF(80, 255, 170), _bF(10, 30, 70) }, accent = _bF(210, 255, 236),
		atmo = { Color = _bF(40, 90, 110), Decay = _bF(10, 25, 60), Density = 0.32, Haze = 1.2, Glare = 0, Offset = 0.05 },
		tint = _bF(220, 255, 240), saturation = 0.15, ambient = _bF(110, 140, 150), stars = 4000,
		aurora = { _bF(60, 255, 160), _bF(80, 200, 255), _bF(170, 90, 255) }, particles = { string.char(115,110,111,119) },
	},
	{
		name = string.char(67,121,98,101,114,32,82,97,105,110), clock = 22, thumb = { _bF(170, 60, 255), _bF(10, 10, 40) }, accent = _bF(230, 200, 255),
		atmo = { Color = _bF(90, 40, 160), Decay = _bF(20, 10, 60), Density = 0.42, Haze = 2, Glare = 0, Offset = 0.05 },
		tint = _bF(235, 220, 255), saturation = 0.25, ambient = _bF(120, 100, 170), particles = { string.char(114,97,105,110) },
		aurora = { _bF(170, 60, 255), _bF(60, 220, 255), _bF(255, 60, 160) },
	},
	{
		name = string.char(82,97,105,110,121,32,68,97,121), clock = 12, thumb = { _bF(150, 160, 175), _bF(70, 78, 92) }, accent = _bF(226, 232, 240),
		atmo = { Color = _bF(150, 158, 170), Decay = _bF(90, 98, 112), Density = 0.48, Haze = 2.6, Glare = 0, Offset = 0.05 },
		tint = _bF(225, 230, 238), saturation = -0.3, ambient = _bF(110, 115, 125), particles = { string.char(114,97,105,110) },
	},
	{
		name = string.char(71,111,108,100,101,110,32,68,117,115,116), clock = 17.3, thumb = { _bF(255, 225, 140), _bF(170, 110, 30) }, accent = _bF(255, 242, 205),
		atmo = { Color = _bF(255, 215, 140), Decay = _bF(200, 140, 60), Density = 0.32, Haze = 2, Glare = 1.2, Offset = 0.1 },
		tint = _bF(255, 244, 220), saturation = 0.12, ambient = _bF(160, 135, 95), particles = { string.char(103,108,105,116,116,101,114) },
	},
	{
		name = string.char(76,97,118,101,110,100,101,114), clock = 18.4, thumb = { _bF(200, 170, 255), _bF(110, 80, 170) }, accent = _bF(240, 228, 255),
		atmo = { Color = _bF(200, 170, 240), Decay = _bF(120, 85, 180), Density = 0.34, Haze = 2, Glare = 0.3, Offset = 0.1 },
		tint = _bF(245, 235, 255), saturation = 0.12, ambient = _bF(140, 125, 165), particles = { string.char(112,101,116,97,108,115) },
	},
	{
		name = string.char(69,99,108,105,112,115,101), clock = 12, thumb = { _bF(60, 40, 90), _bF(0, 0, 0) }, accent = _bF(230, 215, 255),
		atmo = { Color = _bF(40, 25, 60), Decay = _bF(5, 0, 15), Density = 0.45, Haze = 1.4, Glare = 3, Offset = 0.02 },
		tint = _bF(215, 205, 235), saturation = -0.2, ambient = _bF(55, 45, 70), stars = 3000, particles = { string.char(115,116,97,114,115) },
	},
	{
		name = string.char(84,111,120,105,99,32,71,108,111,119), clock = 21, thumb = { _bF(150, 255, 60), _bF(20, 50, 10) }, accent = _bF(225, 255, 200),
		atmo = { Color = _bF(90, 150, 40), Decay = _bF(20, 50, 10), Density = 0.45, Haze = 2.4, Glare = 0, Offset = 0.05 },
		tint = _bF(230, 255, 215), saturation = 0.2, ambient = _bF(100, 140, 90), particles = { string.char(101,109,98,101,114,115,71,114,101,101,110) },
	},
	{
		name = string.char(80,97,114,116,121), clock = 21.5, thumb = { _bF(255, 80, 160), _bF(80, 60, 255) }, accent = _bF(255, 220, 245),
		atmo = { Color = _bF(150, 60, 200), Decay = _bF(60, 30, 160), Density = 0.3, Haze = 1.4, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 230, 250), saturation = 0.35, ambient = _bF(160, 120, 180), particles = { string.char(99,111,110,102,101,116,116,105) },
		aurora = { _bF(255, 60, 160), _bF(255, 220, 60), _bF(60, 200, 255) },
	},
	
	{
		name = string.char(82,101,116,114,111,32,71,114,105,100), clock = 19.2, thumb = { _bF(255, 90, 200), _bF(40, 10, 80) }, accent = _bF(255, 200, 250),
		atmo = { Color = _bF(150, 50, 170), Decay = _bF(40, 10, 90), Density = 0.28, Haze = 1.4, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 225, 255), saturation = 0.3, ambient = _bF(150, 100, 170), stars = 2000,
		bodies = { { kind = string.char(114,101,116,114,111), img = string.char(114,101,116,114,111,95,115,117,110), frames = { name = string.char(114,101,116,114,111,95,115,117,110), count = 8, period = 3.2 }, span = 58, yaw = 0, pitch = 8, size = 30, c1 = _bF(255, 230, 90), c2 = _bF(255, 50, 160), glow = _bF(255, 90, 190) } },
		grid = _bF(255, 70, 220),
	},
	{
		name = string.char(82,105,110,103,101,100,32,71,105,97,110,116), clock = 0, thumb = { _bF(230, 170, 120), _bF(15, 10, 40) }, accent = _bF(255, 228, 200),
		atmo = { Color = _bF(40, 30, 70), Decay = _bF(10, 5, 30), Density = 0.25, Haze = 0.8, Glare = 0, Offset = 0.02 },
		tint = _bF(240, 230, 255), saturation = 0.1, ambient = _bF(90, 80, 120), stars = 5000,
		bodies = { { kind = string.char(112,108,97,110,101,116), img = string.char(114,105,110,103,101,100,95,103,105,97,110,116), frames = { name = string.char(114,105,110,103,101,100,95,103,105,97,110,116), count = 12, period = 48 }, orbiter = { img = string.char(109,111,111,110,95,112,105,110,107), size = 0.055, rx = 0.47, ry = 0.13, speed = 0.22, tilt = -14 }, span = 70, yaw = 15, pitch = 26, size = 18, c1 = _bF(255, 210, 150), c2 = _bF(150, 70, 60), ring = _bF(255, 225, 180), glow = _bF(255, 180, 120), pulse = true } },
		meteors = true,
	},
	{
		name = string.char(84,119,105,110,32,77,111,111,110,115), clock = 0, thumb = { _bF(120, 230, 220), _bF(10, 30, 50) }, accent = _bF(210, 255, 248),
		atmo = { Color = _bF(30, 80, 90), Decay = _bF(5, 25, 40), Density = 0.3, Haze = 1.2, Glare = 0, Offset = 0.03 },
		tint = _bF(220, 255, 250), saturation = 0.05, ambient = _bF(90, 130, 140), stars = 4000,
		bodies = {
			{ kind = string.char(109,111,111,110), img = string.char(109,111,111,110,95,116,101,97,108), layers = { { img = string.char(109,111,111,110,95,104,97,108,111), scale = 1.75, alpha = 0.35, breathe = 0.02 } }, shafts = true, span = 24, yaw = -18, pitch = 32, size = 14, c1 = _bF(240, 255, 252), c2 = _bF(130, 190, 200), glow = _bF(160, 255, 240), craters = true },
			{ kind = string.char(109,111,111,110), img = string.char(109,111,111,110,95,112,105,110,107), layers = { { img = string.char(109,111,111,110,95,104,97,108,111), scale = 1.75, alpha = 0.25, breathe = 0.02 } }, span = 14, yaw = 14, pitch = 22, size = 8, c1 = _bF(255, 220, 240), c2 = _bF(180, 110, 160), glow = _bF(255, 170, 220), craters = true },
		},
		particles = { string.char(102,105,114,101,102,108,105,101,115) },
	},
	{
		name = string.char(83,116,97,114,102,97,108,108), clock = 1, thumb = { _bF(90, 120, 255), _bF(5, 5, 30) }, accent = _bF(215, 225, 255),
		atmo = { Color = _bF(25, 30, 80), Decay = _bF(5, 5, 25), Density = 0.25, Haze = 1, Glare = 0, Offset = 0.02 },
		tint = _bF(225, 230, 255), saturation = 0.1, ambient = _bF(80, 90, 140), stars = 5000,
		meteors = string.char(108,111,116,115), particles = { string.char(115,116,97,114,115) },
	},
	{
		name = string.char(76,97,110,116,101,114,110,32,70,101,115,116,105,118,97,108), clock = 19, thumb = { _bF(255, 170, 80), _bF(30, 30, 80) }, accent = _bF(255, 230, 190),
		atmo = { Color = _bF(90, 60, 110), Decay = _bF(25, 25, 70), Density = 0.3, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(255, 238, 220), saturation = 0.15, ambient = _bF(140, 110, 120), stars = 1500,
		floaters = string.char(108,97,110,116,101,114,110,115), floatColors = { _bF(255, 170, 70), _bF(255, 130, 60), _bF(255, 200, 90) },
	},
	{
		name = string.char(76,111,118,101,32,76,101,116,116,101,114), clock = 17.6, thumb = { _bF(255, 150, 190), _bF(170, 60, 120) }, accent = _bF(255, 225, 238),
		atmo = { Color = _bF(255, 160, 200), Decay = _bF(170, 70, 130), Density = 0.32, Haze = 1.8, Glare = 0.4, Offset = 0.08 },
		tint = _bF(255, 235, 245), saturation = 0.2, ambient = _bF(170, 120, 140),
		floaters = string.char(104,101,97,114,116,115), floatColors = { _bF(255, 90, 150), _bF(255, 160, 200), _bF(255, 60, 110) },
	},
	{
		name = string.char(77,101,108,111,100,121,32,82,97,105,110), clock = 21, thumb = { _bF(140, 110, 255), _bF(20, 15, 60) }, accent = _bF(225, 215, 255),
		atmo = { Color = _bF(70, 50, 150), Decay = _bF(20, 15, 60), Density = 0.35, Haze = 1.6, Glare = 0, Offset = 0.05 },
		tint = _bF(235, 228, 255), saturation = 0.2, ambient = _bF(120, 110, 170), stars = 2000,
		floaters = string.char(110,111,116,101,115), floatColors = { _bF(200, 180, 255), _bF(120, 220, 255), _bF(255, 170, 230) },
	},
	{
		name = string.char(74,101,108,108,121,102,105,115,104,32,66,97,121), clock = 12, thumb = { _bF(60, 200, 220), _bF(10, 20, 60) }, accent = _bF(200, 250, 255),
		atmo = { Color = _bF(20, 90, 130), Decay = _bF(5, 15, 50), Density = 0.55, Haze = 2.6, Glare = 0, Offset = 0.02 },
		tint = _bF(205, 240, 255), saturation = 0.15, ambient = _bF(60, 110, 150),
		floaters = string.char(106,101,108,108,105,101,115), floatColors = { _bF(120, 240, 255), _bF(255, 130, 220), _bF(170, 140, 255) }, particles = { string.char(98,117,98,98,108,101,115) },
	},
	{
		name = string.char(69,108,101,99,116,114,105,99,32,83,116,111,114,109), clock = 18, thumb = { _bF(90, 100, 140), _bF(15, 15, 30) }, accent = _bF(215, 225, 255),
		atmo = { Color = _bF(60, 65, 90), Decay = _bF(15, 15, 30), Density = 0.5, Haze = 2.4, Glare = 0, Offset = 0.04 },
		tint = _bF(220, 225, 240), saturation = -0.25, ambient = _bF(80, 85, 105), particles = { string.char(114,97,105,110) },
		lightning = true, bolts = _bF(190, 210, 255),
		clouds = { cover = 0.85, density = 0.6, color = _bF(70, 72, 90) },
	},
	{
		name = string.char(68,114,101,97,109,32,67,108,111,117,100,115), clock = 15.5, thumb = { _bF(255, 210, 240), _bF(170, 200, 255) }, accent = _bF(255, 240, 250),
		atmo = { Color = _bF(255, 215, 240), Decay = _bF(180, 200, 255), Density = 0.3, Haze = 2, Glare = 0.3, Offset = 0.1 },
		tint = _bF(255, 245, 252), saturation = 0.1, ambient = _bF(180, 165, 190), particles = { string.char(103,108,105,116,116,101,114) },
		clouds = { cover = 0.6, density = 0.4, color = _bF(255, 225, 245) },
	},
	{
		name = string.char(66,108,97,99,107,32,72,111,108,101), clock = 0, thumb = { _bF(255, 150, 60), _bF(0, 0, 0) }, accent = _bF(255, 215, 170),
		atmo = { Color = _bF(30, 15, 40), Decay = _bF(0, 0, 0), Density = 0.25, Haze = 0.6, Glare = 0, Offset = 0 },
		tint = _bF(240, 225, 225), saturation = 0, ambient = _bF(70, 55, 70), stars = 5000,
		bodies = { { kind = string.char(104,111,108,101), img = string.char(98,108,97,99,107,95,104,111,108,101), frames = { name = string.char(98,108,97,99,107,95,104,111,108,101), count = 16, period = 5 }, layers = { { img = string.char(98,108,97,99,107,95,104,111,108,101,95,115,119,105,114,108), scale = 1.15, alpha = 0.55, spin = -9, z = -1, beat = 1 } }, jets = _bF(190, 170, 255), infall = 18, span = 80, yaw = 0, pitch = 22, size = 22, c1 = _bF(255, 160, 60), c2 = _bF(255, 240, 200), glow = _bF(255, 120, 40), pulse = true } },
		meteors = true,
	},
	{
		name = string.char(83,116,97,100,105,117,109,32,78,105,103,104,116), clock = 22, thumb = { _bF(60, 220, 160), _bF(10, 15, 30) }, accent = _bF(220, 255, 240),
		atmo = { Color = _bF(30, 40, 70), Decay = _bF(10, 10, 25), Density = 0.35, Haze = 1.8, Glare = 0, Offset = 0.05 },
		tint = _bF(235, 245, 255), saturation = 0.2, ambient = _bF(110, 115, 140), stars = 800,
		searchlights = { _bF(120, 255, 200), _bF(255, 255, 255), _bF(120, 180, 255), _bF(255, 120, 220) },
	},
	{
		name = string.char(83,111,108,97,114,32,70,108,97,114,101), clock = 14, thumb = { _bF(255, 200, 80), _bF(200, 50, 20) }, accent = _bF(255, 235, 200),
		atmo = { Color = _bF(255, 150, 80), Decay = _bF(200, 60, 30), Density = 0.38, Haze = 2.2, Glare = 2, Offset = 0.08 },
		tint = _bF(255, 235, 215), saturation = 0.2, ambient = _bF(180, 120, 90), particles = { string.char(101,109,98,101,114,115) },
		bodies = { { kind = string.char(115,117,110), img = string.char(115,117,110,95,102,108,97,114,101), frames = { name = string.char(115,117,110,95,100,105,115,99), count = 8, period = 2.6 }, layers = { { img = string.char(115,117,110,95,99,111,114,111,110,97), scale = 1, alpha = 1, spin = 2.5, z = -1, beat = 1 }, { img = string.char(115,117,110,95,99,111,114,111,110,97), scale = 1.18, alpha = 0.45, spin = -1.6, z = -1, breathe = 0.03 } }, span = 52, yaw = 0, pitch = 30, size = 24, c1 = _bF(255, 250, 200), c2 = _bF(255, 120, 30), glow = _bF(255, 140, 40), pulse = true } },
	},
	{
		name = string.char(77,111,111,110,108,105,116,32,83,97,107,117,114,97), clock = 23, thumb = { _bF(255, 190, 220), _bF(30, 25, 60) }, accent = _bF(255, 228, 240),
		atmo = { Color = _bF(70, 50, 100), Decay = _bF(20, 15, 45), Density = 0.3, Haze = 1.4, Glare = 0, Offset = 0.04 },
		tint = _bF(255, 235, 245), saturation = 0.1, ambient = _bF(130, 110, 150), stars = 3000,
		bodies = { { kind = string.char(109,111,111,110), img = string.char(109,111,111,110,95,115,97,107,117,114,97), layers = { { img = string.char(109,111,111,110,95,104,97,108,111), scale = 1.8, alpha = 0.45, breathe = 0.025 } }, shafts = true, petals = true, span = 30, yaw = 10, pitch = 30, size = 18, c1 = _bF(255, 250, 245), c2 = _bF(230, 190, 210), glow = _bF(255, 200, 230), craters = true } },
	},
	{
		name = string.char(78,101,111,110,32,67,105,116,121), clock = 23.5, thumb = { _bF(40, 230, 255), _bF(20, 10, 50) }, accent = _bF(200, 250, 255),
		atmo = { Color = _bF(40, 40, 110), Decay = _bF(10, 10, 40), Density = 0.4, Haze = 2, Glare = 0, Offset = 0.05 },
		tint = _bF(225, 245, 255), saturation = 0.3, ambient = _bF(100, 110, 160), particles = { string.char(114,97,105,110) },
		grid = _bF(40, 230, 255), searchlights = { _bF(40, 230, 255), _bF(255, 60, 200) },
	},
	{
		name = string.char(67,111,115,109,105,99,32,71,97,114,100,101,110), clock = 2, thumb = { _bF(150, 255, 200), _bF(60, 20, 90) }, accent = _bF(225, 255, 240),
		atmo = { Color = _bF(60, 40, 100), Decay = _bF(15, 10, 40), Density = 0.3, Haze = 1.2, Glare = 0, Offset = 0.03 },
		tint = _bF(235, 255, 245), saturation = 0.2, ambient = _bF(110, 120, 150), stars = 4000, particles = { string.char(102,105,114,101,102,108,105,101,115) },
		aurora = { _bF(120, 255, 190), _bF(200, 120, 255), _bF(90, 200, 255) },
		bodies = { { kind = string.char(112,108,97,110,101,116), img = string.char(112,108,97,110,101,116,95,103,97,114,100,101,110), frames = { name = string.char(112,108,97,110,101,116,95,103,97,114,100,101,110), count = 12, period = 36 }, span = 20, yaw = -25, pitch = 20, size = 10, c1 = _bF(170, 255, 220), c2 = _bF(60, 90, 160), glow = _bF(150, 255, 220) } },
	},
}
local _tK, _tL = {}, {}
for _tM, _tN in _tJ do
	_tK[_tN.name] = _tN
	table.insert(_tL, _tN.name)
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
	local _tO = _n:FindFirstChildOfClass(string.char(65,116,109,111,115,112,104,101,114,101))
	local _tP = _n:FindFirstChildOfClass(string.char(83,107,121))
	local _tQ = {
		ClockTime = _n.ClockTime, Ambient = _n.Ambient, OutdoorAmbient = _n.OutdoorAmbient,
		atmo = _tO, atmoProps = nil, sky = _tP, starCount = _tP and _tP.StarCount,
	}
	if _tO then
		_tQ.atmoProps = { Color = _tO.Color, Decay = _tO.Decay, Density = _tO.Density, Haze = _tO.Haze, Glare = _tO.Glare, Offset = _tO.Offset }
	end
	_ee.saved = _tQ
end

function _ee.restore()
	local _tR = _ee.saved
	if not _tR then
		return
	end
	pcall(function()
		_n.ClockTime = _tR.ClockTime
		_n.Ambient = _tR.Ambient
		_n.OutdoorAmbient = _tR.OutdoorAmbient
		if _tR.atmo and _tR.atmoProps and _tR.atmo.Parent then
			for _tS, _tT in _tR.atmoProps do
				_tR.atmo[_tS] = _tT
			end
		end
		if _tR.sky and _tR.sky.Parent and _tR.starCount then
			_tR.sky.StarCount = _tR.starCount
		end
	end)
	_ee.clearSet()
	for _tU, _tV in _ee.objects do
		_tV:Destroy()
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
local function _tW(_tX, _tY, _tZ)
	local _ua = Instance.new(_tX)
	for _ub, _uc in _tZ do
		_ua[_ub] = _uc
	end
	_ua.Parent = _tY
	table.insert(_ee.objects, _ua)
	return _ua
end

local _ud = string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,112,97,114,116,105,99,108,101,115,47,115,112,97,114,107,108,101,115,95,109,97,105,110,46,100,100,115)
local _ue = string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,112,97,114,116,105,99,108,101,115,47,115,109,111,107,101,95,109,97,105,110,46,100,100,115)
local function _uf(...)
	return NumberSequence.new(...)
end
local _ug = {
	snow = {
		box = Vector3.new(240, 1, 240), offset = Vector3.new(0, 60, 0), rate = 160,
		props = {
			Texture = _ue, Color = ColorSequence.new(_bF(255, 255, 255)), LightEmission = 0.4,
			Size = _uf(0.35), Transparency = _uf({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.15), NumberSequenceKeypoint.new(0.9, 0.15), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(10, 14), Speed = NumberRange.new(4, 7), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(1.5, -1, 0.5),
			Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-40, 40),
		},
	},
	rain = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, 45, 0), rate = 700,
		props = {
			Texture = _ue, Color = ColorSequence.new(_bF(190, 205, 230)), LightEmission = 0.2,
			Size = _uf(0.12), Squash = _uf(3), Transparency = _uf(0.35),
			Lifetime = NumberRange.new(0.8, 1.1), Speed = NumberRange.new(70, 90), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(3, 3),
		},
	},
	petals = {
		box = Vector3.new(200, 1, 200), offset = Vector3.new(0, 50, 0), rate = 55,
		props = {
			Texture = _ue, Color = ColorSequence.new(_bF(255, 170, 205), _bF(255, 225, 238)), LightEmission = 0.3,
			Size = _uf(0.55), Squash = _uf(-0.5), Transparency = _uf({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.1, 0.1), NumberSequenceKeypoint.new(0.9, 0.1), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(12, 16), Speed = NumberRange.new(2, 4), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(40, 40), Acceleration = Vector3.new(2.5, -1.2, 1),
			Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-120, 120),
		},
	},
	embers = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, -12, 0), rate = 90,
		props = {
			Texture = _ud, Color = ColorSequence.new(_bF(255, 200, 90), _bF(255, 70, 30)), LightEmission = 1,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 0) }),
			Transparency = _uf({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(4, 7), Speed = NumberRange.new(5, 12), EmissionDirection = Enum.NormalId.Top,
			SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(0.6, 2.5, 0.3),
		},
	},
	stars = {
		box = Vector3.new(700, 60, 700), offset = Vector3.new(0, 190, 0), rate = 45,
		props = {
			Texture = _ud, Color = ColorSequence.new(_bF(255, 255, 255), _bF(200, 215, 255)), LightEmission = 1,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 2.6), NumberSequenceKeypoint.new(1, 0) }),
			Lifetime = NumberRange.new(2.5, 4), Speed = NumberRange.new(0, 0),
		},
	},
	bubbles = {
		box = Vector3.new(140, 1, 140), offset = Vector3.new(0, -6, 0), rate = 70,
		props = {
			Texture = _ud, Color = ColorSequence.new(_bF(200, 240, 255), _bF(120, 200, 255)), LightEmission = 0.6,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 0.7) }),
			Transparency = _uf({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.35), NumberSequenceKeypoint.new(0.85, 0.45), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(5, 9), Speed = NumberRange.new(3, 7), EmissionDirection = Enum.NormalId.Top,
			SpreadAngle = Vector2.new(15, 15), Acceleration = Vector3.new(0.4, 1.2, 0.3),
		},
	},
	dust = {
		box = Vector3.new(180, 30, 180), offset = Vector3.new(0, 8, 0), rate = 60,
		props = {
			Texture = _ue, Color = ColorSequence.new(_bF(255, 225, 180), _bF(240, 190, 130)), LightEmission = 0.3,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0.9) }),
			Transparency = _uf({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.75), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(6, 10), Speed = NumberRange.new(1, 3), SpreadAngle = Vector2.new(180, 180),
			Acceleration = Vector3.new(2.5, 0.1, 1),
		},
	},
	glitter = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, 40, 0), rate = 120,
		props = {
			Texture = _ud, Color = ColorSequence.new(_bF(255, 240, 170), _bF(255, 200, 90)), LightEmission = 1,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.2, 0.35), NumberSequenceKeypoint.new(1, 0) }),
			Lifetime = NumberRange.new(6, 9), Speed = NumberRange.new(2, 4), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(30, 30), RotSpeed = NumberRange.new(-180, 180), Acceleration = Vector3.new(0.5, -0.6, 0.3),
		},
	},
	embersGreen = {
		box = Vector3.new(160, 1, 160), offset = Vector3.new(0, -12, 0), rate = 90,
		props = {
			Texture = _ud, Color = ColorSequence.new(_bF(210, 255, 120), _bF(60, 220, 60)), LightEmission = 1,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0.45), NumberSequenceKeypoint.new(1, 0) }),
			Transparency = _uf({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(4, 7), Speed = NumberRange.new(5, 12), EmissionDirection = Enum.NormalId.Top,
			SpreadAngle = Vector2.new(25, 25), Acceleration = Vector3.new(0.6, 2.5, 0.3),
		},
	},
	confetti = {
		box = Vector3.new(120, 1, 120), offset = Vector3.new(0, 45, 0), rate = 110,
		props = {
			Texture = _ue, LightEmission = 0.5,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _bF(255, 70, 150)), ColorSequenceKeypoint.new(0.25, _bF(255, 220, 60)),
				ColorSequenceKeypoint.new(0.5, _bF(60, 220, 255)), ColorSequenceKeypoint.new(0.75, _bF(150, 90, 255)), ColorSequenceKeypoint.new(1, _bF(80, 255, 150)),
			}),
			Size = _uf(0.4), Squash = _uf(-1.2), Transparency = _uf({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.9, 0), NumberSequenceKeypoint.new(1, 1) }),
			Lifetime = NumberRange.new(6, 9), Speed = NumberRange.new(3, 6), EmissionDirection = Enum.NormalId.Bottom,
			SpreadAngle = Vector2.new(45, 45), Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-300, 300),
			Acceleration = Vector3.new(1, -2, 0.6),
		},
	},
	fireflies = {
		box = Vector3.new(110, 22, 110), offset = Vector3.new(0, 2, 0), rate = 22,
		props = {
			Texture = _ud, Color = ColorSequence.new(_bF(220, 255, 130)), LightEmission = 1,
			Size = _uf({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.5), NumberSequenceKeypoint.new(0.7, 0.5), NumberSequenceKeypoint.new(1, 0) }),
			Lifetime = NumberRange.new(5, 8), Speed = NumberRange.new(0.5, 1.5), SpreadAngle = Vector2.new(180, 180),
			Acceleration = Vector3.new(0, 0.2, 0),
		},
	},
}

function _ee.apply(_uh)
	_ee.restore()
	local _ui = _tK[_uh]
	if not _ui or _uh == string.char(79,102,102) then
		return
	end
	_ee.capture()
	local _uj = _ee.saved
	pcall(function()
		_n.ClockTime = _ui.clock
		_n.Ambient = _ui.ambient
		_n.OutdoorAmbient = _ui.ambient
		local _uk = _uj.atmo
		if not _uk or not _uk.Parent then
			_uk = _tW(string.char(65,116,109,111,115,112,104,101,114,101), _n, { Name = string.char(76,121,114,105,99,115,51,68,95,65,116,109,111,115,112,104,101,114,101) })
		end
		for _ul, _um in _ui.atmo do
			_uk[_ul] = _um
		end
		_ee.tint = _tW(string.char(67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,102,102,101,99,116), _n, { Name = string.char(76,121,114,105,99,115,51,68,95,84,105,110,116), TintColor = _ui.tint, Saturation = _ui.saturation, Contrast = 0.04 })
		if _ui.stars and _uj.sky and _uj.sky.Parent then
			_uj.sky.StarCount = _ui.stars
		end
	end)
	_ee.nextFlash = os.clock() + 3
	
	for _un, _uo in _ui.particles or {} do
		local _up = _ug[_uo]
		if _up then
			local _uq = _tW(string.char(80,97,114,116), _eA, {
				Name = string.char(76,121,114,105,99,115,51,68,95) .. _uo, Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
				Transparency = 1, Size = _up.box, CFrame = CFrame.new(0, -10000, 0),
			})
			local _ur = Instance.new(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114))
			_ur.Shape = Enum.ParticleEmitterShape.Box
			_ur.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			_ur.LightInfluence = 0
			_ur.LockedToPart = false
			for _us, _ut in _up.props do
				_ur[_us] = _ut
			end
			if _uo == string.char(112,101,116,97,108,115) then
				
				_ur.Texture = _ee.image(string.char(112,101,116,97,108)) or _ur.Texture
			end
			_ur.Rate = 0
			_ur.Parent = _uq
			table.insert(_ee.emitters, { part = _uq, emitter = _ur, offset = _up.offset, rate = _up.rate })
		end
	end
	if _ui.aurora then
		
		local _uu = _tW(string.char(80,97,114,116), _eA, {
			Name = string.char(76,121,114,105,99,115,51,68,95,65,117,114,111,114,97), Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
			Transparency = 1, Size = Vector3.new(1, 1, 1), CFrame = CFrame.new(0, -10000, 0),
		})
		_ee.rig = _uu
		for _uv = 1, 6 do
			local _uw = -360 + _uv * 110
			local _ux = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
			_ux.Position = Vector3.new(-520, (_uv % 2) * 40, _uw)
			_ux.Parent = _uu
			local _uy = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
			_uy.Position = Vector3.new(520, 30 - (_uv % 3) * 30, _uw + 80)
			_uy.Parent = _uu
			local _uz, _uA, _uB = _ui.aurora[1], _ui.aurora[2], _ui.aurora[3]
			local _uC = Instance.new(string.char(66,101,97,109))
			_uC.Attachment0 = _ux
			_uC.Attachment1 = _uy
			_uC.FaceCamera = true
			_uC.Segments = 48
			_uC.Width0 = 150 + _uv * 12
			_uC.Width1 = 220 - _uv * 8
			_uC.LightEmission = 1
			_uC.LightInfluence = 0
			_uC.Brightness = 2
			_uC.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, _uv % 2 == 0 and _uz or _uB),
				ColorSequenceKeypoint.new(0.5, _uA),
				ColorSequenceKeypoint.new(1, _uv % 2 == 0 and _uB or _uz),
			})
			_uC.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.2, 0.62),
				NumberSequenceKeypoint.new(0.5, 0.45),
				NumberSequenceKeypoint.new(0.8, 0.66),
				NumberSequenceKeypoint.new(1, 1),
			})
			_uC.Parent = _uu
			table.insert(_ee.beams, { beam = _uC, phase = _uv * 1.7 })
		end
	end
	_ee.buildSet(_ui)
end




_ee.set = nil
local function _uD(_uE, _uF, _uG, _uH, _uI, _uJ)
	local _uK = Instance.new(string.char(70,114,97,109,101))
	_uK.AnchorPoint = Vector2.new(0.5, 0.5)
	_uK.Size = _uF
	_uK.Position = _uG or UDim2.fromScale(0.5, 0.5)
	_uK.BackgroundColor3 = _uH
	_uK.BackgroundTransparency = _uI or 0
	_uK.BorderSizePixel = 0
	_uK.ZIndex = _uJ or 1
	_uK.Parent = _uE
	local _uL = Instance.new(string.char(85,73,67,111,114,110,101,114))
	_uL.CornerRadius = UDim.new(0.5, 0)
	_uL.Parent = _uK
	return _uK
end
local function _uM(_uN, _uO, _uP, _uQ, _uR)
	local _uS = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
	_uS.Rotation = _uO
	_uS.Color = ColorSequence.new(_uP, _uQ)
	if _uR then
		_uS.Transparency = _uR
	end
	_uS.Parent = _uN
	return _uS
end


local function _uT(_uU, _uV, _uW, _uX, _uY, _uZ)
	local _va = 200
	for _vb = 1, _va do
		local _vc = (_vb / _va) * math.pi * 2
		local _vd, _ve = math.cos(_vc) * _uW / 2, math.sin(_vc) * _uW * _uX / 2
		local _vf = _uD(_uU, UDim2.fromScale(_uY, _uY), UDim2.fromScale(0.5 + _vd, 0.5 + _ve), _uV, _uZ, _ve > 0 and 5 or 2)
		_vf.Rotation = 0
	end
end



_ee.IMAGE_IDS = {
	ringed_giant = "", black_hole = "", planet_garden = "", sun_flare = "", retro_sun = "",
	moon_teal = "", moon_pink = "", moon_sakura = "",
}
_ee.imageCache = {}
function _ee.image(_vg)
	local _vh = _ee.imageCache[_vg]
	if _vh ~= nil then
		return _vh or nil
	end
	local _vi = _ee.IMAGE_IDS[_vg]
	local _vj = false
	if _vi and _vi ~= "" then
		_vj = (tonumber(_vi) and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _vi)) or _vi
	else
		local _vk = string.char(76,121,114,105,99,115,51,68,47,115,107,121,47) .. _vg .. string.char(46,112,110,103)
		local _vl, _vm = pcall(function()
			return _O.ok and _O.exists(_vk) and _eh.asset(_vk) or nil
		end)
		_vj = _vl and _vm or false
	end
	_ee.imageCache[_vg] = _vj
	return _vj or nil
end



_ee.kick = 0
_em(string.char(100,114,111,112), function(_vn)
	_ee.kick = math.max(_ee.kick, math.min(1, _vn or 1))
end)
_em(string.char(99,104,111,114,117,115), function()
	local _vo = _ee.set
	if _vo and #_vo.meteors > 0 then
		
		_vo.meteorBurst = 6
	end
end)
local function _vp(_vq, _vr, _vs, _vt)
	local _vu = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
	_vu.BackgroundTransparency = 1
	_vu.AnchorPoint = Vector2.new(0.5, 0.5)
	_vu.Position = UDim2.fromScale(0.5, 0.5)
	_vu.Size = UDim2.fromScale(_vs or 1, _vs or 1)
	_vu.Image = _vr
	_vu.ZIndex = _vt or 2
	_vu.Parent = _vq
	return _vu
end
function _ee.makeAnimatedBody(_vv, _vw, _vx)
	local _vy = _tW(string.char(66,105,108,108,98,111,97,114,100,71,117,105), _vv.anchor, {
		Name = string.char(76,121,114,105,99,115,51,68,95,66,111,100,121), Adornee = _vv.anchor, LightInfluence = 0, AlwaysOnTop = false, ResetOnSpawn = false,
		Size = UDim2.fromScale(1, 1), MaxDistance = 1e6, Brightness = _vw.brightness or 1.15, ClipsDescendants = false,
	})
	local _vz = { gui = _vy, def = _vw, t = math.random() * 100, layers = {} }
	
	for _vA, _vB in _vw.layers or {} do
		local _vC = _ee.image(_vB.img)
		if _vC then
			local _vD = _vp(_vy, _vC, _vB.scale, (_vB.z or -1) < 0 and 1 or 6)
			_vD.ImageTransparency = 1 - (_vB.alpha or 1)
			table.insert(_vz.layers, { il = _vD, def = _vB })
		end
	end
	
	local _vE = _vw.frames
	if _vE then
		local _vF = {}
		for _vG = 0, _vE.count - 1 do
			local _vH = _ee.image(string.format(string.char(37,115,95,102,37,48,50,100), _vE.name, _vG))
			if not _vH then
				_vF = nil
				break
			end
			local _vI = _vp(_vy, _vH, 1, 2)
			_vI.ImageTransparency = 1
			_vF[_vG + 1] = _vI
		end
		_vz.frames = _vF
	end
	if not _vz.frames then
		_vz.image = _vp(_vy, _vx, 1, 2)
	else
		_vz.image = _vz.frames[1]
	end
	
	if _vw.orbiter then
		local _vJ = _ee.image(_vw.orbiter.img)
		if _vJ then
			_vz.orbiter = _vp(_vy, _vJ, _vw.orbiter.size or 0.06, 1)
		end
	end
	
	if _vw.jets then
		_vz.jets = {}
		for _vK, _vL in { -1, 1 } do
			local _vM = Instance.new(string.char(70,114,97,109,101))
			_vM.BorderSizePixel = 0
			_vM.AnchorPoint = Vector2.new(0.5, _vL < 0 and 1 or 0)
			_vM.Position = UDim2.fromScale(0.5, 0.5)
			_vM.Size = UDim2.fromScale(0.012, 0.42)
			_vM.BackgroundColor3 = _vw.jets
			_vM.Rotation = -8
			_vM.ZIndex = 1
			_vM.Parent = _vy
			local _vN = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
			_vN.Rotation = 90
			_vN.Transparency = NumberSequence.new(_vL < 0 and {
				NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.7, 0.55), NumberSequenceKeypoint.new(0.92, 0.2), NumberSequenceKeypoint.new(1, 0.6),
			} or {
				NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(0.08, 0.2), NumberSequenceKeypoint.new(0.3, 0.55), NumberSequenceKeypoint.new(1, 1),
			})
			_vN.Parent = _vM
			local _vO = Instance.new(string.char(85,73,67,111,114,110,101,114))
			_vO.CornerRadius = UDim.new(0.5, 0)
			_vO.Parent = _vM
			_vz.jets[_vK] = _vM
		end
	end
	
	if _vw.infall then
		_vz.specks = {}
		for _vP = 1, _vw.infall do
			local _vQ = Instance.new(string.char(70,114,97,109,101))
			_vQ.BorderSizePixel = 0
			_vQ.AnchorPoint = Vector2.new(0.5, 0.5)
			_vQ.Size = UDim2.fromScale(0.008, 0.008)
			_vQ.BackgroundColor3 = Color3.fromRGB(255, 225, 180)
			_vQ.ZIndex = 5
			_vQ.Parent = _vy
			local _vR = Instance.new(string.char(85,73,67,111,114,110,101,114))
			_vR.CornerRadius = UDim.new(0.5, 0)
			_vR.Parent = _vQ
			_vz.specks[_vP] = { f = _vQ, r = 0.1 + math.random() * 0.32, a = math.random() * math.pi * 2 }
		end
	end
	return _vz
end

function _ee.animateBody(_vS, _vT, _vU, _vV)
	local _vW = _vS.def
	local _vX = _ee.kick
	_vS.t += _vT * (1 + _vX * 2.5)
	
	local _vY = _vS.frames
	if _vY then
		local _vZ = #_vY
		local _wa = (_vS.t / (_vW.frames.period or 6) * _vZ) % _vZ
		local _wb = math.floor(_wa)
		local _wc = _wa - _wb
		local _wd, _we = _vY[_wb + 1], _vY[(_wb + 1) % _vZ + 1]
		if _vS.curA and _vS.curA ~= _wd and _vS.curA ~= _we then
			_vS.curA.ImageTransparency = 1
		end
		if _vS.curB and _vS.curB ~= _wd and _vS.curB ~= _we then
			_vS.curB.ImageTransparency = 1
		end
		_wd.ImageTransparency = 0
		_wd.ZIndex = 2
		_we.ImageTransparency = 1 - _wc
		_we.ZIndex = 3
		_vS.curA, _vS.curB = _wd, _we
	end
	for _wf, _wg in _vS.layers do
		local _wh = _wg.def
		if _wh.spin then
			_wg.il.Rotation = (_vS.t * _wh.spin) % 360
		end
		local _wi = (_wh.scale or 1) * (1 + (_wh.breathe or 0) * math.sin(_vU * 0.8) + (_wh.beat or 0) * _vV * 0.15)
		_wg.il.Size = UDim2.fromScale(_wi, _wi)
		_wg.il.ImageTransparency = math.clamp(1 - (_wh.alpha or 1) - (_wh.beat or 0) * _vV * 0.4 - _vX * 0.3, 0, 1)
	end
	if _vS.orbiter then
		local _wj = _vW.orbiter
		local _wk = _vS.t * (_wj.speed or 0.25)
		local _wl, _wm = math.cos(_wk) * (_wj.rx or 0.44), math.sin(_wk) * (_wj.ry or 0.11)
		local _wn = math.rad(_wj.tilt or -14)
		local _wo, _wp = _wl * math.cos(_wn) - _wm * math.sin(_wn), _wl * math.sin(_wn) + _wm * math.cos(_wn)
		_vS.orbiter.Position = UDim2.fromScale(0.5 + _wo, 0.5 + _wp)
		_vS.orbiter.ZIndex = math.sin(_wk) > 0 and 7 or 1
		
		local _wq = (_wj.size or 0.06) * (1 + math.sin(_wk) * 0.15)
		_vS.orbiter.Size = UDim2.fromScale(_wq, _wq)
	end
	if _vS.jets then
		for _wr, _ws in _vS.jets do
			local _wt = 0.012 * (1 + _vV * 0.8 + _vX * 1.5) * (0.85 + 0.15 * math.sin(_vU * 7))
			_ws.Size = UDim2.fromScale(_wt, 0.42 * (1 + _vX * 0.25))
			_ws.BackgroundTransparency = math.clamp(0.35 - _vV * 0.25 - _vX * 0.3, 0, 1)
		end
	end
	if _vS.specks then
		local _wu = math.rad(-8)
		for _wv, _ww in _vS.specks do
			
			_ww.a += _vT * 0.35 / math.max(0.05, _ww.r) ^ 1.5 * (1 + _vX * 2)
			_ww.r -= _vT * 0.012 * (1 + _vX * 3)
			if _ww.r < 0.075 then
				_ww.r = 0.3 + math.random() * 0.14
				_ww.a = math.random() * math.pi * 2
			end
			local _wx, _wy = math.cos(_ww.a) * _ww.r, math.sin(_ww.a) * _ww.r * 0.27
			local _wz, _wA = _wx * math.cos(_wu) - _wy * math.sin(_wu), _wx * math.sin(_wu) + _wy * math.cos(_wu)
			_ww.f.Position = UDim2.fromScale(0.5 + _wz, 0.5 + _wA)
			_ww.f.ZIndex = math.sin(_ww.a) > 0 and 5 or 1
			local _wB = math.clamp((_ww.r - 0.075) / 0.06, 0, 1) * math.clamp((0.44 - _ww.r) / 0.08, 0, 1)
			_ww.f.BackgroundTransparency = 1 - _wB * 0.9
		end
	end
end

local function _wC(_wD, _wE)
	local _wF = _wE.img and _ee.image(_wE.img)
	if _wF then
		return _ee.makeAnimatedBody(_wD, _wE, _wF)
	end	local _wG = _tW(string.char(66,105,108,108,98,111,97,114,100,71,117,105), _wD.anchor, {
		Name = string.char(76,121,114,105,99,115,51,68,95,66,111,100,121), Adornee = _wD.anchor, LightInfluence = 0, AlwaysOnTop = false, ResetOnSpawn = false,
		Size = UDim2.fromScale(1, 1), ClipsDescendants = false, MaxDistance = 1e6,
	})
	local _wH = 0.5
	
	local _wI = _uD(_wG, UDim2.fromScale(_wH * 1.9, _wH * 1.9), nil, _wE.glow or _wE.c1, 0.94, 1)
	_uD(_wI, UDim2.fromScale(0.8, 0.8), nil, _wE.glow or _wE.c1, 0.9, 1)
	_uD(_wI, UDim2.fromScale(0.64, 0.64), nil, _wE.glow or _wE.c1, 0.82, 1)
	if _wE.kind == string.char(104,111,108,101) then
		
		_uT(_wG, _wE.c1, _wH * 2.1, 0.26, 0.035, 0.15)
		_uT(_wG, _wE.c2, _wH * 1.7, 0.26, 0.018, 0.1)
		local _wJ = _uD(_wG, UDim2.fromScale(_wH, _wH), nil, _bF(0, 0, 0), 0, 3)
		local _wK = Instance.new(string.char(85,73,83,116,114,111,107,101))
		_wK.Color, _wK.Thickness, _wK.Transparency = _wE.c2, 4, 0.1
		_wK.Parent = _wJ
	elseif _wE.kind == string.char(114,101,116,114,111) then
		
		local _wL = _uD(_wG, UDim2.fromScale(_wH * 1.4, _wH * 1.4), nil, _dJ, 0, 3)
		_uM(_wL, 90, _wE.c1, _wE.c2, NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.52, 0),
			NumberSequenceKeypoint.new(0.521, 1), NumberSequenceKeypoint.new(0.55, 1), NumberSequenceKeypoint.new(0.551, 0),
			NumberSequenceKeypoint.new(0.63, 0), NumberSequenceKeypoint.new(0.631, 1), NumberSequenceKeypoint.new(0.67, 1), NumberSequenceKeypoint.new(0.671, 0),
			NumberSequenceKeypoint.new(0.74, 0), NumberSequenceKeypoint.new(0.741, 1), NumberSequenceKeypoint.new(0.79, 1), NumberSequenceKeypoint.new(0.791, 0),
			NumberSequenceKeypoint.new(0.85, 0), NumberSequenceKeypoint.new(0.851, 1), NumberSequenceKeypoint.new(0.91, 1), NumberSequenceKeypoint.new(0.911, 0),
			NumberSequenceKeypoint.new(1, 0),
		}))
	else
		
		local _wM = _uD(_wG, UDim2.fromScale(_wH, _wH), nil, _dJ, 0, 3)
		_uM(_wM, _wE.kind == string.char(115,117,110) and 90 or 35, _wE.c1, _wE.c2)
		if _wE.kind ~= string.char(115,117,110) then
			
			local _wN = _uD(_wM, UDim2.fromScale(1, 1), nil, _bF(0, 0, 0), 0, 4)
			_uM(_wN, 35, _dJ, _dJ, NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 0.9), NumberSequenceKeypoint.new(1, 0.25) }))
		end
		if _wE.craters then
			for _wO = 1, 5 do
				local _wP = 0.1 + (_wO % 3) * 0.06
				_uD(_wM, UDim2.fromScale(_wP, _wP), UDim2.fromScale(0.25 + (_wO * 0.37) % 0.55, 0.25 + (_wO * 0.23) % 0.5), _bF(0, 0, 0), 0.88, 3)
			end
		end
		if _wE.ring then
			_uT(_wG, _wE.ring, _wH * 2, 0.22, 0.028, 0.2)
			_uT(_wG, _wE.ring, _wH * 1.72, 0.22, 0.016, 0.45)
		end
	end
	return { gui = _wG, def = _wE, glow = _wI }
end
local function _wQ(_wR, _wS)
	local _wT = _tW(string.char(80,97,114,116), _eA, {
		Name = string.char(76,121,114,105,99,115,51,68,95,71,114,105,100), Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
		Transparency = 1, Size = Vector3.new(480, 0.05, 480), CFrame = CFrame.new(0, -10000, 0),
	})
	local _wU = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
	_wU.Face = Enum.NormalId.Top
	_wU.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_wU.CanvasSize = Vector2.new(2400, 2400)
	_wU.LightInfluence = 0
	_wU.Brightness = 1.3
	_wU.MaxDistance = 2000
	_wU.Parent = _wT
	local _wV = 30
	for _wW = 0, _wV do
		for _wX, _wY in { true, false } do
			local _wZ = Instance.new(string.char(70,114,97,109,101))
			_wZ.BorderSizePixel = 0
			_wZ.BackgroundColor3 = _wS
			if _wY then
				_wZ.Size = UDim2.new(0, 2, 1, 0)
				_wZ.Position = UDim2.new(_wW / _wV, -1, 0, 0)
			else
				_wZ.Size = UDim2.new(1, 0, 0, 2)
				_wZ.Position = UDim2.new(0, 0, _wW / _wV, -1)
			end
			_uM(_wZ, _wY and 90 or 0, _wS, _wS, NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.45), NumberSequenceKeypoint.new(0.7, 0.45), NumberSequenceKeypoint.new(1, 1),
			}))
			_wZ.Parent = _wU
		end
	end
	return { part = _wT, cell = 480 / _wV }
end

local _xa = {
	lanterns = { count = 64, up = 2.2, size = { 1.7, 2.8 }, sway = 0.6 },
	hearts = { count = 54, up = 1.6, size = { 1.6, 2.6 }, sway = 1, glyphs = { string.char(226,153,165) } },
	notes = { count = 56, up = -2.4, size = { 1.8, 2.8 }, sway = 0.8, glyphs = { string.char(226,153,170), string.char(226,153,171), string.char(226,153,169), string.char(226,153,172) } },
	jellies = { count = 46, up = 0.8, size = { 1.8, 3.4 }, sway = 0.5 },
}
local function _xb(_xc, _xd, _xe)
	local _xf = _xa[_xd]
	if not _xf then
		return
	end
	for _xg = 1, _xf.count do
		local _xh = _tW(string.char(66,105,108,108,98,111,97,114,100,71,117,105), _xc.anchor, {
			Name = string.char(76,121,114,105,99,115,51,68,95,70,108,111,97,116), Adornee = _xc.anchor, LightInfluence = 0, AlwaysOnTop = false, ResetOnSpawn = false,
			Size = UDim2.fromScale(2, 2), MaxDistance = 400,
		})
		local _xi = _xe[(_xg - 1) % #_xe + 1]
		local _xj
		if _xf.glyphs then
			_xj = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
			_xj.BackgroundTransparency = 1
			_xj.Size = UDim2.fromScale(1, 1)
			_xj.Text = _xf.glyphs[(_xg - 1) % #_xf.glyphs + 1]
			_xj.TextScaled = true
			_xj.TextColor3 = _xi
			_xj.TextStrokeTransparency = 0.6
			_xj.TextStrokeColor3 = _xi
			_xj.Font = Enum.Font.GothamBold
			_xj.Parent = _xh
		elseif _xd == string.char(108,97,110,116,101,114,110,115) then
			
			_xj = Instance.new(string.char(70,114,97,109,101))
			_xj.AnchorPoint = Vector2.new(0.5, 0.5)
			_xj.Position = UDim2.fromScale(0.5, 0.5)
			_xj.Size = UDim2.fromScale(0.62, 0.9)
			_xj.BackgroundColor3 = _dJ
			_xj.BorderSizePixel = 0
			_xj.Parent = _xh
			local _xk = Instance.new(string.char(85,73,67,111,114,110,101,114))
			_xk.CornerRadius = UDim.new(0.3, 0)
			_xk.Parent = _xj
			_uM(_xj, 90, _xi, _xi:Lerp(_bF(120, 30, 0), 0.5))
			_uD(_xj, UDim2.fromScale(0.5, 0.4), UDim2.fromScale(0.5, 0.45), _bF(255, 250, 220), 0.3, 2)
			_uD(_xh, UDim2.fromScale(1.3, 1.3), nil, _xi, 0.94, 0)
			_uD(_xh, UDim2.fromScale(0.95, 0.95), nil, _xi, 0.9, 0)
		else
			
			_xj = _uD(_xh, UDim2.fromScale(0.7, 0.7), nil, _dJ, 0.15, 2)
			_uM(_xj, 90, _dJ, _xi)
			_uD(_xh, UDim2.fromScale(1.3, 1.3), nil, _xi, 0.93, 1)
		end
		local _xl = _xf.size[1] + math.random() * (_xf.size[2] - _xf.size[1])
		_xh.Size = UDim2.fromScale(_xl, _xl)
		table.insert(_xc.floaters, { gui = _xh, def = _xf, pos = nil, phase = math.random() * 10, speed = 0.6 + math.random() * 0.8 })
	end
end

local function _xm(_xn, _xo, _xp, _xq)
	local _xr = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
	_xr.Parent = _xn.rig
	local _xs = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
	_xs.Parent = _xn.rig
	local _xt = Instance.new(string.char(66,101,97,109))
	_xt.Attachment0, _xt.Attachment1 = _xr, _xs
	_xt.FaceCamera = true
	_xt.LightEmission = 1
	_xt.LightInfluence = 0
	_xt.Width0, _xt.Width1 = _xp, _xq
	_xt.Color = ColorSequence.new(_xo)
	_xt.Enabled = false
	_xt.Parent = _xn.rig
	return { a0 = _xr, a1 = _xs, beam = _xt }
end

function _ee.buildSet(_xu)
	if not (_xu.bodies or _xu.grid or _xu.meteors or _xu.floaters or _xu.bolts or _xu.searchlights or _xu.clouds) then
		return
	end
	local _xv = workspace.CurrentCamera
	local _xw = _xv and _xv.CFrame.LookVector or Vector3.new(0, 0, -1)
	local _xx = { bodies = {}, floaters = {}, meteors = {}, bolts = {}, lights = {}, p = _xu, baseYaw = math.atan2(-_xw.X, -_xw.Z) }
	_ee.set = _xx
	_xx.anchor = _tW(string.char(80,97,114,116), _eA, {
		Name = string.char(76,121,114,105,99,115,51,68,95,83,107,121,65,110,99,104,111,114), Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
		Transparency = 1, Size = Vector3.one, CFrame = CFrame.new(),
	})
	_xx.rig = _tW(string.char(80,97,114,116), _eA, {
		Name = string.char(76,121,114,105,99,115,51,68,95,83,107,121,82,105,103), Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
		Transparency = 1, Size = Vector3.one, CFrame = CFrame.new(),
	})
	for _xy, _xz in _xu.bodies or {} do
		local _xA = _wC(_xx, _xz)
		table.insert(_xx.bodies, _xA)
		
		if _xz.shafts then
			_xA.shafts = {}
			for _xB = 1, 3 do
				local _xC = _xm(_xx, _xz.glow or _xz.c1, 46, 12)
				_xC.beam.Segments = 2
				_xC.beam.Brightness = 1.2
				_xC.beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.88), NumberSequenceKeypoint.new(0.85, 0.9), NumberSequenceKeypoint.new(1, 1) })
				_xC.beam.Enabled = true
				_xC.phase = _xB * 2.1
				_xA.shafts[_xB] = _xC
			end
		end
		
		if _xz.petals then
			local _xD = _tW(string.char(80,97,114,116), _eA, {
				Name = string.char(76,121,114,105,99,115,51,68,95,77,111,111,110,80,101,116,97,108,115), Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
				Transparency = 1, Size = Vector3.new(70, 1, 50), CFrame = CFrame.new(0, -10000, 0),
			})
			local _xE = Instance.new(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114))
			_xE.Shape = Enum.ParticleEmitterShape.Box
			_xE.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			_xE.Texture = _ee.image(string.char(112,101,116,97,108)) or string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,112,97,114,116,105,99,108,101,115,47,115,109,111,107,101,95,109,97,105,110,46,100,100,115)
			_xE.Color = ColorSequence.new(_dJ, _bF(255, 225, 238))
			_xE.LightEmission = 0.25
			_xE.LightInfluence = 0
			_xE.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.38), NumberSequenceKeypoint.new(1, 0.3) })
			_xE.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.08, 0.05), NumberSequenceKeypoint.new(0.85, 0.1), NumberSequenceKeypoint.new(1, 1) })
			_xE.Lifetime = NumberRange.new(9, 14)
			_xE.Speed = NumberRange.new(1.5, 3.5)
			_xE.SpreadAngle = Vector2.new(50, 50)
			_xE.Rotation = NumberRange.new(0, 360)
			_xE.RotSpeed = NumberRange.new(-140, 140)
			_xE.Drag = 0.4
			_xE.Rate = 0
			_xE.Parent = _xD
			_xA.petals = { part = _xD, emitter = _xE }
		end
	end
	if _xu.grid then
		_xx.grid = _wQ(_xx, _xu.grid)
	end
	if _xu.floaters then
		_xb(_xx, _xu.floaters, _xu.floatColors or { _xu.accent })
	end
	if _xu.meteors then
		for _xF = 1, 5 do
			local _xG = _xm(_xx, _dJ, 2.4, 0)
			_xG.beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
			_xG.beam.Color = ColorSequence.new(_dJ, _xu.accent)
			_xG.t0 = -1
			_xx.meteors[_xF] = _xG
		end
		_xx.nextMeteor = os.clock() + 1
	end
	if _xu.bolts then
		for _xH = 1, 8 do
			local _xI = _xm(_xx, _xu.bolts, 1.6, 1.6)
			_xI.beam.Brightness = 6
			_xx.bolts[_xH] = _xI
		end
		_xx.boltUntil = 0
		_xx.lastFlashAt = _ee.nextFlash
	end
	if _xu.searchlights then
		for _xJ = 1, 4 do
			local _xK = _xm(_xx, _xu.searchlights[(_xJ - 1) % #_xu.searchlights + 1], 5, 46)
			_xK.beam.Brightness = 1.6
			_xK.beam.Segments = 2
			_xK.beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.75, 0.8), NumberSequenceKeypoint.new(1, 1) })
			_xK.beam.Enabled = true
			_xK.phase = _xJ * 1.7
			_xx.lights[_xJ] = _xK
		end
	end
	if _xu.clouds then
		
		local _xL = workspace.Terrain:FindFirstChildOfClass(string.char(67,108,111,117,100,115))
		if _xL then
			_xx.cloudSaved = { obj = _xL, Cover = _xL.Cover, Density = _xL.Density, Color = _xL.Color, Enabled = _xL.Enabled }
		else
			_xL = _tW(string.char(67,108,111,117,100,115), workspace.Terrain, { Name = string.char(76,121,114,105,99,115,51,68,95,67,108,111,117,100,115) })
		end
		pcall(function()
			_xL.Enabled = true
			_xL.Cover = _xu.clouds.cover
			_xL.Density = _xu.clouds.density
			_xL.Color = _xu.clouds.color
		end)
	end
end

function _ee.clearSet()
	local _xM = _ee.set
	_ee.set = nil
	local _xN = _xM and _xM.cloudSaved
	if _xN and _xN.obj.Parent then
		pcall(function()
			_xN.obj.Cover, _xN.obj.Density, _xN.obj.Color, _xN.obj.Enabled = _xN.Cover, _xN.Density, _xN.Color, _xN.Enabled
		end)
	end
end

local function _xO(_xP, _xQ)
	local _xR = math.cos(math.rad(_xQ))
	return Vector3.new(-math.sin(_xP) * _xR, math.sin(math.rad(_xQ)), -math.cos(_xP) * _xR)
end

function _ee.updateSet(_xS, _xT, _xU)
	local _xV = _ee.set
	local _xW = workspace.CurrentCamera
	if not _xV or not _xW then
		return
	end
	local _xX = _xV.p
	local _xY = _xW.CFrame.Position
	
	local _xZ = 900
	for _ya, _yb in _xV.bodies do
		local _yc = _yb.def
		local _yd = _xO(_xV.baseYaw + math.rad(_yc.yaw or 0), _yc.pitch or 20)
		local _ye = 1 + (_yc.pulse and _xU * 0.04 or 0)
		_yb.gui.StudsOffsetWorldSpace = _xY + _yd * _xZ
		_yb.dir = _yd
		local _yf = Vector3.new(_yd.X, 0, _yd.Z)
		_yf = _yf.Magnitude > 1e-3 and _yf.Unit or Vector3.new(0, 0, -1)
		local _yg = Vector3.new(-_yf.Z, 0, _yf.X)
		if _yb.shafts then
			local _yh = _dX.feetY and _dX.feetY() or (_xY.Y - 5)
			for _yi, _yj in _yb.shafts do
				local _yk = math.sin(_xT * 0.25 + _yj.phase) * 10
				_yj.a0.WorldPosition = _xY + _yd * 320
				_yj.a1.WorldPosition = Vector3.new(_xY.X, _yh, _xY.Z) + _yf * (18 + _yi * 14) + _yg * ((_yi - 2) * 16 + _yk)
				_yj.beam.Brightness = 1.1 + _xU * 0.6
			end
		end
		if _yb.petals then
			_yb.petals.part.CFrame = CFrame.new(_xY + _yf * 30 + Vector3.new(0, 26, 0))
			_yb.petals.emitter.Acceleration = -_yf * 1.4 + Vector3.new(0, -0.9, 0) + _yg * math.sin(_xT * 0.3) * 0.6
			_yb.petals.emitter.Rate = (_dO.skyParticles and 34 * _dO.particleRate or 0)
		end		if _yb.image then
			
			local _yl = 2 * _xZ * math.tan(math.rad(_yc.span or 30) / 2)
			_yb.gui.Size = UDim2.fromScale(_yl * _ye, _yl * _ye)
			_yb.gui.Brightness = (_yc.brightness or 1.15) + (_yc.pulse and _xU * 0.35 or 0) + _ee.kick * 0.8
			_ee.animateBody(_yb, _xS, _xT, _xU)
		else
			local _ym = 2 * _xZ * math.tan(math.rad(_yc.size or 12) / 2) * 2
			_yb.gui.Size = UDim2.fromScale(_ym * _ye, _ym * _ye)
			_yb.glow.BackgroundTransparency = 0.94 - _xU * 0.04
		end
	end
	
	if _xV.grid then
		local _yn = _xV.grid
		local _yo = _dX.feetY and _dX.feetY() or (_xY.Y - 5)
		local _yp = (_xT * 6) % _yn.cell
		_yn.part.CFrame = CFrame.new(math.floor(_xY.X / _yn.cell) * _yn.cell, _yo + 0.04, math.floor(_xY.Z / _yn.cell) * _yn.cell + _yp)
	end
	
	for _yq, _yr in _xV.floaters do
		local _ys = _yr.def
		if not _yr.pos or (_yr.pos - _xY).Magnitude > 90 or (_ys.up > 0 and _yr.pos.Y > _xY.Y + 42) or (_ys.up < 0 and _yr.pos.Y < _xY.Y - 12) then
			
			local _yt = _xW.CFrame.LookVector
			local _yu = math.atan2(_yt.Z, _yt.X)
			local _yv = math.random() < 0.75 and (_yu + (math.random() - 0.5) * 2.2) or (math.random() * math.pi * 2)
			local _yw = 22 + math.random() * 55
			local _yx = _ys.up > 0 and (_xY.Y - 1 + math.random() * (_yr.pos and 6 or 40)) or (_xY.Y + 30 + math.random() * (_yr.pos and 10 or 30))
			_yr.pos = Vector3.new(_xY.X + math.cos(_yv) * _yw, _yx, _xY.Z + math.sin(_yv) * _yw)
		end
		local _yy = math.sin(_xT * 0.8 + _yr.phase) * _ys.sway
		_yr.pos += Vector3.new(_yy * _xS, _ys.up * _yr.speed * _xS * (1 + _xU * 0.6), math.cos(_xT * 0.6 + _yr.phase) * _ys.sway * _xS)
		_yr.gui.StudsOffsetWorldSpace = _yr.pos
	end
	
	if #_xV.meteors > 0 then
		if _xT >= _xV.nextMeteor or (_xV.meteorBurst or 0) > 0 then
			if (_xV.meteorBurst or 0) > 0 then
				_xV.meteorBurst -= 1
			end
			_xV.nextMeteor = _xT + (_xX.meteors == string.char(108,111,116,115) and 0.35 or 1.4) + math.random() * (_xX.meteors == string.char(108,111,116,115) and 0.9 or 3)
			for _yz, _yA in _xV.meteors do
				if _yA.t0 < 0 then
					local _yB = _xV.baseYaw + (math.random() - 0.5) * math.pi * 1.4
					_yA.start = _xY + _xO(_yB, 25 + math.random() * 35) * 600
					local _yC = Vector3.new(math.cos(_yB), 0, -math.sin(_yB)) * (math.random() < 0.5 and -1 or 1)
					_yA.vel = (_yC + Vector3.new(0, -0.45, 0)).Unit * (420 + math.random() * 260)
					_yA.t0 = _xT
					_yA.life = 0.7 + math.random() * 0.5
					_yA.beam.Enabled = true
					break
				end
			end
		end
		for _yD, _yE in _xV.meteors do
			if _yE.t0 >= 0 then
				local _yF = _xT - _yE.t0
				if _yF > _yE.life then
					_yE.t0 = -1
					_yE.beam.Enabled = false
				else
					local _yG = _yE.start + _yE.vel * _yF
					_yE.a0.WorldPosition = _yG
					_yE.a1.WorldPosition = _yG - _yE.vel * math.min(_yF, 0.18)
					_yE.beam.Brightness = 4 * (1 - _yF / _yE.life)
				end
			end
		end
	end
	
	if #_xV.bolts > 0 then
		if _ee.nextFlash ~= _xV.lastFlashAt then
			_xV.lastFlashAt = _ee.nextFlash
			_xV.boltUntil = _xT + 0.22
			local _yH = _xV.baseYaw + (math.random() - 0.5) * math.pi
			local _yI = _xY + _xO(_yH, 40) * 500
			local _yJ = (_yI.Y - _xY.Y + 20) / #_xV.bolts
			for _yK, _yL in _xV.bolts do
				local _yM = _yI + Vector3.new((math.random() - 0.5) * 50, -_yJ, (math.random() - 0.5) * 50)
				_yL.a0.WorldPosition = _yI
				_yL.a1.WorldPosition = _yM
				_yL.beam.Enabled = true
				_yI = _yM
			end
		elseif _xT > _xV.boltUntil and _xV.bolts[1].beam.Enabled then
			for _yN, _yO in _xV.bolts do
				_yO.beam.Enabled = false
			end
		end
	end
	
	for _yP, _yQ in _xV.lights do
		local _yR = (_yP - 2.5) * 140
		local _yS = _xO(_xV.baseYaw, 0)
		local _yT = Vector3.new(-_yS.Z, 0, _yS.X)
		local _yU = _xY + _yS * 320 + _yT * _yR - Vector3.new(0, 40, 0)
		local _yV = _yU + Vector3.new(0, 420, 0) + _yT * math.sin(_xT * 0.5 + _yQ.phase) * 220 + _yS * math.cos(_xT * 0.4 + _yQ.phase) * 120
		_yQ.a0.WorldPosition = _yU
		_yQ.a1.WorldPosition = _yV
		_yQ.beam.Brightness = 1.4 + _xU * 2
	end
end

local _yW = 0
function _ee.update(_yX, _yY)
	local _yZ = _tK[_dO.sky]
	if not _yZ or _dO.sky == string.char(79,102,102) or not _ee.saved then
		return
	end
	_yW += _yX
	if _yW > 1 then
		
		_yW = 0
		if math.abs(_n.ClockTime - _yZ.clock) > 0.05 then
			pcall(function()
				_n.ClockTime = _yZ.clock
			end)
		end
	end
	local _za = if _dO.skyBeat then _dZ.beat else 0
	_ee.updateSet(_yX, _yY, _za)
	local _zb = _ee.rig
	local _zc = workspace.CurrentCamera
	if _zb and _zc then
		local _zd = _zc.CFrame.Position
		_zb.CFrame = CFrame.new(_zd.X, _zd.Y + 280, _zd.Z)
		for _ze, _zf in _ee.beams do
			_zf.beam.CurveSize0 = math.sin(_yY * 0.25 + _zf.phase) * 140
			_zf.beam.CurveSize1 = math.cos(_yY * 0.21 + _zf.phase) * 140
			_zf.beam.Brightness = 2 + _za * 2.5
		end
	end
	if _zc and #_ee.emitters > 0 then
		local _zg = _zc.CFrame.Position
		local _zh = if _dO.skyParticles then _dO.particleRate else 0
		for _zi, _zj in _ee.emitters do
			_zj.part.CFrame = CFrame.new(_zg + _zj.offset)
			local _zk = _zj.rate * _zh
			if _zj.emitter.Rate ~= _zk then
				_zj.emitter.Rate = _zk
			end
		end
	end
	
	if _yZ.lightning and _yY >= _ee.nextFlash then
		_ee.flash = 1
		_ee.nextFlash = _yY + 4 + math.random() * 9
	end
	_ee.flash *= math.exp(-_yX * 9)
	local _zl = _ee.tint
	if _zl and _zl.Parent then
		_zl.Brightness = _ee.flash * 0.55 + _za * 0.05
	end
end
end


function _eg.colors()
	if _dO.coverColors and _ek.c1 then
		return _ek.c1, _ek.c2 or _ek.c1
	end
	if _dO.matchSky then
		local _zm = _tK[_dO.sky]
		local _zn = (_zm and _zm.accent) or _n.OutdoorAmbient:Lerp(_dJ, 0.65)
		return _zn, _zn:Lerp(_dJ, 0.45)
	end
	return _dO.textColor, _dO.color2
end

function _eg.apply(_zo)
	local _zp = _dw[_zo]
	if not _zp then
		return
	end
	_ex(string.char(102,111,110,116), _zp.font)
	_ex(string.char(116,101,120,116,67,111,108,111,114), _zp.color)
	_ex(string.char(117,115,101,71,114,97,100,105,101,110,116), _zp.color2 ~= nil)
	if _zp.color2 then
		_ex(string.char(99,111,108,111,114,50), _zp.color2)
	end
	_ex(string.char(111,117,116,108,105,110,101), _zp.outline ~= nil)
	if _zp.outline then
		_ex(string.char(111,117,116,108,105,110,101,67,111,108,111,114), _zp.outline)
	end
	_ex(string.char(103,108,111,119), _zp.glow == true)
	_ex(string.char(115,104,97,100,111,119,67,111,108,111,114), _zp.shadow or _bF(12, 12, 18))
	_ex(string.char(115,104,97,100,111,119,79,102,102,115,101,116), _zp.shadowOffset or 4)
	_ex(string.char(116,101,120,116,84,114,97,110,115,112,97,114,101,110,99,121), _zp.transparency or 0)
	_ex(string.char(114,97,105,110,98,111,119), _zp.rainbow == true)
	_ex(string.char(115,104,105,109,109,101,114), _zp.shimmer == true)
	_ex(string.char(119,111,98,98,108,101), _zp.wobble == true)
	_ex(string.char(104,105,103,104,108,105,103,104,116,83,117,110,103), _zp.highlight ~= nil)
	if _zp.highlight then
		_ex(string.char(104,105,103,104,108,105,103,104,116,67,111,108,111,114), _zp.highlight)
	end
	_ex(string.char(108,111,111,107), _zo)
end







do
local _zq = {}
local _zr = {}
local _zs = {}
local _zt = { eye = nil, dir = nil, camDir = nil }
local _zu = nil

local function _zv(_zw)
	local _zx = _zw.LookVector
	local _zy = Vector3.new(_zx.X, 0, _zx.Z)
	if _zy.Magnitude < 1e-3 then
		return Vector3.new(0, 0, -1)
	end
	return _zy.Unit
end

local function _zz()
	local _zA = _o.Character
	local _zB = _zA and _zA:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
	if _zB then
		_zu = _zB.CFrame
	end
	return _zu
end

function _zt.update(_zC, _zD)
	local _zE = _zz()
	local _zF = (_zE and _zE.Position or _zD.CFrame.Position) + _dI * 1.5
	_zt.eye = _zt.eye and _zt.eye:Lerp(_zF, 1 - math.exp(-8 * _zC)) or _zF
	local _zG = _zv(_zD.CFrame)
	_zt.camDir = _zG
	
	local _zH = math.asin(math.clamp(_zD.CFrame.LookVector.Y, -1, 1))
	_zt.pitch = _zt.pitch and _Z(_zt.pitch, _zH, 1 - math.exp(-5 * _zC)) or _zH
	
	
	_zt.camPos = _zD.CFrame.Position
	local _zI = math.atan2(-_zG.X, -_zG.Z)
	local _zJ = math.clamp(_zH * 0.6 + math.rad(26), math.rad(16), math.rad(78))
	if _zt.skyYaw == nil then
		_zt.skyYaw, _zt.skyTilt = _zI, _zJ
	else
		local _zK = 1 - math.exp(-2.2 * _zC)
		local _zL = (_zI - _zt.skyYaw + math.pi) % (2 * math.pi) - math.pi
		_zt.skyYaw += _zL * _zK
		_zt.skyTilt = _Z(_zt.skyTilt, _zJ, _zK)
	end
	if not _zt.dir then
		_zt.dir = _zG
	elseif _dO.followView then
		local _zM = _zt.dir:Lerp(_zG, 1 - math.exp(-4 * _zC))
		_zt.dir = _zM.Magnitude > 1e-3 and _zM.Unit or _zG
	end
end

function _dX.pinHere()
	local _zN = workspace.CurrentCamera
	if not _zN then
		return
	end
	local _zO = _zz()
	_dR.fixedEye = (_zO and _zO.Position or _zN.CFrame.Position) + _dI * 1.5
	_dR.fixedDir = _zv(_zN.CFrame)
	_eb.schedule()
end

local function _zP()
	if #_zq >= _dM then
		return nil
	end
	local _zQ = Instance.new(string.char(80,97,114,116))
	_zQ.Name = string.char(76,121,114,105,99,87,111,114,100)
	_zQ.Anchored = true
	_zQ.CanCollide = false
	_zQ.CanQuery = false
	_zQ.CanTouch = false
	_zQ.CastShadow = false
	_zQ.Transparency = 1
	_zQ.Size = Vector3.new(1, 1, 0.05)
	_zQ.CFrame = CFrame.new(0, -10000, 0)
	_zQ.Parent = _eA

	local _zR = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
	_zR.Face = Enum.NormalId.Front
	_zR.Adornee = _zQ
	_zR.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_zR.CanvasSize = Vector2.new(200, _dK)
	_zR.LightInfluence = 0
	_zR.AlwaysOnTop = false
	_zR.Enabled = false
	_zR.Parent = _zQ

	local function _zS(_zT)
		local _zU = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
		_zU.BackgroundTransparency = 1
		_zU.Size = UDim2.fromScale(1, 1)
		_zU.TextSize = _dL
		_zU.TextXAlignment = Enum.TextXAlignment.Center
		_zU.TextYAlignment = Enum.TextYAlignment.Center
		_zU.Text = ""
		_zU.ZIndex = _zT
		_zU.Parent = _zR
		return _zU
	end
	local _zV = _zS(1)
	local _zW = _zS(2)
	local _zX = Instance.new(string.char(85,73,83,116,114,111,107,101))
	_zX.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	_zX.LineJoinMode = Enum.LineJoinMode.Round
	_zX.Enabled = false
	_zX.Parent = _zW
	local _zY = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
	_zY.Rotation = 90
	_zY.Enabled = false
	_zY.Parent = _zW

	local _zZ = { part = _zQ, sg = _zR, label = _zW, shadow = _zV, stroke = _zX, grad = _zY, state = string.char(102,114,101,101), styleVer = -1, cw = 0 }
	table.insert(_zq, _zZ)
	return _zZ
end

local function _Aa()
	for _Ab, _Ac in _zq do
		if _Ac.state == string.char(102,114,101,101) then
			return _Ac
		end
	end
	local _Ad = _zP()
	if _Ad then
		return _Ad
	end
	local _Ae
	for _Af, _Ag in _zq do
		if _Ag.state == string.char(111,117,116) and (not _Ae or _Ag.tOut < _Ae.tOut) then
			_Ae = _Ag
		end
	end
	return _Ae
end

local function _Ah(_Ai)
	_Ai.state = string.char(102,114,101,101)
	_Ai.key = nil
	_Ai.spec = nil
	_Ai.sg.Enabled = false
	_Ai.part.CFrame = CFrame.new(0, -10000, 0)
	
	if _dX.depthHide then
		_dX.depthHide(_Ai)
	end
end


local _Aj = _dL / 76
local _Ak = Color3.fromRGB(205, 205, 215)
local function _Al(_Am)
	_Am.styleVer = _dS.version
	_Am.hl = nil
	_Am.hue = nil
	_Am.bad = nil
	_Am.singer = nil
	local _An = _dt(_dO.font)
	_Am.label.FontFace = _An
	_Am.shadow.FontFace = _An
	local _Ao, _Ap = _eg.colors()
	local _Aq = _Am.grad
	if _dO.shimmer then
		
		local _Ar = _dO.rainbow and _Ak or _Ao
		local _As = _dO.rainbow and _Ak or (_dO.useGradient and _Ap or _Ao)
		_Am.label.TextColor3 = _dO.rainbow and _Ao or _dJ
		_Aq.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, _Ar), ColorSequenceKeypoint.new(0.42, _Ar), ColorSequenceKeypoint.new(0.5, _dJ),
			ColorSequenceKeypoint.new(0.58, _As), ColorSequenceKeypoint.new(1, _As),
		})
		_Aq.Rotation = 20
		_Aq.Enabled = true
	elseif _dO.useGradient and not _dO.rainbow then
		_Am.label.TextColor3 = _dJ
		_Aq.Color = ColorSequence.new(_Ao, _Ap)
		_Aq.Rotation = 90
		_Aq.Offset = Vector2.zero
		_Aq.Enabled = true
	else
		_Am.label.TextColor3 = _Ao
		_Aq.Enabled = false
	end
	_Am.stroke.Enabled = _dO.outline or _dO.glow
	_Am.stroke.Color = _dO.outline and _dO.outlineColor or _Ao
	_Am.stroke.Thickness = (_dO.glow and math.max(7, _dO.outlineSize * 2) or _dO.outlineSize) * _Aj
	_Am.shadow.Visible = _dO.shadow
	_Am.shadow.TextColor3 = _dO.shadowColor
	_Am.shadow.Position = UDim2.fromOffset(_dO.shadowOffset * 0.6 * _Aj, _dO.shadowOffset * _Aj)
	_Am.sg.MaxDistance = if _dO.display == string.char(83,107,121,98,111,120) then 1e6 else _dO.maxDistance * ((_dO.display == string.char(83,107,121) or _dO.display == string.char(67,105,110,101,109,97)) and 4 or 1)
	_Am.measured = nil
end


local function _At(_Au, _Av, _Aw)
	
	if _Av.bad then
		if _Au.bad ~= true then
			_Au.bad = true
			_Au.hl = nil
			_Au.hue = nil
			_Au.grad.Enabled = false
			_Au.label.TextColor3 = _bJ.RED
			_Au.stroke.Color = _dO.outline and _bF(70, 0, 0) or _bJ.RED
		end
		return
	end
	if _Au.bad then
		_Al(_Au)
	end
	
	if _Av.singer and not _Av.hl then
		if _Au.singer ~= _Av.singer or _Au.hl then
			_Au.singer = _Av.singer
			_Au.hl = nil
			_Au.hue = nil
			_Au.grad.Enabled = false
			_Au.label.TextColor3 = _Av.singer
			if not _dO.outline then
				_Au.stroke.Color = _Av.singer
			end
		end
		return
	end
	if _Au.singer and not _Av.singer then
		_Al(_Au)
	end
	if _Av.hl then
		_Au.singer = nil
		if _Au.hl ~= true then
			_Au.hl = true
			_Au.hue = nil
			_Au.grad.Enabled = false
			_Au.label.TextColor3 = _dO.highlightColor
			if not _dO.outline then
				_Au.stroke.Color = _dO.highlightColor
			end
		end
		return
	end
	if _Au.hl then
		_Al(_Au)
	end
	if _dO.rainbow then
		local _Ax
			local _Ay = _dO.rainbowMode or string.char(70,108,111,119)
			if _Ay == string.char(66,121,32,108,105,110,101) then
				local _Az = _Av.lineRef
				_Ax = (_Aw * 0.05 + (_Az and _Az.s or 0) * 0.137) % 1
			elseif _Ay == string.char(66,121,32,119,111,114,100) then
				_Ax = (_Aw * 0.08 + (_Av.ci or 0) * 0.11) % 1
			else
				_Ax = (_Aw * 0.12 + (_Au.s or 0) * 0.012) % 1
			end
			_Ax = _bj(_Ax, 0.005)
		if _Au.hue ~= _Ax then
			_Au.hue = _Ax
			local _AA = Color3.fromHSV(_Ax, 0.6, 1)
			_Au.label.TextColor3 = _AA
			if not _dO.outline then
				_Au.stroke.Color = _AA
			end
		end
	end
	if _dO.shimmer then
		_Au.grad.Offset = Vector2.new(((_Aw * 0.45 + (_Au.s or 0) * 0.01) % 2.6) - 1.3, 0)
	end
end

local _AB = {}
local function _AC(_AD)
	local _AE = _AB[_AD]
	if not _AE then
		_AE = { s = 0, e = 0, text = _AD, words = _bB(_AD), isCard = true }
		_AB[_AD] = _AE
	end
	return _AE
end

local function _AF(_AG, _AH)
	local _AI, _AJ = math.cos(_AH), math.sin(_AH)
	return Vector3.new(_AG.X * _AI + _AG.Z * _AJ, 0, -_AG.X * _AJ + _AG.Z * _AI)
end


_dY.HOOKS = {
	yeah = true, yea = true, oh = true, ooh = true, oooh = true, woah = true, whoa = true, hey = true, ayy = true, ay = true,
	uh = true, huh = true, la = true, na = true, baby = true, go = true, yo = true, wow = true, ah = true, yah = true, skrt = true,
}


_dX.NOTE_INK = Color3.fromRGB(38, 34, 48)
_dX.notesWanted = {}
do
	local _AK = {}
	local _AL = { Color3.fromRGB(255, 236, 140), Color3.fromRGB(255, 190, 205), Color3.fromRGB(170, 230, 255), Color3.fromRGB(190, 245, 175), Color3.fromRGB(255, 205, 150) }
	local function _AM(_AN)
		local _AO = Instance.new(string.char(80,97,114,116))
		_AO.Name = string.char(76,121,114,105,99,78,111,116,101)
		_AO.Anchored, _AO.CanCollide, _AO.CanQuery, _AO.CanTouch, _AO.CastShadow = true, false, false, false, false
		_AO.Material = Enum.Material.SmoothPlastic
		local _AP = 0
		for _AQ = 1, #_AN do
			_AP = (_AP * 31 + _AN:byte(_AQ)) % 997
		end
		_AO.Color = _AL[_AP % #_AL + 1]
		_AO.Parent = _eA
		local _AR = Instance.new(string.char(80,97,114,116))
		_AR.Name = string.char(76,121,114,105,99,78,111,116,101,84,97,112,101)
		_AR.Anchored, _AR.CanCollide, _AR.CanQuery, _AR.CanTouch, _AR.CastShadow = true, false, false, false, false
		_AR.Material = Enum.Material.SmoothPlastic
		_AR.Color = Color3.fromRGB(245, 245, 235)
		_AR.Parent = _eA
		return { paper = _AO, tape = _AR }
	end
	function _dX.updateNotes()
		for _AS, _AT in _dX.notesWanted do
			local _AU = _AK[_AS] or _AM(_AS)
			_AK[_AS] = _AU
			
			local _AV = _X(_AT.age / 0.22) - 1
			local _AW = 1 + 0.3 * (1 - (1 + 2.70158 * _AV ^ 3 + 1.70158 * _AV ^ 2))
			local _AX, _AY = _AT.w * _AW, _AT.h * _AW
			
			local _AZ = (1 - _AT.f) ^ 1.5
			local _Ba = _AT.frame.plane * CFrame.new(0, _AY / 2, 0.07) * CFrame.Angles(_AZ * 1.4, 0, 0) * CFrame.new(0, -_AY / 2 - _AZ * _AY * 0.8, 0)
			_AU.paper.Size = Vector3.new(_AX, _AY, 0.04)
			_AU.paper.CFrame = _Ba
			_AU.paper.Transparency = 1 - _X(_AT.f * 3) + (_AT.age < 0 and 1 or 0)
			_AU.tape.Size = Vector3.new(_AX * 0.32, _AY * 0.16, 0.02)
			_AU.tape.CFrame = _Ba * CFrame.new(0, _AY / 2 - _AY * 0.03, -0.03) * CFrame.Angles(0, 0, 0.05)
			_AU.tape.Transparency = math.max(0.35, _AU.paper.Transparency)
		end
		for _Bb, _Bc in _AK do
			if not _dX.notesWanted[_Bb] then
				_Bc.paper:Destroy()
				_Bc.tape:Destroy()
				_AK[_Bb] = nil
			end
		end
	end
end

local function _Bd(_Be, _Bf)
	local _Bg = _dO.display
	local _Bh, _Bi, _Bj = _dO.distance, _dO.textSize, _dO.height
	local _Bk = false
	if _Bg == string.char(83,107,121) then
		_Bh, _Bi = _dO.distance * 2.4, _dO.textSize * 3
		
		
		
		local _Bl = math.atan2(math.max(_dO.skyAltitude, 1), _Bh)
		local _Bm = math.rad(16)
		if _dO.followView and _zt.pitch then
			_Bm = math.max(_Bm, _zt.pitch + math.rad(18))
		end
		_Bj = _Bh * math.tan(math.min(_Bl, _Bm))
	elseif _Bg == string.char(65,98,111,118,101,32,80,108,97,121,101,114) then
		_Bh, _Bi, _Bj = math.max(6, _dO.distance * 0.3), _dO.textSize * 0.55, _dO.height + 2
	elseif _Bg == string.char(87,97,108,108) then
		_Bk = true
	elseif _Bg == string.char(67,105,110,101,109,97) then
		_Bh, _Bi, _Bj, _Bk = _dO.distance * 3.2, _dO.textSize * 2.2, _dO.height + _dO.textSize * 2.5, true
	elseif _Bg == string.char(79,114,98,105,116) then
		_Bf = _AF(_Bf, os.clock() * 0.12)
	elseif _Bg == string.char(72,101,108,105,120) then
		_Bh = math.max(8, _dO.distance * 0.7)
	elseif _Bg == string.char(83,104,111,117,108,100,101,114) then
		_Bh, _Bi, _Bj = 4, _dO.textSize * 0.32, 0.2
		_Bf = _AF(_Bf, -0.75)
	end
	return { eye = _Be, dir = _Bf, R = _Bh, th = _Bi, baseY = _Be.Y + _Bj, flat = _Bk }
end




local _Bn = 500
local function _Bo()
	local _Bp = _zt.camPos or _zt.eye
	local _Bq = CFrame.new(_Bp) * CFrame.Angles(0, _zt.skyYaw or 0, 0) * CFrame.Angles(_zt.skyTilt or 0, 0, 0)
	return {
		eye = _Bp, dir = _zt.dir, R = _Bn, th = _Bn * 0.08 * _dO.textSize, baseY = _Bp.Y, cf = _Bq,
	}
end



local _Br = { Surface = true, [string.char(65,110,103,108,101,100,32,83,117,114,102,97,99,101)] = true, Ground = true, [string.char(78,101,111,110,32,83,105,103,110)] = true, [string.char(80,97,112,101,114,32,78,111,116,101,115)] = true }
do
	local _Bs = RaycastParams.new()
	_Bs.FilterType = Enum.RaycastFilterType.Exclude
	_Bs.IgnoreWater = true
	local function _Bt(_Bu, _Bv)
		local _Bw = { _eA }
		if _o.Character then
			table.insert(_Bw, _o.Character)
		end
		for _Bx, _By in _e:GetPlayers() do
			if _By ~= _o and _By.Character then
				table.insert(_Bw, _By.Character)
			end
		end
		for _Bz = 1, 6 do
			_Bs.FilterDescendantsInstances = _Bw
			local _BA = workspace:Raycast(_Bu, _Bv, _Bs)
			if not _BA then
				return nil
			end
			local _BB = _BA.Instance
			
			if _BB:IsA(string.char(66,97,115,101,80,97,114,116)) and (_BB.Transparency > 0.55 or (not _BB.CanCollide and _BB.Transparency > 0.2)) then
				table.insert(_Bw, _BB)
			else
				return _BA
			end
		end
		return nil
	end
	function _dX.surfaceFrame(_BC)
		local _BD = workspace.CurrentCamera
		local _BE = _BD.CFrame.Position
		local _BF = _BD.CFrame.LookVector
		local _BG = Vector3.new(_BF.X, 0, _BF.Z)
		_BG = _BG.Magnitude > 1e-3 and _BG.Unit or Vector3.new(0, 0, -1)
		local _BH, _BI
		if _BC == string.char(71,114,111,117,110,100) then
			local _BJ = _dX.feetY() or (_zt.eye.Y - 5)
			local _BK = Vector3.new(_zt.eye.X, _BJ, _zt.eye.Z) + _BG * math.max(8, _dO.distance * 0.8)
			local _BL = _Bt(_BK + Vector3.new(0, 10, 0), Vector3.new(0, -40, 0))
			_BH, _BI = _BL and _BL.Position or _BK, _BL and _BL.Normal or _dI
		else
			local _BM = _Bt(_BE, _BF * 180)
			if _BM then
				_BH, _BI = _BM.Position, _BM.Normal
			else
				
				_BH, _BI = _BE + _BF * _dO.distance * 1.6, -_BF
			end
		end
		local _BN = (_BH - _BE).Magnitude
		local _BO = _dO.textSize * math.clamp(_BN / math.max(_dO.distance, 1), 0.45, 2.6)
		if _BC ~= string.char(71,114,111,117,110,100) and math.abs(_BI.Y) <= 0.7 then
			
			
			local _BP = _Bt(_BH + _BI * 0.6 + _dI * 0.5, Vector3.new(0, -60, 0))
			if _BP then
				local _BQ = _BP.Position.Y + _BO * 2
				if _BH.Y < _BQ then
					_BH = Vector3.new(_BH.X, _BQ, _BH.Z)
				end
			end
		end
		
		local _BR = math.abs(_BI.Y) > 0.7 and _BG or _dI
		local _BS = _BI
		local _BT = 0.12
		if _BC == string.char(65,110,103,108,101,100,32,83,117,114,102,97,99,101) then
			
			local _BU = (_BE - _BH).Unit
			_BS = (_BI + _BU).Unit
			_BT = _BO * 0.8
		end
		if _BC == string.char(80,97,112,101,114,32,78,111,116,101,115) then
			_BT = 0.16
		end
		local _BV = _BH + _BI * _BT
		local _BW = CFrame.lookAt(_BV, _BV + _BS, _BR)
		if _BC == string.char(80,97,112,101,114,32,78,111,116,101,115) then
			
			_BW *= CFrame.Angles(0, 0, (math.random() - 0.5) * 0.14)
		end
		return { eye = _BE, dir = _BG, R = math.max(_BN, 8), th = _BO, baseY = _BV.Y, plane = _BW, painted = true, note = _BC == string.char(80,97,112,101,114,32,78,111,116,101,115) }
	end
end


function _dX.ringFrame(_BX)
	local _BY = _dX.rootPos() or _zt.eye
	local _BZ = _dX.feetY() or (_BY.Y - 3)
	return {
		eye = Vector3.new(_BY.X, _BZ, _BY.Z), dir = _zt.dir, R = math.max(6, _dO.distance * 0.55), th = _dO.textSize * 0.7,
		baseY = _BZ, ring = true, a0 = _BX, painted = true,
	}
end
local function _Ca(_Cb)
	if _dO.display == string.char(83,107,121,98,111,120) then
		return _Bo()
	end
	if _dO.display == string.char(71,114,111,117,110,100,32,82,105,110,103) then
		local _Cc = _zs[_Cb]
		if not _Cc or not _Cc.a0 then
			local _Cd = _zt.camDir or _zt.dir
			local _Ce = Vector3.new(_Cd.X, 0, _Cd.Z)
			_Ce = _Ce.Magnitude > 1e-3 and _Ce.Unit or Vector3.new(0, 0, -1)
			_Cc = { a0 = math.atan2(_Ce.X, -_Ce.Z) }
			_zs[_Cb] = _Cc
		end
		return _dX.ringFrame(_Cc.a0)
	end
	if _Br[_dO.display] then
		local _Cf = _zs[_Cb]
		if not _Cf or not _Cf.painted then
			_Cf = _dX.surfaceFrame(_dO.display)
			_zs[_Cb] = _Cf
		end
		return _Cf
	end
	if _dO.display == string.char(70,105,120,101,100,32,87,111,114,108,100) and _dR.fixedEye then
		return _Bd(_dR.fixedEye, _dR.fixedDir)
	end
	if _dO.followView then
		return _Bd(_zt.eye, _zt.dir)
	end
	
	local _Cg = _zs[_Cb]
	if not _Cg then
		_Cg = { eye = _zt.eye, dir = _zt.camDir }
		_zs[_Cb] = _Cg
	end
	return _Bd(_Cg.eye, _Cg.dir)
end


do
	local _Ch, _Ci = -1, nil
	function _dX.feetY()
		local _Cj = os.clock()
		if _Cj - _Ch < 0.02 then
			return _Ci
		end
		_Ch = _Cj
		local _Ck = _o.Character
		local _Cl = _Ck and _Ck:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
		local _Cm = _Ck and _Ck:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
		if _Cl and _Cm then
			_Ci = _Cl.Position.Y - _Cl.Size.Y / 2 - _Cm.HipHeight
		else
			_Ci = nil
		end
		return _Ci
	end
	local _Cn, _Co = -1, nil
	function _dX.rootPos()
		local _Cp = os.clock()
		if _Cp - _Cn < 0.02 then
			return _Co
		end
		_Cn = _Cp
		local _Cq = _o.Character
		local _Cr = _Cq and _Cq:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
		_Co = _Cr and _Cr.Position or nil
		return _Co
	end
end

local function _Cs(_Ct, _Cu, _Cv)
	if _Ct.ring then
		local _Cw = math.max(2, _Ct.R + _Cv)
		local _Cx = _Ct.a0 + _Cu / _Cw
		return Vector3.new(_Ct.eye.X + math.sin(_Cx) * _Cw, _Ct.baseY + 0.08, _Ct.eye.Z - math.cos(_Cx) * _Cw)
	end
	if _Ct.plane then
		
		return _Ct.plane * Vector3.new(-_Cu, _Cv, 0)
	end
	if _Ct.cf then
		
		local _Cy = _Cu / _Ct.R
		return _Ct.cf * Vector3.new(math.sin(_Cy) * _Ct.R, _Cv, -math.cos(_Cy) * _Ct.R)
	end
	local _Cz = Vector3.new(_Ct.eye.X, _Ct.baseY, _Ct.eye.Z)
	if _Ct.flat then
		
		local _CA = Vector3.new(-_Ct.dir.Z, 0, _Ct.dir.X)
		return _Cz + _Ct.dir * _Ct.R + _CA * _Cu + _dI * _Cv
	end
	local _CB = _AF(_Ct.dir, -_Cu / _Ct.R)
	return _Cz + _CB * _Ct.R + _dI * _Cv
end




do
	local _CC = RaycastParams.new()
	_CC.FilterType = Enum.RaycastFilterType.Exclude
	_CC.IgnoreWater = true
	local _CD = {}
	local _CE = {}
	local _CF = nil
	local function _CG()
		local _CH = _o.Character
		if _CH ~= _CF then
			_CF = _CH
			table.clear(_CD)
			table.clear(_CE)
		end
		local _CI = { _eA }
		if _CH then
			table.insert(_CI, _CH)
		end
		for _CJ, _CK in _e:GetPlayers() do
			if _CK ~= _o and _CK.Character then
				table.insert(_CI, _CK.Character)
			end
		end
		for _CL, _CM in _CD do
			table.insert(_CI, _CM)
		end
		_CC.FilterDescendantsInstances = _CI
	end
	local _CN = -1
	function _dX.wallFit(_CO)
		local _CP = os.clock()
		if _CP - _CN > 0.5 then
			_CN = _CP
			_CG()
		end
		local _CQ = workspace.CurrentCamera
		if not _CQ then
			return 1, nil
		end
		local _CR = _CQ.CFrame.Position
		local _CS = _CO - _CR
		local _CT = _CS.Magnitude
		if _CT < 1 then
			return 1, _CR
		end
		for _CU = 1, 4 do
			local _CV = workspace:Raycast(_CR, _CS, _CC)
			if not _CV then
				return 1, _CR
			end
			local _CW = _CV.Instance
			
			if _CW:IsA(string.char(66,97,115,101,80,97,114,116)) and (_CW.Transparency > 0.55 or not _CW.CanCollide and _CW.Transparency > 0.2) then
				if not _CE[_CW] and #_CD < 300 then
					_CE[_CW] = true
					table.insert(_CD, _CW)
					_CN = -1
				end
				local _CX = (_CV.Position - _CR).Magnitude + 0.05
				_CR = _CR + _CS.Unit * _CX
				_CS = _CO - _CR
				if _CS.Magnitude < 0.5 then
					return 1, _CQ.CFrame.Position
				end
			else
				local _CY = _CQ.CFrame.Position
				local _CZ = (_CV.Position - _CY).Magnitude
				
				
				
				local _Da = math.min(1.2, _CZ * 0.5)
				return math.clamp((_CZ - _Da) / _CT, math.min(1, 0.4 / _CT), 1), _CY
			end
		end
		return 1, _CQ.CFrame.Position
	end
end



do
	local _Db = OverlapParams.new()
	_Db.FilterType = Enum.RaycastFilterType.Exclude
	_Db.MaxParts = 16
	local _Dc = -1
	function _dX.blockPush(_Dd, _De)
		local _Df = os.clock()
		if _Df - _Dc > 0.5 then
			_Dc = _Df
			local _Dg = { _eA }
			for _Dh, _Di in _e:GetPlayers() do
				if _Di.Character then
					table.insert(_Dg, _Di.Character)
				end
			end
			_Db.FilterDescendantsInstances = _Dg
		end
		local _Dj = Vector3.zero
		for _Dk, _Dl in workspace:GetPartBoundsInRadius(_Dd, _De, _Db) do
			if _Dl == workspace.Terrain or _Dl.Transparency > 0.55 or (not _Dl.CanCollide and _Dl.Transparency > 0.2) then
				continue
			end
			
			local _Dm, _Dn = _Dl.CFrame, _Dl.Size / 2
			local _Do = _Dm:PointToObjectSpace(_Dd)
			local _Dp = Vector3.new(math.clamp(_Do.X, -_Dn.X, _Dn.X), math.clamp(_Do.Y, -_Dn.Y, _Dn.Y), math.clamp(_Do.Z, -_Dn.Z, _Dn.Z))
			if _Dp == _Do then
				
				local _Dq, _Dr, _Ds = _Dn.X - math.abs(_Do.X), _Dn.Y - math.abs(_Do.Y), _Dn.Z - math.abs(_Do.Z)
				local _Dt
				if _Dq <= _Dr and _Dq <= _Ds then
					_Dt, _Dp = Vector3.new(_Do.X >= 0 and 1 or -1, 0, 0), Vector3.new((_Do.X >= 0 and 1 or -1) * (_Dn.X + _De), _Do.Y, _Do.Z)
				elseif _Dr <= _Ds then
					_Dt, _Dp = Vector3.new(0, _Do.Y >= 0 and 1 or -1, 0), Vector3.new(_Do.X, (_Do.Y >= 0 and 1 or -1) * (_Dn.Y + _De), _Do.Z)
				else
					_Dt, _Dp = Vector3.new(0, 0, _Do.Z >= 0 and 1 or -1), Vector3.new(_Do.X, _Do.Y, (_Do.Z >= 0 and 1 or -1) * (_Dn.Z + _De))
				end
				_Dj += _Dm:PointToWorldSpace(_Dp) - _Dd
			else
				local _Du = _Dd - _Dm:PointToWorldSpace(_Dp)
				local _Dv = _Du.Magnitude
				if _Dv < _De and _Dv > 1e-3 then
					_Dj += _Du.Unit * (_De - _Dv)
				end
			end
		end
		
		if _Dj.Magnitude > 40 then
			_Dj = _Dj.Unit * 40
		end
		return _Dj
	end
end

local function _Dw(_Dx, _Dy)
	if _Dx.ring then
		
		local _Dz = Vector3.new(_Dy.X - _Dx.eye.X, 0, _Dy.Z - _Dx.eye.Z)
		_Dz = _Dz.Magnitude > 1e-3 and _Dz.Unit or Vector3.new(0, 0, -1)
		return CFrame.lookAt(_Dy, _Dy + _dI, _Dz)
	end
	if _Dx.plane then
		return CFrame.new(_Dy) * _Dx.plane.Rotation
	end
	if _Dx.cf then
		return CFrame.lookAt(_Dy, _Dx.eye, _Dx.cf.UpVector)
	end
	if _Dx.flat then
		return CFrame.lookAt(_Dy, _Dy - _Dx.dir)
	end
	return CFrame.lookAt(_Dy, _Dx.eye)
end

local function _DA(_DB)
	_DB = _X(_DB)
	local _DC = 1.70158
	return 1 + (_DC + 1) * (_DB - 1) ^ 3 + _DC * (_DB - 1) ^ 2
end
local function _DD(_DE)
	_DE = _X(_DE)
	local _DF, _DG = 7.5625, 2.75
	if _DE < 1 / _DG then
		return _DF * _DE * _DE
	elseif _DE < 2 / _DG then
		_DE -= 1.5 / _DG
		return _DF * _DE * _DE + 0.75
	elseif _DE < 2.5 / _DG then
		_DE -= 2.25 / _DG
		return _DF * _DE * _DE + 0.9375
	end
	_DE -= 2.625 / _DG
	return _DF * _DE * _DE + 0.984375
end


local function _DH(_DI)
	local _DJ = {}
	if not _dO.lyricsEnabled or not _DI or not _dT.started or _dO.display == string.char(83,99,114,101,101,110) then
		return _DJ
	end
	local _DK = _DI.parsed.lines
	if #_DK == 0 then
		return _DJ
	end
	local _DL = _dW.time
	local _DM, _DN = _dW.index, _dW.lastPassed
	if _DM then
		table.insert(_DJ, { line = _DK[_DM], key = string.char(76) .. _DM, role = string.char(99,117,114,114,101,110,116), rank = 0 })
	elseif _DN then
		local _DO = _DK[_DN + 1]
		if _DO and _DO.s - _DL > 6 and _DL - _DK[_DN].e > 1.5 then
			table.insert(_DJ, { line = _AC(string.char(226,153,170,32,32,32,226,153,170,32,32,32,226,153,170)), key = string.char(71,65,80) .. _DN, role = string.char(99,117,114,114,101,110,116), rank = 0 })
		end
	end
	local _DP = _dO.display == string.char(84,114,97,105,108)
	local _DQ = (_dO.reveal == string.char(79,110,101,32,108,105,110,101) or _dO.reveal == string.char(79,110,101,32,119,111,114,100)) and 0 or (_DP and _dO.trailLength or 1)
	local _DR = _DP and math.max(_dO.linger, 8) or _dO.linger
	local _DS = _DM and (_DM - 1) or _DN
	local _DT = 0
	while _DS and _DS >= 1 and _DT < _DQ do
		local _DU = _DK[_DS]
		if _DL - _DU.e > _DR then
			break
		end
		_DT += 1
		table.insert(_DJ, { line = _DU, key = string.char(76) .. _DS, role = string.char(112,114,101,118), rank = _DT, linger = _DR })
		_DS -= 1
	end
	return _DJ
end

local function _DV(_DW, _DX, _DY, _DZ, _Ea)
	local _Eb = _DY * 0.3 * (_dO.wordGap or 1)
	local _Ec = {}
	local _Ed = { items = {}, width = 0 }
	for _Ee, _Ef in _DW do
		
		
		local _Eg = _ed.get(_cc.show(_DX[_Ef].text, _DX[_Ef].bad)) * _DY * (_Ea and _Ea(_Ef) or 1)
		if #_Ed.items > 0 and _Ed.width + _Eb + _Eg > _DZ then
			table.insert(_Ec, _Ed)
			_Ed = { items = {}, width = 0 }
		end
		if #_Ed.items > 0 then
			_Ed.width += _Eb
		end
		table.insert(_Ed.items, { i = _Ef, x = _Ed.width, w = _Eg })
		_Ed.width += _Eg
	end
	if #_Ed.items > 0 then
		table.insert(_Ec, _Ed)
	end
	return _Ec
end


local function _Eh(_Ei, _Ej)
	local _Ek = {}
	local _El = nil
	for _Em, _En in _Ei do
		local _Eo = _En.line
		local _Ep = _Eo.style or _dO.animation
		if _Ep == string.char(65,117,116,111,32,40,115,111,110,103,32,118,105,98,101,41) then
			_Ep = _dY.vibe(_dT.song())
		end
		local _Eq = _Ca(_En.key)
		local _Er = _Eq.th
		local _Es = _Er * 1.32
		local _Et = _Eo.words
		
		local _Eu = if _Eo.isCard then nil else _dY.times(_Eo)
		local _Ev = math.max(0.1, _dO.animSpeed)

		local _Ew = _dO.display
		local _Ex, _Ey, _Ez, _EA, _EB = 1, 0, 0, 1, nil
		local _EC = 1
		if _En.role == string.char(112,114,101,118) then
			
			
			local _ED = math.max(0.12, _En.linger / math.max(0.25, _dO.fadeSpeed))
			local _EE = _X(1 - (_Ej - _Eo.e) / _ED)
			_EC = _EE
			local _EF = _Ew == string.char(84,114,97,105,108) and 0.55 * 0.8 ^ (_En.rank - 1) or 0.38 * 0.7 ^ (_En.rank - 1)
			local _EG = _dO.exitStyle or string.char(65,117,116,111)
			if _EG == string.char(65,117,116,111) then
				if _Ep == string.char(82,97,112) then
					
					_EE = _X(1 - (_Ej - _Eo.e) / 0.3)
				elseif _Ep == string.char(66,97,108,108,97,100) then
					_EE = _X(1 - (_Ej - _Eo.e) / math.max(1.5, _En.linger * 1.6))
					
					_Ez = -_bf(1 - _EE) * _Er * 6
				end
				_Ex = _EF * _EE
				if _Ep == string.char(83,99,97,116,116,101,114) then
					_Ex = _X(1 - (_Ej - _Eo.e) / 0.6)
				end
				if _Ew == string.char(82,97,105,110) or _Ew == string.char(72,101,108,105,120) then
					
					_Ey = -_bf(1 - _EE) * _Es * 4
				else
					_Ey = (1 - _EE) * _Es * 0.6
				end
			else
				_Ex = _EF * _EE
				if _EG == string.char(73,110,115,116,97,110,116) then
					_Ex = (_Ej - _Eo.e) < 0.06 and _EF or 0
				elseif _EG == string.char(82,105,115,101) then
					_Ey = (1 - _EE) * _Es * 0.9
				elseif _EG == string.char(70,97,108,108) then
					_Ey = -(1 - _EE) * _Es * 1.4
				elseif _EG == string.char(68,114,105,102,116) then
					_Ez = -_bf(1 - _EE) * _Er * 7
				elseif _EG == string.char(83,104,114,105,110,107) then
					_EA = 0.12 + 0.88 * _EE
				elseif _EG == string.char(68,105,115,115,111,108,118,101) then
					_EB = _EE
				end
				
			end
			if _Ex < 0.01 then
				continue
			end
		end

		local _EH = _Ep == string.char(87,104,111,108,101,32,108,105,110,101) or _Ep == string.char(82,38,66)
		local _EI = _dO.reveal == string.char(79,110,101,32,119,111,114,100) and _En.role == string.char(99,117,114,114,101,110,116) and _Eu ~= nil and not _Eo.isCard
		local _EJ = _EI and math.max(1, (_dY.currentWord(_Eo, _Ej))) or 0
		local _EK = {}
		for _EL = 1, #_Et do
			local _EM
			if _EI then
				_EM = _EL == _EJ
			else
				_EM = _En.role ~= string.char(99,117,114,114,101,110,116) or _EH or _Eo.isCard or _Ej >= _Eu[_EL][1] - 0.05
			end
			if _EM then
				table.insert(_EK, _EL)
			end
		end
		if #_EK == 0 then
			continue
		end

		local _EN = 0
		if _Eu and _En.role == string.char(99,117,114,114,101,110,116) then
			_EN = _dY.currentWord(_Eo, _Ej)
			
			local _EO = _Eo.s .. string.char(58) .. _EN
			if _EN > 0 and _dZ.lastWordKey ~= _EO then
				_dZ.lastWordKey = _EO
				_dZ.kick(_Eo, _EN)
			end
		end
		local _EP = (_dO.chorusBoost and _Eo.chorus and not _Eo.isCard) and 1.18 or 1

		local function _EQ(_ER, _ES, _ET, _EU)
			local _EV
			if _Eo.isCard then
				_EV = (_En.cardStart or 0) + (_ER - 1) * 0.06
			elseif _EH then
				_EV = _Eo.s + (_ER - 1) * 0.035
			else
				_EV = _Eu[_ER][1] - 0.05
			end
			local _EW = (_Ep == string.char(82,97,112) and 0.09) or (_Ep == string.char(66,97,108,108,97,100) and 0.95) or (_Ep == string.char(80,111,112) and 0.45) or 0.34
			local _EX = if _Eo.isCard then 1 else _X((_Ej - _EV) / (_EW / _Ev))
			local _EY = _bd(_EX)
			local _EZ = _EY * _Ex
			local _Fa = 1
			local _Fb, _Fc, _Fd, _Fe, _Ff = 0, 0, 0, 0, -1
			if _EX < 1 then
				if _Ep == string.char(84,121,112,101,119,114,105,116,101,114) then
					_EZ = _X(_EX * 4) * _Ex
					local _Fg = 0.35
					if _Eu and _Eu[_ER] then
						_Fg = math.clamp(_Eu[_ER][2] - _Eu[_ER][1], 0.12, 0.6)
					end
					local _Fh = _X((_Ej - _EV) / (_Fg / _Ev))
					if _Fh < 1 then
						local _Fi = utf8.len(_Et[_ER].text) or #_Et[_ER].text
						_Ff = math.max(1, math.ceil(_Fi * _Fh))
					end
				elseif _Ep == string.char(80,111,112) then
					
					_Fa = 0.55 + 0.45 * _DA(_EX)
					_Fb = -_Er * 0.35 * (1 - _EY)
					_EZ = _X(_EX * 2.2) * _Ex
				elseif _Ep == string.char(82,97,112) then
					
					_Fc = _Er * 1.6 * (1 - _EY)
					_Fa = 1.18 - 0.18 * _EY
				elseif _Ep == string.char(82,38,66) then
					_Fa = 1 + 0.1 * (1 - _EY)
				elseif _Ep == string.char(66,97,108,108,97,100) then
					
					_EZ = (_EX ^ 1.6) * _Ex
					_Fc = -_Er * 0.9 * (1 - _EY)
					_Fb = _Er * 0.12 * (1 - _EY)
				elseif _Ep == string.char(66,111,117,110,99,101) then
					_Fb = _Er * 2.6 * (1 - _DD(_EX))
					_EZ = _X(_EX * 3) * _Ex
				elseif _Ep == string.char(90,111,111,109) then
					_Fa = 1 + 2.4 * (1 - _EY) ^ 2
				elseif _Ep == string.char(83,112,105,110) then
					_Fd = (1 - _DA(_EX)) * math.pi * 2
					_Fa = 1 + _dO.popScale * 0.3 * (1 - _EY)
				elseif _Ep == string.char(71,108,105,116,99,104) then
					local _Fj = (1 - _EX) * _Er * 0.7
					_Fc = (math.random() - 0.5) * _Fj
					_Fb = (math.random() - 0.5) * _Fj * 0.6
					if math.random() < 0.35 then
						_EZ *= 0.2
					end
				elseif _Ep == string.char(82,111,99,107) then
					
					_Fa = 1 + 0.45 * (1 - _EY)
					_Fc = (math.random() - 0.5) * _Er * 0.22 * (1 - _EX)
					_Fb = -_Er * 0.18 * (1 - _EY)
					_EZ = _X(_EX * 3) * _Ex
				else
					_Fa = 1 + _dO.popScale * 0.45 * (1 - _DA(_EX))
				end
			end
			if _Ew == string.char(82,97,105,110) and _EX < 1 and not _Eo.isCard then
				_Fb += _Er * 7 * (1 - _EY) ^ 2
			end
			if _Ew == string.char(78,101,111,110,32,83,105,103,110) and not _Eo.isCard then
				
				local _Fk = utf8.len(_Et[_ER].text) or #_Et[_ER].text
				local _Fl = _X((_Ej - _EV) / (math.max(0.2, _Fk * 0.065) / _Ev))
				_Fa, _Fb, _Fc, _Fd = 1, 0, 0, 0
				_EZ = (_Ej >= _EV and 1 or 0) * _Ex
				_Ff = _Fl < 1 and math.max(1, math.ceil(_Fk * _Fl)) or -1
				local _Fm = os.clock()
				if math.noise(_Fm * 5, _ER * 1.3, _Eo.s) > 0.42 or (_Ej - _EV < 0.35 and math.noise(_Fm * 30, _ER) > 0.1) then
					_EZ *= 0.22
				end
			end
			if _EH and (_dO.karaokeDim or _Ep == string.char(82,38,66)) and _En.role == string.char(99,117,114,114,101,110,116) and _Eu and _Ej < _Eu[_ER][1] then
				_EZ *= 0.42
			end
			local _Fn = os.clock()
			if _Ep == string.char(87,97,118,101) then
				_Fb += math.sin(_Fn * 3 - _ER * 0.7) * _Er * 0.14
			end
			if _dO.wobble then
				_Fb += math.sin(_Fn * 1.7 + _ER * 0.9) * _Er * 0.06
				_Fe = math.sin(_Fn * 1.3 + _ER * 1.7) * 0.06
			end
			if _En.role == string.char(99,117,114,114,101,110,116) and _ER == _EN and _dO.beatPulse then
				_Fa *= 1 + _dZ.beat * 0.1 * _dO.beatStrength
			end
			if _dO.musicReactive and _En.role == string.char(99,117,114,114,101,110,116) then
				
				_Fa *= 1 + (_dZ.level * 0.05 + (_ER == _EN and _dZ.beat * 0.14 or 0)) * _dO.beatStrength
				if _dZ.drop > 0.05 then
					_Fb += math.sin(_Fn * 40 + _ER) * _Er * 0.05 * _dZ.drop * _dO.beatStrength
				end
			end
			if _EB ~= nil then
				local _Fo = utf8.len(_Et[_ER].text) or #_Et[_ER].text
				_Ff = math.max(0, math.floor(_Fo * _EB + 0.5))
			end
			local _Fp = _Et[_ER]
			if _Fp.bad == nil then
				_Fp.bad = _bJ.isBad(_Fp.text)
			end
			if _dO.emphasis and not _Eo.isCard then
				
				if _Fp.emph == nil then
					local _Fq = _Fp.text:gsub(string.char(91,37,112,37,115,93), "")
					local _Fr = _Fq:lower()
					local _Fs = 0
					for _Ft, _Fu in _Et do
						if _Fu.text:gsub(string.char(91,37,112,37,115,93), ""):lower() == _Fr then
							_Fs += 1
						end
					end
					_Fp.emph = (#_Fq >= 2 and _Fq:upper() == _Fq and _Fr ~= _Fq) or _dY.HOOKS[_Fr] == true or _Fs >= 3 or _Fp.text:find(string.char(33)) ~= nil
				end
				if _Fp.emph then
					local _Fv = _Ej - _EV
					if _Fv > -0.05 and _Fv < 0.7 then
						local _Fw = 1 - _X(_Fv / 0.7)
						_Fa *= 1 + 0.32 * _Fw * _Fw
						_Fb += math.sin(_Fn * 52 + _ER) * _Er * 0.07 * _Fw
						_Fe += math.sin(_Fn * 41 + _ER * 2) * 0.12 * _Fw
					end
					_Fa *= 1.06
				end
			end
			local _Fx = _dO.adlibStyle and _Fp.adlib and not _Eo.isCard
			if _Fx then
				
				_EZ *= 0.55
				_Fb -= _Er * 0.18
			end
			local _Fy = false
			if _dO.highlightSung and _En.role == string.char(99,117,114,114,101,110,116) and _Eu and _Eu[_ER] then
				_Fy = if _EH then _Ej >= _Eu[_ER][1] else _ER == _EN
			end
			_EU *= _EP * (_Fx and 0.66 or 1)
			_Fa *= _EU
			_Fa *= _EA
			local _Fz = _cc.show(_Et[_ER].text, _Fp.bad)
			for _FA = 1, (_Ew == string.char(83,117,114,114,111,117,110,100) and _dO.surroundCount or 1) do
				local _FB = _Eq
				if _FA > 1 then
					_FB = { eye = _Eq.eye, dir = _AF(_Eq.dir, (_FA - 1) / _dO.surroundCount * math.pi * 2), R = _Eq.R, th = _Eq.th, baseY = _Eq.baseY, flat = _Eq.flat }
				end
				local _FC = _En.key .. string.char(58) .. _ER .. string.char(35) .. _FA
				_Ek[_FC] = {
					key = _FC, text = _Fz, frame = _FB, s = _ES, y = _ET + _Ey, th = _Er * _EU,
					alpha = _EZ, scale = _Fa / _EU, dy = _Fb, ds = _Fc + _Ez, spin = _Fd, roll = _Fe, vis = _Ff, hl = _Fy, bad = _Fp.bad,
					glow = (_EP > 1 and _En.role == string.char(99,117,114,114,101,110,116)) or _Ew == string.char(78,101,111,110,32,83,105,103,110), lineRef = _Eo, ci = _ER,
					singer = _Eq.note and _dX.NOTE_INK or (_dO.duetColors and _Eo.singerColor or nil),
				}
			end
			
			if _En.role == string.char(112,114,101,118) and _Ep == string.char(66,97,108,108,97,100) and _dO.balladEcho and not _Eq.plane and not _Eq.ring and _dZ.quality >= 1 then
				for _FD = 1, 2 do
					local _FE = 1 + 0.16 * _FD
					local _FF = table.clone(_Eq)
					_FF.R = _Eq.R * _FE
					local _FG = _En.key .. string.char(58) .. _ER .. string.char(35,101) .. _FD
					_Ek[_FG] = {
						key = _FG, text = _Fz, frame = _FF, s = _ES * _FE, y = (_ET + _Ey) * _FE + _Er * 0.25 * _FD, th = _Er * _EU * _FE,
						alpha = _EZ * 0.42 / _FD, scale = _Fa / _EU, dy = _Fb, ds = (_Fc + _Ez) * (1 + 0.9 * _FD) - _Er * 0.6 * _FD,
						spin = _Fd, roll = _Fe, vis = _Ff, hl = false, bad = _Fp.bad, glow = false, lineRef = _Eo,
					}
				end
			end
		end

		if _Ew == string.char(72,101,108,105,120) and _Ep ~= string.char(83,99,97,116,116,101,114) then
			
			local _FH = _Er * 0.35
			local _FI, _FJ = {}, 0
			for _FK, _FL in _EK do
				local _FM = _ed.get(_cc.show(_Et[_FL].text, _Et[_FL].bad)) * _Er
				_FI[_FL] = _FJ + _FM / 2
				_FJ += _FM + _FH
			end
			local _FN = _EK[#_EK]
			if _EN > 0 and _FI[_EN] then
				_FN = _EN
			end
			local _FO = _FI[_FN]
			for _FP, _FQ in _EK do
				local _FR = _FI[_FQ] - _FO
				_EQ(_FQ, _FR, _FR / _Eq.R * _Es * 0.9, 1)
			end
		elseif _Ep == string.char(83,99,97,116,116,101,114) then
			local _FS = (#_Eo.text * 131 + math.floor(_Eo.s * 10)) % 100000
			for _FT, _FU in _EK do
				local _FV = Random.new(_FS + _FU * 7919)
				local _FW = _FV:NextNumber(-0.5, 0.5) * _Eq.R * 1.1
				local _FX = _FV:NextNumber(-1.4, 1.4) * _Es
				_EQ(_FU, _FW, _FX, _FV:NextNumber(0.65, 1.7))
			end
		else
			local _FZ = _DV(_EK, _Et, _Er, math.min(_Eq.R * 1.3, _Er * 24) * (_dO.lineWidth or 1), function(_FY)
				return _EP * ((_dO.adlibStyle and _Et[_FY].adlib and not _Eo.isCard) and 0.66 or 1)
			end)
			local _Ga = #_FZ
			local _Gb
			if _En.role == string.char(99,117,114,114,101,110,116) then
				_Gb = 0
				_El = (_Ga - 1) / 2 * _Es
			else
				
				_El = _El or 0
				_Gb = _El + _Es * 0.95 + (_Ga - 1) / 2 * _Es
				_El = _Gb + (_Ga - 1) / 2 * _Es
				if _Eq.painted and not _Eq.ring then
					
					_Gb = 0
				end
			end
			for _Gc, _Gd in _FZ do
				local _Ge = _Gb + ((_Ga - 1) / 2 - (_Gc - 1)) * _Es
				for _Gf, _Gg in _Gd.items do
					_EQ(_Gg.i, _Gg.x + _Gg.w / 2 - _Gd.width / 2, _Ge, 1)
				end
			end
			if _Eq.note then
				local _Gh = 0
				for _Gi, _Gj in _FZ do
					_Gh = math.max(_Gh, _Gj.width)
				end
				
				local _Gk = _ed.get(_cc.show(_Eo.text or "", false)) * _Er
				_dX.notesWanted[_En.key] = { frame = _Eq, w = math.max(_Gh, math.min(_Gk, _Er * 18)) + _Er * 1.4, h = _Ga * _Es + _Er * 1.1, f = _EC, age = _Ej - _Eo.s }
			end
		end
	end
	return _Ek
end



local _Gl = { LAYERS = 7 }
do
	local _Gm = Color3.new(0, 0, 0)
	local _Gn = CFrame.new(0, -10000, 0)
	local function _Go(_Gp)
		_Gp.layers = {}
		for _Gq = 1, _Gl.LAYERS do
			local _Gr = Instance.new(string.char(80,97,114,116))
			_Gr.Name = string.char(76,121,114,105,99,68,101,112,116,104)
			_Gr.Anchored, _Gr.CanCollide, _Gr.CanQuery, _Gr.CanTouch, _Gr.CastShadow = true, false, false, false, false
			_Gr.Transparency = 1
			_Gr.Size = Vector3.new(1, 1, 0.05)
			_Gr.CFrame = _Gn
			_Gr.Parent = _eA
			local _Gs = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
			_Gs.Face = Enum.NormalId.Front
			_Gs.Adornee = _Gr
			_Gs.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
			_Gs.CanvasSize = Vector2.new(200, _dK)
			_Gs.LightInfluence = 0
			_Gs.Enabled = false
			_Gs.Parent = _Gr
			local _Gt = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
			_Gt.BackgroundTransparency = 1
			_Gt.Size = UDim2.fromScale(1, 1)
			_Gt.TextSize = _dL
			_Gt.Text = ""
			_Gt.Parent = _Gs
			_Gp.layers[_Gq] = { part = _Gr, sg = _Gs, label = _Gt }
		end
	end
	function _Gl.hide(_Gu)
		if _Gu.layers and _Gu.layersOn then
			_Gu.layersOn = false
			for _Gv, _Gw in _Gu.layers do
				_Gw.sg.Enabled = false
				_Gw.part.CFrame = _Gn
			end
		end
	end
	function _Gl.sync(_Gx, _Gy)
		if not _Gx.layers then
			_Go(_Gx)
		end
		_Gx.layersOn = true
		local _Gz = _Gx.label
		local _GA = _Gx.part.Size
		
	local _GB = (_dZ.quality or 1) < 0.6 and 3 or _Gl.LAYERS
	local _GC = _GA.Y * _dO.depth3D / _GB
		
		local _GD = _Gz.TextColor3
		if _Gx.grad.Enabled or _GD == _dJ then
			_GD = (_eg.colors())
		end
		local _GE = _dS.version
		for _GF, _GG in _Gx.layers do
			if _GF > _GB then
				if _GG.sg.Enabled then
					_GG.sg.Enabled = false
					_GG.part.CFrame = _Gn
				end
				continue
			end
			if _GG.size ~= _GA then
				_GG.size = _GA
				_GG.part.Size = _GA
			end
			_GG.part.CFrame = _Gy * CFrame.new(0, 0, _GC * _GF)
			if _GG.text ~= _Gx.text then
				_GG.text = _Gx.text
				_GG.label.Text = _Gx.text or ""
			end
			if _GG.style ~= _GE then
				_GG.style = _GE
				_GG.label.FontFace = _Gz.FontFace
				_GG.sg.MaxDistance = _Gx.sg.MaxDistance
			end
			if _GG.canvas ~= _Gx.sg.CanvasSize then
				_GG.canvas = _Gx.sg.CanvasSize
				_GG.sg.CanvasSize = _GG.canvas
			end
			_GG.label.MaxVisibleGraphemes = _Gz.MaxVisibleGraphemes
			_GG.label.TextColor3 = _GD:Lerp(_Gm, 0.35 + 0.4 * _GF / _GB)
			_GG.label.TextTransparency = _Gz.TextTransparency
			if not _GG.sg.Enabled then
				_GG.sg.Enabled = true
			end
		end
	end
end

_dX.depthHide = _Gl.hide

local function _GH(_GI, _GJ, _GK)
	if _GI.styleVer ~= _dS.version then
		_Al(_GI)
	end
	if _GI.text ~= _GJ.text then
		_GI.text = _GJ.text
		_GI.label.Text = _GJ.text
		_GI.shadow.Text = _GJ.text
		_GI.measured = nil
	end
	local _GL = _ed.get(_GJ.text)
	if _GI.measured ~= _GL then
		_GI.measured = _GL
		_GI.cw = math.ceil(_GL * _dL + _dL * 0.5)
		_GI.sg.CanvasSize = Vector2.new(_GI.cw, _dK)
	end
	
	if _GI.s == nil then
		_GI.s, _GI.y = _GJ.s, _GJ.y
	else
		local _GM = 1 - math.exp(-10 * _GK)
		_GI.s = _Z(_GI.s, _GJ.s, _GM)
		_GI.y = _Z(_GI.y, _GJ.y, _GM)
	end
	local _GN = _GJ.frame
	local _GO = _Cs(_GN, _GI.s + (_GJ.ds or 0), _GI.y + (_GJ.dy or 0))
	local _GP = _GJ.th * _dK / _dL * _GJ.scale
	local _GQ = _GP * _GI.cw / _dK
	local _GR = Vector3.new(_GQ, _GP, 0.05)
	if _GI.size ~= _GR then
		_GI.size = _GR
		_GI.part.Size = _GR
	end
	if _dO.aboveGround and not _GN.painted then
		
		local _GS = _dX.feetY()
		if _GS and _GO.Y - _GP / 2 < _GS then
			_GO = Vector3.new(_GO.X, _GS + _GP / 2, _GO.Z)
		end
	end
	if _GN.plane and _dO.text3D and _dO.display ~= string.char(83,99,114,101,101,110) then
		
		_GO += _GN.plane.LookVector * (_GP * _dO.depth3D + 0.05)
	end
	local _GT = _dO.dodgeBlocks and not _GN.painted
	if _dO.reactToYou or _GT then
		
		local _GU = _dO.reactToYou and _dX.rootPos()
		local _GV = Vector3.zero
		if _GT then
			
			local _GW = os.clock()
			if not _GI.blockAt or _GW - _GI.blockAt > 0.12 then
				_GI.blockAt = _GW
				_GI.blockPush = _dX.blockPush(_GO, math.max(1, _GP * 0.55, _GQ * 0.3))
			end
			_GV += _GI.blockPush or Vector3.zero
		end
		if _GU then
			local _GX = Vector3.new(_GO.X - _GU.X, 0, _GO.Z - _GU.Z)
			local _GY = math.max(3.2, _GP * 1.4)
			local _GZ = _GX.Magnitude
			if _GZ < _GY and math.abs(_GO.Y - _GU.Y) < _GY + 3 then
				local _Ha = _GZ > 0.05 and _GX.Unit or Vector3.new(1, 0, 0)
				_GV += _Ha * (_GY - _GZ) * 1.6 + _dI * (_GY - _GZ) * 0.5
			end
		end
		local _Hb = _GI.push or Vector3.zero
		_Hb = _Hb:Lerp(_GV, 1 - math.exp(-(_GV.Magnitude > _Hb.Magnitude and 14 or 3) * _GK))
		_GI.push = _Hb.Magnitude > 0.01 and _Hb or nil
		if _GI.push then
			_GO += _GI.push
		end
	elseif _GI.push then
		_GI.push = nil
	end
	local _Hc = nil
	if _dO.avoidWalls and not _GN.painted then
		local _Hd, _He = _dX.wallFit(_GO)
		
		local _Hf = _GI.wallF or 1
		_Hf = _Hd < _Hf and _Z(_Hf, _Hd, 1 - math.exp(-30 * _GK)) or _Z(_Hf, _Hd, 1 - math.exp(-6 * _GK))
		if math.abs(_Hf - _Hd) < 0.002 then
			_Hf = _Hd
		end
		_GI.wallF = _Hf
		if _Hf < 0.999 and _He then
			_GO = _He + (_GO - _He) * _Hf
			local _Hg = Vector3.new(_GQ * _Hf, _GP * _Hf, 0.05)
			if _GI.size ~= _Hg then
				_GI.size = _Hg
				_GI.part.Size = _Hg
			end
			_Hc = _He
		end
	elseif _GI.wallF then
		_GI.wallF = nil
	end
	local _Hh = _Hc and CFrame.lookAt(_GO, _Hc, _GN.cf and _GN.cf.UpVector or _dI) or _Dw(_GN, _GO)
	if (_GJ.spin or 0) ~= 0 or (_GJ.roll or 0) ~= 0 then
		
		_Hh *= CFrame.Angles(0, _GN.painted and 0 or (_GJ.spin or 0), _GJ.roll or 0)
	end
	if _GI.push and _dO.reactToYou and not _GN.painted then
		local _Hi = _GI.push - (_GI.blockPush or Vector3.zero)
		if _Hi.Magnitude > 0.05 then
			_Hh *= CFrame.Angles(-math.min(0.9, _Hi.Magnitude * 0.22), 0, 0)
		end
	end
	if (_dO.textTilt or 0) ~= 0 and not _GN.painted then
		_Hh *= CFrame.Angles(math.rad(_dO.textTilt), 0, 0)
	end
	_GI.part.CFrame = _Hh
	local _Hj = _GJ.vis or -1
	if _GI.vis ~= _Hj then
		_GI.vis = _Hj
		_GI.label.MaxVisibleGraphemes = _Hj
		_GI.shadow.MaxVisibleGraphemes = _Hj
	end
	_At(_GI, _GJ, os.clock())

	local _Hk = _bj(_GJ.alpha * _GI.fade, 0.01)
	
	local _Hl = 1
	if _dO.glow then
		_Hl = _bj(math.min(1, 0.55 + (_GJ.glow and 0.35 or 0) + (_dO.musicReactive and _dZ.beat * 0.3 * _dO.beatStrength or 0)), 0.05)
	end
	if _GI.alpha ~= _Hk or _GI.glowAmt ~= _Hl then
		_GI.alpha = _Hk
		_GI.glowAmt = _Hl
		local _Hm = 1 - _dO.textTransparency
		_GI.label.TextTransparency = 1 - _Hk * _Hm
		_GI.shadow.TextTransparency = 1 - _Hk * 0.45
		_GI.stroke.Transparency = 1 - _Hk * _Hl
	end
	if not _GI.sg.Enabled then
		_GI.sg.Enabled = true
	end
	if _dO.text3D and _dO.display ~= string.char(83,99,114,101,101,110) then
		_Gl.sync(_GI, _GI.part.CFrame)
	else
		_Gl.hide(_GI)
	end
end

function _dX.update(_Hn, _Ho)
	local _Hp = workspace.CurrentCamera
	if not _Hp then
		return
	end
	_zt.update(_Hn, _Hp)
	if _dO.display == string.char(70,105,120,101,100,32,87,111,114,108,100) and not _dR.fixedEye then
		_dX.pinHere()
	end
	local _Hq = _dT.song()
	local _Hr = _dW.jumped
	if _Hr then
		table.clear(_zs)
	end
	table.clear(_dX.notesWanted)
	local _Hs = _Eh(_DH(_Hq), _dW.time)
	_dX.updateNotes()

	for _Ht, _Hu in _zr do
		if not _Hs[_Ht] then
			_zr[_Ht] = nil
			if _Hr then
				_Ah(_Hu)
			else
				_Hu.state = string.char(111,117,116)
				_Hu.tOut = _Ho
			end
		end
	end
	for _Hv, _Hw in _Hs do
		local _Hx = _zr[_Hv]
		if not _Hx then
			_Hx = _Aa()
			if _Hx then
				if _Hx.state ~= string.char(102,114,101,101) then
					_Ah(_Hx)
				end
				_Hx.state = string.char(105,110)
				_Hx.key = _Hv
				_Hx.s, _Hx.y, _Hx.size, _Hx.alpha, _Hx.vis, _Hx.push, _Hx.blockAt, _Hx.blockPush = nil, nil, nil, nil, nil, nil, nil, nil
				_Hx.fade = 1
				_Hx.styleVer = -1
				_Hx.text = nil
				_zr[_Hv] = _Hx
			end
		end
		if _Hx then
			_Hx.spec = _Hw
			_Hx.fade = 1
			_GH(_Hx, _Hw, _Hn)
		end
	end
	for _Hy, _Hz in _zq do
		if _Hz.state == string.char(111,117,116) then
			local _HA = (_Ho - _Hz.tOut) / (0.35 / math.max(0.1, _dO.animSpeed))
			if _Hr or _HA >= 1 or not _Hz.spec then
				_Ah(_Hz)
			else
				_Hz.fade = 1 - _bf(_HA)
				_GH(_Hz, _Hz.spec, _Hn)
			end
		end
	end
end

function _dX.clearAll()
	table.clear(_dX.notesWanted)
	_dX.updateNotes()
	for _HB, _HC in _zr do
		_zr[_HB] = nil
		_Ah(_HC)
	end
	for _HD, _HE in _zq do
		_Ah(_HE)
	end
	table.clear(_zs)
end


do
local _HF = Instance.new(string.char(80,97,114,116))
_HF.Name = string.char(76,121,114,105,99,84,105,116,108,101,67,97,114,100)
_HF.Anchored = true
_HF.CanCollide = false
_HF.CanQuery = false
_HF.CanTouch = false
_HF.CastShadow = false
_HF.Transparency = 1
_HF.Size = Vector3.new(10, 3, 0.05)
_HF.CFrame = CFrame.new(0, -10000, 0)
_HF.Parent = _eA
local _HG = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
_HG.Face = Enum.NormalId.Front
_HG.Adornee = _HF
_HG.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
_HG.CanvasSize = Vector2.new(720, 220)
_HG.LightInfluence = 0
_HG.Enabled = false
_HG.Parent = _HF
local function _HH(_HI, _HJ, _HK, _HL)
	local _HM = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
	_HM.BackgroundTransparency = 1
	_HM.Position = UDim2.fromOffset(0, _HI)
	_HM.Size = UDim2.new(1, 0, 0, _HJ)
	_HM.TextSize = _HK
	_HM.TextXAlignment = Enum.TextXAlignment.Center
	_HM.TextColor3 = _dJ
	_HM.ZIndex = _HL or 2
	_HM.Parent = _HG
	return _HM
end
local _HN = _HH(6, 30, 20)
_HN.Text = string.char(78,32,79,32,87,32,32,32,80,32,76,32,65,32,89,32,73,32,78,32,71)
_HN.FontFace = _cO
local _HO = Instance.new(string.char(70,114,97,109,101))
_HO.BorderSizePixel = 0
_HO.AnchorPoint = Vector2.new(0.5, 0)
_HO.Position = UDim2.new(0.5, 0, 0, 46)
_HO.Size = UDim2.new(0.62, 0, 0, 2)
_HO.Parent = _HG
local _HP = _HH(52, 96, 74, 3)
local _HQ = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_HQ.Rotation = 90
_HQ.Parent = _HP
local _HR = _HO:Clone()
_HR.Position = UDim2.new(0.5, 0, 0, 152)
_HR.Parent = _HG
local _HS = _HH(160, 40, 28)
_HS.FontFace = _cN

local _HT = -1
function _dX.updateCard(_HU, _HV)
	local _HW = _dT.song()
	local _HX = _HW and _dO.titleCard and _dO.lyricsEnabled and _dO.display ~= string.char(83,99,114,101,101,110) and _dT.started
	local _HY = 0
	if _HX then
		local _HZ = _HW.parsed.lines
		local _Ia = _dW.time
		local _Ib = math.huge
		if #_HZ > 0 then
			_Ib = _HZ[1].s - 0.3
		end
		if _Ib < 1.4 then
			_HX = false
		else
			_HY = _bd(_Ia / 0.7) * _X((_Ib - _Ia) / 0.5)
		end
	end
	if not _HX or _HY <= 0.01 then
		if _HG.Enabled then
			_HG.Enabled = false
		end
		return
	end
	if _HT ~= _dS.version or _HP.Text ~= _HW.title then
		_HT = _dS.version
		local _Ic, _Id = _eg.colors()
		_HP.Text = _HW.title
		_HP.FontFace = _dt(_dO.font)
		_HP.TextColor3 = _dJ
		_HQ.Color = ColorSequence.new(_Ic, _dO.useGradient and _Id or _Ic)
		_HN.TextColor3 = _Ic:Lerp(_cJ.dim, 0.35)
		_HS.Text = _HW.artist
		_HS.TextColor3 = _Ic:Lerp(_dJ, 0.2)
		_HO.BackgroundColor3 = _Ic
		_HR.BackgroundColor3 = _Ic
		_HG.MaxDistance = if _dO.display == string.char(83,107,121,98,111,120) then 1e6 else _dO.maxDistance * ((_dO.display == string.char(83,107,121) or _dO.display == string.char(67,105,110,101,109,97)) and 4 or 1)
	end
	local _Ie = _Ca(string.char(67,65,82,68))
	local _If = _Ie.th * 2.4
	_HF.Size = Vector3.new(_If * 720 / 220, _If, 0.05)
	local _Ig = _Cs(_Ie, 0, math.sin(_HV * 1.2) * 0.15 * _Ie.th)
	_HF.CFrame = _Dw(_Ie, _Ig)
	_HN.TextTransparency = 1 - _HY * 0.8
	_HP.TextTransparency = 1 - _HY
	_HS.TextTransparency = 1 - _HY * 0.8
	_HO.BackgroundTransparency = 1 - _HY * 0.6
	_HR.BackgroundTransparency = 1 - _HY * 0.6
	_HG.Enabled = true
end
end

function _dX.resetView()
	_zu = nil
	_zt.eye = nil
end

function _dX.clearFrames()
	table.clear(_zs)
end

_dX.frameForKey = _Ca
_dX.wordActive = _zr
function _dX.hasView()
	return _zt.eye ~= nil
end
_dX.arcPoint = _Cs
_dX.faceCF = _Dw
end





do
local _Ih = string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,112,97,114,116,105,99,108,101,115,47,115,112,97,114,107,108,101,115,95,109,97,105,110,46,100,100,115)

local function _Ii(_Ij, _Ik)
	local _Il = Instance.new(string.char(80,97,114,116))
	_Il.Name = _Ij
	_Il.Anchored = true
	_Il.CanCollide = false
	_Il.CanQuery = false
	_Il.CanTouch = false
	_Il.CastShadow = false
	_Il.Transparency = 1
	_Il.Size = _Ik or Vector3.one
	_Il.CFrame = CFrame.new(0, -10000, 0)
	_Il.Parent = _eA
	return _Il
end

local function _Im(_In, _Io, _Ip)
	local _Iq = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
	_Iq.Face = Enum.NormalId.Front
	_Iq.Adornee = _In
	_Iq.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_Iq.CanvasSize = Vector2.new(_Io, _Ip)
	_Iq.LightInfluence = 0
	_Iq.MaxDistance = 1e6
	_Iq.Enabled = false
	_Iq.Parent = _In
	return _Iq
end

local function _Ir(_Is)
	if not _Is then
		return nil
	end
	if _Is.cover then
		local _It, _Iu = pcall(_eh.asset, _Is.cover)
		if _It and _Iu and _Iu ~= "" then
			return _Iu
		end
	end
	if (tonumber(_Is.art) or 0) > 0 then
		return string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _Is.art
	end
	return nil
end


local _Iv = _Ii(string.char(76,121,114,105,99,115,51,68,95,83,107,121,65,114,116))
local _Iw = _Im(_Iv, 512, 512)
local _Ix = Instance.new(string.char(70,114,97,109,101))
_Ix.Size = UDim2.fromScale(1, 1)
_Ix.BackgroundColor3 = _dJ
_Ix.BackgroundTransparency = 1
_Ix.Parent = _Iw
local _Iy = Instance.new(string.char(85,73,67,111,114,110,101,114))
_Iy.CornerRadius = UDim.new(0.07, 0)
_Iy.Parent = _Ix
local _Iz = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_Iz.Size = UDim2.new(1, -24, 1, -24)
_Iz.Position = UDim2.fromOffset(12, 12)
_Iz.BackgroundTransparency = 1
_Iz.ScaleType = Enum.ScaleType.Crop
_Iz.ImageTransparency = 1
_Iz.Parent = _Iw
local _IA = Instance.new(string.char(85,73,67,111,114,110,101,114))
_IA.CornerRadius = UDim.new(0.06, 0)
_IA.Parent = _Iz
local _IB = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_IB.Rotation = 90
_IB.Color = ColorSequence.new(_dJ, Color3.new(0.55, 0.55, 0.6))
_IB.Parent = _Iz

local _IC = Instance.new(string.char(67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,102,102,101,99,116))
_IC.Name = string.char(76,121,114,105,99,115,51,68,95,67,111,118,101,114,84,105,110,116)
_IC.Enabled = false
_IC.Parent = _n
_D:give(_IC)

_ek.artAlpha = 0
_ek.artAsset = nil
local _ID = {}


local function _IE(_IF)
	if _ID[_IF] ~= nil then
		return _ID[_IF]
	end
	_ID[_IF] = false
	local _IG = game:GetService(string.char(65,115,115,101,116,83,101,114,118,105,99,101))
	local _IH, _II = pcall(function()
		return _IG:CreateEditableImageAsync(Content.fromUri(_IF))
	end)
	if not _IH or not _II then
		return false
	end
	local _IJ, _IK = pcall(function()
		return _II:ReadPixelsBuffer(Vector2.zero, _II.Size)
	end)
	local _IL, _IM = _II.Size.X, _II.Size.Y
	pcall(function()
		_II:Destroy()
	end)
	if not _IJ then
		return false
	end
	local _IN = {}
	for _IO = 1, 12 do
		_IN[_IO] = { w = 0, r = 0, g = 0, b = 0 }
	end
	local _IP, _IQ, _IR, _IS = 0, 0, 0, 0
	local _IT = math.max(1, math.floor(math.min(_IL, _IM) / 60))
	for _IU = 0, _IM - 1, _IT do
		for _IV = 0, _IL - 1, _IT do
			local _IW = (_IU * _IL + _IV) * 4
			local _IX, _IY, _IZ = buffer.readu8(_IK, _IW) / 255, buffer.readu8(_IK, _IW + 1) / 255, buffer.readu8(_IK, _IW + 2) / 255
			_IP += _IX
			_IQ += _IY
			_IR += _IZ
			_IS += 1
			local _Ja, _Jb, _Jc = Color3.new(_IX, _IY, _IZ):ToHSV()
			if _Jb > 0.25 and _Jc > 0.25 then
				local _Jd = _IN[math.floor(_Ja * 12) % 12 + 1]
				local _Je = _Jb * _Jc
				_Jd.w += _Je
				_Jd.r += _IX * _Je
				_Jd.g += _IY * _Je
				_Jd.b += _IZ * _Je
			end
		end
	end
	table.sort(_IN, function(_Jf, _Jg)
		return _Jf.w > _Jg.w
	end)
	local function _Jh(_Ji)
		local _Jj = Color3.new(_Ji.r / _Ji.w, _Ji.g / _Ji.w, _Ji.b / _Ji.w)
		local _Jk, _Jl = _Jj:ToHSV()
		
		return Color3.fromHSV(_Jk, math.clamp(_Jl, 0.35, 0.85), 1)
	end
	local _Jm
	if _IN[1].w > 0.5 then
		local _Jn = _Jh(_IN[1])
		local _Jo = _IN[2].w > _IN[1].w * 0.2 and _Jh(_IN[2]) or _Jn:Lerp(_dJ, 0.45)
		_Jm = { _Jn, _Jo }
	elseif _IS > 0 then
		
		local _Jp = Color3.new(_IP / _IS, _IQ / _IS, _IR / _IS):Lerp(_dJ, 0.6)
		_Jm = { _Jp, _dJ }
	else
		_Jm = false
	end
	_ID[_IF] = _Jm
	return _Jm
end

local function _Jq(_Jr)
	if _ek.artAsset == _Jr then
		return
	end
	_ek.artAsset = _Jr
	_Iz.Image = _Jr or ""
	_ek.artAlpha = 0
	if not _Jr then
		_ek.c1, _ek.c2 = nil, nil
		_dS.version += 1
		return
	end
	task.spawn(function()
		local _Js = _IE(_Jr)
		if _ek.artAsset ~= _Jr then
			return
		end
		if _Js then
			_ek.c1, _ek.c2 = _Js[1], _Js[2]
		else
			_ek.c1, _ek.c2 = nil, nil
		end
		_dS.version += 1
		_ep(string.char(99,111,118,101,114,67,111,108,111,114,115))
	end)
end

local function _Jt(_Ju, _Jv, _Jw)
	_Jq(_Ir(_Jw))
	local _Jx = _dO.display
	local _Jy = _Jx == string.char(83,107,121) or _Jx == string.char(83,107,121,98,111,120)
	local _Jz = _dO.artBackdrop and not _Jy and _Jx ~= string.char(83,99,114,101,101,110) and _Jx ~= string.char(83,117,114,102,97,99,101) and _Jx ~= string.char(65,110,103,108,101,100,32,83,117,114,102,97,99,101) and _Jx ~= string.char(71,114,111,117,110,100) and _Jx ~= string.char(78,101,111,110,32,83,105,103,110) and _Jx ~= string.char(80,97,112,101,114,32,78,111,116,101,115) and _Jx ~= string.char(71,114,111,117,110,100,32,82,105,110,103)
	local _JA = _dO.lyricsEnabled and _ek.artAsset ~= nil and _dX.hasView() and ((_dO.skyArt and _Jy) or _Jz)
	local _JB = _JA and 1 or 0
	_ek.artAlpha = _Z(_ek.artAlpha, _JB, 1 - math.exp(-_Ju * 2.5))
	local _JC = (_ek.c1 or _dJ)
	if _Jy then
		
		_IC.TintColor = _dJ:Lerp(_JC, 0.2 * _ek.artAlpha)
		_IC.Saturation = 0.08 * _ek.artAlpha
		_IC.Enabled = _ek.artAlpha > 0.02
	else
		_IC.Enabled = false
	end
	if _ek.artAlpha < 0.01 then
		if _Iw.Enabled then
			_Iw.Enabled = false
		end
		return
	end
	local _JD = table.clone(_dX.frameForKey(string.char(65,82,84)))
	local _JE = _JD.th
	_JD.R *= 1.3 
	local _JF = _JE * (_Jy and 8 or 15) * (1 + _dZ.beat * 0.025 + _dZ.level * 0.02)
	local _JG = _dX.arcPoint(_JD, 0, _JE * 1.6 + math.sin(_Jv * 0.5) * _JE * 0.12)
	_Iv.Size = Vector3.new(_JF, _JF, 0.05)
	_Iv.CFrame = _dX.faceCF(_JD, _JG)
	local _JH = _ek.artAlpha
	_Iz.ImageTransparency = 1 - _JH * (_Jy and 0.7 or 0.4)
	_Ix.BackgroundColor3 = _JC
	_Ix.BackgroundTransparency = 1 - _JH * (0.25 + _dZ.beat * 0.2)
	_Iw.Enabled = true
end


local _JI = 28
local _JJ = {}
for _JK = 1, _JI do
	local _JL = _Ii(string.char(76,121,114,105,99,115,51,68,95,66,97,114))
	_JL.Material = Enum.Material.Neon
	_JL.Transparency = 0.2
	_JL.Size = Vector3.new(0.2, 0.4, 0.2)
	_JJ[_JK] = { part = _JL, h = 0.2, seed = math.random() * 10 }
end
local _JM = _Ii(string.char(76,121,114,105,99,115,51,68,95,71,114,111,117,110,100,71,108,111,119), Vector3.new(14, 0.05, 14))

local _JN = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
_JN.Face = Enum.NormalId.Top
_JN.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
_JN.CanvasSize = Vector2.new(256, 256)
_JN.LightInfluence = 0
_JN.Brightness = 1.5
_JN.Enabled = false
_JN.Parent = _JM
local _JO = {}
for _JP = 1, 7 do
	local _JQ = Instance.new(string.char(70,114,97,109,101))
	local _JR = 1 - (_JP - 1) * 0.13
	_JQ.AnchorPoint = Vector2.new(0.5, 0.5)
	_JQ.Position = UDim2.fromScale(0.5, 0.5)
	_JQ.Size = UDim2.fromScale(_JR, _JR)
	_JQ.BackgroundTransparency = 0.88
	_JQ.BorderSizePixel = 0
	_JQ.Parent = _JN
	local _JS = Instance.new(string.char(85,73,67,111,114,110,101,114))
	_JS.CornerRadius = UDim.new(0.5, 0)
	_JS.Parent = _JQ
	_JO[_JP] = _JQ
end
local _JT = Instance.new(string.char(80,111,105,110,116,76,105,103,104,116))
_JT.Range = 16
_JT.Shadows = false
_JT.Parent = _JM
local _JU, _JV = nil, 0
local _JW = RaycastParams.new()
_JW.FilterType = Enum.RaycastFilterType.Exclude

local function _JX()
	if _ek.c1 then
		return _ek.c1
	end
	return (_eg.colors())
end

local function _JY(_JZ, _Ka)
	local _Kb = _o.Character
	local _Kc = _Kb and _Kb:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
	local _Kd = _dT.playing or (_ej.active and _ej.isPlaying)
	local _Ke = _dO.visualizer and _dO.vizStyle == string.char(82,105,110,103) and _Kc and _Kd
	local _Kf = _dO.groundGlow and _Kc and _Kd
	if _Kc and (_Ke or _Kf) and _Ka - _JV > 0.25 then
		_JV = _Ka
		_JW.FilterDescendantsInstances = { _Kb, _eA }
		local _Kg = workspace:Raycast(_Kc.Position, Vector3.new(0, -14, 0), _JW)
		_JU = _Kg and _Kg.Position.Y or (_Kc.Position.Y - 3)
	end
	local _Kh = _JX()
	if _Ke and _JU then
		local _Ki = Vector3.new(_Kc.Position.X, _JU, _Kc.Position.Z)
		local _Kj = _Ka * 0.4
		for _Kk, _Kl in _JJ do
			local _Km = _Kj + (_Kk - 1) / _JI * math.pi * 2
			local _Kn = (math.sin(_Ka * 6 + _Kl.seed * 3) + 1) * 0.5
			local _Ko = 0.15 + _dZ.level * 2.2 * (0.45 + _Kn * 0.55) + _dZ.beat * 1.1 * ((_Kk % 3 == 0) and 1 or 0.5)
			_Kl.h = _Z(_Kl.h, _Ko, 1 - math.exp(-_JZ * 14))
			local _Kp = _Ki + Vector3.new(math.cos(_Km) * 3.6, _Kl.h / 2 + 0.05, math.sin(_Km) * 3.6)
			_Kl.part.Size = Vector3.new(0.2, _Kl.h, 0.2)
			_Kl.part.CFrame = CFrame.new(_Kp) * CFrame.Angles(0, -_Km, 0)
			_Kl.part.Color = _Kh:Lerp(_dJ, _Kn * 0.35)
			_Kl.part.Transparency = 0.35
		end
	elseif _JJ[1].part.Transparency < 1 then
		for _Kq, _Kr in _JJ do
			_Kr.part.Transparency = 1
			_Kr.part.CFrame = CFrame.new(0, -10000, 0)
		end
	end
	if _Kf and _JU then
		local _Ks = 0.5 + _dZ.level * 0.4 + _dZ.beat * 0.4
		_JM.CFrame = CFrame.new(_Kc.Position.X, _JU + 0.05, _Kc.Position.Z)
		local _Kt = (9 + _Ks * 4) * _dO.fxIntensity
		_JM.Size = Vector3.new(_Kt, 0.05, _Kt)
		local _Ku = 0.9 - math.min(0.06, _dZ.beat * 0.06)
		for _Kv, _Kw in _JO do
			_Kw.BackgroundColor3 = _Kh
			_Kw.BackgroundTransparency = _Ku
		end
		_JN.Enabled = true
		_JT.Color = _Kh
		_JT.Brightness = 0.4 + _Ks * 0.8
		_JT.Enabled = true
	elseif _JN.Enabled then
		_JN.Enabled = false
		_JT.Enabled = false
		_JM.CFrame = CFrame.new(0, -10000, 0)
	end
end


local _Kx = _Ii(string.char(76,121,114,105,99,115,51,68,95,70,88))
_Kx.CFrame = CFrame.new()
local _Ky, _Kz = {}, 1
for _KA = 1, 16 do
	local _KB = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
	_KB.Parent = _Kx
	local _KC = Instance.new(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114))
	_KC.Texture = _Ih
	_KC.Rate = 0
	_KC.LightEmission = 1
	_KC.LightInfluence = 0
	_KC.SpreadAngle = Vector2.new(180, 180)
	_KC.Drag = 2
	_KC.RotSpeed = NumberRange.new(-120, 120)
	_KC.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 0.2), NumberSequenceKeypoint.new(1, 1) })
	_KC.Parent = _KB
	_Ky[_KA] = { att = _KB, pe = _KC }
end


function _ek.burst(_KD, _KE, _KF, _KG, _KH, _KI, _KJ)
	local _KK = _Ky[_Kz]
	_Kz = _Kz % #_Ky + 1
	_KK.att.WorldPosition = _KD
	local _KL = _KK.pe
	_KL.Color = ColorSequence.new(_KE:Lerp(_dJ, 0.5), _KE)
	_KL.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, _KF), NumberSequenceKeypoint.new(1, 0) })
	_KL.Speed = NumberRange.new(_KH * 0.4, _KH)
	_KL.Lifetime = NumberRange.new(_KI * 0.6, _KI)
	_KL.Acceleration = Vector3.new(0, -(_KJ or 0), 0)
	_KL:Emit(math.max(1, math.floor(_KG * (_dZ.quality or 1) + 0.5)))
end


local _KM = nil
local function _KN(_KO)
	if not _dO.wordBurst or not _KO then
		return
	end
	local _KP = 0
	for _KQ, _KR in _dX.wordActive do
		local _KS = _KR.spec
		if _KS and _KS.lineRef == _KO and _KR.part and _KR.size and _KP < 10 then
			_KP += 1
			local _KT = _KR.size.Y
			local _KU = (_KS.bad and _bJ.RED) or _KS.singer or _KR.label.TextColor3
			if _KU == _dJ then
				_KU = _JX()
			end
			_ek.burst(_KR.part.Position, _KU, _KT * 0.18, 7, _KT * 2.2, 0.7, 0)
		end
	end
end

local function _KV(_KW)
	local _KX = workspace.CurrentCamera
	if not _KX then
		return
	end
	local _KY = _KX.CFrame.LookVector
	local _KZ = Vector3.new(_KY.X, 0, _KY.Z)
	_KZ = _KZ.Magnitude > 1e-3 and _KZ.Unit or Vector3.new(0, 0, -1)
	local _La = Vector3.new(-_KZ.Z, 0, _KZ.X)
	local _Lb = _KX.CFrame.Position
	local _Lc, _Ld = _ek.c1 or _JX(), _ek.c2 or Color3.fromHSV(math.random(), 0.6, 1)
	for _Le = 1, 6 do
		task.delay((_Le - 1) * 0.28, function()
			if not _x.alive then
				return
			end
			local _Lf = 140 + math.random() * 60
			local _Lg = _Lb + _KZ * _Lf + _La * (math.random() - 0.5) * _Lf * 1.1 + Vector3.new(0, 45 + math.random() * 45, 0)
			local _Lh = (_Le % 2 == 0) and _Ld or _Lc
			if math.random() < 0.3 then
				_Lh = Color3.fromHSV(math.random(), 0.55, 1)
			end
			_ek.burst(_Lg, _Lh, 3.2, 70, 55, 2.2, 18)
			_ek.burst(_Lg, _dJ, 1.6, 25, 25, 1.2, 10)
		end)
	end
end

_em(string.char(99,104,111,114,117,115), function(_Li)
	local _Lj = _dT.song()
	if _dO.chorusFireworks and _Lj and not _Lj.fireworksDone and _dT.started then
		_Lj.fireworksDone = true
		_KV(_Lj)
	end
end)


_ek.shake = 0
_em(string.char(100,114,111,112), function(_Lk)
	if _dO.cameraShake then
		_ek.shake = math.max(_ek.shake, 0.55 * _Lk)
	end
end)
local function _Ll(_Lm)
	if _ek.shake < 0.005 then
		return
	end
	local _Ln = workspace.CurrentCamera
	if not _Ln then
		return
	end
	
	local _Lo = _ek.shake
	local _Lp = os.clock() * 38
	_Ln.CFrame *= CFrame.Angles(math.rad(math.sin(_Lp) * _Lo), math.rad(math.cos(_Lp * 1.3) * _Lo), math.rad(math.sin(_Lp * 0.7) * _Lo * 0.6))
	_ek.shake *= math.exp(-_Lm * 5)
end


local _Lq = _Ii(string.char(76,121,114,105,99,115,51,68,95,73,110,116,114,111))
local _Lr = _Im(_Lq, 1400, 300)
local _Ls = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_Ls.BackgroundTransparency = 1
_Ls.Size = UDim2.new(1, 0, 0, 190)
_Ls.TextScaled = true
_Ls.TextColor3 = _dJ
_Ls.TextStrokeTransparency = 1
_Ls.Parent = _Lr
local _Lt = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_Lt.Rotation = 90
_Lt.Parent = _Ls
local _Lu = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_Lu.BackgroundTransparency = 1
_Lu.Position = UDim2.fromOffset(0, 196)
_Lu.Size = UDim2.new(1, 0, 0, 90)
_Lu.TextScaled = true
_Lu.TextColor3 = _dJ
_Lu.Parent = _Lr
local _Lv = nil

local function _Lw(_Lx)
	local _Ly = workspace.CurrentCamera
	if not _dO.songIntro or not _dO.lyricsEnabled or not _Ly or not _Lx then
		return
	end
	local _Lz = _Ly.CFrame.LookVector
	local _LA = Vector3.new(_Lz.X, 0, _Lz.Z)
	_LA = _LA.Magnitude > 1e-3 and _LA.Unit or Vector3.new(0, 0, -1)
	_Ls.Text = _cc.show(_Lx.title or "", false)
	_Lu.Text = (_Lx.artist and _Lx.artist ~= "") and _cc.show(_Lx.artist, false) or ""
	_Ls.FontFace = _dt(_dO.font)
	_Lu.FontFace = _dt(_dO.font)
	local _LB, _LC = _eg.colors()
	_Lt.Color = ColorSequence.new(_dJ, _LB)
	_Lu.TextColor3 = _LC:Lerp(_dJ, 0.3)
	_Lv = { t0 = os.clock(), dir = _LA }
end

local function _LD(_LE)
	if not _Lv then
		return
	end
	local _LF = _LE - _Lv.t0
	local _LG = 5.5
	local _LH = workspace.CurrentCamera
	if _LF > _LG or not _LH then
		_Lv = nil
		_Lr.Enabled = false
		return
	end
	local _LI = 320
	local _LJ = 70
	local _LK = _Lv.dir
	local _LL = Vector3.new(-_LK.Z, 0, _LK.X)
	
	local _LM = _LF / _LG
	local _LN = (0.5 - _LM) * 2
	_LN = _LN * _LN * _LN * _LI * 0.9
	local _LO = _LH.CFrame.Position
	local _LP = _LO + _LK * _LI + _LL * _LN + Vector3.new(0, _LI * 0.32, 0)
	_Lq.Size = Vector3.new(_LJ * 1400 / 300, _LJ, 0.05)
	_Lq.CFrame = CFrame.lookAt(_LP, Vector3.new(_LO.X, _LP.Y, _LO.Z)) * CFrame.Angles(0, 0, 0)
	local _LQ = math.min(1, _LF / 0.6, (_LG - _LF) / 0.8)
	_Ls.TextTransparency = 1 - _LQ
	_Lu.TextTransparency = 1 - _LQ * 0.85
	_Lr.Enabled = true
end


local _LR = nil
function _ek.update(_LS, _LT)
	local _LU = _dT.song()
	if _LU ~= _LR then
		local _LV = _LR ~= nil
		_LR = _LU
		_KM = nil
		if _LV and _LU then
			_Lw(_LU)
		end
	end
	local _LW = _LU and _LU.parsed and _LU.parsed.lines
	local _LX = _LW and _dW.index and _LW[_dW.index] or nil
	if _LX ~= _KM then
		if _KM and not _dW.jumped then
			_KN(_KM)
		end
		_KM = _LX
	end
	_Jt(_LS, _LT, _LU)
	_JY(_LS, _LT)
	_LD(_LT)
	_Ll(_LS)
	if _ek.update2 then
		_ek.update2(_LS, _LT)
	end
end

function _ek.clearWorld()
	_Lv = nil
	_Lr.Enabled = false
	_Iw.Enabled = false
	_IC.Enabled = false
end
_ek.startIntro = _Lw
end



do
local function _LY(_LZ, _Ma)
	local _Mb = Instance.new(string.char(80,97,114,116))
	_Mb.Name = _LZ
	_Mb.Anchored = true
	_Mb.CanCollide = false
	_Mb.CanQuery = false
	_Mb.CanTouch = false
	_Mb.CastShadow = false
	_Mb.Material = Enum.Material.Neon
	_Mb.Transparency = 1
	if _Ma then
		_Mb.Shape = _Ma
	end
	_Mb.CFrame = CFrame.new(0, -10000, 0)
	_Mb.Parent = _eA
	return _Mb
end
local _Mc = CFrame.new(0, -10000, 0)
local function _Md()
	local _Me, _Mf = _eg.colors()
	return _ek.c1 or _Me, _ek.c2 or _Mf
end
local function _Mg()
	local _Mh = _o.Character
	return _Mh and _Mh:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
end
local function _Mi()
	return _dT.playing or (_ej.active and _ej.isPlaying)
end


local _Mj = 32
local _Mk = {}
for _Ml = 1, _Mj do
	_Mk[_Ml] = { part = _LY(string.char(76,121,114,105,99,115,51,68,95,83,112,101,99)), h = 0.1, seed = math.random() * 10 }
end

local _Mm = 10
local _Mn = {}
for _Mo = 1, _Mm do
	_Mn[_Mo] = _LY(string.char(76,121,114,105,99,115,51,68,95,79,114,98), Enum.PartType.Ball)
end

local _Mp = {}
for _Mq = 1, 8 do
	
	local _Mr = _LY(string.char(76,121,114,105,99,115,51,68,95,82,105,110,103))
	local _Ms = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
	_Ms.Face = Enum.NormalId.Top
	_Ms.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	_Ms.CanvasSize = Vector2.new(512, 512)
	_Ms.LightInfluence = 0
	_Ms.Brightness = 2
	_Ms.MaxDistance = 1000
	_Ms.Enabled = false
	_Ms.Parent = _Mr
	local _Mt = Instance.new(string.char(70,114,97,109,101))
	_Mt.BackgroundTransparency = 1
	_Mt.Size = UDim2.new(1, -24, 1, -24)
	_Mt.Position = UDim2.fromOffset(12, 12)
	_Mt.Parent = _Ms
	local _Mu = Instance.new(string.char(85,73,67,111,114,110,101,114))
	_Mu.CornerRadius = UDim.new(0.5, 0)
	_Mu.Parent = _Mt
	local _Mv = Instance.new(string.char(85,73,83,116,114,111,107,101))
	_Mv.Thickness = 8
	_Mv.Parent = _Mt
	_Mp[_Mq] = { part = _Mr, gui = _Ms, stroke = _Mv, t0 = -1 }
end
local _Mw = 1
local function _Mx(_My, _Mz, _MA, _MB)
	local _MC = _Mg()
	if not _MC then
		return
	end
	local _MD = _Mp[_Mw]
	_Mw = _Mw % #_Mp + 1
	_MD.t0, _MD.maxR, _MD.dur, _MD.color, _MD.thick = os.clock(), _My * _dO.fxIntensity, _Mz, _MA, _MB or 0.15
	_MD.pos = _MC.Position - Vector3.new(0, 2.9, 0)
end
_em(string.char(100,114,111,112), function(_ME)
	if _dO.shockwave then
		local _MF = _Md()
		_Mx(34 * _ME, 1.1, _MF, 0.3)
	end
end)


local _MG = _LY(string.char(76,121,114,105,99,115,51,68,95,83,112,111,116,115))
_MG.Size = Vector3.one
local _MH = {}
for _MI = 1, 4 do
	local _MJ = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
	_MJ.Parent = _MG
	local _MK = Instance.new(string.char(65,116,116,97,99,104,109,101,110,116))
	_MK.Parent = _MG
	local _ML = Instance.new(string.char(66,101,97,109))
	_ML.Attachment0, _ML.Attachment1 = _MJ, _MK
	_ML.FaceCamera = true
	_ML.LightEmission = 1
	_ML.LightInfluence = 0
	_ML.Width0, _ML.Width1 = 4, 40
	_ML.Segments = 2
	_ML.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.7, 0.75), NumberSequenceKeypoint.new(1, 1) })
	_ML.Enabled = false
	_ML.Parent = _MG
	_MH[_MI] = { a0 = _MJ, a1 = _MK, beam = _ML, phase = _MI * 1.9 }
end
local _MM = 0


local _MN = _LY(string.char(76,121,114,105,99,115,51,68,95,65,117,114,97))
_MN.Size = Vector3.new(4, 5, 4)
local _MO = Instance.new(string.char(80,97,114,116,105,99,108,101,69,109,105,116,116,101,114))
_MO.Texture = string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,112,97,114,116,105,99,108,101,115,47,115,112,97,114,107,108,101,115,95,109,97,105,110,46,100,100,115)
_MO.Shape = Enum.ParticleEmitterShape.Box
_MO.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
_MO.LightEmission = 1
_MO.LightInfluence = 0
_MO.Rate = 0
_MO.Lifetime = NumberRange.new(0.8, 1.6)
_MO.Speed = NumberRange.new(1, 3)
_MO.EmissionDirection = Enum.NormalId.Top
_MO.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0) })
_MO.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
_MO.Parent = _MN

local _MP, _MQ = 0, nil
function _ek.update2(_MR, _MS)
	local _MT = _Mg()
	local _MU = _Mi()
	local _MV, _MW = _Md()
	local _MX = _dO.fxIntensity
	local _MY = _dO.vizStyle
	local _MZ = _dT.song()

	
	if _MZ ~= _MQ then
		local _Na = _MQ ~= nil
		_MQ = _MZ
		if _Na and _MZ and _dO.songConfetti and _ek.burst then
			local _Nb = workspace.CurrentCamera
			if _Nb then
				local _Nc = _Nb.CFrame.LookVector
				local _Nd = Vector3.new(_Nc.X, 0, _Nc.Z)
				_Nd = _Nd.Magnitude > 1e-3 and _Nd.Unit or Vector3.new(0, 0, -1)
				local _Ne = Vector3.new(-_Nd.Z, 0, _Nd.X)
				for _Nf = 1, 5 do
					task.delay((_Nf - 1) * 0.12, function()
						local _Ng = _Nb.CFrame.Position + _Nd * 40 + _Ne * (_Nf - 3) * 12 + Vector3.new(0, 22, 0)
						_ek.burst(_Ng, Color3.fromHSV(math.random(), 0.6, 1), 0.9 * _MX, math.floor(40 * _MX), 22, 2.6, 14)
					end)
				end
			end
		end
	end

	
	local _Nh = _dO.visualizer and _MY == string.char(83,112,101,99,116,114,117,109) and _MU and _dO.display ~= string.char(83,99,114,101,101,110) and _dX.hasView()
	if _Nh then
		local _Ni = _dX.frameForKey(string.char(83,80,69,67))
		local _Nj = _Ni.th
		local _Nk = math.min(_Ni.R * 1.2, _Nj * 22)
		for _Nl, _Nm in _Mk do
			local _Nn = (_Nl - 0.5) / _Mj
			local _No = (math.sin(_MS * (5 + _Nl % 5) + _Nm.seed * 4) + 1) * 0.5
			local _Np = 1 - math.abs(_Nn - 0.5) * 1.2
			local _Nq = _Nj * (0.08 + (_dZ.level * 2.2 * _No + _dZ.beat * 0.9) * _Np * _MX)
			_Nm.h = _Z(_Nm.h, _Nq, 1 - math.exp(-_MR * 16))
			local _Nr = (_Nn - 0.5) * _Nk
			local _Ns = _dX.arcPoint(_Ni, _Nr, -_Nj * 1.3 + _Nm.h / 2)
			_Nm.part.Size = Vector3.new(_Nj * 0.22, math.max(0.05, _Nm.h), 0.05)
			_Nm.part.CFrame = _dX.faceCF(_Ni, _Ns)
			_Nm.part.Color = _MV:Lerp(_MW, _Nn)
			_Nm.part.Transparency = 0.25
		end
	elseif _Mk[1].part.Transparency < 1 then
		for _Nt, _Nu in _Mk do
			_Nu.part.Transparency = 1
			_Nu.part.CFrame = _Mc
		end
	end

	
	if _dO.visualizer and _MY == string.char(79,114,98,105,116) and _MU and _MT then
		for _Nv, _Nw in _Mn do
			local _Nx = _MS * (0.9 + _dZ.level * 0.8) + (_Nv - 1) / _Mm * math.pi * 2
			local _Ny = 3.4 + _dZ.beat * 0.8
			local _Nz = math.sin(_MS * 2 + _Nv) * 1.2 + _dZ.level * 1.5
			_Nw.Position = _MT.Position + Vector3.new(math.cos(_Nx) * _Ny, _Nz, math.sin(_Nx) * _Ny)
			local _NA = (0.35 + _dZ.beat * 0.35 + _dZ.level * 0.2) * _MX
			_Nw.Size = Vector3.new(_NA, _NA, _NA)
			_Nw.Color = _MV:Lerp(_MW, (_Nv % 3) / 2)
			_Nw.Transparency = 0.1
		end
	elseif _Mn[1].Transparency < 1 then
		for _NB, _NC in _Mn do
			_NC.Transparency = 1
			_NC.CFrame = _Mc
		end
	end

	
	if _dO.visualizer and _MY == string.char(80,117,108,115,101) and _MU and _dZ.beat > 0.7 and _MS - _MP > 0.25 then
		_MP = _MS
		_Mx(12 + _dZ.level * 8, 0.8, _MV:Lerp(_MW, math.random()), 0.12)
	end
	for _ND, _NE in _Mp do
		if _NE.t0 >= 0 then
			local _NF = (_MS - _NE.t0) / _NE.dur
			if _NF >= 1 then
				_NE.t0 = -1
				_NE.gui.Enabled = false
				_NE.part.CFrame = _Mc
			else
				local _NG = 1 - (1 - _NF) ^ 3
				local _NH = 1 + _NE.maxR * 2 * _NG
				_NE.part.Size = Vector3.new(_NH, 0.05, _NH)
				_NE.part.CFrame = CFrame.new(_NE.pos + Vector3.new(0, 0.08, 0))
				_NE.stroke.Color = _NE.color
				
				_NE.stroke.Thickness = math.max(2, (_NE.thick * 60) * (1 - _NF) + 3)
				_NE.stroke.Transparency = _NF ^ 1.5
				_NE.gui.Enabled = true
			end
		end
	end

	
	local _NI = _MZ and _MZ.parsed and _MZ.parsed.lines
	local _NJ = _NI and _dW.index and _NI[_dW.index]
	local _NK = _dO.skyBeams and _MU and _NJ ~= nil and _NJ.chorus == true
	_MM = _Z(_MM, _NK and 1 or 0, 1 - math.exp(-_MR * 3))
	local _NL = workspace.CurrentCamera
	if _MM > 0.02 and _NL then
		local _NM = _NL.CFrame.LookVector
		local _NN = Vector3.new(_NM.X, 0, _NM.Z)
		_NN = _NN.Magnitude > 1e-3 and _NN.Unit or Vector3.new(0, 0, -1)
		local _NO = Vector3.new(-_NN.Z, 0, _NN.X)
		local _NP = _NL.CFrame.Position
		_MG.CFrame = CFrame.new()
		for _NQ, _NR in _MH do
			local _NS = (_NQ - 2.5) * 55
			local _NT = _NP + _NN * 120 + _NO * _NS - Vector3.new(0, 30, 0)
			local _NU = math.sin(_MS * 0.9 + _NR.phase) * 70
			local _NV = _NT + Vector3.new(0, 260, 0) + _NO * _NU + _NN * math.cos(_MS * 0.7 + _NR.phase) * 40
			_NR.a0.WorldPosition = _NT
			_NR.a1.WorldPosition = _NV
			_NR.beam.Color = ColorSequence.new(_NQ % 2 == 0 and _MV or _MW)
			_NR.beam.Brightness = (1.5 + _dZ.beat * 2) * _MM * _MX
			_NR.beam.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1 - 0.65 * _MM), NumberSequenceKeypoint.new(0.7, 1 - 0.25 * _MM), NumberSequenceKeypoint.new(1, 1),
			})
			_NR.beam.Enabled = true
		end
	elseif _MH[1].beam.Enabled then
		for _NW, _NX in _MH do
			_NX.beam.Enabled = false
		end
	end

	
	if _dO.aura and _MT and _MU then
		_MN.CFrame = _MT.CFrame
		_MO.Color = ColorSequence.new(_MV, _MW)
		_MO.Rate = (14 + _dZ.level * 30 + _dZ.beat * 40) * _MX
	elseif _MO.Rate ~= 0 then
		_MO.Rate = 0
	end
end
end




local function _NY(_NZ, _Oa, _Ob)
	local _Oc = Instance.new(_NZ)
	local _Od
	if _Oa then
		for _Oe, _Of in _Oa do
			if _Oe == string.char(80,97,114,101,110,116) then
				_Od = _Of
			elseif _Oe == string.char(67,108,101,97,114,84,101,120,116,79,110,70,111,99,117,115,76,111,115,116) then
				
				pcall(function()
					_Oc[_Oe] = _Of
				end)
			else
				_Oc[_Oe] = _Of
			end
		end
	end
	if _Ob then
		for _Og, _Oh in _Ob do
			_Oh.Parent = _Oc
		end
	end
	if _Od then
		_Oc.Parent = _Od
	end
	return _Oc
end
local function _Oi(_Oj, _Ok)
	return _NY(string.char(85,73,67,111,114,110,101,114), { CornerRadius = UDim.new(0, _Ok or 8), Parent = _Oj })
end
local function _Ol(_Om, _On, _Oo, _Op)
	return _NY(string.char(85,73,83,116,114,111,107,101), {
		Color = _On or _cJ.stroke, Thickness = _Oo or 1, Transparency = _Op or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = _Om,
	})
end
local function _Oq(_Or, _Os, _Ot, _Ou, _Ov)
	return _NY(string.char(85,73,80,97,100,100,105,110,103), {
		PaddingTop = UDim.new(0, _Os), PaddingRight = UDim.new(0, _Ot or _Os),
		PaddingBottom = UDim.new(0, _Ou or _Os), PaddingLeft = UDim.new(0, _Ov or _Ot or _Os), Parent = _Or,
	})
end
local function _Ow(_Ox, _Oy, _Oz, _OA)
	local _OB = _g:Create(_Ox, TweenInfo.new(_Oy, _OA or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), _Oz)
	_OB:Play()
	return _OB
end





do
	local _OC = 44100
	local function _OD(_OE)
		local _OF = #_OE
		local _OG = buffer.create(44 + _OF * 2)
		buffer.writestring(_OG, 0, string.char(82,73,70,70))
		buffer.writeu32(_OG, 4, 36 + _OF * 2)
		buffer.writestring(_OG, 8, string.char(87,65,86,69,102,109,116,32))
		buffer.writeu32(_OG, 16, 16)
		buffer.writeu16(_OG, 20, 1)
		buffer.writeu16(_OG, 22, 1)
		buffer.writeu32(_OG, 24, _OC)
		buffer.writeu32(_OG, 28, _OC * 2)
		buffer.writeu16(_OG, 32, 2)
		buffer.writeu16(_OG, 34, 16)
		buffer.writestring(_OG, 36, string.char(100,97,116,97))
		buffer.writeu32(_OG, 40, _OF * 2)
		for _OH = 1, _OF do
			buffer.writei16(_OG, 44 + (_OH - 1) * 2, math.clamp(math.floor(_OE[_OH] * 32767), -32768, 32767))
		end
		return buffer.tostring(_OG)
	end
	local _OI = Random.new(7)
	
	local function _OJ(_OK, _OL, _OM, _ON, _OO)
		_OO = _OO or 0.0012
		local _OP = math.floor(_OL * _OC)
		local _OQ = {}
		for _OR, _OS in _OM do
			local _OT = math.exp(-1 / (_OS[2] * _OC))
			_OQ[_OR] = { a1 = 2 * _OT * math.cos(2 * math.pi * _OS[1] / _OC), a2 = -_OT * _OT, y1 = 0, y2 = 0, g = _OS[3] * (1 - _OT) * 2 }
		end
		local _OU = math.floor(0.09 * _OC)
		for _OV = 0, _OU - 1 do
			local _OW = 0
			if _OV < _OO * _OC then
				_OW = _OI:NextNumber(-1, 1) * (1 - _OV / (_OO * _OC))
			end
			local _OX = 0
			for _OY, _OZ in _OQ do
				local _Pa = _OZ.a1 * _OZ.y1 + _OZ.a2 * _OZ.y2 + _OW
				_OZ.y2, _OZ.y1 = _OZ.y1, _Pa
				_OX += _Pa * _OZ.g
			end
			local _Pb = _OP + _OV + 1
			_OK[_Pb] = (_OK[_Pb] or 0) + _OX * _ON
		end
	end
	
	local function _Pc(_Pd, _Pe, _Pf, _Pg, _Ph)
		local _Pi = math.floor(_Pg * _OC)
		local _Pj, _Pk = 0, 0
		for _Pl = 0, _Pi - 1 do
			local _Pm = _Pl / _Pi
			local _Pn = _Pe + (_Pf - _Pe) * (_Pm * _Pm * (3 - 2 * _Pm))
			local _Po = 0.985
			local _Pp, _Pq = 2 * _Po * math.cos(2 * math.pi * _Pn / _OC), -_Po * _Po
			local _Pr = _Pp * _Pj + _Pq * _Pk + _OI:NextNumber(-1, 1)
			_Pk, _Pj = _Pj, _Pr
			local _Ps = math.sin(math.pi * _Pm) ^ 1.6
			_Pd[_Pl + 1] = (_Pd[_Pl + 1] or 0) + _Pr * (1 - _Po) * 1.6 * _Ps * _Ph
		end
	end
	local function _Pt(_Pu)
		
		local _Pv, _Pw = 0, 1e-6
		for _Px in _Pu do
			_Pv = math.max(_Pv, _Px)
		end
		for _Py = 1, _Pv do
			_Pu[_Py] = _Pu[_Py] or 0
			_Pw = math.max(_Pw, math.abs(_Pu[_Py]))
		end
		local _Pz = math.min(_Pv, 400)
		for _PA = 0, _Pz - 1 do
			_Pu[_Pv - _PA] *= _PA / _Pz
		end
		for _PB = 1, _Pv do
			_Pu[_PB] = _Pu[_PB] / _Pw * 0.9
		end
		return _Pu
	end
	local _PK = {
		hover = function()
			local _PC = {}
			_OJ(_PC, 0, { { 5200, 0.004, 1 }, { 2300, 0.006, 0.5 } }, 1, 0.0006)
			return _Pt(_PC)
		end,
		click = function()
			local _PD = {}
			_OJ(_PD, 0, { { 2900, 0.012, 1 }, { 1150, 0.02, 0.8 }, { 5600, 0.004, 0.5 } }, 1)
			return _Pt(_PD)
		end,
		tab = function()
			local _PE = {}
			_OJ(_PE, 0, { { 1900, 0.016, 1 }, { 760, 0.028, 0.9 } }, 1)
			return _Pt(_PE)
		end,
		on = function()
			local _PF = {}
			_OJ(_PF, 0, { { 2100, 0.01, 1 }, { 900, 0.018, 0.6 } }, 0.75)
			_OJ(_PF, 0.038, { { 3300, 0.012, 1 }, { 1300, 0.02, 0.6 } }, 1)
			return _Pt(_PF)
		end,
		off = function()
			local _PG = {}
			_OJ(_PG, 0, { { 3000, 0.01, 1 }, { 1250, 0.018, 0.6 } }, 1)
			_OJ(_PG, 0.04, { { 1900, 0.012, 1 }, { 780, 0.022, 0.6 } }, 0.7)
			return _Pt(_PG)
		end,
		open = function()
			local _PH = {}
			_Pc(_PH, 500, 2600, 0.16, 0.8)
			_OJ(_PH, 0.13, { { 2400, 0.014, 1 }, { 950, 0.024, 0.8 } }, 0.9)
			return _Pt(_PH)
		end,
		close = function()
			local _PI = {}
			_OJ(_PI, 0, { { 2200, 0.012, 1 }, { 880, 0.02, 0.8 } }, 0.9)
			_Pc(_PI, 2400, 450, 0.15, 0.8)
			return _Pt(_PI)
		end,
		pop = function()
			local _PJ = {}
			_OJ(_PJ, 0, { { 1450, 0.03, 1 }, { 2900, 0.012, 0.5 } }, 1, 0.002)
			return _Pt(_PJ)
		end,
	}
	local _PL = { hover = 0.18, click = 0.42, tab = 0.4, on = 0.42, off = 0.38, open = 0.38, close = 0.38, pop = 0.35, tick = 0.35 }
	local _PM, _PN = {}, {}
	local _PO

	function _ea.initSounds()
		if _PO then
			return
		end
		_PO = _D:give(Instance.new(string.char(70,111,108,100,101,114)))
		_PO.Name = string.char(76,121,114,105,99,115,51,68,95,85,73,83,111,117,110,100,115)
		_PO.Parent = _p
		local function _PP(_PQ, _PR)
			local _PS = {}
			for _PT = 1, (_PQ == string.char(104,111,118,101,114) or _PQ == string.char(116,105,99,107)) and 4 or 2 do
				local _PU = Instance.new(string.char(83,111,117,110,100))
				_PU.SoundId = _PR
				_PU.Volume = _PL[_PQ] or 0.4
				_PU.Parent = _PO
				_PS[_PT] = _PU
			end
			_PM[_PQ] = { list = _PS, i = 1 }
		end
		_PP(string.char(116,105,99,107), string.char(114,98,120,97,115,115,101,116,58,47,47,115,111,117,110,100,115,47,118,111,108,117,109,101,95,115,108,105,100,101,114,46,111,103,103))
		task.spawn(function()
			if not (_O.ok and _O.localAudio) then
				return
			end
			_ej.ensureDir(string.char(76,121,114,105,99,115,51,68))
			_ej.ensureDir(string.char(76,121,114,105,99,115,51,68,47,117,105))
			for _PV, _PW in _PK do
				local _PX = string.char(76,121,114,105,99,115,51,68,47,117,105,47) .. _PV .. string.char(49,46,119,97,118)
				local _Qa = pcall(function()
					local _PY, _PZ = pcall(_O.exists, _PX)
					if not (_PY and _PZ) then
						_O.write(_PX, _OD(_PW()))
					end
				end)
				if _Qa then
					local _Qb, _Qc = pcall(_eh.asset, _PX)
					if _Qb and _Qc and _Qc ~= "" then
						_PP(_PV, _Qc)
					end
				end
				task.wait()
			end
		end)
	end

	function _ea.sound(_Qd)
		if not _dO.uiSounds then
			return
		end
		local _Qe = _PM[_Qd]
		if not _Qe then
			return
		end
		local _Qf = os.clock()
		
		local _Qg = (_Qd == string.char(104,111,118,101,114) and 0.045) or (_Qd == string.char(116,105,99,107) and 0.035) or 0.02
		if _PN[_Qd] and _Qf - _PN[_Qd] < _Qg then
			return
		end
		_PN[_Qd] = _Qf
		local _Qh = _Qe.list[_Qe.i]
		_Qe.i = _Qe.i % #_Qe.list + 1
		_Qh.Volume = (_PL[_Qd] or 0.4) * _dO.uiVolume * 2
		_Qh.PlaybackSpeed = 1 + (_Qd == string.char(104,111,118,101,114) and (math.random() - 0.5) * 0.06 or 0)
		_Qh.TimePosition = 0
		_Qh:Play()
	end
end
local function _Qi(_Qj)
	_Qj.BackgroundTransparency = _Qj.BackgroundTransparency or 1
	_Qj.FontFace = _Qj.FontFace or _cM
	_Qj.TextColor3 = _Qj.TextColor3 or _cJ.text
	_Qj.TextSize = _Qj.TextSize or 13
	_Qj.TextXAlignment = _Qj.TextXAlignment or Enum.TextXAlignment.Left
	_Qj.TextTruncate = _Qj.TextTruncate or Enum.TextTruncate.AtEnd
	return _NY(string.char(84,101,120,116,76,97,98,101,108), _Qj)
end
local function _Qk(_Ql, _Qm, _Qn)
	_Ql:SetAttribute(string.char(66,97,115,101,67,111,108,111,114), _Qm)
	_Ql:SetAttribute(string.char(72,111,118,101,114,67,111,108,111,114), _Qn or _Qm:Lerp(_dJ, 0.07))
	_Ql.BackgroundColor3 = _Qm
end
local function _Qo(_Qp, _Qq)
	local _Qr = _Qp.BackgroundColor3 or _cJ.panel2
	local _Qs = _Qp.Hover
	local _Qt = _Qp.Radius or 8
	_Qp.Hover = nil
	_Qp.Radius = nil
	_Qp.AutoButtonColor = false
	_Qp.BackgroundColor3 = _Qr
	_Qp.FontFace = _Qp.FontFace or _cN
	_Qp.TextColor3 = _Qp.TextColor3 or _cJ.text
	_Qp.TextSize = _Qp.TextSize or 13
	
	local _Qu = _Qp.Sound
	_Qp.Sound = nil
	if _Qu == nil then
		_Qu = string.char(99,108,105,99,107)
	end
	local _Qv = _NY(string.char(84,101,120,116,66,117,116,116,111,110), _Qp)
	_Oi(_Qv, _Qt)
	_Qk(_Qv, _Qr, _Qs)
	
	local _Qw = _NY(string.char(85,73,83,99,97,108,101), { Parent = _Qv })
	_Qv.MouseEnter:Connect(function()
		_Ow(_Qv, 0.12, { BackgroundColor3 = _Qv:GetAttribute(string.char(72,111,118,101,114,67,111,108,111,114)) })
		if _Qv.BackgroundTransparency < 1 or _Qv.Text ~= "" then
			_ea.sound(string.char(104,111,118,101,114))
		end
	end)
	_Qv.MouseLeave:Connect(function()
		_Ow(_Qv, 0.16, { BackgroundColor3 = _Qv:GetAttribute(string.char(66,97,115,101,67,111,108,111,114)) })
		_Ow(_Qw, 0.16, { Scale = 1 })
	end)
	_Qv.MouseButton1Down:Connect(function()
		_Ow(_Qw, 0.08, { Scale = 0.955 })
	end)
	_Qv.MouseButton1Up:Connect(function()
		_Ow(_Qw, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
	end)
	_Qv.MouseButton1Click:Connect(function()
		if _Qu then
			_ea.sound(_Qu)
		end
		if _Qq then
			_Qq()
		end
	end)
	return _Qv
end
local function _Qx(_Qy)
	return _Qy.UserInputType == Enum.UserInputType.MouseButton1 or _Qy.UserInputType == Enum.UserInputType.Touch
end



local _Qz = {}



_Qz.IDS = {
	home = "", music = "", mic = "", palette = "", grid = "", list = "", headphones = "", lyrics = "", pen = "",
	type = "", cloud = "", sparkle = "", monitor = "", bookmark = "", gear = "", search = "", close = "",
	minimize = "", play = "", pause = "", stop = "", next = "", prev = "", shuffle = "", [string.char(114,101,112,101,97,116)] = "",
	heart = "", heartFill = "", plus = "", trash = "", clock = "", keyboard = "", chart = "", eye = "",
	folder = "", volume = "", timer = "", star = "", check = "", chevronDown = "", chevronLeft = "",
	chevronRight = "", refresh = "", sun = "", moon = "", layers = "", info = "", disc = "", upNext = "",
	wand = "", logo = "",
}
_Qz.cache = {}

function _Qz.image(_QA)
	local _QB = _Qz.cache[_QA]
	if _QB ~= nil then
		return _QB or nil
	end
	local _QC = _Qz.IDS[_QA]
	local _QD = false
	if _QC and _QC ~= "" then
		_QD = (tonumber(_QC) and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _QC)) or _QC
	else
		local _QE = string.char(76,121,114,105,99,115,51,68,47,105,99,111,110,115,47) .. _QA .. string.char(46,112,110,103)
		local _QF, _QG = pcall(function()
			return _O.ok and _O.exists(_QE)
		end)
		if _QF and _QG then
			local _QH, _QI = pcall(_eh.asset, _QE)
			_QD = _QH and _QI or false
		end
	end
	_Qz.cache[_QA] = _QD
	return _QD or nil
end

function _Qz.put(_QJ, _QK, _QL, _QM, _QN)
	local _QO = _Qz.image(_QK)
	if not _QO then
		return nil
	end
	if _QJ:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) or _QJ:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
		_QJ.Text = ""
	end
	local _QP = _NY(string.char(73,109,97,103,101,76,97,98,101,108), {
		Name = string.char(73,99,111), BackgroundTransparency = 1, Image = _QO, ImageColor3 = _QM or _cJ.text, ScaleType = Enum.ScaleType.Fit,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(_QL, _QL),
		ZIndex = _QJ.ZIndex + 1, Parent = _QJ,
	})
	if _QN then
		for _QQ, _QR in _QN do
			_QP[_QQ] = _QR
		end
	end
	return _QP
end
function _Qz.chevron(_QS, _QT)
	_Qz.put(_QT, _QS, 14)
	return _QT
end
function _Qz.cross(_QU, _QV)
	if _Qz.put(_QU, string.char(99,108,111,115,101), math.floor(_QV * 1.25)) then
		return _QU
	end
	_QU.Text = ""
	for _QW, _QX in { 45, -45 } do
		local _QY = _NY(string.char(70,114,97,109,101), {
			BackgroundColor3 = _cJ.text, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(_QV, 2), Rotation = _QX, Parent = _QU,
		})
		_Oi(_QY, 1)
	end
	return _QU
end
function _Qz.pauseBars(_QZ, _Ra)
	local _Rb, _Rc = _Qz.image(string.char(112,97,117,115,101)), _Qz.image(string.char(112,108,97,121))
	if _Rb and _Rc then
		
		local _Rd = math.floor(_Ra * 1.1)
		_Qz.put(_QZ, string.char(112,108,97,121), _Rd, nil, { Name = string.char(80,108,97,121,73,99,111), Position = UDim2.new(0.5, 1, 0.5, 0) })
		return _Qz.put(_QZ, string.char(112,97,117,115,101), _Rd, nil, { Name = string.char(80,97,117,115,101,66,97,114,115), Visible = false })
	end
	local _Re = _NY(string.char(70,114,97,109,101), {
		Name = string.char(80,97,117,115,101,66,97,114,115), BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(math.floor(_Ra * 0.8), _Ra), Visible = false, Parent = _QZ,
	})
	for _Rf = 0, 1 do
		local _Rg = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.text, BorderSizePixel = 0, Size = UDim2.new(0.34, 0, 1, 0), Position = UDim2.fromScale(_Rf * 0.66, 0), Parent = _Re })
		_Oi(_Rg, 2)
	end
	return _Re
end
function _Qz.setPlaying(_Rh, _Ri)
	local _Rj = _Rh:FindFirstChild(string.char(80,97,117,115,101,66,97,114,115))
	local _Rk = _Rh:FindFirstChild(string.char(80,108,97,121,73,99,111))
	if _Rk and _Rj then
		_Rj.Visible = _Ri
		_Rk.Visible = not _Ri
		_Rh.Text = ""
	elseif _Rj then
		_Rj.Visible = _Ri
		_Rh.Text = _Ri and "" or string.char(226,150,182)
	else
		_Rh.Text = _Ri and string.char(226,148,131,226,148,131) or string.char(226,150,182)
	end
end


local _Rl = nil
_E(_h.InputChanged, function(_Rm)
	if _Rl and (_Rm.UserInputType == Enum.UserInputType.MouseMovement or _Rm.UserInputType == Enum.UserInputType.Touch) then
		_Rl(_Rm.Position)
	end
end)
_E(_h.InputEnded, function(_Rn)
	if _Qx(_Rn) then
		_Rl = nil
		if _ea.movedWindow and _ea.saveWindow then
			_ea.movedWindow = false
			_ea.saveWindow()
		end
	end
end)

local _Ro = _D:give(_NY(string.char(83,99,114,101,101,110,71,117,105), {
	Name = string.char(76,121,114,105,99,115,51,68,95,85,73), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 60,
}))
_Ro.Parent = _p

local _Rp = _D:give(Instance.new(string.char(66,108,117,114,69,102,102,101,99,116)))
_Rp.Name = string.char(76,121,114,105,99,115,51,68,95,77,101,110,117,66,108,117,114)
_Rp.Size = 0
_Rp.Parent = workspace.CurrentCamera


local _Rq = _NY(string.char(70,114,97,109,101), {
	Name = string.char(87,105,110,100,111,119), Size = UDim2.fromOffset(800, 560), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	BackgroundColor3 = _cJ.bg, BackgroundTransparency = 0.04, BorderSizePixel = 0, Parent = _Ro,
})
_Oi(_Rq, 22)
_Ol(_Rq, _cJ.stroke, 1, 0.2)
_NY(string.char(85,73,71,114,97,100,105,101,110,116), {
	Rotation = 35,
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, _cJ.winA), ColorSequenceKeypoint.new(0.5, _cJ.bg), ColorSequenceKeypoint.new(1, _cJ.winB),
	}),
	Parent = _Rq,
})
local _Rr = _NY(string.char(85,73,83,99,97,108,101), { Parent = _Rq })
local function _Rs()
	local _Rt = workspace.CurrentCamera
	local _Ru = _dO.uiScaleMul or 1
	if _Rt then
		local _Rv = _Rt.ViewportSize
		
		return math.clamp(math.min(_Rv.X / 1110, _Rv.Y / 620) * _Ru, 0.45, 1.4)
	end
	return _Ru
end
local function _Rw()
	_Rr.Scale = _Rs()
end
_Rw()
if workspace.CurrentCamera then
	_E(workspace.CurrentCamera:GetPropertyChangedSignal(string.char(86,105,101,119,112,111,114,116,83,105,122,101)), _Rw)
end


local _Rx = _NY(string.char(70,114,97,109,101), { Name = string.char(83,105,100,101,98,97,114), Size = UDim2.new(0, 92, 1, -24), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = _cJ.side, BackgroundTransparency = 0.1, BorderSizePixel = 0, Parent = _Rq })
_Oi(_Rx, 18)
local _Ry = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 66), BackgroundTransparency = 1, Parent = _Rx })
local _Rz = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(40, 40), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 14), BackgroundColor3 = _dJ, Parent = _Ry })
_Oi(_Rz, 12)
_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 45, Color = ColorSequence.new(_cJ.accentHi, _bF(90, 60, 200)), Parent = _Rz })
_Qz.put(_Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _Rz }), string.char(109,117,115,105,99), 20, _dJ)
local _RA = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, -14, 0, 6 * 68), Position = UDim2.fromOffset(7, 70), BackgroundTransparency = 1, Parent = _Rx })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _RA })
_Qi({ Text = string.char(118,51), FontFace = _cN, TextSize = 10, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -40), Parent = _Rx })
_Qi({ Text = string.char(82,105,103,104,116,32,67,116,114,108), TextSize = 9, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -24), Parent = _Rx })



do
	local _RB = _NY(string.char(70,114,97,109,101), { Name = string.char(78,111,119,80,108,97,121,105,110,103), Size = UDim2.new(0, 244, 1, 0), Position = UDim2.fromOffset(-258, 0), BackgroundColor3 = _cJ.bg, BackgroundTransparency = 0.04, BorderSizePixel = 0, Parent = _Rq })
	_Oi(_RB, 22)
	_Ol(_RB, _cJ.stroke, 1, 0.2)
	_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_cJ.npA, _cJ.npB), Parent = _RB })
	local _RC = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 40), Position = UDim2.fromOffset(12, 12), Parent = _RB })
	local _RD = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(4, 5), BackgroundColor3 = _cJ.accent, Parent = _RC })
	_Oi(_RD, 15)
	_Qz.put(_Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 15, TextColor3 = _dJ, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _RD }), string.char(109,117,115,105,99), 15, _dJ)
	_Qi({ Text = string.char(76,121,114,105,99,115,51,68), FontFace = _cO, TextSize = 14, Size = UDim2.new(1, -90, 0, 16), Position = UDim2.fromOffset(42, 5), Parent = _RC })
	local _RE = _Qi({ Text = string.char(78,111,119,32,112,108,97,121,105,110,103), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -90, 0, 13), Position = UDim2.fromOffset(42, 22), Parent = _RC })
	
	local _RF = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.fromOffset(20, 16), Position = UDim2.new(1, -24, 0, 12), Parent = _RC })
	local _RG = {}
	for _RH = 1, 3 do
		local _RI = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.good, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, (_RH - 1) * 7, 1, 0), Size = UDim2.new(0, 4, 0.4, 0), Parent = _RF })
		_Oi(_RI, 2)
		_RG[_RH] = _RI
	end
	
	local _RJ = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(212, 212), Position = UDim2.fromOffset(16, 60), BackgroundColor3 = _dJ, ClipsDescendants = true, Parent = _RB })
	_Oi(_RJ, 16)
	local _RK = _NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 45, Color = ColorSequence.new(_cJ.accentDim, _cJ.panel2), Parent = _RJ })
	local _RL = _Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 46, TextColor3 = _dJ, TextTransparency = 0.3, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _RJ })
	local _RM = _NY(string.char(73,109,97,103,101,76,97,98,101,108), { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, Image = "", Parent = _RJ })
	_Oi(_RM, 16)
	local _RN = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Size = UDim2.fromScale(1, 0.6), Position = UDim2.fromScale(0, 0.4), ZIndex = 2, Parent = _RJ })
	_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Transparency = NumberSequence.new(1, 0.25), Parent = _RN })
	local _RO = _Qi({
		Text = "", FontFace = _cO, TextSize = 19, TextColor3 = _dJ, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Bottom, ZIndex = 3,
		Size = UDim2.new(1, -20, 0.6, -12), Position = UDim2.new(0, 10, 0.4, 0), Parent = _RJ,
	})
	_NY(string.char(85,73,83,116,114,111,107,101), { Thickness = 1.5, Transparency = 0.55, Color = Color3.new(0, 0, 0), Parent = _RO })
	
	local _RP = _Qi({ Text = string.char(78,111,116,104,105,110,103,32,112,108,97,121,105,110,103), FontFace = _cO, TextSize = 17, Size = UDim2.new(1, -66, 0, 22), Position = UDim2.fromOffset(16, 284), Parent = _RB })
	local _RQ = _Qi({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, Size = UDim2.new(1, -66, 0, 16), Position = UDim2.fromOffset(16, 307), Parent = _RB })
	
	local _RR = _Qo({ Text = string.char(226,153,161), TextSize = 18, Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -48, 0, 287), Radius = 16, BackgroundColor3 = _cJ.panel, Parent = _RB }, function()
		_ek.toggleLike()
	end)
	_RR.Visible = false
	
	local _RS = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, -32, 0, 16), Position = UDim2.fromOffset(16, 332), Parent = _RB })
	local _RT = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0.5, -2), Parent = _RS })
	_Oi(_RT, 2)
	local _RU = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _dJ, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _RT })
	_Oi(_RU, 2)
	local _RV = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _dJ, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(11, 11), Position = UDim2.fromScale(0, 0.5), Parent = _RT })
	_Oi(_RV, 6)
	local _RW = _Qi({ Text = string.char(48,58,48,48), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(60, 12), Position = UDim2.fromOffset(16, 349), Parent = _RB })
	local _RX = _Qi({ Text = string.char(48,58,48,48), TextSize = 10, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(60, 12), Position = UDim2.new(1, -76, 0, 349), Parent = _RB })
	local function _RY(_RZ)
		local _Sa = _X((_RZ - _RT.AbsolutePosition.X) / math.max(1, _RT.AbsoluteSize.X))
		local _Sb = _dT.duration()
		if _Sb > 0 then
			_dT.seek(_Sa * _Sb)
		end
	end
	_RS.InputBegan:Connect(function(_Sc)
		if _Qx(_Sc) then
			_RY(_Sc.Position.X)
			_Rl = function(_Sd)
				_RY(_Sd.X)
			end
		end
	end)
	
	local _Se = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, -32, 0, 16), Position = UDim2.fromOffset(16, 372), Parent = _RB })
	local _Sf = _Qi({ Text = string.char(240,159,148,138), TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.fromOffset(16, 16), Parent = _Se })
	_Qz.put(_Sf, string.char(118,111,108,117,109,101), 13, _cJ.sub)
	local _Sg = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, -60, 1, 0), Position = UDim2.fromOffset(22, 0), Parent = _Se })
	local _Sh = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0.5, -2), Parent = _Sg })
	_Oi(_Sh, 2)
	local _Si = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _dJ, BorderSizePixel = 0, Size = UDim2.fromScale(0.5, 1), Parent = _Sh })
	_Oi(_Si, 2)
	local _Sj = _Qi({ Text = "", TextSize = 10, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(34, 16), Position = UDim2.new(1, -34, 0, 0), Parent = _Se })
	local function _Sk(_Sl)
		local _Sm = _X((_Sl - _Sh.AbsolutePosition.X) / math.max(1, _Sh.AbsoluteSize.X))
		
		_ex(string.char(118,111,108,117,109,101), _bj(_Sm * (_ej.active and 1 or 2), 0.01))
	end
	_Sg.InputBegan:Connect(function(_Sn)
		if _Qx(_Sn) then
			_Sk(_Sn.Position.X)
			_Rl = function(_So)
				_Sk(_So.X)
			end
		end
	end)
	
	local _Sp = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, -32, 0, 56), Position = UDim2.fromOffset(16, 398), Parent = _RB })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 14), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Sp })
	local function _Sq(_Sr, _Ss, _St, _Su)
		return _Qo({ Text = "", Size = UDim2.fromOffset(_Ss, _Ss), Radius = _Ss // 2, BackgroundColor3 = _St, LayoutOrder = _Sr, Parent = _Sp }, _Su)
	end
	
	local function _Sv()
		if _dT.song() or _ej.connected() then
			return false
		end
		_ea.toast(string.char(67,111,110,110,101,99,116,32,121,111,117,114,32,83,112,111,116,105,102,121,32,102,105,114,115,116,32,40,97,98,111,117,116,32,50,32,109,105,110,117,116,101,115,44,32,111,110,99,101,41))
		_ea.openTab(string.char(83,112,111,116,105,102,121))
		return true
	end
	_ea.needConnect = _Sv
	local _Sw = _Sq(1, 38, _cJ.panel2, function()
		if not _Sv() then
			_dU.prev()
		end
	end)
	if not _Qz.put(_Sw, string.char(112,114,101,118), 14) then
		_Sw.Text = string.char(226,151,128,226,151,128)
		_Sw.TextSize = 11
	end
	local _Sx = _Sq(2, 54, _cJ.pillOn, function()
		if not _Sv() then
			_dT.toggle()
		end
	end)
	_Sx.TextColor3 = _cJ.pillOnText
	_Qz.pauseBars(_Sx, 18)
	for _Sy, _Sz in _Sx:GetDescendants() do
		if _Sz:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) then
			_Sz.ImageColor3 = _cJ.pillOnText
		elseif _Sz:IsA(string.char(70,114,97,109,101)) and _Sz.Parent and _Sz.Parent.Name == string.char(80,97,117,115,101,66,97,114,115) then
			_Sz.BackgroundColor3 = _cJ.pillOnText
		end
	end
	local _SA = _Sq(3, 38, _cJ.panel2, function()
		if not _Sv() then
			_dU.next()
		end
	end)
	if not _Qz.put(_SA, string.char(110,101,120,116), 14) then
		_SA.Text = string.char(226,150,182,226,150,182)
		_SA.TextSize = 11
	end
	local _SB = _Sq(4, 38, _cJ.panel2, function()
		_ex(string.char(108,121,114,105,99,115,69,110,97,98,108,101,100), not _dO.lyricsEnabled)
		_ea.toast(_dO.lyricsEnabled and string.char(76,121,114,105,99,115,32,111,110) or string.char(76,121,114,105,99,115,32,111,102,102))
	end)
	if not _Qz.put(_SB, string.char(108,121,114,105,99,115), 15) then
		_SB.Text = string.char(226,153,171)
	end
	
	local _SC = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel, Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 468), Parent = _RB })
	_Oi(_SC, 12)
	_Oq(_SC, 0, 12, 0, 12)
	local _SD = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.good, Size = UDim2.fromOffset(7, 7), Position = UDim2.new(0, 0, 0.5, -3), Parent = _SC })
	_Oi(_SD, 4)
	local _SE = _Qi({ Text = string.char(83,121,110,99,101,100,32,108,121,114,105,99,115), FontFace = _cN, TextSize = 11, Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.fromOffset(13, 0), Parent = _SC })
	
	_NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = _SC }).MouseButton1Click:Connect(function()
		if not _ej.connected() then
			_ea.openTab(string.char(83,112,111,116,105,102,121))
		end
	end)
	local _SF = _Qi({ Text = "", TextSize = 9, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, -24, 0, 12), Position = UDim2.new(0, 12, 0, 498), Parent = _RB })
	_Qi({ Text = string.char(109,97,100,101,32,98,121,32,75,97,100,101,110,74,80,78), TextSize = 9, TextColor3 = _cJ.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -22), Parent = _RB })
	_ea.side = { now = _RC, art = _RM, title = _RP, artist = _RQ, fill = _RU }
	_ea.npPanel = _RB
	
	local function _SG(_SH)
		local _SI = _SH and _SH.lyricsText or ""
		if _SI:find(string.char(118,101,114,115,105,111,110,32,112,105,99,107,101,100,32,98,121,32,121,111,117), 1, true) then
			return string.char(76,121,114,105,99,115,58,32,121,111,117,114,32,112,105,99,107)
		elseif _SI:find(string.char(119,111,114,100,32,116,105,109,105,110,103), 1, true) or _SI:find(string.char(60,37,100,43,58,37,100)) then
			return string.char(76,121,114,105,99,115,58,32,119,111,114,100,45,116,105,109,101,100,32,40,78,101,116,69,97,115,101,41)
		elseif _SI:find(string.char(69,115,116,105,109,97,116,101,100,32,116,105,109,105,110,103), 1, true) then
			return string.char(76,121,114,105,99,115,58,32,101,115,116,105,109,97,116,101,100,32,116,105,109,105,110,103)
		elseif _SI ~= "" then
			return _SH.path and string.char(76,121,114,105,99,115,58,32,102,114,111,109,32,121,111,117,114,32,102,105,108,101,115) or string.char(76,121,114,105,99,115,58,32,76,82,67,76,73,66)
		end
		return ""
	end
	task.spawn(function()
		local _SJ = 0
		while _x.alive do
			task.wait(0.05)
			if not (_Rq.Visible and _RB.Parent) then
				continue
			end
			_SJ += 1
			
			if _SJ % 200 == 1 and _ej.active and not _Rl then
				task.spawn(function()
					local _SK, _SL = _ej.api(string.char(71,69,84), string.char(47,109,101,47,112,108,97,121,101,114))
					local _SM, _SN = pcall(_j.JSONDecode, _j, _SK == 200 and _SL or "")
					local _SO = _SM and type(_SN) == string.char(116,97,98,108,101) and type(_SN.device) == string.char(116,97,98,108,101) and tonumber(_SN.device.volume_percent)
					if _SO and math.abs(_SO / 100 - _dO.volume) > 0.005 and not _Rl then
						_ej.volFromSpotify = true
						_ex(string.char(118,111,108,117,109,101), _SO / 100)
						_ej.volFromSpotify = false
					end
				end)
			end
			local _SP = _dT.duration()
			local _SQ = _dT.time()
			local _SR = _SP > 0 and _X(_SQ / _SP) or 0
			_RV.Position = UDim2.fromScale(_SR, 0.5)
			for _SS, _ST in _RG do
				local _SU = _dT.playing and (0.35 + 0.65 * math.abs(math.sin(os.clock() * (5 + _SS * 1.7) + _SS))) or 0.3
				_ST.Size = UDim2.new(0, 4, _SU, 0)
				_ST.BackgroundColor3 = _dT.playing and _cJ.good or _cJ.dim
			end
			if _SJ % 4 == 0 then
				_RW.Text = _bm(_SQ)
				_RX.Text = _bm(_SP)
				_Si.Size = UDim2.fromScale(_X(_dO.volume / (_ej.active and 1 or 2)), 1)
				_Sj.Text = math.floor(_dO.volume * 100 + 0.5) .. string.char(37)
				_Qz.setPlaying(_Sx, _dT.playing)
				_RR.Visible = _ej.active and _ej.song ~= nil
				_RR.Text = _ek.likedNow and string.char(226,153,165) or string.char(226,153,161)
				_RR.TextColor3 = _ek.likedNow and _bF(255, 92, 130) or _cJ.sub
				_SB.BackgroundColor3 = _dO.lyricsEnabled and _cJ.accentDim or _cJ.panel2
				local _SV = _dT.song()
				local _SW = _SV and _SV.parsed.lines or {}
				local _SX = _dW.index or _dW.lastPassed
				_RO.Text = (_SX and _SW[_SX]) and _cc.show(_SW[_SX].text, false) or ""
				_RE.Text = _ej.active and string.char(83,112,111,116,105,102,121,32,194,183,32,110,111,119,32,112,108,97,121,105,110,103) or string.char(78,111,119,32,112,108,97,121,105,110,103)
				if _SV and #_SW > 0 then
					_SE.Text = string.char(83,121,110,99,101,100,32,108,121,114,105,99,115)
					_SD.BackgroundColor3 = _cJ.good
				elseif not _SV and not _ej.connected() then
					_SE.Text = string.char(67,111,110,110,101,99,116,32,83,112,111,116,105,102,121,32,32,226,134,146)
					_SD.BackgroundColor3 = _cJ.accent
				else
					_SE.Text = _SV and string.char(78,111,32,108,121,114,105,99,115,32,121,101,116) or string.char(78,111,116,104,105,110,103,32,112,108,97,121,105,110,103)
					_SD.BackgroundColor3 = _SV and _cJ.warn or _cJ.dim
				end
				local _SY = _SG(_SV)
				if _SV and _dO.animation == string.char(65,117,116,111,32,40,115,111,110,103,32,118,105,98,101,41) then
					local _SZ = _dY.vibe(_SV)
					_SY = _SY .. string.char(32,32,194,183,32,32) .. _SZ .. (_SV.vibeFrom and (string.char(32,40) .. _SV.vibeFrom .. string.char(41)) or "")
				end
				_SF.Text = _SY
				
				if _SV and _RM.Image == "" then
					local _Ta = 0
					for _Tb = 1, #_SV.title do
						_Ta = (_Ta * 31 + _SV.title:byte(_Tb)) % 360
					end
					_RK.Color = ColorSequence.new(Color3.fromHSV(_Ta / 360, 0.5, 0.7), Color3.fromHSV(((_Ta + 70) % 360) / 360, 0.6, 0.25))
					_RL.Text = (_SV.title:match(string.char(37,119)) or string.char(226,153,170)):upper()
				end
				_RL.Visible = _RM.Image == ""
			end
		end
	end)
end
local _Tc = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, -136, 0, 64), Position = UDim2.fromOffset(118, 14), BackgroundTransparency = 1, Parent = _Rq })
local _Td = _Qi({ Text = "", FontFace = _cO, TextSize = 27, Size = UDim2.new(1, -270, 0, 32), Position = UDim2.fromOffset(4, 2), Parent = _Tc })
local _Te = _Qi({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, Size = UDim2.new(1, -270, 0, 16), Position = UDim2.fromOffset(4, 36), Parent = _Tc })
local _Tf = _Qo({ Text = string.char(226,128,148), Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -74, 0, 8), BackgroundColor3 = _cJ.panel, Radius = 16, Sound = false, Parent = _Tc })
_Qz.put(_Tf, string.char(109,105,110,105,109,105,122,101), 14)
local _Tg = _Qz.cross(_Qo({ Text = "", Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -34, 0, 8), BackgroundColor3 = _cJ.panel, Hover = _cJ.danger, Radius = 16, Sound = false, Parent = _Tc }), 12)

do
local _Th = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(170, 32), Position = UDim2.new(1, -254, 0, 8), BackgroundColor3 = _cJ.panel, Parent = _Tc })
_Oi(_Th, 16)
local _Ti = _Ol(_Th, _cJ.stroke, 1, 0.3)
if _Qz.put(_Th, string.char(115,101,97,114,99,104), 14, _cJ.dim, { Position = UDim2.fromOffset(17, 15) }) then
	
else
	
	local _Tj = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.fromOffset(9, 9), Position = UDim2.fromOffset(10, 9), Parent = _Th })
	_Oi(_Tj, 5)
	_Ol(_Tj, _cJ.dim, 1.6, 0)
	_NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.dim, BorderSizePixel = 0, Size = UDim2.fromOffset(5, 2), Position = UDim2.fromOffset(17, 19), Rotation = 45, Parent = _Th })
end
local _Tk = _NY(string.char(84,101,120,116,66,111,120), {
	PlaceholderText = string.char(83,101,97,114,99,104,32,115,101,116,116,105,110,103,115,226,128,166), Text = "", PlaceholderColor3 = _cJ.dim, TextColor3 = _cJ.text, FontFace = _cM, TextSize = 12,
	BackgroundTransparency = 1, ClearTextOnFocusLost = false, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, -32, 1, 0), Position = UDim2.fromOffset(26, 0), Parent = _Th,
})
_Tk.Focused:Connect(function()
	_Ow(_Ti, 0.15, { Color = _cJ.accent, Transparency = 0 })
end)
_Tk.FocusLost:Connect(function()
	_Ow(_Ti, 0.15, { Color = _cJ.stroke, Transparency = 0.3 })
end)
_ea.headSearch = _Tk
end


_ea.subBar = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, -136, 0, 34), Position = UDim2.fromOffset(120, 78), BackgroundTransparency = 1, Parent = _Rq })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _ea.subBar })

for _Tl, _Tm in { _Tc, _Ry } do
	_Tm.InputBegan:Connect(function(_Tn)
		if _Qx(_Tn) then
			local _To, _Tp = _Rq.Position, _Tn.Position
			_Rl = function(_Tq)
				local _Tr = _Tq - _Tp
				_Rq.Position = UDim2.new(_To.X.Scale, _To.X.Offset + _Tr.X, _To.Y.Scale, _To.Y.Offset + _Tr.Y)
				_ea.movedWindow = true
			end
		end
	end)
end

local _Ts = _NY(string.char(70,114,97,109,101), { Name = string.char(67,111,110,116,101,110,116), Size = UDim2.new(1, -136, 1, -128), Position = UDim2.fromOffset(118, 118), BackgroundTransparency = 1, ClipsDescendants = true, Parent = _Rq })

local _Tt = _Qo({
	Text = string.char(226,153,170,32,32,76,121,114,105,99,115,51,68), Size = UDim2.fromOffset(200, 36), Position = UDim2.new(0, 16, 1, -64),
	BackgroundColor3 = _cJ.bg, Radius = 18, Visible = false, TextTruncate = Enum.TextTruncate.AtEnd, Sound = string.char(111,112,101,110), Parent = _Ro,
})
_Ol(_Tt, _cJ.accent, 1, 0.3)
_Oq(_Tt, 0, 14, 0, 14)

local _Tu = 0
local function _Tv()
	_Tu += 1
	return _Tu
end

local _Tw, _Tx, _Ty = {}, {}, {}
local function _Tz(_TA, _TB, _TC)
	local _TD = _NY(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), {
		Name = _TA, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false, Parent = _Ts,
	})
	_Oq(_TD, 2, 12, 14, 4)
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _TD })
	_Tw[_TA] = _TD
	_Tx[_TA] = { title = _TB, subtitle = _TC }
	return _TD
end
local function _TE(_TF, _TG)
	local _TH = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, _TG), BackgroundColor3 = _cJ.panel, BorderSizePixel = 0, LayoutOrder = _Tv(), Parent = _TF })
	_Oi(_TH, 14)
	local _TI = _Ol(_TH, _cJ.stroke, 1, 0.75)
	
	_TH.MouseEnter:Connect(function()
		_Ow(_TI, 0.15, { Transparency = 0.3, Color = _cJ.panel3 })
		_Ow(_TH, 0.15, { BackgroundColor3 = _cJ.panel:Lerp(_cJ.panel2, 0.4) })
	end)
	_TH.MouseLeave:Connect(function()
		_Ow(_TI, 0.2, { Transparency = 0.75, Color = _cJ.stroke })
		_Ow(_TH, 0.2, { BackgroundColor3 = _cJ.panel })
	end)
	return _TH
end

_ea.searchIndex = {}
local function _TJ(_TK, _TL)
	local _TM = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _TK })
	local _TN = _Qi({ Text = _TL:upper(), FontFace = _cO, TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(0, 0, 0, 14), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.fromOffset(4, 12), Parent = _TM })
	local _TO = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.stroke, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.fromOffset(0, 19), Parent = _TM })
	
	local function _TP()
		_TO.Position = UDim2.fromOffset(_TN.TextBounds.X + 12, 19)
		_TO.Size = UDim2.new(1, -(_TN.TextBounds.X + 14), 0, 1)
	end
	_TN:GetPropertyChangedSignal(string.char(84,101,120,116,66,111,117,110,100,115)):Connect(_TP)
	_TP()
	table.insert(_ea.searchIndex, { text = _TL, row = _TM })
	return _TN
end
local function _TQ(_TR, _TS, _TT)
	return _Qi({
		Text = _TS, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, TextSize = 11, TextColor3 = _TT or _cJ.dim,
		TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = _Tv(), Parent = _TR,
	})
end
local function _TU(_TV, _TW, _TX, _TY)
	local _TZ = _NY(string.char(84,101,120,116,66,111,120), {
		PlaceholderText = _TW, Text = "", PlaceholderColor3 = _cJ.dim, TextColor3 = _cJ.text, FontFace = _cM,
		TextSize = 12, BackgroundColor3 = _cJ.panel2, ClearTextOnFocusLost = false, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Size = _TX, Position = _TY or UDim2.new(), Parent = _TV,
	})
	_Oi(_TZ, 7)
	_Oq(_TZ, 0, 8, 0, 8)
	local _Ua = _Ol(_TZ, _cJ.stroke)
	_TZ.Focused:Connect(function()
		_Ow(_Ua, 0.15, { Color = _cJ.accent })
	end)
	_TZ.FocusLost:Connect(function()
		_Ow(_Ua, 0.15, { Color = _cJ.stroke })
	end)
	return _TZ
end
local function _Ub(_Uc, _Ud, _Ue)
	local _Uf = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _Uc })
	_NY(string.char(85,73,71,114,105,100,76,97,121,111,117,116), {
		CellSize = UDim2.new(1 / _Ud, -6, 0, _Ue), CellPadding = UDim2.fromOffset(6, 6),
		SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Uf,
	})
	return _Uf
end


local _Ug = {}
local function _Uh(_Ui, _Uj)
	_Ug[_Ui] = _Ug[_Ui] or {}
	table.insert(_Ug[_Ui], _Uj)
end
local _Uk = {}
_em(string.char(115,101,116,116,105,110,103,115), function(_Ul)
	local _Um = _Ug[_Ul]
	if _Um then
		for _Un, _Uo in _Um do
			_Uo()
		end
	end
	for _Up, _Uq in _Uk do
		_Uq(_Ul)
	end
end)

local function _Ur(_Us, _Ut, _Uu, _Uv)
	_Qi({ Text = _Ut, FontFace = _cN, Size = UDim2.new(1, -(_Uv or 70), 0, 18), Position = UDim2.fromOffset(12, _Uu and 7 or 0), AutomaticSize = Enum.AutomaticSize.None, Parent = _Us }).Size =
		_Uu and UDim2.new(1, -(_Uv or 70), 0, 18) or UDim2.new(1, -(_Uv or 70), 1, 0)
	if _Uu then
		return _Qi({ Text = _Uu, TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -(_Uv or 70), 0, 14), Position = UDim2.fromOffset(12, 25), Parent = _Us })
	end
end

local function _Uw(_Ux, _Uy, _Uz, _UA)
	local _UB = _TE(_Ux, _UA and 48 or 38)
	_Ur(_UB, _Uy, _UA)
	table.insert(_ea.searchIndex, { text = _Uy .. string.char(32) .. (_UA or ""), row = _UB, name = _Uy })
	
	local _UC = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2, Parent = _UB })
	local _UD = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(40, 22), Position = UDim2.new(1, -52, 0.5, -11), BackgroundColor3 = _cJ.panel3, Parent = _UB })
	_Oi(_UD, 11)
	local _UE = _Ol(_UD, _cJ.stroke, 1, 0.4)
	local _UF = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(18, 18), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = _cJ.text, Parent = _UD })
	_Oi(_UF, 9)
	local function _UG()
		local _UH = _dO[_Uz]
		_Ow(_UD, 0.18, { BackgroundColor3 = _UH and _cJ.accent or _cJ.panel3 })
		_Ow(_UE, 0.18, { Color = _UH and _cJ.accentHi or _cJ.stroke })
		_Ow(_UF, 0.28, { Position = _UH and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2) }, Enum.EasingStyle.Back)
	end
	_UC.MouseEnter:Connect(function()
		_ea.sound(string.char(104,111,118,101,114))
	end)
	_UC.MouseButton1Down:Connect(function()
		_Ow(_UF, 0.08, { Size = UDim2.fromOffset(22, 18) })
	end)
	_UC.MouseButton1Click:Connect(function()
		_UF.Size = UDim2.fromOffset(18, 18)
		_ex(_Uz, not _dO[_Uz])
		_ea.sound(_dO[_Uz] and string.char(111,110) or string.char(111,102,102))
	end)
	_UC.MouseLeave:Connect(function()
		_UF.Size = UDim2.fromOffset(18, 18)
	end)
	_Uh(_Uz, _UG)
	_UG()
	return _UB
end

local function _UI(_UJ, _UK, _UL, _UM, _UN, _UO, _UP, _UQ)
	local _UR = _UQ and _UQ.get or function() return _dO[_UL] end
	local _UT = _UQ and _UQ.set or function(_US) _ex(_UL, _US) end
	local _UU = _TE(_UJ, 52)
	table.insert(_ea.searchIndex, { text = _UK, row = _UU, name = _UK })
	_Qi({ Text = _UK, FontFace = _cN, Size = UDim2.new(1, -110, 0, 18), Position = UDim2.fromOffset(12, 7), Parent = _UU })
	local _UV = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel2, Size = UDim2.fromOffset(70, 20), Position = UDim2.new(1, -82, 0, 6), Parent = _UU })
	_Oi(_UV, 6)
	local _UW = _Qi({ Text = "", FontFace = _cN, TextSize = 11, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _UV })
	local _UX = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundColor3 = _cJ.panel3, Size = UDim2.new(1, -28, 0, 6), Position = UDim2.fromOffset(14, 36), Parent = _UU })
	_Oi(_UX, 3)
	local _UY = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _dJ, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _UX })
	_Oi(_UY, 3)
	_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Color = ColorSequence.new(_cJ.accentDim:Lerp(_cJ.accent, 0.5), _cJ.accentHi), Parent = _UY })
	local _UZ = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.text, Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Parent = _UX })
	_Oi(_UZ, 7)
	local _Va = _Ol(_UZ, _cJ.accent, 3, 1)
	local _Vb = nil
	local function _Vc(_Vd)
		local _Ve = _X((_Vd.X - _UX.AbsolutePosition.X) / math.max(1, _UX.AbsoluteSize.X))
		local _Vf = math.clamp(math.floor((_UM + _Ve * (_UN - _UM)) / _UO + 0.5) * _UO, _UM, _UN)
		if _Vf ~= _Vb then
			_Vb = _Vf
			_ea.sound(string.char(116,105,99,107))
		end
		_UT(_Vf)
	end
	_UX.InputBegan:Connect(function(_Vg)
		if _Qx(_Vg) then
			_Vb = _UR()
			_Ow(_UZ, 0.12, { Size = UDim2.fromOffset(18, 18) })
			_Ow(_Va, 0.12, { Transparency = 0.5 })
			_Rl = function(_Vh)
				_Vc(_Vh)
			end
			_Vc(_Vg.Position)
		end
	end)
	_UX.InputEnded:Connect(function(_Vi)
		if _Qx(_Vi) then
			_Ow(_UZ, 0.2, { Size = UDim2.fromOffset(14, 14) }, Enum.EasingStyle.Back)
			_Ow(_Va, 0.2, { Transparency = 1 })
		end
	end)
	_UU.MouseLeave:Connect(function()
		if _Rl == nil then
			_Ow(_UZ, 0.2, { Size = UDim2.fromOffset(14, 14) })
			_Ow(_Va, 0.2, { Transparency = 1 })
		end
	end)
	local function _Vj()
		local _Vk = _UR()
		local _Vl = _X((_Vk - _UM) / (_UN - _UM))
		_UY.Size = UDim2.fromScale(_Vl, 1)
		_UZ.Position = UDim2.fromScale(_Vl, 0.5)
		_UW.Text = _UP and _UP(_Vk) or string.format(string.char(37,46,50,102), _Vk)
	end
	if _UQ then
		_em(string.char(115,111,110,103,115,121,110,99), _Vj)
		_em(string.char(115,111,110,103), _Vj)
	else
		_Uh(_UL, _Vj)
	end
	_Vj()
	return _UU
end


do
	local _Vm = nil
	function _ea.closeDropdown()
		if _Vm then
			_Vm:Destroy()
			_Vm = nil
		end
	end
	function _ea.dropdown(_Vn, _Vo, _Vp, _Vq)
		_ea.closeDropdown()
		local _Vr = _Rr.Scale
		local _Vs = math.max(180, _Vn.AbsoluteSize.X / _Vr)
		local _Vt = 28
		local _Vu = math.min(#_Vo * (_Vt + 2) + 8, 300)
		local _Vv = _NY(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), {
			BackgroundColor3 = _cJ.side, BorderSizePixel = 0, ZIndex = 50, Size = UDim2.fromOffset(_Vs, _Vu),
			CanvasSize = UDim2.fromOffset(0, #_Vo * (_Vt + 2) + 8), ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3,
			Parent = _Ro,
		})
		_NY(string.char(85,73,83,99,97,108,101), { Scale = _Vr, Parent = _Vv })
		_Oi(_Vv, 10)
		_Ol(_Vv, _cJ.accent, 1, 0.3)
		_Oq(_Vv, 4, 4, 4, 4)
		_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Vv })
		
		local _Vw, _Vx = _Vn.AbsolutePosition, _Vn.AbsoluteSize
		local _Vy = _Ro.AbsoluteSize
		local _Vz = _Vw.Y + _Vx.Y + 4
		if _Vz + _Vu * _Vr > _Vy.Y - 8 then
			_Vz = _Vw.Y - _Vu * _Vr - 4
		end
		_Vv.Position = UDim2.fromOffset(math.clamp(_Vw.X, 4, _Vy.X - _Vs * _Vr - 4), math.max(4, _Vz))
		local _VA = 1
		for _VB, _VC in _Vo do
			local _VD = _VC == _Vp
			if _VD then
				_VA = _VB
			end
			_Qo({
				Text = string.char(32,32) .. tostring(_VC), TextXAlignment = Enum.TextXAlignment.Left, TextSize = 12, ZIndex = 51, Radius = 6,
				Size = UDim2.new(1, 0, 0, _Vt), LayoutOrder = _VB, BackgroundColor3 = _VD and _cJ.accentDim or _cJ.side,
				TextColor3 = _VD and _cJ.accentHi or _cJ.text, Parent = _Vv,
			}, function()
				_ea.closeDropdown()
				_Vq(_VC)
			end)
		end
		_Vv.CanvasPosition = Vector2.new(0, math.max(0, (_VA - 3) * (_Vt + 2)))
		_Vm = _Vv
		_Vv.Size = UDim2.fromOffset(_Vs, 0)
		_Ow(_Vv, 0.16, { Size = UDim2.fromOffset(_Vs, _Vu) })
		_ea.sound(string.char(112,111,112))
	end
	_E(_h.InputBegan, function(_VE)
		if _Vm and _Qx(_VE) then
			local _VF = _VE.Position
			local _VG, _VH = _Vm.AbsolutePosition, _Vm.AbsoluteSize
			if _VF.X < _VG.X or _VF.X > _VG.X + _VH.X or _VF.Y < _VG.Y or _VF.Y > _VG.Y + _VH.Y then
				task.defer(_ea.closeDropdown)
			end
		end
	end)
end

local function _VI(_VJ, _VK, _VL, _VM, _VN)
	
	if type(_VM) == string.char(116,97,98,108,101) and #_VM >= 2 and #_VM <= 4 then
		local _VO = 0
		for _VP, _VQ in _VM do
			_VO += #tostring(_VQ)
		end
		if _VO <= 30 then
			local _VR = _TE(_VJ, _VN and 52 or 44)
			table.insert(_ea.searchIndex, { text = _VK, row = _VR, name = _VK })
			local _VS = _Ur(_VR, _VK, _VN and string.char(32) or nil, 270)
			local _VT = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.bg, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Parent = _VR })
			_Oi(_VT, 15)
			_Oq(_VT, 2, 2, 2, 2)
			_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _VT })
			local _VU = {}
			for _VV, _VW in _VM do
				local _VX = _Qo({ Text = tostring(_VW), TextSize = 12, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, Radius = 13, LayoutOrder = _VV, BackgroundColor3 = _cJ.bg, Sound = string.char(116,97,98), Parent = _VT }, function()
					_ex(_VL, _VW)
				end)
				_Oq(_VX, 0, 12, 0, 12)
				_VU[_VW] = _VX
			end
			local function _VY()
				for _VZ, _Wa in _VU do
					local _Wb = _dO[_VL] == _VZ
					_Qk(_Wa, _Wb and _cJ.pillOn or _cJ.bg, _Wb and _cJ.pillOn or _cJ.panel2)
					_Wa.TextColor3 = _Wb and _cJ.pillOnText or _cJ.sub
					_Wa.FontFace = _Wb and _cO or _cN
				end
				if _VS and _VN then
					_VS.Text = _VN[_dO[_VL]] or ""
				end
			end
			_Uh(_VL, _VY)
			_VY()
			return _VR
		end
	end
	local _Wc = _TE(_VJ, _VN and 52 or 40)
	table.insert(_ea.searchIndex, { text = _VK, row = _Wc, name = _VK })
	local _Wd = _Ur(_Wc, _VK, _VN and string.char(32) or nil, 224)
	local _We = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(206, 30), Position = UDim2.new(1, -214, 0.5, -15), BackgroundColor3 = _cJ.panel2, Parent = _Wc })
	_Oi(_We, 8)
	_Ol(_We, _cJ.stroke, 1, 0.4)
	local function _Wf()
		return type(_VM) == string.char(102,117,110,99,116,105,111,110) and _VM() or _VM
	end
	local function _Wg(_Wh)
		local _Wi = _Wf()
		if #_Wi == 0 then
			return
		end
		local _Wj = table.find(_Wi, _dO[_VL]) or 1
		_ex(_VL, _Wi[(_Wj - 1 + _Wh) % #_Wi + 1])
	end
	local _Wk = _Qo({ Text = string.char(226,128,185), TextSize = 18, Size = UDim2.fromOffset(28, 30), BackgroundColor3 = _cJ.panel2, Sound = string.char(116,97,98), Parent = _We }, function()
		_Wg(-1)
	end)
	local _Wl = _Qo({ Text = string.char(226,128,186), TextSize = 18, Size = UDim2.fromOffset(28, 30), Position = UDim2.new(1, -28, 0, 0), BackgroundColor3 = _cJ.panel2, Sound = string.char(116,97,98), Parent = _We }, function()
		_Wg(1)
	end)
	_Qz.put(_Wk, string.char(99,104,101,118,114,111,110,76,101,102,116), 14)
	_Qz.put(_Wl, string.char(99,104,101,118,114,111,110,82,105,103,104,116), 14)
	
	local _Wn = _Qo({
		Text = "", FontFace = _cN, TextSize = 12, Size = UDim2.new(1, -60, 1, -6), Position = UDim2.fromOffset(30, 3),
		BackgroundColor3 = _cJ.panel2, Radius = 6, Sound = false, Parent = _We,
	}, function()
		_ea.dropdown(_We, _Wf(), _dO[_VL], function(_Wm)
			_ex(_VL, _Wm)
		end)
	end)
	local function _Wo()
		_Wn.Text = tostring(_dO[_VL]) .. string.char(32,32,226,150,190)
		if _Wd and _VN then
			_Wd.Text = _VN[_dO[_VL]] or ""
		end
	end
	_Uh(_VL, _Wo)
	_Wo()
	return _Wc
end


do
	local _Wp = nil
	function _ea.closeColorPicker()
		if _Wp then
			_Wp.gui:Destroy()
			_Wp = nil
		end
	end
	function _ea.colorPicker(_Wq, _Wr, _Ws)
		_ea.closeColorPicker()
		_ea.closeDropdown()
		local _Wt = _Rr.Scale
		local _Wu, _Wv = 252, 236
		local _Ww = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.side, BorderSizePixel = 0, ZIndex = 60, Size = UDim2.fromOffset(_Wu, _Wv), Parent = _Ro })
		_NY(string.char(85,73,83,99,97,108,101), { Scale = _Wt, Parent = _Ww })
		_Oi(_Ww, 12)
		_Ol(_Ww, _cJ.accent, 1, 0.3)
		local _Wx, _Wy = _Wq.AbsolutePosition, _Wq.AbsoluteSize
		local _Wz = _Ro.AbsoluteSize
		local _WA = _Wx.Y + _Wy.Y + 6
		if _WA + _Wv * _Wt > _Wz.Y - 8 then
			_WA = _Wx.Y - _Wv * _Wt - 6
		end
		_Ww.Position = UDim2.fromOffset(math.clamp(_Wx.X + _Wy.X - _Wu * _Wt, 4, _Wz.X - _Wu * _Wt - 4), math.max(4, _WA))
		local _WB, _WC, _WD = _Wr:ToHSV()
		
		local _WE = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 61, Size = UDim2.fromOffset(196, 150), Position = UDim2.fromOffset(12, 12), Parent = _Ww })
		_Oi(_WE, 8)
		local _WF = _NY(string.char(70,114,97,109,101), { BorderSizePixel = 0, BackgroundColor3 = _dJ, ZIndex = 62, Size = UDim2.fromScale(1, 1), Parent = _WE })
		_Oi(_WF, 8)
		_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Transparency = NumberSequence.new(0, 1), Parent = _WF })
		local _WG = _NY(string.char(70,114,97,109,101), { BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 63, Size = UDim2.fromScale(1, 1), Parent = _WE })
		_Oi(_WG, 8)
		_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Transparency = NumberSequence.new(1, 0), Parent = _WG })
		local _WH = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, ZIndex = 64, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), Parent = _WE })
		_Oi(_WH, 7)
		_Ol(_WH, _dJ, 2, 0)
		
		local _WI = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BorderSizePixel = 0, BackgroundColor3 = _dJ, ZIndex = 61, Size = UDim2.fromOffset(20, 150), Position = UDim2.fromOffset(220, 12), Parent = _Ww })
		_Oi(_WI, 6)
		local _WJ = {}
		for _WK = 0, 6 do
			table.insert(_WJ, ColorSequenceKeypoint.new(_WK / 6, Color3.fromHSV((_WK / 6) % 1, 1, 1)))
		end
		_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_WJ), Parent = _WI })
		local _WL = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _dJ, BorderSizePixel = 0, ZIndex = 62, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(26, 6), Position = UDim2.fromScale(0.5, 0), Parent = _WI })
		_Oi(_WL, 3)
		_Ol(_WL, Color3.new(0, 0, 0), 1, 0.4)
		
		local _WM = _NY(string.char(70,114,97,109,101), { BorderSizePixel = 0, BackgroundColor3 = _Wr, ZIndex = 61, Size = UDim2.fromOffset(22, 44), Position = UDim2.fromOffset(12, 176), Parent = _Ww })
		_Oi(_WM, 6)
		local _WN = _NY(string.char(70,114,97,109,101), { BorderSizePixel = 0, BackgroundColor3 = _Wr, ZIndex = 61, Size = UDim2.fromOffset(30, 44), Position = UDim2.fromOffset(36, 176), Parent = _Ww })
		_Oi(_WN, 6)
		local _WO = _TU(_Ww, string.char(35,82,82,71,71,66,66), UDim2.fromOffset(86, 28), UDim2.fromOffset(76, 184))
		_WO.ZIndex = 61
		local _WP = _Qo({ Text = string.char(68,111,110,101), TextSize = 12, ZIndex = 61, Size = UDim2.fromOffset(70, 28), Position = UDim2.fromOffset(170, 184), BackgroundColor3 = _cJ.accent, Parent = _Ww }, function()
			_ea.closeColorPicker()
		end)
		_WP.ZIndex = 61
		local _WQ = 0
		local _WR = false
		local function _WS(_WT)
			local _WU = Color3.fromHSV(_WB, _WC, _WD)
			_WE.BackgroundColor3 = Color3.fromHSV(_WB, 1, 1)
			_WH.Position = UDim2.fromScale(_WC, 1 - _WD)
			_WH.BackgroundColor3 = _WU
			_WL.Position = UDim2.fromScale(0.5, _WB)
			_WN.BackgroundColor3 = _WU
			_WO.Text = string.char(35) .. _WU:ToHex():upper()
			if _WT then
				
				if os.clock() - _WQ > 0.05 then
					_WQ = os.clock()
					_Ws(_WU)
				elseif not _WR then
					_WR = true
					task.delay(0.06, function()
						_WR = false
						if _Wp and _Wp.gui == _Ww then
							_WQ = os.clock()
							_Ws(Color3.fromHSV(_WB, _WC, _WD))
						end
					end)
				end
			end
		end
		local _WV = nil
		local function _WW(_WX)
			if _WV == _WE then
				local _WY, _WZ = _WE.AbsolutePosition, _WE.AbsoluteSize
				_WC = math.clamp((_WX.X - _WY.X) / _WZ.X, 0, 1)
				_WD = 1 - math.clamp((_WX.Y - _WY.Y) / _WZ.Y, 0, 1)
			elseif _WV == _WI then
				local _Xa, _Xb = _WI.AbsolutePosition, _WI.AbsoluteSize
				_WB = math.clamp((_WX.Y - _Xa.Y) / _Xb.Y, 0, 0.999)
			end
			_WS(true)
		end
		for _Xc, _Xd in { _WE, _WI } do
			_Xd.InputBegan:Connect(function(_Xe)
				if _Qx(_Xe) then
					_WV = _Xd
					_WW(_Xe.Position)
				end
			end)
		end
		local _Xg = _h.InputChanged:Connect(function(_Xf)
			if _WV and (_Xf.UserInputType == Enum.UserInputType.MouseMovement or _Xf.UserInputType == Enum.UserInputType.Touch) then
				_WW(_Xf.Position)
			end
		end)
		local _Xi = _h.InputEnded:Connect(function(_Xh)
			if _WV and _Qx(_Xh) then
				_WV = nil
				_ea.sound(string.char(116,105,99,107))
			end
		end)
		_Ww.Destroying:Connect(function()
			_Xg:Disconnect()
			_Xi:Disconnect()
		end)
		_WO.FocusLost:Connect(function()
			local _Xj = _WO.Text:gsub(string.char(35), ""):gsub(string.char(37,115), "")
			if #_Xj == 6 and _Xj:match(string.char(94,37,120,43,36)) then
				_WB, _WC, _WD = Color3.fromHex(_Xj):ToHSV()
				_WS(true)
			else
				_WS(false)
			end
		end)
		_WS(false)
		_Wp = { gui = _Ww }
		_Ww.Size = UDim2.fromOffset(_Wu, 0)
		_Ww.ClipsDescendants = true
		_Ow(_Ww, 0.16, { Size = UDim2.fromOffset(_Wu, _Wv) })
		_ea.sound(string.char(112,111,112))
	end
	_E(_h.InputBegan, function(_Xk)
		if _Wp and _Qx(_Xk) then
			local _Xl = _Xk.Position
			local _Xm, _Xn = _Wp.gui.AbsolutePosition, _Wp.gui.AbsoluteSize
			if _Xl.X < _Xm.X or _Xl.X > _Xm.X + _Xn.X or _Xl.Y < _Xm.Y or _Xl.Y > _Xm.Y + _Xn.Y then
				local _Xo = _Wp.gui
				task.defer(function()
					if _Wp and _Wp.gui == _Xo then
						_ea.closeColorPicker()
					end
				end)
			end
		end
	end)
end



do
	local _Xp = {}
	function _ea.wheelRow(_Xq)
		table.insert(_Xp, _Xq)
	end
	local function _Xr(_Xs, _Xt)
		local _Xu, _Xv = _Xs.AbsolutePosition, _Xs.AbsoluteSize
		return _Xt.X >= _Xu.X and _Xt.X <= _Xu.X + _Xv.X and _Xt.Y >= _Xu.Y and _Xt.Y <= _Xu.Y + _Xv.Y
	end
	local function _Xw(_Xx)
		local _Xy = _Xx
		while _Xy and _Xy ~= _Ro do
			if _Xy:IsA(string.char(71,117,105,79,98,106,101,99,116)) and not _Xy.Visible then
				return false
			end
			_Xy = _Xy.Parent
		end
		return _Xy == _Ro and _Ro.Enabled
	end
	local function _Xz(_XA)
		for _XB, _XC in _Xp do
			if _XC.Parent and _XC.AbsoluteCanvasSize.X > _XC.AbsoluteWindowSize.X + 1 and _Xr(_XC, _XA) and _Xw(_XC) then
				return _XC
			end
		end
		return nil
	end
	local _XD = nil 
	local function _XE()
		if _XD then
			_XD.ScrollingEnabled = true
			_XD = nil
		end
	end
	local function _XF(_XG, _XH)
		local _XI = _XG.CanvasPosition.X
		local _XJ = _XG.AbsoluteCanvasSize.X - _XG.AbsoluteWindowSize.X
		return (_XH < 0 and _XI > 0.5) or (_XH > 0 and _XI < _XJ - 0.5)
	end
	_E(_h.InputChanged, function(_XK)
		if _XK.UserInputType == Enum.UserInputType.MouseMovement then
			local _XL = _Xz(_XK.Position)
			local _XM = _XL and _XL:FindFirstAncestorOfClass(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
			if _XM ~= _XD then
				_XE()
				if _XM then
					_XD = _XM
					_XM.ScrollingEnabled = false
				end
			end
		elseif _XK.UserInputType == Enum.UserInputType.MouseWheel then
			local _XN = _Xz(_XK.Position)
			if not _XN then
				_XE()
				return
			end
			
			local _XO = -_XK.Position.Z
			if _XO == 0 then
				return
			end
			_XO = _XO > 0 and 1 or -1
			if not _XF(_XN, _XO) then
				
				_XE()
				return
			end
			local _XP = _XN.AbsoluteCanvasSize.X - _XN.AbsoluteWindowSize.X
			local _XQ = math.clamp((_XN:GetAttribute(string.char(87,104,101,101,108,71,111,97,108)) or _XN.CanvasPosition.X) + _XO * 120, 0, _XP)
			_XN:SetAttribute(string.char(87,104,101,101,108,71,111,97,108), _XQ)
			_Ow(_XN, 0.18, { CanvasPosition = Vector2.new(_XQ, 0) })
			task.delay(0.2, function()
				if _XN:GetAttribute(string.char(87,104,101,101,108,71,111,97,108)) == _XQ then
					_XN:SetAttribute(string.char(87,104,101,101,108,71,111,97,108), nil)
				end
			end)
		end
	end)
end
local function _XR(_XS, _XT, _XU, _XV)
	local _XW = _TE(_XS, 64)
	table.insert(_ea.searchIndex, { text = _XT, row = _XW, name = _XT })
	_Qi({ Text = _XT, FontFace = _cN, Size = UDim2.new(1, -150, 0, 18), Position = UDim2.fromOffset(12, 7), Parent = _XW })
	local _XX = _TU(_XW, string.char(35,82,82,71,71,66,66), UDim2.fromOffset(92, 24), UDim2.new(1, -104, 0, 5))
	local _XY = {}
	local _XZ
	local function _Ya()
		local _Yb = _bt(_dO[_XU])
		_XX.Text = _Yb
		if _XZ then
			_XZ.BackgroundColor3 = _dO[_XU]
		end
		for _Yc, _Yd in _XY do
			_Yd.stroke.Transparency = _Yd.hex == _Yb and 0 or 1
		end
	end
	local function _Ye(_Yf)
		_ex(_XU, _Yf)
		if _XV then
			_XV()
		end
	end
	for _Yg, _Yh in _dG do
		local _Yi = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundColor3 = _Yh, Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(12 + (_Yg - 1) * 27, 36), Parent = _XW })
		_Oi(_Yi, 10)
		local _Yj = _Ol(_Yi, _cJ.text, 2, 1)
		_Yi.MouseButton1Click:Connect(function()
			_ea.sound(string.char(99,108,105,99,107))
			_Ye(_Yh)
		end)
		_Yi.MouseEnter:Connect(function()
			_ea.sound(string.char(104,111,118,101,114))
		end)
		table.insert(_XY, { hex = _bt(_Yh), stroke = _Yj })
	end
	
	local _Yk = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = string.char(43), FontFace = _cO, TextSize = 14, TextColor3 = _dJ, AutoButtonColor = false, BackgroundColor3 = _dJ, Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(12 + #_dG * 27, 36), Parent = _XW })
	_Oi(_Yk, 10)
	do
		local _Yl = {}
		for _Ym = 0, 6 do
			table.insert(_Yl, ColorSequenceKeypoint.new(_Ym / 6, Color3.fromHSV((_Ym / 6) % 1, 0.75, 1)))
		end
		_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 45, Color = ColorSequence.new(_Yl), Parent = _Yk })
		_NY(string.char(85,73,83,116,114,111,107,101), { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = _Yk })
	end
	_XZ = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundColor3 = _dO[_XU], Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -134, 0, 5), Parent = _XW })
	_Oi(_XZ, 6)
	_Ol(_XZ, _cJ.stroke, 1, 0)
	local function _Yn()
		_ea.sound(string.char(99,108,105,99,107))
		_ea.colorPicker(_XW, _dO[_XU], _Ye)
	end
	_Yk.MouseButton1Click:Connect(_Yn)
	_XZ.MouseButton1Click:Connect(_Yn)
	_Yk.MouseEnter:Connect(function()
		_ea.sound(string.char(104,111,118,101,114))
	end)	_XX.FocusLost:Connect(function()
		local _Yo = _XX.Text:gsub(string.char(35), ""):gsub(string.char(37,115), "")
		
		if #_Yo == 6 and _Yo:match(string.char(94,37,120,43,36)) and (string.char(35) .. _Yo:upper()) ~= _bt(_dO[_XU]) then
			_Ye(Color3.fromHex(_Yo))
		end
		_Ya()
	end)
	_Uh(_XU, _Ya)
	_Ya()
	return _XW
end

local function _Yp(_Yq, _Yr)
	local _Ys = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _Yq })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Ys })
	local _Yt = {}
	for _Yu, _Yv in _Yr do
		_Yt[_Yu] = _Qo({
			Text = _Yv[1], Size = UDim2.fromOffset(_Yv.width or 110, 32), LayoutOrder = _Yu, BackgroundColor3 = _Yv.color or _cJ.panel2,
			TextColor3 = _Yv.textColor or _cJ.text, TextSize = 12, Parent = _Ys,
		}, _Yv[2])
	end
	return _Ys, _Yt
end

local function _Yw(_Yx)
	return string.format(string.char(37,100,37,37), math.floor(_Yx * 100 + 0.5))
end
local function _Yy(_Yz)
	return string.format(string.char(37,46,49,102,32,115,116), _Yz)
end
local function _YA()
	_ex(string.char(108,111,111,107), string.char(67,117,115,116,111,109))
end


local _YB = _Tz(string.char(79,118,101,114,118,105,101,119), string.char(72,111,109,101), (string.char(81,117,105,99,107,32,115,119,105,116,99,104,101,115,44,32,115,108,105,100,101,114,115,32,97,110,100,32,116,105,109,105,110,103,46,32,84,104,101,32,112,108,97,121,101,114,32,105,115,32,111,110,32,116,104,101,32,99,97,114,100,32,116,111)..string.char(32,116,104,101,32,108,101,102,116,46)))
local _YC = _TE(_YB, 96)
_YC.Visible = false 
local _YD = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(72, 72), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = _dJ, ClipsDescendants = true, Parent = _YC })
_Oi(_YD, 8)
local _YE = _NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 45, Color = ColorSequence.new(_cJ.accentDim, _cJ.panel2), Parent = _YD })
local _YF = _Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 26, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _YD })
local _YG = _NY(string.char(73,109,97,103,101,76,97,98,101,108), { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Image = "", ScaleType = Enum.ScaleType.Crop, Parent = _YD })
_Oi(_YG, 8)
local _YH = _Qi({ Text = string.char(78,111,116,104,105,110,103,32,112,108,97,121,105,110,103), FontFace = _cO, TextSize = 16, Size = UDim2.new(1, -108, 0, 20), Position = UDim2.fromOffset(96, 12), Parent = _YC })
local _YI = _Qi({ Text = string.char(80,105,99,107,32,97,32,115,111,110,103,32,105,110,32,77,117,115,105,99,44,32,111,114,32,112,108,97,121,32,83,112,111,116,105,102,121), TextColor3 = _cJ.sub, TextSize = 12, Size = UDim2.new(1, -108, 0, 16), Position = UDim2.fromOffset(96, 33), Parent = _YC })
local _YJ = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(96, 16), Position = UDim2.fromOffset(96, 53), BackgroundColor3 = _bF(30, 70, 50), Parent = _YC })
_Oi(_YJ, 4)
local _YK = _Qi({ Text = string.char(226,128,162,32,76,121,114,105,99,115,32,115,121,110,99,101,100), FontFace = _cN, TextSize = 10, TextColor3 = _cJ.good, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _YJ })
local _YL = _Qi({ Text = string.char(48,58,48,48,32,47,32,48,58,48,48), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(120, 16), Position = UDim2.fromOffset(200, 53), Parent = _YC })
local _YM = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundColor3 = _cJ.panel3, Size = UDim2.new(1, -108, 0, 4), Position = UDim2.fromOffset(96, 78), Parent = _YC })
_Oi(_YM, 2)
local _YN = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _YM })
_Oi(_YN, 2)
local _YO = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.text, Size = UDim2.fromOffset(10, 10), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Parent = _YM })
_Oi(_YO, 5)
local function _YP(_YQ)
	local _YR = _dT.duration()
	if _YR > 0 then
		_dT.seek(_X((_YQ.X - _YM.AbsolutePosition.X) / math.max(1, _YM.AbsoluteSize.X)) * _YR)
	end
end
_YM.InputBegan:Connect(function(_YS)
	if _Qx(_YS) then
		_Rl = _YP
		_YP(_YS.Position)
	end
end)
local _YT = _TQ(_YB, "", _cJ.dim)

local _YU = _TE(_YB, 58)
_YU.Visible = false
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), {
	FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center,
	VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _YU,
})
local function _YV(_YW, _YX, _YY, _YZ)
	return _Qo({ Text = _YW, TextSize = _YY == 44 and 17 or 14, Size = UDim2.fromOffset(_YY, _YY), Radius = _YY // 2, BackgroundColor3 = _cJ.panel2, LayoutOrder = _YX, Parent = _YU }, _YZ)
end
local _Za = _YV(string.char(226,135,132), 1, 34, function()
	_ex(string.char(115,104,117,102,102,108,101), not _dO.shuffle)
end)
_Qz.put(_Za, string.char(115,104,117,102,102,108,101), 16)
do
	local _Zb = _YV(string.char(226,151,128,226,151,128), 2, 34, function()
		_dU.prev()
	end)
	_Zb.TextSize = 13
	_Qz.put(_Zb, string.char(112,114,101,118), 14)
end
local _Zc = _YV(string.char(226,150,182), 3, 44, function()
	_dT.toggle()
end)
_Qk(_Zc, _cJ.accent, _cJ.accentHi)
_Qz.pauseBars(_Zc, 16)
_Qz.put(_YV(string.char(226,150,160), 4, 34, function()
	_dT.stop()
end), string.char(115,116,111,112), 13)
do
	local _Zd = _YV(string.char(226,150,182,226,150,182), 5, 34, function()
		_dU.next()
	end)
	_Zd.TextSize = 13
	_Qz.put(_Zd, string.char(110,101,120,116), 14)
end
local _Zf = _YV(string.char(226,136,158), 6, 34, function()
	local _Ze = table.find(_dD, _dO.repeatMode) or 1
	_ex(string.char(114,101,112,101,97,116,77,111,100,101), _dD[_Ze % #_dD + 1])
end)
_Qz.put(_Zf, string.char(114,101,112,101,97,116), 16)
_UI(_YB, string.char(86,111,108,117,109,101), string.char(118,111,108,117,109,101), 0, 2, 0.01, _Yw).Visible = false
local _Zg = _TE(_YB, 66)
_Zg.Visible = false
_Qi({ Text = string.char(78,79,87,32,83,73,78,71,73,78,71), FontFace = _cO, TextSize = 9, TextColor3 = _cJ.dim, Size = UDim2.new(1, -24, 0, 12), Position = UDim2.fromOffset(12, 8), Parent = _Zg })
local _Zh = _Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 15, TextColor3 = _cJ.accentHi, Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 22), Parent = _Zg })
local _Zi = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(12, 44), Parent = _Zg })


do
	local _Zj = _TE(_YB, 128)
	_Qi({ Text = string.char(76,89,82,73,67,83,32,84,73,77,73,78,71,32,70,79,82,32,84,72,73,83,32,83,79,78,71), FontFace = _cO, TextSize = 9, TextColor3 = _cJ.dim, Size = UDim2.new(1, -110, 0, 12), Position = UDim2.fromOffset(12, 8), Parent = _Zj })
	local _Zk = _Qi({ Text = "", FontFace = _cN, TextSize = 11, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(150, 12), Position = UDim2.new(1, -162, 0, 8), Parent = _Zj })
	local _Zl = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 24), Parent = _Zj })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _Zl })
	local _Zm = {
		{ string.char(76,97,116,101,114,32,48,46,53), -0.5 }, { string.char(76,97,116,101,114,32,48,46,49), -0.1 }, { string.char(84,65,80), 0 }, { string.char(83,111,111,110,101,114,32,48,46,49), 0.1 }, { string.char(83,111,111,110,101,114,32,48,46,53), 0.5 }, { string.char(82,101,115,121,110,99), string.char(114,101,115,121,110,99) }, { string.char(82,101,115,101,116), nil },
	}
	for _Zn, _Zo in _Zm do
		local _Zp = _Zo[1] == string.char(84,65,80)
		local _Zq = _Qo({
			Text = _Zo[1], TextSize = 11, Size = UDim2.new(1 / #_Zm, -5, 1, 0), LayoutOrder = _Zn,
			BackgroundColor3 = _Zp and _cJ.accent or _cJ.panel2, Parent = _Zl,
		}, function()
			if _Zp then
				_dW.tap()
			elseif _Zo[2] == string.char(114,101,115,121,110,99) then
				_dW.resync()
			elseif _Zo[2] then
				_dW.nudge(_Zo[2])
			else
				_dW.reset()
			end
		end)
		if _Zp then
			_Qk(_Zq, _cJ.accent, _cJ.accentHi)
		end
	end
	
	local _Zr = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 28), Position = UDim2.fromOffset(12, 58), Parent = _Zj })
	local _Zs = _Qi({ Text = "", TextSize = 10, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(1, -150, 1, 0), Position = UDim2.fromOffset(150, 0), Parent = _Zr })
	local _Zt
	_Zt = _Qo({ Text = string.char(79,116,104,101,114,32,108,121,114,105,99,115,32,118,101,114,115,105,111,110,115), TextSize = 11, Size = UDim2.fromOffset(142, 28), BackgroundColor3 = _cJ.panel2, Parent = _Zr }, function()
		local _Zu = _dT.song()
		if not _Zu then
			_ea.toast(string.char(80,105,99,107,32,97,32,115,111,110,103,32,102,105,114,115,116))
			return
		end
		if not _ei.available then
			_ea.toast(string.char(79,110,108,105,110,101,32,108,111,111,107,117,112,32,105,115,32,110,111,116,32,97,118,97,105,108,97,98,108,101,32,104,101,114,101))
			return
		end
		if _ea.versionsBusy then
			return
		end
		_ea.versionsBusy = true
		_Zt.Text = string.char(83,101,97,114,99,104,105,110,103,226,128,166)
		task.spawn(function()
			local _Zv = _dT.duration()
			local _Zw, _Zx = pcall(_ei.versions, _Zu.title, _Zu.mainArtist or _Zu.artist, _Zv)
			_ea.versionsBusy = false
			_Zt.Text = string.char(79,116,104,101,114,32,108,121,114,105,99,115,32,118,101,114,115,105,111,110,115)
			if not _Zw or type(_Zx) ~= string.char(116,97,98,108,101) or #_Zx == 0 then
				_ea.toast(string.char(78,111,32,111,116,104,101,114,32,116,105,109,101,100,32,108,121,114,105,99,115,32,102,111,117,110,100,32,102,111,114,32,116,104,105,115,32,115,111,110,103))
				return
			end
			local _Zy = {}
			for _Zz, _ZA in _Zx do
				local _ZB = _ZA.dur and _bm(_ZA.dur) or string.char(63,58,63,63)
				local _ZC = ""
				if _ZA.dur and _Zv > 0 then
					local _ZD = _ZA.dur - _Zv
					_ZC = math.abs(_ZD) < 2 and string.char(32,226,156,147,32,115,97,109,101,32,108,101,110,103,116,104) or (string.char(32,32,40,37,115,37,100,115,41)):format(_ZD > 0 and string.char(43) or string.char(45), math.floor(math.abs(_ZD) + 0.5))
				end
				_Zy[_Zz] = (string.char(37,100,46,32,37,115,32,37,115,32,194,183,32,37,115,37,115,32,194,183,32,37,115)):format(_Zz, _ZA.source, _ZA.kind == string.char(119,111,114,100) and string.char(119,111,114,100,45,116,105,109,101,100) or string.char(108,105,110,101,45,116,105,109,101,100), _ZB, _ZC, _ZA.name)
			end
			_ea.dropdown(_Zj, _Zy, nil, function(_ZE)
				local _ZF = table.find(_Zy, _ZE)
				local _ZG = _ZF and _Zx[_ZF]
				if not _ZG or _dT.song() ~= _Zu then
					return
				end
				_dU.setLyrics(_Zu, string.char(35,32,76,121,114,105,99,115,51,68,58,32,118,101,114,115,105,111,110,32,112,105,99,107,101,100,32,98,121,32,121,111,117,32,40) .. _ZG.source .. string.char(41,10) .. _ZG.text)
				local _ZH = _dW.songKey(_Zu)
				if _ZH then
					_dO.songOffsets[_ZH] = nil
					_dO.songRates[_ZH] = nil
					_dW.taps[_ZH] = nil
				end
				_dW.forceJump = true
				
				
				local _ZI = string.char(85,115,105,110,103,32,118,101,114,115,105,111,110,32) .. _ZF .. string.char(46,32,84,97,112,32,97,108,111,110,103,32,105,102,32,105,116,39,115,32,115,116,105,108,108,32,97,32,108,105,116,116,108,101,32,111,102,102,46)
				if not _Zu.spotify and not _dT.preview and _ZG.dur and _Zv > 0 then
					local _ZJ = _ZG.dur / _Zv
					if math.abs(_ZJ - 1) > 0.025 and _ZJ > 0.7 and _ZJ < 1.45 then
						_dW.setRate(_Zu, _ZJ)
						_ZI = (string.char(85,115,105,110,103,32,118,101,114,115,105,111,110,32,37,100,44,32,115,116,114,101,116,99,104,101,100,32,116,111,32,102,105,116,32,40,116,104,105,115,32,117,112,108,111,97,100,32,112,108,97,121,115,32,97,116,32,37,46,50,102,120,41,46)):format(_ZF, _ZJ)
					end
				end
				_eb.schedule()
				_ep(string.char(115,111,110,103,115,121,110,99))
				_ea.toast(_ZI)
			end)
		end)
	end)
	_Qi({
		Text = (string.char(76,121,114,105,99,115,32,108,97,116,101,32,111,114,32,101,97,114,108,121,63,32,80,114,101,115,115,32,84,65,80,32,40,111,114,32,116,104,101,32,39,32,107,101,121,41,32,116,104,101,32,109,111,109,101,110,116,32,121,111,117,32,104,101)..string.char(97,114,32,97,32,108,105,110,101,32,115,116,97,114,116,44,32,111,110,32,51,32,111,114,32,109,111,114,101,32,108,105,110,101,115,32,116,104,114,111,117,103,104,32,116,104,101,32,115,111,110,103,58,32,105,116,32,119,111,114,107,115,32,111)..string.char(117,116,32,116,104,101,32,116,105,109,105,110,103,44,32,97,110,100,32,116,104,101,32,115,112,101,101,100,32,111,102,32,115,112,101,100,45,117,112,32,115,111,110,103,115,46,32,87,114,111,110,103,32,119,111,114,100,115,63,32,84,114,121,32)..string.char(97,110,111,116,104,101,114,32,118,101,114,115,105,111,110,46)),
		TextSize = 10, TextColor3 = _cJ.dim, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		Size = UDim2.new(1, -24, 0, 34), Position = UDim2.fromOffset(12, 90), Parent = _Zj,
	})
	local function _ZK()
		local _ZL = _dT.song()
		local _ZM = _dW.songKey(_ZL)
		if not _ZM then
			_Zk.Text = string.char(110,111,32,115,111,110,103)
			_Zs.Text = ""
			return
		end
		local _ZN = _dW.songOffset(_ZL)
		local _ZO = _dW.songRate(_ZL)
		_Zk.Text = (_ZN == 0 and string.char(97,115,32,105,110,32,116,104,101,32,102,105,108,101) or (string.char(37,43,46,50,102,115,32,37,115)):format(_ZN, _ZN > 0 and string.char(115,111,111,110,101,114) or string.char(108,97,116,101,114))) .. (_ZO ~= 1 and (string.char(32,32,194,183,32,32,37,46,51,102,120)):format(_ZO) or "")
		local _ZP = {}
		local _ZQ = _dW.taps[_ZM]
		if _ZQ and #_ZQ > 0 then
			table.insert(_ZP, #_ZQ .. (#_ZQ == 1 and string.char(32,116,97,112) or string.char(32,116,97,112,115)))
		end
		if _ej.active then
			local _ZR = _ej.clockWin
			if _dO.spotifyClock ~= string.char(80,114,101,99,105,115,101) then
				table.insert(_ZP, string.char(83,112,111,116,105,102,121,32,116,105,109,105,110,103,58,32,115,109,111,111,116,104))
			elseif _ZR and _ZR.song == _ZL then
				table.insert(_ZP, (string.char(83,112,111,116,105,102,121,32,116,105,109,105,110,103,32,194,177,37,46,50,102,115)):format(math.max(0.01, (_ZR.hi - _ZR.lo) / 2)))
			else
				table.insert(_ZP, string.char(83,112,111,116,105,102,121,32,116,105,109,105,110,103,58,32,115,101,116,116,108,105,110,103,226,128,166))
			end
		end
		if _dT.playing and _dW.drift then
			local _ZS = _dW.drift
			table.insert(_ZP, 1, math.abs(_ZS) < 0.08 and string.char(111,110,32,116,105,109,101) or (string.char(37,46,49,102,115,32,37,115)):format(math.abs(_ZS), _ZS > 0 and string.char(108,97,116,101) or string.char(101,97,114,108,121)))
		end
		_Zs.Text = table.concat(_ZP, string.char(32,32,194,183,32,32))
	end
	_em(string.char(115,111,110,103,115,121,110,99), _ZK)
	_em(string.char(115,111,110,103), _ZK)
	_ZK()
	task.spawn(function()
		while _x.alive do
			task.wait(0.4)
			if _Zj.Parent and _Zj.AbsoluteSize.Y > 0 and _Ro.Enabled then
				_ZK()
			end
		end
	end)end


;(function()
	local _ZT = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accentDim, Size = UDim2.new(1, 0, 0, 64), LayoutOrder = -10, Parent = _YB })
	_Oi(_ZT, 14)
	_Ol(_ZT, _cJ.accent, 1, 0.3)
	_Qi({ Text = string.char(67,111,110,110,101,99,116,32,121,111,117,114,32,83,112,111,116,105,102,121), FontFace = _cO, TextSize = 15, Size = UDim2.new(1, -170, 0, 20), Position = UDim2.fromOffset(14, 12), Parent = _ZT })
	_Qi({ Text = (string.char(84,104,101,110,32,116,104,101,32,108,121,114,105,99,115,32,102,111,108,108,111,119,32,119,104,97,116,101,118,101,114,32,121,111,117,32,112,108,97,121,46,32,84,97,107,101,115,32,97,98,111,117,116,32,50,32,109,105,110,117,116,101,115,44)..string.char(32,111,110,99,101,46)), TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(14, 34), Parent = _ZT })
	local _ZU = _Qo({ Text = string.char(67,111,110,110,101,99,116,32,32,226,134,146), FontFace = _cO, TextSize = 13, Size = UDim2.fromOffset(130, 36), Position = UDim2.new(1, -144, 0.5, -18), Radius = 18, BackgroundColor3 = _cJ.accent, TextColor3 = _dJ, Parent = _ZT }, function()
		_ea.openTab(string.char(83,112,111,116,105,102,121))
	end)
	_Qk(_ZU, _cJ.accent, _cJ.accentHi)
	local function _ZV()
		_ZT.Visible = not _ej.connected()
	end
	_em(string.char(115,112,111,116,105,102,121), _ZV)
	_ZV()
end)()


do
	_TJ(_YB, string.char(81,117,105,99,107,32,115,119,105,116,99,104,101,115))
	local function _ZW(_ZX, _ZY, _ZZ, _baa, _bab)
		local _bac = _Qo({
			Text = _ZY, TextSize = 12, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, Radius = 15,
			BackgroundColor3 = _cJ.panel2, LayoutOrder = _bab or 0, Sound = false, Parent = _ZX,
		}, _baa)
		_Oq(_bac, 0, 14, 0, 14)
		local _bad = _Ol(_bac, _cJ.stroke, 1, 0.4)
		local function _bae()
			local _baf = _ZZ()
			_Qk(_bac, _baf and _cJ.accent or _cJ.panel2, _baf and _cJ.accentHi or _cJ.panel3)
			_bac.TextColor3 = _baf and _dJ or _cJ.sub
			_bad.Color = _baf and _cJ.accentHi or _cJ.stroke
		end
		_bae()
		return _bac, _bae
	end
	local function _bag(_bah)
		local _bai = _NY(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), {
			Size = UDim2.new(1, 0, 0, _bah), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
			ScrollBarImageColor3 = _cJ.panel3, ScrollingDirection = Enum.ScrollingDirection.X, AutomaticCanvasSize = Enum.AutomaticSize.X,
			CanvasSize = UDim2.new(), LayoutOrder = _Tv(), Parent = _YB,
		})
		_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center, Parent = _bai })
		_Oq(_bai, 2, 2, 4, 2)
		_ea.wheelRow(_bai)
		return _bai
	end
	
	local _baj = _bag(38)
	for _bak, _bal in {
		{ string.char(76,121,114,105,99,115), string.char(108,121,114,105,99,115,69,110,97,98,108,101,100) }, { string.char(65,108,98,117,109,32,97,114,116,32,105,110,32,115,107,121), string.char(115,107,121,65,114,116) }, { string.char(77,111,118,101,32,119,105,116,104,32,109,117,115,105,99), string.char(109,117,115,105,99,82,101,97,99,116,105,118,101) },
		{ string.char(86,105,115,117,97,108,105,122,101,114), string.char(118,105,115,117,97,108,105,122,101,114) }, { string.char(71,114,111,117,110,100,32,103,108,111,119), string.char(103,114,111,117,110,100,71,108,111,119) }, { string.char(84,111,112,32,72,85,68), string.char(104,117,100,66,97,114) }, { string.char(65,98,111,118,101,32,103,114,111,117,110,100), string.char(97,98,111,118,101,71,114,111,117,110,100) }, { string.char(65,118,111,105,100,32,119,97,108,108,115), string.char(97,118,111,105,100,87,97,108,108,115) }, { string.char(68,111,100,103,101,32,98,108,111,99,107,115), string.char(100,111,100,103,101,66,108,111,99,107,115) }, { string.char(82,101,97,99,116,32,116,111,32,109,101), string.char(114,101,97,99,116,84,111,89,111,117) }, { string.char(77,101,110,117,32,115,111,117,110,100,115), string.char(117,105,83,111,117,110,100,115) },
	} do
		local _bam, _ban = _ZW(_baj, _bal[1], function()
			return _dO[_bal[2]]
		end, function()
			_ex(_bal[2], not _dO[_bal[2]])
			_ea.sound(_dO[_bal[2]] and string.char(111,110) or string.char(111,102,102))
		end, _bak)
		_Uh(_bal[2], _ban)
	end
	
	_TQ(_YB, string.char(81,117,105,99,107,32,115,116,121,108,101), _cJ.dim)
	local _bao = _bag(38)
	local _bap = { glow = true, outline = true, shadow = true, useGradient = true, rainbow = true, shimmer = true, wobble = true }
	for _baq, _bar in {
		{ string.char(51,68,32,116,101,120,116), string.char(116,101,120,116,51,68) }, { string.char(71,108,111,119), string.char(103,108,111,119) }, { string.char(79,117,116,108,105,110,101), string.char(111,117,116,108,105,110,101) }, { string.char(83,104,97,100,111,119), string.char(115,104,97,100,111,119) }, { string.char(71,114,97,100,105,101,110,116), string.char(117,115,101,71,114,97,100,105,101,110,116) },
		{ string.char(82,97,105,110,98,111,119), string.char(114,97,105,110,98,111,119) }, { string.char(83,104,105,110,101), string.char(115,104,105,109,109,101,114) }, { string.char(87,111,98,98,108,101), string.char(119,111,98,98,108,101) }, { string.char(72,105,103,104,108,105,103,104,116,32,115,117,110,103), string.char(104,105,103,104,108,105,103,104,116,83,117,110,103) },
		{ string.char(68,105,109,32,117,112,99,111,109,105,110,103), string.char(107,97,114,97,111,107,101,68,105,109) }, { string.char(66,105,103,103,101,114,32,99,104,111,114,117,115), string.char(99,104,111,114,117,115,66,111,111,115,116) }, { string.char(83,109,97,108,108,32,97,100,45,108,105,98,115), string.char(97,100,108,105,98,83,116,121,108,101) }, { string.char(70,111,108,108,111,119,32,118,105,101,119), string.char(102,111,108,108,111,119,86,105,101,119) },
	} do
		local _bas, _bat = _ZW(_bao, _bar[1], function()
			return _dO[_bar[2]]
		end, function()
			_ex(_bar[2], not _dO[_bar[2]])
			if _bap[_bar[2]] then
				_ex(string.char(108,111,111,107), string.char(67,117,115,116,111,109))
			end
			_ea.sound(_dO[_bar[2]] and string.char(111,110) or string.char(111,102,102))
		end, _baq)
		_Uh(_bar[2], _bat)
	end
	_TQ(_YB, string.char(81,117,105,99,107,32,101,102,102,101,99,116,115), _cJ.dim)
	local _bau = _bag(38)
	for _bav, _baw in {
		{ string.char(70,105,114,101,119,111,114,107,115), string.char(99,104,111,114,117,115,70,105,114,101,119,111,114,107,115) }, { string.char(83,107,121,32,98,101,97,109,115), string.char(115,107,121,66,101,97,109,115) }, { string.char(83,112,97,114,107,115), string.char(119,111,114,100,66,117,114,115,116) }, { string.char(83,104,111,99,107,119,97,118,101), string.char(115,104,111,99,107,119,97,118,101) },
		{ string.char(67,111,110,102,101,116,116,105), string.char(115,111,110,103,67,111,110,102,101,116,116,105) }, { string.char(83,111,110,103,32,105,110,116,114,111), string.char(115,111,110,103,73,110,116,114,111) }, { string.char(65,117,114,97), string.char(97,117,114,97) }, { string.char(67,97,109,101,114,97,32,115,104,97,107,101), string.char(99,97,109,101,114,97,83,104,97,107,101) },
		{ string.char(83,107,121,32,101,102,102,101,99,116,115), string.char(115,107,121,80,97,114,116,105,99,108,101,115) }, { string.char(83,107,121,32,112,117,108,115,101), string.char(115,107,121,66,101,97,116) }, { string.char(83,119,101,97,114,32,99,111,108,111,117,114), string.char(115,119,101,97,114,82,101,100) },
	} do
		if _dH[_baw[2]] == nil then
			continue
		end
		local _bax, _bay = _ZW(_bau, _baw[1], function()
			return _dO[_baw[2]]
		end, function()
			_ex(_baw[2], not _dO[_baw[2]])
			_ea.sound(_dO[_baw[2]] and string.char(111,110) or string.char(111,102,102))
		end, _bav)
		_Uh(_baw[2], _bay)
	end
	
	_TQ(_YB, string.char(68,105,115,112,108,97,121), _cJ.dim)
	local _baz = _bag(38)
	for _baA, _baB in _dz do
		local _baC, _baD = _ZW(_baz, _baB, function()
			return _dO.display == _baB
		end, function()
			_ex(string.char(100,105,115,112,108,97,121), _baB)
			_ea.sound(string.char(116,97,98))
		end, _baA)
		_Uh(string.char(100,105,115,112,108,97,121), _baD)
	end
	
	_TQ(_YB, string.char(76,111,111,107), _cJ.dim)
	local _baE = _bag(48)
	for _baF, _baG in _dv do
		local _baH = _Qo({ Text = "", Size = UDim2.fromOffset(112, 40), Radius = 9, BackgroundColor3 = _cJ.panel2, LayoutOrder = _baF, Sound = string.char(116,97,98), Parent = _baE }, function()
			_eg.apply(_baG.name)
		end)
		local _baI = _Qi({ Text = _baG.name, FontFace = _dt(_baG.font), TextSize = 15, TextColor3 = _baG.color2 and _dJ or _baG.color, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _baH })
		if _baG.color2 then
			_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_baG.color, _baG.color2), Parent = _baI })
		end
		if _baG.outline then
			_NY(string.char(85,73,83,116,114,111,107,101), { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Color = _baG.outline, Thickness = 1.5, Parent = _baI })
		end
		local _baJ = _Ol(_baH, _cJ.accentHi, 2, 1)
		local function _baK()
			_baJ.Transparency = _dO.look == _baG.name and 0 or 1
		end
		_Uh(string.char(108,111,111,107), _baK)
		_baK()
	end
	
	_TQ(_YB, string.char(83,107,121), _cJ.dim)
	local _baL = _bag(58)
	for _baM, _baN in _tJ do
		local _baO = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, Size = UDim2.fromOffset(96, 50), BackgroundColor3 = _dJ, LayoutOrder = _baM, Parent = _baL })
		_Oi(_baO, 9)
		_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_baN.thumb[1], _baN.thumb[2]), Parent = _baO })
		_Qi({ Text = _baN.name, FontFace = _cO, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Bottom, Size = UDim2.new(1, 0, 1, -5), TextStrokeTransparency = 0.5, Parent = _baO })
		local _baP = _Ol(_baO, _dJ, 2, 1)
		_baO.MouseEnter:Connect(function()
			_ea.sound(string.char(104,111,118,101,114))
		end)
		_baO.MouseButton1Click:Connect(function()
			_ea.sound(string.char(116,97,98))
			_ex(string.char(115,107,121), _baN.name)
		end)
		local function _baQ()
			_baP.Transparency = _dO.sky == _baN.name and 0 or 1
		end
		_Uh(string.char(115,107,121), _baQ)
		_baQ()
	end
end


;(function()
	local function _baR(_baS)
		return (string.char(37,46,49,102,32,115,116,117,100,115)):format(_baS)
	end
	local function _baT(_baU)
		return math.floor(_baU * 100 + 0.5) .. string.char(37)
	end
	local function _baV(_baW)
		return (string.char(37,46,50,102,120)):format(_baW)
	end
	_TJ(_YB, string.char(81,117,105,99,107,32,116,117,110,101))
	_VI(_YB, string.char(65,110,105,109,97,116,105,111,110), string.char(97,110,105,109,97,116,105,111,110), _dB, _dC)
	_VI(_YB, string.char(82,101,118,101,97,108), string.char(114,101,118,101,97,108), { string.char(78,111,114,109,97,108), string.char(79,110,101,32,108,105,110,101), string.char(79,110,101,32,119,111,114,100) }, {
		Normal = string.char(67,117,114,114,101,110,116,32,108,105,110,101,44,32,112,108,117,115,32,101,97,114,108,105,101,114,32,108,105,110,101,115,32,112,101,114,32,116,104,101,32,84,114,97,105,108,32,115,101,116,116,105,110,103,46),
		[string.char(79,110,101,32,108,105,110,101)] = string.char(79,110,108,121,32,116,104,101,32,108,105,110,101,32,98,101,105,110,103,32,115,117,110,103,32,114,105,103,104,116,32,110,111,119,32,45,32,110,111,116,104,105,110,103,32,98,101,102,111,114,101,32,111,114,32,97,102,116,101,114,46),
		[string.char(79,110,101,32,119,111,114,100)] = string.char(79,110,108,121,32,116,104,101,32,115,105,110,103,108,101,32,119,111,114,100,32,98,101,105,110,103,32,115,117,110,103,32,114,105,103,104,116,32,110,111,119,46),
	})
	_XR(_YB, string.char(76,121,114,105,99,115,32,99,111,108,111,117,114), string.char(116,101,120,116,67,111,108,111,114), _YA)
	_UI(_YB, string.char(76,121,114,105,99,115,32,115,105,122,101), string.char(116,101,120,116,83,105,122,101), 0.5, 20, 0.1, _baR)
	_UI(_YB, string.char(68,105,115,116,97,110,99,101), string.char(100,105,115,116,97,110,99,101), 5, 500, 1, _baR)
	_UI(_YB, string.char(72,101,105,103,104,116), string.char(104,101,105,103,104,116), -15, 80, 0.5, _baR)
	_UI(_YB, string.char(83,107,121,32,104,101,105,103,104,116), string.char(115,107,121,65,108,116,105,116,117,100,101), 10, 800, 5, _baR)
	_UI(_YB, string.char(83,117,114,114,111,117,110,100,32,99,111,112,105,101,115), string.char(115,117,114,114,111,117,110,100,67,111,117,110,116), 2, 16, 1, function(_baX)
		return _baX .. string.char(32,99,111,112,105,101,115)
	end)
	_UI(_YB, string.char(69,97,114,108,105,101,114,32,108,105,110,101,115,32,115,104,111,119,110,32,40,84,114,97,105,108,41), string.char(116,114,97,105,108,76,101,110,103,116,104), 1, 16, 1, function(_baY)
		return _baY .. (_baY == 1 and string.char(32,108,105,110,101) or string.char(32,108,105,110,101,115))
	end)
	_UI(_YB, string.char(69,97,114,108,105,101,114,32,108,105,110,101,32,115,116,97,121,115), string.char(108,105,110,103,101,114), 0.3, 30, 0.1, function(_baZ)
		return (string.char(37,46,49,102,32,115)):format(_baZ)
	end)
	_UI(_YB, string.char(68,105,115,97,112,112,101,97,114,32,115,112,101,101,100), string.char(102,97,100,101,83,112,101,101,100), 0.25, 4, 0.05, _baV)
	_VI(_YB, string.char(68,105,115,97,112,112,101,97,114,32,115,116,121,108,101), string.char(101,120,105,116,83,116,121,108,101), { string.char(65,117,116,111), string.char(70,97,100,101), string.char(82,105,115,101), string.char(70,97,108,108), string.char(68,114,105,102,116), string.char(73,110,115,116,97,110,116), string.char(83,104,114,105,110,107), string.char(68,105,115,115,111,108,118,101) }, {
		Auto = string.char(77,97,116,99,104,32,116,104,101,32,97,110,105,109,97,116,105,111,110,39,115,32,111,119,110,32,101,120,105,116,46),
		Fade = string.char(70,97,100,101,32,111,117,116,32,105,110,32,112,108,97,99,101,46),
		Rise = string.char(70,108,111,97,116,32,117,112,119,97,114,100,32,119,104,105,108,101,32,102,97,100,105,110,103,46),
		Fall = string.char(68,114,111,112,32,100,111,119,110,119,97,114,100,32,119,104,105,108,101,32,102,97,100,105,110,103,46),
		Drift = string.char(83,108,105,100,101,32,111,102,102,32,116,111,32,116,104,101,32,115,105,100,101,32,119,104,105,108,101,32,102,97,100,105,110,103,46),
		Instant = string.char(86,97,110,105,115,104,32,116,104,101,32,109,111,109,101,110,116,32,116,104,101,32,108,105,110,101,32,101,110,100,115,46),
		Shrink = string.char(83,104,114,105,110,107,32,97,119,97,121,32,116,111,32,110,111,116,104,105,110,103,32,97,115,32,105,116,32,102,97,100,101,115,46),
		Dissolve = string.char(76,101,116,116,101,114,115,32,100,105,115,97,112,112,101,97,114,32,111,110,101,32,98,121,32,111,110,101,46),
	})
	_UI(_YB, string.char(65,110,105,109,97,116,105,111,110,32,115,112,101,101,100), string.char(97,110,105,109,83,112,101,101,100), 0.1, 5, 0.05, _baV)
	_UI(_YB, string.char(83,101,101,45,116,104,114,111,117,103,104), string.char(116,101,120,116,84,114,97,110,115,112,97,114,101,110,99,121), 0, 0.95, 0.01, _baT)
	_TJ(_YB, string.char(70,105,110,101,32,116,117,110,101))
	_UI(_YB, string.char(76,105,110,101,32,119,105,100,116,104), string.char(108,105,110,101,87,105,100,116,104), 0.3, 5, 0.05, _baV)
	_UI(_YB, string.char(87,111,114,100,32,115,112,97,99,105,110,103), string.char(119,111,114,100,71,97,112), 0.2, 6, 0.05, _baV)
	_UI(_YB, string.char(76,101,97,110,32,98,97,99,107), string.char(116,101,120,116,84,105,108,116), -80, 80, 1, function(_bba)
		return _bba .. string.char(194,176)
	end)
	_UI(_YB, string.char(51,68,32,100,101,112,116,104), string.char(100,101,112,116,104,51,68), 0.04, 1.5, 0.01, _baT)
	_UI(_YB, string.char(80,111,112,45,105,110,32,115,105,122,101), string.char(112,111,112,83,99,97,108,101), 0, 5, 0.05, _baT)
	_UI(_YB, string.char(69,102,102,101,99,116,32,115,116,114,101,110,103,116,104), string.char(102,120,73,110,116,101,110,115,105,116,121), 0.3, 5, 0.05, _baT)
end)()


do
	local _bbb = _Qi({
		Text = "", FontFace = _cN, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Center, TextTransparency = 1,
		BackgroundColor3 = _cJ.side, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -90), Size = UDim2.fromOffset(0, 36), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 20, Parent = _Ro,
	})
	_Oi(_bbb, 18)
	_Oq(_bbb, 0, 18, 0, 18)
	local _bbc = _Ol(_bbb, _cJ.accent, 1, 1)
	local _bbd = 0
	function _ea.toast(_bbe)
		_bbd += 1
		local _bbf = _bbd
		_bbb.Text = _bbe
		_bbb.Position = UDim2.new(0.5, 0, 1, -78)
		_Ow(_bbb, 0.25, { TextTransparency = 0, BackgroundTransparency = 0.05, Position = UDim2.new(0.5, 0, 1, -90) }, Enum.EasingStyle.Back)
		_Ow(_bbc, 0.25, { Transparency = 0.3 })
		_ea.sound(string.char(112,111,112))
		task.delay(2.4, function()
			if _bbf == _bbd then
				_Ow(_bbb, 0.4, { TextTransparency = 1, BackgroundTransparency = 1 })
				_Ow(_bbc, 0.4, { Transparency = 1 })
			end
		end)
	end
end


local _bbg = _Tz(string.char(80,108,97,121,108,105,115,116), string.char(80,108,97,121,108,105,115,116), string.char(89,111,117,114,32,109,117,115,105,99,32,102,111,108,100,101,114,32,97,110,100,32,82,111,98,108,111,120,32,97,117,100,105,111,32,73,68,115,46))
_TJ(_bbg, string.char(89,111,117,114,32,109,117,115,105,99,32,102,111,108,100,101,114))
if _O.localAudio then
	_TQ(_bbg, string.char(80,117,116,32,46,109,112,51,32,47,32,46,111,103,103,32,47,32,46,119,97,118,32,102,105,108,101,115,32,105,110,32,32,119,111,114,107,115,112,97,99,101,47) .. _R .. (string.char(32,32,40,105,110,115,105,100,101,32,121,111,117,114,32,101,120,101,99,117,116,111,114,39,115,32,102,111,108,100,101,114,41,46,32,78,101,119,32,102,105,108,101,115,32,115,104,111,119,32,117,112,32,104,101,114,101,32,98,121,32,116,104,101)..string.char(109,115,101,108,118,101,115,46,32,83,117,98,102,111,108,100,101,114,115,32,98,101,99,111,109,101,32,112,108,97,121,108,105,115,116,115,46,32,78,97,109,101,32,102,105,108,101,115,32,34,65,114,116,105,115,116,32,45,32,84,105,116,108,101)..string.char(46,109,112,51,34,32,115,111,32,108,121,114,105,99,115,32,99,97,110,32,98,101,32,102,111,117,110,100,32,111,110,108,105,110,101,46)), _cJ.sub)
	local _bbh
	local function _bbi()
		if not _ei.available then
			_bbh.Text = string.char(79,110,108,105,110,101,32,108,111,111,107,117,112,32,105,115,32,110,111,116,32,97,118,97,105,108,97,98,108,101,32,105,110,32,116,104,105,115,32,101,110,118,105,114,111,110,109,101,110,116,46)
			return
		end
		local _bbj = {}
		for _bbk, _bbl in _dR.songs do
			if _bbl.path and #_bbl.parsed.lines == 0 then
				table.insert(_bbj, _bbl)
			end
		end
		if #_bbj == 0 then
			_bbh.Text = string.char(69,118,101,114,121,32,115,111,110,103,32,105,110,32,121,111,117,114,32,102,111,108,100,101,114,32,97,108,114,101,97,100,121,32,104,97,115,32,108,121,114,105,99,115,46)
			_bbh.TextColor3 = _cJ.good
			return
		end
		local _bbm = 0
		for _bbn, _bbo in _bbj do
			_bbh.Text = (string.char(83,101,97,114,99,104,105,110,103,32,108,121,114,105,99,115,32,37,100,32,47,32,37,100,58,32,37,115)):format(_bbn, #_bbj, _bbo.title)
			_bbh.TextColor3 = _cJ.sub
			if _ei.fetch(_bbo) then
				_bbm += 1
			end
			task.wait(0.3)
		end
		_bbh.Text = (string.char(68,111,110,101,58,32,108,121,114,105,99,115,32,102,111,117,110,100,32,102,111,114,32,37,100,32,111,102,32,37,100,32,115,111,110,103,115,46)):format(_bbm, #_bbj)
		_bbh.TextColor3 = _bbm > 0 and _cJ.good or _cJ.warn
	end
	_Yp(_bbg, {
		{ string.char(82,101,115,99,97,110,32,102,111,108,100,101,114), function()
			local _bbp, _bbq = _eh.scan()
			_bbh.Text = (string.char(82,101,115,99,97,110,110,101,100,58,32,37,100,32,110,101,119,44,32,37,100,32,114,101,109,111,118,101,100,44,32,37,100,32,115,111,110,103,115,32,105,110,32,116,111,116,97,108,46)):format(_bbp, _bbq, #_dR.songs)
			_bbh.TextColor3 = _cJ.good
		end, width = 140, color = _cJ.accent },
		{ string.char(226,153,171,32,32,70,105,110,100,32,97,108,108,32,108,121,114,105,99,115), function()
			task.spawn(_bbi)
		end, width = 140 },
	})
	_Uw(_bbg, string.char(87,97,116,99,104,32,102,111,108,100,101,114), string.char(97,117,116,111,83,99,97,110), string.char(67,104,101,99,107,32,116,104,101,32,102,111,108,100,101,114,32,101,118,101,114,121,32,102,101,119,32,115,101,99,111,110,100,115,32,102,111,114,32,110,101,119,32,111,114,32,100,101,108,101,116,101,100,32,115,111,110,103,115,46))
	_bbh = _TQ(_bbg, "", _cJ.dim)
else
	_TQ(_bbg, (string.char(89,111,117,114,32,101,110,118,105,114,111,110,109,101,110,116,32,104,97,115,32,110,111,32,102,105,108,101,32,102,117,110,99,116,105,111,110,115,32,40,108,105,115,116,102,105,108,101,115,32,47,32,103,101,116,99,117,115,116,111,109,97,115,115)..string.char(101,116,41,44,32,115,111,32,116,104,101,32,109,117,115,105,99,32,102,111,108,100,101,114,32,105,115,32,111,102,102,46,32,65,100,100,32,82,111,98,108,111,120,32,97,117,100,105,111,32,73,68,115,32,98,101,108,111,119,32,105,110,115,116)..string.char(101,97,100,46)), _cJ.warn)
end
_TJ(_bbg, string.char(65,100,100,32,82,111,98,108,111,120,32,97,117,100,105,111,32,73,68))
do
local _bbr = _TE(_bbg, 124)
local _bbs = _TU(_bbr, string.char(65,117,100,105,111,32,97,115,115,101,116,32,73,68,32,40,48,32,61,32,108,121,114,105,99,115,32,112,114,101,118,105,101,119,41), UDim2.new(0.5, -18, 0, 30), UDim2.fromOffset(12, 12))
local _bbt = _TU(_bbr, string.char(65,114,116,119,111,114,107,32,105,109,97,103,101,32,73,68,32,40,111,112,116,105,111,110,97,108,41), UDim2.new(0.5, -18, 0, 30), UDim2.new(0.5, 6, 0, 12))
local _bbu = _TU(_bbr, string.char(84,105,116,108,101,32,40,98,108,97,110,107,32,61,32,102,101,116,99,104,32,102,114,111,109,32,97,115,115,101,116,41), UDim2.new(0.5, -18, 0, 30), UDim2.fromOffset(12, 50))
local _bbv = _TU(_bbr, string.char(65,114,116,105,115,116,32,40,111,112,116,105,111,110,97,108,41), UDim2.new(0.5, -18, 0, 30), UDim2.new(0.5, 6, 0, 50))
local _bbw = _Qi({
	Text = string.char(85,115,101,32,97,117,100,105,111,32,116,104,105,115,32,101,120,112,101,114,105,101,110,99,101,32,105,115,32,97,108,108,111,119,101,100,32,116,111,32,112,108,97,121,46), TextSize = 11, TextColor3 = _cJ.dim, TextWrapped = true,
	TextTruncate = Enum.TextTruncate.None, Size = UDim2.new(1, -164, 0, 28), Position = UDim2.fromOffset(12, 88), Parent = _bbr,
})
_Qo({ Text = string.char(43,32,65,100,100,32,116,111,32,112,108,97,121,108,105,115,116), BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(140, 28), Position = UDim2.new(1, -152, 0, 88), Parent = _bbr }, function()
	local _bbx = _bh(_bbs.Text)
	local _bby = _bbx:match(string.char(40,37,100,43,41))
	if _bbx == "" or not _bby then
		_bbw.Text = (string.char(69,110,116,101,114,32,97,32,110,117,109,101,114,105,99,32,82,111,98,108,111,120,32,97,117,100,105,111,32,97,115,115,101,116,32,73,68,32,40,111,114,32,48,32,102,111,114,32,97,32,115,105,108,101,110,116,32,108,121,114,105,99,115,32)..string.char(112,114,101,118,105,101,119,41,46))
		_bbw.TextColor3 = _cJ.danger
		return
	end
	local _bbz = _bh(_bbt.Text):match(string.char(40,37,100,43,41))
	local _bbA = _dU.add({ assetId = tonumber(_bby), title = _bbu.Text, artist = _bbv.Text, art = _bbz and tonumber(_bbz) or 0 })
	_bbw.Text = (string.char(65,100,100,101,100,32,34,37,115,34,46,32,65,100,100,32,105,116,115,32,108,121,114,105,99,115,32,119,105,116,104,32,116,104,101,32,65,97,32,98,117,116,116,111,110,46)):format(_bbA.title)
	_bbw.TextColor3 = _cJ.good
	_bbs.Text, _bbt.Text, _bbu.Text, _bbv.Text = "", "", "", ""
end)
end
_TJ(_bbg, string.char(83,111,110,103,115))
local _bbB = _TE(_bbg, 42)
local _bbC = _TU(_bbB, string.char(83,101,97,114,99,104,32,116,105,116,108,101,44,32,97,114,116,105,115,116,32,111,114,32,73,68,226,128,166), UDim2.new(1, -16, 0, 28), UDim2.fromOffset(8, 7))
local _bbD = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bbg })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bbD })


do
local _bbE = _Tz(string.char(76,121,114,105,99,115), string.char(76,121,114,105,99,115), string.char(83,121,110,99,101,100,32,108,121,114,105,99,115,32,105,110,32,51,68,32,105,110,32,116,104,101,32,115,107,121,46))
_TJ(_bbE, string.char(71,101,110,101,114,97,108))
_Uw(_bbE, string.char(76,121,114,105,99,115,32,101,110,97,98,108,101,100), string.char(108,121,114,105,99,115,69,110,97,98,108,101,100), string.char(83,104,111,119,32,116,104,101,32,99,117,114,114,101,110,116,32,115,111,110,103,39,115,32,108,121,114,105,99,115,32,119,104,105,108,101,32,121,111,117,32,112,108,97,121,46))
_Uw(_bbE, string.char(70,105,110,100,32,108,121,114,105,99,115,32,111,110,108,105,110,101), string.char(97,117,116,111,76,121,114,105,99,115), string.char(83,111,110,103,115,32,119,105,116,104,111,117,116,32,108,121,114,105,99,115,32,97,114,101,32,108,111,111,107,101,100,32,117,112,32,111,110,32,108,114,99,108,105,98,46,110,101,116,32,119,104,101,110,32,116,104,101,121,32,112,108,97,121,46))
_Uw(_bbE, string.char(87,111,114,100,45,112,101,114,102,101,99,116,32,116,105,109,105,110,103), string.char(119,111,114,100,83,121,110,99,76,121,114,105,99,115), (string.char(70,105,114,115,116,32,108,111,111,107,115,32,102,111,114,32,108,121,114,105,99,115,32,119,105,116,104,32,101,118,101,114,121,32,119,111,114,100,32,116,105,109,101,100,32,40,78,101,116,69,97,115,101,32,67,108,111,117,100,32,77,117,115,105)..string.char(99,59,32,115,101,110,100,115,32,116,104,101,32,115,111,110,103,32,110,97,109,101,32,116,104,101,114,101,41,46)))
_VI(_bbE, string.char(68,105,115,112,108,97,121), string.char(100,105,115,112,108,97,121), _dz, _dA)
_VI(_bbE, string.char(65,110,105,109,97,116,105,111,110), string.char(97,110,105,109,97,116,105,111,110), _dB, _dC)
_VI(_bbE, string.char(82,101,118,101,97,108), string.char(114,101,118,101,97,108), { string.char(78,111,114,109,97,108), string.char(79,110,101,32,108,105,110,101), string.char(79,110,101,32,119,111,114,100) }, {
	Normal = string.char(67,117,114,114,101,110,116,32,108,105,110,101,44,32,112,108,117,115,32,101,97,114,108,105,101,114,32,108,105,110,101,115,32,112,101,114,32,116,104,101,32,84,114,97,105,108,32,115,101,116,116,105,110,103,46),
	[string.char(79,110,101,32,108,105,110,101)] = string.char(79,110,108,121,32,116,104,101,32,108,105,110,101,32,98,101,105,110,103,32,115,117,110,103,32,114,105,103,104,116,32,110,111,119,32,45,32,110,111,116,104,105,110,103,32,98,101,102,111,114,101,32,111,114,32,97,102,116,101,114,46),
	[string.char(79,110,101,32,119,111,114,100)] = string.char(79,110,108,121,32,116,104,101,32,115,105,110,103,108,101,32,119,111,114,100,32,98,101,105,110,103,32,115,117,110,103,32,114,105,103,104,116,32,110,111,119,46),
})
_VI(_bbE, string.char(68,105,115,97,112,112,101,97,114,32,115,116,121,108,101), string.char(101,120,105,116,83,116,121,108,101), { string.char(65,117,116,111), string.char(70,97,100,101), string.char(82,105,115,101), string.char(70,97,108,108), string.char(68,114,105,102,116), string.char(73,110,115,116,97,110,116), string.char(83,104,114,105,110,107), string.char(68,105,115,115,111,108,118,101) }, {
	Auto = string.char(77,97,116,99,104,32,116,104,101,32,97,110,105,109,97,116,105,111,110,39,115,32,111,119,110,32,101,120,105,116,46),
	Fade = string.char(70,97,100,101,32,111,117,116,32,105,110,32,112,108,97,99,101,46),
	Rise = string.char(70,108,111,97,116,32,117,112,119,97,114,100,32,119,104,105,108,101,32,102,97,100,105,110,103,46),
	Fall = string.char(68,114,111,112,32,100,111,119,110,119,97,114,100,32,119,104,105,108,101,32,102,97,100,105,110,103,46),
	Drift = string.char(83,108,105,100,101,32,111,102,102,32,116,111,32,116,104,101,32,115,105,100,101,32,119,104,105,108,101,32,102,97,100,105,110,103,46),
	Instant = string.char(86,97,110,105,115,104,32,116,104,101,32,109,111,109,101,110,116,32,116,104,101,32,108,105,110,101,32,101,110,100,115,46),
	Shrink = string.char(83,104,114,105,110,107,32,97,119,97,121,32,116,111,32,110,111,116,104,105,110,103,32,97,115,32,105,116,32,102,97,100,101,115,46),
	Dissolve = string.char(76,101,116,116,101,114,115,32,100,105,115,97,112,112,101,97,114,32,111,110,101,32,98,121,32,111,110,101,46),
})
_Uw(_bbE, string.char(69,109,112,104,97,115,105,115,32,111,110,32,107,101,121,32,119,111,114,100,115), string.char(101,109,112,104,97,115,105,115), (string.char(83,104,111,117,116,101,100,32,119,111,114,100,115,32,40,67,65,80,83,32,111,114,32,33,41,44,32,104,111,111,107,115,32,108,105,107,101,32,121,101,97,104,32,47,32,111,104,44,32,97,110,100,32,119,111,114,100,115,32,114,101,112,101,97)..string.char(116,101,100,32,105,110,32,97,32,108,105,110,101,32,112,111,112,32,97,110,100,32,115,104,97,107,101,32,97,115,32,116,104,101,121,39,114,101,32,115,117,110,103,46)))
_Uw(_bbE, string.char(76,121,114,105,99,115,32,114,101,97,99,116,32,116,111,32,121,111,117), string.char(114,101,97,99,116,84,111,89,111,117), (string.char(87,97,108,107,32,116,104,114,111,117,103,104,32,116,104,101,32,119,111,114,100,115,32,97,110,100,32,116,104,101,121,32,103,101,116,32,112,117,115,104,101,100,32,97,115,105,100,101,32,97,110,100,32,116,105,112,32,98,97,99,107,44,32,116)..string.char(104,101,110,32,100,114,105,102,116,32,104,111,109,101,46)))
_Uw(_bbE, string.char(87,111,114,100,115,32,109,111,118,101,32,97,114,111,117,110,100,32,98,108,111,99,107,115), string.char(100,111,100,103,101,66,108,111,99,107,115), (string.char(87,111,114,100,115,32,116,104,97,116,32,119,111,117,108,100,32,115,105,116,32,105,110,115,105,100,101,32,97,32,119,97,108,108,44,32,112,105,108,108,97,114,32,111,114,32,97,110,121,32,115,111,108,105,100,32,98,108,111,99,107,32,115,108)..string.char(105,100,101,32,111,117,116,32,116,111,32,105,116,115,32,110,101,97,114,101,115,116,32,115,105,100,101,44,32,97,110,100,32,109,111,118,101,32,98,97,99,107,32,119,104,101,110,32,116,104,101,114,101,39,115,32,114,111,111,109,46)))
_Uw(_bbE, string.char(66,97,108,108,97,100,32,101,99,104,111,101,115), string.char(98,97,108,108,97,100,69,99,104,111), (string.char(73,110,32,116,104,101,32,66,97,108,108,97,100,32,115,116,121,108,101,44,32,102,97,100,101,100,32,99,111,112,105,101,115,32,111,102,32,116,104,101,32,108,97,115,116,32,108,105,110,101,32,100,114,105,102,116,32,97,119,97,121,32,98,101)..string.char(104,105,110,100,32,116,104,101,32,110,101,119,32,111,110,101,46)))
_Yp(_bbE, {
	{ string.char(83,121,110,99,32,119,105,122,97,114,100,32,40,49,53,32,115,41), function()
		if _ea.syncWizard then
			_ea.syncWizard()
		end
	end, width = 170, color = _cJ.accent },
})
_Uw(_bbE, string.char(85,115,101,32,114,101,97,108,32,103,101,110,114,101,115,32,102,111,114,32,65,117,116,111), string.char(103,101,110,114,101,86,105,98,101), (string.char(65,117,116,111,32,40,115,111,110,103,32,118,105,98,101,41,32,112,105,99,107,115,32,82,97,112,44,32,82,38,66,44,32,66,97,108,108,97,100,32,111,114,32,80,111,112,32,102,114,111,109,32,116,104,101,32,115,111,110,103,39,115,32,114)..string.char(101,97,108,32,103,101,110,114,101,32,40,108,111,111,107,101,100,32,117,112,32,111,110,32,65,112,112,108,101,39,115,32,105,84,117,110,101,115,32,115,101,97,114,99,104,44,32,111,114,32,83,112,111,116,105,102,121,32,119,104,101,110,32,105)..string.char(116,32,104,97,115,32,111,110,101,41,46,32,79,102,102,44,32,111,114,32,110,111,32,103,101,110,114,101,32,102,111,117,110,100,58,32,102,114,111,109,32,104,111,119,32,102,97,115,116,32,116,104,101,32,119,111,114,100,115,32,99,111,109,101)..string.char(46)))
_Uw(_bbE, string.char(70,111,108,108,111,119,32,118,105,101,119), string.char(102,111,108,108,111,119,86,105,101,119), (string.char(79,110,58,32,116,104,101,32,108,121,114,105,99,115,32,109,111,118,101,32,119,105,116,104,32,121,111,117,32,119,104,101,110,32,121,111,117,32,116,117,114,110,46,32,79,102,102,58,32,116,104,101,121,32,115,116,97,121,32,119,104,101,114,101)..string.char(32,116,104,101,121,32,97,112,112,101,97,114,101,100,46)))
_Uw(_bbE, string.char(68,105,109,32,117,112,99,111,109,105,110,103,32,119,111,114,100,115), string.char(107,97,114,97,111,107,101,68,105,109), string.char(73,110,32,87,104,111,108,101,32,108,105,110,101,44,32,119,111,114,100,115,32,110,111,116,32,115,117,110,103,32,121,101,116,32,115,116,97,121,32,102,97,100,101,100,46))
_UI(_bbE, string.char(83,121,110,99,32,111,102,102,115,101,116,44,32,97,108,108,32,115,111,110,103,115,32,40,43,32,61,32,101,97,114,108,105,101,114,41), string.char(115,121,110,99,79,102,102,115,101,116), -30, 30, 0.05, function(_bbF)
	return string.format(string.char(37,43,46,50,102,115), _bbF)
end)
_Uw(_bbE, string.char(75,101,101,112,32,108,121,114,105,99,115,32,108,111,99,107,101,100,32,116,111,32,116,104,101,32,115,111,110,103), string.char(115,121,110,99,76,111,99,107), (string.char(87,97,116,99,104,101,115,32,102,111,114,32,100,114,105,102,116,32,119,104,105,108,101,32,97,32,115,111,110,103,32,112,108,97,121,115,32,97,110,100,32,101,97,115,101,115,32,116,104,101,32,108,121,114,105,99,115,32,98,97,99,107,32,111)..string.char(110,32,98,101,97,116,32,97,117,116,111,109,97,116,105,99,97,108,108,121,44,32,115,111,32,116,104,101,121,32,115,116,111,112,32,115,108,105,112,112,105,110,103,32,111,117,116,32,111,102,32,116,105,109,101,32,116,104,101,32,108,111,110,103)..string.char(101,114,32,121,111,117,32,108,105,115,116,101,110,46,32,84,97,112,32,82,101,115,121,110,99,32,40,111,110,32,116,104,101,32,72,111,109,101,32,116,105,109,105,110,103,32,114,111,119,41,32,116,111,32,115,110,97,112,32,105,110,115,116,97)..string.char(110,116,108,121,46)))
_UI(_bbE, string.char(84,104,105,115,32,115,111,110,103,58,32,110,117,100,103,101,32,116,105,109,105,110,103), string.char(115,111,110,103,79,102,102,115,101,116,76,105,118,101), -15, 15, 0.05, function(_bbG)
	return _bbG == 0 and string.char(111,110,32,116,104,101,32,102,105,108,101) or string.format(string.char(37,43,46,50,102,115), _bbG)
end, {
	get = function() return _dW.songOffset(_dT.song()) end,
	set = function(_bbH) _dW.setOffset(_dT.song(), _bbH) end,
})
_Yp(_bbE, {
	{ string.char(67,97,108,105,98,114,97,116,101,32,83,112,111,116,105,102,121,32,100,101,108,97,121,32,102,114,111,109,32,116,104,105,115,32,115,111,110,103), function() _dW.calibrateGlobal() end },
})
_TQ(_bbE, (string.char(68,114,97,103,32,116,104,101,32,115,108,105,100,101,114,32,119,104,105,108,101,32,97,32,115,111,110,103,32,112,108,97,121,115,32,116,111,32,108,105,110,101,32,116,104,101,32,108,121,114,105,99,115,32,117,112,32,98,121,32,101,121,101,46)..string.char(32,79,110,99,101,32,97,32,115,111,110,103,32,105,115,32,112,101,114,102,101,99,116,44,32,67,97,108,105,98,114,97,116,101,32,99,111,112,105,101,115,32,116,104,97,116,32,111,102,102,115,101,116,32,116,111,32,101,118,101,114,121,32,115)..string.char(111,110,103,44,32,115,111,32,97,32,115,116,101,97,100,121,32,83,112,111,116,105,102,121,32,100,101,108,97,121,32,105,115,32,102,105,120,101,100,32,101,118,101,114,121,119,104,101,114,101,32,97,116,32,111,110,99,101,46)))
_VI(_bbE, string.char(83,112,111,116,105,102,121,32,116,105,109,105,110,103), string.char(115,112,111,116,105,102,121,67,108,111,99,107), { string.char(80,114,101,99,105,115,101), string.char(83,109,111,111,116,104) }, {
	Precise = (string.char(80,114,101,99,105,115,101,58,32,119,111,114,107,115,32,111,117,116,32,101,120,97,99,116,108,121,32,119,104,101,114,101,32,83,112,111,116,105,102,121,32,105,115,32,102,114,111,109,32,109,97,110,121,32,97,110,115,119,101,114,115,44,32,115)..string.char(111,32,115,108,111,119,32,97,110,115,119,101,114,115,32,99,97,110,39,116,32,109,97,107,101,32,116,104,101,32,108,121,114,105,99,115,32,119,111,98,98,108,101,46)),
	Smooth = string.char(83,109,111,111,116,104,58,32,101,97,115,101,115,32,116,111,119,97,114,100,32,101,97,99,104,32,97,110,115,119,101,114,32,102,114,111,109,32,83,112,111,116,105,102,121,32,40,116,104,101,32,111,108,100,32,119,97,121,41,46),
})
_VI(_bbE, string.char(69,115,116,105,109,97,116,101,100,32,119,111,114,100,32,116,105,109,105,110,103), string.char(119,111,114,100,84,105,109,105,110,103), _dE)
_TQ(_bbE, (string.char(76,105,110,101,115,32,119,105,116,104,32,60,109,109,58,115,115,46,120,120,62,32,119,111,114,100,32,115,116,97,109,112,115,32,112,111,112,32,105,110,32,101,120,97,99,116,108,121,32,111,110,32,116,105,109,101,46,32,76,105,110,101,115,32)..string.char(119,105,116,104,111,117,116,32,116,104,101,109,32,117,115,101,32,97,110,32,101,115,116,105,109,97,116,101,32,115,112,114,101,97,100,32,111,118,101,114,32,116,104,101,32,108,105,110,101,44,32,119,104,105,99,104,32,119,105,108,108,32,110,111)..string.char(116,32,109,97,116,99,104,32,116,104,101,32,115,105,110,103,101,114,32,112,101,114,102,101,99,116,108,121,46)))
_TJ(_bbE, string.char(76,111,111,107))
local _bbI = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 86), BackgroundColor3 = _dJ, LayoutOrder = _Tv(), Parent = _bbE })
_Oi(_bbI, 8)
local _bbJ = _NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 100, Color = ColorSequence.new(_bF(74, 30, 120), _bF(150, 30, 70)), Parent = _bbI })
local _bbK = _Qi({ Text = string.char(84,104,105,115,32,105,115,32,104,111,119,32,121,111,117,114,32,108,121,114,105,99,115,32,108,111,111,107), TextSize = 22, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bbI })
local _bbL = _NY(string.char(85,73,83,116,114,111,107,101), { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Thickness = 2, Parent = _bbK })
local _bbM = _NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Parent = _bbK })
local _bbN = _Ub(_bbE, 3, 34)
for _bbO, _bbP in _dv do
	local _bbQ = _Qo({ Text = "", Size = UDim2.new(), LayoutOrder = _bbO, BackgroundColor3 = _cJ.panel2, Parent = _bbN }, function()
		_eg.apply(_bbP.name)
	end)
	local _bbR = _Qi({ Text = _bbP.name, FontFace = _dt(_bbP.font), TextSize = 15, TextColor3 = _bbP.color2 and _dJ or _bbP.color, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bbQ })
	if _bbP.color2 then
		_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_bbP.color, _bbP.color2), Parent = _bbR })
	end
	if _bbP.outline then
		_NY(string.char(85,73,83,116,114,111,107,101), { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Color = _bbP.outline, Thickness = 1.5, Parent = _bbR })
	end
	local _bbS = _Ol(_bbQ, _cJ.accent, 1.5, 1)
	_Uh(string.char(108,111,111,107), function()
		local _bbT = _dO.look == _bbP.name
		_bbS.Transparency = _bbT and 0 or 1
		_Qk(_bbQ, _bbT and _cJ.accentDim or _cJ.panel2)
	end)
end
function _ea.refreshPreview()
	local _bbU, _bbV = _eg.colors()
	_bbK.FontFace = _dt(_dO.font)
	if _dO.useGradient then
		_bbK.TextColor3 = _dJ
		_bbM.Color = ColorSequence.new(_bbU, _bbV)
		_bbM.Enabled = true
	else
		_bbK.TextColor3 = _bbU
		_bbM.Enabled = false
	end
	_bbL.Enabled = _dO.outline or _dO.glow
	_bbL.Color = _dO.outline and _dO.outlineColor or _bbU
	_bbK.TextTransparency = _dO.textTransparency
	local _bbW = _tK[_dO.sky]
	if _bbW and _dO.sky ~= string.char(79,102,102) then
		_bbJ.Color = ColorSequence.new(_bbW.thumb[1], _bbW.thumb[2])
	else
		_bbJ.Color = ColorSequence.new(_bF(74, 30, 120), _bF(150, 30, 70))
	end
end
table.insert(_Uk, _ea.refreshPreview)


local _bbX = _Tz(string.char(83,116,121,108,101,115), string.char(83,116,121,108,101,115), string.char(70,111,110,116,115,44,32,99,111,108,111,117,114,115,32,97,110,100,32,115,105,122,101,32,111,102,32,116,104,101,32,108,121,114,105,99,115,46))
_TJ(_bbX, string.char(70,111,110,116,32,40,108,121,114,105,99,115,41))
local _bbY = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = _cJ.panel, LayoutOrder = _Tv(), Parent = _bbX })
_Oi(_bbY, 14)
_Oq(_bbY, 12, 12, 12, 12)
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bbY })
for _bbZ, _bca in _cP do
	local _bcb = _Qo({ Text = _bca, FontFace = _dt(_bca), TextSize = 14, Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, Radius = 15, LayoutOrder = _bbZ, BackgroundColor3 = _cJ.panel2, Parent = _bbY }, function()
		_ex(string.char(102,111,110,116), _bca)
		_YA()
	end)
	_Oq(_bcb, 0, 14, 0, 14)
	local function _bcc()
		local _bcd = _dO.font == _bca
		_Qk(_bcb, _bcd and _cJ.pillOn or _cJ.panel2, _bcd and _cJ.pillOn or _cJ.panel3)
		_bcb.TextColor3 = _bcd and _cJ.pillOnText or _cJ.text
	end
	_Uh(string.char(102,111,110,116), _bcc)
	_bcc()
end
_TQ(_bbX, (string.char(89,111,117,114,32,111,119,110,32,102,111,110,116,115,58,32,112,117,116,32,46,116,116,102,32,111,114,32,46,111,116,102,32,102,105,108,101,115,32,105,110,32,32,119,111,114,107,115,112,97,99,101,47,76,121,114,105,99,115,51,68,47,70,111)..string.char(110,116,115,32,32,97,110,100,32,114,117,110,32,116,104,101,32,115,99,114,105,112,116,32,97,103,97,105,110,46,32,84,104,101,121,32,115,104,111,119,32,117,112,32,104,101,114,101,32,119,105,116,104,32,97,32,226,152,133,46)), _cJ.dim)
_TJ(_bbX, string.char(67,111,108,111,117,114))
_XR(_bbX, string.char(67,111,108,111,117,114), string.char(116,101,120,116,67,111,108,111,114), _YA)
_Uw(_bbX, string.char(71,114,97,100,105,101,110,116), string.char(117,115,101,71,114,97,100,105,101,110,116), string.char(66,108,101,110,100,32,102,114,111,109,32,116,104,101,32,99,111,108,111,117,114,32,97,98,111,118,101,32,105,110,116,111,32,97,32,115,101,99,111,110,100,32,99,111,108,111,117,114,46))
_XR(_bbX, string.char(83,101,99,111,110,100,32,99,111,108,111,117,114), string.char(99,111,108,111,114,50), _YA)
_Uw(_bbX, string.char(77,97,116,99,104,32,116,104,101,32,115,107,121), string.char(109,97,116,99,104,83,107,121), string.char(84,105,110,116,32,116,104,101,32,108,121,114,105,99,115,32,119,105,116,104,32,116,104,101,32,99,111,108,111,117,114,32,111,102,32,116,104,101,32,99,117,114,114,101,110,116,32,115,107,121,32,109,111,111,100,46))
_TJ(_bbX, string.char(79,117,116,108,105,110,101,32,38,32,115,104,97,100,111,119))
_Uw(_bbX, string.char(79,117,116,108,105,110,101), string.char(111,117,116,108,105,110,101))
_XR(_bbX, string.char(79,117,116,108,105,110,101,32,99,111,108,111,117,114), string.char(111,117,116,108,105,110,101,67,111,108,111,114), _YA)
_Uw(_bbX, string.char(71,108,111,119), string.char(103,108,111,119), string.char(65,32,115,111,102,116,32,103,108,111,119,105,110,103,32,101,100,103,101,32,105,110,32,116,104,101,32,108,121,114,105,99,32,99,111,108,111,117,114,46))
_UI(_bbX, string.char(79,117,116,108,105,110,101,32,47,32,103,108,111,119,32,116,104,105,99,107,110,101,115,115), string.char(111,117,116,108,105,110,101,83,105,122,101), 1, 8, 0.5, function(_bce)
	return string.format(string.char(37,46,49,102), _bce)
end)
_Uw(_bbX, string.char(83,111,102,116,32,115,104,97,100,111,119), string.char(115,104,97,100,111,119))
_XR(_bbX, string.char(83,104,97,100,111,119,32,99,111,108,111,117,114), string.char(115,104,97,100,111,119,67,111,108,111,114), _YA)
_TJ(_bbX, string.char(69,102,102,101,99,116,115))
_Uw(_bbX, string.char(82,97,105,110,98,111,119), string.char(114,97,105,110,98,111,119), string.char(67,111,108,111,117,114,115,32,115,108,111,119,108,121,32,99,121,99,108,101,32,116,104,114,111,117,103,104,32,116,104,101,32,114,97,105,110,98,111,119,32,97,99,114,111,115,115,32,116,104,101,32,108,105,110,101,46))
_VI(_bbX, string.char(82,97,105,110,98,111,119,32,109,111,100,101), string.char(114,97,105,110,98,111,119,77,111,100,101), { string.char(70,108,111,119), string.char(66,121,32,108,105,110,101), string.char(66,121,32,119,111,114,100) }, {
	Flow = string.char(79,110,101,32,114,97,105,110,98,111,119,32,115,119,101,101,112,115,32,97,99,114,111,115,115,32,97,108,108,32,116,104,101,32,119,111,114,100,115,32,116,111,103,101,116,104,101,114,46),
	[string.char(66,121,32,108,105,110,101)] = string.char(69,97,99,104,32,108,105,110,101,32,103,101,116,115,32,105,116,115,32,111,119,110,32,99,111,108,111,117,114,32,102,114,111,109,32,116,104,101,32,114,97,105,110,98,111,119,46),
	[string.char(66,121,32,119,111,114,100)] = string.char(69,118,101,114,121,32,119,111,114,100,32,103,101,116,115,32,105,116,115,32,111,119,110,32,99,111,108,111,117,114,46),
})
_Uw(_bbX, string.char(83,104,105,110,101), string.char(115,104,105,109,109,101,114), string.char(65,32,98,114,105,103,104,116,32,115,104,105,110,101,32,115,119,101,101,112,115,32,97,99,114,111,115,115,32,101,118,101,114,121,32,119,111,114,100,46))
_Uw(_bbX, string.char(72,105,103,104,108,105,103,104,116,32,115,117,110,103,32,119,111,114,100), string.char(104,105,103,104,108,105,103,104,116,83,117,110,103), (string.char(84,104,101,32,119,111,114,100,32,98,101,105,110,103,32,115,117,110,103,32,108,105,103,104,116,115,32,117,112,32,105,110,32,116,104,101,32,99,111,108,111,117,114,32,98,101,108,111,119,32,40,107,97,114,97,111,107,101,32,115,116,121,108,101)..string.char(41,46)))
_XR(_bbX, string.char(72,105,103,104,108,105,103,104,116,32,99,111,108,111,117,114), string.char(104,105,103,104,108,105,103,104,116,67,111,108,111,114), _YA)
_Uw(_bbX, string.char(87,111,98,98,108,101), string.char(119,111,98,98,108,101), string.char(87,111,114,100,115,32,102,108,111,97,116,32,97,110,100,32,115,119,97,121,32,103,101,110,116,108,121,44,32,108,105,107,101,32,116,104,101,121,32,97,114,101,32,117,110,100,101,114,119,97,116,101,114,46))
_TJ(_bbX, string.char(83,105,122,101))
_UI(_bbX, string.char(76,121,114,105,99,115,32,115,105,122,101), string.char(116,101,120,116,83,105,122,101), 0.5, 20, 0.1, _Yy)
_UI(_bbX, string.char(84,114,97,110,115,112,97,114,101,110,99,121), string.char(116,101,120,116,84,114,97,110,115,112,97,114,101,110,99,121), 0, 0.95, 0.01, _Yw)


function _ea.buildStylePreview()
	local _bcf = 92
	local _bcg = _NY(string.char(70,114,97,109,101), {
		Name = string.char(83,116,121,108,101,80,114,101,118,105,101,119), Size = UDim2.new(1, -14, 0, _bcf - 8), Position = UDim2.fromOffset(2, 2),
		BackgroundColor3 = _bF(10, 9, 16), Visible = false, ZIndex = 3, Parent = _Ts,
	})
	_Oi(_bcg, 12)
	_Ol(_bcg, _cJ.stroke, 1, 0.2)
	
	_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_bF(52, 40, 86), _bF(14, 12, 24)), Parent = _bcg })
	local _bch = _Qi({ Text = string.char(80,82,69,86,73,69,87), FontFace = _cO, TextSize = 9, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(200, 12), Position = UDim2.fromOffset(12, 8), ZIndex = 4, Parent = _bcg })
	local _bci = _Qi({ Text = "", TextSize = 10, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(1, -24, 0, 12), Position = UDim2.fromOffset(12, 8), ZIndex = 4, Parent = _bcg })
	local _bcj = { string.char(83,105,110,103), string.char(105,116), string.char(108,111,117,100), string.char(116,111,110,105,103,104,116) }
	local _bck = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 50), Position = UDim2.fromOffset(12, 26), ZIndex = 4, Parent = _bcg })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 12), Parent = _bck })
	local _bcl = {}
	for _bcm, _bcn in _bcj do
		local _bco = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 46), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = _bcm, ZIndex = 4, Parent = _bck })
		local _bcp = _Qi({ Text = _bcn, TextSize = 34, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 4, Parent = _bco })
		local _bcq = _Qi({ Text = _bcn, TextSize = 34, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 5, Parent = _bco })
		local _bcr = _NY(string.char(85,73,83,116,114,111,107,101), { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Parent = _bcq })
		local _bcs = _NY(string.char(85,73,71,114,97,100,105,101,110,116), { Parent = _bcq })
		_bcl[_bcm] = { t = _bcq, shadow = _bcp, stroke = _bcr, grad = _bcs }
	end
	local function _bct()
		local _bcu = _dt(_dO.font)
		_bci.Text = _dO.font .. ((_dO.look and _dO.look ~= "") and (string.char(32,32,32,194,183,32,32,32) .. _dO.look) or "")
		local _bcv, _bcw = _eg.colors()
		for _bcx, _bcy in _bcl do
			
			local _bcz = _dO.highlightSung and _bcx <= 2
			local _bcA = _bcz and _dO.highlightColor or _bcv
			local _bcB = _bcz and _dO.highlightColor or ((_dO.useGradient and _dO.color2) or _bcw or _bcv)
			_bcy.t.FontFace = _bcu
			_bcy.shadow.FontFace = _bcu
			_bcy.t.TextColor3 = _dJ
			_bcy.t.TextTransparency = _dO.textTransparency
			if _dO.rainbow and not _bcz then
				local _bcC = (_bcx - 1) / #_bcl
				_bcy.grad.Color = ColorSequence.new(Color3.fromHSV(_bcC, 0.6, 1), Color3.fromHSV((_bcC + 0.2) % 1, 0.6, 1))
			else
				_bcy.grad.Color = ColorSequence.new(_bcA, (_dO.useGradient or _bcz) and _bcB or _bcA)
			end
			_bcy.grad.Rotation = 90
			local _bcD = math.clamp(_dO.outlineSize or 2, 1, 8)
			if _dO.outline then
				_bcy.stroke.Enabled = true
				_bcy.stroke.Color = _dO.outlineColor
				_bcy.stroke.Thickness = _bcD * 0.6
				_bcy.stroke.Transparency = _dO.textTransparency
			elseif _dO.glow then
				_bcy.stroke.Enabled = true
				_bcy.stroke.Color = _bcA
				_bcy.stroke.Thickness = _bcD
				_bcy.stroke.Transparency = 0.6
			else
				_bcy.stroke.Enabled = false
			end
			_bcy.shadow.Visible = _dO.shadow ~= false
			_bcy.shadow.TextColor3 = _dO.shadowColor or _bF(12, 12, 18)
			_bcy.shadow.TextTransparency = 0.35 + _dO.textTransparency * 0.6
			local _bcE = math.clamp((_dO.shadowOffset or 4) * 0.5, 1, 4)
			_bcy.shadow.Position = UDim2.fromOffset(_bcE, _bcE)
		end
	end
	_em(string.char(115,101,116,116,105,110,103,115), _bct)
	_bct()
	
	_E(_f.Heartbeat, function()
		if _bcg.Visible and _dO.shimmer then
			local _bcF = (os.clock() * 0.8) % 1.6
			for _bcG, _bcH in _bcl do
				local _bcI = math.abs(_bcF - (_bcG - 0.5) / #_bcl)
				_bcH.t.TextColor3 = _bF(185, 185, 195):Lerp(_dJ, math.clamp(1 - _bcI * 3, 0, 1))
			end
		end
	end)
	
	_bbX.Size = UDim2.new(1, 0, 1, -_bcf)
	_bbX.Position = UDim2.fromOffset(0, _bcf)
	_bbX:SetAttribute(string.char(84,111,112,79,102,102,115,101,116), _bcf)
	local function _bcJ()
		_bcg.Visible = _bbX.Visible
		if _bcg.Visible then
			_bct()
		end
	end
	_bbX:GetPropertyChangedSignal(string.char(86,105,115,105,98,108,101)):Connect(_bcJ)
	_bcJ()
	return _bch
end
_ea.buildStylePreview()


local _bcK = _Tz(string.char(83,107,105,101,115), string.char(83,107,105,101,115), string.char(83,107,121,32,109,111,111,100,115,32,102,111,114,32,121,111,117,114,32,99,108,105,101,110,116,58,32,116,105,109,101,32,111,102,32,100,97,121,44,32,104,97,122,101,32,97,110,100,32,97,117,114,111,114,97,46))
local _bcL = _Ub(_bcK, 3, 74)
for _bcM, _bcN in _tJ do
	local _bcO = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, LayoutOrder = _bcM, BackgroundColor3 = _dJ, Parent = _bcL })
	_Oi(_bcO, 8)
	_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Color = ColorSequence.new(_bcN.thumb[1], _bcN.thumb[2]), Parent = _bcO })
	local _bcP = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 22), Position = UDim2.new(0, 0, 1, -22), BackgroundColor3 = _bF(12, 10, 20), BackgroundTransparency = 0.25, Parent = _bcO })
	_Oi(_bcP, 8)
	_Qi({ Text = string.char(32,32) .. _bcN.name, FontFace = _cN, TextSize = 11, Size = UDim2.fromScale(1, 1), Parent = _bcP })
	local _bcQ = _Ol(_bcO, _cJ.accentHi, 2, 1)
	_bcO.MouseButton1Click:Connect(function()
		_ex(string.char(115,107,121), _bcN.name)
	end)
	_Uh(string.char(115,107,121), function()
		_bcQ.Transparency = _dO.sky == _bcN.name and 0 or 1
	end)
end
_TJ(_bcK, string.char(83,107,121,32,101,102,102,101,99,116,115))
_Uw(_bcK, string.char(87,101,97,116,104,101,114,32,97,110,100,32,112,97,114,116,105,99,108,101,115), string.char(115,107,121,80,97,114,116,105,99,108,101,115), (string.char(83,110,111,119,44,32,114,97,105,110,44,32,112,101,116,97,108,115,44,32,101,109,98,101,114,115,44,32,115,116,97,114,115,32,97,110,100,32,102,105,114,101,102,108,105,101,115,32,111,110,32,115,107,105,101,115,32,116,104,97,116,32,104,97)..string.char(118,101,32,116,104,101,109,46)))
_UI(_bcK, string.char(80,97,114,116,105,99,108,101,32,97,109,111,117,110,116), string.char(112,97,114,116,105,99,108,101,82,97,116,101), 0.2, 2, 0.05, _Yw)
_Uw(_bcK, string.char(83,107,121,32,112,117,108,115,101,115,32,119,105,116,104,32,116,104,101,32,98,101,97,116), string.char(115,107,121,66,101,97,116), (string.char(65,117,114,111,114,97,32,114,105,98,98,111,110,115,32,97,110,100,32,116,104,101,32,115,107,121,32,98,114,105,103,104,116,101,110,32,111,110,32,116,104,101,32,98,101,97,116,32,40,110,101,101,100,115,32,66,101,97,116,32,112,117,108,115)..string.char(101,32,105,110,32,72,85,68,41,46)))
_TQ(_bcK, (string.char(83,107,121,32,109,111,111,100,115,32,99,104,97,110,103,101,32,121,111,117,114,32,111,119,110,32,99,108,105,101,110,116,39,115,32,108,105,103,104,116,105,110,103,44,32,104,97,122,101,44,32,115,116,97,114,115,32,97,110,100,32,119,101,97)..string.char(116,104,101,114,46,32,78,111,98,111,100,121,32,101,108,115,101,32,115,101,101,115,32,116,104,101,109,44,32,97,110,100,32,99,104,111,111,115,105,110,103,32,79,102,102,32,114,101,115,116,111,114,101,115,32,116,104,101,32,103,97,109,101,39)..string.char(115,32,111,114,105,103,105,110,97,108,32,108,105,103,104,116,105,110,103,46,32,73,102,32,116,104,101,32,103,97,109,101,32,114,117,110,115,32,105,116,115,32,111,119,110,32,100,97,121,47,110,105,103,104,116,32,99,121,99,108,101,32,116,104)..string.char(101,32,116,119,111,32,109,97,121,32,102,105,103,104,116,46)))


local _bcR = _Tz(string.char(72,85,68), string.char(72,85,68), string.char(84,104,101,32,108,121,114,105,99,32,98,97,114,32,111,110,32,121,111,117,114,32,115,99,114,101,101,110,32,97,110,100,32,111,116,104,101,114,32,111,110,45,115,99,114,101,101,110,32,101,120,116,114,97,115,46))
_TJ(_bcR, string.char(76,121,114,105,99,32,98,97,114))
_Uw(_bcR, string.char(76,121,114,105,99,32,98,97,114), string.char(104,117,100,66,97,114), string.char(84,104,101,32,99,117,114,114,101,110,116,32,108,105,110,101,32,111,110,32,121,111,117,114,32,115,99,114,101,101,110,32,119,105,116,104,32,116,104,101,32,115,117,110,103,32,119,111,114,100,32,104,105,103,104,108,105,103,104,116,101,100,46))
_VI(_bcR, string.char(83,116,121,108,101), string.char(104,117,100,83,116,121,108,101), { string.char(67,97,114,100), string.char(66,97,114), string.char(77,105,110,105,109,97,108) }, {
	Card = string.char(67,111,118,101,114,44,32,115,111,110,103,32,110,97,109,101,44,32,116,104,101,32,108,105,110,101,32,97,110,100,32,116,104,101,32,110,101,120,116,32,108,105,110,101,46),
	Bar = string.char(65,32,115,108,105,109,32,112,105,108,108,32,119,105,116,104,32,116,104,101,32,116,105,109,101,32,97,110,100,32,116,104,101,32,108,105,110,101,46),
	Minimal = string.char(74,117,115,116,32,116,104,101,32,119,111,114,100,115,44,32,110,111,32,98,97,99,107,103,114,111,117,110,100,46),
})
_VI(_bcR, string.char(80,111,115,105,116,105,111,110), string.char(104,117,100,80,111,115,105,116,105,111,110), { string.char(84,111,112), string.char(66,111,116,116,111,109) })
_UI(_bcR, string.char(83,105,122,101), string.char(104,117,100,83,99,97,108,101), 0.7, 1.6, 0.05, _Yw)
_Uw(_bcR, string.char(83,104,111,119,32,116,104,101,32,110,101,120,116,32,108,105,110,101), string.char(104,117,100,78,101,120,116), (string.char(84,104,101,32,108,105,110,101,32,99,111,109,105,110,103,32,117,112,44,32,102,97,100,101,100,44,32,117,110,100,101,114,32,116,104,101,32,99,117,114,114,101,110,116,32,111,110,101,32,40,67,97,114,100,32,97,110,100,32,77,105,110,105,109)..string.char(97,108,41,46)))
_TJ(_bcR, string.char(69,120,116,114,97,115))
_Uw(_bcR, string.char(84,105,116,108,101,32,99,97,114,100), string.char(116,105,116,108,101,67,97,114,100), string.char(65,32,34,110,111,119,32,112,108,97,121,105,110,103,34,32,99,97,114,100,32,105,110,32,116,104,101,32,115,107,121,32,98,101,102,111,114,101,32,116,104,101,32,102,105,114,115,116,32,108,121,114,105,99,46))
_Uw(_bcR, string.char(66,101,97,116,32,112,117,108,115,101), string.char(98,101,97,116,80,117,108,115,101), (string.char(84,104,101,32,115,117,110,103,32,119,111,114,100,32,112,117,108,115,101,115,32,119,105,116,104,32,116,104,101,32,109,117,115,105,99,39,115,32,108,111,117,100,110,101,115,115,32,40,110,101,101,100,115,32,114,101,97,108,32,97,117,100,105,111)..string.char(41,46)))
end


do
local _bcS = _Tz(string.char(69,100,105,116,111,114), string.char(76,121,114,105,99,115,32,101,100,105,116,111,114), string.char(87,114,105,116,101,32,111,114,32,112,97,115,116,101,32,116,105,109,101,100,32,108,121,114,105,99,115,32,102,111,114,32,97,32,115,111,110,103,46))
local _bcT = _TE(_bcS, 40)
_Qi({ Text = string.char(69,100,105,116,105,110,103), TextColor3 = _cJ.sub, Size = UDim2.fromOffset(60, 40), Position = UDim2.fromOffset(12, 0), Parent = _bcT })
local _bcU = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, -84, 0, 28), Position = UDim2.fromOffset(72, 6), BackgroundColor3 = _cJ.panel2, Parent = _bcT })
_Oi(_bcU, 7)
local _bcV = _Qi({ Text = string.char(78,111,32,115,111,110,103), FontFace = _cN, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, -56, 1, 0), Position = UDim2.fromOffset(28, 0), Parent = _bcU })
_TQ(_bcS, (string.char(70,111,114,109,97,116,58,32,91,109,109,58,115,115,46,120,120,93,32,116,101,120,116,46,32,79,112,116,105,111,110,97,108,58,32,91,115,116,97,114,116,45,101,110,100,93,32,101,120,112,108,105,99,105,116,32,101,110,100,44,32,91,48,48)..string.char(58,49,48,46,48,48,93,91,48,49,58,50,48,46,48,48,93,32,114,101,112,101,97,116,115,44,32,60,109,109,58,115,115,46,120,120,62,32,119,111,114,100,32,115,116,97,109,112,115,44,32,123,119,111,114,100,125,32,47,32,123,108,105,110)..string.char(101,125,32,47,32,123,115,99,97,116,116,101,114,125,32,112,101,114,45,108,105,110,101,32,97,110,105,109,97,116,105,111,110,44,32,91,116,105,58,93,32,91,97,114,58,93,32,91,111,102,102,115,101,116,58,109,115,93,32,116,97,103,115,46)..string.char(32,65,110,32,101,109,112,116,121,32,91,109,109,58,115,115,46,120,120,93,32,108,105,110,101,32,101,110,100,115,32,116,104,101,32,112,114,101,118,105,111,117,115,32,108,105,110,101,46,32,84,105,112,58,32,116,121,112,101,32,116,104,101,32)..string.char(108,105,110,101,115,32,119,105,116,104,111,117,116,32,116,105,109,101,115,44,32,112,108,97,121,32,116,104,101,32,115,111,110,103,44,32,112,117,116,32,116,104,101,32,99,117,114,115,111,114,32,111,110,32,97,32,108,105,110,101,32,97,110,100)..string.char(32,112,114,101,115,115,32,83,116,97,109,112,32,105,110,32,116,105,109,101,32,119,105,116,104,32,116,104,101,32,115,105,110,103,101,114,46)))
local _bcW = _TE(_bcS, 230)
local _bcX = _NY(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), {
	Size = UDim2.new(1, -16, 1, -16), Position = UDim2.fromOffset(8, 8), BackgroundColor3 = _cJ.bg, BorderSizePixel = 0,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3, Parent = _bcW,
})
_Oi(_bcX, 8)
local _bcY = _NY(string.char(84,101,120,116,66,111,120), {
	MultiLine = true, ClearTextOnFocusLost = false, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
	TextYAlignment = Enum.TextYAlignment.Top, FontFace = Font.new(_cK(string.char(73,110,99,111,110,115,111,108,97,116,97))), TextSize = 14, TextColor3 = _cJ.text, Text = "",
	PlaceholderText = (string.char(91,48,48,58,48,53,46,50,48,93,32,73,32,67,65,78,32,83,69,69,32,84,72,69,32,76,73,71,72,84,10,91,48,48,58,48,56,46,53,48,93,32,84,72,69,32,87,79,82,76,68,32,73,83,32,67,72,65,78,71,73,78,71,10)..string.char(91,48,48,58,49,50,46,48,48,93,32,87,69,32,65,82,69,32,65,76,73,86,69)),
	PlaceholderColor3 = _cJ.dim, BackgroundTransparency = 1, Size = UDim2.new(1, -14, 0, 200),
	AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.fromOffset(6, 6), Parent = _bcX,
})
local _bcZ
local _bda = nil
local _bdb = 1
_bcY:GetPropertyChangedSignal(string.char(67,117,114,115,111,114,80,111,115,105,116,105,111,110)):Connect(function()
	if _bcY.CursorPosition > 0 then
		_bdb = _bcY.CursorPosition
	end
end)

local function _bdc()
	if not _dR.editorUid then
		return nil
	end
	
	
	return _dR.byUid[_dR.editorUid] or _ej.byUid[_dR.editorUid]
end
local function _bdd(_bde)
	local _bdf = #_bde.lines
	local _bdg = 0
	for _bdh, _bdi in _bde.lines do
		if _bdi.stamped then
			_bdg += 1
		end
	end
	local _bdj = {}
	if _bdf > 0 then
		table.insert(_bdj, ((string.char(226,156,147,32,37,100,32,116,105,109,101,100,32,108,105,110,101,115,44,32,115,111,114,116,101,100,32,98,121,32,116,105,109,101,46,32,37,100,32,119,105,116,104,32,119,111,114,100,32,115,116,97,109,112,115,44,32,37,100,32,119,105,116,104)..string.char(32,101,115,116,105,109,97,116,101,100,32,119,111,114,100,32,116,105,109,105,110,103,46))):format(_bdf, _bdg, _bdf - _bdg))
	else
		table.insert(_bdj, string.char(78,111,32,116,105,109,101,100,32,108,105,110,101,115,46))
	end
	for _bdk = 1, math.min(8, #_bde.errors) do
		table.insert(_bdj, string.char(226,128,162,32) .. _bde.errors[_bdk])
	end
	if #_bde.errors > 8 then
		table.insert(_bdj, (string.char(226,128,162,32,226,128,166,97,110,100,32,37,100,32,109,111,114,101)):format(#_bde.errors - 8))
	end
	return table.concat(_bdj, string.char(10)), (#_bde.errors > 0 and _cJ.warn) or (_bdf > 0 and _cJ.good) or _cJ.sub
end

function _ea.loadEditor(_bdl)
	local _bdm = _bdc() or _dT.song() or _dR.songs[1]
	_dR.editorUid = _bdm and _bdm.uid or nil
	_bcV.Text = _bdm and _bdm.title or string.char(78,111,32,115,111,110,103,115,46,32,65,100,100,32,111,110,101,32,105,110,32,80,108,97,121,108,105,115,116,46)
	if not _bdl and _bda == _dR.editorUid then
		return
	end
	_bda = _dR.editorUid
	_bcY.Text = _bdm and _bdm.lyricsText or ""
	_bdb = 1
	if _bcZ then
		if _bdm then
			local _bdn, _bdo = _bdd(_bdm.parsed)
			_bcZ.Text = _bdn
			_bcZ.TextColor3 = _bdo
		else
			_bcZ.Text = ""
		end
	end
end

local function _bdp(_bdq)
	if #_dR.songs == 0 then
		return
	end
	local _bdr = 1
	for _bds, _bdt in _dR.songs do
		if _bdt.uid == _dR.editorUid then
			_bdr = _bds
		end
	end
	_dR.editorUid = _dR.songs[(_bdr - 1 + _bdq) % #_dR.songs + 1].uid
	_ea.loadEditor(true)
end
_Qz.chevron(string.char(99,104,101,118,114,111,110,76,101,102,116), _Qo({ Text = string.char(226,128,185), TextSize = 18, Size = UDim2.fromOffset(28, 28), BackgroundColor3 = _cJ.panel2, Parent = _bcU }, function()
	_bdp(-1)
end))
_Qz.chevron(string.char(99,104,101,118,114,111,110,82,105,103,104,116), _Qo({ Text = string.char(226,128,186), TextSize = 18, Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -28, 0, 0), BackgroundColor3 = _cJ.panel2, Parent = _bcU }, function()
	_bdp(1)
end))

local function _bdu()
	local _bdv = _bcY.Text
	local _bdw = math.clamp(_bdb, 1, #_bdv + 1)
	local _bdx = 1
	for _bdy = _bdw - 1, 1, -1 do
		if _bdv:sub(_bdy, _bdy) == string.char(10) then
			_bdx = _bdy + 1
			break
		end
	end
	local _bdz = _bdv:find(string.char(10), _bdx, true) or (#_bdv + 1)
	local _bdA = _bdv:sub(_bdx, _bdz - 1):gsub(string.char(94,37,115,42,37,91,37,100,43,58,37,100,43,37,46,63,37,100,42,37,93,37,115,42), "")
	local _bdB = _bo(_dT.time())
	local _bdC = _bdB .. string.char(32) .. _bdA
	_bdv = _bdv:sub(1, _bdx - 1) .. _bdC .. _bdv:sub(_bdz)
	_bcY.Text = _bdv
	_bdb = math.min(_bdx + #_bdC + 1, #_bdv + 1)
	local _bdD = _bdc()
	local _bdE = _dT.song()
	if _bdD and (not _bdE or _bdD.uid ~= _bdE.uid) then
		_bcZ.Text = string.char(83,116,97,109,112,101,100,32) .. _bdB .. string.char(44,32,98,117,116,32,116,104,101,32,115,111,110,103,32,112,108,97,121,105,110,103,32,105,115,32,110,111,116,32,116,104,101,32,111,110,101,32,121,111,117,32,97,114,101,32,101,100,105,116,105,110,103,46)
		_bcZ.TextColor3 = _cJ.warn
	else
		_bcZ.Text = string.char(83,116,97,109,112,101,100,32) .. _bdB .. string.char(46,32,67,117,114,115,111,114,32,109,111,118,101,100,32,116,111,32,116,104,101,32,110,101,120,116,32,108,105,110,101,46)
		_bcZ.TextColor3 = _cJ.sub
	end
end

_Yp(_bcS, {
	{ string.char(226,143,177,32,32,83,116,97,109,112), _bdu, width = 92 },
	{ string.char(83,97,118,101,32,38,32,112,97,114,115,101), function()
		local _bdF = _bdc()
		if not _bdF then
			_bcZ.Text = string.char(65,100,100,32,97,32,115,111,110,103,32,105,110,32,116,104,101,32,80,108,97,121,108,105,115,116,32,116,97,98,32,102,105,114,115,116,46)
			_bcZ.TextColor3 = _cJ.danger
			return
		end
		local _bdG = _dU.setLyrics(_bdF, _bcY.Text)
		local _bdH, _bdI = _bdd(_bdG)
		_bcZ.Text = _bdH
		_bcZ.TextColor3 = _bdI
	end, width = 110, color = _cJ.accent },
	{ string.char(82,101,118,101,114,116), function()
		_ea.loadEditor(true)
	end, width = 76 },
	{ string.char(67,108,101,97,114,32,98,111,120), function()
		_bcY.Text = ""
		_bcZ.Text = string.char(66,111,120,32,99,108,101,97,114,101,100,46,32,80,114,101,115,115,32,83,97,118,101,32,38,32,112,97,114,115,101,32,116,111,32,114,101,109,111,118,101,32,116,104,105,115,32,115,111,110,103,39,115,32,108,121,114,105,99,115,46)
		_bcZ.TextColor3 = _cJ.sub
	end, width = 86 },
	{ string.char(68,101,109,111), function()
		_bcY.Text = _dN
		_bcZ.Text = (string.char(68,101,109,111,32,108,121,114,105,99,115,32,108,111,97,100,101,100,32,105,110,116,111,32,116,104,101,32,98,111,120,46,32,80,114,101,115,115,32,83,97,118,101,32,38,32,112,97,114,115,101,32,116,111,32,107,101,101,112,32,116,104,101,109)..string.char(46))
		_bcZ.TextColor3 = _cJ.sub
	end, width = 64 },
})
_Yp(_bcS, {
	{ string.char(226,153,171,32,32,70,105,110,100,32,111,110,108,105,110,101), function()
		local _bdJ = _bdc()
		if not _bdJ then
			return
		end
		_bcZ.Text = string.char(83,101,97,114,99,104,105,110,103,32,108,114,99,108,105,98,46,110,101,116,32,102,111,114,32) .. _bdJ.title .. string.char(226,128,166)
		_bcZ.TextColor3 = _cJ.sub
		task.spawn(function()
			local _bdK = (_bdJ.uid == _dR.currentUid and not _dT.preview) and _eB.TimeLength or nil
			if _ei.fetch(_bdJ, _bdK) then
				_ea.loadEditor(true)
				_bcZ.Text = string.char(70,111,117,110,100,32,97,110,100,32,115,97,118,101,100,46,32) .. _bcZ.Text
			else
				_bcZ.Text = (string.char(78,111,116,104,105,110,103,32,102,111,117,110,100,46,32,67,104,101,99,107,32,116,104,101,32,116,105,116,108,101,47,97,114,116,105,115,116,32,40,102,105,108,101,32,110,97,109,101,32,34,65,114,116,105,115,116,32,45,32,84,105,116,108,101)..string.char(34,41,32,111,114,32,116,121,112,101,32,116,104,101,32,108,121,114,105,99,115,32,121,111,117,114,115,101,108,102,46))
				_bcZ.TextColor3 = _cJ.warn
			end
		end)
	end, width = 130 },
})
_bcZ = _TQ(_bcS, "", _cJ.sub)
_em(string.char(112,108,97,121,108,105,115,116), function()
	local _bdL = _bdc()
	_bcV.Text = _bdL and _bdL.title or string.char(78,111,32,115,111,110,103)
end)
end


do

(function()
local _bdM = _Tz(string.char(83,112,111,116,105,102,121), string.char(67,111,110,110,101,99,116), (string.char(76,105,110,107,32,121,111,117,114,32,83,112,111,116,105,102,121,32,111,110,99,101,46,32,84,104,101,110,32,116,104,101,32,108,121,114,105,99,115,32,102,111,108,108,111,119,32,119,104,97,116,101,118,101,114,32,121,111,117,32,112,108,97,121)..string.char(32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,97,112,112,46)))
local _bdN = _Tz(string.char(83,112,111,116,105,102,121,77,117,115,105,99), string.char(83,112,111,116,105,102,121,32,115,101,97,114,99,104), string.char(83,101,97,114,99,104,32,83,112,111,116,105,102,121,44,32,112,108,97,121,32,111,114,32,113,117,101,117,101,32,115,111,110,103,115,44,32,97,110,100,32,115,101,101,32,119,104,97,116,39,115,32,117,112,32,110,101,120,116,46))
local _bdO = _J(string.char(115,101,116,99,108,105,112,98,111,97,114,100), string.char(116,111,99,108,105,112,98,111,97,114,100), string.char(115,101,116,95,99,108,105,112,98,111,97,114,100))
local function _bdP(_bdQ, _bdR)
	if _bdO and pcall(_bdO, _bdQ) then
		_ej.setStatus(_bdR .. string.char(32,99,111,112,105,101,100,46,32,80,97,115,116,101,32,105,116,32,119,105,116,104,32,67,116,114,108,43,86,46), _cJ.good)
		_ea.toast(_bdR .. string.char(32,99,111,112,105,101,100))
	else
		_ej.setStatus((string.char(67,111,112,121,105,110,103,32,105,115,110,39,116,32,115,117,112,112,111,114,116,101,100,32,104,101,114,101,46,32,67,108,105,99,107,32,116,104,101,32,98,111,120,44,32,115,101,108,101,99,116,32,116,104,101,32,116,101,120,116,32,97,110,100)..string.char(32,112,114,101,115,115,32,67,116,114,108,43,67,46)), _cJ.warn)
	end
end


local _bdS = _TE(_bdM, 104)
local _bdT = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.dim, Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(16, 19), Parent = _bdS })
_Oi(_bdT, 6)
local _bdU = _Qi({ Text = "", FontFace = _cO, TextSize = 18, Size = UDim2.new(1, -200, 0, 24), Position = UDim2.fromOffset(38, 12), Parent = _bdS })
local _bdV = _Qi({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, TextWrapped = true, Size = UDim2.new(1, -200, 0, 32), Position = UDim2.fromOffset(38, 36), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bdS })
local _bdW = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, TextWrapped = true, Size = UDim2.new(1, -32, 0, 28), Position = UDim2.fromOffset(16, 72), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bdS })
local _bdX = false
local _bdY = _Qo({ Text = "", TextSize = 12, FontFace = _cO, Size = UDim2.fromOffset(150, 34), Position = UDim2.new(1, -166, 0, 14), Radius = 17, Parent = _bdS })
_Uw(_bdM, string.char(83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101), string.char(115,112,111,116,105,102,121,77,111,100,101), (string.char(83,104,111,119,32,108,121,114,105,99,115,32,102,111,114,32,116,104,101,32,115,111,110,103,32,112,108,97,121,105,110,103,32,105,110,32,83,112,111,116,105,102,121,46,32,80,105,99,107,105,110,103,32,111,110,101,32,111,102,32,121,111,117,114)..string.char(32,111,119,110,32,115,111,110,103,115,32,116,117,114,110,115,32,105,116,32,111,102,102,46)))
if not _ej.available then
	_TQ(_bdM, (string.char(89,111,117,114,32,101,120,101,99,117,116,111,114,32,104,97,115,32,110,111,32,114,101,113,117,101,115,116,40,41,32,102,117,110,99,116,105,111,110,44,32,115,111,32,83,112,111,116,105,102,121,32,99,97,110,39,116,32,98,101,32,114,101,97)..string.char(99,104,101,100,32,102,114,111,109,32,104,101,114,101,46)), _cJ.danger)
end


local _bdZ = _TJ(_bdM, string.char(83,101,116,32,117,112,32,40,97,98,111,117,116,32,50,32,109,105,110,117,116,101,115,44,32,111,110,99,101,41))
local _bea = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bdM })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bea })
local function _beb(_bec, _bed, _bee, _bef)
	local _beg = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = _bec, Parent = _bea })
	_Oi(_beg, 14)
	_Ol(_beg, _cJ.stroke, 1, 0.75)
	_Oq(_beg, 12, 14, 12, 14)
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _beg })
	local _beh = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 1, Parent = _beg })
	local _bei = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(26, 26), Parent = _beh })
	_Oi(_bei, 13)
	_Qi({ Text = tostring(_bec), FontFace = _cO, TextSize = 13, TextColor3 = _dJ, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bei })
	_Qi({ Text = _bed, FontFace = _cO, TextSize = 14, Size = UDim2.new(1, -40, 1, 0), Position = UDim2.fromOffset(36, 0), Parent = _beh })
	_Qi({
		Text = _bee, RichText = true, TextSize = 12, TextColor3 = _cJ.sub, TextWrapped = true, TextTruncate = Enum.TextTruncate.None,
		TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, Parent = _beg,
	})
	if _bef then
		return _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, _bef), LayoutOrder = 3, Parent = _beg })
	end
end
_beb(1, string.char(85,115,101,32,121,111,117,114,32,80,114,101,109,105,117,109,32,97,99,99,111,117,110,116), (string.char(83,112,111,116,105,102,121,32,111,110,108,121,32,108,101,116,115,32,110,101,119,32,97,112,112,115,32,119,111,114,107,32,102,111,114,32,97,99,99,111,117,110,116,115,32,119,105,116,104,32,60,98,62,83,112,111,116,105,102,121,32,80,114,101)..string.char(109,105,117,109,60,47,98,62,46,32,85,115,101,32,116,104,101,32,115,97,109,101,32,83,112,111,116,105,102,121,32,97,99,99,111,117,110,116,32,121,111,117,32,112,108,97,121,32,109,117,115,105,99,32,111,110,46)))
local _bej = _beb(2, string.char(67,114,101,97,116,101,32,97,32,83,112,111,116,105,102,121,32,97,112,112), (string.char(79,112,101,110,32,116,104,101,32,60,98,62,83,112,111,116,105,102,121,32,100,101,118,101,108,111,112,101,114,32,100,97,115,104,98,111,97,114,100,60,47,98,62,32,105,110,32,121,111,117,114,32,98,114,111,119,115,101,114,32,40,108,105,110)..string.char(107,32,98,101,108,111,119,41,44,32,108,111,103,32,105,110,44,32,97,110,100,32,112,114,101,115,115,32,60,98,62,67,114,101,97,116,101,32,97,112,112,60,47,98,62,46)), 32)
local _bek = string.char(104,116,116,112,115,58,47,47,100,101,118,101,108,111,112,101,114,46,115,112,111,116,105,102,121,46,99,111,109,47,100,97,115,104,98,111,97,114,100)
local _bel = _TU(_bej, "", UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
_bel.Text = _bek
_bel.TextEditable = false
local _bem = _Qo({ Text = string.char(67,111,112,121,32,108,105,110,107), TextSize = 12, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.accent, Parent = _bej }, function()
	_bdP(_bek, string.char(68,97,115,104,98,111,97,114,100,32,108,105,110,107))
end)
_Qk(_bem, _cJ.accent, _cJ.accentHi)
local _ben = _beb(3, string.char(70,105,108,108,32,105,110,32,116,104,101,32,102,111,114,109), (string.char(60,98,62,65,112,112,32,110,97,109,101,60,47,98,62,32,97,110,100,32,60,98,62,65,112,112,32,100,101,115,99,114,105,112,116,105,111,110,60,47,98,62,58,32,97,110,121,116,104,105,110,103,44,32,101,46,103,46,32,76,121,114,105,99)..string.char(115,51,68,46,10,60,98,62,82,101,100,105,114,101,99,116,32,85,82,73,115,60,47,98,62,58,32,112,97,115,116,101,32,116,104,101,32,97,100,100,114,101,115,115,32,98,101,108,111,119,32,60,98,62,101,120,97,99,116,108,121,60,47,98)..string.char(62,32,97,110,100,32,112,114,101,115,115,32,60,98,62,65,100,100,60,47,98,62,46,10,85,110,100,101,114,32,60,105,62,87,104,105,99,104,32,65,80,73,47,83,68,75,115,32,97,114,101,32,121,111,117,32,112,108,97,110,110,105,110,103)..string.char(32,116,111,32,117,115,101,63,60,47,105,62,32,116,105,99,107,32,60,98,62,87,101,98,32,65,80,73,60,47,98,62,46,32,65,99,99,101,112,116,32,116,104,101,32,116,101,114,109,115,32,97,110,100,32,112,114,101,115,115,32,60,98,62)..string.char(83,97,118,101,60,47,98,62,46)), 32)
local _beo = _TU(_ben, "", UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
_beo.Text = _ej.REDIRECT
_beo.TextEditable = false
local _bep = _Qo({ Text = string.char(67,111,112,121,32,97,100,100,114,101,115,115), TextSize = 12, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.accent, Parent = _ben }, function()
	_bdP(_ej.REDIRECT, string.char(82,101,100,105,114,101,99,116,32,85,82,73))
end)
_Qk(_bep, _cJ.accent, _cJ.accentHi)
local _beq = _beb(4, string.char(67,111,112,121,32,121,111,117,114,32,116,119,111,32,107,101,121,115), (string.char(73,110,32,121,111,117,114,32,110,101,119,32,97,112,112,32,112,114,101,115,115,32,60,98,62,83,101,116,116,105,110,103,115,60,47,98,62,46,32,67,111,112,121,32,116,104,101,32,60,98,62,67,108,105,101,110,116,32,73,68,60,47,98,62)..string.char(44,32,116,104,101,110,32,112,114,101,115,115,32,60,98,62,86,105,101,119,32,99,108,105,101,110,116,32,115,101,99,114,101,116,60,47,98,62,32,97,110,100,32,99,111,112,121,32,116,104,97,116,32,116,111,111,46,32,80,97,115,116,101,32)..string.char(116,104,101,109,32,104,101,114,101,32,40,116,104,101,121,39,114,101,32,115,97,118,101,100,32,111,110,32,116,104,105,115,32,80,67,32,111,110,108,121,41,46)), 68)
local _ber = _TU(_beq, string.char(67,108,105,101,110,116,32,73,68), UDim2.new(1, 0, 0, 30), UDim2.fromOffset(0, 1))
_ber.Text = _ej.creds.clientId
local _bes = _TU(_beq, _ej.creds.clientSecret ~= "" and string.char(67,108,105,101,110,116,32,115,101,99,114,101,116,32,40,115,97,118,101,100,44,32,116,121,112,101,32,116,111,32,114,101,112,108,97,99,101,41) or string.char(67,108,105,101,110,116,32,115,101,99,114,101,116), UDim2.new(1, 0, 0, 30), UDim2.fromOffset(0, 37))
local function _bet()
	local _beu, _bev = _bh(_ber.Text), _bh(_bes.Text)
	if _beu ~= "" then
		_ej.creds.clientId = _beu
	end
	if _bev ~= "" then
		_ej.creds.clientSecret = _bev
		_bes.Text = ""
		_bes.PlaceholderText = string.char(67,108,105,101,110,116,32,115,101,99,114,101,116,32,40,115,97,118,101,100,44,32,116,121,112,101,32,116,111,32,114,101,112,108,97,99,101,41)
	end
	_ej.saveCreds()
	if _ej.creds.clientId == "" or _ej.creds.clientSecret == "" then
		_ej.setStatus(string.char(83,116,101,112,32,52,58,32,112,97,115,116,101,32,98,111,116,104,32,116,104,101,32,67,108,105,101,110,116,32,73,68,32,97,110,100,32,116,104,101,32,67,108,105,101,110,116,32,115,101,99,114,101,116,32,102,105,114,115,116,46), _cJ.warn)
		return false
	end
	return true
end
local _bew = _beb(5, string.char(76,111,103,32,105,110,32,116,111,32,83,112,111,116,105,102,121), (string.char(80,114,101,115,115,32,60,98,62,67,111,112,121,32,108,111,103,105,110,32,108,105,110,107,60,47,98,62,44,32,112,97,115,116,101,32,105,116,32,105,110,116,111,32,121,111,117,114,32,98,114,111,119,115,101,114,39,115,32,97,100,100,114,101)..string.char(115,115,32,98,97,114,44,32,97,110,100,32,112,114,101,115,115,32,60,98,62,65,103,114,101,101,60,47,98,62,46)), 32)
local _bex = _TU(_bew, string.char(89,111,117,114,32,108,111,103,105,110,32,108,105,110,107,32,97,112,112,101,97,114,115,32,104,101,114,101), UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
_bex.TextEditable = false
local _bez = _Qo({ Text = string.char(67,111,112,121,32,108,111,103,105,110,32,108,105,110,107), TextSize = 12, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.accent, Parent = _bew }, function()
	if not _bet() then
		return
	end
	local _bey = _ej.authUrl()
	_bex.Text = _bey
	_bdP(_bey, string.char(76,111,103,105,110,32,108,105,110,107))
end)
_Qk(_bez, _cJ.accent, _cJ.accentHi)
local _beA = _beb(6, string.char(80,97,115,116,101,32,116,104,101,32,97,100,100,114,101,115,115,32,98,97,99,107), (string.char(89,111,117,114,32,98,114,111,119,115,101,114,32,101,110,100,115,32,111,110,32,97,32,112,97,103,101,32,116,104,97,116,32,60,98,62,100,111,101,115,110,39,116,32,108,111,97,100,60,47,98,62,46,32,84,104,97,116,39,115,32,110,111,114)..string.char(109,97,108,46,32,67,111,112,121,32,116,104,101,32,60,98,62,119,104,111,108,101,32,97,100,100,114,101,115,115,60,47,98,62,32,102,114,111,109,32,116,104,101,32,97,100,100,114,101,115,115,32,98,97,114,32,40,105,116,32,115,116,97,114)..string.char(116,115,32,119,105,116,104,32,60,105,62,104,116,116,112,58,47,47,49,50,55,46,48,46,48,46,49,58,56,56,56,56,47,99,97,108,108,98,97,99,107,63,99,111,100,101,61,60,47,105,62,41,44,32,112,97,115,116,101,32,105,116,32,104)..string.char(101,114,101,32,97,110,100,32,112,114,101,115,115,32,60,98,62,67,111,110,110,101,99,116,60,47,98,62,46)), 32)
local _beB = _TU(_beA, string.char(104,116,116,112,58,47,47,49,50,55,46,48,46,48,46,49,58,56,56,56,56,47,99,97,108,108,98,97,99,107,63,99,111,100,101,61,226,128,166), UDim2.new(1, -150, 0, 30), UDim2.fromOffset(0, 1))
local _beE = _Qo({ Text = string.char(67,111,110,110,101,99,116), TextSize = 13, FontFace = _cO, Size = UDim2.fromOffset(140, 30), Position = UDim2.new(1, -140, 0, 1), BackgroundColor3 = _cJ.good, TextColor3 = _bF(10, 30, 18), Parent = _beA }, function()
	if not _bet() then
		return
	end
	if not _bh(_beB.Text):find(string.char(99,111,100,101,61), 1, true) then
		_ej.setStatus((string.char(83,116,101,112,32,54,58,32,112,97,115,116,101,32,116,104,101,32,119,104,111,108,101,32,97,100,100,114,101,115,115,32,102,114,111,109,32,121,111,117,114,32,98,114,111,119,115,101,114,46,32,73,116,32,104,97,115,32,99,111,100,101,61,32)..string.char(105,110,32,105,116,46)), _cJ.warn)
		return
	end
	_ej.setStatus(string.char(67,111,110,110,101,99,116,105,110,103,226,128,166), _cJ.sub)
	task.spawn(function()
		local _beC, _beD = _ej.connect(_beB.Text)
		if _beC then
			_beB.Text = ""
			_ej.setStatus((string.char(67,111,110,110,101,99,116,101,100,33,32,80,108,97,121,32,115,111,109,101,116,104,105,110,103,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,97,112,112,32,97,110,100,32,116,104,101,32,108,121,114,105,99,115,32,97,112,112,101)..string.char(97,114,46)), _cJ.good)
			_ea.toast(string.char(83,112,111,116,105,102,121,32,99,111,110,110,101,99,116,101,100))
			if _dO.spotifyMode then
				_ej.setActive(true)
			else
				_ex(string.char(115,112,111,116,105,102,121,77,111,100,101), true)
			end
		else
			_ej.setStatus(_beD, _cJ.danger)
		end
	end)
end)
_Qk(_beE, _cJ.good, _cJ.good:Lerp(_dJ, 0.2))

local _beF = _TJ(_bdM, string.char(73,102,32,115,111,109,101,116,104,105,110,103,32,103,111,101,115,32,119,114,111,110,103))
local _beG = _TQ(_bdM, table.concat({
	(string.char(226,128,162,32,34,85,115,101,114,32,110,111,116,32,114,101,103,105,115,116,101,114,101,100,34,32,47,32,97,99,99,101,115,115,32,114,101,102,117,115,101,100,58,32,105,110,32,116,104,101,32,100,97,115,104,98,111,97,114,100,32,111,112,101)..string.char(110,32,121,111,117,114,32,97,112,112,44,32,103,111,32,116,111,32,85,115,101,114,32,77,97,110,97,103,101,109,101,110,116,32,97,110,100,32,97,100,100,32,121,111,117,114,32,83,112,111,116,105,102,121,32,97,99,99,111,117,110,116,39,115)..string.char(32,110,97,109,101,32,97,110,100,32,101,109,97,105,108,46)),
	(string.char(226,128,162,32,34,73,78,86,65,76,73,68,95,67,76,73,69,78,84,58,32,73,110,118,97,108,105,100,32,114,101,100,105,114,101,99,116,32,85,82,73,34,58,32,116,104,101,32,82,101,100,105,114,101,99,116,32,85,82,73,32,105,110,32)..string.char(115,116,101,112,32,51,32,109,117,115,116,32,109,97,116,99,104,32,101,120,97,99,116,108,121,32,40,110,111,32,115,112,97,99,101,32,111,114,32,101,120,116,114,97,32,115,108,97,115,104,41,46,32,70,105,120,32,105,116,32,105,110,32,116)..string.char(104,101,32,97,112,112,39,115,32,83,101,116,116,105,110,103,115,32,97,110,100,32,112,114,101,115,115,32,83,97,118,101,46)),
	(string.char(226,128,162,32,34,78,111,32,97,99,116,105,118,101,32,100,101,118,105,99,101,34,58,32,115,116,97,114,116,32,112,108,97,121,105,110,103,32,97,32,115,111,110,103,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,97,112,112,32)..string.char(40,111,110,32,116,104,105,115,32,80,67,32,111,114,32,121,111,117,114,32,112,104,111,110,101,41,32,102,105,114,115,116,46)),
	(string.char(226,128,162,32,76,105,107,101,32,115,97,121,115,32,83,112,111,116,105,102,121,32,114,101,102,117,115,101,100,58,32,112,114,101,115,115,32,67,111,112,121,32,108,111,103,105,110,32,108,105,110,107,32,97,110,100,32,108,111,103,32,105,110,32)..string.char(111,110,99,101,32,109,111,114,101,46,32,76,105,107,105,110,103,32,110,101,101,100,115,32,111,110,101,32,101,120,116,114,97,32,112,101,114,109,105,115,115,105,111,110,46)),
	(string.char(226,128,162,32,87,114,111,110,103,32,107,101,121,115,58,32,112,97,115,116,101,32,116,104,101,109,32,97,103,97,105,110,32,105,110,32,115,116,101,112,32,52,32,97,110,100,32,114,101,100,111,32,115,116,101,112,115,32,53,32,97,110,100,32)..string.char(54,46)),
}, string.char(10)), _cJ.sub)
_TQ(_bdM, string.char(89,111,117,114,32,67,108,105,101,110,116,32,115,101,99,114,101,116,32,97,110,100,32,83,112,111,116,105,102,121,32,108,111,103,105,110,32,97,114,101,32,115,97,118,101,100,32,105,110,32,119,111,114,107,115,112,97,99,101,47) .. _ej.FILE .. string.char(46,32,68,111,110,39,116,32,115,104,97,114,101,32,116,104,97,116,32,102,105,108,101,32,111,114,32,115,104,111,119,32,116,104,101,32,115,101,99,114,101,116,32,105,110,32,115,99,114,101,101,110,115,104,111,116,115,46), _cJ.warn)

local _beH = nil
local function _beI()
	local _beJ = _ej.connected()
	_bdW.Text = _ej.status or ""
	_bdW.TextColor3 = _ej.statusColor or _cJ.sub
	_bdT.BackgroundColor3 = _beJ and _cJ.good or _cJ.warn
	_bdU.Text = _beJ and (string.char(67,111,110,110,101,99,116,101,100) .. (_beH and (string.char(32,97,115,32) .. _beH) or "")) or string.char(78,111,116,32,99,111,110,110,101,99,116,101,100,32,121,101,116)
	_bdV.Text = _beJ and (_ej.active and string.char(76,121,114,105,99,115,32,102,111,108,108,111,119,32,121,111,117,114,32,83,112,111,116,105,102,121,46,32,80,108,97,121,32,115,111,109,101,116,104,105,110,103,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,97,112,112,46) or string.char(84,117,114,110,32,111,110,32,83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101,32,98,101,108,111,119,32,116,111,32,117,115,101,32,105,116,46))
		or (string.char(70,111,108,108,111,119,32,116,104,101,32,54,32,115,116,101,112,115,32,98,101,108,111,119,32,111,110,99,101,46,32,65,102,116,101,114,32,116,104,97,116,44,32,108,121,114,105,99,115,32,115,104,111,119,32,102,111,114,32,119,104,97,116,101)..string.char(118,101,114,32,121,111,117,32,112,108,97,121,32,105,110,32,83,112,111,116,105,102,121,46))
	_bdY.Text = _beJ and (_bdX and string.char(72,105,100,101,32,115,101,116,117,112,32,115,116,101,112,115) or string.char(83,101,116,117,112,32,115,116,101,112,115)) or string.char(83,116,97,114,116,32,97,116,32,115,116,101,112,32,49,32,226,134,147)
	_Qk(_bdY, _beJ and _cJ.panel2 or _cJ.accent, _beJ and _cJ.panel3 or _cJ.accentHi)
	_bdY.TextColor3 = _beJ and _cJ.text or _dJ
	local _beK = not _beJ or _bdX
	_bea.Visible, _bdZ.Parent.Visible = _beK, _beK
	_beF.Parent.Visible, _beG.Visible = _beK, _beK
	if _beJ and not _beH then
		_beH = false
		task.spawn(function()
			local _beL, _beM = _ej.api(string.char(71,69,84), string.char(47,109,101))
			local _beN, _beO = pcall(_j.JSONDecode, _j, _beL == 200 and _beM or "")
			if _beN and type(_beO) == string.char(116,97,98,108,101) and type(_beO.display_name) == string.char(115,116,114,105,110,103) then
				_beH = _beO.display_name:sub(1, 40)
				_beI()
			end
		end)
	elseif not _beJ then
		_beH = nil
	end
end
_bdY.MouseButton1Click:Connect(function()
	if _ej.connected() then
		_bdX = not _bdX
		_beI()
	else
		_bdM.CanvasPosition = Vector2.new(0, math.max(0, _bea.AbsolutePosition.Y - _bdM.AbsolutePosition.Y + _bdM.CanvasPosition.Y - 40))
	end
end)
_em(string.char(115,112,111,116,105,102,121), _beI)
_beI()
_Yp(_bdM, {
	{ string.char(68,105,115,99,111,110,110,101,99,116), function()
		_ej.disconnect()
		_beI()
	end, width = 110 },
})


do
do
	local _beP = _TE(_bdN, 44)
		_beP.Visible = false 
	local _beQ = _Qi({ Text = "", FontFace = _cN, TextSize = 12, Size = UDim2.new(1, -150, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _beP })
	local _beR
	local _beS, _beT = nil, nil
	local function _beU()
		_ek.likedNow = _beT == true
		_beR.Text = _beT and string.char(226,153,165,32,32,76,105,107,101,100) or string.char(226,153,161,32,32,76,105,107,101)
		_Qk(_beR, _beT and _cJ.accent or _cJ.panel2, _beT and _cJ.accentHi or nil)
	end
	function _ek.toggleLike()
		local _beV = _ej.active and _ej.song
		if not _beV or not _beV.trackId then
			_ea.toast(string.char(84,117,114,110,32,111,110,32,83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101,32,116,111,32,108,105,107,101,32,115,111,110,103,115,46))
			return
		end
		local _beW = not _beT
		task.spawn(function()
			local _beX, _beY = _ej.setLiked(_beV.trackId, _beW)
			if _beX then
				_beT = _beW
				_beU()
				_ea.toast(_beW and (string.char(226,153,165,32,76,105,107,101,100,32) .. _beV.title) or (string.char(82,101,109,111,118,101,100,32) .. _beV.title .. string.char(32,102,114,111,109,32,76,105,107,101,100,32,83,111,110,103,115)))
			else
				_ea.toast(tostring(_beY))
			end
		end)
	end
	_beR = _Qo({ Text = "", TextSize = 12, Size = UDim2.fromOffset(120, 28), Position = UDim2.new(1, -130, 0.5, -14), Parent = _beP }, _ek.toggleLike)
	local function _beZ()
		local _bfa = _ej.active and _ej.song
		_beQ.Text = _bfa and (_bfa.title .. string.char(32,32,194,183,32,32) .. _bfa.artist) or string.char(83,112,111,116,105,102,121,32,109,111,100,101,32,105,115,32,111,102,102,46)
		if not _bfa or _bfa.trackId == _beS then
			_beU()
			return
		end
		_beS, _beT = _bfa.trackId, nil
		_beU()
		task.spawn(function()
			local _bfb = _ej.isLiked(_bfa.trackId)
			if _beS == _bfa.trackId then
				_beT = _bfb == true
				_beU()
			end
		end)
	end
	_em(string.char(115,111,110,103), _beZ)
	_em(string.char(115,112,111,116,105,102,121), _beZ)
	_beZ()
end

	_TJ(_bdN, string.char(83,101,97,114,99,104,32,83,112,111,116,105,102,121))
	local _bfc = _TE(_bdN, 44)
	local _bfd = _TU(_bfc, string.char(83,111,110,103,32,111,114,32,97,114,116,105,115,116,226,128,166), UDim2.new(1, -110, 0, 28), UDim2.fromOffset(8, 8))
	local _bfe = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bdN })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bfe })
	local function _bff(_bfg)
		for _bfh, _bfi in _bfg:GetChildren() do
			if _bfi:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
				_bfi:Destroy()
			end
		end
	end
	local function _bfj(_bfk, _bfl, _bfm, _bfn)
		local _bfo = _TE(_bfk, 40)
		_bfo.LayoutOrder = _bfm
		local _bfp = _NY(string.char(73,109,97,103,101,76,97,98,101,108), { BackgroundColor3 = _cJ.panel2, Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(6, 5), ScaleType = Enum.ScaleType.Crop, Image = "", Parent = _bfo })
		_Oi(_bfp, 5)
		_Qi({ Text = _bfl.title, FontFace = _cN, TextSize = 12, Size = UDim2.new(1, _bfn and -186 or -56, 0, 16), Position = UDim2.fromOffset(44, 4), Parent = _bfo })
		_Qi({ Text = _bfl.artist .. string.char(32,32,194,183,32,32) .. _bm(_bfl.durationS), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, _bfn and -186 or -56, 0, 14), Position = UDim2.fromOffset(44, 21), Parent = _bfo })
		if _bfn then
			local _bfs = _Qo({ Text = string.char(226,150,182,32,80,108,97,121), TextSize = 11, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(64, 26), Position = UDim2.new(1, -136, 0.5, -13), Parent = _bfo }, function()
				task.spawn(function()
					local _bfq, _bfr = _ej.playUri(_bfl.uri)
					_ea.toast(_bfq and (string.char(80,108,97,121,105,110,103,32) .. _bfl.title) or tostring(_bfr))
				end)
			end)
			_Qk(_bfs, _cJ.accent, _cJ.accentHi)
			_Qo({ Text = string.char(43,32,81,117,101,117,101), TextSize = 11, Size = UDim2.fromOffset(64, 26), Position = UDim2.new(1, -68, 0.5, -13), Parent = _bfo }, function()
				task.spawn(function()
					local _bft, _bfu = _ej.queueUri(_bfl.uri)
					_ea.toast(_bft and (string.char(81,117,101,117,101,100,32) .. _bfl.title) or tostring(_bfu))
				end)
			end)
		end
		
		if _bfl.artUrl and _bfl.id and _O.localAudio then
			task.spawn(function()
				local _bfv = _ej.CACHE_DIR .. string.char(47,115,95) .. _ej.safeName(_bfl.id):sub(1, 20) .. string.char(46,106,112,103)
				if not _fe(_bfv) then
					local _bfw, _bfx = _ej.http(string.char(71,69,84), _bfl.artUrl)
					if _bfw ~= 200 or type(_bfx) ~= string.char(115,116,114,105,110,103) or #_bfx < 100 then
						return
					end
					_ej.ensureDir(_ej.CACHE_DIR)
					if not pcall(_O.write, _bfv, _bfx) then
						return
					end
				end
				local _bfy, _bfz = pcall(_eh.asset, _bfv)
				if _bfy and _bfz and _bfp.Parent then
					_bfp.Image = _bfz
				end
			end)
		end
		return _bfo
	end
	local _bfA = false
	local function _bfB()
		if _bfA then
			return
		end
		if not _ej.active then
			_ea.toast(string.char(84,117,114,110,32,111,110,32,83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101,32,102,105,114,115,116,46))
			return
		end
		_bfA = true
		_bff(_bfe)
		_TQ(_bfe, string.char(83,101,97,114,99,104,105,110,103,226,128,166), _cJ.dim)
		task.spawn(function()
			local _bfC, _bfD = _ej.search(_bfd.Text)
			_bfA = false
			_bff(_bfe)
			if not _bfC then
				_TQ(_bfe, tostring(_bfD), _cJ.warn)
				return
			end
			if #_bfC == 0 then
				_TQ(_bfe, string.char(78,111,116,104,105,110,103,32,102,111,117,110,100,46), _cJ.dim)
			end
			for _bfE, _bfF in _bfC do
				_bfj(_bfe, _bfF, _bfE, true)
			end
		end)
	end
	local _bfG = _Qo({ Text = string.char(83,101,97,114,99,104), TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(92, 28), Position = UDim2.new(1, -100, 0, 8), Parent = _bfc }, _bfB)
	_Qk(_bfG, _cJ.accent, _cJ.accentHi)
	_bfd.FocusLost:Connect(function(_bfH)
		if _bfH then
			_bfB()
		end
	end)

	_TJ(_bdN, string.char(85,112,32,110,101,120,116))
	local _bfI = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bdN })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bfI })
	local function _bfJ()
		_bff(_bfI)
		local _bfK = _ej.active and _ej.queue or {}
		if #_bfK == 0 then
			_TQ(_bfI, _ej.active and string.char(78,111,116,104,105,110,103,32,113,117,101,117,101,100,32,40,111,114,32,83,112,111,116,105,102,121,32,104,97,115,110,39,116,32,115,97,105,100,32,121,101,116,41,46) or string.char(84,117,114,110,32,111,110,32,83,112,111,116,105,102,121,32,108,121,114,105,99,115,32,109,111,100,101,32,116,111,32,115,101,101,32,121,111,117,114,32,113,117,101,117,101,46), _cJ.dim)
			return
		end
		for _bfL = 1, math.min(5, #_bfK) do
			if type(_bfK[_bfL]) == string.char(116,97,98,108,101) then
				_bfj(_bfI, _ej.trackInfo(_bfK[_bfL]), _bfL, false)
			end
		end
	end
	_em(string.char(115,112,111,116,105,102,121,81,117,101,117,101), _bfJ)
	_bfJ()
	_Yp(_bdN, {
		{ string.char(82,101,102,114,101,115,104,32,113,117,101,117,101), function()
			task.spawn(pcall, _ej.prefetchNext)
		end, width = 130 },
	})
	_TQ(_bdN, (string.char(76,105,107,101,32,115,97,121,115,32,83,112,111,116,105,102,121,32,114,101,102,117,115,101,100,63,32,71,111,32,116,111,32,67,111,110,110,101,99,116,44,32,112,114,101,115,115,32,67,111,112,121,32,108,111,103,105,110,32,108,105,110,107,32)..string.char(97,110,100,32,108,111,103,32,105,110,32,111,110,99,101,32,109,111,114,101,46)), _cJ.dim)
end
end)()

end


do
local _bfM = _Tz(string.char(83,101,116,116,105,110,103,115), string.char(83,101,116,116,105,110,103,115), string.char(77,101,110,117,44,32,115,111,117,110,100,115,44,32,112,108,97,99,101,109,101,110,116,32,105,110,32,116,104,101,32,119,111,114,108,100,32,97,110,100,32,97,110,105,109,97,116,105,111,110,46))
_TJ(_bfM, string.char(77,101,110,117))
_Uw(_bfM, string.char(65,117,116,111,45,108,111,97,100,32,105,110,32,101,118,101,114,121,32,103,97,109,101), string.char(97,117,116,111,76,111,97,100), (string.char(83,116,97,114,116,115,32,76,121,114,105,99,115,51,68,32,98,121,32,105,116,115,101,108,102,32,119,104,101,110,32,121,111,117,32,106,111,105,110,32,97,110,121,32,103,97,109,101,32,40,102,114,111,109,32,116,104,101,32,99,111,112,121,32)..string.char(105,110,32,121,111,117,114,32,101,120,101,99,117,116,111,114,39,115,32,97,117,116,111,101,120,101,99,32,102,111,108,100,101,114,41,46,32,79,102,102,58,32,111,110,108,121,32,119,104,101,110,32,121,111,117,32,114,117,110,32,105,116,46)))

_Uw(_bfM, string.char(70,101,119,101,114,32,101,102,102,101,99,116,115,32,119,104,101,110,32,116,104,101,32,103,97,109,101,32,108,97,103,115), string.char(97,117,116,111,81,117,97,108,105,116,121), (string.char(87,104,101,110,32,116,104,101,32,102,114,97,109,101,32,114,97,116,101,32,100,114,111,112,115,44,32,112,97,114,116,105,99,108,101,115,44,32,51,68,32,108,97,121,101,114,115,32,97,110,100,32,101,99,104,111,101,115,32,97,114,101,32,99)..string.char(117,116,32,98,97,99,107,32,117,110,116,105,108,32,105,116,32,114,101,99,111,118,101,114,115,46,32,89,111,117,114,32,115,101,116,116,105,110,103,115,32,100,111,110,39,116,32,99,104,97,110,103,101,46)))
_Yp(_bfM, {
	{ string.char(83,104,111,119,32,116,104,101,32,116,111,117,114,32,97,103,97,105,110), function()
		if _ea.startTour then
			_ea.startTour()
		end
	end, width = 170 },
})
_Uw(_bfM, string.char(77,101,110,117,32,115,111,117,110,100,115), string.char(117,105,83,111,117,110,100,115), (string.char(83,111,102,116,32,99,108,105,99,107,115,32,119,104,101,110,32,121,111,117,32,104,111,118,101,114,44,32,99,108,105,99,107,44,32,115,119,105,116,99,104,32,97,110,100,32,111,112,101,110,32,111,114,32,99,108,111,115,101,32,116,104,101,32)..string.char(109,101,110,117,46)))
_UI(_bfM, string.char(83,111,117,110,100,32,118,111,108,117,109,101), string.char(117,105,86,111,108,117,109,101), 0, 1, 0.05, _Yw)
_UI(_bfM, string.char(77,101,110,117,32,115,105,122,101), string.char(117,105,83,99,97,108,101,77,117,108), 0.7, 1.3, 0.05, _Yw)
_Uh(string.char(117,105,83,99,97,108,101,77,117,108), function()
	_Rr.Scale = _Rs()
end)
_Uw(_bfM, string.char(66,108,117,114,32,98,101,104,105,110,100,32,109,101,110,117), string.char(109,101,110,117,66,108,117,114), string.char(83,111,102,116,108,121,32,98,108,117,114,115,32,116,104,101,32,119,111,114,108,100,32,119,104,105,108,101,32,116,104,105,115,32,109,101,110,117,32,105,115,32,111,112,101,110,46))
_Yp(_bfM, {
	{ string.char(67,101,110,116,101,114,32,116,104,101,32,109,101,110,117), function()
		_dO.uiX, _dO.uiY = 0, 0
		_ea.restoreWindow()
		_eb.schedule()
	end, width = 150 },
})
_TJ(_bfM, string.char(79,110,108,105,110,101,32,112,114,101,115,101,110,99,101))
_Uw(_bfM, string.char(65,112,112,101,97,114,32,111,110,108,105,110,101,32,116,111,32,116,104,101,32,111,119,110,101,114), string.char(115,104,97,114,101,79,110,108,105,110,101), (string.char(76,101,116,115,32,116,104,101,32,115,99,114,105,112,116,39,115,32,111,119,110,101,114,32,115,101,101,32,121,111,117,114,32,82,111,98,108,111,120,32,110,97,109,101,32,97,110,100,32,119,104,105,99,104,32,103,97,109,101,32,97,110,100,32)..string.char(115,101,114,118,101,114,32,121,111,117,39,114,101,32,105,110,44,32,97,110,100,32,106,111,105,110,32,121,111,117,46,32,73,116,39,115,32,115,101,110,116,32,116,111,32,97,32,112,114,105,118,97,116,101,32,114,101,108,97,121,32,111,110,108)..string.char(121,32,112,101,111,112,108,101,32,119,104,111,32,104,97,118,101,32,116,104,105,115,32,115,99,114,105,112,116,32,115,104,97,114,101,46,32,79,102,102,58,32,121,111,117,39,114,101,32,104,105,100,100,101,110,46)))
_TJ(_bfM, string.char(65,98,111,117,116))
do
	local _bfN = _TE(_bfM, 64)
	local _bfO = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = _dJ, Parent = _bfN })
	_Oi(_bfO, 11)
	_NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 45, Color = ColorSequence.new(_cJ.accentHi, _bF(90, 60, 200)), Parent = _bfO })
	_Qz.put(_Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bfO }), string.char(109,117,115,105,99), 20, _dJ)
	_Qi({ Text = string.char(76,121,114,105,99,115,51,68,32,118,51), FontFace = _cO, TextSize = 15, Size = UDim2.new(1, -80, 0, 18), Position = UDim2.fromOffset(64, 13), Parent = _bfN })
	_Qi({ Text = string.char(77,97,100,101,32,98,121,32,75,97,100,101,110,74,80,78), TextSize = 12, TextColor3 = _cJ.accentHi, Size = UDim2.new(1, -80, 0, 16), Position = UDim2.fromOffset(64, 33), Parent = _bfN })
end
_TJ(_bfM, string.char(80,108,97,99,101,109,101,110,116))
_Uw(_bfM, string.char(75,101,101,112,32,108,121,114,105,99,115,32,111,117,116,32,111,102,32,119,97,108,108,115), string.char(97,118,111,105,100,87,97,108,108,115), (string.char(87,104,101,110,32,97,32,119,97,108,108,32,111,114,32,111,98,106,101,99,116,32,105,115,32,98,101,116,119,101,101,110,32,121,111,117,32,97,110,100,32,116,104,101,32,119,111,114,100,115,44,32,116,104,101,121,32,115,108,105,100,101,32,105)..string.char(110,32,102,114,111,110,116,32,111,102,32,105,116,32,40,97,110,100,32,115,104,114,105,110,107,32,116,111,32,109,97,116,99,104,41,32,115,111,32,121,111,117,32,99,97,110,32,97,108,119,97,121,115,32,114,101,97,100,32,116,104,101,109,46)))
_Uw(_bfM, string.char(75,101,101,112,32,108,121,114,105,99,115,32,97,98,111,118,101,32,116,104,101,32,103,114,111,117,110,100), string.char(97,98,111,118,101,71,114,111,117,110,100), (string.char(87,111,114,100,115,32,110,101,118,101,114,32,103,111,32,108,111,119,101,114,32,116,104,97,110,32,116,104,101,32,98,111,116,116,111,109,32,111,102,32,121,111,117,114,32,102,101,101,116,44,32,115,111,32,116,104,101,121,32,100,111,110,39,116)..string.char(32,115,105,110,107,32,105,110,116,111,32,116,104,101,32,102,108,111,111,114,32,121,111,117,32,115,116,97,110,100,32,111,110,46)))
_Yp(_bfM, {
	{ string.char(80,105,110,32,108,121,114,105,99,115,32,104,101,114,101), function()
		_dX.pinHere()
		_ex(string.char(100,105,115,112,108,97,121), string.char(70,105,120,101,100,32,87,111,114,108,100))
	end, width = 140 },
})
_UI(_bfM, string.char(68,105,115,116,97,110,99,101), string.char(100,105,115,116,97,110,99,101), 5, 500, 1, _Yy)
_UI(_bfM, string.char(72,101,105,103,104,116), string.char(104,101,105,103,104,116), -15, 80, 0.5, _Yy)
_UI(_bfM, string.char(83,107,121,32,97,108,116,105,116,117,100,101), string.char(115,107,121,65,108,116,105,116,117,100,101), 10, 800, 5, _Yy)
_UI(_bfM, string.char(83,117,114,114,111,117,110,100,32,99,111,112,105,101,115), string.char(115,117,114,114,111,117,110,100,67,111,117,110,116), 2, 16, 1, function(_bfP)
	return tostring(math.floor(_bfP))
end)
_UI(_bfM, string.char(84,114,97,105,108,32,108,101,110,103,116,104,32,40,108,105,110,101,115,41), string.char(116,114,97,105,108,76,101,110,103,116,104), 1, 16, 1, function(_bfQ)
	return tostring(math.floor(_bfQ))
end)
_UI(_bfM, string.char(80,114,101,118,105,111,117,115,32,108,105,110,101,32,108,105,110,103,101,114,115), string.char(108,105,110,103,101,114), 0.3, 30, 0.1, function(_bfR)
	return string.format(string.char(37,46,49,102,115), _bfR)
end)
_UI(_bfM, string.char(68,105,115,97,112,112,101,97,114,32,115,112,101,101,100), string.char(102,97,100,101,83,112,101,101,100), 0.25, 4, 0.05, function(_bfS)
	return string.format(string.char(120,37,46,50,102), _bfS)
end)
_UI(_bfM, string.char(77,97,120,32,118,105,115,105,98,105,108,105,116,121,32,100,105,115,116,97,110,99,101), string.char(109,97,120,68,105,115,116,97,110,99,101), 50, 5000, 10, _Yy)
_TJ(_bfM, string.char(65,110,105,109,97,116,105,111,110))
_UI(_bfM, string.char(65,110,105,109,97,116,105,111,110,32,115,112,101,101,100), string.char(97,110,105,109,83,112,101,101,100), 0.1, 5, 0.05, function(_bfT)
	return string.format(string.char(195,151,37,46,50,102), _bfT)
end)
_UI(_bfM, string.char(80,111,112,45,105,110,32,115,105,122,101), string.char(112,111,112,83,99,97,108,101), 0, 5, 0.05, _Yw)
_Yp(_bfM, {
	{ string.char(82,101,115,101,116,32,97,108,108,32,115,101,116,116,105,110,103,115), function()
		for _bfU, _bfV in _dH do
			
			
			if _bfU ~= string.char(118,111,108,117,109,101) and _bfU ~= string.char(108,97,115,116,83,111,110,103) and _bfU ~= string.char(115,112,111,116,105,102,121,77,111,100,101) and _bfU ~= string.char(115,111,110,103,79,102,102,115,101,116,115) and _bfU ~= string.char(115,111,110,103,82,97,116,101,115)
				and _bfU ~= string.char(115,101,116,117,112,115) and _bfU ~= string.char(112,108,97,121,67,111,117,110,116,115) and _bfU ~= string.char(107,101,121,115) and _bfU ~= string.char(118,105,98,101,83,101,116,117,112,115) and _bfU ~= string.char(116,111,117,114,68,111,110,101) then
				_ex(_bfU, if type(_bfV) == string.char(116,97,98,108,101) then table.clone(_bfV) else _bfV)
			end
		end
		
		_ea.restoreWindow()
		_Rr.Scale = _Rs()
		if _ea.applyTheme then
			_ea.applyTheme()
		end
		_eb.schedule()
		_ea.toast(string.char(65,108,108,32,115,101,116,116,105,110,103,115,32,114,101,115,101,116,44,32,109,101,110,117,32,105,110,99,108,117,100,101,100))
	end, width = 150 },
})
end


do
local _bfW = _Tz(string.char(69,102,102,101,99,116,115), string.char(69,102,102,101,99,116,115), string.char(65,108,98,117,109,32,97,114,116,32,105,110,32,116,104,101,32,115,107,121,44,32,109,117,115,105,99,45,114,101,97,99,116,105,118,101,32,108,121,114,105,99,115,32,97,110,100,32,112,97,114,116,121,32,101,102,102,101,99,116,115,46))
_TJ(_bfW, string.char(79,110,101,45,99,108,105,99,107,32,112,114,101,115,101,116,115))
do
	local _bfX = {
		{ string.char(79,102,102), { musicReactive = false, chorusBoost = false, songIntro = false, chorusFireworks = false, wordBurst = false, cameraShake = false, visualizer = false, groundGlow = false, aura = false, shockwave = false, skyBeams = false, songConfetti = false } },
		{ string.char(83,117,98,116,108,101), { musicReactive = true, chorusBoost = true, songIntro = true, chorusFireworks = false, wordBurst = false, cameraShake = false, visualizer = false, groundGlow = true, aura = false, shockwave = false, skyBeams = false, songConfetti = false, fxIntensity = 0.7 } },
		{ string.char(67,111,110,99,101,114,116), { musicReactive = true, chorusBoost = true, songIntro = true, chorusFireworks = true, wordBurst = true, cameraShake = false, visualizer = true, vizStyle = string.char(83,112,101,99,116,114,117,109), groundGlow = true, aura = false, shockwave = true, skyBeams = true, songConfetti = true, fxIntensity = 1 } },
		{ string.char(80,97,114,116,121), { musicReactive = true, chorusBoost = true, songIntro = true, chorusFireworks = true, wordBurst = true, cameraShake = true, visualizer = true, vizStyle = string.char(80,117,108,115,101), groundGlow = true, aura = true, shockwave = true, skyBeams = true, songConfetti = true, fxIntensity = 1.4 } },
	}
	local _bfY = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bfW })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bfY })
	for _bfZ, _bga in _bfX do
		local _bgd = _Qo({ Text = _bga[1], TextSize = 13, FontFace = _cO, Size = UDim2.new(0.25, -5, 1, 0), LayoutOrder = _bfZ, Radius = 10, BackgroundColor3 = _bfZ == 4 and _cJ.accent or _cJ.panel2, Parent = _bfY }, function()
			for _bgb, _bgc in _bga[2] do
				_ex(_bgb, _bgc)
			end
			_ea.toast(string.char(69,102,102,101,99,116,115,58,32) .. _bga[1])
		end)
		if _bfZ == 4 then
			_Qk(_bgd, _cJ.accent, _cJ.accentHi)
		end
	end
	_UI(_bfW, string.char(69,102,102,101,99,116,32,115,116,114,101,110,103,116,104), string.char(102,120,73,110,116,101,110,115,105,116,121), 0.3, 5, 0.05, _Yw)
end
_TJ(_bfW, string.char(65,108,98,117,109,32,97,114,116))
_Uw(_bfW, string.char(65,108,98,117,109,32,97,114,116,32,105,110,32,116,104,101,32,115,107,121), string.char(115,107,121,65,114,116), (string.char(73,110,32,83,107,121,32,97,110,100,32,83,107,121,98,111,120,44,32,116,104,101,32,99,111,118,101,114,32,104,97,110,103,115,32,104,117,103,101,32,98,101,104,105,110,100,32,116,104,101,32,108,121,114,105,99,115,32,97,110,100,32,116,105)..string.char(110,116,115,32,116,104,101,32,115,107,121,46)))
_Uw(_bfW, string.char(65,108,98,117,109,32,97,114,116,32,98,97,99,107,100,114,111,112), string.char(97,114,116,66,97,99,107,100,114,111,112), (string.char(83,104,111,119,115,32,116,104,101,32,99,111,118,101,114,32,98,101,104,105,110,100,32,116,104,101,32,108,121,114,105,99,115,32,105,110,32,116,104,101,32,111,116,104,101,114,32,100,105,115,112,108,97,121,115,32,116,111,111,32,40,70,108,111)..string.char(97,116,105,110,103,44,32,84,114,97,105,108,32,97,110,100,32,115,111,32,111,110,41,44,32,115,111,102,116,101,114,32,97,110,100,32,115,101,101,45,116,104,114,111,117,103,104,46)))
_Uw(_bfW, string.char(76,121,114,105,99,115,32,116,97,107,101,32,116,104,101,32,99,111,118,101,114,39,115,32,99,111,108,111,117,114,115), string.char(99,111,118,101,114,67,111,108,111,114,115), string.char(69,97,99,104,32,115,111,110,103,39,115,32,108,121,114,105,99,115,32,97,114,101,32,99,111,108,111,117,114,101,100,32,102,114,111,109,32,105,116,115,32,97,108,98,117,109,32,99,111,118,101,114,46))
_Yp(_bfW, {
	{ string.char(83,119,105,116,99,104,32,116,111,32,83,107,121,98,111,120), function()
		_ex(string.char(100,105,115,112,108,97,121), string.char(83,107,121,98,111,120))
	end, width = 150, color = _cJ.accent },
	{ string.char(83,119,105,116,99,104,32,116,111,32,83,107,121), function()
		_ex(string.char(100,105,115,112,108,97,121), string.char(83,107,121))
	end, width = 130 },
})
_TJ(_bfW, string.char(87,105,116,104,32,116,104,101,32,109,117,115,105,99))
_Uw(_bfW, string.char(77,111,118,101,32,119,105,116,104,32,116,104,101,32,109,117,115,105,99), string.char(109,117,115,105,99,82,101,97,99,116,105,118,101), (string.char(87,111,114,100,115,32,98,111,117,110,99,101,32,97,110,100,32,103,108,111,119,32,111,110,32,116,104,101,32,98,101,97,116,44,32,97,110,100,32,115,104,97,107,101,32,111,110,32,100,114,111,112,115,46,32,87,105,116,104,32,83,112,111,116)..string.char(105,102,121,32,116,104,101,32,98,101,97,116,32,102,111,108,108,111,119,115,32,116,104,101,32,115,117,110,103,32,119,111,114,100,115,46)))
_UI(_bfW, string.char(66,101,97,116,32,115,116,114,101,110,103,116,104), string.char(98,101,97,116,83,116,114,101,110,103,116,104), 0, 3, 0.05, function(_bge) return string.format(string.char(120,37,46,50,102), _bge) end)
_Uw(_bfW, string.char(66,105,103,103,101,114,32,99,104,111,114,117,115), string.char(99,104,111,114,117,115,66,111,111,115,116), string.char(76,105,110,101,115,32,116,104,97,116,32,99,111,109,101,32,98,97,99,107,32,40,116,104,101,32,99,104,111,114,117,115,41,32,97,114,101,32,98,105,103,103,101,114,32,97,110,100,32,103,108,111,119,32,98,114,105,103,104,116,101,114,46))
_Uw(_bfW, string.char(67,104,111,114,117,115,32,115,112,111,116,108,105,103,104,116,115), string.char(115,107,121,66,101,97,109,115), string.char(83,112,111,116,108,105,103,104,116,115,32,115,119,101,101,112,32,97,99,114,111,115,115,32,116,104,101,32,115,107,121,32,119,104,105,108,101,32,116,104,101,32,99,104,111,114,117,115,32,105,115,32,111,110,46))
_Uw(_bfW, string.char(67,104,111,114,117,115,32,102,105,114,101,119,111,114,107,115), string.char(99,104,111,114,117,115,70,105,114,101,119,111,114,107,115), string.char(70,105,114,101,119,111,114,107,115,32,105,110,32,116,104,101,32,115,107,121,32,116,104,101,32,102,105,114,115,116,32,116,105,109,101,32,116,104,101,32,99,104,111,114,117,115,32,104,105,116,115,46))
_Uw(_bfW, string.char(83,111,110,103,32,105,110,116,114,111), string.char(115,111,110,103,73,110,116,114,111), string.char(84,104,101,32,116,105,116,108,101,32,97,110,100,32,97,114,116,105,115,116,32,115,119,101,101,112,32,97,99,114,111,115,115,32,116,104,101,32,115,107,121,32,119,104,101,110,32,116,104,101,32,115,111,110,103,32,99,104,97,110,103,101,115,46))
_Uw(_bfW, string.char(67,111,110,102,101,116,116,105,32,111,110,32,97,32,110,101,119,32,115,111,110,103), string.char(115,111,110,103,67,111,110,102,101,116,116,105), string.char(65,32,98,117,114,115,116,32,111,102,32,99,111,110,102,101,116,116,105,32,105,110,32,102,114,111,110,116,32,111,102,32,121,111,117,32,119,104,101,110,32,116,104,101,32,115,111,110,103,32,99,104,97,110,103,101,115,46))
_Uw(_bfW, string.char(87,111,114,100,32,115,112,97,114,107,115), string.char(119,111,114,100,66,117,114,115,116), string.char(87,104,101,110,32,97,32,108,105,110,101,32,101,110,100,115,44,32,105,116,115,32,119,111,114,100,115,32,98,117,114,115,116,32,105,110,116,111,32,115,112,97,114,107,115,46))
_Uw(_bfW, string.char(68,114,111,112,32,115,104,111,99,107,119,97,118,101), string.char(115,104,111,99,107,119,97,118,101), string.char(65,32,114,105,110,103,32,111,102,32,108,105,103,104,116,32,114,117,115,104,101,115,32,111,117,116,32,97,99,114,111,115,115,32,116,104,101,32,103,114,111,117,110,100,32,111,110,32,100,114,111,112,115,46))
_Uw(_bfW, string.char(67,97,109,101,114,97,32,98,117,109,112,32,111,110,32,100,114,111,112,115), string.char(99,97,109,101,114,97,83,104,97,107,101), string.char(65,32,115,109,97,108,108,32,115,104,97,107,101,32,111,102,32,121,111,117,114,32,111,119,110,32,99,97,109,101,114,97,32,111,110,32,100,114,111,112,115,46))
_TJ(_bfW, string.char(65,114,111,117,110,100,32,121,111,117))
_Uw(_bfW, string.char(86,105,115,117,97,108,105,122,101,114), string.char(118,105,115,117,97,108,105,122,101,114), string.char(66,97,114,115,44,32,108,105,103,104,116,115,32,111,114,32,114,105,110,103,115,32,116,104,97,116,32,109,111,118,101,32,119,105,116,104,32,116,104,101,32,109,117,115,105,99,46))
_VI(_bfW, string.char(86,105,115,117,97,108,105,122,101,114,32,115,116,121,108,101), string.char(118,105,122,83,116,121,108,101), { string.char(82,105,110,103), string.char(83,112,101,99,116,114,117,109), string.char(79,114,98,105,116), string.char(80,117,108,115,101) }, {
	Ring = string.char(66,97,114,115,32,105,110,32,97,32,99,105,114,99,108,101,32,111,110,32,116,104,101,32,103,114,111,117,110,100,32,97,114,111,117,110,100,32,121,111,117,46),
	Spectrum = string.char(65,32,114,111,119,32,111,102,32,98,97,114,115,32,105,110,32,116,104,101,32,115,107,121,32,117,110,100,101,114,32,116,104,101,32,108,121,114,105,99,115,46),
	Orbit = string.char(71,108,111,119,105,110,103,32,108,105,103,104,116,115,32,99,105,114,99,108,105,110,103,32,121,111,117,46),
	Pulse = string.char(82,105,110,103,115,32,111,102,32,108,105,103,104,116,32,112,117,108,115,101,32,111,117,116,32,102,114,111,109,32,121,111,117,32,111,110,32,101,118,101,114,121,32,98,101,97,116,46),
})
_Uw(_bfW, string.char(71,114,111,117,110,100,32,103,108,111,119), string.char(103,114,111,117,110,100,71,108,111,119), string.char(65,32,103,108,111,119,32,105,110,32,116,104,101,32,108,121,114,105,99,32,99,111,108,111,117,114,32,111,110,32,116,104,101,32,103,114,111,117,110,100,32,98,101,110,101,97,116,104,32,121,111,117,46))
_Uw(_bfW, string.char(65,117,114,97), string.char(97,117,114,97), string.char(83,112,97,114,107,108,101,115,32,114,105,115,101,32,97,114,111,117,110,100,32,121,111,117,114,32,99,104,97,114,97,99,116,101,114,32,105,110,32,116,104,101,32,115,111,110,103,39,115,32,99,111,108,111,117,114,115,46))
_TJ(_bfW, string.char(76,121,114,105,99,115,32,116,101,120,116))
_Uw(_bfW, string.char(83,109,97,108,108,101,114,32,97,100,45,108,105,98,115), string.char(97,100,108,105,98,83,116,121,108,101), string.char(87,111,114,100,115,32,105,110,32,98,114,97,99,107,101,116,115,44,32,108,105,107,101,32,40,121,101,97,104,41,44,32,97,114,101,32,115,109,97,108,108,101,114,32,97,110,100,32,102,97,105,110,116,101,114,46))
_Uw(_bfW, string.char(68,117,101,116,32,99,111,108,111,117,114,115), string.char(100,117,101,116,67,111,108,111,114,115), (string.char(87,104,101,110,32,116,104,101,32,108,121,114,105,99,115,32,110,97,109,101,32,119,104,111,32,115,105,110,103,115,32,40,34,78,97,109,101,58,32,226,128,166,34,41,44,32,101,97,99,104,32,115,105,110,103,101,114,32,103,101,116,115,32,97)..string.char(32,99,111,108,111,117,114,46)))
_Uw(_bfW, string.char(76,97,116,105,110,32,108,101,116,116,101,114,115), string.char(114,111,109,97,110,105,122,101), (string.char(82,117,115,115,105,97,110,44,32,85,107,114,97,105,110,105,97,110,44,32,75,111,114,101,97,110,32,97,110,100,32,74,97,112,97,110,101,115,101,32,107,97,110,97,32,108,121,114,105,99,115,32,97,114,101,32,115,104,111,119,110,32,105,110)..string.char(32,76,97,116,105,110,32,108,101,116,116,101,114,115,46)))
_Uw(_bfW, string.char(67,108,101,97,110,32,109,111,100,101), string.char(99,108,101,97,110,77,111,100,101), string.char(83,119,101,97,114,32,119,111,114,100,115,32,97,114,101,32,115,104,111,119,110,32,97,115,32,102,42,42,42,32,40,115,116,105,108,108,32,114,101,100,41,46,32,79,102,102,58,32,115,104,111,119,110,32,105,110,32,102,117,108,108,46))_TQ(_bfW, (string.char(69,118,101,114,121,116,104,105,110,103,32,104,101,114,101,32,104,97,112,112,101,110,115,32,111,110,108,121,32,111,110,32,121,111,117,114,32,115,99,114,101,101,110,46,32,79,116,104,101,114,32,112,108,97,121,101,114,115,32,100,111,110,39,116)..string.char(32,115,101,101,32,105,116,46)))
end


do
local _bgf = _Tz(string.char(76,105,98,114,97,114,121), string.char(76,105,98,114,97,114,121), string.char(65,108,108,32,108,121,114,105,99,115,44,32,115,97,118,101,100,32,115,101,116,117,112,115,44,32,104,111,116,107,101,121,115,44,32,115,108,101,101,112,32,116,105,109,101,114,32,97,110,100,32,121,111,117,114,32,115,116,97,116,115,46))


do
_TJ(_bgf, string.char(65,108,108,32,108,121,114,105,99,115,32,40,99,108,105,99,107,32,97,32,108,105,110,101,32,116,111,32,106,117,109,112,32,116,111,32,105,116,41))
local _bgg = _TE(_bgf, 250)
local _bgh = _NY(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), {
	Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 3, ScrollBarImageColor3 = _cJ.panel3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y, Parent = _bgg,
})
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bgh })
local _bgi, _bgj, _bgk = {}, nil, nil
local function _bgl(_bgm)
	local _bgn = {}
	for _bgo, _bgp in _bgm.words do
		table.insert(_bgn, _cc.show(_bgp.text, _bJ.isBad(_bgp.text)))
	end
	return table.concat(_bgn, string.char(32))
end
local function _bgq()
	for _bgr, _bgs in _bgi do
		_bgs.b:Destroy()
	end
	table.clear(_bgi)
	_bgk = nil
	local _bgt = _dT.song()
	local _bgu = _bgt and _bgt.parsed and _bgt.parsed.lines or {}
	_bgj = _bgt and _bgt.parsed
	if #_bgu == 0 then
		local _bgv = _Qi({ Text = string.char(32,32,78,111,32,108,121,114,105,99,115,32,102,111,114,32,116,104,105,115,32,115,111,110,103,32,121,101,116,46), TextColor3 = _cJ.dim, TextSize = 12, Size = UDim2.new(1, -6, 0, 24), Parent = _bgh })
		_bgi[1] = { b = _bgv }
		return
	end
	for _bgw, _bgx in _bgu do
		local _bgy = _Qo({ Text = "", Size = UDim2.new(1, -6, 0, 22), BackgroundColor3 = _cJ.panel, LayoutOrder = _bgw, Radius = 5, Parent = _bgh }, function()
			_dT.seek(math.max(0, _bgx.s - 0.1))
		end)
		_Qi({ Text = _bm(_bgx.s), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.fromOffset(40, 22), Position = UDim2.fromOffset(6, 0), Parent = _bgy })
		local _bgz = _Qi({
			Text = _bgl(_bgx), TextSize = 12, TextColor3 = _bgx.chorus and _cJ.text or _cJ.sub, FontFace = _bgx.chorus and _cN or _cM,
			Size = UDim2.new(1, -52, 1, 0), Position = UDim2.fromOffset(46, 0), Parent = _bgy,
		})
		_bgi[_bgw] = { b = _bgy, t = _bgz, chorus = _bgx.chorus }
	end
end
local function _bgA()
	local _bgB = _dW.index
	if _bgB == _bgk then
		return
	end
	local _bgC = _bgk and _bgi[_bgk]
	if _bgC and _bgC.t then
		_bgC.t.TextColor3 = _bgC.chorus and _cJ.text or _cJ.sub
		_Qk(_bgC.b, _cJ.panel)
	end
	_bgk = _bgB
	local _bgD = _bgB and _bgi[_bgB]
	if _bgD and _bgD.t then
		_bgD.t.TextColor3 = _cJ.accentHi
		_Qk(_bgD.b, _cJ.accentDim)
		
		local _bgE = _bgD.b.AbsolutePosition.Y - _bgh.AbsolutePosition.Y + _bgh.CanvasPosition.Y
		_bgh.CanvasPosition = Vector2.new(0, math.max(0, _bgE - 90))
	end
end
table.insert(_Uk, function(_bgF)
	if _bgF == string.char(114,111,109,97,110,105,122,101) or _bgF == string.char(99,108,101,97,110,77,111,100,101) then
		_bgj = false
	end
end)
task.spawn(function()
	while _x.alive do
		if _Rq.Visible and _bgf.Visible then
			local _bgG = _dT.song()
			local _bgH = _bgG and _bgG.parsed
			if _bgH ~= _bgj then
				_bgq()
			end
			_bgA()
		end
		task.wait(0.25)
	end
end)

end

do
_TJ(_bgf, string.char(76,111,111,107,32,112,114,101,115,101,116,115,32,45,32,115,97,118,101,32,121,111,117,114,32,119,104,111,108,101,32,108,111,111,107,32,40,65,108,116,32,43,32,49,226,128,166,57,32,115,119,105,116,99,104,101,115,41))
local _bgI = {
	volume = true, lastSong = true, spotifyMode = true, songOffsets = true, songRates = true, setups = true, playCounts = true, keys = true, sleepTimer = true,
	
	friendsView = true, autoLoad = true, vibeSwitch = true, vibeSetups = true, tourDone = true, menuTheme = true, albumMenu = true,
	uiX = true, uiY = true, fxCalmV1 = true, albumMenuV2 = true, reactV2 = true, menuAccentOn = true, menuAccent = true, menuSeeThrough = true, shareOnline = true,
}
local function _bgJ()
	local _bgK = {}
	for _bgL in _dH do
		local _bgM = _dO[_bgL]
		if not _bgI[_bgL] then
			if typeof(_bgM) == string.char(67,111,108,111,114,51) then
				_bgK[_bgL] = { c = { math.floor(_bgM.R * 255 + 0.5), math.floor(_bgM.G * 255 + 0.5), math.floor(_bgM.B * 255 + 0.5) } }
			elseif type(_bgM) ~= string.char(116,97,98,108,101) then
				_bgK[_bgL] = _bgM
			end
		end
	end
	return _bgK
end


function _ek.applyValues(_bgN, _bgO)
	if type(_bgN) ~= string.char(116,97,98,108,101) then
		return
	end
	for _bgP, _bgQ in _bgN do
		local _bgR = type(_bgP) == string.char(115,116,114,105,110,103) and _dH[_bgP]
		if _bgR ~= nil and not _bgI[_bgP] then
			if typeof(_bgR) == string.char(67,111,108,111,114,51) then
				if type(_bgQ) == string.char(116,97,98,108,101) and type(_bgQ.c) == string.char(116,97,98,108,101) then
					_ex(_bgP, Color3.fromRGB(math.clamp(tonumber(_bgQ.c[1]) or 255, 0, 255), math.clamp(tonumber(_bgQ.c[2]) or 255, 0, 255), math.clamp(tonumber(_bgQ.c[3]) or 255, 0, 255)))
				end
			elseif type(_bgR) == string.char(110,117,109,98,101,114) and type(_bgQ) == string.char(110,117,109,98,101,114) then
				if _bgQ == _bgQ and math.abs(_bgQ) < 1e6 then
					_ex(_bgP, _bgQ)
				end
			elseif type(_bgR) == string.char(115,116,114,105,110,103) and type(_bgQ) == string.char(115,116,114,105,110,103) then
				_ex(_bgP, _bgQ:sub(1, 80))
			elseif type(_bgQ) == type(_bgR) and type(_bgR) ~= string.char(116,97,98,108,101) then
				_ex(_bgP, _bgQ)
			end
		end
	end
	if _bgO then
		for _bgS, _bgT in _dH do
			if _bgN[_bgS] == nil and not _bgI[_bgS] and type(_bgT) ~= string.char(116,97,98,108,101) and _dO[_bgS] ~= _bgT then
				_ex(_bgS, _bgT)
			end
		end
	end
end
function _ek.applySetup(_bgU)
	local _bgV = _dO.setups[_bgU]
	if type(_bgV) ~= string.char(116,97,98,108,101) or type(_bgV.values) ~= string.char(116,97,98,108,101) then
		return
	end
	_ek.applyValues(_bgV.values)
	_ea.toast(string.char(83,101,116,117,112,58,32) .. tostring(_bgV.name))
end
local _bgW = _TE(_bgf, 44)
local _bgX = _TU(_bgW, string.char(78,97,109,101,32,102,111,114,32,116,104,105,115,32,115,101,116,117,112,32,40,101,46,103,46,32,80,97,114,116,121,44,32,67,104,105,108,108,41), UDim2.new(1, -138, 0, 28), UDim2.fromOffset(8, 8))
local _bgY = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bgf })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bgY })
local function _bgZ()
	for _bha, _bhb in _bgY:GetChildren() do
		if _bhb:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
			_bhb:Destroy()
		end
	end
	if #_dO.setups == 0 then
		_TQ(_bgY, (string.char(78,111,32,115,101,116,117,112,115,32,121,101,116,46,32,83,101,116,32,116,104,101,32,108,121,114,105,99,115,32,117,112,32,116,104,101,32,119,97,121,32,121,111,117,32,108,105,107,101,32,40,100,105,115,112,108,97,121,44,32,108,111,111,107)..string.char(44,32,115,107,121,44,32,101,102,102,101,99,116,115,41,44,32,110,97,109,101,32,105,116,32,97,110,100,32,112,114,101,115,115,32,83,97,118,101,46)))
		return
	end
	for _bhc, _bhd in _dO.setups do
		local _bhe = _TE(_bgY, 36)
		_bhe.LayoutOrder = _bhc
		_Qi({ Text = (_bhc <= 9 and (string.char(65,108,116,43) .. _bhc .. string.char(32,32,32)) or "") .. tostring(_bhd.name), FontFace = _cN, Size = UDim2.new(1, -170, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _bhe })
		local _bhf = _Qo({ Text = string.char(85,115,101), TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(64, 26), Position = UDim2.new(1, -150, 0.5, -13), Parent = _bhe }, function()
			_ek.applySetup(_bhc)
		end)
		_Qk(_bhf, _cJ.accent, _cJ.accentHi)
		_Qo({ Text = string.char(85,112,100,97,116,101), TextSize = 12, Size = UDim2.fromOffset(46, 26), Position = UDim2.new(1, -82, 0.5, -13), Parent = _bhe }, function()
			_bhd.values = _bgJ()
			_eb.schedule()
			_ea.toast(string.char(83,97,118,101,100,32,111,118,101,114,32) .. tostring(_bhd.name))
		end)
		_Qz.cross(_Qo({ Text = "", Size = UDim2.fromOffset(26, 26), Position = UDim2.new(1, -32, 0.5, -13), Hover = _cJ.danger, Parent = _bhe }, function()
			table.remove(_dO.setups, _bhc)
			_eb.schedule()
			_bgZ()
		end), 10)
	end
end
local _bhh = _Qo({ Text = string.char(83,97,118,101,32,115,101,116,117,112), TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(118, 28), Position = UDim2.new(1, -126, 0, 8), Parent = _bgW }, function()
	local _bhg = _bh(_bgX.Text)
	if _bhg == "" then
		_bhg = string.char(83,101,116,117,112,32) .. (#_dO.setups + 1)
	end
	table.insert(_dO.setups, { name = _bhg:sub(1, 40), values = _bgJ() })
	_bgX.Text = ""
	_eb.schedule()
	_bgZ()
	_ea.toast(string.char(83,97,118,101,100,32,115,101,116,117,112,58,32) .. _bhg)
end)
_Qk(_bhh, _cJ.accent, _cJ.accentHi)
_bgZ()


_TJ(_bgf, string.char(83,101,116,117,112,32,112,101,114,32,115,111,110,103,32,118,105,98,101))
_Uw(_bgf, string.char(83,119,105,116,99,104,32,115,101,116,117,112,32,119,105,116,104,32,116,104,101,32,115,111,110,103,39,115,32,118,105,98,101), string.char(118,105,98,101,83,119,105,116,99,104), (string.char(87,104,101,110,32,97,32,115,111,110,103,32,115,116,97,114,116,115,44,32,105,116,115,32,118,105,98,101,32,40,80,111,112,44,32,82,111,99,107,44,32,82,97,112,44,32,82,38,66,32,111,114,32,66,97,108,108,97,100,44,32,97,115,32)..string.char(65,117,116,111,32,119,111,114,107,115,32,105,116,32,111,117,116,41,32,112,105,99,107,115,32,116,104,101,32,115,101,116,117,112,32,121,111,117,32,115,97,118,101,100,32,102,111,114,32,105,116,32,98,101,108,111,119,46)))
local _bhi = {}
for _bhj, _bhk in { string.char(80,111,112), string.char(82,111,99,107), string.char(82,97,112), string.char(82,38,66), string.char(66,97,108,108,97,100) } do
	local _bhl = _TE(_bgf, 38)
	local _bhm = _Qi({ Text = "", FontFace = _cN, Size = UDim2.new(1, -190, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _bhl })
	local _bhn = _Qo({ Text = string.char(83,97,118,101,32,99,117,114,114,101,110,116), TextSize = 12, Size = UDim2.fromOffset(100, 26), Position = UDim2.new(1, -176, 0.5, -13), Parent = _bhl }, function()
		_dO.vibeSetups[_bhk] = _bgJ()
		_eb.schedule()
		_bhi[_bhk]()
		_ea.toast(string.char(83,97,118,101,100,32,121,111,117,114,32) .. _bhk .. string.char(32,115,101,116,117,112))
	end)
	_Qk(_bhn, _cJ.accent, _cJ.accentHi)
	_Qo({ Text = string.char(67,108,101,97,114), TextSize = 12, Size = UDim2.fromOffset(62, 26), Position = UDim2.new(1, -70, 0.5, -13), Parent = _bhl }, function()
		_dO.vibeSetups[_bhk] = nil
		_eb.schedule()
		_bhi[_bhk]()
	end)
	_bhi[_bhk] = function()
		_bhm.Text = _bhk .. string.char(32,32,32,194,183,32,32,32) .. (_dO.vibeSetups[_bhk] and string.char(115,97,118,101,100) or string.char(110,111,116,32,115,101,116,32,40,107,101,101,112,115,32,119,104,97,116,32,121,111,117,32,104,97,118,101,41))
		_bhm.TextColor3 = _dO.vibeSetups[_bhk] and _cJ.text or _cJ.dim
	end
	_bhi[_bhk]()
end
task.spawn(function()
	local _bho, _bhp = nil, nil
	while _x.alive do
		task.wait(1)
		local _bhq = _dT.song()
		if not _dO.vibeSwitch or not _bhq or #_bhq.parsed.lines == 0 then
			_bho, _bhp = nil, nil
			continue
		end
		local _bhr = _dY.vibe(_bhq)
		
		if _bhq ~= _bho or _bhr ~= _bhp then
			_bho, _bhp = _bhq, _bhr
			local _bhs = _dO.vibeSetups[_bhr]
			if type(_bhs) == string.char(116,97,98,108,101) then
				_ek.applyValues(_bhs)
				_ea.toast(_bhr .. string.char(32,115,111,110,103,58,32,121,111,117,114,32) .. _bhr .. string.char(32,115,101,116,117,112))
			end
		end
	end
end)


_TJ(_bgf, string.char(83,104,97,114,101,32,121,111,117,114,32,115,101,116,117,112))
do
	local _bht = string.char(65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,48,49,50,51,52,53,54,55,56,57,45,95)
	local function _bhu(_bhv)
		local _bhw = {}
		for _bhx = 1, #_bhv, 3 do
			local _bhy, _bhz, _bhA = _bhv:byte(_bhx, _bhx + 2)
			local _bhB = _bhy * 65536 + (_bhz or 0) * 256 + (_bhA or 0)
			local _bhC = 2 + (_bhz and 1 or 0) + (_bhA and 1 or 0)
			for _bhD = 1, _bhC do
				local _bhE = bit32.extract(_bhB, 24 - _bhD * 6, 6)
				table.insert(_bhw, _bht:sub(_bhE + 1, _bhE + 1))
			end
		end
		return table.concat(_bhw)
	end
	local function _bhF(_bhG)
		local _bhH, _bhI, _bhJ = {}, 0, 0
		for _bhK = 1, #_bhG do
			local _bhL = _bht:find(_bhG:sub(_bhK, _bhK), 1, true)
			if not _bhL then
				return nil
			end
			_bhJ = _bhJ * 64 + (_bhL - 1)
			_bhI += 6
			if _bhI >= 8 then
				_bhI -= 8
				table.insert(_bhH, string.char(bit32.extract(_bhJ, _bhI, 8)))
				_bhJ = _bhJ % (2 ^ _bhI)
			end
		end
		return table.concat(_bhH)
	end
	
	local function _bhM()
		local _bhN = {}
		for _bhO, _bhP in _bgJ() do
			local _bhQ = _dH[_bhO]
			if typeof(_bhQ) == string.char(67,111,108,111,114,51) then
				local _bhR = _bhP.c
				if math.floor(_bhQ.R * 255 + 0.5) ~= _bhR[1] or math.floor(_bhQ.G * 255 + 0.5) ~= _bhR[2] or math.floor(_bhQ.B * 255 + 0.5) ~= _bhR[3] then
					_bhN[_bhO] = _bhP
				end
			elseif _bhP ~= _bhQ then
				_bhN[_bhO] = _bhP
			end
		end
		return string.char(76,51,68,49,46) .. _bhu(_j:JSONEncode(_bhN))
	end
	local _bhS = _TE(_bgf, 82)
	local _bhT = _TU(_bhS, string.char(80,97,115,116,101,32,97,32,102,114,105,101,110,100,39,115,32,99,111,100,101,32,104,101,114,101), UDim2.new(1, -96, 0, 30), UDim2.fromOffset(10, 8))
	_bhT.ClearTextOnFocus = false
	local _bhZ = _Qo({ Text = string.char(85,115,101,32,99,111,100,101), TextSize = 12, Size = UDim2.fromOffset(76, 30), Position = UDim2.new(1, -84, 0, 8), Parent = _bhS }, function()
		local _bhU = _bh(_bhT.Text):gsub(string.char(37,115), "")
		local _bhV = _bhU:match(string.char(94,76,51,68,49,37,46,40,91,37,119,37,45,95,93,43,41,36))
		local _bhW = _bhV and #_bhV < 20000 and _bhF(_bhV)
		local _bhX, _bhY = pcall(_j.JSONDecode, _j, _bhW or "")
		if not _bhX or type(_bhY) ~= string.char(116,97,98,108,101) then
			_ea.toast(string.char(84,104,97,116,32,105,115,110,39,116,32,97,32,76,121,114,105,99,115,51,68,32,99,111,100,101,32,40,116,104,101,121,32,115,116,97,114,116,32,119,105,116,104,32,76,51,68,49,46,41))
			return
		end
		_ek.applyValues(_bhY, true)
		_ea.toast(string.char(83,101,116,117,112,32,99,111,112,105,101,100,32,102,114,111,109,32,116,104,101,32,99,111,100,101))
	end)
	_Qk(_bhZ, _cJ.accent, _cJ.accentHi)
	local _bie = _Qo({ Text = string.char(67,111,112,121,32,109,121,32,99,111,100,101), TextSize = 12, Size = UDim2.fromOffset(120, 28), Position = UDim2.fromOffset(10, 46), Parent = _bhS }, function()
		local _bia = _bhM()
		local _bid = (function()
			local _bib, _bic = pcall(function()
				return getfenv(0).setclipboard or getfenv(0).toclipboard
			end)
			return _bib and type(_bic) == string.char(102,117,110,99,116,105,111,110) and _bic or nil
		end)()
		if _bid and pcall(_bid, _bia) then
			_ea.toast(string.char(89,111,117,114,32,99,111,100,101,32,105,115,32,99,111,112,105,101,100,46,32,80,97,115,116,101,32,105,116,32,116,111,32,97,32,102,114,105,101,110,100,46))
		else
			_bhT.Text = _bia
			_ea.toast(string.char(89,111,117,114,32,99,111,100,101,32,105,115,32,105,110,32,116,104,101,32,98,111,120,58,32,115,101,108,101,99,116,32,105,116,32,97,110,100,32,99,111,112,121,46))
		end
	end)
	_Qi({ Text = (string.char(89,111,117,114,32,100,105,115,112,108,97,121,44,32,108,111,111,107,44,32,102,111,110,116,115,44,32,99,111,108,111,117,114,115,44,32,115,107,121,32,97,110,100,32,101,102,102,101,99,116,115,46,32,83,104,97,114,105,110,103,32,115,101,116)..string.char(116,105,110,103,115,32,97,110,100,32,121,111,117,114,32,115,111,110,103,115,32,97,114,101,32,110,101,118,101,114,32,105,110,32,105,116,46)), TextSize = 10, TextColor3 = _cJ.dim, TextWrapped = true, Size = UDim2.new(1, -150, 0, 30), Position = UDim2.fromOffset(140, 45), Parent = _bhS })
	_ek.shareCode = _bhM
	_ek.b64dec = _bhF
end

end

do
_TJ(_bgf, string.char(72,111,116,107,101,121,115,32,40,99,108,105,99,107,32,111,110,101,44,32,116,104,101,110,32,112,114,101,115,115,32,97,32,107,101,121,59,32,69,115,99,32,99,108,101,97,114,115,32,105,116,41))
_ek.ACTIONS = {
	{ id = string.char(109,101,110,117), name = string.char(79,112,101,110,32,47,32,99,108,111,115,101,32,116,104,105,115,32,109,101,110,117), default = string.char(82,105,103,104,116,67,111,110,116,114,111,108) },
	{ id = string.char(112,108,97,121), name = string.char(80,108,97,121,32,47,32,112,97,117,115,101), default = string.char(66,97,99,107,83,108,97,115,104) },
	{ id = string.char(102,119,100), name = string.char(70,111,114,119,97,114,100,32,53,32,115,101,99,111,110,100,115), default = string.char(82,105,103,104,116,66,114,97,99,107,101,116) },
	{ id = string.char(98,97,99,107), name = string.char(66,97,99,107,32,53,32,115,101,99,111,110,100,115), default = string.char(76,101,102,116,66,114,97,99,107,101,116) },
	{ id = string.char(110,101,120,116), name = string.char(78,101,120,116,32,115,111,110,103), default = string.char(80,97,103,101,68,111,119,110) },
	{ id = string.char(112,114,101,118), name = string.char(80,114,101,118,105,111,117,115,32,115,111,110,103), default = string.char(80,97,103,101,85,112) },
	{ id = string.char(115,111,111,110,101,114), name = string.char(76,121,114,105,99,115,32,115,111,111,110,101,114,32,40,116,104,105,115,32,115,111,110,103,41), default = string.char(69,113,117,97,108,115) },
	{ id = string.char(108,97,116,101,114), name = string.char(76,121,114,105,99,115,32,108,97,116,101,114,32,40,116,104,105,115,32,115,111,110,103,41), default = string.char(77,105,110,117,115) },
	{ id = string.char(116,97,112), name = string.char(84,97,112,58,32,97,32,108,105,110,101,32,115,116,97,114,116,115,32,110,111,119), default = string.char(81,117,111,116,101) },
	{ id = string.char(114,101,115,121,110,99), name = string.char(82,101,115,121,110,99,32,108,121,114,105,99,115,32,110,111,119), default = string.char(78,111,110,101) },
	{ id = string.char(108,121,114,105,99,115), name = string.char(76,121,114,105,99,115,32,111,110,32,47,32,111,102,102), default = string.char(78,111,110,101) },
	{ id = string.char(100,105,115,112,108,97,121), name = string.char(78,101,120,116,32,100,105,115,112,108,97,121,32,109,111,100,101), default = string.char(78,111,110,101) },
	{ id = string.char(108,105,107,101), name = string.char(76,105,107,101,32,116,104,101,32,115,111,110,103,32,40,83,112,111,116,105,102,121,41), default = string.char(78,111,110,101) },
	{ id = string.char(109,105,110,105), name = string.char(83,104,111,119,32,47,32,104,105,100,101,32,109,105,110,105,32,112,108,97,121,101,114), default = string.char(78,111,110,101) },
	{ id = string.char(114,101,97,99,116,49), name = string.char(82,101,97,99,116,32,226,157,164,239,184,143,32,40,70,114,105,101,110,100,115,39,32,118,105,101,119,41), default = string.char(67,111,109,109,97) },
	{ id = string.char(114,101,97,99,116,50), name = string.char(82,101,97,99,116,32,240,159,148,165,32,40,70,114,105,101,110,100,115,39,32,118,105,101,119,41), default = string.char(80,101,114,105,111,100) },
	{ id = string.char(119,105,122,97,114,100), name = string.char(83,121,110,99,32,119,105,122,97,114,100), default = string.char(78,111,110,101) },
}
function _ek.keyFor(_bif)
	local _big = _dO.keys[_bif]
	if _big == nil then
		for _bih, _bii in _ek.ACTIONS do
			if _bii.id == _bif then
				return _bii.default
			end
		end
	end
	return _big
end
_ek.capturing = nil
local _bij = {}
local function _bik(_bil)
	local _bim = _ek.keyFor(_bil)
	return (_bim == nil or _bim == string.char(78,111,110,101)) and string.char(226,128,148) or _bim
end
local function _bin()
	for _bio, _bip in _bij do
		_bip.Text = _ek.capturing == _bio and string.char(80,114,101,115,115,32,97,32,107,101,121,226,128,166) or _bik(_bio)
		_Qk(_bip, _ek.capturing == _bio and _cJ.accent or _cJ.panel2)
	end
end
_ek.refreshKeys = _bin
local _biq = _Ub(_bgf, 2, 34)
for _bir, _bis in _ek.ACTIONS do
	local _bit = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel, LayoutOrder = _bir, Parent = _biq })
	_Oi(_bit, 7)
	_Qi({ Text = _bis.name, TextSize = 11, Size = UDim2.new(1, -112, 1, 0), Position = UDim2.fromOffset(10, 0), Parent = _bit })
	_bij[_bis.id] = _Qo({ Text = "", TextSize = 11, Size = UDim2.fromOffset(96, 24), Position = UDim2.new(1, -102, 0.5, -12), Parent = _bit }, function()
		_ek.capturing = _ek.capturing ~= _bis.id and _bis.id or nil
		_bin()
	end)
end
_Yp(_bgf, {
	{ string.char(68,101,102,97,117,108,116,32,107,101,121,115), function()
		_dO.keys = {}
		_ek.capturing = nil
		_eb.schedule()
		_bin()
	end, width = 130 },
})
_bin()

end

do
_TJ(_bgf, string.char(83,108,101,101,112,32,116,105,109,101,114))
local _biu = { string.char(79,102,102), string.char(49,53,32,109,105,110), string.char(51,48,32,109,105,110), string.char(52,53,32,109,105,110), string.char(54,48,32,109,105,110), string.char(57,48,32,109,105,110), string.char(69,110,100,32,111,102,32,115,111,110,103) }
_VI(_bgf, string.char(83,116,111,112,32,116,104,101,32,109,117,115,105,99,32,97,102,116,101,114), string.char(115,108,101,101,112,84,105,109,101,114), _biu)
local _biv = _TQ(_bgf, "", _cJ.sub)
_ek.sleepAt, _ek.sleepSong = nil, nil
_Uh(string.char(115,108,101,101,112,84,105,109,101,114), function()
	local _biw = _dO.sleepTimer
	local _bix = tonumber(tostring(_biw):match(string.char(94,40,37,100,43,41)))
	_ek.sleepAt = _bix and (os.clock() + _bix * 60) or nil
	_ek.sleepSong = _biw == string.char(69,110,100,32,111,102,32,115,111,110,103) and (_dT.song() or false) or nil
	if _biw ~= string.char(79,102,102) then
		_ea.toast(string.char(83,108,101,101,112,32,116,105,109,101,114,58,32) .. _biw)
	end
end)
local function _biy()
	_ek.sleepAt, _ek.sleepSong = nil, nil
	_dT.pause()
	_ex(string.char(115,108,101,101,112,84,105,109,101,114), string.char(79,102,102))
	_ea.toast(string.char(83,108,101,101,112,32,116,105,109,101,114,58,32,109,117,115,105,99,32,115,116,111,112,112,101,100,46,32,71,111,111,100,32,110,105,103,104,116,33))
end
task.spawn(function()
	while _x.alive do
		local _biz = _dO.sleepTimer
		if _ek.sleepAt then
			local _biA = _ek.sleepAt - os.clock()
			local _biB = math.max(0, math.floor(_biA))
			_biv.Text = (string.char(83,116,111,112,115,32,105,110,32,37,100,58,37,48,50,100)):format(_biB // 60, _biB % 60)
			if _biA <= 0 then
				_biy()
			end
		elseif _ek.sleepSong ~= nil then
			local _biC = _dT.song()
			_biv.Text = string.char(83,116,111,112,115,32,119,104,101,110,32,116,104,105,115,32,115,111,110,103,32,101,110,100,115,46)
			local _biD = _dT.duration()
			if (_ek.sleepSong and _biC ~= _ek.sleepSong) or (_biD > 0 and _dT.time() >= _biD - 1.2) then
				_biy()
			end
		else
			_biv.Text = _biz == string.char(79,102,102) and string.char(80,97,117,115,101,115,32,116,104,101,32,109,117,115,105,99,32,40,121,111,117,114,32,112,108,97,121,108,105,115,116,32,111,114,32,83,112,111,116,105,102,121,41,32,119,104,101,110,32,116,104,101,32,116,105,109,101,32,105,115,32,117,112,46) or ""
		end
		task.wait(1)
	end
end)

end

do
_TJ(_bgf, string.char(89,111,117,114,32,115,116,97,116,115))
local _biE = _TQ(_bgf, "", _cJ.sub)
local _biF = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bgf })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _biF })
local function _biG()
	for _biH, _biI in _biF:GetChildren() do
		if _biI:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
			_biI:Destroy()
		end
	end
	local _biJ, _biK, _biL = {}, 0, 0
	for _biM, _biN in _dO.playCounts do
		if type(_biN) == string.char(116,97,98,108,101) then
			table.insert(_biJ, _biN)
			_biK += tonumber(_biN.n) or 0
			_biL += tonumber(_biN.secs) or 0
		end
	end
	table.sort(_biJ, function(_biO, _biP)
		if (_biO.n or 0) ~= (_biP.n or 0) then
			return (_biO.n or 0) > (_biP.n or 0)
		end
		return (_biO.secs or 0) > (_biP.secs or 0)
	end)
	_biL = math.floor(_biL)
	_biE.Text = ((string.char(37,100,32,112,108,97,121,115,32,111,102,32,37,100,32,115,111,110,103,115,44,32,37,100,32,104,32,37,48,50,100,32,109,105,110,32,111,102,32,108,105,115,116,101,110,105,110,103,46,32,65,32,112,108,97,121,32,99,111,117,110,116,115,32)..string.char(97,102,116,101,114,32,51,48,32,115,101,99,111,110,100,115,46))):format(math.floor(_biK), #_biJ, _biL // 3600, (_biL % 3600) // 60)
	for _biQ = 1, math.min(10, #_biJ) do
		local _biR = _biJ[_biQ]
		local _biS = _TE(_biF, 30)
		_biS.LayoutOrder = _biQ
		_Qi({ Text = (string.char(37,100,46)):format(_biQ), FontFace = _cO, TextColor3 = _biQ <= 3 and _cJ.accentHi or _cJ.dim, Size = UDim2.fromOffset(26, 30), Position = UDim2.fromOffset(10, 0), Parent = _biS })
		_Qi({ Text = tostring(_biR.title) .. (_biR.artist and _biR.artist ~= "" and (string.char(32,32,194,183,32,32) .. _biR.artist) or ""), TextSize = 12, Size = UDim2.new(1, -120, 1, 0), Position = UDim2.fromOffset(36, 0), Parent = _biS })
		_Qi({ Text = (string.char(37,100,32,112,108,97,121,115)):format(_biR.n or 0), TextSize = 11, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(74, 30), Position = UDim2.new(1, -84, 0, 0), Parent = _biS })
	end
end
_em(string.char(115,116,97,116,115), _biG)
_biG()
_Yp(_bgf, {
	{ string.char(82,101,115,101,116,32,115,116,97,116,115), function()
		_dO.playCounts = {}
		_eb.schedule()
		_biG()
	end, width = 120 },
})

task.spawn(function()
	local _biT, _biU, _biV = nil, 0, false
	local _biW = os.clock()
	while _x.alive do
		task.wait(1)
		local _biX = os.clock()
		local _biY = math.min(5, _biX - _biW)
		_biW = _biX
		local _biZ = _dT.song()
		local _bja = _biZ and _dW.songKey(_biZ)
		if _bja ~= _biT then
			_biT, _biU, _biV = _bja, 0, false
		end
		if _bja and _dT.playing then
			_biU += _biY
			local _bjb = _dO.playCounts[_bja]
			if type(_bjb) ~= string.char(116,97,98,108,101) then
				_bjb = { n = 0, secs = 0 }
				_dO.playCounts[_bja] = _bjb
			end
			_bjb.title, _bjb.artist = _biZ.title, _biZ.artist
			_bjb.secs = (tonumber(_bjb.secs) or 0) + _biY
			if not _biV and _biU >= 30 then
				_biV = true
				_bjb.n = (tonumber(_bjb.n) or 0) + 1
				_ep(string.char(115,116,97,116,115))
			end
			_eb.schedule()
		end
	end
end)

end
_TJ(_bgf, string.char(77,105,110,105,32,112,108,97,121,101,114))
_Uw(_bgf, string.char(77,105,110,105,32,112,108,97,121,101,114), string.char(109,105,110,105,80,108,97,121,101,114), (string.char(65,32,115,109,97,108,108,32,112,108,97,121,101,114,32,99,97,114,100,32,105,110,32,116,104,101,32,99,111,114,110,101,114,32,119,104,105,108,101,32,116,104,105,115,32,109,101,110,117,32,105,115,32,99,108,111,115,101,100,46,32,67,108,105)..string.char(99,107,32,105,116,32,116,111,32,111,112,101,110,32,116,104,101,32,109,101,110,117,44,32,111,114,32,195,151,32,116,111,32,104,105,100,101,32,105,116,46)))
_Uw(_bgf, string.char(77,101,110,117,32,98,117,116,116,111,110), string.char(115,104,111,119,80,105,108,108), (string.char(84,104,101,32,226,153,170,32,98,117,116,116,111,110,32,105,110,32,116,104,101,32,99,111,114,110,101,114,32,119,104,101,110,32,116,104,101,32,109,105,110,105,32,112,108,97,121,101,114,32,105,115,32,104,105,100,100,101,110,46,32,79,102,102)..string.char(58,32,111,112,101,110,32,116,104,101,32,109,101,110,117,32,119,105,116,104,32,121,111,117,114,32,109,101,110,117,32,104,111,116,107,101,121,32,40,82,105,103,104,116,32,67,116,114,108,41,46)))
end


do
local _bjc = _NY(string.char(70,114,97,109,101), {
	AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 16, 1, -74), Size = UDim2.fromOffset(300, 74),
	BackgroundColor3 = _cJ.bg, BackgroundTransparency = 0.06, Visible = false, Parent = _Ro,
})
_Oi(_bjc, 12)
_Ol(_bjc, _cJ.stroke, 1, 0.35)
local _bjd = _NY(string.char(73,109,97,103,101,76,97,98,101,108), { BackgroundColor3 = _cJ.panel2, Size = UDim2.fromOffset(54, 54), Position = UDim2.fromOffset(10, 10), ScaleType = Enum.ScaleType.Crop, Image = "", Parent = _bjc })
_Oi(_bjd, 8)
local _bje = _Qi({ Text = "", FontFace = _cO, TextSize = 13, Size = UDim2.new(1, -84, 0, 17), Position = UDim2.fromOffset(74, 9), Parent = _bjc })
local _bjf = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -84, 0, 14), Position = UDim2.fromOffset(74, 26), Parent = _bjc })
local _bjg = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, -194, 0, 4), Position = UDim2.fromOffset(74, 54), Parent = _bjc })
_Oi(_bjg, 2)
local _bjh = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _bjg })
_Oi(_bjh, 2)
local function _bji(_bjj, _bjk, _bjl, _bjm)
	return _Qo({ Text = _bjj, TextSize = 11, Size = UDim2.fromOffset(_bjl, _bjl), Position = UDim2.new(1, _bjk, 0, 44 - _bjl / 2 + 2), Radius = _bjl // 2, BackgroundColor3 = _cJ.panel2, Parent = _bjc }, _bjm)
end
_Qz.put(_bji(string.char(226,151,128,226,151,128), -112, 28, function()
	_dU.prev()
end), string.char(112,114,101,118), 11)
local _bjn = _bji(string.char(226,150,182), -80, 34, function()
	_dT.toggle()
end)
_Qk(_bjn, _cJ.accent, _cJ.accentHi)
_Qz.pauseBars(_bjn, 12)
_Qz.put(_bji(string.char(226,150,182,226,150,182), -42, 28, function()
	_dU.next()
end), string.char(110,101,120,116), 11)

_Qo({ Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, -130, 0, 44), Position = UDim2.fromOffset(6, 6), Parent = _bjc }, function()
	_ea.setOpen(true)
end)

local _bjo = _Qz.cross(_Qo({
	Text = "", Size = UDim2.fromOffset(20, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -4, 0, 4),
	BackgroundColor3 = _cJ.panel3, Hover = _cJ.danger, Radius = 10, Visible = false, ZIndex = 3, Parent = _bjc,
}, function()
	_ex(string.char(109,105,110,105,80,108,97,121,101,114), false)
	_ea.toast(string.char(77,105,110,105,32,112,108,97,121,101,114,32,104,105,100,100,101,110,46,32,66,114,105,110,103,32,105,116,32,98,97,99,107,32,105,110,32,76,105,98,114,97,114,121,32,62,32,77,105,110,105,32,112,108,97,121,101,114,46))
end), 8)
_bjc.MouseEnter:Connect(function()
	_bjo.Visible = true
end)
_bjc.MouseLeave:Connect(function()
	_bjo.Visible = false
end)


function _ek.cornerUpdate()
	local _bjp = _dO.miniPlayer and not _Rq.Visible and _dT.song() ~= nil
	_bjc.Visible = _bjp
	_Tt.Visible = not _Rq.Visible and not _bjp and _dO.showPill
	return _bjp
end
_Uh(string.char(109,105,110,105,80,108,97,121,101,114), _ek.cornerUpdate)
_Uh(string.char(115,104,111,119,80,105,108,108), function()
	_ek.cornerUpdate()
	if not _dO.showPill and not _Rq.Visible then
		_ea.toast(string.char(77,101,110,117,32,98,117,116,116,111,110,32,104,105,100,100,101,110,46,32,80,114,101,115,115,32) .. tostring(_ek.keyFor(string.char(109,101,110,117))) .. string.char(32,116,111,32,111,112,101,110,32,116,104,101,32,109,101,110,117,46))
	end
end)

local _bjq = nil
task.spawn(function()
	while _x.alive do
		local _bjr = _dT.song()
		local _bjs = _ek.cornerUpdate()
		if _bjs then
			_bje.Text = _bjr.title or ""
			_bjf.Text = (_bjr.artist and _bjr.artist ~= "") and _bjr.artist or (_ej.active and string.char(83,112,111,116,105,102,121) or "")
			local _bjt = (_bjr.cover and _eh.asset(_bjr.cover)) or ((tonumber(_bjr.art) or 0) > 0 and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _bjr.art)) or ""
			if _bjt ~= _bjq then
				_bjq = _bjt
				_bjd.Image = _bjt
			end
			local _bju = _dT.duration()
			_bjh.Size = UDim2.fromScale(_bju > 0 and _X(_dT.time() / _bju) or 0, 1)
			_Qz.setPlaying(_bjn, _dT.playing)
		end
		task.wait(0.2)
	end
end)
end



do






(function()
	local _bjv = { kadenjpn = true, ihaveapiel = true }
	local _bjw = _bjv[tostring(_o.Name):lower()] == true
	_ea.isOwner = _bjw
	local _bjx = string.char(104,116,116,112,115,58,47,47,110,116,102,121,46,115,104,47)
	local _bjy = _j
	local function _bjz(_bjA)
		local _bjB = 2166136261
		for _bjC = 1, #_bjA do
			_bjB = bit32.band(bit32.bxor(_bjB, _bjA:byte(_bjC)) * 16777619, 0xFFFFFFFF)
		end
		return (string.char(37,48,56,120)):format(_bjB)
	end
	local _bjD = string.char(108,121,114,105,99,115,51,100,45,110,101,116,45) .. _bjz(string.char(76,51,68,58,58,111,119,110,101,114,45,112,114,101,115,101,110,99,101,58,58,107,101,121,45,55,81,122,52,109,58,58,118,49))
	local function _bjE()
		return DateTime.now().UnixTimestampMillis
	end
	local function _bjF(_bjG)
		task.spawn(function()
			pcall(_ej.http, string.char(80,79,83,84), _bjx .. _bjD, { [string.char(67,111,110,116,101,110,116,45,84,121,112,101)] = string.char(116,101,120,116,47,112,108,97,105,110) }, _bjy:JSONEncode(_bjG))
		end)
	end
	
	local _bjH = string.char(97,32,103,97,109,101)
	task.spawn(function()
		local _bjI, _bjJ = pcall(function()
			return _m:GetProductInfo(game.PlaceId)
		end)
		if _bjI and type(_bjJ) == string.char(116,97,98,108,101) and type(_bjJ.Name) == string.char(115,116,114,105,110,103) then
			_bjH = _bjJ.Name
		end
	end)
	local function _bjK(_bjL)
		return {
			v = 1, uid = _o.UserId, n = tostring(_o.Name):sub(1, 40), dn = tostring(_o.DisplayName):sub(1, 40),
			pid = game.PlaceId, job = game.JobId, pn = _bjH:sub(1, 60), at = _bjE(), off = _bjL or nil,
		}
	end
	
	local _bjM = false
	task.spawn(function()
		task.wait(3)
		while _x.alive do
			if _dO.shareOnline then
				_bjM = false
				_bjF(_bjK(false))
				task.wait(25)
			else
				if not _bjM then
					_bjM = true
					_bjF(_bjK(true))
				end
				task.wait(3)
			end
		end
	end)
	_D:give(function()
		if _dO.shareOnline then
			_bjF(_bjK(true))
		end
	end)

	if not _bjw then
		return
	end
	_ea.ownerTab = true
	local _bjN = game:GetService(string.char(84,101,108,101,112,111,114,116,83,101,114,118,105,99,101))
	local _bjO = _Tz(string.char(65,100,109,105,110), string.char(79,119,110,101,114,32,112,97,110,101,108), (string.char(69,118,101,114,121,111,110,101,32,114,117,110,110,105,110,103,32,76,121,114,105,99,115,51,68,32,119,105,116,104,32,65,112,112,101,97,114,32,111,110,108,105,110,101,32,111,110,46,32,74,111,105,110,32,111,112,101,110,115,32,116,104,101,105)..string.char(114,32,115,101,114,118,101,114,46)))
	local _bjP = {}
	_TJ(_bjO, string.char(80,108,97,121,101,114,115,32,111,110,108,105,110,101))
	local _bjQ = _TQ(_bjO, "", _cJ.sub)
	local _bjR = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _bjO })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _bjR })
	_TQ(_bjO, (string.char(69,118,101,114,121,111,110,101,32,119,105,116,104,32,116,104,101,32,115,99,114,105,112,116,32,111,112,101,110,32,97,110,100,32,65,112,112,101,97,114,32,111,110,108,105,110,101,32,111,110,32,115,104,111,119,115,32,104,101,114,101,46,32,74)..string.char(111,105,110,32,111,112,101,110,115,32,116,104,101,105,114,32,115,101,114,118,101,114,32,116,104,114,111,117,103,104,32,82,111,98,108,111,120,39,115,32,111,119,110,32,116,101,108,101,112,111,114,116,32,40,115,111,109,101,32,103,97,109,101,115)..string.char(32,98,108,111,99,107,32,98,101,105,110,103,32,106,111,105,110,101,100,32,116,104,105,115,32,119,97,121,41,46,32,79,110,108,121,32,121,111,117,32,97,110,100,32,116,104,101,32,111,116,104,101,114,32,111,119,110,101,114,32,104,97,118,101)..string.char(32,116,104,105,115,32,116,97,98,46)), _cJ.dim)

	local function _bjS(_bjT)
		if not _bjT then
			return
		end
		if _bjT.job == "" then
			_ea.toast(_bjT.dn .. string.char(32,105,115,32,105,110,32,83,116,117,100,105,111,32,40,99,97,110,39,116,32,98,101,32,106,111,105,110,101,100,41))
			return
		end
		if _bjT.pid == game.PlaceId and _bjT.job == game.JobId then
			_ea.toast(_bjT.dn .. string.char(32,105,115,32,97,108,114,101,97,100,121,32,105,110,32,121,111,117,114,32,115,101,114,118,101,114))
			return
		end
		_ea.toast(string.char(74,111,105,110,105,110,103,32) .. _bjT.dn .. string.char(226,128,166))
		task.spawn(function()
			local _bjU, _bjV = pcall(function()
				_bjN:TeleportToPlaceInstance(_bjT.pid, _bjT.job, _o)
			end)
			if not _bjU then
				_ea.toast(string.char(67,111,117,108,100,110,39,116,32,106,111,105,110,58,32) .. tostring(_bjV):sub(1, 80))
			end
		end)
	end

	local function _bjW(_bjX)
		local _bjY, _bjZ = pcall(_bjy.JSONDecode, _bjy, _bjX)
		if not _bjY or type(_bjZ) ~= string.char(116,97,98,108,101) or _bjZ.event ~= string.char(109,101,115,115,97,103,101) or type(_bjZ.message) ~= string.char(115,116,114,105,110,103) or #_bjZ.message > 1500 then
			return
		end
		local _bka, _bkb = pcall(_bjy.JSONDecode, _bjy, _bjZ.message)
		if not _bka or type(_bkb) ~= string.char(116,97,98,108,101) or _bkb.v ~= 1 or type(_bkb.uid) ~= string.char(110,117,109,98,101,114) or _bkb.uid == _o.UserId then
			return
		end
		if _bkb.off then
			_bjP[_bkb.uid] = nil
			return
		end
		if type(_bkb.n) ~= string.char(115,116,114,105,110,103) or type(_bkb.pid) ~= string.char(110,117,109,98,101,114) or type(_bkb.job) ~= string.char(115,116,114,105,110,103) then
			return
		end
		_bjP[_bkb.uid] = {
			uid = _bkb.uid, n = _bkb.n:sub(1, 40), dn = (type(_bkb.dn) == string.char(115,116,114,105,110,103) and _bkb.dn or _bkb.n):sub(1, 40),
			pid = _bkb.pid, job = _bkb.job, pn = (type(_bkb.pn) == string.char(115,116,114,105,110,103) and _bkb.pn or string.char(97,32,103,97,109,101)):sub(1, 60), seen = os.clock(),
		}
	end

	local _bke = (function()
		local _bkc, _bkd = pcall(function()
			return getfenv(0).WebSocket
		end)
		return _bkc and type(_bkd) == string.char(116,97,98,108,101) and _bkd or nil
	end)()
	local _bkf, _bkg = nil, 0
	local function _bkh()
		if _bkf then
			pcall(function()
				_bkf:Close()
			end)
			_bkf = nil
		end
	end
	_D:give(_bkh)
	local function _bki()
		if not _bke then
			return false
		end
		local _bkj, _bkk = pcall(_bke.connect, string.char(119,115,115,58,47,47,110,116,102,121,46,115,104,47) .. _bjD .. string.char(47,119,115,63,115,105,110,99,101,61,53,109))
		if _bkj and _bkk then
			_bkf, _bkg = _bkk, os.clock()
			_bkk.OnMessage:Connect(function(_bkl)
				_bkg = os.clock()
				_bjW(_bkl)
			end)
			pcall(function()
				_bkk.OnClose:Connect(function()
					if _bkf == _bkk then
						_bkf = nil
					end
				end)
			end)
			return true
		end
		return false
	end
	local _bkm = string.char(53,109)
	local function _bkn()
		local _bko, _bkp = _ej.http(string.char(71,69,84), _bjx .. _bjD .. string.char(47,106,115,111,110,63,112,111,108,108,61,49,38,115,105,110,99,101,61) .. _bkm, {}, nil)
		if _bko == 200 and type(_bkp) == string.char(115,116,114,105,110,103) then
			for _bkq in _bkp:gmatch(string.char(91,94,10,93,43)) do
				_bjW(_bkq)
				local _bkr, _bks = pcall(_bjy.JSONDecode, _bjy, _bkq)
				if _bkr and type(_bks) == string.char(116,97,98,108,101) and type(_bks.id) == string.char(115,116,114,105,110,103) then
					_bkm = _bks.id
				end
			end
		end
	end
	task.spawn(function()
		local _bkt = 0
		while _x.alive do
			if _bke and (not _bkf or os.clock() - _bkg > 120) then
				_bkh()
				if not _bki() then
					task.wait(5)
				end
			elseif not _bke and os.clock() - _bkt > 6 then
				_bkt = os.clock()
				task.spawn(_bkn)
			end
			for _bku, _bkv in _bjP do
				if os.clock() - _bkv.seen > 70 then
					_bjP[_bku] = nil
				end
			end
			task.wait(1)
		end
	end)

	local _bkw = {}
	task.spawn(function()
		while _x.alive do
			task.wait(1)
			if not (_Rq.Visible and _bjO.Visible) then
				continue
			end
			local _bkx = 0
			for _bky in _bjP do
				_bkx += 1
			end
			_bjQ.Text = _bkx == 0 and (string.char(78,111,32,111,110,101,32,101,108,115,101,32,111,110,108,105,110,101,32,121,101,116,46,32,83,104,97,114,101,32,116,104,101,32,115,99,114,105,112,116,32,97,110,100,32,116,104,101,121,32,115,104,111,119,32,104,101,114,101,32,40,116,104,101)..string.char(121,32,110,101,101,100,32,65,112,112,101,97,114,32,111,110,108,105,110,101,32,111,110,41,46)) or (_bkx .. (_bkx == 1 and string.char(32,112,108,97,121,101,114) or string.char(32,112,108,97,121,101,114,115)) .. string.char(32,111,110,108,105,110,101,46))
			for _bkz, _bkA in _bkw do
				if not _bjP[_bkz] then
					_bkA.row:Destroy()
					_bkw[_bkz] = nil
				end
			end
			for _bkB, _bkC in _bjP do
				local _bkD = _bkw[_bkB]
				if not _bkD then
					local _bkE = _TE(_bjR, 44)
					local _bkF = _Qi({ Text = "", FontFace = _cN, TextSize = 13, Size = UDim2.new(1, -110, 0, 18), Position = UDim2.fromOffset(12, 5), Parent = _bkE })
					local _bkG = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -110, 0, 14), Position = UDim2.fromOffset(12, 23), Parent = _bkE })
					local _bkH = _Qo({ Text = string.char(74,111,105,110), TextSize = 12, BackgroundColor3 = _cJ.accent, Size = UDim2.fromOffset(84, 28), Position = UDim2.new(1, -96, 0.5, -14), Parent = _bkE }, function()
						_bjS(_bjP[_bkB])
					end)
					_Qk(_bkH, _cJ.accent, _cJ.accentHi)
					_bkD = { row = _bkE, who = _bkF, where = _bkG, jb = _bkH }
					_bkw[_bkB] = _bkD
				end
				local _bkI = _bkC.pid == game.PlaceId and _bkC.job == game.JobId
				_bkD.who.Text = _bkC.dn .. string.char(32,32,40,64) .. _bkC.n .. string.char(41)
				_bkD.where.Text = _bkI and (string.char(73,110,32,116,104,105,115,32,115,101,114,118,101,114,32,194,183,32) .. _bkC.pn) or (string.char(73,110,32) .. _bkC.pn)
				_bkD.jb.Text = _bkI and string.char(72,101,114,101) or string.char(74,111,105,110)
				_Qk(_bkD.jb, _bkI and _cJ.panel2 or _cJ.accent, _bkI and _cJ.panel3 or _cJ.accentHi)
			end
		end
	end)
end)()

local _bkJ = {
	{ name = string.char(72,111,109,101), icon = string.char(226,140,130), img = string.char(104,111,109,101), desc = string.char(81,117,105,99,107,32,115,119,105,116,99,104,101,115,32,97,110,100,32,115,108,105,100,101,114,115), pages = { string.char(79,118,101,114,118,105,101,119) } },
	{ name = string.char(67,111,110,110,101,99,116), icon = string.char(226,135,134), img = string.char(104,101,97,100,112,104,111,110,101,115), desc = string.char(76,105,110,107,32,121,111,117,114,32,83,112,111,116,105,102,121), pages = { string.char(83,112,111,116,105,102,121) } },
	{ name = string.char(77,117,115,105,99), icon = string.char(226,153,172), img = string.char(109,117,115,105,99), desc = string.char(89,111,117,114,32,115,111,110,103,115,44,32,83,112,111,116,105,102,121,32,115,101,97,114,99,104), pages = { string.char(80,108,97,121,108,105,115,116), string.char(83,112,111,116,105,102,121,77,117,115,105,99) } },
	{ name = string.char(76,121,114,105,99,115), icon = string.char(226,153,171), img = string.char(109,105,99), desc = string.char(68,105,115,112,108,97,121,44,32,116,105,109,105,110,103,44,32,101,100,105,116,111,114), pages = { string.char(76,121,114,105,99,115), string.char(69,100,105,116,111,114) } },
	{ name = string.char(76,111,111,107), icon = string.char(226,151,134), img = string.char(112,97,108,101,116,116,101), desc = string.char(83,116,121,108,101,115,44,32,115,107,105,101,115,44,32,101,102,102,101,99,116,115,44,32,72,85,68,44,32,85,73,32,116,104,101,109,101), pages = { string.char(83,116,121,108,101,115), string.char(83,107,105,101,115), string.char(69,102,102,101,99,116,115), string.char(72,85,68), string.char(85,73,84,104,101,109,101) } },
	{ name = string.char(77,111,114,101), icon = string.char(226,154,153), img = string.char(103,114,105,100), desc = string.char(84,111,111,108,115,44,32,115,116,97,116,115,44,32,115,101,116,116,105,110,103,115), pages = { string.char(76,105,98,114,97,114,121), string.char(83,101,116,116,105,110,103,115) } },
}
if _ea.ownerTab then
	
	table.insert(_bkJ, { name = string.char(79,119,110,101,114), icon = string.char(226,152,133), img = string.char(115,116,97,114), desc = string.char(83,101,101,32,97,110,100,32,106,111,105,110,32,112,108,97,121,101,114,115), pages = { string.char(65,100,109,105,110) } })
	_RA.Size = UDim2.new(1, -14, 0, #_bkJ * 68)
end
local _bkK = {
	Overview = string.char(72,111,109,101), Playlist = string.char(89,111,117,114,32,115,111,110,103,115), Spotify = string.char(67,111,110,110,101,99,116), SpotifyMusic = string.char(83,112,111,116,105,102,121,32,115,101,97,114,99,104), UITheme = string.char(85,73,32,116,104,101,109,101), Lyrics = string.char(68,105,115,112,108,97,121,32,38,32,116,105,109,105,110,103), Editor = string.char(69,100,105,116,111,114),
	Styles = string.char(83,116,121,108,101,115), Skies = string.char(83,107,105,101,115), Effects = string.char(69,102,102,101,99,116,115), HUD = string.char(72,85,68), Library = string.char(84,111,111,108,115,32,38,32,115,116,97,116,115), Settings = string.char(83,101,116,116,105,110,103,115), Admin = string.char(80,108,97,121,101,114,115),
}
local _bkL = {
	Overview = string.char(104,111,109,101), Playlist = string.char(108,105,115,116), Spotify = string.char(104,101,97,100,112,104,111,110,101,115), SpotifyMusic = string.char(115,101,97,114,99,104), UITheme = string.char(112,97,108,101,116,116,101), Lyrics = string.char(108,121,114,105,99,115), Editor = string.char(112,101,110),
	Styles = string.char(116,121,112,101), Skies = string.char(99,108,111,117,100), Effects = string.char(115,112,97,114,107,108,101), HUD = string.char(109,111,110,105,116,111,114), Library = string.char(108,97,121,101,114,115), Settings = string.char(103,101,97,114), Admin = string.char(101,121,101),
}
local _bkM, _bkN = {}, {}
for _bkO, _bkP in _bkJ do
	for _bkQ, _bkR in _bkP.pages do
		_bkM[_bkR] = _bkP
	end
	_bkN[_bkP.name] = _bkP.pages[1]
end
_ea.groupOf = _bkM

local _bkS = {}
_ea.groupButtons = _bkS
for _bkT, _bkU in _bkJ do
	
	local _bkV = _Qo({
		Text = "", Size = UDim2.new(1, 0, 0, 62), BackgroundColor3 = _cJ.side, BackgroundTransparency = 0, LayoutOrder = _bkT, Radius = 14, Sound = string.char(116,97,98), Parent = _RA,
	}, function()
		_ea.openTab(_bkN[_bkU.name])
	end)
	_NY(string.char(70,114,97,109,101), { Name = string.char(84,97,98,66,97,114), BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0), Parent = _bkV })
	local _bkW = _NY(string.char(70,114,97,109,101), { Name = string.char(73,99,111,110,66,111,120), Size = UDim2.fromOffset(26, 26), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 9), BackgroundTransparency = 1, BackgroundColor3 = _cJ.side, Parent = _bkV })
	local _bkX = _Qi({ Name = string.char(84,97,98,73,99,111,110), Text = _bkU.icon, TextSize = 17, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bkW })
	local _bkY = _Qz.put(_bkW, _bkU.img, 20, _cJ.sub)
	if _bkY then
		_bkX:Destroy()
		_bkY.Name = string.char(84,97,98,73,99,111,110)
	end
	_Qi({ Name = string.char(84,97,98,78,97,109,101), Text = _bkU.name, FontFace = _cN, TextSize = 11, TextColor3 = _cJ.sub, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 39), Parent = _bkV })
	_Qi({ Name = string.char(84,97,98,68,101,115,99), Text = _bkU.desc, Visible = false, Size = UDim2.fromOffset(0, 0), Parent = _bkV })
	_bkS[_bkU.name] = _bkV
	_Ty[_bkU.name] = _bkV
end

local _bkZ = {}
local function _bla(_blb, _blc)
	for _bld, _ble in _ea.subBar:GetChildren() do
		if _ble:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
			_ble:Destroy()
		end
	end
	table.clear(_bkZ)
	if not _blb or #_blb.pages < 2 then
		return
	end
	
	local _blf = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel, Size = UDim2.fromOffset(0, 34), AutomaticSize = Enum.AutomaticSize.X, Parent = _ea.subBar })
	_Oi(_blf, 17)
	_Oq(_blf, 3, 3, 3, 3)
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _blf })
	for _blg, _blh in _blb.pages do
		local _bli = _blh == _blc
		local _blj = _Qo({
			Text = _bkK[_blh] or _blh, TextSize = 12, FontFace = _bli and _cO or _cN, Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = _bli and _cJ.pillOn or _cJ.panel, TextColor3 = _bli and _cJ.pillOnText or _cJ.sub, Radius = 14, LayoutOrder = _blg, Sound = string.char(116,97,98), Parent = _blf,
		}, function()
			_ea.openTab(_blh)
		end)
		local _blk = _Qz.put(_blj, _bkL[_blh] or "", 14, _bli and _cJ.pillOnText or _cJ.sub, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -20, 0.5, 0) })
		_blj.Text = _bkK[_blh] or _blh
		_Oq(_blj, 0, 14, 0, _blk and 32 or 14)
		_bkZ[_blh] = _blj
	end
end

function _ea.openTab(_bll)
	local _blm = _bkM[_bll]
	if not _blm and _Tw[_bll] == nil then
		
		for _bln, _blo in _bkJ do
			if _blo.name == _bll then
				_bll = _bkN[_blo.name]
				_blm = _blo
			end
		end
	end
	local _blp = _ea.tab ~= _bll
	for _blq, _blr in _Tw do
		_blr.Visible = _blq == _bll
	end
	local _bls = _Tw[_bll]
	if _blp and _bls then
		
		local _blt = _bls:GetAttribute(string.char(84,111,112,79,102,102,115,101,116)) or 0
		_bls.Position = UDim2.fromOffset(0, _blt + 12)
		_Ow(_bls, 0.22, { Position = UDim2.fromOffset(0, _blt) })
	end
	if _blm then
		_bkN[_blm.name] = _bll
	end
	for _blu, _blv in _bkS do
		local _blw = _blm ~= nil and _blu == _blm.name
		_Qk(_blv, _blw and _cJ.pillOn or _cJ.side, _blw and _cJ.pillOn or _cJ.panel)
		_blv.TabName.TextColor3 = _blw and _cJ.pillOnText or _cJ.sub
		_blv.TabName.FontFace = _blw and _cO or _cN
		local _blx = _blv.IconBox.TabIcon
		if _blx:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) then
			_blx.ImageColor3 = _blw and _cJ.pillOnText or _cJ.sub
		else
			_blx.TextColor3 = _blw and _cJ.pillOnText or _cJ.sub
		end
	end
	_bla(_blm, _bll)
	local _bly = _blm ~= nil and #_blm.pages > 1
	
	_Ts.Position = UDim2.fromOffset(118, _bly and 120 or 82)
	_Ts.Size = UDim2.new(1, -136, 1, _bly and -132 or -94)
	_Td.Text = _blm and _blm.name or (_Tx[_bll] and _Tx[_bll].title or _bll)
	_Te.Text = _Tx[_bll] and _Tx[_bll].subtitle or ""
	_ea.tab = _bll
	if _bll ~= string.char(83,101,97,114,99,104) and _dO.uiTab ~= _bll then
		_dO.uiTab = _bll
		_eb.schedule()
	end
	if _bll == string.char(69,100,105,116,111,114) then
		_ea.loadEditor(false)
	elseif _bll == string.char(80,108,97,121,108,105,115,116) then
		_ea.flushPlaylist()
	end
end


function _ea.saveWindow()
	_dO.uiX, _dO.uiY = _Rq.Position.X.Offset, _Rq.Position.Y.Offset
	_eb.schedule()
end
function _ea.restoreWindow()
	local _blz = workspace.CurrentCamera
	local _blA = _blz and _blz.ViewportSize or Vector2.new(1280, 720)
	
	local _blB = tonumber(_dO.uiX) or 0
	if _blB == 0 then
		_blB = 129 * _Rr.Scale
	end
	_blB = math.clamp(_blB, -_blA.X / 2 + 80, _blA.X / 2 - 80)
	local _blC = math.clamp(tonumber(_dO.uiY) or 0, -_blA.Y / 2 + 40, _blA.Y / 2 - 40)
	_Rq.Position = UDim2.new(0.5, _blB, 0.5, _blC)
end


local _blD = _Tz(string.char(83,101,97,114,99,104), string.char(83,101,97,114,99,104), string.char(83,101,116,116,105,110,103,115,32,109,97,116,99,104,105,110,103,32,121,111,117,114,32,115,101,97,114,99,104,46))
local _blE = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = _blD })
_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _blE })
local _blF = nil
local function _blG(_blH)
	local _blI = _blH
	while _blI and _blI ~= _Ts do
		for _blJ, _blK in _Tw do
			if _blK == _blI then
				return _blJ
			end
		end
		_blI = _blI.Parent
	end
	return nil
end
local function _blL(_blM)
	local _blN = _blG(_blM.row)
	if not _blN then
		return
	end
	_ea.headSearch.Text = ""
	_ea.openTab(_blN)
	task.wait()
	local _blO = _Tw[_blN]
	local _blP = _blM.row.AbsolutePosition.Y - _blO.AbsolutePosition.Y + _blO.CanvasPosition.Y
	_blO.CanvasPosition = Vector2.new(0, math.max(0, _blP / _Rr.Scale - 40))
	
	local _blQ = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accent, BackgroundTransparency = 0.55, Size = UDim2.fromScale(1, 1), ZIndex = 5, Parent = _blM.row })
	_Oi(_blQ, 10)
	_Ow(_blQ, 1.2, { BackgroundTransparency = 1 })
	task.delay(1.3, function()
		_blQ:Destroy()
	end)
end
local function _blR()
	local _blS = _bh(_ea.headSearch.Text):lower()
	if #_blS < 2 then
		if _ea.tab == string.char(83,101,97,114,99,104) then
			_ea.openTab(_blF or string.char(79,118,101,114,118,105,101,119))
		end
		return
	end
	if _ea.tab ~= string.char(83,101,97,114,99,104) then
		_blF = _ea.tab
	end
	for _blT, _blU in _blE:GetChildren() do
		if _blU:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
			_blU:Destroy()
		end
	end
	local _blV = 0
	for _blW, _blX in _ea.searchIndex do
		if _blX.name and _blX.text:lower():find(_blS, 1, true) and _blX.row.Parent then
			local _blY = _blG(_blX.row)
			if _blY and _blY ~= string.char(83,101,97,114,99,104) then
				_blV += 1
				local _blZ = _bkM[_blY]
				local _bma = _Qo({
					Text = "", Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = _cJ.panel, LayoutOrder = _blV, Radius = 10, Parent = _blE,
				}, function()
					_blL(_blX)
				end)
				_Qi({ Text = _blX.name, FontFace = _cN, TextSize = 13, Size = UDim2.new(1, -40, 0, 16), Position = UDim2.fromOffset(12, 5), Parent = _bma })
				_Qi({ Text = (_blZ and (_blZ.name .. string.char(32,32,226,128,186,32,32)) or "") .. (_bkK[_blY] or _blY), TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -40, 0, 13), Position = UDim2.fromOffset(12, 22), Parent = _bma })
				_Qi({ Text = string.char(226,128,186), FontFace = _cO, TextSize = 18, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 40), Position = UDim2.new(1, -34, 0, 0), Parent = _bma })
				if _blV >= 40 then
					break
				end
			end
		end
	end
	if _blV == 0 then
		_TQ(_blE, string.char(78,111,116,104,105,110,103,32,109,97,116,99,104,101,115,32,34) .. _blS .. string.char(34,46), _cJ.dim)
	end
	for _bmb, _bmc in _Tw do
		_bmc.Visible = _bmb == string.char(83,101,97,114,99,104)
	end
	_ea.tab = string.char(83,101,97,114,99,104)
	_Td.Text = string.char(83,101,97,114,99,104)
	_Te.Text = _blV .. string.char(32,114,101,115,117,108,116) .. (_blV == 1 and "" or string.char(115))
	_bla(nil, nil)
	_Ts.Position = UDim2.fromOffset(208, 66)
	_Ts.Size = UDim2.new(1, -222, 1, -76)
end
_ea.headSearch:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(_blR)
end

function _ea.setOpen(_bmd)
	if _bmd == _Rq.Visible then
		_ek.cornerUpdate()
		return
	end
	_ea.closeDropdown()
	if _bmd then
		
		_Rq.Visible = true
		_Rr.Scale = _Rs() * 0.92
		_Ow(_Rr, 0.26, { Scale = _Rs() }, Enum.EasingStyle.Back)
		_ea.sound(string.char(111,112,101,110))
	else
		_ea.sound(string.char(99,108,111,115,101))
		_Rq.Visible = false
	end
	_ek.cornerUpdate()
	_Ow(_Rp, 0.25, { Size = (_bmd and _dO.menuBlur) and 14 or 0 })
end
_Tf.MouseButton1Click:Connect(function()
	_ea.setOpen(false)
end)
function _ea.refreshPlaylist()
	for _bme, _bmf in _bbD:GetChildren() do
		if _bmf:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
			_bmf:Destroy()
		end
	end
	local _bmg = _dU.search(_bbC.Text)
	if #_bmg == 0 then
		_Qi({
			Text = #_dR.songs == 0 and string.char(89,111,117,114,32,112,108,97,121,108,105,115,116,32,105,115,32,101,109,112,116,121,46,32,65,100,100,32,97,110,32,97,117,100,105,111,32,73,68,32,97,98,111,118,101,46) or string.char(78,111,32,115,111,110,103,115,32,109,97,116,99,104,32,121,111,117,114,32,115,101,97,114,99,104,46),
			TextColor3 = _cJ.dim, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 40), Parent = _bbD,
		})
		return
	end
	for _bmh, _bmi in _bmg do
		local _bmj = _bmi.uid == _dR.currentUid and not _ej.active
		local _bmk = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 50), BackgroundColor3 = _bmj and _cJ.accentDim or _cJ.panel, LayoutOrder = _bmh, Parent = _bbD })
		_Oi(_bmk, 8)
		_Qi({
			Text = _bmj and (_dT.playing and string.char(226,153,170) or string.char(226,148,131,226,148,131)) or tostring(_bmh), FontFace = _cN, TextColor3 = _bmj and _cJ.accentHi or _cJ.dim,
			TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 50), Position = UDim2.fromOffset(6, 0), Parent = _bmk,
		})
		_Qi({ Text = _bmi.title, FontFace = _cN, Size = UDim2.new(1, -170, 0, 18), Position = UDim2.fromOffset(40, 8), Parent = _bmk })
		local _bml = #_bmi.parsed.lines > 0 and (#_bmi.parsed.lines .. string.char(32,108,121,114,105,99,32,108,105,110,101,115)) or string.char(110,111,32,108,121,114,105,99,115)
		_Qi({
			Text = (_bmi.artist ~= "" and _bmi.artist or string.char(85,110,107,110,111,119,110,32,97,114,116,105,115,116)) .. string.char(32,32,194,183,32,32)
				.. (_bmi.path and (string.char(240,159,147,129,32) .. _bmi.group) or (_bmi.assetId > 0 and (string.char(73,68,32) .. _bmi.assetId) or string.char(112,114,101,118,105,101,119))) .. string.char(32,32,194,183,32,32) .. _bml,
			TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(40, 27), Parent = _bmk,
		})
		local _bmm = _Qo({ Text = string.char(226,150,182), Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -116, 0.5, -16), BackgroundColor3 = _cJ.panel2, Parent = _bmk }, function()
			if _bmj then
				_dT.toggle()
			else
				_dT.load(_bmi, true)
			end
		end)
		_Qz.pauseBars(_bmm, 12)
		_Qz.setPlaying(_bmm, _bmj and _dT.playing)
		_Qo({ Text = string.char(65,97), FontFace = _cO, TextSize = 11, Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -78, 0.5, -16), BackgroundColor3 = _cJ.panel2, Parent = _bmk }, function()
			_dR.editorUid = _bmi.uid
			_ea.openTab(string.char(69,100,105,116,111,114))
			_ea.loadEditor(true)
		end)
		_Qz.cross(_Qo({ Text = "", Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -40, 0.5, -16), BackgroundColor3 = _cJ.panel2, Hover = _cJ.danger, Parent = _bmk }, function()
			_dU.remove(_bmi.uid)
		end), 11)
	end
end
_bbC:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(_ea.refreshPlaylist)

_ea.side.now.MouseButton1Click:Connect(function()
	_ea.sound(string.char(116,97,98))
	_ea.openTab(string.char(79,118,101,114,118,105,101,119))
end)
function _ea.updateNowPlaying()
	local _bmn = _dT.song()
	_ea.side.title.Text = _bmn and _bmn.title or string.char(78,111,116,104,105,110,103,32,112,108,97,121,105,110,103)
	_ea.side.artist.Text = _bmn and (_bmn.artist ~= "" and _bmn.artist or (_ej.active and string.char(83,112,111,116,105,102,121) or "")) or ""
	_ea.side.art.Image = _bmn and ((_bmn.cover and _eh.asset(_bmn.cover)) or ((tonumber(_bmn.art) or 0) > 0 and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _bmn.art)) or "") or ""
	if not _bmn then
		_YH.Text = string.char(78,111,116,104,105,110,103,32,112,108,97,121,105,110,103)
		_YI.Text = string.char(80,105,99,107,32,97,32,115,111,110,103,32,105,110,32,77,117,115,105,99,44,32,111,114,32,112,108,97,121,32,83,112,111,116,105,102,121)
		_YJ.Visible = false
		_YG.Image = ""
		_YF.Text = string.char(226,153,170)
		_YE.Color = ColorSequence.new(_cJ.accentDim, _cJ.panel2)
		_Tt.Text = string.char(226,153,170,32,32,76,121,114,105,99,115,51,68)
		return
	end
	_YH.Text = _bmn.title
	_YI.Text = _bmn.artist ~= "" and _bmn.artist or string.char(85,110,107,110,111,119,110,32,97,114,116,105,115,116)
	local _bmo = 0
	for _bmp = 1, #_bmn.title do
		_bmo = (_bmo * 31 + _bmn.title:byte(_bmp)) % 360
	end
	_YE.Color = ColorSequence.new(Color3.fromHSV(_bmo / 360, 0.5, 0.7), Color3.fromHSV(((_bmo + 70) % 360) / 360, 0.6, 0.25))
	local _bmq = ""
	for _bmr in _bmn.title:gmatch(string.char(37,119,43)) do
		_bmq ..= _bmr:sub(1, 1):upper()
		if #_bmq >= 2 then
			break
		end
	end
	_YF.Text = _bmq ~= "" and _bmq or string.char(226,153,170)
	_YG.Image = (_bmn.cover and _eh.asset(_bmn.cover)) or (_bmn.art > 0 and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _bmn.art)) or ""
	_YJ.Visible = true
	if #_bmn.parsed.lines > 0 then
		_YK.Text = string.char(226,128,162,32,76,121,114,105,99,115,32,115,121,110,99,101,100)
		_YK.TextColor3 = _cJ.good
		_YJ.BackgroundColor3 = _bF(28, 66, 48)
	else
		_YK.Text = string.char(226,128,162,32,78,111,32,108,121,114,105,99,115,32,121,101,116)
		_YK.TextColor3 = _cJ.warn
		_YJ.BackgroundColor3 = _bF(70, 56, 24)
	end
	_Tt.Text = string.char(226,153,170,32,32) .. _bmn.title
end

function _ea.updateControls()
	_Qz.setPlaying(_Zc, _dT.playing)
	_Za.TextColor3 = _dO.shuffle and _cJ.accentHi or _cJ.sub
	if _Zf:FindFirstChild(string.char(73,99,111)) then
		
		_Zf.Text = _dO.repeatMode == string.char(79,110,101) and string.char(49) or ""
		_Zf.TextSize = 9
	else
		_Zf.Text = _dO.repeatMode == string.char(79,110,101) and string.char(49) or string.char(226,136,158)
	end
	_Zf.TextColor3 = _dO.repeatMode == string.char(79,102,102) and _cJ.sub or _cJ.accentHi
end




local _bms = true
local function _bmt()
	_bms = true
end
function _ea.flushPlaylist()
	if _bms and _x.alive and _Rq.Visible and _ea.tab == string.char(80,108,97,121,108,105,115,116) then
		_bms = false
		_ea.refreshPlaylist()
	end
end
_em(string.char(115,111,110,103), function()
	_ea.updateNowPlaying()
	_bmt()
end)
_em(string.char(112,108,97,121,115,116,97,116,101), function()
	_ea.updateControls()
	_bmt()
end)
_em(string.char(112,108,97,121,108,105,115,116), function()
	_ea.updateNowPlaying()
	_bmt()
end)
_em(string.char(115,116,97,116,117,115), function()
	_YT.Text = _dR.status
	_YT.TextColor3 = _dR.statusColor or _cJ.dim
end)

function _ea.stepFast()
	if not _Rq.Visible then
		return
	end
	local _bmu = _dT.duration()
	local _bmv = _bmu > 0 and _X(_dT.time() / _bmu) or 0
	_YN.Size = UDim2.fromScale(_bmv, 1)
	_YO.Position = UDim2.fromScale(_bmv, 0.5)
	_ea.side.fill.Size = UDim2.fromScale(_bmv, 1)
end

function _ea.stepSlow()
	if not _Rq.Visible then
		return
	end
	_ea.flushPlaylist()
	_YL.Text = _bm(_dT.time()) .. string.char(32,47,32) .. _bm(_dT.duration())
	local _bmw = _dT.song()
	local _bmx = _bmw and _bmw.parsed.lines or {}
	local _bmy, _bmz = _dW.index, _dW.lastPassed
	if _bmy then
		_Zh.Text = _cc.show(_bmx[_bmy].text, false)
		local _bmA = _bmx[_bmy + 1]
		_Zi.Text = _bmA and (string.char(78,101,120,116,58,32) .. _cc.show(_bmA.text, false)) or ""
	else
		_Zh.Text = (_bmw and #_bmx == 0) and string.char(78,111,32,108,121,114,105,99,115,32,102,111,114,32,116,104,105,115,32,115,111,110,103) or string.char(226,153,170)
		local _bmB = _bmx[(_bmz or 0) + 1]
		_Zi.Text = _bmB and (string.char(78,101,120,116,58,32) .. _bmB.text .. string.char(32,32,40,105,110,32) .. string.format(string.char(37,46,49,102,115), math.max(0, _bmB.s - _dW.time)) .. string.char(41)) or ""
	end
end


do
local _bmC = _D:give(_NY(string.char(83,99,114,101,101,110,71,117,105), { Name = string.char(76,121,114,105,99,115,51,68,95,72,85,68), ResetOnSpawn = false, DisplayOrder = 55, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }))
_bmC.Parent = _p


function _ef.buildBar()
local _bmD = _NY(string.char(70,114,97,109,101), {
	AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(560, 66),
	BackgroundColor3 = _bF(14, 12, 22), BackgroundTransparency = 0.1, Visible = false, Parent = _bmC,
})
local _bmE = _Oi(_bmD, 16)
local _bmF = _Ol(_bmD, _cJ.stroke, 1, 0.25)
local _bmG = _NY(string.char(85,73,83,99,97,108,101), { Parent = _bmD })
local _bmH = _NY(string.char(73,109,97,103,101,76,97,98,101,108), { BackgroundColor3 = _cJ.panel2, ScaleType = Enum.ScaleType.Crop, Image = "", Size = UDim2.fromOffset(48, 48), Position = UDim2.fromOffset(9, 9), Parent = _bmD })
_Oi(_bmH, 10)
local _bmI = _NY(string.char(70,114,97,109,101), { Size = UDim2.fromOffset(20, 20), Position = UDim2.fromOffset(6, 6), BackgroundColor3 = _cJ.accent, Parent = _bmD })
_Oi(_bmI, 10)
_Qz.put(_Qi({ Text = string.char(226,153,170), FontFace = _cO, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _bmI }), string.char(109,117,115,105,99), 11, _dJ)
local _bmJ = _Qi({ Text = string.char(48,58,48,48), FontFace = _cN, TextSize = 11, TextColor3 = _cJ.sub, Size = UDim2.fromOffset(34, 32), Position = UDim2.fromOffset(32, 0), Parent = _bmD })
local _bmK = _Qi({ Text = "", TextSize = 10, TextColor3 = _cJ.dim, Size = UDim2.new(1, -120, 0, 13), Position = UDim2.fromOffset(66, 7), Parent = _bmD })
local _bmL = _Qi({ Text = "", RichText = true, FontFace = _cO, TextSize = 15, Size = UDim2.new(1, -120, 0, 22), Position = UDim2.fromOffset(66, 20), Parent = _bmD })
local _bmM = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.dim, Size = UDim2.new(1, -120, 0, 14), Position = UDim2.fromOffset(66, 43), Parent = _bmD })
local _bmN = _NY(string.char(85,73,83,116,114,111,107,101), { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Thickness = 1.5, Transparency = 0.3, Color = _bF(0, 0, 0), Enabled = false, Parent = _bmL })
local _bmO = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, BackgroundTransparency = 0.3, Size = UDim2.new(1, -28, 0, 2), Position = UDim2.new(0, 14, 1, -5), Parent = _bmD })
local _bmP = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accentHi, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _bmO })
local _bmQ = {}
for _bmR = 1, 4 do
	local _bmS = _NY(string.char(70,114,97,109,101), { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(1, -36 + (_bmR - 1) * 6, 0.5, 8), Size = UDim2.fromOffset(3, 6), BackgroundColor3 = _cJ.accentHi, BorderSizePixel = 0, Parent = _bmD })
	_Oi(_bmS, 1)
	_bmQ[_bmR] = _bmS
end
local _bmT = nil
local function _bmU()
	local _bmV, _bmW = _dO.hudStyle, _dO.hudPosition
	local _bmX = _bmV .. _bmW .. tostring(_dO.hudNext)
	_bmG.Scale = _dO.hudScale
	if _bmX == _bmT then
		return
	end
	_bmT = _bmX
	local _bmY = _bmW ~= string.char(66,111,116,116,111,109)
	_bmD.AnchorPoint = Vector2.new(0.5, _bmY and 0 or 1)
	_bmD.Position = _bmY and UDim2.new(0.5, 0, 0, 8) or UDim2.new(0.5, 0, 1, -16)
	local _bmZ, _bna = _bmV == string.char(67,97,114,100), _bmV == string.char(77,105,110,105,109,97,108)
	_bmD.BackgroundTransparency = _bna and 1 or 0.1
	_bmF.Enabled = not _bna
	_bmN.Enabled = _bna
	_bmH.Visible = _bmZ
	_bmK.Visible = _bmZ
	_bmI.Visible = _bmV == string.char(66,97,114)
	_bmJ.Visible = _bmV == string.char(66,97,114)
	_bmO.Visible = not _bna
	_bmM.Visible = _dO.hudNext and (_bmZ or _bna)
	for _bnb, _bnc in _bmQ do
		_bnc.Visible = not _bna
	end
	if _bmZ then
		_bmD.Size = UDim2.fromOffset(560, _dO.hudNext and 66 or 58)
		_bmE.CornerRadius = UDim.new(0, 16)
		_bmL.Position = UDim2.fromOffset(66, 20)
		_bmL.Size = UDim2.new(1, -120, 0, 22)
		_bmL.TextSize = 15
		_bmL.TextXAlignment = Enum.TextXAlignment.Left
		_bmM.Position = UDim2.fromOffset(66, 43)
		_bmM.TextXAlignment = Enum.TextXAlignment.Left
	elseif _bna then
		_bmD.Size = UDim2.fromOffset(760, _dO.hudNext and 58 or 38)
		_bmL.Position = UDim2.fromOffset(0, 0)
		_bmL.Size = UDim2.new(1, 0, 0, 34)
		_bmL.TextSize = 24
		_bmL.TextXAlignment = Enum.TextXAlignment.Center
		_bmM.Position = UDim2.fromOffset(0, 36)
		_bmM.TextXAlignment = Enum.TextXAlignment.Center
	else
		_bmD.Size = UDim2.fromOffset(500, 32)
		_bmE.CornerRadius = UDim.new(0, 16)
		_bmL.Position = UDim2.fromOffset(68, 0)
		_bmL.Size = UDim2.new(1, -112, 1, 0)
		_bmL.TextSize = 12
		_bmL.TextXAlignment = Enum.TextXAlignment.Left
	end
end
_ef.ui = { bar = _bmD, barTime = _bmJ, barFill = _bmP, barArt = _bmH, barSong = _bmK, barNext = _bmM, barText = _bmL, eqBars = _bmQ }
_ef.layout = _bmU
end
_ef.buildBar()
local _bnd = _NY(string.char(70,114,97,109,101), { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0.86, 0), Size = UDim2.new(0.8, 0, 0, 120), BackgroundTransparency = 1, Visible = false, Parent = _bmC })
local _bne = _Qi({ Text = "", RichText = true, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, TextWrapped = true, Size = UDim2.new(1, 0, 0, 32), Parent = _bnd })
local _bnf = _Qi({ Text = "", RichText = true, TextSize = 36, TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.None, TextWrapped = true, Size = UDim2.new(1, 0, 0, 84), Position = UDim2.fromOffset(0, 34), Parent = _bnd })
local _bng = _NY(string.char(85,73,83,116,114,111,107,101), { ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual, Thickness = 2, Parent = _bnf })
local _bnh = _NY(string.char(85,73,71,114,97,100,105,101,110,116), { Rotation = 90, Parent = _bnf })
local _bni = -1

function _ef.update(_bnj, _bnk)
	local _bnl = _ef.ui
	local _bnm = _dT.song()
	local _bnn = _bnm and _bnm.parsed.lines or {}
	local _bno = _dW.index
	local _bnp = _bno and _bnn[_bno] or nil
	local _bnq = _dO.hudBar and _bnm ~= nil and _dT.started
	_bnl.bar.Visible = _bnq
	if _bnq then
		_ef.layout()
		_bnl.barTime.Text = _bm(_dT.time())
		local _bnr = _dT.duration()
		_bnl.barFill.Size = UDim2.fromScale(_bnr > 0 and _X(_dT.time() / _bnr) or 0, 1)
		if _ef.artFor ~= _bnm then
			_ef.artFor = _bnm
			_bnl.barArt.Image = (_bnm.cover and _eh.asset(_bnm.cover)) or ((tonumber(_bnm.art) or 0) > 0 and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47) .. _bnm.art)) or ""
			_bnl.barSong.Text = _bnm.title .. ((_bnm.artist and _bnm.artist ~= "") and (string.char(32,32,194,183,32,32) .. _bnm.artist) or "")
		end
		local _bns = _bnn[(_bno or _dW.lastPassed or 0) + 1]
		local _bnt = _bns and _cc.show(_bns.text, false) or ""
		if _bnl.barNext.Text ~= _bnt then
			_bnl.barNext.Text = _bnt
		end
		local _bnu = _bnp and _dY.hud(_bnp, _dW.time) or (string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,35,56,67,56,54,65,56,34,62) .. _br(_bnm.title) .. string.char(60,47,102,111,110,116,62))
		if _bnl.barText.Text ~= _bnu then
			_bnl.barText.Text = _bnu
		end
		for _bnv, _bnw in _bnl.eqBars do
			local _bnx = _dT.playing and (0.35 + 0.65 * math.abs(math.sin(_bnk * (3 + _bnv * 1.3) + _bnv))) * (0.5 + _dZ.level) or 0.2
			_bnw.Size = UDim2.fromOffset(3, 4 + math.min(1, _bnx) * 11)
		end
	end

	local _bny = _dO.display == string.char(83,99,114,101,101,110) and _dO.lyricsEnabled and _bnm ~= nil and _dT.started
	_bnd.Visible = _bny
	if not _bny then
		return
	end
	if _bni ~= _dS.version then
		_bni = _dS.version
		local _bnz, _bnA = _eg.colors()
		_bnf.FontFace = _dt(_dO.font)
		_bne.FontFace = _dt(_dO.font)
		_bnf.TextSize = math.floor(12 * _dO.textSize)
		_bne.TextSize = math.floor(7 * _dO.textSize)
		_bnf.TextColor3 = _dO.useGradient and _dJ or _bnz
		_bnh.Enabled = _dO.useGradient
		_bnh.Color = ColorSequence.new(_bnz, _bnA)
		_bne.TextColor3 = _bnz
		_bng.Enabled = _dO.outline or _dO.glow or _dO.shadow
		_bng.Color = _dO.outline and _dO.outlineColor or _dO.shadowColor
		_bng.Transparency = _dO.outline and 0 or 0.4
	end
	local _bnB = _bnn[(_bno or ((_dW.lastPassed or 0) + 1)) - 1]
	local _bnC = {}
	for _bnD, _bnE in (_bnB and _bnB.words or {}) do
		local _bnF = _bJ.isBad(_bnE.text)
		local _bnG = _br(_cc.show(_bnE.text, _bnF))
		table.insert(_bnC, _bnF and (string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,37,115,34,62,37,115,60,47,102,111,110,116,62)):format(_bJ.RED_HEX, _bnG) or _bnG)
	end
	_bne.Text = table.concat(_bnC, string.char(32))
	_bne.TextTransparency = 0.6
	if not _bnp then
		_bnf.Text = ""
		return
	end
	local _bnH = _bnp.style or _dO.animation
	local _bnI = _dY.times(_bnp)
	local _bnJ = {}
	for _bnK, _bnL in _bnp.words do
		local _bnM
		if _bnH == string.char(87,104,111,108,101,32,108,105,110,101) then
			_bnM = _bd((_dW.time - _bnp.s - (_bnK - 1) * 0.035) / 0.3)
			if _dO.karaokeDim and _dW.time < _bnI[_bnK][1] then
				_bnM *= 0.42
			end
		else
			_bnM = _bd((_dW.time - _bnI[_bnK][1] + 0.05) / 0.3)
		end
		local _bnN = 1 - _bnM * (1 - _dO.textTransparency)
		if _bJ.isBad(_bnL.text) then
			table.insert(_bnJ, (string.char(60,102,111,110,116,32,99,111,108,111,114,61,34,37,115,34,32,116,114,97,110,115,112,97,114,101,110,99,121,61,34,37,46,50,102,34,62,37,115,60,47,102,111,110,116,62)):format(_bJ.RED_HEX, _bnN, _br(_cc.show(_bnL.text, true))))
		else
			table.insert(_bnJ, (string.char(60,102,111,110,116,32,116,114,97,110,115,112,97,114,101,110,99,121,61,34,37,46,50,102,34,62,37,115,60,47,102,111,110,116,62)):format(_bnN, _br(_cc.show(_bnL.text, false))))
		end
	end
	local _bnO = table.concat(_bnJ, string.char(32))
	if _bnf.Text ~= _bnO then
		_bnf.Text = _bnO
		
		_bnh.Enabled = _dO.useGradient and not _bnO:find(_bJ.RED_HEX, 1, true)
	end
end
end




local _bnP = 0
function _eb.serialize()
	local _bnQ = {}
	for _bnR in _dH do
		local _bnS = _dO[_bnR]
		if typeof(_bnS) == string.char(67,111,108,111,114,51) then
			_bnQ[_bnR] = { c = { math.floor(_bnS.R * 255 + 0.5), math.floor(_bnS.G * 255 + 0.5), math.floor(_bnS.B * 255 + 0.5) } }
		else
			_bnQ[_bnR] = _bnS
		end
	end
	local _bnT = {}
	for _bnU, _bnV in _dR.songs do
		
		if not _bnV.path then
			table.insert(_bnT, { assetId = _bnV.assetId, title = _bnV.autoTitle and "" or _bnV.title, artist = _bnV.artist, art = _bnV.art, lyrics = _bnV.lyricsText })
		end
	end
	local _bnW = nil
	if _dR.fixedEye and _dR.fixedDir then
		_bnW = { _dR.fixedEye.X, _dR.fixedEye.Y, _dR.fixedEye.Z, _dR.fixedDir.X, _dR.fixedDir.Z }
	end
	return _j:JSONEncode({ v = 2, settings = _bnQ, songs = _bnT, fixed = _bnW, placeId = game.PlaceId })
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
	_bnP += 1
	local _bnX = _bnP
	task.delay(0.5, function()
		if _bnX == _bnP and not _eb.dead then
			_eb.saveNow()
		end
	end)
end

local function _bnY(_bnZ)
	local _boa, _bob = pcall(_O.exists, _bnZ)
	if not _boa or not _bob then
		return nil
	end
	local _boc, _bod = pcall(_O.read, _bnZ)
	if not _boc or type(_bod) ~= string.char(115,116,114,105,110,103) then
		return nil
	end
	local _boe, _bof = pcall(_j.JSONDecode, _j, _bod)
	if not _boe or type(_bof) ~= string.char(116,97,98,108,101) then
		return nil
	end
	return _bof
end

function _eb.load()
	if not _O.ok then
		return false
	end
	local _bog = _bnY(_S) or _bnY(_T)
	local _boh = false
	if not _bog then
		
		_bog = _bnY(_U)
		_boh = _bog ~= nil
	end
	if not _bog then
		return false
	end
	_eb.loading = true
	if not _boh and type(_bog.settings) == string.char(116,97,98,108,101) then
		for _boi, _boj in _dH do
			local _bok = _bog.settings[_boi]
			if _bok ~= nil then
				if typeof(_boj) == string.char(67,111,108,111,114,51) then
					if type(_bok) == string.char(116,97,98,108,101) and type(_bok.c) == string.char(116,97,98,108,101) then
						_dO[_boi] = Color3.fromRGB(math.clamp(tonumber(_bok.c[1]) or 255, 0, 255), math.clamp(tonumber(_bok.c[2]) or 255, 0, 255), math.clamp(tonumber(_bok.c[3]) or 255, 0, 255))
					end
				elseif type(_bok) == type(_boj) then
					_dO[_boi] = _bok
				end
			end
		end
	end
	
	
	
	if type(_dO.keys) == string.char(116,97,98,108,101) and _dO.keys.menu == string.char(82,105,103,104,116,83,104,105,102,116) then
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
		for _bol, _bom in { string.char(115,111,110,103,73,110,116,114,111), string.char(118,105,115,117,97,108,105,122,101,114), string.char(119,111,114,100,66,117,114,115,116), string.char(103,114,111,117,110,100,71,108,111,119), string.char(99,104,111,114,117,115,70,105,114,101,119,111,114,107,115), string.char(115,104,111,99,107,119,97,118,101), string.char(115,107,121,66,101,97,109,115), string.char(115,111,110,103,67,111,110,102,101,116,116,105), string.char(99,97,109,101,114,97,83,104,97,107,101), string.char(97,117,114,97), string.char(116,105,116,108,101,67,97,114,100) } do
			_dO[_bom] = _dH[_bom]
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
	_dO.sky = _bv(_dO.sky, _tL, string.char(79,102,102))
	if _dO.look ~= string.char(67,117,115,116,111,109) and not _dw[_dO.look] then
		_dO.look = _dH.look
	end
	if type(_bog.settings) == string.char(116,97,98,108,101) and type(_bog.settings.volume) == string.char(110,117,109,98,101,114) then
		_dO.volume = _bog.settings.volume
	end
	if type(_bog.songs) == string.char(116,97,98,108,101) then
		for _bon, _boo in _bog.songs do
			
			if type(_boo) == string.char(116,97,98,108,101) and not (tonumber(_boo.assetId) == 0 and _boo.lyrics == _dN) then
				_dU.add({ assetId = _boo.assetId, title = _boo.title, artist = _boo.artist, art = _boo.art, lyricsText = _boo.lyrics })
			end
		end
	end
	
	if not _boh and type(_bog.fixed) == string.char(116,97,98,108,101) and _bog.placeId == game.PlaceId then
		local _bop = _bog.fixed
		local _boq, _bor, _bos, _bot, _bou = tonumber(_bop[1]), tonumber(_bop[2]), tonumber(_bop[3]), tonumber(_bop[4]), tonumber(_bop[5])
		if _boq and _bor and _bos and _bot and _bou then
			_dR.fixedEye = Vector3.new(_boq, _bor, _bos)
			local _bov = Vector3.new(_bot, 0, _bou)
			_dR.fixedDir = _bov.Magnitude > 1e-3 and _bov.Unit or Vector3.new(0, 0, -1)
		end
	end
	_eb.loading = false
	_dS.version += 1
	return true
end

_em(string.char(115,101,116,116,105,110,103,115), function(_bow)
	if _bow == string.char(118,111,108,117,109,101) then
		_eB.Volume = _dO.volume
		if _ej.active and not _ej.volFromSpotify then
			_ej.setVolume(_dO.volume)
		end
	elseif _bow == string.char(115,104,117,102,102,108,101) then
		_dU.reshuffle()
		_ea.updateControls()
	elseif _bow == string.char(114,101,112,101,97,116,77,111,100,101) then
		_ea.updateControls()
	elseif _bow == string.char(100,105,115,112,108,97,121) then
		if _dO.display == string.char(70,105,120,101,100,32,87,111,114,108,100) and not _dR.fixedEye then
			_dX.pinHere()
		end
	elseif _bow == string.char(102,111,110,116) then
		local _box = _dT.song()
		_ed.prewarm(_box)
	elseif _bow == string.char(115,107,121) then
		_ee.apply(_dO.sky)
	elseif _bow == string.char(109,101,110,117,66,108,117,114) then
		_Ow(_Rp, 0.25, { Size = (_Rq.Visible and _dO.menuBlur) and 14 or 0 })
	elseif _bow == string.char(102,111,108,108,111,119,86,105,101,119) then
		_dX.clearFrames()
	elseif _bow == string.char(115,112,111,116,105,102,121,77,111,100,101) then
		if _dO.spotifyMode and not (_ej.connected() and _ej.available) then
			_ej.setStatus(_ej.available and string.char(67,111,110,110,101,99,116,32,121,111,117,114,32,83,112,111,116,105,102,121,32,97,99,99,111,117,110,116,32,102,105,114,115,116,32,40,115,116,101,112,115,32,98,101,108,111,119,41,46) or (string.char(89,111,117,114,32,101,120,101,99,117,116,111,114,32,104,97,115,32,110,111,32,114,101,113,117,101,115,116,40,41,32,102,117,110,99,116,105,111,110,44,32,115,111,32,83,112,111,116,105,102,121,32,99,97,110,39,116,32,98,101,32,114,101,97)..string.char(99,104,101,100,46)), _cJ.warn)
			_ex(string.char(115,112,111,116,105,102,121,77,111,100,101), false)
			_ea.openTab(string.char(83,112,111,116,105,102,121))
		else
			_ej.setActive(_dO.spotifyMode)
		end
	end
end)




_Tt.MouseButton1Click:Connect(function()
	_ea.setOpen(true)
end)

_E(_e.PlayerRemoving, function(_boy)
	if _boy == _o then
		_eb.saveNow()
	end
end)
_E(_h.WindowFocusReleased, function()
	_eb.saveNow()
end)

_E(_h.InputBegan, function(_boz, _boA)
	if _h:GetFocusedTextBox() or _boz.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end
	local _boB = _boz.KeyCode.Name
	
	if _ek.capturing then
		local _boC = _ek.capturing
		_ek.capturing = nil
		_dO.keys[_boC] = _boB == string.char(69,115,99,97,112,101) and string.char(78,111,110,101) or _boB
		
		if _boB ~= string.char(69,115,99,97,112,101) then
			for _boD, _boE in _ek.ACTIONS do
				if _boE.id ~= _boC and _ek.keyFor(_boE.id) == _boB then
					_dO.keys[_boE.id] = string.char(78,111,110,101)
				end
			end
		end
		_eb.schedule()
		_ek.refreshKeys()
		return
	end
	if _boB == _ek.keyFor(string.char(109,101,110,117)) then
		_ea.setOpen(not _Rq.Visible)
		return
	end
	if _boA then
		return
	end
	local _boF = _h:IsKeyDown(Enum.KeyCode.LeftAlt) or _h:IsKeyDown(Enum.KeyCode.RightAlt)
	local _boG = _boF and ({ One = 1, Two = 2, Three = 3, Four = 4, Five = 5, Six = 6, Seven = 7, Eight = 8, Nine = 9 })[_boB]
	if _boG then
		_ek.applySetup(_boG)
		return
	end
	local _boH
	for _boI, _boJ in _ek.ACTIONS do
		if _ek.keyFor(_boJ.id) == _boB then
			_boH = _boJ.id
			break
		end
	end
	if _boH == string.char(112,108,97,121) then
		_dT.toggle()
	elseif _boH == string.char(102,119,100) then
		_dT.seek(_dT.time() + 5)
	elseif _boH == string.char(98,97,99,107) then
		_dT.seek(_dT.time() - 5)
	elseif _boH == string.char(110,101,120,116) then
		_dU.next()
	elseif _boH == string.char(112,114,101,118) then
		_dU.prev()
	elseif _boH == string.char(115,111,111,110,101,114) or _boH == string.char(108,97,116,101,114) then
		
		local _boK = _h:IsKeyDown(Enum.KeyCode.LeftShift) and 0.5 or 0.1
		_dW.nudge(_boH == string.char(115,111,111,110,101,114) and _boK or -_boK)
	elseif _boH == string.char(116,97,112) then
		_dW.tap()
	elseif _boH == string.char(114,101,115,121,110,99) then
		_dW.resync()
	elseif _boH == string.char(108,121,114,105,99,115) then
		_ex(string.char(108,121,114,105,99,115,69,110,97,98,108,101,100), not _dO.lyricsEnabled)
		_ea.toast(_dO.lyricsEnabled and string.char(76,121,114,105,99,115,32,111,110) or string.char(76,121,114,105,99,115,32,111,102,102))
	elseif _boH == string.char(100,105,115,112,108,97,121) then
		local _boL = table.find(_dz, _dO.display) or 1
		_ex(string.char(100,105,115,112,108,97,121), _dz[_boL % #_dz + 1])
		_ea.toast(string.char(68,105,115,112,108,97,121,58,32) .. _dO.display)
	elseif _boH == string.char(108,105,107,101) then
		_ek.toggleLike()
	elseif _boH == string.char(109,105,110,105) then
		_ex(string.char(109,105,110,105,80,108,97,121,101,114), not _dO.miniPlayer)
		_ea.toast(_dO.miniPlayer and string.char(77,105,110,105,32,112,108,97,121,101,114,32,111,110) or string.char(77,105,110,105,32,112,108,97,121,101,114,32,104,105,100,100,101,110))
	elseif _boH == string.char(114,101,97,99,116,49) or _boH == string.char(114,101,97,99,116,50) then
		if _ea.Friends then
			_ea.Friends.react(_boH == string.char(114,101,97,99,116,49) and string.char(226,157,164,239,184,143) or string.char(240,159,148,165))
		end
	elseif _boH == string.char(119,105,122,97,114,100) then
		if _ea.syncWizard then
			_ea.syncWizard()
		end
	end
end)




local _boM = false











;(function()
	local _boN = { list = {}, lyrics = {}, status = string.char(79,102,102) }
	_ea.Friends = _boN
	local _boO = string.char(104,116,116,112,115,58,47,47,110,116,102,121,46,115,104,47)
	local function _boP(_boQ)
		local _boR, _boS = 2166136261, 5381
		for _boT = 1, #_boQ do
			local _boU = _boQ:byte(_boT)
			_boR = bit32.band(bit32.bxor(_boR, _boU) * 16777619, 0xFFFFFFFF)
			_boS = bit32.band(_boS * 33 + _boU, 0xFFFFFFFF)
		end
		return (string.char(37,48,56,120,37,48,56,120)):format(_boR, _boS)
	end
	local _boV = game.JobId
	local _boW = _boV ~= "" and (string.char(108,121,114,105,99,115,51,100,45) .. _boP(string.char(114,111,111,109,58) .. _boV)) or nil
	local function _boX(_boY)
		return _boP(string.char(119,104,111,58) .. _boV .. string.char(58) .. tostring(_boY.UserId)):sub(1, 12)
	end
	local _boZ = _boX(_o)
	_boN.topic, _boN.idOf = _boW, _boX
	local _bpa = _NY(string.char(70,111,108,100,101,114), { Name = string.char(76,121,114,105,99,115,51,68,95,70,114,105,101,110,100,115), Parent = _p })
	_D:give(_bpa)
	local function _bpb()
		return DateTime.now().UnixTimestampMillis
	end

	
	local _bpc, _bpd, _bpe, _bpf, _bpg = 0, nil, nil, 0, 0
	local function _bph(_bpi)
		task.spawn(function()
			pcall(_ej.http, string.char(80,79,83,84), _boO .. _boW, { [string.char(67,111,110,116,101,110,116,45,84,121,112,101)] = string.char(116,101,120,116,47,112,108,97,105,110) }, _j:JSONEncode(_bpi))
		end)
	end
	local function _bpj()
		local _bpk = _dT.song()
		if not _bpk then
			return nil
		end
		local _bpl = type(_bpk.artUrl) == string.char(115,116,114,105,110,103) and _bpk.artUrl:sub(1, 24) == string.char(104,116,116,112,115,58,47,47,105,46,115,99,100,110,46,99,111,47,105,109,97,103,101,47) and #_bpk.artUrl < 120 and _bpk.artUrl or nil
		return {
			v = 1, id = _boZ, t = tostring(_bpk.title or ""):sub(1, 100), a = tostring(_bpk.mainArtist or _bpk.artist or ""):sub(1, 100),
			d = math.floor(_dT.duration() * 10) / 10, p = math.floor(_dT.time() * 100) / 100, pl = _dT.playing and true or false, at = _bpb(),
			u = _bpk.spotify and type(_bpk.trackId) == string.char(115,116,114,105,110,103) and _bpk.trackId:match(string.char(94,37,119,43,36)) and (string.char(115,112,111,116,105,102,121,58,116,114,97,99,107,58) .. _bpk.trackId) or nil,
			rb = (tonumber(_bpk.assetId) or 0) > 0 and tonumber(_bpk.assetId) or nil, img = _bpl,
		}
	end
	function _boN.sendOff()
		if _boW and _bpd ~= string.char(111,102,102) then
			_bpd = string.char(111,102,102)
			_bph({ v = 1, id = _boZ, off = true, at = _bpb() })
		end
	end
	local function _bpm()
		local _bpn = _bpj()
		local _bpo = _bpn and (_bpn.t .. string.char(124) .. _bpn.a) or string.char(110,111,110,101)
		local _bpp = os.clock()
		
		local _bpq = _bpf + (_bpe and (_bpp - _bpg) or 0)
		local _bpr = _bpo ~= _bpd or (_bpn and _bpn.pl ~= _bpe) or (_bpn and math.abs(_bpn.p - _bpq) > 2.5)
		if (_bpr and _bpp - _bpc > 2) or _bpp - _bpc > 25 then
			_bpc, _bpd, _bpg = _bpp, _bpo, _bpp
			_bpe, _bpf = _bpn and _bpn.pl or false, _bpn and _bpn.p or 0
			_bph(_bpn or { v = 1, id = _boZ, off = true, at = _bpb() })
		end
	end

	
	local function _bps(_bpt)
		for _bpu, _bpv in _e:GetPlayers() do
			if _bpv ~= _o and _boX(_bpv) == _bpt then
				return _bpv
			end
		end
	end
	local function _bpw(_bpx, _bpy, _bpz)
		local _bpA = _bpx .. string.char(124) .. _bpy
		if _boN.lyrics[_bpA] ~= nil then
			return
		end
		_boN.lyrics[_bpA] = false
		task.spawn(function()
			local _bpB, _bpC = nil, math.huge
			for _bpD, _bpE in searchLrclib(string.char(116,114,97,99,107,95,110,97,109,101,61) .. _gF(_bpx) .. (_bpy ~= "" and (string.char(38,97,114,116,105,115,116,95,110,97,109,101,61) .. _gF(_bpy)) or "")) do
				if type(_bpE) == string.char(116,97,98,108,101) and type(_bpE.syncedLyrics) == string.char(115,116,114,105,110,103) and _bpE.syncedLyrics ~= "" then
					local _bpF = (_bpz and _bpz > 0 and tonumber(_bpE.duration)) and math.abs(tonumber(_bpE.duration) - _bpz) or 500
					if _bpF < _bpC then
						_bpB, _bpC = _bpE.syncedLyrics, _bpF
					end
				end
			end
			if _bpB then
				local _bpG, _bpH = pcall(_dV.parse, _bpB)
				_boN.lyrics[_bpA] = _bpG and _bpH or false
			end
		end)
	end
	local function _bpI(_bpJ)
		local _bpK, _bpL = pcall(_j.JSONDecode, _j, _bpJ)
		if not _bpK or type(_bpL) ~= string.char(116,97,98,108,101) or _bpL.event ~= string.char(109,101,115,115,97,103,101) or type(_bpL.message) ~= string.char(115,116,114,105,110,103) or #_bpL.message > 2000 then
			return
		end
		local _bpM, _bpN = pcall(_j.JSONDecode, _j, _bpL.message)
		if not _bpM or type(_bpN) ~= string.char(116,97,98,108,101) or _bpN.v ~= 1 or type(_bpN.id) ~= string.char(115,116,114,105,110,103) or _bpN.id == _boZ then
			return
		end
		local _bpO = _bps(_bpN.id)
		if not _bpO then
			return
		end
		local _bpP = tonumber(_bpN.at) or _bpb()
		local _bpQ = _boN.list[_bpN.id]
		if _bpQ and _bpQ.at > _bpP then
			return 
		end
		if _bpN.off then
			_boN.list[_bpN.id] = nil
			return
		end
		if type(_bpN.r) == string.char(115,116,114,105,110,103) then
			if _boN.EMOJI[_bpN.r] then
				_boN.float(_bpO, _bpN.r)
			end
			return
		end
		local _bpR, _bpS = tostring(_bpN.t or ""):sub(1, 100), tostring(_bpN.a or ""):sub(1, 100)
		local _bpT, _bpU = tonumber(_bpN.p) or 0, tonumber(_bpN.d) or 0
		if _bpR == "" or _bpT ~= _bpT or _bpU ~= _bpU then
			return
		end
		local _bpV = type(_bpN.u) == string.char(115,116,114,105,110,103) and _bpN.u:match(string.char(94,115,112,111,116,105,102,121,58,116,114,97,99,107,58,37,119,43,36)) or nil
		local _bpW = type(_bpN.img) == string.char(115,116,114,105,110,103) and _bpN.img:sub(1, 24) == string.char(104,116,116,112,115,58,47,47,105,46,115,99,100,110,46,99,111,47,105,109,97,103,101,47) and #_bpN.img < 120 and _bpN.img:match(string.char(94,91,37,119,37,46,58,47,95,37,45,93,43,36)) or nil
		local _bpX = tonumber(_bpN.rb)
		_boN.list[_bpN.id] = {
			player = _bpO, title = _bpR, artist = _bpS, d = _bpU, p = _bpT, playing = _bpN.pl == true, at = _bpP, seen = os.clock(),
			u = _bpV, img = _bpW, rb = _bpX and _bpX > 0 and _bpX < 1e15 and math.floor(_bpX) or nil,
		}
		_bpw(_bpR, _bpS, _bpU)
	end

	local _bpY
	local function _bpZ()
		if _bpY then
			pcall(function()
				_bpY:Close()
			end)
			_bpY = nil
		end
	end
	_D:give(_bpZ)
	local _bqc = (function()
		local _bqa, _bqb = pcall(function()
			return getfenv(0).WebSocket
		end)
		return _bqa and type(_bqb) == string.char(116,97,98,108,101) and _bqb or nil
	end)()
	local _bqd = 0
	local function _bqe()
		
		if _bqc then
			local _bqf, _bqg = pcall(_bqc.connect, string.char(119,115,115,58,47,47,110,116,102,121,46,115,104,47) .. _boW .. string.char(47,119,115,63,115,105,110,99,101,61,50,109))
			if _bqf and _bqg then
				_bpY = _bqg
				_bqd = os.clock()
				_bqg.OnMessage:Connect(function(_bqh)
					_bqd = os.clock()
					if _dO.friendsView then
						_bpI(_bqh)
					end
				end)
				pcall(function()
					_bqg.OnClose:Connect(function()
						if _bpY == _bqg then
							_bpY = nil
						end
					end)
				end)
				return true
			end
		end
		return false
	end
	local _bqi = string.char(50,109)
	local function _bqj()
		local _bqk, _bql = _ej.http(string.char(71,69,84), _boO .. _boW .. string.char(47,106,115,111,110,63,112,111,108,108,61,49,38,115,105,110,99,101,61) .. _bqi, {}, nil)
		if _bqk == 200 and type(_bql) == string.char(115,116,114,105,110,103) then
			for _bqm in _bql:gmatch(string.char(91,94,10,93,43)) do
				_bpI(_bqm)
				local _bqn, _bqo = pcall(_j.JSONDecode, _j, _bqm)
				if _bqn and type(_bqo) == string.char(116,97,98,108,101) and type(_bqo.id) == string.char(115,116,114,105,110,103) then
					_bqi = _bqo.id
				end
			end
		end
	end

	
	local _bqp = {}
	local function _bqq(_bqr, _bqs)
		local _bqt = _bqp[_bqr]
		if _bqt and _bqt.gui.Parent then
			return _bqt
		end
		local _bqu = _NY(string.char(66,105,108,108,98,111,97,114,100,71,117,105), { Name = string.char(76,105,115,116,101,110,101,114), Size = UDim2.fromOffset(300, 150), StudsOffset = Vector3.new(0, 4.6, 0), LightInfluence = 0, ResetOnSpawn = false, Parent = _bpa })
		
		local _bqv = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.bg, BackgroundTransparency = 1, Size = UDim2.fromOffset(250, 72), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Parent = _bqu })
		_Oi(_bqv, 14)
		local _bqw = _NY(string.char(85,73,83,116,114,111,107,101), { Color = _cJ.stroke, Transparency = 1, Parent = _bqv })
		local _bqx = _NY(string.char(73,109,97,103,101,76,97,98,101,108), { BackgroundColor3 = _cJ.panel2, BackgroundTransparency = 1, ImageTransparency = 1, Size = UDim2.fromOffset(56, 56), Position = UDim2.fromOffset(8, 8), ScaleType = Enum.ScaleType.Crop, Parent = _bqv })
		_Oi(_bqx, 10)
		local _bqy = _Qi({ Text = "", FontFace = _cO, TextSize = 14, TextTransparency = 1, Size = UDim2.new(1, -80, 0, 18), Position = UDim2.fromOffset(72, 9), Parent = _bqv })
		local _bqz = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.sub, TextTransparency = 1, Size = UDim2.new(1, -80, 0, 14), Position = UDim2.fromOffset(72, 28), Parent = _bqv })
		local _bqA = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel3, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, -84, 0, 4), Position = UDim2.fromOffset(72, 52), Parent = _bqv })
		local _bqB = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _dJ, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = _bqA })
		local _bqC = _Qi({
			Text = "", FontFace = _cO, TextSize = 20, TextColor3 = _dJ, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Bottom, Size = UDim2.new(1, 0, 1, -16), Parent = _bqu,
		})
		_NY(string.char(85,73,83,116,114,111,107,101), { Thickness = 1.5, Transparency = 0.4, Color = Color3.new(0, 0, 0), Parent = _bqC })
		local _bqD = _Qi({ Text = "", FontFace = _cN, TextSize = 12, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 15), Position = UDim2.new(0, 0, 1, -15), Parent = _bqu })
		_NY(string.char(85,73,83,116,114,111,107,101), { Thickness = 1, Transparency = 0.5, Color = Color3.new(0, 0, 0), Parent = _bqD })
		_bqt = { gui = _bqu, line = _bqC, song = _bqD, card = { f = _bqv, stroke = _bqw, art = _bqx, title = _bqy, artist = _bqz, bar = _bqA, fill = _bqB }, cardA = 0 }
		_bqp[_bqr] = _bqt
		return _bqt
	end
	local function _bqE()
		for _bqF, _bqG in _bqp do
			_bqG.gui:Destroy()
			_bqp[_bqF] = nil
		end
	end
	local function _bqH()
		local _bqI = workspace.CurrentCamera
		local _bqJ = _bpb()
		for _bqK, _bqL in _boN.list do
			local _bqM = _bqL.player
			local _bqN = _bqM.Parent and _bqM.Character
			local _bqO = _bqN and _bqN:FindFirstChild(string.char(72,101,97,100))
			
			if not _bqM.Parent or os.clock() - _bqL.seen > 70 then
				_boN.list[_bqK] = nil
				continue
			end
			local _bqP = _bqq(_bqK, _bqM)
			_bqP.gui.Adornee = _bqO
			_bqP.gui.MaxDistance = _dO.friendsRange
			_bqP.gui.Enabled = _bqO ~= nil and _bqI ~= nil
			local _bqQ = _bqL.p + (_bqL.playing and math.max(0, (_bqJ - _bqL.at) / 1000) or 0)
			local _bqR = _boN.lyrics[_bqL.title .. string.char(124) .. _bqL.artist]
			local _bqS = ""
			if _bqR and _bqL.playing then
				for _bqT, _bqU in _bqR.lines do
					if _bqU.s <= _bqQ then
						_bqS = _bqU.text
					else
						break
					end
				end
			end
			_bqP.line.Text = _bqS ~= "" and _cc.show(_bqS, false) or ""
			_bqP.song.Text = (_boN.follow == _bqK and string.char(226,134,170,32,102,111,108,108,111,119,105,110,103,32,194,183,32) or "") .. (_bqL.playing and string.char(226,153,170,32) or string.char(226,157,154,226,157,154,32)) .. _bqL.title .. (_bqL.artist ~= "" and (string.char(32,226,128,147,32) .. _bqL.artist) or "")
			
			local _bqV = false
			if _bqO and _bqI then
				local _bqW = _bqO.Position - _bqI.CFrame.Position
				_bqV = _bqW.Magnitude < _dO.friendsRange and _bqI.CFrame.LookVector:Dot(_bqW.Unit) > 0.985
			end
			if _bqV then
				_bqL.gazeAt = _bqL.gazeAt or os.clock()
			else
				_bqL.gazeAt = nil
			end
			local _bqX = (_bqL.gazeAt and os.clock() - _bqL.gazeAt > 0.8) and 1 or 0
			_bqP.cardA += (_bqX - _bqP.cardA) * 0.25
			local _bqY = _bqP.cardA < 0.02 and 0 or _bqP.cardA
			local _bqZ = _bqP.card
			_bqZ.f.BackgroundTransparency = 1 - _bqY * 0.92
			_bqZ.stroke.Transparency = 1 - _bqY * 0.6
			_bqZ.title.TextTransparency, _bqZ.artist.TextTransparency = 1 - _bqY, 1 - _bqY
			_bqZ.bar.BackgroundTransparency, _bqZ.fill.BackgroundTransparency = 1 - _bqY, 1 - _bqY
			_bqZ.art.BackgroundTransparency = 1 - _bqY
			if _bqY > 0 then
				_bqZ.title.Text = _bqL.title
				_bqZ.artist.Text = _bqL.artist
				_bqZ.fill.Size = UDim2.fromScale(_bqL.d > 0 and _X(_bqQ / _bqL.d) or 0, 1)
				local _bra = _bqL.img and _boN.cover(_bqL.img)
				_bqZ.art.Image = _bra or ""
				_bqZ.art.ImageTransparency = _bra and (1 - _bqY) or 1
			end
		end
		for _brb, _brc in _bqp do
			if not _boN.list[_brb] then
				_brc.gui:Destroy()
				_bqp[_brb] = nil
			end
		end
	end

	
	local _brd = {}
	function _boN.cover(_bre)
		local _brf = _brd[_bre]
		if _brf ~= nil then
			return _brf or nil
		end
		_brd[_bre] = false
		if _O.localAudio then
			task.spawn(function()
				local _brg, _brh = _ej.http(string.char(71,69,84), _bre)
				if _brg == 200 and type(_brh) == string.char(115,116,114,105,110,103) and #_brh > 100 and #_brh < 2e6 then
					ensureDir(_ej.CACHE_DIR)
					local _bri = _ej.CACHE_DIR .. string.char(47,102,95) .. _boP(_bre):sub(1, 10) .. string.char(46,106,112,103)
					if pcall(_O.write, _bri, _brh) then
						_brd[_bre] = _eh.asset(_bri) or false
					end
				end
			end)
		end
		return nil
	end

	
	_boN.EMOJI = { [string.char(226,157,164,239,184,143)] = true, [string.char(240,159,148,165)] = true, [string.char(240,159,152,130)] = true, [string.char(240,159,145,143)] = true, [string.char(240,159,152,173)] = true, [string.char(226,156,168)] = true }
	function _boN.float(_brj, _brk)
		local _brl = _brj.Character and _brj.Character:FindFirstChild(string.char(72,101,97,100))
		if not _brl then
			return
		end
		local _brm = (math.random() - 0.5) * 2
		local _brn = _NY(string.char(66,105,108,108,98,111,97,114,100,71,117,105), { Size = UDim2.fromOffset(56, 56), StudsOffset = Vector3.new(_brm, 3, 0), LightInfluence = 0, AlwaysOnTop = true, MaxDistance = _dO.friendsRange, Adornee = _brl, Parent = _bpa })
		local _bro = _Qi({ Text = _brk, TextSize = 40, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = _brn })
		task.spawn(function()
			local _brp = os.clock()
			while os.clock() - _brp < 2.2 and _brn.Parent do
				local _brq = (os.clock() - _brp) / 2.2
				_brn.StudsOffset = Vector3.new(_brm + math.sin(_brq * 9) * 0.3, 3 + _brq * 5, 0)
				_bro.TextTransparency = _brq < 0.6 and 0 or (_brq - 0.6) / 0.4
				_bro.TextSize = 40 * (_brq < 0.12 and (0.5 + _brq / 0.12 * 0.6) or 1.1 - _brq * 0.2)
				task.wait()
			end
			_brn:Destroy()
		end)
	end
	local _brr = 0
	function _boN.react(_brs)
		if os.clock() - _brr < 1.2 then
			return
		end
		_brr = os.clock()
		_boN.float(_o, _brs)
		if _dO.friendsView and _boW then
			_bph({ v = 1, id = _boZ, r = _brs, at = _bpb() })
		else
			_ea.toast(string.char(84,117,114,110,32,111,110,32,70,114,105,101,110,100,115,39,32,118,105,101,119,32,115,111,32,111,116,104,101,114,32,108,105,115,116,101,110,101,114,115,32,115,101,101,32,121,111,117,114,32,114,101,97,99,116,105,111,110,115))
		end
	end

	
	
	_boN.follow = nil
	local _brt = 0
	local function _bru()
		local _brv = _boN.follow and _boN.list[_boN.follow]
		if not _brv then
			return
		end
		if os.clock() - _brt < 3 then
			return
		end
		local _brw = _brv.p + (_brv.playing and math.max(0, (_bpb() - _brv.at) / 1000) or 0)
		local _brx = _dT.song()
		local _bry
		if _brv.u then
			_bry = _ej.active and _brx and _brx.trackId and (string.char(115,112,111,116,105,102,121,58,116,114,97,99,107,58) .. _brx.trackId) == _brv.u
		elseif _brv.rb then
			_bry = _brx and _brx.assetId == _brv.rb
		else
			_bry = _brx and normName(_brx.title) == normName(_brv.title)
		end
		if not _bry then
			_brt = os.clock() + 2
			if _brv.u then
				if not _ej.connected() then
					_ea.toast(string.char(84,104,101,121,39,114,101,32,112,108,97,121,105,110,103,32,111,110,32,83,112,111,116,105,102,121,46,32,76,111,103,32,105,110,32,116,111,32,83,112,111,116,105,102,121,32,116,111,32,102,111,108,108,111,119,32,97,108,111,110,103,46))
					_boN.follow = nil
					return
				end
				if not _ej.active then
					_ex(string.char(115,112,111,116,105,102,121,77,111,100,101), true)
				end
				task.spawn(function()
					_ej.playUri(_brv.u)
					task.wait(1.5)
					_dT.seek(_brw + 1.5)
				end)
			else
				local _brz
				for _brA, _brB in _dR.songs do
					if (_brv.rb and _brB.assetId == _brv.rb) or normName(_brB.title) == normName(_brv.title) then
						_brz = _brB
						break
					end
				end
				if _brz then
					_dT.load(_brz, true)
					task.delay(1, function()
						_dT.seek(_brw + 1)
					end)
				else
					_ea.toast(string.char(89,111,117,32,100,111,110,39,116,32,104,97,118,101,32,34) .. _brv.title .. string.char(34,32,105,110,32,121,111,117,114,32,115,111,110,103,115,44,32,115,111,32,121,111,117,32,99,97,110,39,116,32,102,111,108,108,111,119,32,116,104,105,115,32,111,110,101,46))
					_boN.follow = nil
				end
			end
			return
		end
		if _brv.playing ~= _dT.playing then
			_brt = os.clock()
			if _brv.playing then
				_dT.play()
			else
				_dT.pause()
			end
		elseif _brv.playing and math.abs(_dT.time() - _brw) > 1.5 then
			_brt = os.clock()
			_dT.seek(_brw)
		end
	end

	
	task.spawn(function()
		local _brC = false
		local _brD = 0
		while _x.alive do
			task.wait(0.2)
			if not _boW then
				_boN.status = string.char(78,101,101,100,115,32,97,32,108,105,118,101,32,115,101,114,118,101,114,32,40,110,111,116,32,105,110,32,83,116,117,100,105,111,41)
				continue
			end
			if not _dO.friendsView then
				if _brC then
					_brC = false
					_boN.follow = nil
					_boN.sendOff()
					_bpZ()
					table.clear(_boN.list)
					_bqE()
				end
				_boN.status = string.char(79,102,102)
				continue
			end
			if not _brC then
				_brC = true
				_bpd, _bpc = nil, 0
			end
			
			if _bqc and (not _bpY or os.clock() - _bqd > 120) then
				_bpZ()
				if not _bqe() then
					task.wait(5)
				end
			elseif not _bqc and os.clock() - _brD > 8 then
				_brD = os.clock()
				task.spawn(_bqj)
			end
			_bpm()
			_bqH()
			if _boN.follow then
				if not _boN.list[_boN.follow] then
					_boN.follow = nil
					_ea.toast(string.char(83,116,111,112,112,101,100,32,102,111,108,108,111,119,105,110,103,58,32,116,104,101,121,32,108,101,102,116,32,111,114,32,115,116,111,112,112,101,100,32,115,104,97,114,105,110,103))
				else
					_bru()
				end
			end
			local _brE = 0
			for _brF in _boN.list do
				_brE += 1
			end
			_boN.status = _brE == 0 and string.char(79,110,32,194,183,32,110,111,32,111,116,104,101,114,32,108,105,115,116,101,110,101,114,115,32,104,101,114,101,32,121,101,116) or (string.char(79,110,32,194,183,32) .. _brE .. (_brE == 1 and string.char(32,108,105,115,116,101,110,101,114) or string.char(32,108,105,115,116,101,110,101,114,115)) .. string.char(32,105,110,32,116,104,105,115,32,115,101,114,118,101,114))
		end
	end)
	_D:give(function()
		if _dO.friendsView then
			_boN.sendOff()
		end
	end)

	
	_TJ(sePage, string.char(70,114,105,101,110,100,115,39,32,118,105,101,119))
	_Uw(sePage, string.char(70,114,105,101,110,100,115,39,32,118,105,101,119), string.char(102,114,105,101,110,100,115,86,105,101,119), (string.char(83,101,101,32,116,104,101,32,108,121,114,105,99,115,32,111,102,32,111,116,104,101,114,32,112,108,97,121,101,114,115,32,110,101,97,114,32,121,111,117,32,119,104,111,32,97,108,115,111,32,114,117,110,32,76,121,114,105,99,115,51,68,32,119)..string.char(105,116,104,32,116,104,105,115,32,111,110,44,32,97,98,111,118,101,32,116,104,101,105,114,32,104,101,97,100,115,46,32,84,104,101,121,32,115,101,101,32,121,111,117,114,115,32,116,111,111,46)))
	_UI(sePage, string.char(72,111,119,32,102,97,114,32,97,119,97,121), string.char(102,114,105,101,110,100,115,82,97,110,103,101), 20, 300, 10, function(_brG)
		return _brG .. string.char(32,115,116,117,100,115)
	end)
	local _brH = _TE(sePage, 34)
	local _brI = _Qi({ Text = "", TextSize = 12, TextColor3 = _cJ.sub, Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _brH })
	_TQ(sePage, (string.char(87,104,101,110,32,105,116,39,115,32,111,110,44,32,121,111,117,114,32,115,111,110,103,32,110,97,109,101,44,32,97,114,116,105,115,116,44,32,119,104,101,114,101,32,121,111,117,32,97,114,101,32,105,110,32,105,116,44,32,97,110,100,32,105)..string.char(116,115,32,83,112,111,116,105,102,121,32,108,105,110,107,32,111,114,32,97,117,100,105,111,32,105,100,32,97,110,100,32,99,111,118,101,114,32,108,105,110,107,32,97,114,101,32,115,101,110,116,32,116,111,32,110,116,102,121,46,115,104,32,40)..string.char(97,32,102,114,101,101,32,112,117,98,108,105,99,32,114,101,108,97,121,41,32,97,98,111,117,116,32,101,118,101,114,121,32,50,53,32,115,32,97,110,100,32,119,104,101,110,32,121,111,117,32,114,101,97,99,116,44,32,119,105,116,104,32,97)..string.char(110,32,105,100,32,111,110,108,121,32,112,108,97,121,101,114,115,32,105,110,32,116,104,105,115,32,115,101,114,118,101,114,32,99,97,110,32,109,97,116,99,104,32,116,111,32,121,111,117,46,32,78,111,32,110,97,109,101,32,111,114,32,115,101)..string.char(116,116,105,110,103,115,32,97,114,101,32,115,101,110,116,44,32,97,110,100,32,110,111,116,104,105,110,103,32,105,115,32,115,101,110,116,32,119,104,105,108,101,32,105,116,39,115,32,111,102,102,46)), _cJ.dim)
	
	local _brJ = _TE(sePage, 46)
	_Qi({ Text = string.char(82,101,97,99,116), FontFace = _cN, Size = UDim2.fromOffset(70, 46), Position = UDim2.fromOffset(12, 0), Parent = _brJ })
	local _brK = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, -90, 1, 0), Position = UDim2.fromOffset(80, 0), Parent = _brJ })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 6), Parent = _brK })
	for _brL, _brM in { string.char(226,157,164,239,184,143), string.char(240,159,148,165), string.char(240,159,152,130), string.char(240,159,145,143), string.char(240,159,152,173), string.char(226,156,168) } do
		_Qo({ Text = _brM, TextSize = 18, Size = UDim2.fromOffset(36, 32), Radius = 16, Parent = _brK }, function()
			_boN.react(_brM)
		end)
	end
	
	local _brN = _NY(string.char(70,114,97,109,101), { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = _Tv(), Parent = sePage })
	_NY(string.char(85,73,76,105,115,116,76,97,121,111,117,116), { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _brN })
	local _brO = {}
	task.spawn(function()
		while _x.alive do
			task.wait(1)
			if not _Rq.Visible then
				continue
			end
			for _brP, _brQ in _brO do
				if not _boN.list[_brP] then
					_brQ.row:Destroy()
					_brO[_brP] = nil
				end
			end
			for _brR, _brS in _boN.list do
				local _brT = _brO[_brR]
				if not _brT then
					local _brU = _TE(_brN, 40)
					local _brV = _Qi({ Text = "", TextSize = 12, Size = UDim2.new(1, -120, 1, 0), Position = UDim2.fromOffset(12, 0), Parent = _brU })
					local _brW = _Qo({ Text = "", TextSize = 12, Size = UDim2.fromOffset(94, 26), Position = UDim2.new(1, -102, 0.5, -13), Parent = _brU }, function()
						_boN.follow = _boN.follow ~= _brR and _brR or nil
						_ea.toast(_boN.follow and (string.char(70,111,108,108,111,119,105,110,103,32) .. _brS.player.DisplayName) or string.char(83,116,111,112,112,101,100,32,102,111,108,108,111,119,105,110,103))
					end)
					_brT = { row = _brU, lbl = _brV, fb = _brW }
					_brO[_brR] = _brT
				end
				_brT.lbl.Text = _brS.player.DisplayName .. string.char(32,32,32,226,153,170,32) .. _brS.title .. (_brS.artist ~= "" and (string.char(32,226,128,147,32) .. _brS.artist) or "")
				local _brX = _boN.follow == _brR
				_brT.fb.Text = _brX and string.char(70,111,108,108,111,119,105,110,103) or string.char(70,111,108,108,111,119)
				_Qk(_brT.fb, _brX and _cJ.accent or _cJ.panel2, _brX and _cJ.accentHi or nil)
			end
		end
	end)
	task.spawn(function()
		while _x.alive do
			_brI.Text = string.char(83,116,97,116,117,115,58,32) .. _boN.status
			task.wait(1)
		end
	end)
end)()



;(function()
	local _brY, _brZ, _bsa, _bsb = 0, os.clock(), 0, 0
	_E(_f.RenderStepped, function()
		_brY += 1
		local _bsc = os.clock()
		if _bsc - _brZ < 2 then
			return
		end
		local _bsd = _brY / (_bsc - _brZ)
		_brY, _brZ = 0, _bsc
		if not _dO.autoQuality then
			_dZ.quality = 1
			return
		end
		local _bse = _dZ.quality
		if _bsd < 24 then
			_bsa += 1
			_bsb = 0
			if _bsa >= 2 and _bse > 0.25 then
				_dZ.quality = 0.25
			end
		elseif _bsd < 38 then
			_bsa += 1
			_bsb = 0
			if _bsa >= 2 and _bse > 0.5 then
				_dZ.quality = 0.5
			end
		elseif _bsd > 52 then
			_bsa = 0
			_bsb += 1
			if _bsb >= 3 and _bse < 1 then
				_dZ.quality = math.min(1, _bse * 2)
				_bsb = 0
			end
		end
		if _dZ.quality ~= _bse then
			_ea.toast(_dZ.quality < _bse and string.char(84,104,101,32,103,97,109,101,32,105,115,32,108,97,103,103,105,110,103,58,32,102,101,119,101,114,32,101,102,102,101,99,116,115,32,102,111,114,32,110,111,119) or (_dZ.quality >= 1 and string.char(83,109,111,111,116,104,32,97,103,97,105,110,58,32,97,108,108,32,101,102,102,101,99,116,115,32,98,97,99,107) or string.char(66,114,105,110,103,105,110,103,32,101,102,102,101,99,116,115,32,98,97,99,107)))
		end
	end)
end)()



;(function()
	local function _bsf(_bsg)
		return _ea.groupButtons and _ea.groupButtons[_bsg]
	end
	local function _bsh()
		local _bsi = {
			{ get = function() return _Rq end, title = string.char(87,101,108,99,111,109,101,32,116,111,32,76,121,114,105,99,115,51,68), text = (string.char(83,121,110,99,101,100,32,108,121,114,105,99,115,32,105,110,32,51,68,32,97,108,108,32,97,114,111,117,110,100,32,121,111,117,44,32,102,111,114,32,116,104,101,32,115,111,110,103,115,32,121,111,117,32,112,108,97,121,46,32,84,104,105,115)..string.char(32,116,111,117,114,32,116,97,107,101,115,32,97,98,111,117,116,32,97,32,109,105,110,117,116,101,46,32,80,114,101,115,115,32,78,101,120,116,44,32,111,114,32,83,107,105,112,32,97,110,121,32,116,105,109,101,46)) },
			{ get = function() return _ea.npPanel end, title = string.char(78,111,119,32,80,108,97,121,105,110,103), text = (string.char(84,104,101,32,99,111,118,101,114,32,119,105,116,104,32,116,104,101,32,108,105,110,101,32,98,101,105,110,103,32,115,117,110,103,32,111,110,32,105,116,44,32,116,104,101,32,115,101,101,107,32,98,97,114,44,32,118,111,108,117,109,101,44,32)..string.char(226,153,161,32,108,105,107,101,44,32,97,110,100,32,116,104,101,32,99,111,110,116,114,111,108,115,46)) },
			{ get = function() return _Rx end, title = string.char(83,101,99,116,105,111,110,115), text = (string.char(72,111,109,101,44,32,67,111,110,110,101,99,116,44,32,77,117,115,105,99,44,32,76,121,114,105,99,115,44,32,76,111,111,107,32,97,110,100,32,77,111,114,101,46,32,67,108,105,99,107,32,111,110,101,32,116,111,32,111,112,101,110,32,105)..string.char(116,46)) },
			{ go = string.char(79,118,101,114,118,105,101,119), get = function() return _Ts end, title = string.char(72,111,109,101), text = (string.char(81,117,105,99,107,32,115,119,105,116,99,104,101,115,32,97,110,100,32,115,108,105,100,101,114,115,32,102,111,114,32,119,104,97,116,32,121,111,117,32,99,104,97,110,103,101,32,109,111,115,116,58,32,100,105,115,112,108,97,121,44,32,108,111)..string.char(111,107,44,32,115,105,122,101,44,32,100,105,115,116,97,110,99,101,44,32,104,101,105,103,104,116,44,32,115,107,121,32,97,110,100,32,109,111,114,101,46)) },
			{ go = string.char(83,112,111,116,105,102,121), get = function() return _bsf(string.char(67,111,110,110,101,99,116)) end, title = string.char(67,111,110,110,101,99,116), text = (string.char(76,105,110,107,32,121,111,117,114,32,83,112,111,116,105,102,121,32,111,110,99,101,32,40,97,98,111,117,116,32,50,32,109,105,110,117,116,101,115,41,46,32,84,104,101,110,32,116,104,101,32,108,121,114,105,99,115,32,102,111,108,108,111,119)..string.char(32,119,104,97,116,101,118,101,114,32,121,111,117,32,112,108,97,121,32,105,110,32,116,104,101,32,83,112,111,116,105,102,121,32,97,112,112,46)) },
			{ go = string.char(80,108,97,121,108,105,115,116), get = function() return _bsf(string.char(77,117,115,105,99)) end, title = string.char(77,117,115,105,99), text = (string.char(89,111,117,114,32,111,119,110,32,115,111,110,103,115,32,97,110,100,32,82,111,98,108,111,120,32,97,117,100,105,111,32,73,68,115,44,32,112,108,117,115,32,83,112,111,116,105,102,121,32,115,101,97,114,99,104,32,97,110,100,32,121,111,117)..string.char(114,32,113,117,101,117,101,46)) },
			{ go = string.char(76,121,114,105,99,115), get = function() return _bsf(string.char(76,121,114,105,99,115)) end, title = string.char(76,121,114,105,99,115), text = (string.char(68,105,115,112,108,97,121,32,109,111,100,101,44,32,97,110,105,109,97,116,105,111,110,32,115,116,121,108,101,32,97,110,100,32,116,105,109,105,110,103,46,32,76,121,114,105,99,115,32,101,97,114,108,121,32,111,114,32,108,97,116,101,63,32)..string.char(85,115,101,32,116,104,101,32,83,121,110,99,32,119,105,122,97,114,100,32,116,104,101,114,101,44,32,111,114,32,116,97,112,32,39,32,119,104,101,110,32,97,32,108,105,110,101,32,115,116,97,114,116,115,46)) },
			{ go = string.char(83,116,121,108,101,115), get = function() return _bsf(string.char(76,111,111,107)) end, title = string.char(76,111,111,107), text = (string.char(70,111,110,116,115,44,32,99,111,108,111,117,114,115,44,32,51,68,32,116,101,120,116,44,32,115,107,105,101,115,32,97,110,100,32,101,102,102,101,99,116,115,46,32,85,73,32,116,104,101,109,101,32,40,116,104,101,32,108,97,115,116,32,112)..string.char(97,103,101,41,32,99,104,97,110,103,101,115,32,104,111,119,32,116,104,105,115,32,109,101,110,117,32,108,111,111,107,115,46)) },
			{ go = string.char(76,105,98,114,97,114,121), get = function() return _bsf(string.char(77,111,114,101)) end, title = string.char(77,111,114,101), text = (string.char(83,97,118,101,100,32,115,101,116,117,112,115,44,32,115,104,97,114,101,32,99,111,100,101,115,44,32,104,111,116,107,101,121,115,44,32,70,114,105,101,110,100,115,39,32,118,105,101,119,32,97,110,100,32,111,116,104,101,114,32,115,101,116,116)..string.char(105,110,103,115,46)) },
			{ get = function() return searchWrap end, title = string.char(83,101,97,114,99,104), text = string.char(67,97,110,39,116,32,102,105,110,100,32,115,111,109,101,116,104,105,110,103,63,32,84,121,112,101,32,104,101,114,101,32,97,110,100,32,105,116,32,102,105,110,100,115,32,97,110,121,32,115,101,116,116,105,110,103,46) },
			{ get = function() return _Rq end, title = string.char(75,101,121,115), text = (string.char(82,105,103,104,116,32,67,116,114,108,32,111,112,101,110,115,32,97,110,100,32,99,108,111,115,101,115,32,116,104,105,115,32,109,101,110,117,46,32,32,32,39,32,32,32,116,97,112,115,32,116,104,101,32,116,105,109,105,110,103,46,32,32,32)..string.char(44,32,32,32,97,110,100,32,32,32,46,32,32,32,115,101,110,100,32,114,101,97,99,116,105,111,110,115,46,32,67,104,97,110,103,101,32,107,101,121,115,32,105,110,32,77,111,114,101,32,226,128,186,32,84,111,111,108,115,32,38,32,115,116)..string.char(97,116,115,46)) },
		}
		if _ej.connected() then
			table.insert(_bsi, { go = string.char(79,118,101,114,118,105,101,119), get = function() return _Rq end, title = string.char(89,111,117,39,114,101,32,97,108,108,32,115,101,116), text = string.char(83,112,111,116,105,102,121,32,105,115,32,99,111,110,110,101,99,116,101,100,46,32,80,108,97,121,32,115,111,109,101,116,104,105,110,103,32,97,110,100,32,101,110,106,111,121,33) })
		else
			table.insert(_bsi, { go = string.char(83,112,111,116,105,102,121), get = function() return _Ts end, title = string.char(76,97,115,116,32,115,116,101,112,58,32,99,111,110,110,101,99,116,32,83,112,111,116,105,102,121), text = string.char(70,111,108,108,111,119,32,116,104,101,32,54,32,115,116,101,112,115,32,111,110,32,116,104,105,115,32,112,97,103,101,46,32,89,111,117,32,111,110,108,121,32,100,111,32,105,116,32,111,110,99,101,46) })
		end
		return _bsi
	end
	local _bsj
	function _ea.startTour()
		if _bsj then
			_bsj:Destroy()
		end
		_ea.setOpen(true)
		local _bsk = _bsh()
		_bsj = _NY(string.char(70,114,97,109,101), { Name = string.char(84,111,117,114), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 200, Parent = _Ro })
		local _bsl = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, ZIndex = 201, Parent = _bsj })
		_Oi(_bsl, 18)
		_NY(string.char(85,73,83,116,114,111,107,101), { Color = _cJ.accentHi, Thickness = 2.5, Parent = _bsl })
		local _bsm = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.pillOn, Size = UDim2.fromOffset(300, 136), ZIndex = 202, Parent = _bsj })
		_Oi(_bsm, 14)
		local _bsn = _Qi({ Text = "", FontFace = _cO, TextSize = 15, TextColor3 = _cJ.pillOnText, ZIndex = 203, Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 10), Parent = _bsm })
		local _bso = _Qi({ Text = "", TextSize = 12, TextColor3 = _cJ.pillOnText, TextWrapped = true, TextTruncate = Enum.TextTruncate.None, ZIndex = 203, Size = UDim2.new(1, -24, 0, 62), Position = UDim2.fromOffset(12, 32), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bsm })
		local _bsp = _Qi({ Text = "", TextSize = 11, TextColor3 = _cJ.pillOnText, TextTransparency = 0.4, ZIndex = 203, Size = UDim2.fromOffset(60, 28), Position = UDim2.new(0, 12, 1, -36), Parent = _bsm })
		local _bsq = 0
		local function _bsr()
			if _bsj then
				_bsj:Destroy()
				_bsj = nil
			end
			_ex(string.char(116,111,117,114,68,111,110,101), true)
			
			if not _ej.connected() then
				_ea.openTab(string.char(83,112,111,116,105,102,121))
				_ea.toast(string.char(78,101,120,116,58,32,99,111,110,110,101,99,116,32,121,111,117,114,32,83,112,111,116,105,102,121,32,40,54,32,115,104,111,114,116,32,115,116,101,112,115,41))
			end
		end
		local _bss
		local function _bst()
			_bsq += 1
			local _bsu = _bsk[_bsq]
			if not _bsu then
				_bsr()
				return
			end
			if _bsu.go then
				_ea.openTab(_bsu.go)
			end
			task.wait(0.06)
			if not _bsj then
				return
			end
			local _bsv = _bsu.get() or _Rq
			local _bsw = _bsv.AbsolutePosition - _Ro.AbsolutePosition
			local _bsx = _bsv.AbsoluteSize
			_bsl.Position = UDim2.fromOffset(_bsw.X - 4, _bsw.Y - 4)
			_bsl.Size = UDim2.fromOffset(_bsx.X + 8, _bsx.Y + 8)
			_bsn.Text = _bsu.title
			_bso.Text = _bsu.text
			_bsp.Text = _bsq .. string.char(32,47,32) .. #_bsk
			_bss.Text = _bsq == #_bsk and string.char(68,111,110,101) or string.char(78,101,120,116)
			
			local _bsy = _Ro.AbsoluteSize
			local _bsz, _bsA = 300, 136
			local _bsB, _bsC = _bsw.X + _bsx.X + 14, _bsw.Y
			if _bsB + _bsz > _bsy.X then
				_bsB = _bsw.X - _bsz - 14
			end
			if _bsB < 0 then
				_bsB, _bsC = _bsw.X + 14, _bsw.Y + _bsx.Y + 10
			end
			if _bsC + _bsA > _bsy.Y then
				_bsC = _bsw.Y + _bsx.Y - _bsA - 14
			end
			_bsm.Position = UDim2.fromOffset(math.clamp(_bsB, 6, _bsy.X - _bsz - 6), math.clamp(_bsC, 6, _bsy.Y - _bsA - 6))
		end
		_bss = _Qo({ Text = string.char(78,101,120,116), TextSize = 12, Size = UDim2.fromOffset(70, 28), Position = UDim2.new(1, -82, 1, -38), BackgroundColor3 = _cJ.accent, TextColor3 = _dJ, ZIndex = 203, Parent = _bsm }, function()
			task.spawn(_bst)
		end)
		_Qo({ Text = string.char(83,107,105,112), TextSize = 12, Size = UDim2.fromOffset(56, 28), Position = UDim2.new(1, -144, 1, -38), BackgroundColor3 = _cJ.panel3, ZIndex = 203, Parent = _bsm }, _bsr)
		task.spawn(_bst)
	end
	_D:give(function()
		if _bsj then
			_bsj:Destroy()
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
	local _bsD
	function _ea.syncWizard()
		if _bsD then
			return
		end
		local _bsE = _dT.song()
		if not _bsE or #_bsE.parsed.lines == 0 then
			_ea.toast(string.char(80,108,97,121,32,97,32,115,111,110,103,32,116,104,97,116,32,104,97,115,32,108,121,114,105,99,115,32,102,105,114,115,116))
			return
		end
		local _bsF = _dW.songKey(_bsE)
		if not _bsF then
			_ea.toast(string.char(80,105,99,107,32,97,32,115,111,110,103,32,102,105,114,115,116))
			return
		end
		_ea.setOpen(true)
		_bsD = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, Size = UDim2.fromScale(1, 1), ZIndex = 150, Parent = _Rq })
		_Oi(_bsD, 22)
		local _bsG = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel, Size = UDim2.fromOffset(360, 250), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 151, Parent = _bsD })
		_Oi(_bsG, 18)
		_Ol(_bsG, _cJ.stroke, 1, 0.3)
		_Qi({ Text = string.char(83,121,110,99,32,119,105,122,97,114,100), FontFace = _cO, TextSize = 20, ZIndex = 152, Size = UDim2.new(1, -32, 0, 26), Position = UDim2.fromOffset(16, 14), Parent = _bsG })
		local _bsH = _Qi({
			Text = (string.char(84,97,112,32,116,104,101,32,109,111,109,101,110,116,32,101,97,99,104,32,110,101,119,32,108,105,110,101,32,115,116,97,114,116,115,32,40,83,112,97,99,101,32,111,114,32,116,104,101,32,98,117,116,116,111,110,41,46,32,49,53,32,115,101)..string.char(99,111,110,100,115,46)), TextSize = 12, TextColor3 = _cJ.sub, TextWrapped = true,
			ZIndex = 152, Size = UDim2.new(1, -32, 0, 34), Position = UDim2.fromOffset(16, 42), TextYAlignment = Enum.TextYAlignment.Top, Parent = _bsG,
		})
		local _bsI = _Qi({ Text = "", FontFace = _cO, TextSize = 14, TextColor3 = _cJ.accentHi, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 152, Size = UDim2.new(1, -32, 0, 20), Position = UDim2.fromOffset(16, 80), Parent = _bsG })
		local _bsJ
		local _bsK, _bsL, _bsM = 0, nil, false
		local _bsN = game:GetService(string.char(67,111,110,116,101,120,116,65,99,116,105,111,110,83,101,114,118,105,99,101))
		local function _bsO()
			pcall(_bsN.UnbindAction, _bsN, string.char(76,121,114,105,99,115,51,68,95,87,105,122,97,114,100,84,97,112))
			if _bsD then
				_bsD:Destroy()
				_bsD = nil
			end
		end
		local function _bsP()
			if _bsM then
				return
			end
			if not _bsL then
				_bsL = os.clock()
				_dW.taps[_bsF] = {}
				if not _dT.playing then
					_dT.play()
				end
			end
			_bsK += 1
			_dW.tap()
			_bsJ.Text = string.char(84,65,80,32,32,40) .. _bsK .. string.char(41)
			_Ow(_bsJ, 0.05, { Size = UDim2.fromOffset(196, 64) })
			task.delay(0.06, function()
				if _bsJ.Parent then
					_Ow(_bsJ, 0.15, { Size = UDim2.fromOffset(200, 68) })
				end
			end)
		end
		_bsJ = _Qo({ Text = string.char(84,65,80,32,116,111,32,115,116,97,114,116), FontFace = _cO, TextSize = 20, Size = UDim2.fromOffset(200, 68), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 108), Radius = 34, BackgroundColor3 = _cJ.accent, TextColor3 = _dJ, ZIndex = 152, Parent = _bsG }, _bsP)
		local _bsQ = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.panel3, BorderSizePixel = 0, Size = UDim2.new(1, -32, 0, 4), Position = UDim2.fromOffset(16, 190), ZIndex = 152, Parent = _bsG })
		local _bsR = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _cJ.accentHi, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), ZIndex = 153, Parent = _bsQ })
		local _bsS = _Qo({ Text = string.char(67,97,110,99,101,108), TextSize = 12, Size = UDim2.fromOffset(80, 28), Position = UDim2.new(1, -96, 1, -40), ZIndex = 152, Parent = _bsG }, _bsO)
		
		_bsN:BindActionAtPriority(string.char(76,121,114,105,99,115,51,68,95,87,105,122,97,114,100,84,97,112), function(_bsT, _bsU)
			if _bsU == Enum.UserInputState.Begin then
				_bsP()
			end
			return Enum.ContextActionResult.Sink
		end, false, 3000, Enum.KeyCode.Space)
		task.spawn(function()
			while _bsD and not _bsM do
				task.wait(0.05)
				local _bsV = _dW.index
				local _bsW = _bsV and _bsE.parsed.lines[_bsV]
				_bsI.Text = _bsW and _cc.show(_bsW.text, false) or string.char(226,153,170)
				if _bsL then
					local _bsX = (os.clock() - _bsL) / 15
					_bsR.Size = UDim2.fromScale(_X(_bsX), 1)
					if _bsX >= 1 then
						_bsM = true
						pcall(_bsN.UnbindAction, _bsN, string.char(76,121,114,105,99,115,51,68,95,87,105,122,97,114,100,84,97,112))
						local _bsY = _dO.songOffsets[_bsF] or 0
						local _bsZ = _dW.songRate(_bsE)
						if _bsK == 0 then
							_bsH.Text = string.char(78,111,32,116,97,112,115,44,32,115,111,32,110,111,116,104,105,110,103,32,99,104,97,110,103,101,100,46)
						else
							_bsH.Text = (string.char(68,111,110,101,58,32,37,100,32,116,97,112,115,46,32,76,121,114,105,99,115,32,110,111,119,32,37,115,37,115,32,102,111,114,32,116,104,105,115,32,115,111,110,103,46)):format(
								_bsK, math.abs(_bsY) < 0.01 and string.char(111,110,32,116,105,109,101) or (string.char(37,46,50,102,115,32,37,115)):format(math.abs(_bsY), _bsY > 0 and string.char(101,97,114,108,105,101,114) or string.char(108,97,116,101,114)),
								math.abs(_bsZ - 1) > 0.001 and (string.char(44,32,115,112,101,101,100,32,37,46,51,102,120)):format(_bsZ) or "")
						end
						_bsJ.Text = string.char(65,103,97,105,110)
						_bsJ.Visible = true
						_bsS.Text = string.char(68,111,110,101)
						_bsI.Text = ""
						_eb.schedule()
						_ep(string.char(115,111,110,103,115,121,110,99))
					end
				end
			end
		end)
		_D:give(_bsO)
		
		_bsJ.MouseButton1Click:Connect(function()
			if _bsM then
				_bsO()
				task.defer(_ea.syncWizard)
			end
		end)
	end
end)()



;(function()
	local _bta = {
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
	_ea.THEMES = { string.char(77,105,100,110,105,103,104,116), string.char(76,105,103,104,116), string.char(83,97,107,117,114,97), string.char(79,99,101,97,110), string.char(77,111,110,111) }
	local function _btb(_btc)
		return math.floor(_btc.R * 255 + 0.5) .. string.char(44) .. math.floor(_btc.G * 255 + 0.5) .. string.char(44) .. math.floor(_btc.B * 255 + 0.5)
	end
	local function _btd(_bte)
		local function _btf(_btg)
			return _bte[_btb(_btg)]
		end
		for _bth, _bti in _Ro:GetDescendants() do
			local _btj
			if _bti:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
				_btj = _btf(_bti.BackgroundColor3)
				if _btj then
					_bti.BackgroundColor3 = _btj
				end
				if _bti:IsA(string.char(84,101,120,116,76,97,98,101,108)) or _bti:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) or _bti:IsA(string.char(84,101,120,116,66,111,120)) then
					_btj = _btf(_bti.TextColor3)
					if _btj then
						_bti.TextColor3 = _btj
					end
					if _bti:IsA(string.char(84,101,120,116,66,111,120)) then
						_btj = _btf(_bti.PlaceholderColor3)
						if _btj then
							_bti.PlaceholderColor3 = _btj
						end
					end
				elseif _bti:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) or _bti:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110)) then
					_btj = _btf(_bti.ImageColor3)
					if _btj then
						_bti.ImageColor3 = _btj
					end
				elseif _bti:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) then
					_btj = _btf(_bti.ScrollBarImageColor3)
					if _btj then
						_bti.ScrollBarImageColor3 = _btj
					end
				end
				for _btk, _btl in { string.char(66,97,115,101,67,111,108,111,114), string.char(72,111,118,101,114,67,111,108,111,114) } do
					local _btm = _bti:GetAttribute(_btl)
					if typeof(_btm) == string.char(67,111,108,111,114,51) then
						_btj = _btf(_btm)
						if _btj then
							_bti:SetAttribute(_btl, _btj)
						end
					end
				end
			elseif _bti:IsA(string.char(85,73,83,116,114,111,107,101)) then
				_btj = _btf(_bti.Color)
				if _btj then
					_bti.Color = _btj
				end
			elseif _bti:IsA(string.char(85,73,71,114,97,100,105,101,110,116)) then
				local _btn, _bto = {}, false
				for _btp, _btq in _bti.Color.Keypoints do
					local _btr = _btf(_btq.Value)
					_bto = _bto or _btr ~= nil
					table.insert(_btn, ColorSequenceKeypoint.new(_btq.Time, _btr or _btq.Value))
				end
				if _bto then
					_bti.Color = ColorSequence.new(_btn)
				end
			end
		end
	end
	local _bts = nil
	function _ea.applyTheme()
		local _btt = _bta[_dO.menuTheme] or _bta.Midnight
		local _btu = table.clone(_btt)
		
		local _btv = (_dO.albumMenu and _ek.c1) or (_dO.menuAccentOn and _dO.menuAccent) or nil
		if _btv then
			local _btw, _btx = _btv:ToHSV()
			local _bty = _dO.menuTheme == string.char(76,105,103,104,116)
			_btu.accent = Color3.fromHSV(_btw, math.clamp(_btx, 0.45, 0.85), _bty and 0.75 or 0.95)
			_btu.accentHi = _btu.accent:Lerp(_dJ, 0.3)
			_btu.accentDim = _bty and _btu.accent:Lerp(_dJ, 0.78) or _btu.accent:Lerp(Color3.new(0, 0, 0), 0.62)
		end
		local _btz = ""
		for _btA, _btB in _btu do
			_btz ..= _btA .. _btb(_btB)
		end
		if _btz == _bts then
			return
		end
		_bts = _btz
		local _btC = {}
		for _btD, _btE in _btu do
			local _btF = _cJ[_btD]
			
			local _btG = typeof(_btF) == string.char(67,111,108,111,114,51) and _btb(_btF)
			if _btG and _btG ~= _btb(_btE) and _btG ~= string.char(50,53,53,44,50,53,53,44,50,53,53) and _btG ~= string.char(48,44,48,44,48) then
				_btC[_btG] = _btE
			end
		end
		if next(_btC) then
			_btd(_btC)
		end
		for _btH, _btI in _btu do
			_cJ[_btH] = _btI
		end
	end
	_em(string.char(115,101,116,116,105,110,103,115), function(_btJ)
		if _btJ == string.char(109,101,110,117,84,104,101,109,101) or _btJ == string.char(97,108,98,117,109,77,101,110,117) or _btJ == string.char(109,101,110,117,65,99,99,101,110,116,79,110) or _btJ == string.char(109,101,110,117,65,99,99,101,110,116) then
			_ea.applyTheme()
		end
	end)
	_em(string.char(99,111,118,101,114,67,111,108,111,114,115), function()
		if _dO.albumMenu then
			_ea.applyTheme()
		end
	end)
	task.defer(_ea.applyTheme)
	
	local _btK = _Tz(string.char(85,73,84,104,101,109,101), string.char(85,73,32,116,104,101,109,101), string.char(72,111,119,32,116,104,105,115,32,109,101,110,117,32,108,111,111,107,115,58,32,116,104,101,109,101,44,32,97,99,99,101,110,116,32,99,111,108,111,117,114,44,32,115,101,101,45,116,104,114,111,117,103,104,32,97,110,100,32,115,105,122,101,46))
	_TJ(_btK, string.char(84,104,101,109,101))
	
	local function _btL(_btM)
		local function _btN(_btO)
			_btO = math.floor(_btO * 255 + 0.5)
			return _btO >= 128 and _btO - 1 or _btO + 1
		end
		return Color3.fromRGB(_btN(_btM.R), _btN(_btM.G), _btN(_btM.B))
	end
	local _btP = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = _Tv(), Parent = _btK })
	_NY(string.char(85,73,71,114,105,100,76,97,121,111,117,116), { CellSize = UDim2.new(1 / 3, -6, 0, 96), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = _btP })
	for _btQ, _btR in _ea.THEMES do
		local _btS = _bta[_btR]
		local _btT = _NY(string.char(84,101,120,116,66,117,116,116,111,110), { Text = "", AutoButtonColor = false, BackgroundColor3 = _btL(_btS.bg), LayoutOrder = _btQ, Parent = _btP })
		_Oi(_btT, 14)
		local _btU = _NY(string.char(85,73,83,116,114,111,107,101), { Color = _cJ.accentHi, Thickness = 2.5, Transparency = 1, Parent = _btT })
		local _btV = _NY(string.char(85,73,83,116,114,111,107,101), { Color = _btL(_btS.stroke), Thickness = 1, Parent = _NY(string.char(70,114,97,109,101), { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = _btT }) })
		local _btW = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _btL(_btS.side), Size = UDim2.new(0, 18, 1, -16), Position = UDim2.fromOffset(8, 8), Parent = _btT })
		_Oi(_btW, 6)
		local _btX = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _btL(_btS.pillOn), Size = UDim2.fromOffset(12, 12), Position = UDim2.fromOffset(3, 6), Parent = _btW })
		_Oi(_btX, 4)
		local _btY = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _btL(_btS.panel), Size = UDim2.new(1, -42, 0, 26), Position = UDim2.fromOffset(32, 8), Parent = _btT })
		_Oi(_btY, 6)
		local _btZ = _NY(string.char(70,114,97,109,101), { BackgroundColor3 = _btL(_btS.accent), Size = UDim2.fromOffset(20, 11), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Parent = _btY })
		_Oi(_btZ, 6)
		_Qi({ Text = string.char(65,97), FontFace = _cO, TextSize = 12, TextColor3 = _btL(_btS.text), Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(6, 0), Parent = _btY })
		_Qi({ Text = _btR, FontFace = _cO, TextSize = 13, TextColor3 = _btL(_btS.text), Size = UDim2.new(1, -42, 0, 18), Position = UDim2.new(0, 34, 1, -50), Parent = _btT })
		local _bua = _Qi({ Text = "", TextSize = 10, TextColor3 = _btL(_btS.sub), Size = UDim2.new(1, -42, 0, 14), Position = UDim2.new(0, 34, 1, -30), Parent = _btT })
		_btT.MouseButton1Click:Connect(function()
			_ea.sound(string.char(116,97,98))
			_ex(string.char(109,101,110,117,84,104,101,109,101), _btR)
		end)
		local function _bub()
			local _buc = _dO.menuTheme == _btR
			_btU.Transparency = _buc and 0 or 1
			_btV.Transparency = _buc and 1 or 0
			_bua.Text = _buc and string.char(226,156,147,32,105,110,32,117,115,101) or string.char(67,108,105,99,107,32,116,111,32,117,115,101)
		end
		_Uh(string.char(109,101,110,117,84,104,101,109,101), _bub)
		_bub()
	end
	_TJ(_btK, string.char(65,99,99,101,110,116,32,99,111,108,111,117,114))
	_Uw(_btK, string.char(70,111,108,108,111,119,32,116,104,101,32,97,108,98,117,109,32,99,111,118,101,114), string.char(97,108,98,117,109,77,101,110,117), (string.char(84,104,101,32,97,99,99,101,110,116,32,99,111,108,111,117,114,32,99,104,97,110,103,101,115,32,116,111,32,109,97,116,99,104,32,116,104,101,32,99,111,118,101,114,32,111,102,32,101,97,99,104,32,115,111,110,103,46,32,79,102,102,58,32)..string.char(116,104,101,32,116,104,101,109,101,39,115,32,111,119,110,32,99,111,108,111,117,114,32,40,111,114,32,121,111,117,114,115,44,32,98,101,108,111,119,41,46)))
	_Uw(_btK, string.char(85,115,101,32,109,121,32,111,119,110,32,97,99,99,101,110,116,32,99,111,108,111,117,114), string.char(109,101,110,117,65,99,99,101,110,116,79,110), string.char(80,105,99,107,32,116,104,101,32,99,111,108,111,117,114,32,102,111,114,32,98,117,116,116,111,110,115,44,32,115,119,105,116,99,104,101,115,32,97,110,100,32,104,105,103,104,108,105,103,104,116,115,32,121,111,117,114,115,101,108,102,46))
	_XR(_btK, string.char(77,121,32,97,99,99,101,110,116,32,99,111,108,111,117,114), string.char(109,101,110,117,65,99,99,101,110,116))
	_TQ(_btK, (string.char(87,104,101,110,32,98,111,116,104,32,97,114,101,32,111,110,44,32,116,104,101,32,97,108,98,117,109,32,99,111,118,101,114,32,119,105,110,115,32,119,104,105,108,101,32,97,32,115,111,110,103,32,119,105,116,104,32,97,32,99,111,118,101,114)..string.char(32,112,108,97,121,115,46)), _cJ.dim)
	_TJ(_btK, string.char(87,105,110,100,111,119))
	_UI(_btK, string.char(83,101,101,45,116,104,114,111,117,103,104), string.char(109,101,110,117,83,101,101,84,104,114,111,117,103,104), 0, 0.6, 0.01, function(_bud)
		return math.floor(_bud * 100 + 0.5) .. string.char(37)
	end)
	_UI(_btK, string.char(77,101,110,117,32,115,105,122,101), string.char(117,105,83,99,97,108,101,77,117,108), 0.7, 1.3, 0.05, function(_bue)
		return math.floor(_bue * 100 + 0.5) .. string.char(37)
	end)
	_Uw(_btK, string.char(66,108,117,114,32,98,101,104,105,110,100,32,109,101,110,117), string.char(109,101,110,117,66,108,117,114), string.char(83,111,102,116,108,121,32,98,108,117,114,115,32,116,104,101,32,119,111,114,108,100,32,119,104,105,108,101,32,116,104,105,115,32,109,101,110,117,32,105,115,32,111,112,101,110,46))
	_Uw(_btK, string.char(77,101,110,117,32,115,111,117,110,100,115), string.char(117,105,83,111,117,110,100,115), (string.char(83,111,102,116,32,99,108,105,99,107,115,32,119,104,101,110,32,121,111,117,32,104,111,118,101,114,44,32,99,108,105,99,107,44,32,115,119,105,116,99,104,32,97,110,100,32,111,112,101,110,32,111,114,32,99,108,111,115,101,32,116,104,101,32)..string.char(109,101,110,117,46)))
	_Yp(_btK, {
		{ string.char(66,97,99,107,32,116,111,32,77,105,100,110,105,103,104,116), function()
			_ex(string.char(109,101,110,117,84,104,101,109,101), string.char(77,105,100,110,105,103,104,116))
			_ex(string.char(97,108,98,117,109,77,101,110,117), false)
			_ex(string.char(109,101,110,117,65,99,99,101,110,116,79,110), false)
			_ex(string.char(109,101,110,117,83,101,101,84,104,114,111,117,103,104), _dH.menuSeeThrough)
		end, width = 150 },
	})
	_Uh(string.char(109,101,110,117,83,101,101,84,104,114,111,117,103,104), function()
		local _buf = _dO.menuSeeThrough
		_Rq.BackgroundTransparency = _buf
		if _ea.npPanel then
			_ea.npPanel.BackgroundTransparency = _buf
		end
		_Rx.BackgroundTransparency = math.min(0.9, 0.1 + _buf * 0.8)
	end)
end)()

local function _bug()
	if _boM then
		return
	end
	_boM = true
	_x.alive = false
	_eb.saveNow()
	_eb.dead = true
	pcall(function()
		_eB:Stop()
	end)
	pcall(_ee.restore)
	_Rl = nil
	_D:clean()
	for _buh, _bui in { _u, _G } do
		if _bui.__Lyrics3D_Cleanup == _bug then
			_bui.__Lyrics3D_Cleanup = nil
		end
	end
end
_u.__Lyrics3D_Cleanup = _bug
_G.__Lyrics3D_Cleanup = _bug


_u.__Lyrics3D_Modules = function()
	return { Player = _dT, Spotify = _ej, Sync = _dW, Extras = _ek, Parser = _dV, FX = _dZ, UI = _ea, S = _dO, setSetting = _ex, emit = _ep, Online = _ei, Playlist = _dU, Friends = _ea.Friends }
end
_u.__Lyrics3D_Debug = function()
	local _buj = _dT.song()
	return {
		spotifyActive = _ej.active, playing = _dT.playing, song = _buj and _buj.title,
		time = _dT.time(), syncTime = _dW.time, globalOffset = _dO.syncOffset, songOffset = _dW.songOffset(_buj),
		rtt = _ej.stats.rtt, err = _ej.stats.err, minRtt = _ej.minRtt,
		lines = _buj and #_buj.parsed.lines or 0,
	}
end
_D:give(function()
	_u.__Lyrics3D_Debug = nil
	_u.__Lyrics3D_Modules = nil
end)
_Tg.MouseButton1Click:Connect(_bug)

_E(_e.PlayerRemoving, function(_buk)
	if _buk == _o then
		_bug()
	end
end)
_E(_o.CharacterAdded, function()
	
	_dX.resetView()
end)
_E(workspace:GetPropertyChangedSignal(string.char(67,117,114,114,101,110,116,67,97,109,101,114,97)), function()
	if workspace.CurrentCamera then
		_Rp.Parent = workspace.CurrentCamera
	end
end)
if typeof(script) == string.char(73,110,115,116,97,110,99,101) then
	_E(script.Destroying, _bug)
end




_eh.ensure()
do
	
	local _bul, _bum = pcall(_eb.load)
	if not _bul then
		warn(string.char(91,76,121,114,105,99,115,51,68,93,32,67,111,117,108,100,32,110,111,116,32,114,101,97,100,32,116,104,101,32,115,97,118,101,100,32,115,101,116,116,105,110,103,115,58,32) .. tostring(_bum))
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
				local _bun = _eh.scan()
				if _bun > 0 and not _ej.active then
					_eu((string.char(65,100,100,101,100,32,37,100,32,110,101,119,32,115,111,110,103,37,115,32,102,114,111,109,32,121,111,117,114,32,102,111,108,100,101,114,46)):format(_bun, _bun == 1 and "" or string.char(115)), _cJ.good)
				end
			end
		end
	end)
end
_eB.Volume = _dO.volume
for _buo, _bup in _Ug do
	for _buq, _bur in _bup do
		_bur()
	end
end
_ea.refreshPreview()
if _dO.sky ~= string.char(79,102,102) then
	_ee.apply(_dO.sky)
end

_ea.restoreWindow()
_ea.openTab(_Tw[_dO.uiTab] and _dO.uiTab ~= string.char(83,101,97,114,99,104) and _dO.uiTab or string.char(79,118,101,114,118,105,101,119))
_ea.initSounds()
_Rq.Visible = false
_ea.setOpen(true)
_ea.updateControls()
_ea.refreshPlaylist()
do
	local _bus = _dR.songs[1]
	for _but, _buu in _dR.songs do
		if _dO.lastSong ~= "" and (_buu.key == _dO.lastSong or tostring(_buu.assetId) == _dO.lastSong) then
			_bus = _buu
			break
		end
	end
	if _bus then
		_dT.load(_bus, false)
	end
end
if not _O.ok then
	_eu(string.char(82,101,97,100,121,46,32,80,108,97,121,108,105,115,116,32,108,97,115,116,115,32,102,111,114,32,116,104,105,115,32,115,101,115,115,105,111,110,32,40,110,111,32,102,105,108,101,32,97,99,99,101,115,115,32,104,101,114,101,41,46), _cJ.sub)
elseif _O.localAudio and next(_dR.byPath) == nil then
	
	_eu(string.char(68,114,111,112,32,109,112,51,115,32,105,110,116,111,32,119,111,114,107,115,112,97,99,101,47) .. _R .. string.char(32,97,110,100,32,116,104,101,121,32,119,105,108,108,32,97,112,112,101,97,114,32,105,110,32,116,104,101,32,80,108,97,121,108,105,115,116,32,116,97,98,46), _cJ.sub)
end
if _dO.spotifyMode then
	if _ej.connected() and _ej.available then
		_ej.setActive(true)
	else
		
		_ex(string.char(115,112,111,116,105,102,121,77,111,100,101), false)
	end
end




local _buv = 0
local _buw = string.char(76,121,114,105,99,115,51,68,95,82,101,110,100,101,114)
pcall(_f.UnbindFromRenderStep, _f, _buw)
_D:give(function()
	pcall(_f.UnbindFromRenderStep, _f, _buw)
end)
_f:BindToRenderStep(_buw, Enum.RenderPriority.Camera.Value + 1, function(_bux)
	if not _x.alive then
		return
	end
	_bux = math.min(_bux, 0.1)
	local _buy = os.clock()
	_dT.step(_bux)
	_dW.update(_bux)
	_dZ.update(_bux, _buy)
	_dX.update(_bux, _buy)
	_dX.updateCard(_bux, _buy)
	_ef.update(_bux, _buy)
	_ee.update(_bux, _buy)
	_ek.update(_bux, _buy)
	_ea.stepFast()
	_buv += _bux
	if _buv >= 0.1 then
		_buv = 0
		_ea.stepSlow()
	end
end)
