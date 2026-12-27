-- Blue X Hub (Deobfuscated & Anti-Tamper Removed - Runnable Luau)
_G.ThemeID = _G.ThemeID or nil
if _G.AutoTranslate == nil then _G.AutoTranslate = false end
if _G.SaveConfig == nil then _G.SaveConfig = true end
local b = (getfenv and getfenv() or _ENV)
local K = unpack or table.unpack
local t = select
local _Z, B, _H = {}, {}, 0
local _FNS = {}
local function U()
  _H = _H + 1
  _Z[_H] = 1
  return _H
end
local function k(id)
  if id ~= nil and _Z[id] then
    _Z[id] = _Z[id] - 1
    if _Z[id] == 0 then
      _Z[id], B[id] = nil, nil
    end
  end
end
local function _p_gc(upvs)
  for idx = 1, #upvs do
    local id = upvs[idx]
    _Z[id] = (_Z[id] or 0) + 1
  end
  if newproxy then
    local prx = newproxy(true)
    local mt = getmetatable(prx)
    mt.__gc = function()
      for idx = 1, #upvs do
        k(upvs[idx])
      end
    end
    return prx
  end
end
local function _C(cid, upvs)
  local gc = _p_gc(upvs)
  return function(...)
    local _keep = gc
    return _FNS[cid]({...}, upvs)
  end
end

_FNS[0] = function(w, D)
  local V8 = {}
  local A, B8, C, D8, E, E8, H, H8, I, J, K8, M, N, O, P8, Q, R, S, W, X, Z8, a, b8, c, d, e, f, h, i, i8, j, k8, l, n, p, p8, r8, s8, t8, u, v8, w8, z
  local _pc = 3293
  while _pc do
    if _pc < 1754 then
      if _pc < 921 then
        if _pc < 470 then
          if _pc < 331 then
            if _pc == 24 then
              V8[7] = "Vector3"
              V8[4] = "Colosseum"
              V8[6] = b[V8[7]]
              V8[17] = -97.1
              V8[7] = "new"
              V8[8] = 150.3
              V8[27] = 1291.6
              V8[20] = 226.7
              V8[24] = 62.7
              V8[34] = 37.2
              V8[29] = 4378.6
              V8[16] = 134.3
              V8[5] = V8[6][V8[7]]
              V8[9] = -3010.7
              V8[18] = 100.4
              V8[35] = -1302.4
              V8[26] = 79.9
              V8[7] = -2134.6
              V8[6] = V8[5](V8[7], V8[8], V8[9])
              V8[31] = 860.9
              V8[5] = "Pirate Village"
              V8[9] = "Vector3"
              V8[8] = b[V8[9]]
              V8[19] = 4490.6
              V8[9] = "new"
              V8[23] = 1585.9
              V8[15] = 4112
              V8[39] = -347
              V8[7] = V8[8][V8[9]]
              V8[10] = 25.7
              V8[9] = -820
              V8[8] = V8[7](V8[9], V8[10], V8[15])
              V8[7] = "Jungle"
              V8[15] = "Vector3"
              V8[10] = b[V8[15]]
              V8[15] = "new"
              V8[25] = 8577
              V8[9] = V8[10][V8[15]]
              V8[15] = -1342
              V8[10] = V8[9](V8[15], V8[16], V8[17])
              V8[17] = "Vector3"
              V8[9] = "Desert"
              V8[16] = b[V8[17]]
              V8[21] = 2084.3
              V8[17] = "new"
              V8[33] = 4378
              V8[15] = V8[16][V8[17]]
              V8[17] = 1331.1
              V8[16] = V8[15](V8[17], V8[18], V8[19])
              V8[15] = "Started Marine"
              V8[19] = "Vector3"
              V8[18] = b[V8[19]]
              V8[19] = "new"
              V8[17] = V8[18][V8[19]]
              V8[19] = -3111.8
              V8[18] = V8[17](V8[19], V8[20], V8[21])
              V8[21] = "Vector3"
              V8[17] = "Middle Town"
              V8[20] = b[V8[21]]
              V8[21] = "new"
              V8[19] = V8[20][V8[21]]
              V8[30] = 161.7
              V8[21] = -688.9
              V8[22] = 13.4
              V8[20] = V8[19](V8[21], V8[22], V8[23])
              V8[23] = "Vector3"
              V8[19] = "Volcano"
              V8[22] = b[V8[23]]
              V8[32] = 240.5
              V8[23] = "new"
              V8[38] = 1092
              V8[21] = V8[22][V8[23]]
              V8[23] = -5512.9
              V8[22] = V8[21](V8[23], V8[24], V8[25])
              V8[25] = "Vector3"
              V8[24] = b[V8[25]]
              V8[28] = 429.2
              V8[21] = "Started Island"
              V8[25] = "new"
              V8[23] = V8[24][V8[25]]
              V8[25] = 1038.4
              V8[24] = V8[23](V8[25], V8[26], V8[27])
              V8[23] = "Fountain"
              V8[27] = "Vector3"
              V8[26] = b[V8[27]]
              V8[27] = "new"
              V8[25] = V8[26][V8[27]]
              V8[27] = 5423.1
              V8[26] = V8[25](V8[27], V8[28], V8[29])
              V8[29] = "Vector3"
              V8[28] = b[V8[29]]
              V8[25] = "Prison"
              V8[29] = "new"
              V8[37] = 2203
              V8[27] = V8[28][V8[29]]
              V8[29] = 5261.6
              V8[28] = V8[27](V8[29], V8[30], V8[31])
              V8[27] = "Marine Fortress"
              V8[31] = "Vector3"
              V8[30] = b[V8[31]]
              V8[31] = "new"
              V8[29] = V8[30][V8[31]]
              V8[31] = -5142.3
              V8[30] = V8[29](V8[31], V8[32], V8[33])
              V8[43] = -1926
              V8[33] = "Vector3"
              V8[29] = "Snow"
              V8[32] = b[V8[33]]
              V8[41] = 1819
              V8[42] = 8
              V8[36] = 5469
              V8[33] = "new"
              V8[31] = V8[32][V8[33]]
              V8[33] = 1401.6
              V8[32] = V8[31](V8[33], V8[34], V8[35])
              V8[35] = "Vector3"
              V8[34] = b[V8[35]]
              V8[31] = "Sky3"
              V8[35] = "new"
              V8[33] = V8[34][V8[35]]
              V8[35] = -6023
              V8[40] = 5
              V8[34] = V8[33](V8[35], V8[36], V8[37])
              V8[37] = "Vector3"
              V8[33] = "Sky3Exit"
              V8[36] = b[V8[37]]
              V8[37] = "new"
              V8[35] = V8[36][V8[37]]
              V8[37] = -4166
              V8[36] = V8[35](V8[37], V8[38], V8[39])
              V8[35] = "UnderWater"
              V8[39] = "Vector3"
              V8[38] = b[V8[39]]
              V8[39] = "new"
              V8[37] = V8[38][V8[39]]
              V8[39] = 61163
              V8[38] = V8[37](V8[39], V8[40], V8[41])
              V8[41] = "Vector3"
              V8[37] = "UnderwaterExit"
              V8[40] = b[V8[41]]
              V8[41] = "new"
              V8[39] = V8[40][V8[41]]
              V8[41] = 3864
              V8[40] = V8[39](V8[41], V8[42], V8[43])
              V8[2] = {[V8[4]]=V8[6];[V8[5]]=V8[8], [V8[7]]=V8[10], [V8[9]]=V8[16], [V8[15]]=V8[18];[V8[17]]=V8[20];[V8[19]]=V8[22];[V8[21]]=V8[24];[V8[23]]=V8[26];[V8[25]]=V8[28], [V8[27]]=V8[30], [V8[29]]=V8[32];[V8[31]]=V8[34], [V8[33]]=V8[36];[V8[35]]=V8[38];[V8[37]]=V8[40]}
              B[V8[3]] = V8[2]
              _pc = 583
            elseif _pc == 72 then
              z = "CurrentSea"
              h = b[z]
              z = "Dungeons"
              J = h==z
              if J then _pc = 1580 else _pc = 331 end
            elseif _pc == 99 then
              f = "readfile"
              Q = b[f]
              i = Q
              _pc = 2878
            elseif _pc == 156 then
              V8[77] = "Fountain City"
              V8[73] = "Sky Island 3"
              V8[65] = "Jungle"
              V8[79] = "Mob Island"
              V8[78] = "Shank Room"
              V8[72] = "Sky Island 2"
              V8[71] = "Sky Island 1"
              V8[67] = "Desert"
              V8[66] = "Pirate Village"
              V8[75] = "Magma Village"
              V8[62] = "WindMill"
              V8[76] = "Under Water Island"
              V8[74] = "Prison"
              V8[69] = "MarineFord"
              V8[63] = "Marine"
              V8[70] = "Colosseum"
              V8[64] = "Middle Town"
              V8[68] = "Snow Island"
              V8[61] = {V8[62], V8[63], V8[64];V8[65];V8[66];V8[67];V8[68];V8[69];V8[70], V8[71], V8[72];V8[73], V8[74], V8[75], V8[76];V8[77];V8[78];V8[79]}
              V8[62] = "IslandList"
              b[V8[62]] = V8[61]
              _pc = 418
            elseif _pc == 221 then
              V8[79] = "Name"
              V8[87] = "_G"
              V8[82] = "Đánh Tập Kích Hải Tặc"
              V8[81] = "Description"
              V8[86] = b[V8[87]]
              V8[87] = "Settings"
              V8[83] = "Default"
              V8[97] = "Water Fighter"
              V8[85] = V8[86][V8[87]]
              V8[80] = "Auto Farm Pirates Raid"
              V8[86] = "Piraid"
              V8[84] = V8[85][V8[86]]
              V8[86] = _C(231, {})
              V8[85] = "Callback"
              V8[96] = "Sea Soldier"
              V8[78] = {[V8[79]]=V8[80], [V8[81]]=V8[82], [V8[83]]=V8[84];[V8[85]]=V8[86]}
              V8[77] = "AddToggle"
              V8[77] = V8[70][V8[77]]
              V8[92] = "Ship Steward"
              V8[84] = "Snow Trooper"
              V8[81] = "Mercenary"
              V8[90] = "Ship Deckhand"
              V8[85] = "Winter Warrior"
              V8[82] = "Vampire"
              V8[80] = "Raider"
              V8[95] = "Snow Lurker"
              V8[86] = "Lab Subordinate"
              V8[93] = "Ship Officer"
              V8[87] = "Horned Warrior"
              V8[77] = V8[77](V8[70], V8[78])
              V8[88] = "Magma Ninja"
              V8[91] = "Ship Engineer"
              V8[79] = "Galley Captain"
              V8[78] = "Galley Pirate"
              V8[89] = "Lava Pirate"
              V8[83] = "Zombie"
              V8[94] = "Arctic Warrior"
              V8[77] = {V8[78], V8[79], V8[80], V8[81], V8[82], V8[83], V8[84];V8[85];V8[86];V8[87];V8[88];V8[89];V8[90], V8[91], V8[92], V8[93], V8[94], V8[95];V8[96], V8[97]}
              V8[79] = "spawn"
              V8[80] = _C(232, {})
              V8[78] = "MobPiratesRaid"
              b[V8[78]] = V8[77]
              V8[78] = b[V8[79]]
              V8[79] = V8[78](V8[80])
              _pc = 1754
            elseif _pc == 298 then
              V8[38] = "loadSettings"
              V8[36] = b[V8[38]]
              V8[38] = V8[36]()
              _pc = 2085
            elseif _pc == 321 then
              V8[89] = "Fishman Lord"
              V8[90] = "Wysper"
              V8[83] = "Mob Leader"
              V8[85] = "Warden"
              V8[93] = "Saber Expert"
              V8[86] = "Chief Warden"
              V8[94] = "The Saw"
              V8[82] = "Yeti"
              V8[91] = "Thunder God"
              V8[87] = "Swan"
              V8[81] = "Chef"
              V8[84] = "Vice Admiral"
              V8[80] = "The Gorilla King"
              V8[92] = "Cyborg"
              V8[88] = "Magma Admiral"
              V8[79] = {V8[80];V8[81], V8[82], V8[83], V8[84];V8[85];V8[86], V8[87], V8[88], V8[89];V8[90], V8[91];V8[92], V8[93];V8[94]}
              V8[80] = "tableBoss"
              b[V8[80]] = V8[79]
              _pc = 2903
            end
          else
            if _pc == 331 then
              A = "game"
              d = "Players"
              W = b[A]
              A = "GetService"
              A = W[A]
              A = A(W, d)
              W = "LocalPlayer"
              j = A[W]
              W = "Team"
              N = j[W]
              j = nil
              z = N==j
              if z then _pc = 2606 else _pc = 3002 end
            elseif _pc == 345 then
              Q = "seaText"
              a = "World1"
              p = true
              b[a] = p
              a = "Sea: 1"
              b[Q] = a
              _pc = 331
            elseif _pc == 373 then
              V8[6] = "World3"
              V8[5] = b[V8[6]]
              if V8[5] then _pc = 1459 else _pc = 583 end
            elseif _pc == 400 then
              V8[30] = _C(50, {})
              V8[33] = "game"
              V8[31] = "SendWebhook"
              b[V8[31]] = V8[30]
              V8[35] = "HttpGet"
              V8[37] = "ScriptFolder"
              V8[31] = "loadstring"
              V8[41] = 0
              V8[42] = 0
              V8[30] = b[V8[31]]
              V8[34] = "https://raw.githubusercontent.com/aoowkwjwj/Sksjai/refs/heads/main/Ui.luau"
              V8[32] = b[V8[33]]
              V8[35] = V8[32][V8[35]]
              V8[38] = "Script Blue X Blox Fruits"
              V8[33] = {V8[35](V8[32], V8[34])}
              V8[36] = "No Key"
              V8[31] = V8[30](K(V8[33]))
              V8[30] = V8[31]()
              V8[35] = "SubTitle"
              V8[31] = "MakeWindow"
              V8[34] = "Blue X Hub [NEW]"
              V8[40] = "Color3"
              V8[43] = "_G"
              V8[31] = V8[30][V8[31]]
              V8[33] = "Title"
              V8[32] = {[V8[33]]=V8[34];[V8[35]]=V8[36], [V8[37]]=V8[38]}
              V8[34] = "KeyCode"
              V8[31] = V8[31](V8[30], V8[32])
              V8[38] = "Enum"
              V8[37] = b[V8[38]]
              V8[38] = "KeyCode"
              V8[36] = V8[37][V8[38]]
              V8[37] = "LeftControl"
              V8[35] = V8[36][V8[37]]
              V8[32] = "NewMinimizer"
              V8[32] = V8[31][V8[32]]
              V8[33] = {[V8[34]]=V8[35]}
              V8[35] = "Image"
              V8[36] = "rbxassetid://80579379284759"
              V8[32] = V8[32](V8[31], V8[33])
              V8[39] = b[V8[40]]
              V8[40] = "fromRGB"
              V8[38] = V8[39][V8[40]]
              V8[33] = "CreateMobileMinimizer"
              V8[37] = "BackgroundColor3"
              V8[33] = V8[32][V8[33]]
              V8[40] = 0
              V8[39] = V8[38](V8[40], V8[41], V8[42])
              V8[34] = {[V8[35]]=V8[36], [V8[37]]=V8[39]}
              V8[33] = V8[33](V8[32], V8[34])
              V8[34] = "Config Blue X Hub"
              V8[39] = "playerUser"
              V8[35] = U()
              B[V8[35]] = V8[34]
              V8[36] = "BloxFruits_"
              V8[38] = b[V8[39]]
              V8[39] = "_Config.json"
              V8[37] = V8[38]..V8[39]
              V8[39] = "/"
              V8[34] = V8[36]..V8[37]
              V8[37] = B[V8[35]]
              V8[38] = V8[39]..V8[34]
              V8[36] = V8[37]..V8[38]
              V8[37] = U()
              B[V8[37]] = V8[36]
              V8[40] = O
              V8[38] = "_G"
              V8[36] = b[V8[38]]
              V8[38] = "Settings"
              V8[42] = b[V8[43]]
              V8[43] = "Settings"
              V8[41] = V8[42][V8[43]]
              V8[39] = V8[41]
              if V8[41] then _pc = 2955 else _pc = 2215 end
            elseif _pc == 418 then
              V8[67] = "Select Island"
              V8[72] = "IslandList"
              V8[69] = "Chọn Đảo"
              V8[70] = "Options"
              V8[71] = b[V8[72]]
              V8[87] = "STARCODEHEO"
              V8[68] = "Description"
              V8[66] = "Name"
              V8[72] = "Default"
              V8[76] = "_G"
              V8[75] = b[V8[76]]
              V8[76] = "Settings"
              V8[64] = "AddDropdown"
              V8[74] = V8[75][V8[76]]
              V8[75] = "Island"
              V8[73] = V8[74][V8[75]]
              V8[75] = _C(69, {})
              V8[74] = "Callback"
              V8[64] = V8[53][V8[64]]
              V8[65] = {[V8[66]]=V8[67];[V8[68]]=V8[69];[V8[70]]=V8[71], [V8[72]]=V8[73], [V8[74]]=V8[75]}
              V8[68] = "Description"
              V8[74] = "_G"
              V8[64] = V8[64](V8[53], V8[65])
              V8[69] = "Dịch Chuyển Đến Đảo"
              V8[66] = "Name"
              V8[67] = "Teleport To Island"
              V8[73] = b[V8[74]]
              V8[70] = "Default"
              V8[81] = "_G"
              V8[74] = "Settings"
              V8[72] = V8[73][V8[74]]
              V8[73] = "TpIsland"
              V8[71] = V8[72][V8[73]]
              V8[72] = "Callback"
              V8[73] = _C(70, {})
              V8[64] = "AddToggle"
              V8[65] = {[V8[66]]=V8[67];[V8[68]]=V8[69];[V8[70]]=V8[71], [V8[72]]=V8[73]}
              V8[64] = V8[53][V8[64]]
              V8[64] = V8[64](V8[53], V8[65])
              V8[83] = "FUDD10_V2"
              V8[65] = "spawn"
              V8[64] = b[V8[65]]
              V8[66] = _C(71, {V8[19]})
              V8[65] = V8[64](V8[66])
              V8[66] = "Defense"
              V8[64] = "AddSection"
              V8[67] = "Sword"
              V8[65] = "Stats & Code"
              V8[73] = "Options"
              V8[68] = "Gun"
              V8[71] = "MultiSelect"
              V8[78] = "_G"
              V8[64] = V8[53][V8[64]]
              V8[74] = "Default"
              V8[64] = V8[64](V8[53], V8[65])
              V8[85] = "MAGICBIS"
              V8[70] = "Chọn Stats"
              V8[69] = "Fruits"
              V8[65] = "Melee"
              V8[77] = b[V8[78]]
              V8[72] = true
              V8[64] = {V8[65];V8[66], V8[67], V8[68], V8[69]}
              V8[69] = "Description"
              V8[67] = "Name"
              V8[68] = "Select Stats"
              V8[78] = "Settings"
              V8[76] = V8[77][V8[78]]
              V8[77] = "SelectStats"
              V8[75] = V8[76][V8[77]]
              V8[76] = "Callback"
              V8[77] = _C(72, {})
              V8[65] = "AddDropdown"
              V8[66] = {[V8[67]]=V8[68];[V8[69]]=V8[70], [V8[71]]=V8[72];[V8[73]]=V8[64];[V8[74]]=V8[75], [V8[76]]=V8[77]}
              V8[75] = "Increment"
              V8[65] = V8[53][V8[65]]
              V8[72] = 1
              V8[84] = "SUB2FER999"
              V8[69] = "Description"
              V8[65] = V8[65](V8[53], V8[66])
              V8[70] = "Điểm Stats"
              V8[71] = "Min"
              V8[82] = "JCWK"
              V8[80] = b[V8[81]]
              V8[74] = 100
              V8[77] = "Default"
              V8[73] = "Max"
              V8[76] = 1
              V8[68] = "Point Stats"
              V8[67] = "Name"
              V8[65] = "AddSlider"
              V8[81] = "Settings"
              V8[79] = V8[80][V8[81]]
              V8[80] = "PointStats"
              V8[78] = V8[79][V8[80]]
              V8[79] = "Callback"
              V8[80] = _C(73, {})
              V8[66] = {[V8[67]]=V8[68], [V8[69]]=V8[70], [V8[71]]=V8[72], [V8[73]]=V8[74], [V8[75]]=V8[76];[V8[77]]=V8[78];[V8[79]]=V8[80]}
              V8[69] = "Description"
              V8[67] = "Name"
              V8[68] = "Auto Stats"
              V8[81] = "STRAWHATMAINE"
              V8[78] = "SUB2DAIGROCK"
              V8[70] = ""
              V8[71] = "Default"
              V8[65] = V8[53][V8[65]]
              V8[86] = "TY_FOR_WATCHING"
              V8[65] = V8[65](V8[53], V8[66])
              V8[75] = "_G"
              V8[74] = b[V8[75]]
              V8[75] = "Settings"
              V8[73] = V8[74][V8[75]]
              V8[74] = "AutoStats"
              V8[72] = V8[73][V8[74]]
              V8[73] = "Callback"
              V8[74] = _C(74, {})
              V8[65] = "AddToggle"
              V8[65] = V8[53][V8[65]]
              V8[66] = {[V8[67]]=V8[68];[V8[69]]=V8[70], [V8[71]]=V8[72];[V8[73]]=V8[74]}
              V8[65] = V8[65](V8[53], V8[66])
              V8[67] = _C(75, {j;r8})
              V8[77] = "NOOB_REFUND"
              V8[74] = "Sub2UncleKizaru"
              V8[76] = "SUB2GAMERROBOT_RESET1"
              V8[66] = "spawn"
              V8[80] = "TANTAIGAMIMG"
              V8[65] = b[V8[66]]
              V8[68] = "FUDD10"
              V8[69] = "BIGNEWS"
              V8[73] = "SUB2OFFICIALNOOBIE"
              V8[75] = "SUB2NOOBMASTER123"
              V8[79] = "AXIORE"
              V8[66] = V8[65](V8[67])
              V8[72] = "STRAWHATMAIME"
              V8[66] = "KITTGAMING"
              V8[71] = "SUB2GAMERROBOT_EXP1"
              V8[67] = "ENYU_IS_PRO"
              V8[70] = "THEGREATACE"
              V8[65] = {V8[66], V8[67], V8[68];V8[69];V8[70];V8[71], V8[72];V8[73];V8[74], V8[75], V8[76];V8[77], V8[78];V8[79];V8[80], V8[81], V8[82];V8[83];V8[84], V8[85], V8[86], V8[87]}
              V8[72] = "Options"
              V8[74] = "Default"
              V8[71] = true
              V8[68] = "Name"
              V8[66] = U()
              V8[69] = "Select Code"
              V8[76] = "Callback"
              V8[70] = "MultiSelect"
              B[V8[66]] = V8[65]
              V8[75] = {}
              V8[73] = B[V8[66]]
              V8[77] = _C(76, {})
              V8[65] = "AddDropdown"
              V8[67] = {[V8[68]]=V8[69];[V8[70]]=V8[71], [V8[72]]=V8[73], [V8[74]]=V8[75];[V8[76]]=V8[77]}
              V8[87] = "Hingoi"
              V8[68] = "Name"
              V8[65] = V8[53][V8[65]]
              V8[75] = _C(77, {V8[66]})
              V8[83] = "_G"
              V8[70] = "Debounce"
              V8[73] = _C(78, {})
              V8[65] = V8[65](V8[53], V8[67])
              V8[74] = "Callback"
              V8[72] = "Callback"
              V8[65] = "AddButton"
              V8[71] = .5
              V8[69] = "Redeem Code Select"
              V8[67] = {[V8[68]]=V8[69], [V8[70]]=V8[71];[V8[72]]=V8[73]}
              V8[76] = "_G"
              V8[68] = "Name"
              V8[65] = V8[53][V8[65]]
              V8[71] = ""
              V8[69] = "Redeem All Code"
              V8[73] = .5
              V8[70] = "Description"
              V8[72] = "Debounce"
              V8[65] = V8[65](V8[53], V8[67])
              V8[67] = {[V8[68]]=V8[69];[V8[70]]=V8[71];[V8[72]]=V8[73], [V8[74]]=V8[75]}
              V8[69] = "Remove Fog"
              V8[79] = "Default"
              V8[65] = "AddButton"
              V8[65] = V8[53][V8[65]]
              V8[65] = V8[65](V8[53], V8[67])
              V8[67] = "Other"
              V8[65] = "AddSection"
              V8[65] = V8[53][V8[65]]
              V8[70] = "Description"
              V8[65] = V8[65](V8[53], V8[67])
              V8[71] = "Xóa Sương Mù"
              V8[75] = b[V8[76]]
              V8[76] = "Settings"
              V8[68] = "Name"
              V8[65] = "AddToggle"
              V8[72] = "Default"
              V8[74] = V8[75][V8[76]]
              V8[75] = "Fogg"
              V8[73] = V8[74][V8[75]]
              V8[65] = V8[53][V8[65]]
              V8[74] = "Callback"
              V8[75] = _C(79, {})
              V8[67] = {[V8[68]]=V8[69];[V8[70]]=V8[71];[V8[72]]=V8[73], [V8[74]]=V8[75]}
              V8[69] = "Walk Water"
              V8[72] = "Default"
              V8[78] = 1
              V8[68] = "Name"
              V8[76] = "_G"
              V8[71] = "Đi Trên Nước"
              V8[65] = V8[65](V8[53], V8[67])
              V8[70] = "Description"
              V8[65] = "AddToggle"
              V8[75] = b[V8[76]]
              V8[76] = "Settings"
              V8[65] = V8[53][V8[65]]
              V8[74] = V8[75][V8[76]]
              V8[75] = "Water"
              V8[73] = V8[74][V8[75]]
              V8[75] = _C(80, {c})
              V8[74] = "Callback"
              V8[67] = {[V8[68]]=V8[69];[V8[70]]=V8[71];[V8[72]]=V8[73];[V8[74]]=V8[75]}
              V8[75] = "Max"
              V8[69] = "Cog"
              V8[73] = "Min"
              V8[68] = "Setting"
              V8[65] = V8[65](V8[53], V8[67])
              V8[65] = "MakeTab"
              V8[67] = {V8[68], V8[69]}
              V8[65] = V8[31][V8[65]]
              V8[71] = "Description"
              V8[76] = 300
              V8[72] = ""
              V8[68] = "Setting Farm"
              V8[74] = 140
              V8[77] = "Increment"
              V8[65] = V8[65](V8[31], V8[67])
              V8[69] = "Name"
              V8[67] = "AddSection"
              V8[70] = "Speed Tween"
              V8[67] = V8[65][V8[67]]
              V8[67] = V8[67](V8[65], V8[68])
              V8[82] = b[V8[83]]
              V8[83] = "Settings"
              V8[67] = "AddSlider"
              V8[81] = V8[82][V8[83]]
              V8[83] = "_G"
              V8[82] = "SpeedTween"
              V8[80] = V8[81][V8[82]]
              V8[81] = "Callback"
              V8[82] = _C(81, {})
              V8[68] = {[V8[69]]=V8[70], [V8[71]]=V8[72], [V8[73]]=V8[74], [V8[75]]=V8[76], [V8[77]]=V8[78];[V8[79]]=V8[80], [V8[81]]=V8[82]}
              V8[67] = V8[65][V8[67]]
              V8[70] = "Distance Farm"
              V8[76] = 50
              V8[74] = 3
              V8[77] = "Increment"
              V8[73] = "Min"
              V8[69] = "Name"
              V8[67] = V8[67](V8[65], V8[68])
              V8[75] = "Max"
              V8[82] = b[V8[83]]
              V8[79] = "Default"
              V8[78] = 1
              V8[72] = ""
              V8[83] = "Settings"
              V8[71] = "Description"
              V8[67] = "AddSlider"
              V8[81] = V8[82][V8[83]]
              V8[86] = "layandikit12"
              V8[82] = "DistanceFarm"
              V8[80] = V8[81][V8[82]]
              V8[81] = "Callback"
              V8[82] = _C(82, {})
              V8[67] = V8[65][V8[67]]
              V8[68] = {[V8[69]]=V8[70];[V8[71]]=V8[72], [V8[73]]=V8[74];[V8[75]]=V8[76];[V8[77]]=V8[78], [V8[79]]=V8[80];[V8[81]]=V8[82]}
              V8[70] = "Circle"
              V8[69] = "Horizontal"
              V8[79] = "_G"
              V8[80] = "_G"
              V8[73] = ""
              V8[67] = V8[67](V8[65], V8[68])
              V8[71] = "Below"
              V8[68] = "Above"
              V8[74] = "Options"
              V8[78] = b[V8[79]]
              V8[72] = "Description"
              V8[67] = {V8[68];V8[69];V8[70], V8[71]}
              V8[79] = "Settings"
              V8[70] = "Name"
              V8[71] = "Select Method Farm"
              V8[75] = "Default"
              V8[77] = V8[78][V8[79]]
              V8[78] = "MethodFarm"
              V8[68] = "AddDropdown"
              V8[76] = V8[77][V8[78]]
              V8[77] = "Callback"
              V8[78] = _C(83, {})
              V8[69] = {[V8[70]]=V8[71];[V8[72]]=V8[73], [V8[74]]=V8[67];[V8[75]]=V8[76];[V8[77]]=V8[78]}
              V8[72] = "Gun"
              V8[73] = "Description"
              V8[74] = "Chọn Vũ Khí"
              V8[71] = "Fruit"
              V8[68] = V8[65][V8[68]]
              V8[68] = V8[68](V8[65], V8[69])
              V8[70] = "Sword"
              V8[69] = "Melee"
              V8[75] = "Options"
              V8[76] = "Default"
              V8[79] = b[V8[80]]
              V8[68] = {V8[69], V8[70];V8[71], V8[72]}
              V8[81] = "Default"
              V8[69] = "AddDropdown"
              V8[71] = "Name"
              V8[72] = "Select Weapon"
              V8[80] = "Settings"
              V8[69] = V8[65][V8[69]]
              V8[78] = V8[79][V8[80]]
              V8[79] = "Weapon"
              V8[77] = V8[78][V8[79]]
              V8[79] = _C(84, {})
              V8[78] = "Callback"
              V8[70] = {[V8[71]]=V8[72];[V8[73]]=V8[74], [V8[75]]=V8[68];[V8[76]]=V8[77], [V8[78]]=V8[79]}
              V8[69] = V8[69](V8[65], V8[70])
              V8[70] = "_G"
              V8[74] = true
              V8[75] = "Callback"
              V8[69] = b[V8[70]]
              V8[71] = nil
              V8[70] = "SelectWeapon"
              V8[69][V8[70]] = V8[71]
              V8[71] = "task"
              V8[70] = b[V8[71]]
              V8[76] = _C(85, {})
              V8[71] = "spawn"
              V8[69] = V8[70][V8[71]]
              V8[72] = "Fast Attack & Fast Fruits"
              V8[71] = _C(86, {A})
              V8[79] = "_G"
              V8[70] = V8[69](V8[71])
              V8[69] = "AddToggle"
              V8[73] = "Default"
              V8[80] = 1
              V8[71] = "Name"
              V8[69] = V8[65][V8[69]]
              V8[70] = {[V8[71]]=V8[72], [V8[73]]=V8[74], [V8[75]]=V8[76]}
              V8[73] = "Description"
              V8[71] = "Name"
              V8[72] = "Bring Mob"
              V8[75] = "Default"
              V8[74] = "Gom Quái"
              V8[69] = V8[69](V8[65], V8[70])
              V8[78] = b[V8[79]]
              V8[79] = "Settings"
              V8[77] = V8[78][V8[79]]
              V8[78] = "BringMob"
              V8[76] = V8[77][V8[78]]
              V8[85] = "_G"
              V8[77] = "Callback"
              V8[78] = _C(87, {})
              V8[70] = {[V8[71]]=V8[72], [V8[73]]=V8[74];[V8[75]]=V8[76];[V8[77]]=V8[78]}
              V8[77] = "Max"
              V8[78] = 5000
              V8[69] = "AddToggle"
              V8[69] = V8[65][V8[69]]
              V8[76] = 1500
              V8[79] = "Increment"
              V8[69] = V8[69](V8[65], V8[70])
              V8[72] = "Distance Use Portal Teleport"
              V8[69] = "AddSlider"
              V8[74] = ""
              V8[73] = "Description"
              V8[84] = b[V8[85]]
              V8[85] = "Settings"
              V8[83] = V8[84][V8[85]]
              V8[75] = "Min"
              V8[71] = "Name"
              V8[84] = "DistanceUsePortalTp"
              V8[69] = V8[65][V8[69]]
              V8[82] = V8[83][V8[84]]
              V8[83] = "Callback"
              V8[84] = _C(88, {})
              V8[70] = {[V8[71]]=V8[72], [V8[73]]=V8[74], [V8[75]]=V8[76];[V8[77]]=V8[78];[V8[79]]=V8[80];[V8[81]]=V8[82], [V8[83]]=V8[84]}
              V8[75] = "Default"
              V8[79] = "_G"
              V8[71] = "Name"
              V8[72] = "Use Portal Teleport (Beta)"
              V8[69] = V8[69](V8[65], V8[70])
              V8[74] = ""
              V8[73] = "Description"
              V8[69] = "AddToggle"
              V8[78] = b[V8[79]]
              V8[79] = "Settings"
              V8[77] = V8[78][V8[79]]
              V8[78] = "UsePortalTp"
              V8[76] = V8[77][V8[78]]
              V8[69] = V8[65][V8[69]]
              V8[77] = "Callback"
              V8[78] = _C(89, {})
              V8[70] = {[V8[71]]=V8[72], [V8[73]]=V8[74];[V8[75]]=V8[76];[V8[77]]=V8[78]}
              V8[71] = "Name"
              V8[75] = "Default"
              V8[85] = "drip_mama"
              V8[69] = V8[69](V8[65], V8[70])
              V8[73] = "Description"
              V8[74] = "Bật Tộc V3"
              V8[72] = "Auto Active Race V3"
              V8[79] = "_G"
              V8[80] = "arlthmetic"
              V8[69] = "AddToggle"
              V8[82] = "Lunoven"
              V8[78] = b[V8[79]]
              V8[79] = "Settings"
              V8[77] = V8[78][V8[79]]
              V8[78] = "Active"
              V8[76] = V8[77][V8[78]]
              V8[77] = "Callback"
              V8[83] = "TheGreateAced"
              V8[78] = _C(90, {})
              V8[79] = "_G"
              V8[69] = V8[65][V8[69]]
              V8[70] = {[V8[71]]=V8[72], [V8[73]]=V8[74];[V8[75]]=V8[76];[V8[77]]=V8[78]}
              V8[73] = "Description"
              V8[74] = "Bật Tộc V4"
              V8[69] = V8[69](V8[65], V8[70])
              V8[70] = "spawn"
              V8[69] = b[V8[70]]
              V8[72] = "Auto Active Race V4"
              V8[71] = _C(91, {})
              V8[70] = V8[69](V8[71])
              V8[78] = b[V8[79]]
              V8[79] = "Settings"
              V8[69] = "AddToggle"
              V8[75] = "Default"
              V8[77] = V8[78][V8[79]]
              V8[78] = "ActiveV4"
              V8[69] = V8[65][V8[69]]
              V8[71] = "Name"
              V8[76] = V8[77][V8[78]]
              V8[77] = "Callback"
              V8[78] = _C(92, {})
              V8[70] = {[V8[71]]=V8[72];[V8[73]]=V8[74];[V8[75]]=V8[76];[V8[77]]=V8[78]}
              V8[69] = V8[69](V8[65], V8[70])
              V8[79] = "_G"
              V8[71] = _C(93, {d, C})
              V8[73] = "Description"
              V8[72] = "Hop Server After 30 Minutes"
              V8[70] = "spawn"
              V8[74] = "Đổi Server Sau 30 Phút"
              V8[69] = b[V8[70]]
              V8[84] = "rip_fud"
              V8[70] = V8[69](V8[71])
              V8[71] = "Name"
              V8[75] = "Default"
              V8[81] = "Death_King"
              V8[69] = "AddSection"
              V8[69] = V8[65][V8[69]]
              V8[70] = "Setting Misc"
              V8[69] = V8[69](V8[65], V8[70])
              V8[78] = b[V8[79]]
              V8[79] = "Settings"
              V8[77] = V8[78][V8[79]]
              V8[78] = "HopAfter"
              V8[76] = V8[77][V8[78]]
              V8[69] = "AddToggle"
              V8[78] = _C(94, {})
              V8[77] = "Callback"
              V8[69] = V8[65][V8[69]]
              V8[70] = {[V8[71]]=V8[72];[V8[73]]=V8[74], [V8[75]]=V8[76];[V8[77]]=V8[78]}
              V8[79] = "Azarth"
              V8[75] = "Daigrock"
              V8[69] = V8[69](V8[65], V8[70])
              V8[70] = "spawn"
              V8[71] = _C(95, {})
              V8[69] = b[V8[70]]
              V8[70] = V8[69](V8[71])
              V8[70] = "my_game43"
              V8[76] = "toilamvidamme"
              V8[71] = "rip_indra"
              V8[73] = "Polkster"
              V8[78] = "Uzoth"
              V8[72] = "Axiore"
              V8[74] = "wenlocktoad"
              V8[77] = "oofficialnoobie"
              V8[69] = {V8[70];V8[71];V8[72];V8[73], V8[74], V8[75], V8[76];V8[77];V8[78], V8[79], V8[80];V8[81];V8[82], V8[83], V8[84], V8[85];V8[86];V8[87]}
              V8[74] = "Description"
              V8[70] = "AdminName"
              V8[72] = "Name"
              V8[80] = "_G"
              V8[76] = "Default"
              V8[75] = "Đổi Server Nếu Admin Join"
              b[V8[70]] = V8[69]
              V8[73] = "Hop Server If Admin Join"
              V8[79] = b[V8[80]]
              V8[80] = "Settings"
              V8[78] = V8[79][V8[80]]
              V8[79] = "HopAdminJoin"
              V8[77] = V8[78][V8[79]]
              V8[70] = "AddToggle"
              V8[78] = "Callback"
              V8[79] = _C(96, {})
              V8[70] = V8[65][V8[70]]
              V8[71] = {[V8[72]]=V8[73], [V8[74]]=V8[75], [V8[76]]=V8[77], [V8[78]]=V8[79]}
              V8[70] = V8[70](V8[65], V8[71])
              V8[71] = "spawn"
              V8[72] = _C(97, {})
              V8[70] = b[V8[71]]
              V8[73] = ""
              V8[74] = "Auto Farm Max Level"
              V8[71] = V8[70](V8[72])
              V8[70] = "MakeTab"
              V8[81] = "_G"
              V8[72] = "Main Farm"
              V8[71] = {V8[72], V8[73]}
              V8[70] = V8[31][V8[70]]
              V8[70] = V8[70](V8[31], V8[71])
              V8[76] = "Cày Cấp"
              V8[73] = "Name"
              V8[72] = "Main Farm"
              V8[71] = "AddSection"
              V8[77] = "Default"
              V8[71] = V8[70][V8[71]]
              V8[71] = V8[71](V8[70], V8[72])
              V8[75] = "Description"
              V8[80] = b[V8[81]]
              V8[81] = "Settings"
              V8[79] = V8[80][V8[81]]
              V8[71] = "AddToggle"
              V8[80] = "StartFarmNek"
              V8[78] = V8[79][V8[80]]
              V8[80] = _C(98, {})
              V8[71] = V8[70][V8[71]]
              V8[79] = "Callback"
              V8[72] = {[V8[73]]=V8[74];[V8[75]]=V8[76];[V8[77]]=V8[78];[V8[79]]=V8[80]}
              V8[71] = V8[71](V8[70], V8[72])
              V8[72] = _C(99, {l;j, X})
              V8[71] = U()
              V8[83] = "_G"
              V8[76] = "Auto Farm Near Mob"
              V8[73] = _C(100, {l, j, X})
              B[V8[71]] = V8[72]
              V8[75] = _C(101, {V8[20]})
              V8[78] = "Cày Quái Gần"
              V8[72] = U()
              V8[79] = "Default"
              B[V8[72]] = V8[73]
              V8[74] = "spawn"
              V8[85] = "_G"
              V8[73] = b[V8[74]]
              V8[77] = "Description"
              V8[74] = V8[73](V8[75])
              V8[75] = _C(102, {V8[19];l, r8, V8[71]})
              V8[74] = "spawn"
              V8[73] = b[V8[74]]
              V8[74] = V8[73](V8[75])
              V8[75] = "Name"
              V8[82] = b[V8[83]]
              V8[83] = "Settings"
              V8[81] = V8[82][V8[83]]
              V8[82] = "NearMob"
              V8[80] = V8[81][V8[82]]
              V8[82] = _C(103, {})
              V8[73] = "AddToggle"
              V8[83] = "_G"
              V8[73] = V8[70][V8[73]]
              V8[81] = "Callback"
              V8[74] = {[V8[75]]=V8[76];[V8[77]]=V8[78];[V8[79]]=V8[80];[V8[81]]=V8[82]}
              V8[75] = _C(104, {l, X, V8[19], V8[72]})
              V8[73] = V8[73](V8[70], V8[74])
              V8[74] = "spawn"
              V8[76] = "Auto Farm Bone"
              V8[77] = "Description"
              V8[73] = b[V8[74]]
              V8[74] = V8[73](V8[75])
              V8[75] = "Name"
              V8[82] = b[V8[83]]
              V8[83] = "Settings"
              V8[81] = V8[82][V8[83]]
              V8[73] = "AddToggle"
              V8[79] = "Default"
              V8[78] = "Cày Xương"
              V8[82] = "StartBoneNek"
              V8[80] = V8[81][V8[82]]
              V8[82] = _C(105, {})
              V8[81] = "Callback"
              V8[74] = {[V8[75]]=V8[76];[V8[77]]=V8[78], [V8[79]]=V8[80], [V8[81]]=V8[82]}
              V8[77] = "Posessed Mummy"
              V8[73] = V8[70][V8[73]]
              V8[75] = "Living Zombie"
              V8[76] = "Demonic Soul"
              V8[78] = "Soul Reaper"
              V8[73] = V8[73](V8[70], V8[74])
              V8[74] = "Reborn Skeleton"
              V8[79] = "Default"
              V8[73] = {V8[74], V8[75];V8[76];V8[77], V8[78]}
              V8[74] = U()
              V8[83] = "_G"
              V8[76] = "CFrame"
              V8[87] = "_G"
              V8[77] = 172.13984680176
              B[V8[74]] = V8[73]
              V8[75] = b[V8[76]]
              V8[76] = "new"
              V8[78] = 6076.9858398438
              V8[73] = V8[75][V8[76]]
              V8[76] = -9517.6572265625
              V8[75] = V8[73](V8[76], V8[77], V8[78])
              V8[76] = "spawn"
              V8[77] = _C(106, {V8[19];l, V8[74];V8[71]})
              V8[73] = "BonePos"
              b[V8[73]] = V8[75]
              V8[73] = b[V8[76]]
              V8[78] = "Auto Random Bone"
              V8[76] = V8[73](V8[77])
              V8[77] = "Name"
              V8[82] = b[V8[83]]
              V8[83] = "Settings"
              V8[81] = V8[82][V8[83]]
              V8[82] = "RanBone"
              V8[80] = V8[81][V8[82]]
              V8[73] = "AddToggle"
              V8[73] = V8[70][V8[73]]
              V8[82] = _C(107, {})
              V8[81] = "Callback"
              V8[76] = {[V8[77]]=V8[78];[V8[79]]=V8[80];[V8[81]]=V8[82]}
              V8[73] = V8[73](V8[70], V8[76])
              V8[78] = "Auto Farm All Cake Island"
              V8[76] = "spawn"
              V8[77] = _C(108, {})
              V8[73] = b[V8[76]]
              V8[76] = V8[73](V8[77])
              V8[80] = "Cày Đảo Bánh"
              V8[81] = "Default"
              V8[84] = b[V8[85]]
              V8[79] = "Description"
              V8[77] = "Name"
              V8[73] = "AddToggle"
              V8[85] = "Settings"
              V8[83] = V8[84][V8[85]]
              V8[84] = "StartCakeNek"
              V8[73] = V8[70][V8[73]]
              V8[82] = V8[83][V8[84]]
              V8[84] = _C(109, {})
              V8[83] = "Callback"
              V8[76] = {[V8[77]]=V8[78];[V8[79]]=V8[80], [V8[81]]=V8[82], [V8[83]]=V8[84]}
              V8[79] = "Head Baker"
              V8[78] = "Baking Staff"
              V8[73] = V8[73](V8[70], V8[76])
              V8[80] = -12030.903320313
              V8[77] = "Cake Guard"
              V8[76] = "Cookie Crafter"
              V8[73] = {V8[76];V8[77], V8[78], V8[79]}
              V8[85] = "_G"
              V8[76] = U()
              V8[78] = "CFrame"
              B[V8[76]] = V8[73]
              V8[77] = b[V8[78]]
              V8[78] = "new"
              V8[79] = 37.833221435547
              V8[73] = V8[77][V8[78]]
              V8[81] = "Default"
              V8[78] = -2026.4782714844
              V8[77] = V8[73](V8[78], V8[79], V8[80])
              V8[73] = U()
              B[V8[73]] = V8[77]
              V8[78] = "spawn"
              V8[77] = b[V8[78]]
              V8[79] = _C(110, {X, j;c, V8[19];V8[73];l, V8[76];V8[71]})
              V8[78] = V8[77](V8[79])
              V8[84] = b[V8[85]]
              V8[79] = "Name"
              V8[80] = "Spawn Cake Prince"
              V8[85] = "Settings"
              V8[83] = V8[84][V8[85]]
              V8[84] = "SpawnCakePrince"
              V8[77] = "AddToggle"
              V8[82] = V8[83][V8[84]]
              V8[84] = _C(111, {})
              V8[83] = "Callback"
              V8[78] = {[V8[79]]=V8[80], [V8[81]]=V8[82], [V8[83]]=V8[84]}
              V8[81] = "Description"
              V8[79] = "Name"
              V8[77] = V8[70][V8[77]]
              V8[83] = "Default"
              V8[80] = "Accept Quest Farm Bone/Cake Prince"
              V8[77] = V8[77](V8[70], V8[78])
              V8[86] = b[V8[87]]
              V8[82] = "Nhận Nhiệm Vụ Cày Xương/Đảo Bánh"
              V8[87] = "Settings"
              V8[85] = V8[86][V8[87]]
              V8[86] = "Quest"
              V8[84] = V8[85][V8[86]]
              V8[77] = "AddToggle"
              V8[86] = _C(112, {})
              V8[85] = "Callback"
              V8[78] = {[V8[79]]=V8[80], [V8[81]]=V8[82];[V8[83]]=V8[84];[V8[85]]=V8[86]}
              V8[77] = V8[70][V8[77]]
              V8[77] = V8[77](V8[70], V8[78])
              V8[77] = "AddSection"
              V8[78] = "Farm Misc Sea"
              V8[77] = V8[70][V8[77]]
              V8[77] = V8[77](V8[70], V8[78])
              V8[78] = "World2"
              V8[77] = b[V8[78]]
              if V8[77] then _pc = 732 else _pc = 2783 end
            elseif _pc == 426 then
              u = true
              n = "World3"
              J = "seaText"
              b[n] = u
              n = "Sea: 3"
              b[J] = n
              _pc = 331
            elseif _pc == 436 then
              _pc = 583
            elseif _pc == 469 then
              O = V8[116]
              V8[116] = V8[112]
              V8[117] = O
              if V8[112] then _pc = 2329 else _pc = 1386 end
            end
          end
        else
          if _pc < 640 then
            if _pc == 470 then
              V8[135] = "identifyexecutor"
              V8[134] = b[V8[135]]
              V8[135] = V8[134]()
              V8[134] = "executorName"
              b[V8[134]] = V8[135]
              _pc = 3316
            elseif _pc == 477 then
              V8[46] = "rbxassetid://112260905957264"
              V8[40] = "Home"
              V8[48] = "rbxassetid://112260905957264"
              V8[41] = "Home"
              V8[39] = {V8[40], V8[41]}
              V8[52] = 30000
              V8[41] = "Title"
              V8[44] = "Notification Script Update,.."
              V8[53] = "Online"
              V8[38] = "MakeTab"
              V8[43] = "Description"
              V8[38] = V8[31][V8[38]]
              V8[38] = V8[38](V8[31], V8[39])
              V8[54] = 8000
              V8[40] = "Script"
              V8[45] = "Banner"
              V8[39] = "AddSection"
              V8[42] = "Blue X Hub Community"
              V8[49] = "Invite"
              V8[50] = "https://discord.gg/yqaMxpYJy8"
              V8[39] = V8[38][V8[39]]
              V8[51] = "Members"
              V8[39] = V8[39](V8[38], V8[40])
              V8[39] = "AddDiscordInvite"
              V8[39] = V8[38][V8[39]]
              V8[47] = "Logo"
              V8[40] = {[V8[41]]=V8[42];[V8[43]]=V8[44], [V8[45]]=V8[46], [V8[47]]=V8[48];[V8[49]]=V8[50], [V8[51]]=V8[52];[V8[53]]=V8[54]}
              V8[44] = "Debounce"
              V8[42] = "Name"
              V8[45] = .5
              V8[39] = V8[39](V8[38], V8[40])
              V8[39] = "AddParagraph"
              V8[40] = "Update 3/12/2026"
              V8[46] = "Callback"
              V8[41] = "[ + ] Add Distance Use Portal Teleport\n[ + ] Add Use Portal Teleport (Beta)\n[ * ] Fix Tween"
              V8[39] = V8[38][V8[39]]
              V8[47] = _C(53, {})
              V8[39] = V8[39](V8[38], V8[40], V8[41])
              V8[43] = "Copy Config Translate/Save Config Script"
              V8[41] = {[V8[42]]=V8[43], [V8[44]]=V8[45], [V8[46]]=V8[47]}
              V8[40] = "Bluexconfig"
              V8[39] = "\nif isfile and isfile('bluex_full_clean.lua') then loadstring(readfile('bluex_full_clean.lua'))() end"
              b[V8[40]] = V8[39]
              V8[43] = "Server"
              V8[40] = "AddButton"
              V8[40] = V8[38][V8[40]]
              V8[42] = "Status & Server"
              V8[40] = V8[40](V8[38], V8[41])
              V8[40] = "MakeTab"
              V8[41] = {V8[42], V8[43]}
              V8[42] = "Private Server: ❌"
              V8[40] = V8[31][V8[40]]
              V8[40] = V8[40](V8[31], V8[41])
              V8[43] = ""
              V8[41] = "AddParagraph"
              V8[41] = V8[40][V8[41]]
              V8[41] = V8[41](V8[40], V8[42], V8[43])
              V8[45] = B[r8]
              V8[46] = "PrivateServerOwnerId"
              V8[44] = V8[45][V8[46]]
              V8[45] = "Value"
              V8[43] = V8[44][V8[45]]
              V8[44] = 0
              V8[42] = V8[43]~=V8[44]
              if V8[42] then _pc = 3322 else _pc = 1284 end
            elseif _pc == 483 then
              V8[69] = "Factory"
              V8[65] = "Dark Area"
              V8[78] = "Mini Sky Island"
              V8[67] = "Flamingo Room"
              V8[76] = "Forgotten Island"
              V8[72] = "Two Snow Mountain"
              V8[71] = "Zombie Island"
              V8[73] = "Punk Hazard"
              V8[68] = "Green Zone"
              V8[70] = "Colossuim"
              V8[77] = "Ussop Island"
              V8[75] = "Ice Castle"
              V8[66] = "Flamingo Mansion"
              V8[63] = "The Cafe"
              V8[74] = "Cursed Ship"
              V8[64] = "Frist Spot"
              V8[62] = {V8[63], V8[64], V8[65], V8[66], V8[67], V8[68];V8[69];V8[70];V8[71], V8[72], V8[73];V8[74], V8[75];V8[76];V8[77], V8[78]}
              V8[63] = "IslandList"
              b[V8[63]] = V8[62]
              _pc = 418
            elseif _pc == 534 then
              V8[129] = "debug"
              V8[128] = b[V8[129]]
              V8[129] = "setupvalue"
              V8[127] = V8[128][V8[129]]
              V8[125] = V8[127]
              _pc = 700
            elseif _pc == 546 then
              z = "game"
              h = b[z]
              z = "Players"
              J = h[z]
              h = "LocalPlayer"
              n = J[h]
              J = "PlayerGui"
              u = n[J]
              n = "FindFirstChild"
              J = "LoadingScreen"
              n = u[n]
              n = n(u, J)
              f = not n
              a = f
              _pc = 1702
            elseif _pc == 583 then
              V8[6] = U()
              V8[10] = O
              V8[7] = _C(10, {V8[3];l})
              V8[8] = "NotTpIsland"
              B[V8[6]] = V8[7]
              V8[7] = _C(11, {})
              b[V8[8]] = V8[7]
              V8[8] = "_G"
              V8[7] = b[V8[8]]
              V8[17] = "_G"
              V8[8] = "TweenSpeed"
              V8[16] = b[V8[17]]
              V8[17] = "TweenSpeed"
              V8[15] = V8[16][V8[17]]
              V8[16] = 200
              V8[9] = V8[15] or V8[16]
              V8[7][V8[8]] = V8[9]
              V8[16] = "World1"
              V8[9] = U()
              V8[7] = U()
              V8[8] = _C(12, {r8, l})
              B[V8[7]] = V8[8]
              V8[15] = U()
              V8[10] = _C(13, {V8[9];l, M;K8})
              V8[8] = false
              B[V8[9]] = V8[8]
              V8[8] = U()
              B[V8[8]] = V8[10]
              V8[10] = {}
              B[V8[15]] = V8[10]
              V8[10] = b[V8[16]]
              if V8[10] then _pc = 2099 else _pc = 1124 end
            elseif _pc == 600 then
              V8[92] = "Dragon Scale"
              V8[89] = "Fish Tail"
              V8[91] = "Conjured Cocoa"
              V8[88] = "Gunpowers"
              V8[90] = "Mini Tusk"
              V8[87] = "Scrap Metal + Leather"
              V8[86] = {V8[87], V8[88], V8[89];V8[90];V8[91];V8[92]}
              V8[82] = V8[86]
              _pc = 2708
            elseif _pc == 610 then
              V8[105] = "table"
              V8[104] = b[V8[105]]
              V8[97] = V8[101]
              V8[106] = "Raidslist"
              V8[105] = "insert"
              V8[103] = V8[104][V8[105]]
              V8[97] = nil
              V8[105] = b[V8[106]]
              V8[104] = V8[103](V8[105], V8[102])
              V8[102] = nil
              _pc = 2342
            end
          else
            if _pc == 640 then
              V8[10] = "Vector3"
              V8[7] = "Sea Castle"
              V8[16] = -2859
              V8[6] = B[V8[3]]
              V8[9] = b[V8[10]]
              V8[15] = 313
              V8[10] = "new"
              V8[8] = V8[9][V8[10]]
              V8[10] = -5506
              V8[9] = V8[8](V8[10], V8[15], V8[16])
              V8[6][V8[7]] = V8[9]
              V8[16] = -7801.3
              V8[10] = "Vector3"
              V8[7] = "Turtle Mansion"
              V8[6] = B[V8[3]]
              V8[9] = b[V8[10]]
              V8[15] = 332.3
              V8[10] = "new"
              V8[8] = V8[9][V8[10]]
              V8[10] = -12542.5
              V8[9] = V8[8](V8[10], V8[15], V8[16])
              V8[6][V8[7]] = V8[9]
              V8[10] = "Vector3"
              V8[7] = "Hydra Town"
              V8[16] = 390.1
              V8[6] = B[V8[3]]
              V8[9] = b[V8[10]]
              V8[15] = 1005.2
              V8[10] = "new"
              V8[8] = V8[9][V8[10]]
              V8[10] = 5285.1
              V8[9] = V8[8](V8[10], V8[15], V8[16])
              V8[6][V8[7]] = V8[9]
              _pc = 436
            elseif _pc == 645 then
              i = "HasExecutorsSupport"
              O = p
              p = "HasExecutorsSupport"
              b[p] = H
              p = b[i]
              if p then _pc = 1729 else _pc = 1740 end
            elseif _pc == 700 then
              O = V8[126]
              V8[123] = V8[125]
              _pc = 1093
            elseif _pc == 720 then
              V8[4] = not P8
              V8[2] = V8[4]
              _pc = 2734
            elseif _pc == 732 then
              V8[83] = "Default"
              V8[80] = "Auto Farm Factory"
              V8[82] = "Đánh Nhà Máy"
              V8[81] = "Description"
              V8[87] = "_G"
              V8[79] = "Name"
              V8[86] = b[V8[87]]
              V8[77] = "AddToggle"
              V8[87] = "Settings"
              V8[85] = V8[86][V8[87]]
              V8[86] = "Factory"
              V8[84] = V8[85][V8[86]]
              V8[85] = "Callback"
              V8[86] = _C(113, {})
              V8[77] = V8[70][V8[77]]
              V8[78] = {[V8[79]]=V8[80];[V8[81]]=V8[82];[V8[83]]=V8[84];[V8[85]]=V8[86]}
              V8[77] = V8[77](V8[70], V8[78])
              V8[78] = "spawn"
              V8[79] = _C(114, {X;V8[19]})
              V8[77] = b[V8[78]]
              V8[78] = V8[77](V8[79])
              _pc = 1754
            elseif _pc == 774 then
              V8[79] = nil
              V8[85] = nil
              V8[83] = nil
              _pc = 3375
            elseif _pc == 793 then
              e = "VirtualInputManager"
              c = "CharacterAdded"
              C = N[c]
              c = "Connect"
              c = C[c]
              c = c(C, W)
              r8 = "SeaBeasts"
              X = "Workspace"
              c = "game"
              C = b[c]
              I = "RunService"
              c = "GetService"
              b8 = "ReplicatedStorage"
              c = C[c]
              c = c(C, e)
              C = U()
              B[C] = c
              E8 = "DisplayName"
              e = "game"
              c = b[e]
              e = "GetService"
              R = "Enemies"
              e = c[e]
              s8 = "__ServerBrowser"
              e = e(c, X)
              c = U()
              B[c] = e
              X = B[c]
              e = X[R]
              X = U()
              R = "FindFirstChild"
              B[X] = e
              e = B[c]
              R = e[R]
              R = R(e, r8)
              e = U()
              r8 = "game"
              B[e] = R
              w8 = "Remotes"
              R = b[r8]
              r8 = "GetService"
              r8 = R[r8]
              r8 = r8(R, I)
              I = "game"
              R = U()
              B[R] = r8
              r8 = b[I]
              I = "GetService"
              I = r8[I]
              B8 = "WaitForChild"
              I = I(r8, b8)
              r8 = U()
              H8 = "StarterGui"
              B[r8] = I
              D8 = B[r8]
              b8 = D8[w8]
              D8 = "CommF_"
              I = b8[D8]
              b8 = U()
              w8 = "workspace"
              K8 = "CollectionService"
              P8 = _C(4, {r8})
              B[b8] = I
              D8 = b[w8]
              w8 = "CurrentCamera"
              I = D8[w8]
              w8 = "game"
              D8 = U()
              B[D8] = I
              I = b[w8]
              w8 = "GetService"
              w8 = I[w8]
              w8 = w8(I, K8)
              V8[1] = _C(5, {r8})
              K8 = "WaitForChild"
              I = U()
              B[I] = w8
              w8 = B[r8]
              K8 = w8[K8]
              K8 = K8(w8, s8)
              s8 = "game"
              w8 = U()
              B[w8] = K8
              K8 = b[s8]
              s8 = "GetService"
              s8 = K8[s8]
              t8 = "TweenService"
              s8 = s8(K8, t8)
              K8 = U()
              t8 = "Name"
              B[K8] = s8
              s8 = N[t8]
              Z8 = "PlayerGui"
              t8 = "playerUser"
              b[t8] = s8
              t8 = N[E8]
              E8 = "playerDisplay"
              b[E8] = t8
              E8 = B[j]
              k8 = _C(6, {r8})
              B8 = E8[B8]
              B8 = B8(E8, Z8)
              E8 = U()
              Z8 = "game"
              B[E8] = B8
              B8 = b[Z8]
              Z8 = "GetService"
              Z8 = B8[Z8]
              Z8 = Z8(B8, H8)
              B8 = U()
              H8 = "pcall"
              B[B8] = Z8
              Z8 = b[H8]
              i8 = {Z8(k8)}
              p8 = i8[2]
              k8 = "pcall"
              Z8 = U()
              H8 = i8[1]
              B[Z8] = p8
              p8 = b[k8]
              v8 = {p8(P8)}
              p8 = U()
              k8 = v8[1]
              P8 = "pcall"
              i8 = v8[2]
              B[p8] = i8
              i8 = b[P8]
              V8[2] = {i8(V8[1])}
              V8[1] = O
              i8 = U()
              P8 = V8[2][1]
              v8 = V8[2][2]
              V8[2] = not H8
              B[i8] = v8
              v8 = V8[2]
              if V8[2] then _pc = 1746 else _pc = 2554 end
            elseif _pc == 858 then
              V8[137] = "typeof"
              V8[139] = "getexecutorname"
              V8[136] = b[V8[137]]
              V8[138] = b[V8[139]]
              V8[137] = V8[136](V8[138])
              V8[136] = "function"
              V8[134] = V8[137]==V8[136]
              if V8[134] then _pc = 1813 else _pc = 3316 end
            end
          end
        end
      else
        if _pc < 1490 then
          if _pc < 1110 then
            if _pc == 921 then
              V8[88] = "Fish Tail"
              V8[85] = "Scrap Metal + Leather"
              V8[87] = "Magma Ore"
              V8[86] = "Angel Wings"
              V8[84] = {V8[85], V8[86], V8[87], V8[88]}
              V8[82] = V8[84]
              _pc = 2708
            elseif _pc == 930 then
              J = "game"
              Q = O
              n = b[J]
              J = "Players"
              u = n[J]
              n = "LocalPlayer"
              f = u[n]
              a = f
              if f then _pc = 546 else _pc = 1702 end
            elseif _pc == 959 then
              V8[81] = "Name"
              V8[87] = "Options"
              V8[88] = "Default"
              V8[84] = ""
              V8[82] = "Select Mob"
              V8[86] = true
              V8[92] = "_G"
              V8[91] = b[V8[92]]
              V8[79] = "AddDropdown"
              V8[85] = "MultiSelect"
              V8[92] = "Settings"
              V8[90] = V8[91][V8[92]]
              V8[83] = "Description"
              V8[91] = "SMob"
              V8[89] = V8[90][V8[91]]
              V8[79] = V8[70][V8[79]]
              V8[91] = _C(115, {})
              V8[90] = "Callback"
              V8[80] = {[V8[81]]=V8[82];[V8[83]]=V8[84];[V8[85]]=V8[86];[V8[87]]=V8[78];[V8[88]]=V8[89];[V8[90]]=V8[91]}
              V8[82] = "Auto Farm Mob"
              V8[79] = V8[79](V8[70], V8[80])
              V8[84] = ""
              V8[83] = "Description"
              V8[89] = "_G"
              V8[88] = b[V8[89]]
              V8[85] = "Default"
              V8[89] = "Settings"
              V8[87] = V8[88][V8[89]]
              V8[81] = "Name"
              V8[79] = "AddToggle"
              V8[88] = "FarmMob"
              V8[86] = V8[87][V8[88]]
              V8[79] = V8[70][V8[79]]
              V8[87] = "Callback"
              V8[88] = _C(116, {})
              V8[80] = {[V8[81]]=V8[82], [V8[83]]=V8[84];[V8[85]]=V8[86];[V8[87]]=V8[88]}
              V8[79] = V8[79](V8[70], V8[80])
              V8[81] = _C(117, {V8[71];V8[19], l})
              V8[80] = "spawn"
              V8[79] = b[V8[80]]
              V8[80] = V8[79](V8[81])
              V8[79] = "AddSection"
              V8[79] = V8[70][V8[79]]
              V8[80] = "Farm Boss"
              V8[79] = V8[79](V8[70], V8[80])
              V8[80] = "World1"
              V8[79] = b[V8[80]]
              if V8[79] then _pc = 321 else _pc = 1564 end
            elseif _pc == 1035 then
              V8[130] = "debug"
              V8[129] = b[V8[130]]
              V8[130] = "getupvalue"
              V8[128] = V8[129][V8[130]]
              V8[126] = V8[128]
              _pc = 1727
            elseif _pc == 1048 then
              V8[117] = B[V8[104]]
              V8[119] = "EnemySpawns"
              V8[118] = V8[117](V8[112], V8[119])
              V8[114] = V8[118]
              _pc = 469
            elseif _pc == 1079 then
              O = V8[22]
              V8[19][V8[20]] = V8[21]
              V8[21] = _C(17, {j})
              V8[19] = U()
              V8[20] = _C(18, {l, M, V8[9], K8, j, V8[6];E8, d, C, V8[18];V8[8], V8[7], r8})
              V8[28] = O
              V8[31] = "_G"
              B[V8[19]] = V8[20]
              V8[41] = "Auto_Rainbow_Haki"
              V8[22] = "Hop"
              V8[20] = U()
              B[V8[20]] = V8[21]
              V8[21] = _C(19, {w8})
              b[V8[22]] = V8[21]
              V8[22] = "AutoHaki"
              V8[21] = _C(20, {d})
              b[V8[22]] = V8[21]
              V8[22] = "UnEquipWeapon"
              V8[21] = _C(21, {d, A})
              V8[33] = "FarmMob"
              b[V8[22]] = V8[21]
              V8[37] = "AutoCollectChest"
              V8[21] = _C(22, {A;M})
              V8[22] = "EquipWeapon"
              b[V8[22]] = V8[21]
              V8[23] = "GetMeleeList"
              V8[22] = _C(23, {Z8;V8[1], p8})
              V8[21] = U()
              B[V8[21]] = V8[22]
              V8[24] = "CheckHasQuest"
              V8[22] = _C(24, {b8})
              b[V8[23]] = V8[22]
              V8[23] = "GetMelee"
              V8[26] = "GetFruitsPlayer"
              V8[22] = _C(25, {})
              b[V8[23]] = V8[22]
              V8[23] = _C(26, {Z8, V8[1];p8})
              V8[40] = "NpcLegendarySword"
              V8[22] = U()
              B[V8[22]] = V8[23]
              V8[23] = _C(27, {E8})
              V8[44] = "FarmRaid"
              b[V8[24]] = V8[23]
              V8[23] = _C(28, {X;r8})
              V8[24] = "GetMobAlive"
              b[V8[24]] = V8[23]
              V8[23] = _C(29, {X, r8})
              V8[25] = _C(30, {A;d})
              V8[24] = "GetAllMobAlive"
              b[V8[24]] = V8[23]
              V8[23] = _C(31, {l})
              V8[38] = "Auto_Saber"
              V8[24] = "GetMobDistance"
              b[V8[24]] = V8[23]
              V8[23] = _C(32, {V8[19]})
              V8[24] = "KillMobAlive"
              b[V8[24]] = V8[23]
              V8[24] = "CheckTextNotifi"
              V8[23] = _C(33, {E8})
              b[V8[24]] = V8[23]
              V8[23] = _C(34, {A;d})
              V8[24] = "CheckFruitBackpackPlayer"
              b[V8[24]] = V8[23]
              V8[24] = "GetNpc"
              V8[23] = _C(35, {r8})
              b[V8[24]] = V8[23]
              V8[24] = _C(36, {Z8, V8[1], p8;i8})
              V8[23] = U()
              V8[42] = "TweenFruits"
              B[V8[23]] = V8[24]
              V8[24] = _C(37, {Z8;V8[1], p8})
              b[V8[26]] = V8[25]
              V8[25] = _C(38, {d;A})
              V8[26] = "GetWeaponTool"
              b[V8[26]] = V8[25]
              V8[26] = "GetGun"
              V8[25] = _C(39, {d, A})
              b[V8[26]] = V8[25]
              V8[26] = "EquipGun"
              V8[25] = _C(40, {d})
              b[V8[26]] = V8[25]
              V8[39] = "FarmRengoku"
              V8[25] = _C(41, {C})
              V8[26] = "ShootOtherGun"
              b[V8[26]] = V8[25]
              V8[26] = "ShootSkullGuitar"
              V8[25] = _C(42, {})
              b[V8[26]] = V8[25]
              V8[26] = "_G"
              V8[25] = b[V8[26]]
              V8[36] = "AutoElitehunter"
              V8[45] = "TpPlayer"
              V8[35] = "FarmMateterial"
              V8[30] = b[V8[31]]
              V8[43] = "FarmDungeon"
              V8[31] = "FarmDistace"
              V8[26] = "FarmDistace"
              V8[29] = V8[30][V8[31]]
              V8[30] = 20
              V8[27] = V8[29] or V8[30]
              V8[25][V8[26]] = V8[27]
              V8[28] = "AutoFarmNearest"
              V8[26] = "spawn"
              V8[29] = "Bone"
              V8[30] = "Cake"
              V8[27] = _C(43, {l, M})
              V8[31] = "Factoryy"
              V8[25] = b[V8[26]]
              V8[34] = "Boss"
              V8[26] = V8[25](V8[27])
              V8[27] = "AutoFarm"
              V8[26] = "TpDao"
              V8[32] = "TapKichHaiTac"
              V8[25] = {V8[26];V8[27];V8[28];V8[29], V8[30], V8[31], V8[32];V8[33];V8[34], V8[35], V8[36], V8[37];V8[38], V8[39];V8[40], V8[41], V8[42];V8[43], V8[44], V8[45]}
              V8[26] = U()
              V8[29] = "task"
              B[V8[26]] = V8[25]
              V8[25] = U()
              V8[27] = _C(44, {V8[26]})
              B[V8[25]] = V8[27]
              V8[28] = b[V8[29]]
              V8[29] = "spawn"
              V8[27] = V8[28][V8[29]]
              V8[29] = _C(45, {V8[25];d})
              V8[28] = V8[27](V8[29])
              V8[30] = "game"
              V8[29] = "task"
              V8[28] = b[V8[29]]
              V8[29] = "spawn"
              V8[27] = V8[28][V8[29]]
              V8[29] = _C(46, {V8[25], j, r8})
              V8[28] = V8[27](V8[29])
              V8[28] = "getrawmetatable"
              V8[27] = b[V8[28]]
              V8[29] = b[V8[30]]
              V8[28] = V8[27](V8[29])
              V8[29] = "__namecall"
              V8[27] = V8[28][V8[29]]
              V8[29] = U()
              B[V8[29]] = V8[27]
              V8[32] = _C(47, {w8, j;V8[29]})
              V8[31] = false
              V8[30] = "setreadonly"
              V8[27] = b[V8[30]]
              V8[30] = V8[27](V8[28], V8[31])
              V8[27] = "__namecall"
              V8[31] = "newcclosure"
              V8[30] = b[V8[31]]
              V8[31] = V8[30](V8[32])
              V8[28][V8[27]] = V8[31]
              V8[30] = "setreadonly"
              V8[27] = b[V8[30]]
              V8[31] = true
              V8[30] = V8[27](V8[28], V8[31])
              V8[32] = true
              V8[30] = "StopTween"
              V8[27] = _C(48, {V8[19];l})
              b[V8[30]] = V8[27]
              V8[30] = "game"
              V8[31] = "VirtualUser"
              V8[27] = b[V8[30]]
              V8[30] = "GetService"
              V8[30] = V8[27][V8[30]]
              V8[30] = V8[30](V8[27], V8[31])
              V8[27] = U()
              B[V8[27]] = V8[30]
              V8[31] = "_G"
              V8[30] = b[V8[31]]
              V8[31] = "AntiAFK"
              V8[30][V8[31]] = V8[32]
              V8[32] = "_G"
              V8[31] = b[V8[32]]
              V8[32] = "AntiAFK"
              V8[30] = V8[31][V8[32]]
              if V8[30] then _pc = 2757 else _pc = 400 end
            elseif _pc == 1093 then
              O = V8[124]
              V8[125] = O
              V8[127] = "getupvalue"
              V8[126] = b[V8[127]]
              V8[124] = V8[126]
              if V8[126] then _pc = 1938 else _pc = 1704 end
            end
          else
            if _pc == 1110 then
              O = V8[104]
              V8[104] = V8[103]()
              V8[103] = U()
              B[V8[103]] = V8[104]
              V8[107] = "TeleportService"
              V8[105] = _C(224, {})
              V8[104] = U()
              B[V8[104]] = V8[105]
              V8[106] = "game"
              V8[105] = b[V8[106]]
              V8[106] = "GetService"
              V8[106] = V8[105][V8[106]]
              V8[106] = V8[106](V8[105], V8[107])
              V8[109] = "Remotes"
              V8[105] = B[V8[104]]
              V8[108] = B[r8]
              V8[107] = V8[105](V8[108], V8[109])
              V8[105] = not V8[107]
              if V8[105] then _pc = 1506 else _pc = 1880 end
            elseif _pc == 1124 then
              V8[17] = "World2"
              V8[16] = b[V8[17]]
              if V8[16] then _pc = 2275 else _pc = 3124 end
            elseif _pc == 1284 then
              V8[43] = ""
              V8[44] = ""
              V8[48] = "Moon4Full"
              V8[45] = "Moon1"
              V8[60] = "task"
              V8[53] = "task"
              V8[42] = "AddParagraph"
              V8[42] = V8[40][V8[42]]
              V8[47] = "Moon3"
              V8[42] = V8[42](V8[40], V8[43], V8[44])
              V8[46] = "Moon2"
              V8[43] = U()
              V8[44] = "GetMoonInSea"
              B[V8[43]] = V8[42]
              V8[42] = _C(54, {})
              V8[58] = "task"
              b[V8[44]] = V8[42]
              V8[42] = "http://www.roblox.com/asset/?id=9709135895"
              V8[44] = "Moon0"
              b[V8[44]] = V8[42]
              V8[49] = "Moon5Last"
              V8[57] = "task"
              V8[44] = "http://www.roblox.com/asset/?id=9709139597"
              b[V8[45]] = V8[44]
              V8[45] = "http://www.roblox.com/asset/?id=9709143733"
              b[V8[46]] = V8[45]
              V8[51] = "Moon7"
              V8[46] = "http://www.roblox.com/asset/?id=9709149052"
              b[V8[47]] = V8[46]
              V8[69] = _C(55, {})
              V8[47] = "http://www.roblox.com/asset/?id=9709149431"
              b[V8[48]] = V8[47]
              V8[48] = "http://www.roblox.com/asset/?id=9709149680"
              b[V8[49]] = V8[48]
              V8[70] = _C(56, {})
              V8[49] = "http://www.roblox.com/asset/?id=9709150086"
              V8[50] = "Moon6"
              V8[55] = "task"
              b[V8[50]] = V8[49]
              V8[50] = "http://www.roblox.com/asset/?id=9709150401"
              b[V8[51]] = V8[50]
              V8[62] = "task"
              V8[52] = b[V8[53]]
              V8[53] = "spawn"
              V8[51] = V8[52][V8[53]]
              V8[53] = _C(57, {V8[43]})
              V8[52] = V8[51](V8[53])
              V8[56] = "task"
              V8[52] = ""
              V8[51] = "AddParagraph"
              V8[53] = ""
              V8[51] = V8[40][V8[51]]
              V8[51] = V8[51](V8[40], V8[52], V8[53])
              V8[66] = "Debounce"
              V8[52] = U()
              V8[53] = "CakeReadySpawn"
              B[V8[52]] = V8[51]
              V8[51] = false
              b[V8[53]] = V8[51]
              V8[54] = b[V8[55]]
              V8[55] = "spawn"
              V8[65] = ""
              V8[53] = V8[54][V8[55]]
              V8[55] = _C(58, {r8;V8[52], X})
              V8[54] = V8[53](V8[55])
              V8[54] = ""
              V8[53] = "AddParagraph"
              V8[55] = ""
              V8[53] = V8[40][V8[53]]
              V8[53] = V8[53](V8[40], V8[54], V8[55])
              V8[54] = U()
              B[V8[54]] = V8[53]
              V8[55] = b[V8[56]]
              V8[56] = "spawn"
              V8[53] = V8[55][V8[56]]
              V8[56] = _C(59, {r8, V8[54]})
              V8[55] = V8[53](V8[56])
              V8[55] = ""
              V8[56] = ""
              V8[59] = "task"
              V8[53] = "AddParagraph"
              V8[53] = V8[40][V8[53]]
              V8[53] = V8[53](V8[40], V8[55], V8[56])
              V8[55] = U()
              B[V8[55]] = V8[53]
              V8[56] = b[V8[57]]
              V8[57] = "spawn"
              V8[53] = V8[56][V8[57]]
              V8[57] = _C(60, {r8, X, V8[55]})
              V8[56] = V8[53](V8[57])
              V8[57] = ""
              V8[53] = "AddParagraph"
              V8[56] = ""
              V8[63] = "Hop Server"
              V8[53] = V8[40][V8[53]]
              V8[53] = V8[53](V8[40], V8[56], V8[57])
              V8[56] = U()
              B[V8[56]] = V8[53]
              V8[57] = b[V8[58]]
              V8[58] = "spawn"
              V8[53] = V8[57][V8[58]]
              V8[58] = _C(61, {V8[56]})
              V8[57] = V8[53](V8[58])
              V8[58] = ""
              V8[57] = ""
              V8[53] = "AddParagraph"
              V8[53] = V8[40][V8[53]]
              V8[53] = V8[53](V8[40], V8[57], V8[58])
              V8[57] = U()
              B[V8[57]] = V8[53]
              V8[58] = b[V8[59]]
              V8[59] = "spawn"
              V8[53] = V8[58][V8[59]]
              V8[59] = _C(62, {V8[57]})
              V8[58] = V8[53](V8[59])
              V8[59] = ""
              V8[58] = ""
              V8[67] = .5
              V8[53] = "AddParagraph"
              V8[53] = V8[40][V8[53]]
              V8[53] = V8[53](V8[40], V8[58], V8[59])
              V8[58] = U()
              B[V8[58]] = V8[53]
              V8[59] = b[V8[60]]
              V8[60] = "spawn"
              V8[53] = V8[59][V8[60]]
              V8[60] = _C(63, {V8[58]})
              V8[59] = V8[53](V8[60])
              V8[53] = "AddParagraph"
              V8[59] = ""
              V8[61] = "task"
              V8[64] = "Description"
              V8[60] = ""
              V8[68] = "Callback"
              V8[53] = V8[40][V8[53]]
              V8[53] = V8[53](V8[40], V8[59], V8[60])
              V8[59] = U()
              B[V8[59]] = V8[53]
              V8[60] = b[V8[61]]
              V8[61] = "spawn"
              V8[53] = V8[60][V8[61]]
              V8[61] = _C(64, {V8[59]})
              V8[60] = V8[53](V8[61])
              V8[53] = "AddParagraph"
              V8[61] = ""
              V8[53] = V8[40][V8[53]]
              V8[60] = ""
              V8[53] = V8[53](V8[40], V8[60], V8[61])
              V8[60] = U()
              B[V8[60]] = V8[53]
              V8[61] = b[V8[62]]
              V8[62] = "spawn"
              V8[53] = V8[61][V8[62]]
              V8[62] = _C(65, {V8[60]})
              V8[61] = V8[53](V8[62])
              V8[53] = "AddSection"
              V8[61] = "Hop Server"
              V8[53] = V8[40][V8[53]]
              V8[62] = "Name"
              V8[53] = V8[53](V8[40], V8[61])
              V8[61] = {[V8[62]]=V8[63], [V8[64]]=V8[65];[V8[66]]=V8[67];[V8[68]]=V8[69]}
              V8[62] = "Local Player"
              V8[53] = "AddButton"
              V8[53] = V8[40][V8[53]]
              V8[66] = "Dịch Chuyển Đến Sea 1"
              V8[53] = V8[53](V8[40], V8[61])
              V8[53] = "MakeTab"
              V8[64] = "Teleport Sea 1"
              V8[63] = ""
              V8[65] = "Description"
              V8[67] = "Debounce"
              V8[69] = "Callback"
              V8[61] = {V8[62], V8[63]}
              V8[53] = V8[31][V8[53]]
              V8[68] = .5
              V8[53] = V8[53](V8[31], V8[61])
              V8[63] = "Name"
              V8[61] = "AddButton"
              V8[61] = V8[53][V8[61]]
              V8[62] = {[V8[63]]=V8[64], [V8[65]]=V8[66];[V8[67]]=V8[68], [V8[69]]=V8[70]}
              V8[70] = _C(66, {})
              V8[61] = V8[61](V8[53], V8[62])
              V8[66] = "Dịch Chuyển Đến Sea 2"
              V8[65] = "Description"
              V8[63] = "Name"
              V8[68] = .5
              V8[69] = "Callback"
              V8[67] = "Debounce"
              V8[64] = "Teleport Sea 2"
              V8[61] = "AddButton"
              V8[62] = {[V8[63]]=V8[64], [V8[65]]=V8[66], [V8[67]]=V8[68], [V8[69]]=V8[70]}
              V8[67] = "Debounce"
              V8[70] = _C(67, {})
              V8[61] = V8[53][V8[61]]
              V8[66] = "Dịch Chuyển Đến Sea 3"
              V8[61] = V8[61](V8[53], V8[62])
              V8[64] = "Teleport Sea 3"
              V8[68] = .5
              V8[61] = "AddButton"
              V8[69] = "Callback"
              V8[61] = V8[53][V8[61]]
              V8[63] = "Name"
              V8[65] = "Description"
              V8[62] = {[V8[63]]=V8[64];[V8[65]]=V8[66];[V8[67]]=V8[68];[V8[69]]=V8[70]}
              V8[68] = .5
              V8[61] = V8[61](V8[53], V8[62])
              V8[66] = ""
              V8[65] = "Description"
              V8[70] = _C(68, {})
              V8[64] = "Teleport To Dungeon"
              V8[69] = "Callback"
              V8[67] = "Debounce"
              V8[61] = "AddButton"
              V8[63] = "Name"
              V8[61] = V8[53][V8[61]]
              V8[62] = {[V8[63]]=V8[64];[V8[65]]=V8[66], [V8[67]]=V8[68], [V8[69]]=V8[70]}
              V8[61] = V8[61](V8[53], V8[62])
              V8[62] = "World1"
              V8[61] = b[V8[62]]
              if V8[61] then _pc = 156 else _pc = 1882 end
            elseif _pc == 1297 then
              V8[105] = _C(230, {})
              V8[98] = ""
              V8[100] = "Description"
              V8[97] = "Pls Go To Dungeon"
              V8[101] = ""
              V8[96] = "AddParagraph"
              V8[96] = V8[94][V8[96]]
              V8[96] = V8[96](V8[94], V8[97], V8[98])
              V8[104] = "Callback"
              V8[103] = .5
              V8[98] = "Name"
              V8[99] = "Teleport To Dungeon"
              V8[96] = "AddButton"
              V8[102] = "Debounce"
              V8[96] = V8[94][V8[96]]
              V8[97] = {[V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103];[V8[104]]=V8[105]}
              V8[96] = V8[96](V8[94], V8[97])
              _pc = 2423
            elseif _pc == 1386 then
              V8[121] = "Stepped"
              V8[120] = "Heartbeat"
              V8[119] = "RenderStepped"
              V8[118] = B[R]
              V8[123] = "Modules"
              O = V8[117]
              V8[117] = V8[118][V8[119]]
              V8[119] = B[R]
              V8[118] = V8[119][V8[120]]
              V8[120] = B[R]
              V8[119] = V8[120][V8[121]]
              V8[120] = U()
              B[V8[120]] = V8[119]
              V8[119] = B[V8[104]]
              V8[122] = B[r8]
              V8[121] = V8[119](V8[122], V8[123])
              V8[119] = U()
              V8[122] = O
              B[V8[119]] = V8[121]
              V8[123] = B[V8[119]]
              V8[121] = V8[123]
              if V8[123] then _pc = 2787 else _pc = 2213 end
            elseif _pc == 1388 then
              O = V8[123]
              V8[126] = "setupvalue"
              V8[124] = O
              V8[125] = b[V8[126]]
              V8[123] = V8[125]
              if V8[125] then _pc = 1093 else _pc = 2359 end
            elseif _pc == 1459 then
              V8[36] = 527.6
              V8[6] = "Port"
              V8[9] = "Vector3"
              V8[24] = 844.2
              V8[8] = b[V8[9]]
              V8[9] = "new"
              V8[7] = V8[8][V8[9]]
              V8[9] = -338
              V8[10] = 20
              V8[19] = -2001
              V8[26] = 142
              V8[16] = 565.7
              V8[15] = 5527
              V8[8] = V8[7](V8[9], V8[10], V8[15])
              V8[15] = "Vector3"
              V8[7] = "Great Tree"
              V8[10] = b[V8[15]]
              V8[27] = 5528.8
              V8[33] = -12133.5
              V8[15] = "new"
              V8[9] = V8[10][V8[15]]
              V8[17] = -6160.1
              V8[18] = 173.3
              V8[30] = 56.1
              V8[15] = 4321.4
              V8[10] = V8[9](V8[15], V8[16], V8[17])
              V8[9] = "Hydra Arena"
              V8[17] = "Vector3"
              V8[16] = b[V8[17]]
              V8[32] = 69.9
              V8[21] = -8325.6
              V8[17] = "new"
              V8[15] = V8[16][V8[17]]
              V8[17] = 5037.9
              V8[16] = V8[15](V8[17], V8[18], V8[19])
              V8[19] = "Vector3"
              V8[18] = b[V8[19]]
              V8[39] = 9697.2
              V8[23] = -9153
              V8[35] = -12721.7
              V8[29] = -9973.2
              V8[22] = 331.6
              V8[15] = "Turtle Entrance"
              V8[19] = "new"
              V8[20] = 331.6
              V8[17] = V8[18][V8[19]]
              V8[19] = -10192.3
              V8[18] = V8[17](V8[19], V8[20], V8[21])
              V8[21] = "Vector3"
              V8[20] = b[V8[21]]
              V8[31] = -10854.7
              V8[17] = "Turtle Center"
              V8[25] = -10735.2
              V8[21] = "new"
              V8[19] = V8[20][V8[21]]
              V8[21] = -12006.7
              V8[20] = V8[19](V8[21], V8[22], V8[23])
              V8[19] = "Turtle Mountain"
              V8[23] = "Vector3"
              V8[22] = b[V8[23]]
              V8[23] = "new"
              V8[21] = V8[22][V8[23]]
              V8[23] = -12833.5
              V8[22] = V8[21](V8[23], V8[24], V8[25])
              V8[21] = "Haunted Castle"
              V8[25] = "Vector3"
              V8[24] = b[V8[25]]
              V8[25] = "new"
              V8[23] = V8[24][V8[25]]
              V8[25] = -9499.1
              V8[24] = V8[23](V8[25], V8[26], V8[27])
              V8[28] = 9.6
              V8[34] = 126.5
              V8[23] = "Peanut Land"
              V8[38] = -1939.8
              V8[27] = "Vector3"
              V8[26] = b[V8[27]]
              V8[27] = "new"
              V8[25] = V8[26][V8[27]]
              V8[27] = -2039
              V8[26] = V8[25](V8[27], V8[28], V8[29])
              V8[29] = "Vector3"
              V8[28] = b[V8[29]]
              V8[29] = "new"
              V8[27] = V8[28][V8[29]]
              V8[29] = -895.5
              V8[25] = "Ice Cream Land"
              V8[28] = V8[27](V8[29], V8[30], V8[31])
              V8[27] = "Cake Land"
              V8[31] = "Vector3"
              V8[30] = b[V8[31]]
              V8[31] = "new"
              V8[29] = V8[30][V8[31]]
              V8[31] = -2100.2
              V8[30] = V8[29](V8[31], V8[32], V8[33])
              V8[29] = "Chocolate Land"
              V8[33] = "Vector3"
              V8[32] = b[V8[33]]
              V8[33] = "new"
              V8[31] = V8[32][V8[33]]
              V8[33] = 383.5
              V8[37] = 438
              V8[32] = V8[31](V8[33], V8[34], V8[35])
              V8[31] = "Tiki Outpost"
              V8[35] = "Vector3"
              V8[34] = b[V8[35]]
              V8[35] = "new"
              V8[33] = V8[34][V8[35]]
              V8[35] = -16481.4
              V8[34] = V8[33](V8[35], V8[36], V8[37])
              V8[33] = "Submerged Island"
              V8[37] = "Vector3"
              V8[36] = b[V8[37]]
              V8[37] = "new"
              V8[35] = V8[36][V8[37]]
              V8[37] = 10668
              V8[36] = V8[35](V8[37], V8[38], V8[39])
              V8[5] = {[V8[6]]=V8[8];[V8[7]]=V8[10], [V8[9]]=V8[16], [V8[15]]=V8[18];[V8[17]]=V8[20], [V8[19]]=V8[22], [V8[21]]=V8[24];[V8[23]]=V8[26];[V8[25]]=V8[28], [V8[27]]=V8[30];[V8[29]]=V8[32];[V8[31]]=V8[34];[V8[33]]=V8[36]}
              B[V8[3]] = V8[5]
              V8[8] = "Valkyrie Helm"
              V8[7] = v8(V8[8])
              V8[6] = not V8[7]
              if V8[6] then _pc = 640 else _pc = 436 end
            elseif _pc == 1461 then
              u = "CurrentSea"
              f = b[u]
              u = "Sea2"
              Q = f==u
              if Q then _pc = 2238 else _pc = 1986 end
            end
          end
        else
          if _pc < 1704 then
            if _pc == 1490 then
              V8[86] = "World2"
              V8[85] = b[V8[86]]
              if V8[85] then _pc = 3226 else _pc = 1731 end
            elseif _pc == 1506 then
              return
            elseif _pc == 1564 then
              V8[81] = "World2"
              V8[80] = b[V8[81]]
              if V8[80] then _pc = 1734 else _pc = 2331 end
            elseif _pc == 1580 then
              J = true
              h = "DungeonWorld"
              z = "seaText"
              b[h] = J
              h = "Dungeon"
              b[z] = h
              _pc = 331
            elseif _pc == 1640 then
              V8[108] = "getrenv"
              V8[107] = b[V8[108]]
              V8[106] = O
              V8[105] = V8[107]
              if V8[107] then _pc = 1741 else _pc = 3053 end
            elseif _pc == 1660 then
              V8[85] = "Name"
              V8[79] = V8[82]
              V8[84] = V8[83][V8[85]]
              V8[86] = "%s*%b[]"
              V8[85] = "gsub"
              V8[85] = V8[84][V8[85]]
              V8[87] = ""
              V8[85] = V8[85](V8[84], V8[86], V8[87])
              V8[88] = "table"
              V8[87] = b[V8[88]]
              V8[88] = "find"
              V8[86] = V8[87][V8[88]]
              V8[87] = V8[86](V8[78], V8[85])
              V8[84] = not V8[87]
              if V8[84] then _pc = 3358 else _pc = 774 end
            elseif _pc == 1674 then
              V8[124] = _C(229, {})
              V8[121] = V8[124]
              _pc = 1388
            elseif _pc == 1702 then
              p = a
              O = Q
              _pc = 2056
            end
          else
            if _pc == 1704 then
              V8[129] = "debug"
              V8[128] = b[V8[129]]
              V8[127] = O
              V8[126] = V8[128]
              if V8[128] then _pc = 1035 else _pc = 1727 end
            elseif _pc == 1727 then
              V8[124] = V8[126]
              O = V8[127]
              _pc = 1938
            elseif _pc == 1729 then
              A = "_G"
              N = O
              N = "false"
              h = O
              d = O
              i = U()
              p = "BlueX_BloxFruits_Load.lua"
              B[i] = p
              d = "\nif isfile and isfile('bluex_full_clean.lua') then loadstring(readfile('bluex_full_clean.lua'))() end"
              a = "writefile"
              p = b[a]
              u = "_G.AutoTranslate = "
              Q = B[i]
              W = b[A]
              A = "AutoTranslate"
              l = O
              j = W[A]
              W = "true"
              z = j and W
              l = "false"
              j = "_G.SaveConfig = "
              c = "_G"
              J = z or N
              z = "\n"
              C = b[c]
              c = "SaveConfig"
              M = C[c]
              C = "true"
              S = M and C
              A = S or l
              W = A..d
              N = j..W
              h = z..N
              n = J..h
              f = u..n
              a = p(Q, f)
              a = "queue_on_teleport"
              p = b[a]
              if p then _pc = 3267 else _pc = 3286 end
            elseif _pc == 1731 then
              V8[87] = "World3"
              V8[86] = b[V8[87]]
              if V8[86] then _pc = 600 else _pc = 2708 end
            elseif _pc == 1734 then
              V8[84] = "Don Swan"
              V8[88] = "Order"
              V8[86] = "Cursed Captain"
              V8[82] = "Jeremy"
              V8[83] = "Orbitus"
              V8[87] = "Darkbeard"
              V8[90] = "Tide Keeper"
              V8[81] = "Diamond"
              V8[89] = "Awakened Ice Admiral"
              V8[85] = "Smoke Admiral"
              V8[80] = {V8[81];V8[82], V8[83];V8[84], V8[85];V8[86], V8[87], V8[88];V8[89];V8[90]}
              V8[81] = "tableBoss"
              b[V8[81]] = V8[80]
              _pc = 2903
            elseif _pc == 1740 then
              a = _C(2, {})
              i = "pcall"
              p = b[i]
              i = p(a)
              _pc = 3314
            elseif _pc == 1741 then
              O = V8[106]
              V8[103] = V8[105]
              _pc = 1110
            elseif _pc == 1746 then
              O = V8[1]
              if v8 then _pc = 2158 else _pc = 2744 end
            end
          end
        end
      end
    else
      if _pc < 2708 then
        if _pc < 2238 then
          if _pc < 1986 then
            if _pc == 1754 then
              V8[79] = "Farm Mob"
              V8[78] = "AddSection"
              V8[85] = "workspace"
              V8[78] = V8[70][V8[78]]
              V8[78] = V8[78](V8[70], V8[79])
              V8[78] = {}
              V8[80] = "pairs"
              V8[79] = b[V8[80]]
              V8[84] = b[V8[85]]
              V8[85] = "_WorldOrigin"
              V8[83] = V8[84][V8[85]]
              V8[85] = "EnemySpawns"
              V8[84] = "WaitForChild"
              V8[84] = V8[83][V8[84]]
              V8[84] = V8[84](V8[83], V8[85])
              V8[85] = "GetChildren"
              V8[85] = V8[84][V8[85]]
              V8[83] = {V8[85](V8[84])}
              V8[84] = {V8[79](K(V8[83]))}
              V8[81] = V8[84][2]
              V8[82] = V8[84][3]
              V8[80] = V8[84][1]
              _pc = 3375
            elseif _pc == 1813 then
              V8[136] = "getexecutorname"
              V8[134] = b[V8[136]]
              V8[136] = V8[134]()
              V8[134] = "executorName"
              b[V8[134]] = V8[136]
              _pc = 3316
            elseif _pc == 1847 then
              V8[89] = "Soul Reaper"
              V8[90] = "Cake Queen"
              V8[82] = "Stone"
              V8[93] = "Tyrant of the Skies"
              V8[84] = "Kilo Admiral"
              V8[86] = "Beautiful Pirate"
              V8[87] = "rip_indra True Form"
              V8[88] = "Longma"
              V8[92] = "Dough King"
              V8[91] = "Cake Prince"
              V8[85] = "Captain Elephant"
              V8[83] = "Hydra Leader"
              V8[81] = {V8[82], V8[83], V8[84], V8[85], V8[86];V8[87], V8[88];V8[89], V8[90], V8[91], V8[92];V8[93]}
              V8[82] = "tableBoss"
              b[V8[82]] = V8[81]
              _pc = 2903
            elseif _pc == 1880 then
              V8[116] = "workspace"
              V8[105] = B[V8[104]]
              V8[111] = "CommE"
              V8[114] = "workspace"
              V8[113] = "workspace"
              V8[109] = "Validator"
              V8[108] = V8[105](V8[107], V8[109])
              V8[105] = B[V8[104]]
              V8[110] = "CommF_"
              V8[109] = V8[105](V8[107], V8[110])
              V8[105] = B[V8[104]]
              V8[110] = V8[105](V8[107], V8[111])
              V8[105] = B[V8[104]]
              V8[112] = b[V8[113]]
              V8[113] = "ChestModels"
              V8[111] = V8[105](V8[112], V8[113])
              V8[105] = B[V8[104]]
              V8[113] = b[V8[114]]
              V8[117] = "workspace"
              V8[114] = "_WorldOrigin"
              V8[112] = V8[105](V8[113], V8[114])
              V8[115] = "workspace"
              V8[105] = B[V8[104]]
              V8[114] = b[V8[115]]
              V8[115] = "Characters"
              V8[113] = V8[105](V8[114], V8[115])
              V8[105] = U()
              B[V8[105]] = V8[113]
              V8[113] = B[V8[104]]
              V8[115] = b[V8[116]]
              V8[116] = "Enemies"
              V8[114] = V8[113](V8[115], V8[116])
              V8[113] = U()
              B[V8[113]] = V8[114]
              V8[114] = B[V8[104]]
              V8[116] = b[V8[117]]
              V8[117] = "Map"
              V8[115] = V8[114](V8[116], V8[117])
              V8[114] = V8[112]
              V8[116] = O
              if V8[112] then _pc = 1048 else _pc = 469 end
            elseif _pc == 1882 then
              V8[63] = "World2"
              V8[62] = b[V8[63]]
              if V8[62] then _pc = 483 else _pc = 3389 end
            elseif _pc == 1901 then
              V8[41], V8[42] = V8[39](V8[40], V8[41])
              if V8[41] then _pc = 2546 else _pc = 477 end
            elseif _pc == 1938 then
              V8[134] = 120
              O = V8[125]
              V8[127] = true
              V8[126] = "AutoClick"
              V8[129] = .1
              V8[128] = "ClickDelay"
              V8[125] = {[V8[126]]=V8[127];[V8[128]]=V8[129]}
              V8[126] = U()
              B[V8[126]] = V8[125]
              V8[125] = {}
              V8[127] = U()
              V8[129] = 0
              V8[128] = "AttackCooldown"
              B[V8[127]] = V8[125]
              V8[125] = B[V8[127]]
              V8[132] = "game"
              V8[125][V8[128]] = V8[129]
              V8[129] = {}
              V8[128] = "Connections"
              V8[139] = "Image"
              V8[125] = B[V8[127]]
              V8[125][V8[128]] = V8[129]
              V8[128] = "IsAlive"
              V8[129] = _C(225, {})
              V8[125] = B[V8[127]]
              V8[125][V8[128]] = V8[129]
              V8[128] = _C(226, {j})
              V8[125] = U()
              V8[129] = "FastAttack"
              V8[136] = 36
              V8[130] = _C(227, {V8[103], V8[122];V8[104], V8[119], j;V8[105], V8[125], z, V8[127], V8[113], e, l;C;V8[102], V8[126], V8[120]})
              B[V8[125]] = V8[128]
              V8[142] = 5
              V8[128] = B[V8[127]]
              V8[131] = V8[130]()
              V8[128][V8[129]] = V8[131]
              V8[133] = "Players"
              V8[130] = "Instance"
              V8[129] = b[V8[130]]
              V8[130] = "new"
              V8[140] = "rbxassetid://112260905957264"
              V8[128] = V8[129][V8[130]]
              V8[130] = "ScreenGui"
              V8[129] = V8[128](V8[130])
              V8[128] = "Parent"
              V8[131] = b[V8[132]]
              V8[137] = 255
              V8[132] = "GetService"
              V8[132] = V8[131][V8[132]]
              V8[132] = V8[132](V8[131], V8[133])
              V8[131] = "LocalPlayer"
              V8[130] = V8[132][V8[131]]
              V8[135] = 0
              V8[132] = "PlayerGui"
              V8[131] = "WaitForChild"
              V8[131] = V8[130][V8[131]]
              V8[131] = V8[131](V8[130], V8[132])
              V8[129][V8[128]] = V8[131]
              V8[131] = "Instance"
              V8[130] = b[V8[131]]
              V8[131] = "new"
              V8[128] = V8[130][V8[131]]
              V8[131] = "TextButton"
              V8[130] = V8[128](V8[131])
              V8[131] = V8[129]
              V8[128] = "Parent"
              V8[133] = "UDim2"
              V8[130][V8[128]] = V8[131]
              V8[132] = b[V8[133]]
              V8[128] = "Size"
              V8[133] = "new"
              V8[131] = V8[132][V8[133]]
              V8[133] = 0
              V8[132] = V8[131](V8[133], V8[134], V8[135], V8[136])
              V8[133] = "UDim2"
              V8[130][V8[128]] = V8[132]
              V8[132] = b[V8[133]]
              V8[133] = "fromScale"
              V8[128] = "Position"
              V8[131] = V8[132][V8[133]]
              V8[134] = .2
              V8[133] = .01
              V8[132] = V8[131](V8[133], V8[134])
              V8[133] = "Vector2"
              V8[130][V8[128]] = V8[132]
              V8[132] = b[V8[133]]
              V8[128] = "AnchorPoint"
              V8[134] = .5
              V8[133] = "new"
              V8[131] = V8[132][V8[133]]
              V8[133] = 0
              V8[132] = V8[131](V8[133], V8[134])
              V8[130][V8[128]] = V8[132]
              V8[133] = "Color3"
              V8[132] = b[V8[133]]
              V8[135] = 255
              V8[128] = "BackgroundColor3"
              V8[134] = 170
              V8[133] = "fromRGB"
              V8[131] = V8[132][V8[133]]
              V8[133] = 0
              V8[132] = V8[131](V8[133], V8[134], V8[135])
              V8[130][V8[128]] = V8[132]
              V8[135] = 255
              V8[131] = "Stop Tween"
              V8[134] = 255
              V8[128] = "Text"
              V8[133] = "Color3"
              V8[130][V8[128]] = V8[131]
              V8[132] = b[V8[133]]
              V8[128] = "TextColor3"
              V8[133] = "fromRGB"
              V8[131] = V8[132][V8[133]]
              V8[133] = 255
              V8[132] = V8[131](V8[133], V8[134], V8[135])
              V8[131] = false
              V8[135] = 6
              V8[130][V8[128]] = V8[132]
              V8[128] = "TextScaled"
              V8[130][V8[128]] = V8[131]
              V8[134] = "Enum"
              V8[131] = 16
              V8[128] = "TextSize"
              V8[130][V8[128]] = V8[131]
              V8[128] = "TextWrapped"
              V8[131] = true
              V8[130][V8[128]] = V8[131]
              V8[128] = "Font"
              V8[133] = b[V8[134]]
              V8[134] = "Font"
              V8[132] = V8[133][V8[134]]
              V8[133] = "GothamBold"
              V8[131] = V8[132][V8[133]]
              V8[130][V8[128]] = V8[131]
              V8[131] = 0
              V8[128] = "BorderSizePixel"
              V8[130][V8[128]] = V8[131]
              V8[132] = "Instance"
              V8[134] = "UDim"
              V8[131] = b[V8[132]]
              V8[138] = 255
              V8[132] = "new"
              V8[128] = V8[131][V8[132]]
              V8[132] = "UIPadding"
              V8[131] = V8[128](V8[132])
              V8[128] = "PaddingLeft"
              V8[133] = b[V8[134]]
              V8[134] = "new"
              V8[132] = V8[133][V8[134]]
              V8[134] = 0
              V8[133] = V8[132](V8[134], V8[135])
              V8[134] = "UDim"
              V8[131][V8[128]] = V8[133]
              V8[133] = b[V8[134]]
              V8[128] = "PaddingRight"
              V8[136] = 10
              V8[134] = "new"
              V8[132] = V8[133][V8[134]]
              V8[135] = 6
              V8[134] = 0
              V8[133] = V8[132](V8[134], V8[135])
              V8[132] = V8[130]
              V8[131][V8[128]] = V8[133]
              V8[133] = "Instance"
              V8[128] = "Parent"
              V8[131][V8[128]] = V8[132]
              V8[132] = b[V8[133]]
              V8[133] = "new"
              V8[128] = V8[132][V8[133]]
              V8[133] = "UICorner"
              V8[135] = "UDim"
              V8[141] = "Duration"
              V8[132] = V8[128](V8[133])
              V8[128] = "CornerRadius"
              V8[134] = b[V8[135]]
              V8[135] = "new"
              V8[133] = V8[134][V8[135]]
              V8[135] = 0
              V8[134] = V8[133](V8[135], V8[136])
              V8[132][V8[128]] = V8[134]
              V8[134] = "Instance"
              V8[128] = "Parent"
              V8[133] = V8[130]
              V8[132][V8[128]] = V8[133]
              V8[133] = b[V8[134]]
              V8[134] = "new"
              V8[128] = V8[133][V8[134]]
              V8[134] = "UIStroke"
              V8[133] = V8[128](V8[134])
              V8[134] = V8[130]
              V8[136] = "Color3"
              V8[128] = "Parent"
              V8[133][V8[128]] = V8[134]
              V8[128] = "Color"
              V8[135] = b[V8[136]]
              V8[136] = "fromRGB"
              V8[134] = V8[135][V8[136]]
              V8[136] = 255
              V8[135] = V8[134](V8[136], V8[137], V8[138])
              V8[133][V8[128]] = V8[135]
              V8[134] = 1.5
              V8[128] = "Thickness"
              V8[137] = "Enum"
              V8[133][V8[128]] = V8[134]
              V8[128] = "Transparency"
              V8[134] = 0
              V8[133][V8[128]] = V8[134]
              V8[136] = b[V8[137]]
              V8[128] = "ApplyStrokeMode"
              V8[137] = "ApplyStrokeMode"
              V8[138] = "Done Load Script"
              V8[135] = V8[136][V8[137]]
              V8[136] = "Border"
              V8[134] = V8[135][V8[136]]
              V8[133][V8[128]] = V8[134]
              V8[134] = "MouseButton1Click"
              V8[135] = _C(228, {V8[9], l})
              V8[128] = V8[130][V8[134]]
              V8[136] = "Notification Blue X Hub"
              V8[134] = "Connect"
              V8[134] = V8[128][V8[134]]
              V8[137] = "Content"
              V8[134] = V8[134](V8[128], V8[135])
              V8[135] = "Title"
              V8[134] = {[V8[135]]=V8[136];[V8[137]]=V8[138];[V8[139]]=V8[140];[V8[141]]=V8[142]}
              V8[128] = "Notify"
              V8[128] = V8[31][V8[128]]
              V8[128] = V8[128](V8[31], V8[134])
              V8[134] = "executorName"
              V8[136] = "typeof"
              V8[128] = "Unknown"
              V8[138] = "identifyexecutor"
              b[V8[134]] = V8[128]
              V8[135] = b[V8[136]]
              V8[137] = b[V8[138]]
              V8[136] = V8[135](V8[137])
              V8[135] = "function"
              V8[134] = V8[136]==V8[135]
              if V8[134] then _pc = 470 else _pc = 858 end
            end
          else
            if _pc == 1986 then
              J = "CurrentSea"
              n = b[J]
              J = "Sea3"
              u = n==J
              if u then _pc = 426 else _pc = 72 end
            elseif _pc == 2056 then
              O = i
              if p then _pc = 2924 else _pc = 3314 end
            elseif _pc == 2085 then
              V8[39] = "pairs"
              V8[36] = {}
              V8[44] = "GetChildren"
              V8[38] = b[V8[39]]
              V8[42] = B[z]
              V8[44] = V8[42][V8[44]]
              V8[43] = {V8[44](V8[42])}
              V8[42] = {V8[38](K(V8[43]))}
              V8[39] = V8[42][1]
              V8[40] = V8[42][2]
              V8[41] = V8[42][3]
              _pc = 1901
            elseif _pc == 2099 then
              V8[16] = "Underwater City"
              V8[19] = "Vector3"
              V8[20] = 53
              V8[21] = 1384
              V8[18] = b[V8[19]]
              V8[19] = "new"
              V8[17] = V8[18][V8[19]]
              V8[19] = 61350
              V8[18] = V8[17](V8[19], V8[20], V8[21])
              V8[10] = {[V8[16]]=V8[18]}
              B[V8[15]] = V8[10]
              _pc = 3315
            elseif _pc == 2137 then
              V8[23] = {}
              V8[21] = V8[23]
              _pc = 1079
            elseif _pc == 2158 then
              return
            elseif _pc == 2213 then
              O = V8[122]
              V8[122] = U()
              V8[123] = O
              B[V8[122]] = V8[121]
              V8[125] = "sethiddenproperty"
              V8[124] = b[V8[125]]
              V8[121] = V8[124]
              if V8[124] then _pc = 1388 else _pc = 1674 end
            elseif _pc == 2215 then
              V8[145] = false
              V8[54] = "Water"
              V8[161] = "Normal"
              V8[62] = "Weapon"
              V8[156] = "NotifiFruits"
              V8[73] = false
              V8[81] = false
              V8[110] = "StartFishing"
              V8[58] = "DistanceFarm"
              V8[95] = false
              V8[180] = "AttackRaid"
              V8[154] = "EspFruit"
              V8[50] = "AutoStats"
              V8[125] = true
              V8[93] = false
              V8[163] = false
              V8[42] = "Island"
              V8[45] = false
              V8[112] = "Elite"
              V8[191] = false
              V8[108] = "MethodFish"
              V8[114] = "StopElite"
              V8[106] = "AutoMaterial"
              V8[124] = "StopChest"
              V8[192] = "MethodAimbot"
              V8[174] = "ConnectDungeon"
              V8[102] = "Boss"
              V8[132] = "BuyLegenSword"
              V8[166] = "ChangeBuff"
              V8[72] = "ActiveV4"
              V8[186] = "Tpp"
              V8[199] = false
              V8[113] = false
              V8[137] = false
              V8[152] = "HopFruits"
              V8[109] = "No Animation (Your Pos)"
              V8[177] = false
              V8[184] = "GetFruitM"
              V8[198] = "AimbotCam"
              V8[194] = "DistanceAim"
              V8[64] = "BringMob"
              V8[146] = "CloseRandom"
              V8[84] = "RanBone"
              V8[43] = {}
              V8[165] = {}
              V8[167] = false
              V8[122] = "HopChest"
              V8[87] = false
              V8[176] = "BuyChip"
              V8[171] = false
              V8[75] = false
              V8[195] = 2000
              V8[118] = "ValueChestHop"
              V8[48] = "PointStats"
              V8[92] = "Factory"
              V8[51] = false
              V8[63] = "Melee"
              V8[197] = false
              V8[131] = false
              V8[71] = false
              V8[133] = false
              V8[100] = "SBoss"
              V8[101] = ""
              V8[46] = "SelectStats"
              V8[94] = "Piraid"
              V8[130] = "Yama"
              V8[79] = false
              V8[76] = "HopAdminJoin"
              V8[138] = "Haki"
              V8[90] = "Quest"
              V8[178] = "StartRaid"
              V8[159] = 1
              V8[164] = "ChooseBuff"
              V8[86] = "StartCakeNek"
              V8[61] = "Above"
              V8[139] = false
              V8[181] = false
              V8[162] = "JoinDungeon"
              V8[143] = false
              V8[65] = true
              V8[175] = false
              V8[119] = 30
              V8[47] = {}
              V8[173] = false
              V8[168] = "FarrmDungeonHub"
              V8[85] = false
              V8[56] = "SpeedTween"
              V8[89] = false
              V8[189] = false
              V8[120] = "ChestT"
              V8[77] = false
              V8[142] = "Rain"
              V8[59] = 20
              V8[127] = false
              V8[151] = false
              V8[123] = false
              V8[91] = true
              V8[190] = "UnbreakSkill"
              V8[182] = "AuraKillIsland"
              V8[105] = ""
              V8[55] = true
              V8[78] = "StartFarmNek"
              V8[141] = false
              V8[117] = false
              V8[60] = "MethodFarm"
              V8[80] = "NearMob"
              V8[52] = "Fogg"
              V8[157] = false
              V8[97] = {}
              V8[140] = "HakiHop"
              V8[149] = false
              V8[115] = false
              V8[193] = "Near Player"
              V8[74] = "HopAfter"
              V8[196] = "AimSkill"
              V8[170] = "ReturnDungeon"
              V8[70] = "Active"
              V8[136] = "HopSword"
              V8[153] = false
              V8[179] = false
              V8[134] = "TpNpcLegenSword"
              V8[188] = "EspPlayers"
              V8[187] = false
              V8[135] = false
              V8[160] = "ModeDungeon"
              V8[99] = false
              V8[148] = "Store"
              V8[129] = false
              V8[155] = false
              V8[49] = 1
              V8[82] = "StartBoneNek"
              V8[98] = "FarmMob"
              V8[144] = "RanFruit"
              V8[69] = false
              V8[103] = false
              V8[116] = "HopElite"
              V8[68] = "UsePortalTp"
              V8[67] = 1500
              V8[96] = "SMob"
              V8[147] = false
              V8[88] = "SpawnCakePrince"
              V8[53] = false
              V8[83] = false
              V8[183] = false
              V8[104] = "MaterialFarm"
              V8[185] = false
              V8[66] = "DistanceUsePortalTp"
              V8[128] = "Rengoku"
              V8[169] = false
              V8[107] = false
              V8[158] = "PlayerDungeon"
              V8[57] = 200
              V8[121] = false
              V8[150] = "FruitTween"
              V8[126] = "Saber"
              V8[44] = "TpIsland"
              V8[172] = "RandomTrinketSpin"
              V8[111] = false
              V8[41] = {[V8[42]]=V8[43], [V8[44]]=V8[45];[V8[46]]=V8[47], [V8[48]]=V8[49], [V8[50]]=V8[51], [V8[52]]=V8[53];[V8[54]]=V8[55];[V8[56]]=V8[57], [V8[58]]=V8[59];[V8[60]]=V8[61];[V8[62]]=V8[63], [V8[64]]=V8[65];[V8[66]]=V8[67], [V8[68]]=V8[69];[V8[70]]=V8[71];[V8[72]]=V8[73], [V8[74]]=V8[75], [V8[76]]=V8[77], [V8[78]]=V8[79];[V8[80]]=V8[81], [V8[82]]=V8[83], [V8[84]]=V8[85];[V8[86]]=V8[87], [V8[88]]=V8[89];[V8[90]]=V8[91];[V8[92]]=V8[93];[V8[94]]=V8[95], [V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103];[V8[104]]=V8[105];[V8[106]]=V8[107], [V8[108]]=V8[109];[V8[110]]=V8[111], [V8[112]]=V8[113], [V8[114]]=V8[115], [V8[116]]=V8[117];[V8[118]]=V8[119];[V8[120]]=V8[121];[V8[122]]=V8[123], [V8[124]]=V8[125];[V8[126]]=V8[127], [V8[128]]=V8[129];[V8[130]]=V8[131], [V8[132]]=V8[133], [V8[134]]=V8[135];[V8[136]]=V8[137], [V8[138]]=V8[139], [V8[140]]=V8[141], [V8[142]]=V8[143], [V8[144]]=V8[145];[V8[146]]=V8[147];[V8[148]]=V8[149];[V8[150]]=V8[151], [V8[152]]=V8[153];[V8[154]]=V8[155];[V8[156]]=V8[157], [V8[158]]=V8[159], [V8[160]]=V8[161], [V8[162]]=V8[163], [V8[164]]=V8[165];[V8[166]]=V8[167];[V8[168]]=V8[169];[V8[170]]=V8[171];[V8[172]]=V8[173];[V8[174]]=V8[175];[V8[176]]=V8[177], [V8[178]]=V8[179], [V8[180]]=V8[181], [V8[182]]=V8[183], [V8[184]]=V8[185], [V8[186]]=V8[187];[V8[188]]=V8[189];[V8[190]]=V8[191], [V8[192]]=V8[193], [V8[194]]=V8[195];[V8[196]]=V8[197];[V8[198]]=V8[199]}
              V8[39] = V8[41]
              _pc = 2955
            end
          end
        else
          if _pc < 2359 then
            if _pc == 2238 then
              Q = true
              f = "World2"
              b[f] = Q
              f = "Sea: 2"
              u = "seaText"
              b[u] = f
              _pc = 331
            elseif _pc == 2239 then
              e = "Character"
              c = N[e]
              C = W(c)
              _pc = 793
            elseif _pc == 2267 then
              V8[32] = .2
              V8[31] = "wait"
              V8[30] = b[V8[31]]
              V8[31] = V8[30](V8[32])
              V8[31] = "game"
              V8[30] = b[V8[31]]
              V8[31] = "IsLoaded"
              V8[31] = V8[30][V8[31]]
              V8[31] = V8[31](V8[30])
              if V8[31] then _pc = 3055 else _pc = 2267 end
            elseif _pc == 2275 then
              V8[20] = "Vector3"
              V8[17] = "Cursed Ship"
              V8[19] = b[V8[20]]
              V8[20] = "new"
              V8[21] = 125
              V8[22] = 33182
              V8[18] = V8[19][V8[20]]
              V8[20] = 914
              V8[19] = V8[18](V8[20], V8[21], V8[22])
              V8[16] = {[V8[17]]=V8[19]}
              B[V8[15]] = V8[16]
              _pc = 3315
            elseif _pc == 2299 then
              V8[99] = "pairs"
              V8[104] = "RaidsModule"
              V8[97] = b[V8[99]]
              V8[103] = b[V8[104]]
              V8[104] = "advancedRaids"
              V8[102] = V8[103][V8[104]]
              V8[103] = {V8[97](V8[102])}
              V8[99] = V8[103][1]
              V8[101] = V8[103][3]
              V8[100] = V8[103][2]
              _pc = 2889
            elseif _pc == 2329 then
              V8[118] = B[V8[104]]
              V8[120] = "Locations"
              V8[119] = V8[118](V8[112], V8[120])
              V8[116] = V8[119]
              _pc = 1386
            elseif _pc == 2331 then
              V8[82] = "World3"
              V8[81] = b[V8[82]]
              if V8[81] then _pc = 1847 else _pc = 2903 end
            elseif _pc == 2342 then
              V8[101], V8[102] = V8[99](V8[100], V8[101])
              if V8[101] then _pc = 610 else _pc = 2299 end
            end
          else
            if _pc == 2359 then
              V8[126] = O
              V8[128] = "debug"
              V8[127] = b[V8[128]]
              V8[125] = V8[127]
              if V8[127] then _pc = 534 else _pc = 700 end
            elseif _pc == 2423 then
              V8[99] = "Auto Reconnect Dungeon"
              V8[101] = ""
              V8[106] = "_G"
              V8[100] = "Description"
              V8[98] = "Name"
              V8[96] = "AddToggle"
              V8[105] = b[V8[106]]
              V8[102] = "Default"
              V8[106] = "Settings"
              V8[104] = V8[105][V8[106]]
              V8[105] = "ConnectDungeon"
              V8[103] = V8[104][V8[105]]
              V8[105] = _C(189, {})
              V8[104] = "Callback"
              V8[96] = V8[94][V8[96]]
              V8[97] = {[V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103], [V8[104]]=V8[105]}
              V8[98] = _C(190, {E8})
              V8[96] = V8[96](V8[94], V8[97])
              V8[97] = "spawn"
              V8[96] = b[V8[97]]
              V8[97] = V8[96](V8[98])
              V8[98] = "require"
              V8[101] = "Raids"
              V8[97] = "Raid"
              V8[96] = "AddSection"
              V8[96] = V8[94][V8[96]]
              V8[96] = V8[96](V8[94], V8[97])
              V8[96] = {}
              V8[104] = "RaidsModule"
              V8[97] = "Raidslist"
              b[V8[97]] = V8[96]
              V8[97] = b[V8[98]]
              V8[100] = B[r8]
              V8[99] = V8[100][V8[101]]
              V8[98] = V8[97](V8[99])
              V8[97] = "RaidsModule"
              V8[99] = "pairs"
              b[V8[97]] = V8[98]
              V8[97] = b[V8[99]]
              V8[103] = b[V8[104]]
              V8[104] = "raids"
              V8[102] = V8[103][V8[104]]
              V8[103] = {V8[97](V8[102])}
              V8[100] = V8[103][2]
              V8[101] = V8[103][3]
              V8[99] = V8[103][1]
              _pc = 2342
            elseif _pc == 2434 then
              V8[5] = "World2"
              V8[4] = b[V8[5]]
              if V8[4] then _pc = 3357 else _pc = 373 end
            elseif _pc == 2441 then
              V8[22] = -1937
              V8[18] = "Submerged Island"
              V8[23] = 9755
              V8[21] = "Vector3"
              V8[20] = b[V8[21]]
              V8[21] = "new"
              V8[24] = 14896
              V8[19] = V8[20][V8[21]]
              V8[21] = 10506
              V8[20] = V8[19](V8[21], V8[22], V8[23])
              V8[25] = 105
              V8[23] = "Vector3"
              V8[19] = "Temple of Time"
              V8[22] = b[V8[23]]
              V8[23] = "new"
              V8[21] = V8[22][V8[23]]
              V8[23] = 28604
              V8[22] = V8[21](V8[23], V8[24], V8[25])
              V8[17] = {[V8[18]]=V8[20], [V8[19]]=V8[22]}
              B[V8[15]] = V8[17]
              _pc = 3315
            elseif _pc == 2546 then
              V8[45] = "table"
              V8[46] = "Name"
              V8[44] = b[V8[45]]
              V8[45] = "insert"
              V8[38] = V8[41]
              V8[43] = V8[44][V8[45]]
              V8[38] = nil
              V8[45] = V8[42][V8[46]]
              V8[44] = V8[43](V8[36], V8[45])
              V8[42] = nil
              _pc = 1901
            elseif _pc == 2554 then
              V8[3] = O
              V8[4] = not k8
              V8[2] = V8[4]
              if V8[4] then _pc = 2734 else _pc = 720 end
            elseif _pc == 2595 then
              V8[104] = "Options"
              V8[102] = "Description"
              V8[108] = "Callback"
              V8[97] = "AddDropdown"
              V8[106] = "Raidslist"
              V8[107] = ""
              V8[100] = "Name"
              V8[101] = "Select Chip"
              V8[105] = b[V8[106]]
              V8[97] = V8[94][V8[97]]
              V8[106] = "Default"
              V8[103] = ""
              V8[109] = _C(191, {})
              V8[117] = "_G"
              V8[99] = {[V8[100]]=V8[101];[V8[102]]=V8[103], [V8[104]]=V8[105], [V8[106]]=V8[107];[V8[108]]=V8[109]}
              V8[97] = V8[97](V8[94], V8[99])
              V8[103] = "Mua Chip"
              V8[100] = "Name"
              V8[108] = "_G"
              V8[107] = b[V8[108]]
              V8[97] = "AddToggle"
              V8[101] = "Auto Buy Chip"
              V8[102] = "Description"
              V8[108] = "Settings"
              V8[104] = "Default"
              V8[106] = V8[107][V8[108]]
              V8[107] = "BuyChip"
              V8[105] = V8[106][V8[107]]
              V8[107] = _C(192, {})
              V8[106] = "Callback"
              V8[97] = V8[94][V8[97]]
              V8[99] = {[V8[100]]=V8[101], [V8[102]]=V8[103];[V8[104]]=V8[105];[V8[106]]=V8[107]}
              V8[103] = "Bắt Đầu Tập Kích"
              V8[97] = V8[97](V8[94], V8[99])
              V8[100] = _C(193, {j, r8})
              V8[102] = "Description"
              V8[99] = "spawn"
              V8[101] = "Auto Start Raid"
              V8[111] = "_G"
              V8[97] = b[V8[99]]
              V8[99] = V8[97](V8[100])
              V8[108] = "_G"
              V8[100] = "Name"
              V8[107] = b[V8[108]]
              V8[104] = "Default"
              V8[97] = "AddToggle"
              V8[108] = "Settings"
              V8[106] = V8[107][V8[108]]
              V8[97] = V8[94][V8[97]]
              V8[107] = "StartRaid"
              V8[105] = V8[106][V8[107]]
              V8[109] = "_G"
              V8[106] = "Callback"
              V8[107] = _C(194, {})
              V8[99] = {[V8[100]]=V8[101], [V8[102]]=V8[103], [V8[104]]=V8[105];[V8[106]]=V8[107]}
              V8[101] = "Auto Farm Raid"
              V8[97] = V8[97](V8[94], V8[99])
              V8[99] = "spawn"
              V8[104] = "Default"
              V8[97] = b[V8[99]]
              V8[100] = _C(195, {j, l;c})
              V8[108] = "_G"
              V8[99] = V8[97](V8[100])
              V8[100] = "Name"
              V8[103] = "Cày Tập Kích"
              V8[102] = "Description"
              V8[107] = b[V8[108]]
              V8[108] = "Settings"
              V8[106] = V8[107][V8[108]]
              V8[107] = "AttackRaid"
              V8[113] = "_G"
              V8[105] = V8[106][V8[107]]
              V8[106] = "Callback"
              V8[107] = _C(196, {})
              V8[97] = "AddToggle"
              V8[99] = {[V8[100]]=V8[101];[V8[102]]=V8[103];[V8[104]]=V8[105], [V8[106]]=V8[107]}
              V8[103] = 1
              V8[100] = 4
              V8[97] = V8[94][V8[97]]
              V8[101] = 3
              V8[97] = V8[97](V8[94], V8[99])
              V8[102] = 2
              V8[99] = 5
              V8[105] = "Default"
              V8[97] = {V8[99], V8[100], V8[101], V8[102], V8[103]}
              V8[99] = "NumberIslandRaid"
              b[V8[99]] = V8[97]
              V8[104] = ""
              V8[100] = "GetIslandRaid"
              V8[99] = _C(197, {l})
              b[V8[100]] = V8[99]
              V8[99] = _C(198, {l})
              V8[100] = "CheckMobRaidFruit"
              V8[102] = "Kill Aura Island 4 & 5"
              b[V8[100]] = V8[99]
              V8[100] = "spawn"
              V8[99] = b[V8[100]]
              V8[103] = "Description"
              V8[101] = _C(199, {j, l;V8[72], V8[19]})
              V8[100] = V8[99](V8[101])
              V8[108] = b[V8[109]]
              V8[101] = "Name"
              V8[109] = "Settings"
              V8[107] = V8[108][V8[109]]
              V8[108] = "AuraKillIsland"
              V8[106] = V8[107][V8[108]]
              V8[99] = "AddToggle"
              V8[108] = _C(200, {})
              V8[107] = "Callback"
              V8[99] = V8[94][V8[99]]
              V8[100] = {[V8[101]]=V8[102];[V8[103]]=V8[104];[V8[105]]=V8[106];[V8[107]]=V8[108]}
              V8[102] = "Auto Awakening Fruits"
              V8[105] = "Default"
              V8[110] = _C(201, {})
              V8[101] = "Name"
              V8[103] = "Description"
              V8[104] = ""
              V8[109] = "_G"
              V8[99] = V8[99](V8[94], V8[100])
              V8[108] = b[V8[109]]
              V8[109] = "Settings"
              V8[107] = V8[108][V8[109]]
              V8[108] = "Awa"
              V8[106] = V8[107][V8[108]]
              V8[107] = "Callback"
              V8[108] = _C(202, {})
              V8[99] = "AddToggle"
              V8[100] = {[V8[101]]=V8[102], [V8[103]]=V8[104];[V8[105]]=V8[106], [V8[107]]=V8[108]}
              V8[109] = "_G"
              V8[99] = V8[94][V8[99]]
              V8[99] = V8[99](V8[94], V8[100])
              V8[100] = "spawn"
              V8[99] = b[V8[100]]
              V8[104] = "Lấy Trái Dưới 1M Beli"
              V8[101] = _C(203, {})
              V8[102] = "Get Fruits Under 1M Beli"
              V8[100] = V8[99](V8[101])
              V8[103] = "Description"
              V8[101] = "Name"
              V8[105] = "Default"
              V8[99] = "AddToggle"
              V8[99] = V8[94][V8[99]]
              V8[108] = b[V8[109]]
              V8[109] = "Settings"
              V8[107] = V8[108][V8[109]]
              V8[108] = "GetFruitM"
              V8[106] = V8[107][V8[108]]
              V8[107] = "Callback"
              V8[108] = _C(204, {})
              V8[100] = {[V8[101]]=V8[102], [V8[103]]=V8[104], [V8[105]]=V8[106];[V8[107]]=V8[108]}
              V8[99] = V8[99](V8[94], V8[100])
              V8[101] = _C(205, {V8[23];b8})
              V8[100] = "spawn"
              V8[106] = "Options"
              V8[99] = b[V8[100]]
              V8[102] = ""
              V8[100] = V8[99](V8[101])
              V8[107] = "Default"
              V8[101] = "Player"
              V8[99] = "MakeTab"
              V8[105] = ""
              V8[100] = {V8[101];V8[102]}
              V8[99] = V8[31][V8[99]]
              V8[99] = V8[99](V8[31], V8[100])
              V8[101] = "Player"
              V8[100] = "AddSection"
              V8[100] = V8[99][V8[100]]
              V8[109] = "Callback"
              V8[104] = "Description"
              V8[103] = "Select Player"
              V8[108] = ""
              V8[100] = V8[100](V8[99], V8[101])
              V8[102] = "Name"
              V8[100] = "AddDropdown"
              V8[101] = {[V8[102]]=V8[103], [V8[104]]=V8[105], [V8[106]]=V8[36];[V8[107]]=V8[108];[V8[109]]=V8[110]}
              V8[100] = V8[99][V8[100]]
              V8[109] = "Callback"
              V8[104] = "Refresh Player"
              V8[105] = "Description"
              V8[108] = .5
              V8[100] = V8[100](V8[99], V8[101])
              V8[103] = "Name"
              V8[107] = "Debounce"
              V8[101] = "PlayerDropdown"
              V8[106] = ""
              b[V8[101]] = V8[100]
              V8[110] = _C(206, {})
              V8[101] = "AddButton"
              V8[102] = {[V8[103]]=V8[104];[V8[105]]=V8[106], [V8[107]]=V8[108], [V8[109]]=V8[110]}
              V8[103] = "Name"
              V8[104] = "Teleport To Player"
              V8[106] = ""
              V8[105] = "Description"
              V8[101] = V8[99][V8[101]]
              V8[107] = "Default"
              V8[101] = V8[101](V8[99], V8[102])
              V8[110] = b[V8[111]]
              V8[111] = "Settings"
              V8[101] = "AddToggle"
              V8[109] = V8[110][V8[111]]
              V8[110] = "Tpp"
              V8[108] = V8[109][V8[110]]
              V8[101] = V8[99][V8[101]]
              V8[110] = _C(207, {})
              V8[109] = "Callback"
              V8[102] = {[V8[103]]=V8[104], [V8[105]]=V8[106];[V8[107]]=V8[108], [V8[109]]=V8[110]}
              V8[104] = "ESP Player"
              V8[101] = V8[101](V8[99], V8[102])
              V8[102] = "spawn"
              V8[107] = "Default"
              V8[105] = "Description"
              V8[106] = ""
              V8[101] = b[V8[102]]
              V8[111] = "_G"
              V8[103] = _C(208, {V8[19]})
              V8[102] = V8[101](V8[103])
              V8[110] = b[V8[111]]
              V8[103] = "Name"
              V8[111] = "Settings"
              V8[109] = V8[110][V8[111]]
              V8[110] = "EspPlayers"
              V8[101] = "AddToggle"
              V8[108] = V8[109][V8[110]]
              V8[109] = "Callback"
              V8[111] = "_G"
              V8[101] = V8[99][V8[101]]
              V8[110] = _C(209, {})
              V8[102] = {[V8[103]]=V8[104], [V8[105]]=V8[106], [V8[107]]=V8[108];[V8[109]]=V8[110]}
              V8[101] = V8[101](V8[99], V8[102])
              V8[102] = "CreateEspPlayer"
              V8[101] = _C(210, {j, R;l})
              b[V8[102]] = V8[101]
              V8[101] = _C(211, {z})
              V8[102] = "CheckEspPlayer"
              V8[103] = _C(212, {})
              b[V8[102]] = V8[101]
              V8[102] = "DestroyEspPlayer"
              V8[106] = ""
              V8[101] = _C(213, {z})
              V8[107] = "Default"
              b[V8[102]] = V8[101]
              V8[104] = "Use Unbreakable Skill"
              V8[102] = "spawn"
              V8[101] = b[V8[102]]
              V8[102] = V8[101](V8[103])
              V8[110] = b[V8[111]]
              V8[101] = "AddToggle"
              V8[111] = "Settings"
              V8[109] = V8[110][V8[111]]
              V8[105] = "Description"
              V8[103] = "Name"
              V8[110] = "UnbreakSkill"
              V8[101] = V8[99][V8[101]]
              V8[108] = V8[109][V8[110]]
              V8[109] = "Callback"
              V8[110] = _C(214, {})
              V8[102] = {[V8[103]]=V8[104], [V8[105]]=V8[106], [V8[107]]=V8[108];[V8[109]]=V8[110]}
              V8[105] = "Description"
              V8[109] = "Near Player"
              V8[106] = ""
              V8[110] = "Select Player"
              V8[107] = "Options"
              V8[101] = V8[101](V8[99], V8[102])
              V8[104] = "Method Aimbot Player"
              V8[108] = {V8[109], V8[110]}
              V8[103] = _C(215, {d})
              V8[102] = "spawn"
              V8[101] = b[V8[102]]
              V8[109] = "Default"
              V8[102] = V8[101](V8[103])
              V8[101] = "AddDropdown"
              V8[103] = "Name"
              V8[112] = b[V8[113]]
              V8[113] = "Settings"
              V8[111] = V8[112][V8[113]]
              V8[113] = "Default"
              V8[112] = "MethodAimbot"
              V8[110] = V8[111][V8[112]]
              V8[111] = "Callback"
              V8[112] = _C(216, {})
              V8[102] = {[V8[103]]=V8[104], [V8[105]]=V8[106], [V8[107]]=V8[108], [V8[109]]=V8[110], [V8[111]]=V8[112]}
              V8[105] = "Description"
              V8[112] = 1
              V8[110] = 5000
              V8[101] = V8[99][V8[101]]
              V8[111] = "Increment"
              V8[104] = "Distance Aimbot"
              V8[103] = "Name"
              V8[106] = ""
              V8[108] = 500
              V8[107] = "Min"
              V8[109] = "Max"
              V8[101] = V8[101](V8[99], V8[102])
              V8[116] = b[V8[117]]
              V8[117] = "Settings"
              V8[115] = V8[116][V8[117]]
              V8[116] = "DistanceAim"
              V8[114] = V8[115][V8[116]]
              V8[116] = _C(217, {})
              V8[115] = "Callback"
              V8[102] = {[V8[103]]=V8[104], [V8[105]]=V8[106], [V8[107]]=V8[108];[V8[109]]=V8[110], [V8[111]]=V8[112], [V8[113]]=V8[114], [V8[115]]=V8[116]}
              V8[104] = "Aimbot Skill Near Player"
              V8[111] = "_G"
              V8[101] = "AddSlider"
              V8[106] = ""
              V8[105] = "Description"
              V8[103] = "Name"
              V8[101] = V8[99][V8[101]]
              V8[101] = V8[101](V8[99], V8[102])
              V8[110] = b[V8[111]]
              V8[107] = "Default"
              V8[111] = "Settings"
              V8[109] = V8[110][V8[111]]
              V8[111] = "_G"
              V8[110] = "AimSkill"
              V8[108] = V8[109][V8[110]]
              V8[109] = "Callback"
              V8[101] = "AddToggle"
              V8[110] = _C(218, {})
              V8[102] = {[V8[103]]=V8[104], [V8[105]]=V8[106];[V8[107]]=V8[108], [V8[109]]=V8[110]}
              V8[101] = V8[99][V8[101]]
              V8[101] = V8[101](V8[99], V8[102])
              V8[101] = _C(219, {l;j, z})
              V8[107] = "Default"
              V8[103] = "task"
              V8[102] = "GetPlayerAimbot"
              b[V8[102]] = V8[101]
              V8[102] = b[V8[103]]
              V8[103] = "spawn"
              V8[104] = "Aimbot Camera Near Player"
              V8[106] = ""
              V8[101] = V8[102][V8[103]]
              V8[103] = _C(220, {})
              V8[102] = V8[101](V8[103])
              V8[110] = b[V8[111]]
              V8[101] = "AddToggle"
              V8[103] = "Name"
              V8[111] = "Settings"
              V8[105] = "Description"
              V8[109] = V8[110][V8[111]]
              V8[110] = "AimbotCam"
              V8[108] = V8[109][V8[110]]
              V8[101] = V8[99][V8[101]]
              V8[109] = "Callback"
              V8[110] = _C(221, {})
              V8[102] = {[V8[103]]=V8[104];[V8[105]]=V8[106], [V8[107]]=V8[108], [V8[109]]=V8[110]}
              V8[103] = "task"
              V8[101] = V8[101](V8[99], V8[102])
              V8[104] = ""
              V8[106] = "getgenv"
              V8[102] = b[V8[103]]
              V8[103] = "spawn"
              V8[101] = V8[102][V8[103]]
              V8[103] = _C(222, {D8})
              V8[102] = V8[101](V8[103])
              V8[101] = "MakeTab"
              V8[101] = V8[31][V8[101]]
              V8[103] = "Soon"
              V8[102] = {V8[103], V8[104]}
              V8[101] = V8[101](V8[31], V8[102])
              V8[104] = O
              V8[102] = U()
              V8[103] = _C(223, {A})
              B[V8[102]] = V8[103]
              V8[105] = b[V8[106]]
              V8[103] = V8[105]
              if V8[105] then _pc = 1110 else _pc = 1640 end
            elseif _pc == 2606 then
              A = "ReplicatedStorage"
              W = "game"
              j = b[W]
              W = "GetService"
              W = j[W]
              W = W(j, A)
              j = "Remotes"
              N = W[j]
              j = "CommF_"
              z = N[j]
              W = "Pirates"
              N = "InvokeServer"
              j = "SetTeam2"
              N = z[N]
              N = N(z, j, W)
              _pc = 3002
            end
          end
        end
      else
        if _pc < 3055 then
          if _pc < 2878 then
            if _pc == 2708 then
              V8[94] = "Default"
              V8[91] = "Description"
              V8[99] = "Have Animation (Near Water)"
              V8[92] = "Chọn Nguyên Liệu Cày"
              V8[98] = "_G"
              V8[89] = "Name"
              V8[90] = "Select Material Farm"
              V8[93] = "Options"
              V8[87] = "AddDropdown"
              V8[97] = b[V8[98]]
              V8[98] = "Settings"
              V8[96] = V8[97][V8[98]]
              V8[97] = "MaterialFarm"
              V8[95] = V8[96][V8[97]]
              V8[97] = _C(122, {})
              V8[96] = "Callback"
              V8[88] = {[V8[89]]=V8[90], [V8[91]]=V8[92], [V8[93]]=V8[82];[V8[94]]=V8[95], [V8[96]]=V8[97]}
              V8[97] = "_G"
              V8[91] = "Description"
              V8[87] = V8[70][V8[87]]
              V8[87] = V8[87](V8[70], V8[88])
              V8[93] = "Default"
              V8[89] = "Name"
              V8[90] = "Auto Farm Material"
              V8[92] = "Cày Nguyên Liệu"
              V8[96] = b[V8[97]]
              V8[97] = "Settings"
              V8[95] = V8[96][V8[97]]
              V8[96] = "AutoMaterial"
              V8[94] = V8[95][V8[96]]
              V8[95] = "Callback"
              V8[87] = "AddToggle"
              V8[96] = _C(123, {})
              V8[88] = {[V8[89]]=V8[90], [V8[91]]=V8[92], [V8[93]]=V8[94];[V8[95]]=V8[96]}
              V8[87] = V8[70][V8[87]]
              V8[89] = "PosMobMaterial"
              V8[87] = V8[87](V8[70], V8[88])
              V8[87] = {}
              V8[92] = "Layers"
              V8[102] = "_G"
              V8[95] = ""
              V8[88] = "MobMaterialFarm"
              b[V8[88]] = V8[87]
              V8[94] = "Description"
              V8[88] = nil
              V8[98] = "No Animation (Your Pos)"
              V8[91] = _C(124, {})
              V8[90] = "spawn"
              V8[93] = "Method Fishing"
              b[V8[89]] = V8[88]
              V8[89] = b[V8[90]]
              V8[90] = V8[89](V8[91])
              V8[103] = .748277724
              V8[90] = "spawn"
              V8[89] = b[V8[90]]
              V8[91] = _C(125, {l, V8[71], V8[19]})
              V8[90] = V8[89](V8[91])
              V8[89] = "MakeTab"
              V8[91] = "Stack Farm"
              V8[90] = {V8[91], V8[92]}
              V8[89] = V8[31][V8[89]]
              V8[104] = "Default"
              V8[89] = V8[89](V8[31], V8[90])
              V8[96] = "Options"
              V8[90] = "AddSection"
              V8[91] = "Fishing"
              V8[92] = "Name"
              V8[90] = V8[89][V8[90]]
              V8[97] = {V8[98], V8[99]}
              V8[90] = V8[90](V8[89], V8[91])
              V8[98] = "Default"
              V8[101] = b[V8[102]]
              V8[102] = "Settings"
              V8[100] = V8[101][V8[102]]
              V8[101] = "MethodFish"
              V8[99] = V8[100][V8[101]]
              V8[101] = _C(126, {})
              V8[100] = "Callback"
              V8[90] = "AddDropdown"
              V8[91] = {[V8[92]]=V8[93], [V8[94]]=V8[95];[V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101]}
              V8[90] = V8[89][V8[90]]
              V8[92] = "Name"
              V8[100] = "_G"
              V8[94] = "Description"
              V8[96] = "Default"
              V8[95] = "Bắt Đầu Câu Cá"
              V8[93] = "Start Auto Fishing"
              V8[90] = V8[90](V8[89], V8[91])
              V8[99] = b[V8[100]]
              V8[100] = "Settings"
              V8[98] = V8[99][V8[100]]
              V8[99] = "StartFishing"
              V8[97] = V8[98][V8[99]]
              V8[99] = _C(127, {})
              V8[100] = "_G"
              V8[90] = "AddToggle"
              V8[90] = V8[89][V8[90]]
              V8[98] = "Callback"
              V8[91] = {[V8[92]]=V8[93], [V8[94]]=V8[95], [V8[96]]=V8[97], [V8[98]]=V8[99]}
              V8[90] = V8[90](V8[89], V8[91])
              V8[96] = "Default"
              V8[92] = "task"
              V8[94] = "Description"
              V8[91] = b[V8[92]]
              V8[92] = "spawn"
              V8[93] = "Auto Farm Elite Hunter"
              V8[90] = V8[91][V8[92]]
              V8[92] = _C(128, {d;A, C, r8, l})
              V8[91] = V8[90](V8[92])
              V8[91] = "Farm Elite Hunter"
              V8[90] = "AddSection"
              V8[90] = V8[89][V8[90]]
              V8[92] = "Name"
              V8[90] = V8[90](V8[89], V8[91])
              V8[99] = b[V8[100]]
              V8[90] = "AddToggle"
              V8[100] = "Settings"
              V8[90] = V8[89][V8[90]]
              V8[95] = ""
              V8[98] = V8[99][V8[100]]
              V8[99] = "Elite"
              V8[97] = V8[98][V8[99]]
              V8[98] = "Callback"
              V8[100] = 0
              V8[108] = "_G"
              V8[102] = 0
              V8[99] = _C(129, {})
              V8[91] = {[V8[92]]=V8[93];[V8[94]]=V8[95], [V8[96]]=V8[97], [V8[98]]=V8[99]}
              V8[90] = V8[90](V8[89], V8[91])
              V8[95] = .748277724
              V8[94] = -2822.91406
              V8[92] = "CFrame"
              V8[97] = .66338563
              V8[91] = b[V8[92]]
              V8[92] = "new"
              V8[90] = V8[91][V8[92]]
              V8[93] = 313.063995
              V8[99] = 1
              V8[101] = -0.66338563
              V8[96] = 0
              V8[98] = 0
              V8[92] = -5417.66406
              V8[91] = V8[90](V8[92], V8[93], V8[94], V8[95], V8[96], V8[97], V8[98], V8[99], V8[100], V8[101], V8[102], V8[103])
              V8[90] = "PosQuestElite"
              V8[103] = 1
              V8[102] = "_G"
              V8[92] = "Diablo"
              b[V8[90]] = V8[91]
              V8[98] = "Default"
              V8[94] = "Urban"
              V8[93] = "Deandre"
              V8[90] = {V8[92];V8[93], V8[94]}
              V8[96] = "Description"
              V8[97] = "Dừng Cày Elite Khi Có Key Râu Đen / Chén Thánh"
              V8[92] = "Elitelist"
              b[V8[92]] = V8[90]
              V8[94] = _C(130, {V8[19];l, r8})
              V8[93] = "spawn"
              V8[92] = b[V8[93]]
              V8[93] = V8[92](V8[94])
              V8[94] = "Name"
              V8[101] = b[V8[102]]
              V8[95] = "Stop Farm Elite If God's Chalice"
              V8[102] = "Settings"
              V8[100] = V8[101][V8[102]]
              V8[101] = "StopElite"
              V8[99] = V8[100][V8[101]]
              V8[101] = _C(131, {})
              V8[92] = "AddToggle"
              V8[100] = "Callback"
              V8[102] = "_G"
              V8[93] = {[V8[94]]=V8[95], [V8[96]]=V8[97];[V8[98]]=V8[99];[V8[100]]=V8[101]}
              V8[97] = ""
              V8[96] = "Description"
              V8[92] = V8[89][V8[92]]
              V8[92] = V8[92](V8[89], V8[93])
              V8[95] = "Hop Server Farm Elite Hunter"
              V8[98] = "Default"
              V8[94] = "Name"
              V8[101] = b[V8[102]]
              V8[102] = "Settings"
              V8[100] = V8[101][V8[102]]
              V8[101] = "HopElite"
              V8[102] = "Increment"
              V8[99] = V8[100][V8[101]]
              V8[101] = _C(132, {})
              V8[100] = "Callback"
              V8[93] = {[V8[94]]=V8[95], [V8[96]]=V8[97];[V8[98]]=V8[99];[V8[100]]=V8[101]}
              V8[92] = "AddToggle"
              V8[101] = 100
              V8[95] = "Value Chest Hop Server"
              V8[94] = "Name"
              V8[97] = ""
              V8[98] = "Min"
              V8[92] = V8[89][V8[92]]
              V8[100] = "Max"
              V8[92] = V8[92](V8[89], V8[93])
              V8[92] = "AddSection"
              V8[99] = 20
              V8[92] = V8[89][V8[92]]
              V8[93] = "Farm Chest"
              V8[92] = V8[92](V8[89], V8[93])
              V8[96] = "Description"
              V8[107] = b[V8[108]]
              V8[108] = "Settings"
              V8[106] = V8[107][V8[108]]
              V8[92] = "AddSlider"
              V8[107] = "ValueChestHop"
              V8[105] = V8[106][V8[107]]
              V8[92] = V8[89][V8[92]]
              V8[107] = _C(133, {})
              V8[106] = "Callback"
              V8[93] = {[V8[94]]=V8[95], [V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103];[V8[104]]=V8[105], [V8[106]]=V8[107]}
              V8[94] = "Name"
              V8[96] = "Description"
              V8[92] = V8[92](V8[89], V8[93])
              V8[98] = "Default"
              V8[102] = "_G"
              V8[95] = "Auto Farm Collect Chest"
              V8[101] = b[V8[102]]
              V8[103] = "_G"
              V8[102] = "Settings"
              V8[97] = "Cày Nhặt Rương"
              V8[100] = V8[101][V8[102]]
              V8[101] = "ChestT"
              V8[92] = "AddToggle"
              V8[99] = V8[100][V8[101]]
              V8[101] = _C(134, {})
              V8[100] = "Callback"
              V8[93] = {[V8[94]]=V8[95], [V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101]}
              V8[97] = "Description"
              V8[98] = "Dừng Nhặt Rương Khi Có Key Râu Đen / Chén Thánh"
              V8[95] = _C(135, {l;I;V8[19]})
              V8[92] = V8[89][V8[92]]
              V8[96] = "Stop Collect Chest If Fist of Darkness / God's Chalice"
              V8[94] = "spawn"
              V8[92] = V8[92](V8[89], V8[93])
              V8[92] = 0
              V8[93] = "CountChest"
              b[V8[93]] = V8[92]
              V8[93] = b[V8[94]]
              V8[94] = V8[93](V8[95])
              V8[95] = "task"
              V8[99] = "Default"
              V8[94] = b[V8[95]]
              V8[95] = "spawn"
              V8[93] = V8[94][V8[95]]
              V8[95] = _C(136, {d;M})
              V8[94] = V8[93](V8[95])
              V8[102] = b[V8[103]]
              V8[103] = "Settings"
              V8[95] = "Name"
              V8[101] = V8[102][V8[103]]
              V8[102] = "StopChest"
              V8[100] = V8[101][V8[102]]
              V8[101] = "Callback"
              V8[102] = _C(137, {})
              V8[93] = "AddToggle"
              V8[94] = {[V8[95]]=V8[96], [V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102]}
              V8[97] = "Description"
              V8[98] = "Đổi Server Cày Rương"
              V8[93] = V8[89][V8[93]]
              V8[99] = "Default"
              V8[103] = "_G"
              V8[95] = "Name"
              V8[93] = V8[93](V8[89], V8[94])
              V8[102] = b[V8[103]]
              V8[96] = "Hop Server Farm Chest"
              V8[103] = "Settings"
              V8[101] = V8[102][V8[103]]
              V8[102] = "HopChest"
              V8[100] = V8[101][V8[102]]
              V8[101] = "Callback"
              V8[93] = "AddToggle"
              V8[102] = _C(138, {})
              V8[104] = "_G"
              V8[93] = V8[89][V8[93]]
              V8[94] = {[V8[95]]=V8[96];[V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102]}
              V8[96] = "Swords"
              V8[93] = V8[93](V8[89], V8[94])
              V8[95] = "Item Farm"
              V8[94] = {V8[95], V8[96]}
              V8[98] = "Description"
              V8[93] = "MakeTab"
              V8[95] = "Farm Sword"
              V8[93] = V8[31][V8[93]]
              V8[93] = V8[93](V8[31], V8[94])
              V8[94] = "AddSection"
              V8[94] = V8[93][V8[94]]
              V8[96] = "Name"
              V8[99] = ""
              V8[100] = "Default"
              V8[97] = "Auto Farm Saber [ Fully ]"
              V8[94] = V8[94](V8[93], V8[95])
              V8[103] = b[V8[104]]
              V8[94] = "AddToggle"
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[103] = "Saber"
              V8[101] = V8[102][V8[103]]
              V8[102] = "Callback"
              V8[103] = _C(139, {})
              V8[95] = {[V8[96]]=V8[97];[V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103]}
              V8[104] = "_G"
              V8[97] = "Auto Farm Rengoku [ Fully ]"
              V8[94] = V8[93][V8[94]]
              V8[94] = V8[94](V8[93], V8[95])
              V8[98] = "Description"
              V8[99] = ""
              V8[95] = "spawn"
              V8[94] = b[V8[95]]
              V8[96] = _C(140, {V8[21];j;r8;c;V8[19], A;d;B8})
              V8[95] = V8[94](V8[96])
              V8[96] = "Name"
              V8[103] = b[V8[104]]
              V8[100] = "Default"
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[94] = "AddToggle"
              V8[103] = "Rengoku"
              V8[101] = V8[102][V8[103]]
              V8[102] = "Callback"
              V8[103] = _C(141, {})
              V8[95] = {[V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101];[V8[102]]=V8[103]}
              V8[94] = V8[93][V8[94]]
              V8[98] = "Description"
              V8[96] = _C(142, {V8[21];V8[19], r8, B8})
              V8[94] = V8[94](V8[93], V8[95])
              V8[95] = "spawn"
              V8[94] = b[V8[95]]
              V8[100] = "Default"
              V8[95] = V8[94](V8[96])
              V8[99] = ""
              V8[96] = "Name"
              V8[105] = "_G"
              V8[97] = "Auto Farm Yama [ Fully ]"
              V8[94] = "AddToggle"
              V8[104] = "_G"
              V8[94] = V8[93][V8[94]]
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[103] = "Yama"
              V8[101] = V8[102][V8[103]]
              V8[103] = _C(143, {})
              V8[102] = "Callback"
              V8[104] = "_G"
              V8[95] = {[V8[96]]=V8[97];[V8[98]]=V8[99];[V8[100]]=V8[101];[V8[102]]=V8[103]}
              V8[97] = "Auto Buy Legendary Sword"
              V8[94] = V8[94](V8[93], V8[95])
              V8[95] = "spawn"
              V8[96] = _C(144, {V8[21], V8[19];r8, B8})
              V8[94] = b[V8[95]]
              V8[95] = V8[94](V8[96])
              V8[99] = ""
              V8[100] = "Default"
              V8[96] = "Name"
              V8[98] = "Description"
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[103] = "BuyLegenSword"
              V8[101] = V8[102][V8[103]]
              V8[102] = "Callback"
              V8[103] = _C(145, {})
              V8[95] = {[V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103]}
              V8[97] = "Teleport To Npc Buy Legendary Sword"
              V8[99] = ""
              V8[100] = "Default"
              V8[104] = "_G"
              V8[94] = "AddToggle"
              V8[94] = V8[93][V8[94]]
              V8[94] = V8[94](V8[93], V8[95])
              V8[95] = "spawn"
              V8[94] = b[V8[95]]
              V8[96] = _C(146, {V8[21], r8;B8})
              V8[98] = "Description"
              V8[95] = V8[94](V8[96])
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[96] = "Name"
              V8[102] = V8[103][V8[104]]
              V8[103] = "TpNpcLegenSword"
              V8[104] = "_G"
              V8[94] = "AddToggle"
              V8[101] = V8[102][V8[103]]
              V8[102] = "Callback"
              V8[94] = V8[93][V8[94]]
              V8[103] = _C(147, {})
              V8[95] = {[V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103]}
              V8[94] = V8[94](V8[93], V8[95])
              V8[96] = _C(148, {V8[19]})
              V8[95] = "spawn"
              V8[94] = b[V8[95]]
              V8[102] = "Callback"
              V8[98] = "Description"
              V8[97] = "Buy True Triple Katana"
              V8[100] = "Debounce"
              V8[101] = .5
              V8[95] = V8[94](V8[96])
              V8[96] = "Name"
              V8[99] = ""
              V8[103] = _C(149, {V8[21], r8;B8})
              V8[95] = {[V8[96]]=V8[97];[V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103]}
              V8[96] = "Name"
              V8[98] = "Description"
              V8[100] = "Default"
              V8[97] = "Hop Server Farm Sword"
              V8[94] = "AddButton"
              V8[94] = V8[93][V8[94]]
              V8[99] = ""
              V8[94] = V8[94](V8[93], V8[95])
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[103] = "HopSword"
              V8[104] = "_G"
              V8[101] = V8[102][V8[103]]
              V8[102] = "Callback"
              V8[103] = _C(150, {})
              V8[95] = {[V8[96]]=V8[97];[V8[98]]=V8[99], [V8[100]]=V8[101], [V8[102]]=V8[103]}
              V8[94] = "AddToggle"
              V8[97] = "Auto Buy Craft Haki Colors"
              V8[94] = V8[93][V8[94]]
              V8[94] = V8[94](V8[93], V8[95])
              V8[95] = "Farm Haki Colors"
              V8[94] = "AddSection"
              V8[94] = V8[93][V8[94]]
              V8[100] = "Default"
              V8[96] = "Name"
              V8[94] = V8[94](V8[93], V8[95])
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[98] = "Description"
              V8[103] = "Haki"
              V8[101] = V8[102][V8[103]]
              V8[103] = _C(151, {})
              V8[104] = "_G"
              V8[99] = ""
              V8[102] = "Callback"
              V8[94] = "AddToggle"
              V8[95] = {[V8[96]]=V8[97];[V8[98]]=V8[99], [V8[100]]=V8[101];[V8[102]]=V8[103]}
              V8[96] = _C(152, {})
              V8[94] = V8[93][V8[94]]
              V8[94] = V8[94](V8[93], V8[95])
              V8[95] = "spawn"
              V8[99] = ""
              V8[97] = "Hop Server Buy Craft Haki Colors"
              V8[94] = b[V8[95]]
              V8[98] = "Description"
              V8[100] = "Default"
              V8[95] = V8[94](V8[96])
              V8[96] = "Name"
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[94] = "AddToggle"
              V8[103] = "HakiHop"
              V8[94] = V8[93][V8[94]]
              V8[101] = V8[102][V8[103]]
              V8[103] = _C(153, {})
              V8[102] = "Callback"
              V8[95] = {[V8[96]]=V8[97];[V8[98]]=V8[99];[V8[100]]=V8[101], [V8[102]]=V8[103]}
              V8[96] = "Name"
              V8[100] = "Default"
              V8[98] = "Description"
              V8[94] = V8[94](V8[93], V8[95])
              V8[94] = "AddToggle"
              V8[97] = "Auto Farm Haki Rainbow"
              V8[99] = ""
              V8[104] = "_G"
              V8[103] = b[V8[104]]
              V8[104] = "Settings"
              V8[102] = V8[103][V8[104]]
              V8[103] = "Rain"
              V8[94] = V8[93][V8[94]]
              V8[101] = V8[102][V8[103]]
              V8[103] = _C(154, {})
              V8[102] = "Callback"
              V8[95] = {[V8[96]]=V8[97], [V8[98]]=V8[99];[V8[100]]=V8[101];[V8[102]]=V8[103]}
              V8[94] = V8[94](V8[93], V8[95])
              V8[95] = "spawn"
              V8[99] = "Description"
              V8[100] = "Quay Trái"
              V8[101] = "Default"
              V8[96] = _C(155, {r8, V8[19], l})
              V8[94] = b[V8[95]]
              V8[97] = "Apple"
              V8[95] = V8[94](V8[96])
              V8[98] = "Auto Random Fruits"
              V8[94] = "MakeTab"
              V8[96] = "Fruits"
              V8[94] = V8[31][V8[94]]
              V8[95] = {V8[96];V8[97]}
              V8[96] = "Fruits"
              V8[97] = "Name"
              V8[94] = V8[94](V8[31], V8[95])
              V8[95] = "AddSection"
              V8[95] = V8[94][V8[95]]
              V8[95] = V8[95](V8[94], V8[96])
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[104] = "RanFruit"
              V8[102] = V8[103][V8[104]]
              V8[103] = "Callback"
              V8[95] = "AddToggle"
              V8[95] = V8[94][V8[95]]
              V8[104] = _C(156, {})
              V8[96] = {[V8[97]]=V8[98];[V8[99]]=V8[100];[V8[101]]=V8[102];[V8[103]]=V8[104]}
              V8[99] = "Description"
              V8[95] = V8[95](V8[94], V8[96])
              V8[98] = "Close Ui Fruits After Random"
              V8[96] = "spawn"
              V8[97] = _C(157, {r8})
              V8[95] = b[V8[96]]
              V8[100] = ""
              V8[96] = V8[95](V8[97])
              V8[95] = "AddToggle"
              V8[97] = "Name"
              V8[101] = "Default"
              V8[105] = "_G"
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[104] = "CloseRandom"
              V8[102] = V8[103][V8[104]]
              V8[103] = "Callback"
              V8[95] = V8[94][V8[95]]
              V8[104] = _C(158, {})
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102], [V8[103]]=V8[104]}
              V8[95] = V8[95](V8[94], V8[96])
              V8[96] = "spawn"
              V8[105] = "_G"
              V8[100] = "Lưu Trữ Trái"
              V8[97] = _C(159, {E8})
              V8[101] = "Default"
              V8[95] = b[V8[96]]
              V8[99] = "Description"
              V8[96] = V8[95](V8[97])
              V8[97] = "Name"
              V8[104] = b[V8[105]]
              V8[98] = "Auto Store Fruits"
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[104] = "Store"
              V8[95] = "AddToggle"
              V8[102] = V8[103][V8[104]]
              V8[95] = V8[94][V8[95]]
              V8[104] = _C(160, {})
              V8[103] = "Callback"
              V8[96] = {[V8[97]]=V8[98];[V8[99]]=V8[100], [V8[101]]=V8[102], [V8[103]]=V8[104]}
              V8[95] = V8[95](V8[94], V8[96])
              V8[96] = "CheckFruitsStore"
              V8[97] = _C(161, {A;j, b8;d})
              V8[101] = "Default"
              V8[99] = "Description"
              V8[100] = "Nhặt Trái [ Bay ]"
              V8[95] = _C(162, {Z8, V8[1], p8})
              V8[98] = "Auto Collect Fruits [ Tween ]"
              b[V8[96]] = V8[95]
              V8[96] = "spawn"
              V8[95] = b[V8[96]]
              V8[105] = "_G"
              V8[96] = V8[95](V8[97])
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[95] = "AddToggle"
              V8[97] = "Name"
              V8[95] = V8[94][V8[95]]
              V8[103] = V8[104][V8[105]]
              V8[104] = "FruitTween"
              V8[102] = V8[103][V8[104]]
              V8[105] = "_G"
              V8[103] = "Callback"
              V8[104] = _C(163, {})
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100];[V8[101]]=V8[102];[V8[103]]=V8[104]}
              V8[99] = "Description"
              V8[95] = V8[95](V8[94], V8[96])
              V8[96] = "spawn"
              V8[100] = "Đổi Server Nhặt Trái"
              V8[95] = b[V8[96]]
              V8[101] = "Default"
              V8[98] = "Hop Server Collect Fruits"
              V8[97] = _C(164, {V8[19]})
              V8[96] = V8[95](V8[97])
              V8[97] = "Name"
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[95] = "AddToggle"
              V8[104] = "HopFruits"
              V8[95] = V8[94][V8[95]]
              V8[102] = V8[103][V8[104]]
              V8[103] = "Callback"
              V8[104] = _C(165, {})
              V8[96] = {[V8[97]]=V8[98];[V8[99]]=V8[100];[V8[101]]=V8[102], [V8[103]]=V8[104]}
              V8[105] = "_G"
              V8[100] = "Định Vị Trái"
              V8[99] = "Description"
              V8[101] = "Default"
              V8[97] = "Name"
              V8[95] = V8[95](V8[94], V8[96])
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[95] = "AddToggle"
              V8[98] = "ESP Fruits"
              V8[104] = "EspFruit"
              V8[102] = V8[103][V8[104]]
              V8[95] = V8[94][V8[95]]
              V8[105] = "_G"
              V8[104] = _C(166, {})
              V8[103] = "Callback"
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102], [V8[103]]=V8[104]}
              V8[99] = "Description"
              V8[98] = "Notification Fruits Spawn"
              V8[95] = V8[95](V8[94], V8[96])
              V8[95] = _C(167, {R, z, l})
              V8[96] = "createFruitESP"
              b[V8[96]] = V8[95]
              V8[95] = _C(168, {})
              V8[96] = "setupFruitESP"
              b[V8[96]] = V8[95]
              V8[95] = _C(169, {})
              V8[96] = "clearFruitESP"
              b[V8[96]] = V8[95]
              V8[101] = "Default"
              V8[96] = "spawn"
              V8[97] = _C(170, {})
              V8[100] = "Thông Báo Trái Spawn"
              V8[95] = b[V8[96]]
              V8[96] = V8[95](V8[97])
              V8[97] = "Name"
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[104] = "NotifiFruits"
              V8[102] = V8[103][V8[104]]
              V8[103] = "Callback"
              V8[95] = "AddToggle"
              V8[95] = V8[94][V8[95]]
              V8[104] = _C(171, {})
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100];[V8[101]]=V8[102];[V8[103]]=V8[104]}
              V8[97] = {}
              V8[95] = V8[95](V8[94], V8[96])
              V8[96] = "_G"
              V8[95] = b[V8[96]]
              V8[96] = "SeenFruits"
              V8[95][V8[96]] = V8[97]
              V8[97] = _C(172, {B8})
              V8[96] = "spawn"
              V8[95] = b[V8[96]]
              V8[96] = V8[95](V8[97])
              V8[96] = "Dungeon"
              V8[95] = "AddSection"
              V8[95] = V8[94][V8[95]]
              V8[95] = V8[95](V8[94], V8[96])
              V8[96] = "DungeonWorld"
              V8[95] = b[V8[96]]
              if V8[95] then _pc = 2869 else _pc = 1297 end
            elseif _pc == 2734 then
              v8 = V8[2]
              O = V8[3]
              _pc = 1746
            elseif _pc == 2744 then
              V8[1] = B[Z8]
              V8[2] = "KEYS"
              v8 = V8[1][V8[2]]
              V8[1] = U()
              V8[3] = "CheckItemPlayer"
              V8[2] = _C(7, {A, d})
              B[V8[1]] = v8
              v8 = _C(8, {Z8;V8[1];p8})
              V8[4] = "World1"
              b[V8[3]] = V8[2]
              V8[2] = _C(9, {E8})
              V8[3] = "CheckCooldownSkill"
              b[V8[3]] = V8[2]
              V8[3] = U()
              V8[2] = {}
              B[V8[3]] = V8[2]
              V8[2] = b[V8[4]]
              if V8[2] then _pc = 24 else _pc = 2434 end
            elseif _pc == 2757 then
              _pc = 2267
            elseif _pc == 2783 then
              V8[78] = "World3"
              V8[77] = b[V8[78]]
              if V8[77] then _pc = 221 else _pc = 1754 end
            elseif _pc == 2787 then
              V8[123] = B[V8[104]]
              V8[126] = "Net"
              V8[125] = B[V8[119]]
              V8[124] = V8[123](V8[125], V8[126])
              V8[121] = V8[124]
              _pc = 2213
            elseif _pc == 2869 then
              V8[100] = "Số Người Tối Thiểu Để Bắt Đầu Dungeon"
              V8[107] = "Default"
              V8[98] = "Min Player To Start Dungeon"
              V8[103] = "Max"
              V8[97] = "Name"
              V8[104] = 4
              V8[99] = "Description"
              V8[101] = "Min"
              V8[106] = 1
              V8[95] = "AddSlider"
              V8[105] = "Increment"
              V8[111] = "_G"
              V8[102] = 1
              V8[95] = V8[94][V8[95]]
              V8[110] = b[V8[111]]
              V8[111] = "Settings"
              V8[109] = V8[110][V8[111]]
              V8[110] = "PlayerDungeon"
              V8[108] = V8[109][V8[110]]
              V8[109] = "Callback"
              V8[110] = _C(173, {})
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102];[V8[103]]=V8[104], [V8[105]]=V8[106];[V8[107]]=V8[108];[V8[109]]=V8[110]}
              V8[103] = "Normal"
              V8[100] = ""
              V8[97] = "Name"
              V8[104] = "Hard"
              V8[101] = "Options"
              V8[98] = "Select Difficulty"
              V8[105] = "Challenge"
              V8[102] = {V8[103], V8[104];V8[105]}
              V8[103] = "Default"
              V8[95] = V8[95](V8[94], V8[96])
              V8[99] = "Description"
              V8[107] = "_G"
              V8[106] = b[V8[107]]
              V8[107] = "Settings"
              V8[95] = "AddDropdown"
              V8[105] = V8[106][V8[107]]
              V8[106] = "ModeDungeon"
              V8[104] = V8[105][V8[106]]
              V8[106] = _C(174, {})
              V8[105] = "Callback"
              V8[95] = V8[94][V8[95]]
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102], [V8[103]]=V8[104], [V8[105]]=V8[106]}
              V8[108] = "Sniper"
              V8[98] = "Auto Join Dungeon"
              V8[97] = "Name"
              V8[100] = ""
              V8[99] = "Description"
              V8[95] = V8[95](V8[94], V8[96])
              V8[101] = "Default"
              V8[111] = "Race Meter"
              V8[105] = "_G"
              V8[106] = "Unbreakable"
              V8[104] = b[V8[105]]
              V8[105] = "Settings"
              V8[103] = V8[104][V8[105]]
              V8[105] = "Skyjumps"
              V8[104] = "JoinDungeon"
              V8[95] = "AddToggle"
              V8[110] = "Shadow"
              V8[95] = V8[94][V8[95]]
              V8[102] = V8[103][V8[104]]
              V8[104] = _C(175, {})
              V8[103] = "Callback"
              V8[96] = {[V8[97]]=V8[98], [V8[99]]=V8[100], [V8[101]]=V8[102];[V8[103]]=V8[104]}
              V8[97] = _C(176, {l, V8[19]})
              V8[98] = "Fruit"
              V8[99] = "Gun"
              V8[100] = "Defense"
              V8[109] = "All Cooldowns"
              V8[104] = "Overflow"
              V8[95] = V8[95](V8[94], V8[96])
              V8[96] = "spawn"
              V8[101] = "Armor"
              V8[95] = b[V8[96]]
              V8[103] = "Fortress"
              V8[96] = V8[95](V8[97])
              V8[97] = "Sword"
              V8[96] = "Melee"
              V8[107] = "HYPER"
              V8[102] = "Lifesteal"
              V8[95] = {V8[96], V8[97];V8[98], V8[99];V8[100], V8[101], V8[102], V8[103], V8[104], V8[105];V8[106], V8[107];V8[108], V8[109], V8[110], V8[111]}
              V8[104] = "Options"
              V8[106] = "bufflist"
              V8[101] = ""
              V8[103] = true
              V8[98] = "Name"
              V8[96] = "bufflist"
              V8[100] = "Description"
              V8[99] = "Select Card Buff"
              V8[102] = "MultiSelect"
              b[V8[96]] = V8[95]
              V8[110] = "_G"
              V8[105] = b[V8[106]]
              V8[109] = b[V8[110]]
              V8[106] = "Default"
              V8[110] = "Settings"
              V8[96] = "AddDropdown"
              V8[108] = V8[109][V8[110]]
              V8[96] = V8[94][V8[96]]
              V8[109] = "ChooseBuff"
              V8[107] = V8[108][V8[109]]
              V8[108] = "Callback"
              V8[109] = _C(177, {})
              V8[97] = {[V8[98]]=V8[99], [V8[100]]=V8[101];[V8[102]]=V8[103], [V8[104]]=V8[105];[V8[106]]=V8[107], [V8[108]]=V8[109]}
              V8[102] = "Default"
              V8[100] = "Description"
              V8[106] = "_G"
              V8[101] = ""
              V8[99] = "Auto Change Card Buff"
              V8[96] = V8[96](V8[94], V8[97])
              V8[105] = b[V8[106]]
              V8[106] = "Settings"
              V8[104] = V8[105][V8[106]]
              V8[106] = "_G"
              V8[98] = "Name"
              V8[105] = "ChangeBuff"
              V8[103] = V8[104][V8[105]]
              V8[104] = "Callback"
              V8[105] = _C(178, {})
              V8[97] = {[V8[98]]=V8[99];[V8[100]]=V8[101];[V8[102]]=V8[103];[V8[104]]=V8[105]}
              V8[102] = "Default"
              V8[96] = "AddToggle"
              V8[96] = V8[94][V8[96]]
              V8[100] = "Description"
              V8[101] = "Farm Mob And Next Floor"
              V8[96] = V8[96](V8[94], V8[97])
              V8[98] = _C(179, {E8})
              V8[99] = "Auto Farm Dungeon"
              V8[97] = "spawn"
              V8[96] = b[V8[97]]
              V8[97] = V8[96](V8[98])
              V8[98] = "Name"
              V8[105] = b[V8[106]]
              V8[106] = "Settings"
              V8[104] = V8[105][V8[106]]
              V8[105] = "FarmDungeonHub"
              V8[96] = "AddToggle"
              V8[103] = V8[104][V8[105]]
              V8[96] = V8[94][V8[96]]
              V8[104] = "Callback"
              V8[105] = _C(180, {})
              V8[97] = {[V8[98]]=V8[99];[V8[100]]=V8[101];[V8[102]]=V8[103];[V8[104]]=V8[105]}
              V8[96] = V8[96](V8[94], V8[97])
              V8[96] = _C(181, {})
              V8[102] = "Default"
              V8[97] = "CheckFloor"
              V8[106] = "_G"
              b[V8[97]] = V8[96]
              V8[96] = _C(182, {X, l})
              V8[97] = "GetDestroyMob"
              b[V8[97]] = V8[96]
              V8[96] = _C(183, {X, l})
              V8[101] = ""
              V8[97] = "GetMobDungeon"
              V8[99] = "Return To Dungeon After Complete Dungeon"
              b[V8[97]] = V8[96]
              V8[97] = "spawn"
              V8[96] = b[V8[97]]
              V8[98] = _C(184, {l, V8[72];V8[19]})
              V8[97] = V8[96](V8[98])
              V8[96] = "AddToggle"
              V8[98] = "Name"
              V8[96] = V8[94][V8[96]]
              V8[105] = b[V8[106]]
              V8[100] = "Description"
              V8[106] = "Settings"
              V8[104] = V8[105][V8[106]]
              V8[105] = "ReturnDungeon"
              V8[103] = V8[104][V8[105]]
              V8[105] = _C(185, {})
              V8[104] = "Callback"
              V8[97] = {[V8[98]]=V8[99];[V8[100]]=V8[101];[V8[102]]=V8[103], [V8[104]]=V8[105]}
              V8[96] = V8[96](V8[94], V8[97])
              V8[99] = "Auto Random Trinket"
              V8[101] = "Need 200 Simulation Data"
              V8[100] = "Description"
              V8[102] = "Default"
              V8[97] = "spawn"
              V8[106] = "_G"
              V8[96] = b[V8[97]]
              V8[98] = _C(186, {E8, r8})
              V8[97] = V8[96](V8[98])
              V8[98] = "Name"
              V8[105] = b[V8[106]]
              V8[106] = "Settings"
              V8[104] = V8[105][V8[106]]
              V8[105] = "RandomTrinketSpin"
              V8[103] = V8[104][V8[105]]
              V8[104] = "Callback"
              V8[96] = "AddToggle"
              V8[96] = V8[94][V8[96]]
              V8[105] = _C(187, {})
              V8[97] = {[V8[98]]=V8[99], [V8[100]]=V8[101];[V8[102]]=V8[103], [V8[104]]=V8[105]}
              V8[96] = V8[96](V8[94], V8[97])
              V8[98] = _C(188, {V8[22]})
              V8[97] = "spawn"
              V8[96] = b[V8[97]]
              V8[97] = V8[96](V8[98])
              _pc = 2423
            end
          else
            if _pc == 2878 then
              H = i
              O = a
              _pc = 645
            elseif _pc == 2889 then
              V8[101], V8[102] = V8[99](V8[100], V8[101])
              if V8[101] then _pc = 3294 else _pc = 2595 end
            elseif _pc == 2903 then
              V8[90] = "tableBoss"
              V8[88] = "Options"
              V8[87] = ""
              V8[85] = "Select Boss"
              V8[89] = b[V8[90]]
              V8[94] = "_G"
              V8[90] = "Default"
              V8[86] = "Description"
              V8[84] = "Name"
              V8[93] = b[V8[94]]
              V8[94] = "Settings"
              V8[92] = V8[93][V8[94]]
              V8[82] = "AddDropdown"
              V8[93] = "SBoss"
              V8[91] = V8[92][V8[93]]
              V8[92] = "Callback"
              V8[93] = _C(118, {})
              V8[82] = V8[70][V8[82]]
              V8[83] = {[V8[84]]=V8[85];[V8[86]]=V8[87], [V8[88]]=V8[89];[V8[90]]=V8[91], [V8[92]]=V8[93]}
              V8[82] = V8[82](V8[70], V8[83])
              V8[83] = ""
              V8[84] = ""
              V8[82] = "AddParagraph"
              V8[82] = V8[70][V8[82]]
              V8[82] = V8[82](V8[70], V8[83], V8[84])
              V8[89] = "Default"
              V8[83] = U()
              B[V8[83]] = V8[82]
              V8[85] = _C(119, {r8, V8[83]})
              V8[84] = "spawn"
              V8[86] = "Auto Farm Boss Select"
              V8[82] = b[V8[84]]
              V8[84] = V8[82](V8[85])
              V8[88] = ""
              V8[93] = "_G"
              V8[85] = "Name"
              V8[92] = b[V8[93]]
              V8[87] = "Description"
              V8[82] = "AddToggle"
              V8[82] = V8[70][V8[82]]
              V8[93] = "Settings"
              V8[91] = V8[92][V8[93]]
              V8[92] = "Boss"
              V8[90] = V8[91][V8[92]]
              V8[91] = "Callback"
              V8[92] = _C(120, {})
              V8[84] = {[V8[85]]=V8[86], [V8[87]]=V8[88];[V8[89]]=V8[90];[V8[91]]=V8[92]}
              V8[82] = V8[82](V8[70], V8[84])
              V8[85] = _C(121, {X, V8[19], r8})
              V8[84] = "spawn"
              V8[82] = b[V8[84]]
              V8[84] = V8[82](V8[85])
              V8[82] = "AddSection"
              V8[84] = "Farm Material"
              V8[82] = V8[70][V8[82]]
              V8[85] = "World1"
              V8[82] = V8[82](V8[70], V8[84])
              V8[82] = nil
              V8[84] = b[V8[85]]
              if V8[84] then _pc = 921 else _pc = 1490 end
            elseif _pc == 2924 then
              i = "workspace"
              a = "MAP"
              p = b[i]
              i = "GetAttribute"
              i = p[i]
              Q = "CurrentSea"
              i = i(p, a)
              p = "CurrentSea"
              b[p] = i
              a = b[Q]
              Q = "Sea1"
              p = a==Q
              if p then _pc = 345 else _pc = 1461 end
            elseif _pc == 2955 then
              V8[36][V8[38]] = V8[39]
              V8[39] = "_G"
              O = V8[40]
              V8[36] = _C(51, {V8[35];V8[37]})
              V8[38] = "SaveSettings"
              b[V8[38]] = V8[36]
              V8[36] = _C(52, {V8[37]})
              V8[38] = "loadSettings"
              b[V8[38]] = V8[36]
              V8[38] = b[V8[39]]
              V8[39] = "SaveConfig"
              V8[36] = V8[38][V8[39]]
              if V8[36] then _pc = 298 else _pc = 2085 end
            elseif _pc == 2986 then
              V8[71] = "Haunted Castle"
              V8[74] = "Cake Island"
              V8[79] = "Temple of Time"
              V8[70] = "Floating Turtle"
              V8[68] = "MiniSky"
              V8[64] = "Mansion"
              V8[77] = "Tiki Outpost"
              V8[72] = "Ice Cream Island"
              V8[78] = "Submerged Island"
              V8[66] = "Great Tree"
              V8[75] = "Cocoa Island"
              V8[73] = "Peanut Island"
              V8[76] = "Candy Island"
              V8[69] = "Hydra Island"
              V8[65] = "Port Town"
              V8[67] = "Castle On The Sea"
              V8[63] = {V8[64];V8[65], V8[66];V8[67], V8[68], V8[69], V8[70];V8[71];V8[72], V8[73];V8[74];V8[75];V8[76], V8[77];V8[78], V8[79]}
              V8[64] = "IslandList"
              b[V8[64]] = V8[63]
              _pc = 418
            elseif _pc == 3002 then
              j = "task"
              N = b[j]
              j = "wait"
              z = N[j]
              j = 1.8
              N = z(j)
              N = "game"
              j = "Players"
              d = "Players"
              z = b[N]
              N = "GetService"
              N = z[N]
              W = "LocalPlayer"
              A = "game"
              N = N(z, j)
              z = U()
              c = "Character"
              B[z] = N
              j = B[z]
              N = j[W]
              j = U()
              B[j] = N
              W = b[A]
              A = "GetService"
              A = W[A]
              A = A(W, d)
              d = U()
              W = "LocalPlayer"
              N = A[W]
              S = U()
              A = U()
              W = nil
              M = U()
              B[A] = W
              W = nil
              l = U()
              B[d] = W
              W = nil
              B[S] = W
              W = nil
              B[l] = W
              W = nil
              B[M] = W
              W = _C(3, {j;A, d;S, l;M})
              C = N[c]
              if C then _pc = 2239 else _pc = 793 end
            elseif _pc == 3053 then
              V8[108] = "getfenv"
              V8[107] = b[V8[108]]
              V8[105] = V8[107]
              _pc = 1741
            end
          end
        else
          if _pc < 3315 then
            if _pc == 3055 then
              V8[31] = B[j]
              V8[32] = "Idled"
              V8[30] = V8[31][V8[32]]
              V8[31] = "Connect"
              V8[32] = _C(49, {V8[27], D8})
              V8[31] = V8[30][V8[31]]
              V8[31] = V8[31](V8[30], V8[32])
              _pc = 400
            elseif _pc == 3124 then
              V8[18] = "World3"
              V8[17] = b[V8[18]]
              if V8[17] then _pc = 2441 else _pc = 3315 end
            elseif _pc == 3226 then
              V8[86] = "Scrap Metal + Leather"
              V8[87] = "Magma Ore"
              V8[88] = "Ectoplasm"
              V8[90] = "Mystic Droplet"
              V8[91] = "Vampire Fang"
              V8[89] = "Radioactive Material"
              V8[85] = {V8[86];V8[87], V8[88], V8[89], V8[90];V8[91]}
              V8[82] = V8[85]
              _pc = 2708
            elseif _pc == 3267 then
              a = "pcall"
              p = b[a]
              Q = _C(1, {i})
              a = p(Q)
              _pc = 3286
            elseif _pc == 3286 then
              i = k(i)
              _pc = 1740
            elseif _pc == 3293 then
              I = nil
              p = k(p)
              z = nil
              v8 = k(v8)
              i = nil
              H8 = k(H8)
              s8 = nil
              w8 = nil
              Q = k(Q)
              j = nil
              a = nil
              R = k(R)
              Z8 = k(Z8)
              S = nil
              J = nil
              p8 = nil
              C = nil
              P8 = nil
              H = k(H)
              E8 = k(E8)
              h = nil
              K8 = k(K8)
              X = nil
              p = O
              a = "isfile"
              c = nil
              M = nil
              A = nil
              u = nil
              b8 = nil
              B8 = nil
              f = k(f)
              k8 = nil
              n = k(n)
              D8 = nil
              l = nil
              t8 = nil
              r8 = k(r8)
              d = nil
              N = nil
              i8 = nil
              W = nil
              e = nil
              i = b[a]
              H = i
              if i then _pc = 3379 else _pc = 645 end
            elseif _pc == 3294 then
              V8[105] = "table"
              V8[104] = b[V8[105]]
              V8[105] = "insert"
              V8[106] = "Raidslist"
              V8[103] = V8[104][V8[105]]
              V8[97] = V8[101]
              V8[105] = b[V8[106]]
              V8[104] = V8[103](V8[105], V8[102])
              V8[102] = nil
              V8[97] = nil
              _pc = 2889
            elseif _pc == 3314 then
              Q = "game"
              a = "task"
              i = b[a]
              a = "wait"
              p = i[a]
              a = .2
              i = p(a)
              i = O
              a = b[Q]
              Q = "IsLoaded"
              Q = a[Q]
              Q = Q(a)
              p = Q
              if Q then _pc = 930 else _pc = 2056 end
            end
          else
            if _pc == 3315 then
              V8[18] = U()
              V8[25] = "_G"
              V8[19] = _C(14, {V8[15];l})
              B[V8[18]] = V8[19]
              V8[19] = _C(15, {j})
              V8[20] = "ExitMap"
              b[V8[20]] = V8[19]
              V8[20] = "Gomap"
              V8[22] = O
              V8[19] = _C(16, {j})
              b[V8[20]] = V8[19]
              V8[20] = "_G"
              V8[19] = b[V8[20]]
              V8[24] = b[V8[25]]
              V8[20] = "toposTween"
              V8[25] = "toposTween"
              V8[23] = V8[24][V8[25]]
              V8[21] = V8[23]
              if V8[23] then _pc = 1079 else _pc = 2137 end
            elseif _pc == 3316 then
              V8[120] = k(V8[120])
              z = k(z)
              H8 = nil
              V8[129] = nil
              V8[133] = nil
              V8[21] = k(V8[21])
              V8[137] = "SendWebhook"
              V8[27] = k(V8[27])
              V8[147] = "\n"
              V8[134] = b[V8[137]]
              V8[131] = nil
              V8[99] = nil
              V8[121] = nil
              V8[143] = "\nDisplayName: "
              w8 = k(w8)
              V8[57] = k(V8[57])
              V8[139] = "UserName: "
              V8[142] = "playerUser"
              V8[146] = "playerDisplay"
              V8[22] = k(V8[22])
              V8[114] = nil
              d = k(d)
              V8[141] = b[V8[142]]
              V8[32] = nil
              R = k(R)
              V8[151] = "\nExecutors: "
              V8[102] = k(V8[102])
              V8[15] = k(V8[15])
              V8[150] = "seaText"
              Z8 = k(Z8)
              N = nil
              V8[126] = k(V8[126])
              p8 = k(p8)
              b8 = k(b8)
              V8[29] = k(V8[29])
              V8[59] = k(V8[59])
              V8[43] = k(V8[43])
              V8[109] = nil
              V8[107] = nil
              V8[145] = b[V8[146]]
              X = k(X)
              V8[149] = b[V8[150]]
              V8[38] = nil
              V8[153] = "executorName"
              V8[73] = k(V8[73])
              v8 = nil
              V8[68] = nil
              V8[104] = k(V8[104])
              V8[123] = nil
              V8[152] = b[V8[153]]
              k8 = nil
              V8[105] = k(V8[105])
              V8[34] = nil
              V8[41] = nil
              V8[28] = nil
              V8[54] = k(V8[54])
              V8[64] = nil
              V8[94] = nil
              V8[150] = V8[151]..V8[152]
              V8[148] = V8[149]..V8[150]
              j = k(j)
              V8[112] = nil
              M = k(M)
              V8[106] = nil
              V8[36] = nil
              V8[37] = k(V8[37])
              V8[65] = nil
              V8[55] = k(V8[55])
              V8[127] = k(V8[127])
              V8[40] = nil
              V8[66] = k(V8[66])
              V8[52] = k(V8[52])
              c = k(c)
              B8 = k(B8)
              V8[19] = k(V8[19])
              V8[70] = nil
              V8[78] = nil
              V8[132] = nil
              V8[20] = k(V8[20])
              V8[76] = k(V8[76])
              V8[103] = k(V8[103])
              V8[26] = k(V8[26])
              V8[53] = nil
              V8[3] = k(V8[3])
              l = k(l)
              V8[124] = nil
              V8[110] = nil
              V8[25] = k(V8[25])
              V8[93] = nil
              V8[130] = nil
              V8[146] = V8[147]..V8[148]
              V8[144] = V8[145]..V8[146]
              D8 = k(D8)
              V8[118] = nil
              V8[7] = k(V8[7])
              E = {}
              i8 = k(i8)
              V8[117] = nil
              V8[142] = V8[143]..V8[144]
              V8[140] = V8[141]..V8[142]
              I = k(I)
              V8[101] = nil
              V8[58] = k(V8[58])
              C = k(C)
              V8[67] = nil
              r8 = k(r8)
              V8[18] = k(V8[18])
              V8[23] = k(V8[23])
              A = k(A)
              V8[125] = k(V8[125])
              e = k(e)
              V8[56] = k(V8[56])
              V8[72] = k(V8[72])
              V8[31] = nil
              V8[116] = nil
              V8[1] = k(V8[1])
              V8[35] = k(V8[35])
              V8[115] = nil
              V8[119] = k(V8[119])
              P8 = nil
              V8[138] = V8[139]..V8[140]
              V8[60] = k(V8[60])
              V8[140] = "Main Blox Fruits"
              K8 = k(K8)
              S = k(S)
              W = nil
              V8[108] = nil
              V8[71] = k(V8[71])
              V8[6] = k(V8[6])
              V8[8] = k(V8[8])
              V8[82] = nil
              V8[89] = nil
              V8[141] = ""
              V8[113] = k(V8[113])
              V8[83] = k(V8[83])
              V8[139] = "Notification"
              V8[24] = nil
              E8 = k(E8)
              V8[122] = k(V8[122])
              V8[111] = nil
              V8[33] = nil
              V8[74] = k(V8[74])
              V8[30] = nil
              V8[137] = V8[134](V8[138], V8[139], V8[140], V8[141])
              V8[9] = k(V8[9])
              return K(E)
            elseif _pc == 3322 then
              V8[42] = "Update"
              V8[43] = "Private Server: ✅"
              V8[44] = ""
              V8[42] = V8[41][V8[42]]
              V8[42] = V8[42](V8[41], V8[43], V8[44])
              _pc = 1284
            elseif _pc == 3357 then
              V8[10] = 1814.5
              V8[15] = 36.2
              V8[17] = 44.2
              V8[42] = 673
              V8[5] = "Docks 1"
              V8[8] = "Vector3"
              V8[46] = 32852
              V8[22] = -5017.6
              V8[25] = 14.5
              V8[7] = b[V8[8]]
              V8[8] = "new"
              V8[6] = V8[7][V8[8]]
              V8[23] = 224
              V8[8] = -943.5
              V8[9] = 8.1
              V8[7] = V8[6](V8[8], V8[9], V8[10])
              V8[6] = "Docks 2"
              V8[10] = "Vector3"
              V8[16] = 2730.5
              V8[9] = b[V8[10]]
              V8[10] = "new"
              V8[8] = V8[9][V8[10]]
              V8[10] = -18.7
              V8[9] = V8[8](V8[10], V8[15], V8[16])
              V8[16] = "Vector3"
              V8[15] = b[V8[16]]
              V8[8] = "Colosseum"
              V8[16] = "new"
              V8[18] = 1613.8
              V8[10] = V8[15][V8[16]]
              V8[16] = -1843
              V8[39] = 28.2
              V8[15] = V8[10](V8[16], V8[17], V8[18])
              V8[29] = 131.8
              V8[10] = "Docks 3"
              V8[37] = 8.2
              V8[18] = "Vector3"
              V8[17] = b[V8[18]]
              V8[18] = "new"
              V8[19] = 6.3
              V8[16] = V8[17][V8[18]]
              V8[44] = 905
              V8[48] = -133
              V8[18] = -1920.2
              V8[20] = -2555.8
              V8[24] = -5910.8
              V8[17] = V8[16](V8[18], V8[19], V8[20])
              V8[40] = -6356.7
              V8[41] = 332
              V8[27] = 115.7
              V8[32] = -5433.9
              V8[20] = "Vector3"
              V8[21] = 6.5
              V8[19] = b[V8[20]]
              V8[20] = "new"
              V8[18] = V8[19][V8[20]]
              V8[43] = 15
              V8[16] = "Docks 4"
              V8[20] = -5776.9
              V8[38] = 2856.6
              V8[19] = V8[18](V8[20], V8[21], V8[22])
              V8[47] = 83
              V8[22] = "Vector3"
              V8[18] = "Lab"
              V8[21] = b[V8[22]]
              V8[22] = "new"
              V8[20] = V8[21][V8[22]]
              V8[22] = -5517.9
              V8[21] = V8[20](V8[22], V8[23], V8[24])
              V8[24] = "Vector3"
              V8[23] = b[V8[24]]
              V8[24] = "new"
              V8[26] = -3501.7
              V8[30] = -37.3
              V8[20] = "Dark Arena"
              V8[22] = V8[23][V8[24]]
              V8[24] = 3783.1
              V8[23] = V8[22](V8[24], V8[25], V8[26])
              V8[22] = "Skull"
              V8[34] = -4493.3
              V8[26] = "Vector3"
              V8[28] = -9976.3
              V8[25] = b[V8[26]]
              V8[45] = 126
              V8[26] = "new"
              V8[24] = V8[25][V8[26]]
              V8[26] = -2976.2
              V8[25] = V8[24](V8[26], V8[27], V8[28])
              V8[28] = "Vector3"
              V8[27] = b[V8[28]]
              V8[31] = 174.9
              V8[28] = "new"
              V8[26] = V8[27][V8[28]]
              V8[24] = "Doghouse"
              V8[28] = -2000.8
              V8[27] = V8[26](V8[28], V8[29], V8[30])
              V8[33] = 198.5
              V8[30] = "Vector3"
              V8[29] = b[V8[30]]
              V8[26] = "Lava"
              V8[35] = 429.3
              V8[30] = "new"
              V8[28] = V8[29][V8[30]]
              V8[30] = -5181.7
              V8[29] = V8[28](V8[30], V8[31], V8[32])
              V8[28] = "Raid"
              V8[32] = "Vector3"
              V8[31] = b[V8[32]]
              V8[32] = "new"
              V8[30] = V8[31][V8[32]]
              V8[32] = -6470.8
              V8[31] = V8[30](V8[32], V8[33], V8[34])
              V8[36] = -4638.2
              V8[34] = "Vector3"
              V8[30] = "Snow"
              V8[33] = b[V8[34]]
              V8[34] = "new"
              V8[32] = V8[33][V8[34]]
              V8[34] = 1201.6
              V8[33] = V8[32](V8[34], V8[35], V8[36])
              V8[32] = "Remote"
              V8[36] = "Vector3"
              V8[35] = b[V8[36]]
              V8[36] = "new"
              V8[34] = V8[35][V8[36]]
              V8[36] = 4758.8
              V8[35] = V8[34](V8[36], V8[37], V8[38])
              V8[38] = "Vector3"
              V8[37] = b[V8[38]]
              V8[34] = "Winter Castle"
              V8[38] = "new"
              V8[36] = V8[37][V8[38]]
              V8[38] = 5520.6
              V8[37] = V8[36](V8[38], V8[39], V8[40])
              V8[40] = "Vector3"
              V8[39] = b[V8[40]]
              V8[40] = "new"
              V8[36] = "Swan Mansion"
              V8[38] = V8[39][V8[40]]
              V8[40] = -390
              V8[39] = V8[38](V8[40], V8[41], V8[42])
              V8[38] = "Swan Room"
              V8[42] = "Vector3"
              V8[41] = b[V8[42]]
              V8[42] = "new"
              V8[40] = V8[41][V8[42]]
              V8[42] = 2285
              V8[41] = V8[40](V8[42], V8[43], V8[44])
              V8[44] = "Vector3"
              V8[40] = "Cursed Ship"
              V8[43] = b[V8[44]]
              V8[44] = "new"
              V8[42] = V8[43][V8[44]]
              V8[44] = 923
              V8[43] = V8[42](V8[44], V8[45], V8[46])
              V8[46] = "Vector3"
              V8[42] = "Zombie Island"
              V8[45] = b[V8[46]]
              V8[46] = "new"
              V8[44] = V8[45][V8[46]]
              V8[46] = -6509
              V8[45] = V8[44](V8[46], V8[47], V8[48])
              V8[4] = {[V8[5]]=V8[7], [V8[6]]=V8[9], [V8[8]]=V8[15], [V8[10]]=V8[17], [V8[16]]=V8[19], [V8[18]]=V8[21];[V8[20]]=V8[23], [V8[22]]=V8[25];[V8[24]]=V8[27];[V8[26]]=V8[29];[V8[28]]=V8[31];[V8[30]]=V8[33];[V8[32]]=V8[35];[V8[34]]=V8[37], [V8[36]]=V8[39];[V8[38]]=V8[41];[V8[40]]=V8[43], [V8[42]]=V8[45]}
              B[V8[3]] = V8[4]
              _pc = 583
            elseif _pc == 3358 then
              V8[87] = "table"
              V8[86] = b[V8[87]]
              V8[87] = "insert"
              V8[84] = V8[86][V8[87]]
              V8[86] = V8[84](V8[78], V8[85])
              _pc = 774
            elseif _pc == 3375 then
              V8[82], V8[83] = V8[80](V8[81], V8[82])
              if V8[82] then _pc = 1660 else _pc = 959 end
            elseif _pc == 3379 then
              f = "writefile"
              Q = b[f]
              i = Q
              a = O
              if Q then _pc = 99 else _pc = 2878 end
            elseif _pc == 3389 then
              V8[64] = "World3"
              V8[63] = b[V8[64]]
              if V8[63] then _pc = 2986 else _pc = 418 end
            end
          end
        end
      end
    end
  end
end

_FNS[1] = function(w, D)
  local E, H, O, Z, p
  E = "queue_on_teleport"
  O = b[E]
  H = "readfile"
  Z = b[H]
  p = B[D[1]]
  H = {Z(p)}
  E = O(K(H))
  return
end

_FNS[2] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  u = 5
  E = "game"
  i = "Blue X Hub"
  a = "Text"
  O = b[E]
  E = "GetService"
  Z = "StarterGui"
  E = O[E]
  E = E(O, Z)
  p = "Title"
  f = "Duration"
  Q = "Wait Load Script"
  Z = "SendNotification"
  O = "SetCore"
  O = E[O]
  H = {[p]=i;[a]=Q;[f]=u}
  O = O(E, Z, H)
  return
end

_FNS[3] = function(w, D)
  local E, H, O, Z, a, i, p
  a = "Humanoid"
  E = "WaitForChild"
  Z = w[1]
  H = "Backpack"
  O = B[D[1]]
  E = O[E]
  E = E(O, H)
  O = Z
  i = "HumanoidRootPart"
  H = Z
  B[D[2]] = E
  B[D[3]] = O
  p = "WaitForChild"
  B[D[4]] = H
  p = Z[p]
  p = p(Z, i)
  i = "WaitForChild"
  B[D[5]] = p
  i = Z[i]
  i = i(Z, a)
  E = {}
  Z = nil
  B[D[6]] = i
  return K(E)
end

_FNS[4] = function(w, D)
  local E, H, O, Z, i, p
  i = "Economy"
  E = "require"
  O = b[E]
  p = B[D[1]]
  H = p[i]
  p = "ItemId"
  Z = H[p]
  E = {O(Z)}
  return K({K(E)})
end

_FNS[5] = function(w, D)
  local E, H, O, Z, p
  E = "require"
  p = "Shop"
  O = b[E]
  H = B[D[1]]
  Z = H[p]
  E = {O(Z)}
  return K({K(E)})
end

_FNS[6] = function(w, D)
  local E, H, O, Z, p
  E = "require"
  O = b[E]
  H = B[D[1]]
  p = "ItemReplicationService"
  Z = H[p]
  E = {O(Z)}
  return K({K(E)})
end

_FNS[7] = function(w, D)
  local E, H, Z, p
  local _pc = 293
  while _pc do
    if _pc == 293 then
      H = B[D[1]]
      p = "FindFirstChild"
      p = H[p]
      Z = w[1]
      p = p(H, Z)
      E = p
      if p then _pc = 3299 else _pc = 925 end
    elseif _pc == 925 then
      H = B[D[2]]
      p = "FindFirstChild"
      p = H[p]
      p = p(H, Z)
      E = p
      _pc = 3299
    elseif _pc == 3299 then
      return K({E})
    end
  end
end

_FNS[8] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 158
  while _pc do
    if _pc < 2370 then
      if _pc == 62 then
        if n then _pc = 1923 else _pc = 3442 end
      elseif _pc == 158 then
        H = "IsInitialized"
        E = B[D[1]]
        Z = w[1]
        O = E[H]
        if O then _pc = 2608 else _pc = 2841 end
      elseif _pc == 629 then
        g = "Value"
        W = f[g]
        g = 1
        j = W>=g
        z = j
        _pc = 3107
      elseif _pc == 717 then
        n = J
        O = h
        _pc = 62
      elseif _pc == 1560 then
        H = nil
        _pc = 2841
      elseif _pc == 1923 then
        O = true
        return K({O})
      elseif _pc == 1989 then
        i, f = a(p, i)
        if i then _pc = 2831 else _pc = 1560 end
      end
    else
      if _pc == 2370 then
        N = O
        g = "StorageKey"
        W = u[g]
        j = W==Z
        z = j
        if j then _pc = 629 else _pc = 3107 end
      elseif _pc == 2372 then
        h = O
        j = "Type"
        N = u[j]
        j = "Accessory"
        z = N==j
        J = z
        if z then _pc = 2370 else _pc = 717 end
      elseif _pc == 2608 then
        O = B[D[1]]
        p = B[D[2]]
        E = "GetItems"
        i = "QUANTITY"
        E = O[E]
        H = p[i]
        E = E(O, H)
        H = E
        E = "pairs"
        O = b[E]
        a = {O(H)}
        p = a[2]
        i = a[3]
        E = a[1]
        a = E
        _pc = 1989
      elseif _pc == 2831 then
        Q = i
        n = "getDataFromId"
        u = B[D[3]]
        J = "ItemId"
        O = u[n]
        n = f[J]
        u = O(n)
        O = "unwrap"
        O = u[O]
        O = O(u)
        u = O
        n = u
        if u then _pc = 2372 else _pc = 62 end
      elseif _pc == 2841 then
        O = false
        return K({O})
      elseif _pc == 3107 then
        O = N
        J = z
        _pc = 717
      elseif _pc == 3442 then
        u = nil
        f = nil
        Q = nil
        _pc = 1989
      end
    end
  end
end

_FNS[9] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2167
  while _pc do
    if _pc == 1 then
      O = false
      return K({O})
    elseif _pc == 292 then
      O = i
      E = p
      _pc = 1548
    elseif _pc == 1211 then
      O = true
      return K({O})
    elseif _pc == 1548 then
      if E then _pc = 1 else _pc = 1211 end
    elseif _pc == 1732 then
      j = "Main"
      N = B[D[1]]
      z = N[j]
      N = "Skills"
      h = z[N]
      J = h[Z]
      n = J[H]
      J = "Cooldown"
      u = n[J]
      n = "AbsoluteSize"
      f = u[n]
      u = "X"
      Q = f[u]
      f = 0
      a = Q==f
      p = a
      _pc = 292
    elseif _pc == 2167 then
      H = w[2]
      Z = w[1]
      Q = "Main"
      a = B[D[1]]
      i = a[Q]
      a = "Skills"
      p = i[a]
      i = "FindFirstChild"
      i = p[i]
      i = i(p, Z)
      E = i
      if i then _pc = 2171 else _pc = 1548 end
    elseif _pc == 2171 then
      f = "tostring"
      i = O
      Q = b[f]
      j = B[D[1]]
      W = "Main"
      N = j[W]
      j = "Skills"
      z = N[j]
      h = z[Z]
      J = h[H]
      h = "Title"
      n = J[h]
      J = "TextColor"
      u = n[J]
      f = Q(u)
      Q = "Institutional white"
      a = f==Q
      p = a
      if a then _pc = 1732 else _pc = 292 end
    end
  end
end

_FNS[10] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 714
  while _pc do
    if _pc == 49 then
      h = nil
      J = nil
      n = nil
      _pc = 3112
    elseif _pc == 88 then
      N = n
      O = h
      p = O
      a = N
      z = J
      i = z
      _pc = 49
    elseif _pc == 714 then
      Z = w[1]
      p = "math"
      E = "Position"
      O = Z[E]
      E = b[p]
      p = "huge"
      H = O
      O = E[p]
      p = O
      O = nil
      i = O
      O = nil
      a = O
      E = "pairs"
      O = b[E]
      u = B[D[1]]
      n = {O(u)}
      f = n[3]
      E = n[1]
      Q = n[2]
      u = E
      _pc = 3112
    elseif _pc == 818 then
      n = f
      h = J-H
      z = "Magnitude"
      O = h[z]
      h = O
      O = h<p
      if O then _pc = 88 else _pc = 49 end
    elseif _pc == 1444 then
      J = B[D[2]]
      h = "Position"
      n = J[h]
      u = H-n
      n = "Magnitude"
      f = u[n]
      Q = p<=f
      if Q then _pc = 1903 else _pc = 2720 end
    elseif _pc == 1903 then
      return K({a;i})
    elseif _pc == 2720 then
      E = {}
      Z = nil
      p = nil
      a = nil
      i = nil
      H = nil
      return K(E)
    elseif _pc == 3112 then
      f, J = u(Q, f)
      if f then _pc = 818 else _pc = 1444 end
    end
  end
end

_FNS[11] = function(w, D)
  local E, O, Z
  local _pc = 2193
  while _pc do
    if _pc == 893 then
      O = true
      return K({O})
    elseif _pc == 1244 then
      E = "Submerged Island"
      O = Z==E
      if O then _pc = 893 else _pc = 3397 end
    elseif _pc == 1410 then
      O = false
      return K({O})
    elseif _pc == 2193 then
      E = "World3"
      O = b[E]
      Z = w[1]
      if O then _pc = 1244 else _pc = 1410 end
    elseif _pc == 3397 then
      _pc = 1410
    end
  end
end

_FNS[12] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  a = "CFrame"
  p = "Remotes"
  Z = w[1]
  H = B[D[1]]
  Q = "Vector3"
  E = H[p]
  H = "CommF_"
  O = E[H]
  H = "requestEntrance"
  E = "InvokeServer"
  E = O[E]
  E = E(O, H, Z)
  H = "task"
  E = b[H]
  H = "wait"
  O = E[H]
  H = .6
  E = O(H)
  E = "CFrame"
  O = B[D[2]]
  i = B[D[2]]
  p = i[a]
  a = b[Q]
  Q = "new"
  u = 0
  i = a[Q]
  f = 50
  Q = 0
  a = i(Q, f, u)
  H = p+a
  O[E] = H
  H = "task"
  Z = nil
  E = b[H]
  H = "wait"
  O = E[H]
  H = .5
  E = O(H)
  return
end

_FNS[13] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 1428
  while _pc do
    if _pc < 1573 then
      if _pc == 85 then
        J = "Enum"
        Q = "TweenInfo"
        n = "_G"
        O = B[D[4]]
        p = B[D[2]]
        a = b[Q]
        Q = "new"
        i = a[Q]
        u = b[n]
        n = "TweenSpeed"
        f = u[n]
        Q = H/f
        n = b[J]
        J = "EasingStyle"
        u = n[J]
        n = "Linear"
        E = "Create"
        E = O[E]
        f = u[n]
        a = i(Q, f)
        Q = "CFrame"
        i = {[Q]=Z}
        E = E(O, p, a, i)
        p = E
        O = "Play"
        O = p[O]
        O = O(p)
        Q = "_G"
        a = b[Q]
        Q = "StopTween"
        i = a[Q]
        E = i
        if i then _pc = 2551 else _pc = 1573 end
      elseif _pc == 677 then
        a = "Position"
        p = "Position"
        H = Z[p]
        i = B[D[2]]
        p = i[a]
        i = "Sit"
        E = H-p
        H = "Magnitude"
        O = E[H]
        p = B[D[3]]
        H = O
        E = p[i]
        p = true
        O = E==p
        if O then _pc = 2799 else _pc = 85 end
      elseif _pc == 1369 then
        return
      elseif _pc == 1428 then
        E = B[D[1]]
        Z = w[1]
        O = not E
        if O then _pc = 1369 else _pc = 677 end
      end
    else
      if _pc == 1573 then
        a = B[D[1]]
        i = not a
        E = i
        _pc = 2551
      elseif _pc == 1637 then
        Z = nil
        p = nil
        H = nil
        return
      elseif _pc == 2276 then
        O = "Cancel"
        O = p[O]
        O = O(p)
        _pc = 1637
      elseif _pc == 2551 then
        if E then _pc = 2276 else _pc = 1637 end
      elseif _pc == 2799 then
        O = B[D[3]]
        p = false
        E = "Sit"
        O[E] = p
        _pc = 85
      end
    end
  end
end

_FNS[14] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 2053
  while _pc do
    if _pc == 205 then
      return K({a, i})
    elseif _pc == 412 then
      f, J = u(Q, f)
      if f then _pc = 1553 else _pc = 3221 end
    elseif _pc == 1553 then
      n = f
      h = J-H
      z = "Magnitude"
      O = h[z]
      h = O
      O = h<p
      if O then _pc = 1616 else _pc = 3057 end
    elseif _pc == 1569 then
      p = nil
      E = {}
      Z = nil
      a = nil
      H = nil
      i = nil
      return K(E)
    elseif _pc == 1616 then
      N = n
      O = h
      p = O
      a = N
      z = J
      i = z
      _pc = 3057
    elseif _pc == 2053 then
      p = "math"
      E = "Position"
      Z = w[1]
      O = Z[E]
      E = b[p]
      p = "huge"
      H = O
      O = E[p]
      p = O
      E = "pairs"
      O = nil
      i = O
      O = nil
      a = O
      O = b[E]
      u = B[D[1]]
      n = {O(u)}
      f = n[3]
      E = n[1]
      Q = n[2]
      u = E
      _pc = 412
    elseif _pc == 3057 then
      J = nil
      h = nil
      n = nil
      _pc = 412
    elseif _pc == 3221 then
      J = B[D[2]]
      h = "Position"
      n = J[h]
      u = H-n
      n = "Magnitude"
      f = u[n]
      Q = p<=f
      if Q then _pc = 205 else _pc = 1569 end
    end
  end
end

_FNS[15] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 1649
  while _pc do
    if _pc < 1828 then
      if _pc == 544 then
        return K({i;H;p})
      elseif _pc == 851 then
        J = B[D[1]]
        h = "GetAttribute"
        h = J[h]
        z = "CurrentLocation"
        h = h(J, z)
        J = "Cursed Ship"
        n = h==J
        a = n
        _pc = 2418
      elseif _pc == 852 then
        N = "Temple of Time"
        z = Z~=N
        u = z
        h = O
        if z then _pc = 2435 else _pc = 1828 end
      elseif _pc == 1136 then
        E = "Underwater City"
        u = 10.300932884216
        f = "CFrame"
        i = E
        Q = b[f]
        n = 1956.3343505859
        f = "new"
        a = Q[f]
        f = 61171.5546875
        Q = a(f, u, n)
        H = Q
        u = "Vector3"
        f = b[u]
        u = "new"
        J = -1926.2139892578
        n = 6.7369995117188
        a = f[u]
        u = 3864.6879882813
        f = a(u, n, J)
        p = f
        _pc = 544
      elseif _pc == 1611 then
        H = nil
        p = nil
        a = O
        E = nil
        i = E
        f = "Underwater City"
        Q = Z~=f
        E = Q
        if Q then _pc = 2536 else _pc = 2950 end
      elseif _pc == 1649 then
        Z = w[1]
        E = nil
        O = Z==E
        if O then _pc = 2659 else _pc = 1611 end
      elseif _pc == 1798 then
        h = 125.09869384766
        J = "CFrame"
        z = 32852.84375
        n = b[J]
        a = "Cursed Ship"
        i = a
        J = "new"
        u = n[J]
        J = 923.21612548828
        n = u(J, h, z)
        h = "Vector3"
        N = 32852
        H = n
        J = b[h]
        z = 125
        h = "new"
        u = J[h]
        h = 923
        J = u(h, z, N)
        p = J
        _pc = 544
      end
    else
      if _pc == 1828 then
        O = h
        if u then _pc = 3410 else _pc = 544 end
      elseif _pc == 2418 then
        O = u
        if a then _pc = 1798 else _pc = 852 end
      elseif _pc == 2435 then
        j = "GetAttribute"
        W = "CurrentLocation"
        N = B[D[1]]
        j = N[j]
        j = j(N, W)
        N = "Temple of Time"
        z = j==N
        u = z
        _pc = 1828
      elseif _pc == 2536 then
        n = "CurrentLocation"
        u = "GetAttribute"
        f = B[D[1]]
        u = f[u]
        u = u(f, n)
        f = "Underwater City"
        Q = u==f
        E = Q
        _pc = 2950
      elseif _pc == 2659 then
        O = "ngunhucho"
        Z = O
        _pc = 1611
      elseif _pc == 2670 then
        u = O
        J = "Cursed Ship"
        n = Z~=J
        a = n
        if n then _pc = 851 else _pc = 2418 end
      elseif _pc == 2950 then
        O = a
        if E then _pc = 1136 else _pc = 2670 end
      elseif _pc == 3410 then
        u = "Temple of Time"
        g = 105.96620941162
        W = 105.96620941162
        N = "CFrame"
        i = u
        z = b[N]
        N = "new"
        h = z[N]
        j = 14896.55078125
        N = 28604.103515625
        z = h(N, j, W)
        j = "Vector3"
        N = b[j]
        H = z
        j = "new"
        W = 14896.55078125
        h = N[j]
        j = 28604.103515625
        N = h(j, W, g)
        p = N
        _pc = 544
      end
    end
  end
end

_FNS[16] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 2230
  while _pc do
    if _pc < 2168 then
      if _pc < 1113 then
        if _pc == 16 then
          O = p
          E = H
          _pc = 1053
        elseif _pc == 751 then
          p = B[D[1]]
          i = "GetAttribute"
          i = p[i]
          a = "CurrentLocation"
          i = i(p, a)
          p = "Underwater City"
          H = i~=p
          E = H
          _pc = 3072
        elseif _pc == 972 then
          p = "Temple of Time"
          H = Z==p
          E = H
          if H then _pc = 2223 else _pc = 3105 end
        elseif _pc == 1053 then
          if E then _pc = 2168 else _pc = 2144 end
        end
      else
        if _pc == 1113 then
          p = "Cursed Ship"
          H = Z==p
          E = H
          if H then _pc = 2770 else _pc = 2164 end
        elseif _pc == 1835 then
          a = B[D[1]]
          Q = "GetAttribute"
          Q = a[Q]
          f = "CurrentLocation"
          Q = Q(a, f)
          a = "Sealed Cavern"
          i = Q~=a
          H = i
          _pc = 16
        elseif _pc == 2141 then
          return K({Z})
        elseif _pc == 2144 then
          p = "Underwater City"
          H = Z==p
          E = H
          if H then _pc = 751 else _pc = 3072 end
        elseif _pc == 2164 then
          if E then _pc = 3063 else _pc = 972 end
        end
      end
    else
      if _pc < 3063 then
        if _pc == 2168 then
          return K({Z})
        elseif _pc == 2223 then
          i = "GetAttribute"
          a = "CurrentLocation"
          p = B[D[1]]
          i = p[i]
          i = i(p, a)
          p = "Temple of Time"
          H = i~=p
          E = H
          _pc = 3105
        elseif _pc == 2230 then
          Z = w[1]
          p = "Submerged Island"
          H = Z==p
          E = H
          if H then _pc = 3093 else _pc = 1053 end
        elseif _pc == 2770 then
          a = "CurrentLocation"
          i = "GetAttribute"
          p = B[D[1]]
          i = p[i]
          i = i(p, a)
          p = "Cursed Ship"
          H = i~=p
          E = H
          _pc = 2164
        elseif _pc == 2805 then
          return K({Z})
        end
      else
        if _pc == 3063 then
          return K({Z})
        elseif _pc == 3072 then
          if E then _pc = 2805 else _pc = 1113 end
        elseif _pc == 3093 then
          Q = "GetAttribute"
          f = "CurrentLocation"
          p = O
          a = B[D[1]]
          Q = a[Q]
          Q = Q(a, f)
          a = "Submerged Island"
          i = Q~=a
          H = i
          if i then _pc = 1835 else _pc = 16 end
        elseif _pc == 3105 then
          if E then _pc = 2141 else _pc = 3130 end
        elseif _pc == 3130 then
          O = nil
          return K({O})
        end
      end
    end
  end
end

_FNS[17] = function(w, D)
  local V8 = {}
  local A, B8, C, D8, E, E8, G, H, H8, I, J, K8, L, M, N, O, O8, P8, Q, R, S, T8, U8, W, X, Z, Z8, a, b8, c, d, e, f, g, h, i, i8, j, k8, l, n, p, p8, r8, s8, t8, u, v8, w8, y, z
  local _pc = 1139
  while _pc do
    if _pc < 1766 then
      if _pc < 907 then
        if _pc < 396 then
          if _pc < 180 then
            if _pc < 129 then
              if _pc < 91 then
                if _pc == 28 then
                  V8[27] = "MyLevel"
                  V8[26] = b[V8[27]]
                  V8[27] = 209
                  V8[25] = V8[26]<=V8[27]
                  V8[21] = V8[25]
                  _pc = 2335
                elseif _pc == 32 then
                  V8[483] = "MyLevel"
                  V8[482] = b[V8[483]]
                  V8[483] = 2699
                  V8[481] = V8[482]<=V8[483]
                  V8[477] = V8[481]
                  _pc = 1537
                elseif _pc == 44 then
                  V8[300] = O
                  V8[303] = "MyLevel"
                  V8[302] = b[V8[303]]
                  V8[303] = 1825
                  V8[301] = V8[302]>=V8[303]
                  V8[297] = V8[301]
                  if V8[301] then _pc = 621 else _pc = 2045 end
                elseif _pc == 47 then
                  N = O
                  g = "MyLevel"
                  W = b[g]
                  g = 15
                  j = W>=g
                  J = j
                  if j then _pc = 1930 else _pc = 1368 end
                elseif _pc == 50 then
                  V8[291] = "MyLevel"
                  V8[290] = b[V8[291]]
                  V8[291] = 1799
                  V8[289] = V8[290]<=V8[291]
                  V8[285] = V8[289]
                  _pc = 91
                end
              else
                if _pc == 91 then
                  O = V8[288]
                  if V8[285] then _pc = 448 else _pc = 1485 end
                elseif _pc == 98 then
                  V8[243] = "MyLevel"
                  V8[242] = b[V8[243]]
                  V8[243] = 1524
                  V8[241] = V8[242]<=V8[243]
                  V8[237] = V8[241]
                  _pc = 3073
                elseif _pc == 103 then
                  i8 = "MyLevel"
                  k8 = b[i8]
                  i8 = 99
                  p8 = k8<=i8
                  B8 = p8
                  _pc = 2111
                elseif _pc == 109 then
                  O = V8[360]
                  if V8[357] then _pc = 3030 else _pc = 2682 end
                elseif _pc == 114 then
                  p8 = "LevelQuest"
                  H8 = "Mon"
                  B8 = "Snow Bandit"
                  v8 = "CFrame"
                  k8 = "NameQuest"
                  b[H8] = B8
                  H8 = 1
                  T8 = 78.314002990723
                  b[p8] = H8
                  p8 = "SnowQuest"
                  b[k8] = p8
                  k8 = "Snow Bandit"
                  i8 = "NameMon"
                  V8[1] = -1307.2435302734
                  b[i8] = k8
                  P8 = b[v8]
                  v8 = "new"
                  i8 = P8[v8]
                  v8 = 1396.1287841797
                  P8 = i8(v8, T8, V8[1])
                  i8 = "CFrameQuest"
                  b[i8] = P8
                  T8 = "CFrame"
                  V8[1] = 114.66304779053
                  v8 = b[T8]
                  V8[2] = -1461.4978027344
                  T8 = "new"
                  i8 = v8[T8]
                  T8 = 1389.3843994141
                  v8 = i8(T8, V8[1], V8[2])
                  i8 = "CFrameMon"
                  b[i8] = v8
                  _pc = 2785
                elseif _pc == 115 then
                  V8[129] = "MyLevel"
                  V8[128] = b[V8[129]]
                  V8[129] = 874
                  V8[127] = V8[128]<=V8[129]
                  V8[123] = V8[127]
                  _pc = 1063
                end
              end
            else
              if _pc < 150 then
                if _pc == 129 then
                  V8[132] = 73.1055908
                  V8[129] = "NameMon"
                  V8[127] = "NameQuest"
                  V8[136] = -0.999488771
                  V8[123] = "Factory Staff"
                  V8[128] = "LevelQuest"
                  V8[126] = "Mon"
                  V8[133] = 918.666321
                  V8[142] = -0.0319722369
                  V8[131] = "CFrame"
                  b[V8[126]] = V8[123]
                  V8[126] = "Area2Quest"
                  b[V8[127]] = V8[126]
                  V8[138] = 1
                  V8[127] = 2
                  V8[139] = 8.92172336e-10
                  b[V8[128]] = V8[127]
                  V8[137] = 1.36326533e-10
                  V8[128] = "Factory Staff"
                  V8[135] = 8.96074881e-10
                  b[V8[129]] = V8[128]
                  V8[134] = -0.0319722369
                  V8[140] = .999488771
                  V8[130] = b[V8[131]]
                  V8[141] = -1.07732087e-10
                  V8[131] = "new"
                  V8[129] = V8[130][V8[131]]
                  V8[131] = 632.698608
                  V8[130] = V8[129](V8[131], V8[132], V8[133], V8[134], V8[135], V8[136], V8[137], V8[138], V8[139], V8[140], V8[141], V8[142])
                  V8[134] = -27.470672607422
                  V8[132] = "CFrame"
                  V8[129] = "CFrameQuest"
                  b[V8[129]] = V8[130]
                  V8[131] = b[V8[132]]
                  V8[132] = "new"
                  V8[129] = V8[131][V8[132]]
                  V8[132] = 73.078674316406
                  V8[133] = 81.863441467285
                  V8[131] = V8[129](V8[132], V8[133], V8[134])
                  V8[129] = "CFrameMon"
                  b[V8[129]] = V8[131]
                  _pc = 2055
                elseif _pc == 131 then
                  V8[459] = "Reef Bandit"
                  V8[465] = "NameMon"
                  V8[464] = "NameQuest"
                  V8[474] = .998007238
                  V8[472] = .021090759
                  V8[462] = "Mon"
                  V8[467] = "CFrame"
                  b[V8[462]] = V8[459]
                  V8[463] = "LevelQuest"
                  V8[462] = 1
                  V8[478] = -0.998805642
                  b[V8[463]] = V8[462]
                  V8[473] = -0.0451571345
                  V8[470] = -0.998713255
                  V8[469] = 9177.33691
                  V8[463] = "SubmergedQuest1"
                  b[V8[464]] = V8[463]
                  V8[468] = -2083.03516
                  V8[464] = "Reef Bandit"
                  V8[476] = -0.0230813865
                  V8[475] = .0440727882
                  V8[471] = -0.0461204648
                  b[V8[465]] = V8[464]
                  V8[466] = b[V8[467]]
                  V8[467] = "new"
                  V8[477] = .0430636741
                  V8[465] = V8[466][V8[467]]
                  V8[467] = 10943.0811
                  V8[466] = V8[465](V8[467], V8[468], V8[469], V8[470], V8[471], V8[472], V8[473], V8[474], V8[475], V8[476], V8[477], V8[478])
                  V8[468] = "CFrame"
                  V8[465] = "CFrameMon"
                  V8[469] = -2087.7214355469
                  b[V8[465]] = V8[466]
                  V8[467] = b[V8[468]]
                  V8[468] = "new"
                  V8[470] = 9261.865234375
                  V8[465] = V8[467][V8[468]]
                  V8[468] = 10780.107421875
                  V8[467] = V8[465](V8[468], V8[469], V8[470])
                  V8[465] = "CFrameQuest"
                  b[V8[465]] = V8[467]
                  _pc = 787
                elseif _pc == 135 then
                  V8[141] = "Zombie"
                  V8[155] = 0
                  V8[146] = "NameQuest"
                  V8[144] = "Mon"
                  V8[153] = 0
                  V8[147] = "NameMon"
                  b[V8[144]] = V8[141]
                  V8[145] = "LevelQuest"
                  V8[152] = -0.29242146
                  V8[154] = -0.95628953
                  V8[160] = -0.29242146
                  V8[158] = .95628953
                  V8[150] = 47.5923004
                  V8[144] = 1
                  b[V8[145]] = V8[144]
                  V8[145] = "ZombieQuest"
                  b[V8[146]] = V8[145]
                  V8[146] = "Zombie"
                  V8[159] = 0
                  V8[149] = "CFrame"
                  V8[157] = 0
                  V8[156] = 1
                  b[V8[147]] = V8[146]
                  V8[148] = b[V8[149]]
                  V8[149] = "new"
                  V8[147] = V8[148][V8[149]]
                  V8[149] = -5497.06152
                  V8[151] = -795.237061
                  V8[148] = V8[147](V8[149], V8[150], V8[151], V8[152], V8[153], V8[154], V8[155], V8[156], V8[157], V8[158], V8[159], V8[160])
                  V8[147] = "CFrameQuest"
                  V8[150] = "CFrame"
                  V8[152] = -928.68701171875
                  b[V8[147]] = V8[148]
                  V8[149] = b[V8[150]]
                  V8[150] = "new"
                  V8[147] = V8[149][V8[150]]
                  V8[151] = 78.969734191895
                  V8[150] = -5657.7768554688
                  V8[149] = V8[147](V8[150], V8[151], V8[152])
                  V8[147] = "CFrameMon"
                  b[V8[147]] = V8[149]
                  _pc = 2055
                elseif _pc == 137 then
                  V8[446] = -192.88906860352
                  V8[439] = "LevelQuest"
                  V8[435] = "Island Boy"
                  V8[438] = "Mon"
                  b[V8[438]] = V8[435]
                  V8[441] = "NameMon"
                  V8[438] = 2
                  b[V8[439]] = V8[438]
                  V8[443] = "CFrame"
                  V8[439] = "TikiQuest1"
                  V8[440] = "NameQuest"
                  b[V8[440]] = V8[439]
                  V8[440] = "Island Boy"
                  b[V8[441]] = V8[440]
                  V8[445] = -173.41360473633
                  V8[442] = b[V8[443]]
                  V8[443] = "new"
                  V8[444] = 61.135334014893
                  V8[441] = V8[442][V8[443]]
                  V8[443] = -16547.748046875
                  V8[442] = V8[441](V8[443], V8[444], V8[445])
                  V8[441] = "CFrameQuest"
                  V8[444] = "CFrame"
                  b[V8[441]] = V8[442]
                  V8[443] = b[V8[444]]
                  V8[445] = 84.067565917969
                  V8[444] = "new"
                  V8[441] = V8[443][V8[444]]
                  V8[444] = -16901.26171875
                  V8[443] = V8[441](V8[444], V8[445], V8[446])
                  V8[441] = "CFrameMon"
                  b[V8[441]] = V8[443]
                  _pc = 787
                elseif _pc == 141 then
                  Z = O
                  i = "MyLevel"
                  p = b[i]
                  i = 1
                  H = p>=i
                  E = H
                  if H then _pc = 3142 else _pc = 2631 end
                end
              else
                if _pc == 150 then
                  O = V8[204]
                  if V8[201] then _pc = 1057 else _pc = 2516 end
                elseif _pc == 157 then
                  V8[231] = "MyLevel"
                  V8[230] = b[V8[231]]
                  V8[231] = 1449
                  V8[229] = V8[230]<=V8[231]
                  V8[225] = V8[229]
                  _pc = 2364
                elseif _pc == 159 then
                  O = V8[198]
                  if V8[195] then _pc = 2952 else _pc = 2772 end
                elseif _pc == 161 then
                  V8[360] = O
                  V8[363] = "MyLevel"
                  V8[362] = b[V8[363]]
                  V8[363] = 2125
                  V8[361] = V8[362]>=V8[363]
                  V8[357] = V8[361]
                  if V8[361] then _pc = 3000 else _pc = 109 end
                elseif _pc == 164 then
                  V8[63] = "MyLevel"
                  V8[62] = b[V8[63]]
                  V8[60] = O
                  V8[63] = 375
                  V8[61] = V8[62]>=V8[63]
                  V8[57] = V8[61]
                  if V8[61] then _pc = 1242 else _pc = 236 end
                elseif _pc == 177 then
                  V8[201] = "MyLevel"
                  V8[200] = b[V8[201]]
                  V8[201] = 1299
                  V8[199] = V8[200]<=V8[201]
                  V8[195] = V8[199]
                  _pc = 159
                end
              end
            end
          else
            if _pc < 295 then
              if _pc < 232 then
                if _pc == 180 then
                  V8[324] = O
                  V8[327] = "MyLevel"
                  V8[326] = b[V8[327]]
                  V8[327] = 1975
                  V8[325] = V8[326]>=V8[327]
                  V8[321] = V8[325]
                  if V8[325] then _pc = 2531 else _pc = 2437 end
                elseif _pc == 188 then
                  V8[315] = "MyLevel"
                  V8[312] = O
                  V8[314] = b[V8[315]]
                  V8[315] = 1900
                  V8[313] = V8[314]>=V8[315]
                  V8[309] = V8[313]
                  if V8[313] then _pc = 1218 else _pc = 863 end
                elseif _pc == 200 then
                  V8[86] = "NameQuest"
                  V8[85] = "LevelQuest"
                  V8[81] = "Royal Squad"
                  V8[87] = "NameMon"
                  V8[84] = "Mon"
                  b[V8[84]] = V8[81]
                  V8[89] = "CFrame"
                  V8[84] = 1
                  b[V8[85]] = V8[84]
                  V8[85] = "SkyExp2Quest"
                  b[V8[86]] = V8[85]
                  V8[86] = "Royal Squad"
                  b[V8[87]] = V8[86]
                  V8[88] = b[V8[89]]
                  V8[92] = 1233.9694824219
                  V8[90] = 5592.1845703125
                  V8[89] = "new"
                  V8[87] = V8[88][V8[89]]
                  V8[91] = 1354.1031494141
                  V8[89] = -7027.2954101563
                  V8[88] = V8[87](V8[89], V8[90], V8[91])
                  V8[87] = "CFrameQuest"
                  b[V8[87]] = V8[88]
                  V8[90] = "CFrame"
                  V8[89] = b[V8[90]]
                  V8[90] = "new"
                  V8[87] = V8[89][V8[90]]
                  V8[91] = 5556.681640625
                  V8[90] = -6793.2915039063
                  V8[89] = V8[87](V8[90], V8[91], V8[92])
                  V8[87] = "CFrameMon"
                  b[V8[87]] = V8[89]
                  _pc = 2785
                elseif _pc == 202 then
                  V8[225] = "MyLevel"
                  V8[224] = b[V8[225]]
                  V8[225] = 1424
                  V8[223] = V8[224]<=V8[225]
                  V8[219] = V8[223]
                  _pc = 2356
                elseif _pc == 219 then
                  V8[75] = "NameMon"
                  V8[77] = "CFrame"
                  V8[69] = "God's Guard"
                  V8[73] = "LevelQuest"
                  V8[72] = "Mon"
                  V8[74] = "NameQuest"
                  b[V8[72]] = V8[69]
                  V8[72] = 1
                  b[V8[73]] = V8[72]
                  V8[73] = "SkyExp1Quest"
                  V8[79] = 2091.9829101563
                  b[V8[74]] = V8[73]
                  V8[74] = "God's Guard"
                  b[V8[75]] = V8[74]
                  V8[76] = b[V8[77]]
                  V8[77] = "new"
                  V8[78] = 5469.4384765625
                  V8[75] = V8[76][V8[77]]
                  V8[77] = -5951.7973632813
                  V8[76] = V8[75](V8[77], V8[78], V8[79])
                  V8[75] = "CFrameQuest"
                  V8[78] = "CFrame"
                  b[V8[75]] = V8[76]
                  V8[77] = b[V8[78]]
                  V8[78] = "new"
                  V8[79] = 1089.8872070313
                  V8[80] = -446.74163818359
                  V8[75] = V8[77][V8[78]]
                  V8[78] = -4206.0493164063
                  V8[77] = V8[75](V8[78], V8[79], V8[80])
                  V8[75] = "CFrameMon"
                  b[V8[75]] = V8[77]
                  _pc = 2785
                end
              else
                if _pc == 232 then
                  V8[393] = "MyLevel"
                  V8[392] = b[V8[393]]
                  V8[393] = 2299
                  V8[391] = V8[392]<=V8[393]
                  V8[387] = V8[391]
                  _pc = 1597
                elseif _pc == 236 then
                  O = V8[60]
                  if V8[57] then _pc = 2371 else _pc = 2897 end
                elseif _pc == 237 then
                  V8[285] = "MyLevel"
                  V8[284] = b[V8[285]]
                  V8[285] = 1774
                  V8[283] = V8[284]<=V8[285]
                  V8[279] = V8[283]
                  _pc = 3283
                elseif _pc == 251 then
                  V8[477] = "MyLevel"
                  V8[476] = b[V8[477]]
                  V8[477] = 2650
                  V8[475] = V8[476]>=V8[477]
                  V8[471] = V8[475]
                  V8[474] = O
                  if V8[475] then _pc = 775 else _pc = 2675 end
                elseif _pc == 272 then
                  V8[333] = "MyLevel"
                  V8[332] = b[V8[333]]
                  V8[333] = 2024
                  V8[331] = V8[332]<=V8[333]
                  V8[327] = V8[331]
                  _pc = 2083
                elseif _pc == 284 then
                  L = "MyLevel"
                  O8 = b[L]
                  L = 59
                  e = O8<=L
                  l = e
                  _pc = 2075
                end
              end
            else
              if _pc < 341 then
                if _pc == 295 then
                  V8[108] = "World2"
                  V8[105] = b[V8[108]]
                  if V8[105] then _pc = 1907 else _pc = 3006 end
                elseif _pc == 300 then
                  V8[261] = "MyLevel"
                  V8[260] = b[V8[261]]
                  V8[261] = 1624
                  V8[259] = V8[260]<=V8[261]
                  V8[255] = V8[259]
                  _pc = 3058
                elseif _pc == 303 then
                  V8[75] = "MyLevel"
                  V8[72] = O
                  V8[74] = b[V8[75]]
                  V8[75] = 450
                  V8[73] = V8[74]>=V8[75]
                  V8[69] = V8[73]
                  if V8[73] then _pc = 2087 else _pc = 2716 end
                elseif _pc == 309 then
                  V8[213] = "MyLevel"
                  V8[212] = b[V8[213]]
                  V8[213] = 1349
                  V8[211] = V8[212]<=V8[213]
                  V8[207] = V8[211]
                  _pc = 1475
                elseif _pc == 324 then
                  V8[249] = "MyLevel"
                  V8[248] = b[V8[249]]
                  V8[249] = 1525
                  V8[246] = O
                  V8[247] = V8[248]>=V8[249]
                  V8[243] = V8[247]
                  if V8[247] then _pc = 2292 else _pc = 1498 end
                elseif _pc == 340 then
                  V8[267] = "MyLevel"
                  V8[266] = b[V8[267]]
                  V8[267] = 1649
                  V8[265] = V8[266]<=V8[267]
                  V8[261] = V8[265]
                  _pc = 1896
                end
              else
                if _pc == 341 then
                  V8[69] = "MyLevel"
                  V8[68] = b[V8[69]]
                  V8[69] = 449
                  V8[67] = V8[68]<=V8[69]
                  V8[63] = V8[67]
                  _pc = 784
                elseif _pc == 342 then
                  V8[177] = "MyLevel"
                  V8[176] = b[V8[177]]
                  V8[177] = 1174
                  V8[175] = V8[176]<=V8[177]
                  V8[171] = V8[175]
                  _pc = 1955
                elseif _pc == 357 then
                  V8[15] = "MyLevel"
                  V8[14] = b[V8[15]]
                  V8[15] = 174
                  V8[13] = V8[14]<=V8[15]
                  V8[9] = V8[13]
                  _pc = 2455
                elseif _pc == 359 then
                  O = V8[384]
                  if V8[381] then _pc = 3047 else _pc = 3323 end
                elseif _pc == 366 then
                  H = "LevelQuest"
                  p = "NameQuest"
                  f = 15.087844848633
                  Z = "Mon"
                  i = "NameMon"
                  E = "Bandit"
                  b[Z] = E
                  Z = 1
                  b[H] = Z
                  H = "BanditQuest1"
                  u = 1550.6712646484
                  b[p] = H
                  p = "Bandit"
                  b[i] = p
                  Q = "CFrame"
                  a = b[Q]
                  Q = "new"
                  i = a[Q]
                  Q = 1050.4417724609
                  a = i(Q, f, u)
                  i = "CFrameQuest"
                  b[i] = a
                  f = "CFrame"
                  Q = b[f]
                  f = "new"
                  u = 25.614852905273
                  i = Q[f]
                  n = 1566.8177490234
                  f = 1051.8068847656
                  Q = i(f, u, n)
                  i = "CFrameMon"
                  b[i] = Q
                  _pc = 2785
                elseif _pc == 378 then
                  V8[273] = "MyLevel"
                  V8[272] = b[V8[273]]
                  V8[273] = 1699
                  V8[271] = V8[272]<=V8[273]
                  V8[267] = V8[271]
                  _pc = 762
                end
              end
            end
          end
        else
          if _pc < 651 then
            if _pc < 566 then
              if _pc < 480 then
                if _pc == 396 then
                  V8[13] = 4225.1459960938
                  V8[7] = "LevelQuest"
                  V8[8] = "NameQuest"
                  V8[3] = "Chief Petty Officer"
                  V8[6] = "Mon"
                  b[V8[6]] = V8[3]
                  V8[6] = 1
                  V8[11] = "CFrame"
                  b[V8[7]] = V8[6]
                  V8[14] = 4305.2573242188
                  V8[7] = "MarineQuest2"
                  b[V8[8]] = V8[7]
                  V8[8] = "Chief Petty Officer"
                  V8[9] = "NameMon"
                  b[V8[9]] = V8[8]
                  V8[10] = b[V8[11]]
                  V8[11] = "new"
                  V8[12] = 6.1663103103638
                  V8[9] = V8[10][V8[11]]
                  V8[11] = -4698.0517578125
                  V8[10] = V8[9](V8[11], V8[12], V8[13])
                  V8[9] = "CFrameQuest"
                  b[V8[9]] = V8[10]
                  V8[12] = "CFrame"
                  V8[11] = b[V8[12]]
                  V8[12] = "new"
                  V8[9] = V8[11][V8[12]]
                  V8[13] = 69.802581787109
                  V8[12] = -4846.4653320313
                  V8[11] = V8[9](V8[12], V8[13], V8[14])
                  V8[9] = "CFrameMon"
                  b[V8[9]] = V8[11]
                  _pc = 2785
                elseif _pc == 397 then
                  V8[416] = -12600.836914063
                  V8[413] = "CFrame"
                  V8[405] = "Sweet Thief"
                  V8[411] = "NameMon"
                  V8[408] = "Mon"
                  V8[410] = "NameQuest"
                  b[V8[408]] = V8[405]
                  V8[415] = -12774.502929688
                  V8[409] = "LevelQuest"
                  V8[408] = 1
                  b[V8[409]] = V8[408]
                  V8[409] = "ChocQuest2"
                  b[V8[410]] = V8[409]
                  V8[414] = 30.693693161011
                  V8[410] = "Sweet Thief"
                  b[V8[411]] = V8[410]
                  V8[412] = b[V8[413]]
                  V8[413] = "new"
                  V8[411] = V8[412][V8[413]]
                  V8[413] = 150.50663757324
                  V8[412] = V8[411](V8[413], V8[414], V8[415])
                  V8[411] = "CFrameQuest"
                  b[V8[411]] = V8[412]
                  V8[414] = "CFrame"
                  V8[413] = b[V8[414]]
                  V8[415] = 76.058853149414
                  V8[414] = "new"
                  V8[411] = V8[413][V8[414]]
                  V8[414] = 165.1884765625
                  V8[413] = V8[411](V8[414], V8[415], V8[416])
                  V8[411] = "CFrameMon"
                  b[V8[411]] = V8[413]
                  _pc = 787
                elseif _pc == 409 then
                  V8[219] = "MyLevel"
                  V8[218] = b[V8[219]]
                  V8[219] = 1374
                  V8[217] = V8[218]<=V8[219]
                  V8[213] = V8[217]
                  _pc = 1864
                elseif _pc == 448 then
                  V8[291] = "NameMon"
                  V8[304] = -0.882952213
                  V8[285] = "Fishman Raider"
                  V8[288] = "Mon"
                  V8[299] = 0
                  b[V8[288]] = V8[285]
                  V8[301] = 0
                  V8[294] = 330.872955
                  V8[288] = 1
                  V8[295] = -8761.18652
                  V8[303] = 0
                  V8[289] = "LevelQuest"
                  b[V8[289]] = V8[288]
                  V8[300] = 1
                  V8[296] = -0.882952213
                  V8[293] = "CFrame"
                  V8[290] = "NameQuest"
                  V8[289] = "DeepForestIsland3"
                  b[V8[290]] = V8[289]
                  V8[290] = "Fishman Raider"
                  V8[302] = -0.469463557
                  V8[297] = 0
                  b[V8[291]] = V8[290]
                  V8[292] = b[V8[293]]
                  V8[293] = "new"
                  V8[298] = .469463557
                  V8[291] = V8[292][V8[293]]
                  V8[293] = -10581.6563
                  V8[292] = V8[291](V8[293], V8[294], V8[295], V8[296], V8[297], V8[298], V8[299], V8[300], V8[301], V8[302], V8[303], V8[304])
                  V8[291] = "CFrameQuest"
                  b[V8[291]] = V8[292]
                  V8[294] = "CFrame"
                  V8[293] = b[V8[294]]
                  V8[296] = -8368.5166015625
                  V8[294] = "new"
                  V8[295] = 331.76263427734
                  V8[291] = V8[293][V8[294]]
                  V8[294] = -10407.526367188
                  V8[293] = V8[291](V8[294], V8[295], V8[296])
                  V8[291] = "CFrameMon"
                  b[V8[291]] = V8[293]
                  _pc = 787
                elseif _pc == 454 then
                  O = V8[18]
                  if V8[15] then _pc = 949 else _pc = 1609 end
                end
              else
                if _pc == 480 then
                  V8[45] = "MyLevel"
                  V8[44] = b[V8[45]]
                  V8[45] = 299
                  V8[43] = V8[44]<=V8[45]
                  V8[39] = V8[43]
                  _pc = 2446
                elseif _pc == 504 then
                  V8[345] = "Peanut Scout"
                  V8[349] = "LevelQuest"
                  V8[350] = "NameQuest"
                  V8[348] = "Mon"
                  V8[361] = 0
                  b[V8[348]] = V8[345]
                  V8[356] = 0
                  V8[360] = 1
                  V8[359] = 0
                  V8[351] = "NameMon"
                  V8[348] = 1
                  b[V8[349]] = V8[348]
                  V8[349] = "NutsIslandQuest"
                  b[V8[350]] = V8[349]
                  V8[350] = "Peanut Scout"
                  V8[363] = 0
                  V8[353] = "CFrame"
                  b[V8[351]] = V8[350]
                  V8[354] = 38.104167938232
                  V8[352] = b[V8[353]]
                  V8[353] = "new"
                  V8[358] = -1
                  V8[357] = 0
                  V8[351] = V8[352][V8[353]]
                  V8[362] = 1
                  V8[353] = -2104.3908691406
                  V8[364] = 0
                  V8[355] = -10194.21875
                  V8[352] = V8[351](V8[353], V8[354], V8[355], V8[356], V8[357], V8[358], V8[359], V8[360], V8[361], V8[362], V8[363], V8[364])
                  V8[354] = "CFrame"
                  V8[351] = "CFrameQuest"
                  b[V8[351]] = V8[352]
                  V8[355] = 47.721984863281
                  V8[356] = -10029.995117188
                  V8[353] = b[V8[354]]
                  V8[354] = "new"
                  V8[351] = V8[353][V8[354]]
                  V8[354] = -2143.2419433594
                  V8[353] = V8[351](V8[354], V8[355], V8[356])
                  V8[351] = "CFrameMon"
                  b[V8[351]] = V8[353]
                  _pc = 787
                elseif _pc == 514 then
                  V8[153] = "MyLevel"
                  V8[152] = b[V8[153]]
                  V8[153] = 999
                  V8[151] = V8[152]<=V8[153]
                  V8[147] = V8[151]
                  _pc = 1468
                elseif _pc == 516 then
                  V8[417] = "MyLevel"
                  V8[416] = b[V8[417]]
                  V8[417] = 2375
                  V8[415] = V8[416]>=V8[417]
                  V8[414] = O
                  V8[411] = V8[415]
                  if V8[415] then _pc = 1614 else _pc = 578 end
                elseif _pc == 523 then
                  V8[387] = "MyLevel"
                  V8[386] = b[V8[387]]
                  V8[387] = 2274
                  V8[385] = V8[386]<=V8[387]
                  V8[381] = V8[385]
                  _pc = 359
                elseif _pc == 552 then
                  O = V8[372]
                  if V8[369] then _pc = 2843 else _pc = 1455 end
                end
              end
            else
              if _pc < 605 then
                if _pc == 566 then
                  V8[147] = "MyLevel"
                  V8[146] = b[V8[147]]
                  V8[147] = 974
                  V8[145] = V8[146]<=V8[147]
                  V8[141] = V8[145]
                  _pc = 3238
                elseif _pc == 578 then
                  O = V8[414]
                  if V8[411] then _pc = 1046 else _pc = 2735 end
                elseif _pc == 587 then
                  V8[117] = "MyLevel"
                  V8[114] = O
                  V8[116] = b[V8[117]]
                  V8[117] = 725
                  V8[115] = V8[116]>=V8[117]
                  V8[111] = V8[115]
                  if V8[115] then _pc = 2729 else _pc = 2759 end
                elseif _pc == 588 then
                  V8[405] = "MyLevel"
                  V8[404] = b[V8[405]]
                  V8[405] = 2349
                  V8[403] = V8[404]<=V8[405]
                  V8[399] = V8[403]
                  _pc = 1018
                elseif _pc == 589 then
                  O = f
                  if i then _pc = 2057 else _pc = 47 end
                end
              else
                if _pc == 605 then
                  O = V8[378]
                  if V8[375] then _pc = 627 else _pc = 1827 end
                elseif _pc == 621 then
                  V8[303] = "MyLevel"
                  V8[302] = b[V8[303]]
                  V8[303] = 1849
                  V8[301] = V8[302]<=V8[303]
                  V8[297] = V8[301]
                  _pc = 2045
                elseif _pc == 627 then
                  V8[378] = "Mon"
                  V8[375] = "Cake Guard"
                  b[V8[378]] = V8[375]
                  V8[380] = "NameQuest"
                  V8[392] = -0.288177818
                  V8[379] = "LevelQuest"
                  V8[393] = -5.2032135e-08
                  V8[389] = 6.9301187e-08
                  V8[378] = 2
                  V8[387] = -8.80302053e-08
                  b[V8[379]] = V8[378]
                  V8[379] = "CakeQuest1"
                  V8[385] = -12028.7295
                  b[V8[380]] = V8[379]
                  V8[384] = 37.7982254
                  V8[390] = 1
                  V8[383] = "CFrame"
                  V8[380] = "Cake Guard"
                  V8[394] = .957576931
                  V8[381] = "NameMon"
                  b[V8[381]] = V8[380]
                  V8[391] = 7.51931211e-08
                  V8[382] = b[V8[383]]
                  V8[383] = "new"
                  V8[381] = V8[382][V8[383]]
                  V8[388] = .288177818
                  V8[383] = -2021.32007
                  V8[386] = .957576931
                  V8[382] = V8[381](V8[383], V8[384], V8[385], V8[386], V8[387], V8[388], V8[389], V8[390], V8[391], V8[392], V8[393], V8[394])
                  V8[381] = "CFrameQuest"
                  V8[384] = "CFrame"
                  b[V8[381]] = V8[382]
                  V8[385] = 43.773197174072
                  V8[383] = b[V8[384]]
                  V8[384] = "new"
                  V8[386] = -12244.581054688
                  V8[381] = V8[383][V8[384]]
                  V8[384] = -1598.3070068359
                  V8[383] = V8[381](V8[384], V8[385], V8[386])
                  V8[381] = "CFrameMon"
                  b[V8[381]] = V8[383]
                  _pc = 787
                elseif _pc == 638 then
                  V8[369] = "MyLevel"
                  V8[368] = b[V8[369]]
                  V8[369] = 2199
                  V8[367] = V8[368]<=V8[369]
                  V8[363] = V8[367]
                  _pc = 3074
                elseif _pc == 647 then
                  O = s8
                  if D8 then _pc = 1067 else _pc = 3143 end
                elseif _pc == 649 then
                  V8[423] = "MyLevel"
                  V8[422] = b[V8[423]]
                  V8[423] = 2424
                  V8[421] = V8[422]<=V8[423]
                  V8[417] = V8[421]
                  _pc = 2440
                end
              end
            end
          else
            if _pc < 784 then
              if _pc < 721 then
                if _pc == 651 then
                  V8[111] = "MyLevel"
                  V8[110] = b[V8[111]]
                  V8[111] = 724
                  V8[109] = V8[110]<=V8[111]
                  V8[105] = V8[109]
                  _pc = 3116
                elseif _pc == 656 then
                  V8[159] = "MyLevel"
                  V8[158] = b[V8[159]]
                  V8[159] = 1049
                  V8[157] = V8[158]<=V8[159]
                  V8[153] = V8[157]
                  _pc = 3100
                elseif _pc == 660 then
                  V8[87] = "Royal Soldier"
                  V8[90] = "Mon"
                  b[V8[90]] = V8[87]
                  V8[96] = 5592.1845703125
                  V8[90] = 2
                  V8[93] = "NameMon"
                  V8[91] = "LevelQuest"
                  b[V8[91]] = V8[90]
                  V8[98] = 851.41955566406
                  V8[91] = "SkyExp2Quest"
                  V8[92] = "NameQuest"
                  b[V8[92]] = V8[91]
                  V8[92] = "Royal Soldier"
                  V8[95] = "CFrame"
                  b[V8[93]] = V8[92]
                  V8[94] = b[V8[95]]
                  V8[95] = "new"
                  V8[97] = 1354.1031494141
                  V8[93] = V8[94][V8[95]]
                  V8[95] = -7027.2954101563
                  V8[94] = V8[93](V8[95], V8[96], V8[97])
                  V8[96] = "CFrame"
                  V8[93] = "CFrameQuest"
                  b[V8[93]] = V8[94]
                  V8[97] = 5570.5678710938
                  V8[95] = b[V8[96]]
                  V8[96] = "new"
                  V8[93] = V8[95][V8[96]]
                  V8[96] = -7100.505859375
                  V8[95] = V8[93](V8[96], V8[97], V8[98])
                  V8[93] = "CFrameMon"
                  b[V8[93]] = V8[95]
                  _pc = 2785
                elseif _pc == 676 then
                  f = O
                  J = "MyLevel"
                  n = b[J]
                  J = 10
                  u = n>=J
                  i = u
                  if u then _pc = 3318 else _pc = 589 end
                elseif _pc == 709 then
                  V8[207] = "MyLevel"
                  V8[206] = b[V8[207]]
                  V8[207] = 1324
                  V8[205] = V8[206]<=V8[207]
                  V8[201] = V8[205]
                  _pc = 150
                end
              else
                if _pc == 721 then
                  V8[93] = "Galley Pirate"
                  V8[96] = "Mon"
                  V8[98] = "NameQuest"
                  b[V8[96]] = V8[93]
                  V8[96] = 1
                  V8[97] = "LevelQuest"
                  b[V8[97]] = V8[96]
                  V8[102] = 76.373168945313
                  V8[99] = "NameMon"
                  V8[97] = "FountainQuest"
                  b[V8[98]] = V8[97]
                  V8[98] = "Galley Pirate"
                  V8[103] = 4087.6826171875
                  b[V8[99]] = V8[98]
                  V8[101] = "CFrame"
                  V8[100] = b[V8[101]]
                  V8[101] = "new"
                  V8[104] = 4104.1274414063
                  V8[99] = V8[100][V8[101]]
                  V8[101] = 5259.7983398438
                  V8[100] = V8[99](V8[101], V8[102], V8[103])
                  V8[102] = "CFrame"
                  V8[99] = "CFrameQuest"
                  b[V8[99]] = V8[100]
                  V8[101] = b[V8[102]]
                  V8[103] = 117.25817871094
                  V8[102] = "new"
                  V8[99] = V8[101][V8[102]]
                  V8[102] = 5592.470703125
                  V8[101] = V8[99](V8[102], V8[103], V8[104])
                  V8[99] = "CFrameMon"
                  b[V8[99]] = V8[101]
                  _pc = 2785
                elseif _pc == 734 then
                  V8[258] = O
                  V8[261] = "MyLevel"
                  V8[260] = b[V8[261]]
                  V8[261] = 1600
                  V8[259] = V8[260]>=V8[261]
                  V8[255] = V8[259]
                  if V8[259] then _pc = 300 else _pc = 3058 end
                elseif _pc == 749 then
                  V8[57] = "MyLevel"
                  V8[56] = b[V8[57]]
                  V8[57] = 374
                  V8[55] = V8[56]<=V8[57]
                  V8[51] = V8[55]
                  _pc = 2555
                elseif _pc == 757 then
                  V8[399] = "MyLevel"
                  V8[398] = b[V8[399]]
                  V8[399] = 2324
                  V8[397] = V8[398]<=V8[399]
                  V8[393] = V8[397]
                  _pc = 2876
                elseif _pc == 762 then
                  O = V8[270]
                  if V8[267] then _pc = 1472 else _pc = 2861 end
                elseif _pc == 775 then
                  V8[477] = "MyLevel"
                  V8[476] = b[V8[477]]
                  V8[477] = 2674
                  V8[475] = V8[476]<=V8[477]
                  V8[471] = V8[475]
                  _pc = 2675
                end
              end
            else
              if _pc < 837 then
                if _pc == 784 then
                  O = V8[66]
                  if V8[63] then _pc = 1251 else _pc = 303 end
                elseif _pc == 787 then
                  _pc = 1825
                elseif _pc == 806 then
                  V8[195] = "MyLevel"
                  V8[194] = b[V8[195]]
                  V8[195] = 1274
                  V8[193] = V8[194]<=V8[195]
                  V8[189] = V8[193]
                  _pc = 2730
                elseif _pc == 811 then
                  V8[246] = 108.63761138916
                  V8[247] = 5948.7900390625
                  V8[240] = "Mon"
                  V8[242] = "NameQuest"
                  V8[245] = "CFrame"
                  V8[237] = "Pirate Millionaire"
                  V8[241] = "LevelQuest"
                  b[V8[240]] = V8[237]
                  V8[240] = 1
                  b[V8[241]] = V8[240]
                  V8[243] = "NameMon"
                  V8[241] = "PiratePortQuest"
                  b[V8[242]] = V8[241]
                  V8[242] = "Pirate Millionaire"
                  b[V8[243]] = V8[242]
                  V8[244] = b[V8[245]]
                  V8[245] = "new"
                  V8[243] = V8[244][V8[245]]
                  V8[245] = -449.86624145508
                  V8[244] = V8[243](V8[245], V8[246], V8[247])
                  V8[243] = "CFrameQuest"
                  b[V8[243]] = V8[244]
                  V8[246] = "CFrame"
                  V8[245] = b[V8[246]]
                  V8[246] = "new"
                  V8[243] = V8[245][V8[246]]
                  V8[246] = -245.99638366699
                  V8[247] = 47.30615234375
                  V8[248] = 5584.1005859375
                  V8[245] = V8[243](V8[246], V8[247], V8[248])
                  V8[243] = "CFrameMon"
                  b[V8[243]] = V8[245]
                  _pc = 787
                elseif _pc == 834 then
                  V8[363] = "Ice Cream Commander"
                  V8[366] = "Mon"
                  b[V8[366]] = V8[363]
                  V8[366] = 2
                  V8[367] = "LevelQuest"
                  V8[368] = "NameQuest"
                  V8[369] = "NameMon"
                  b[V8[367]] = V8[366]
                  V8[382] = 0
                  V8[371] = "CFrame"
                  V8[367] = "IceCreamIslandQuest"
                  V8[378] = 1
                  V8[381] = 0
                  V8[376] = -1
                  V8[380] = 1
                  b[V8[368]] = V8[367]
                  V8[373] = -10965.795898438
                  V8[372] = 65.819526672363
                  V8[368] = "Ice Cream Commander"
                  b[V8[369]] = V8[368]
                  V8[374] = 0
                  V8[370] = b[V8[371]]
                  V8[375] = 0
                  V8[371] = "new"
                  V8[377] = 0
                  V8[369] = V8[370][V8[371]]
                  V8[371] = -820.64825439453
                  V8[379] = 0
                  V8[370] = V8[369](V8[371], V8[372], V8[373], V8[374], V8[375], V8[376], V8[377], V8[378], V8[379], V8[380], V8[381], V8[382])
                  V8[369] = "CFrameQuest"
                  b[V8[369]] = V8[370]
                  V8[372] = "CFrame"
                  V8[371] = b[V8[372]]
                  V8[372] = "new"
                  V8[369] = V8[371][V8[372]]
                  V8[373] = 112.04895782471
                  V8[372] = -558.06103515625
                  V8[374] = -11290.774414063
                  V8[371] = V8[369](V8[372], V8[373], V8[374])
                  V8[369] = "CFrameMon"
                  b[V8[369]] = V8[371]
                  _pc = 787
                elseif _pc == 835 then
                  V8[78] = O
                  V8[81] = "MyLevel"
                  V8[80] = b[V8[81]]
                  V8[81] = 475
                  V8[79] = V8[80]>=V8[81]
                  V8[75] = V8[79]
                  if V8[79] then _pc = 2891 else _pc = 1716 end
                end
              else
                if _pc == 837 then
                  V8[12] = O
                  V8[15] = "MyLevel"
                  V8[14] = b[V8[15]]
                  V8[15] = 150
                  V8[13] = V8[14]>=V8[15]
                  V8[9] = V8[13]
                  if V8[13] then _pc = 357 else _pc = 2455 end
                elseif _pc == 848 then
                  V8[281] = "CFrame"
                  V8[279] = "NameMon"
                  V8[276] = "Mon"
                  V8[273] = "Marine Commodore"
                  V8[287] = 0
                  b[V8[276]] = V8[273]
                  V8[276] = 1
                  V8[289] = 0
                  V8[291] = 0
                  V8[277] = "LevelQuest"
                  b[V8[277]] = V8[276]
                  V8[277] = "MarineTreeIsland"
                  V8[292] = -0.965929747
                  V8[278] = "NameQuest"
                  V8[290] = -0.258804798
                  V8[285] = 0
                  b[V8[278]] = V8[277]
                  V8[284] = -0.965929747
                  V8[278] = "Marine Commodore"
                  b[V8[279]] = V8[278]
                  V8[280] = b[V8[281]]
                  V8[283] = -6741.5498
                  V8[288] = 1
                  V8[281] = "new"
                  V8[282] = 27.8156815
                  V8[286] = .258804798
                  V8[279] = V8[280][V8[281]]
                  V8[281] = 2180.54126
                  V8[280] = V8[279](V8[281], V8[282], V8[283], V8[284], V8[285], V8[286], V8[287], V8[288], V8[289], V8[290], V8[291], V8[292])
                  V8[282] = "CFrame"
                  V8[279] = "CFrameQuest"
                  b[V8[279]] = V8[280]
                  V8[284] = -7159.8090820313
                  V8[281] = b[V8[282]]
                  V8[282] = "new"
                  V8[279] = V8[281][V8[282]]
                  V8[283] = 73.133918762207
                  V8[282] = 2286.0078125
                  V8[281] = V8[279](V8[282], V8[283], V8[284])
                  V8[279] = "CFrameMon"
                  b[V8[279]] = V8[281]
                  _pc = 787
                elseif _pc == 863 then
                  O = V8[312]
                  if V8[309] then _pc = 2116 else _pc = 2930 end
                elseif _pc == 875 then
                  V8[297] = "MyLevel"
                  V8[296] = b[V8[297]]
                  V8[297] = 1824
                  V8[295] = V8[296]<=V8[297]
                  V8[291] = V8[295]
                  _pc = 1134
                elseif _pc == 879 then
                  V8[201] = "MyLevel"
                  V8[200] = b[V8[201]]
                  V8[198] = O
                  V8[201] = 1275
                  V8[199] = V8[200]>=V8[201]
                  V8[195] = V8[199]
                  if V8[199] then _pc = 177 else _pc = 159 end
                elseif _pc == 903 then
                  O = V8[336]
                  if V8[333] then _pc = 1092 else _pc = 2754 end
                end
              end
            end
          end
        end
      else
        if _pc < 1267 then
          if _pc < 1115 then
            if _pc < 1024 then
              if _pc < 988 then
                if _pc == 907 then
                  V8[309] = "MyLevel"
                  V8[306] = O
                  V8[308] = b[V8[309]]
                  V8[309] = 1850
                  V8[307] = V8[308]>=V8[309]
                  V8[303] = V8[307]
                  if V8[307] then _pc = 3362 else _pc = 2848 end
                elseif _pc == 922 then
                  V8[147] = "MyLevel"
                  V8[146] = b[V8[147]]
                  V8[144] = O
                  V8[147] = 950
                  V8[145] = V8[146]>=V8[147]
                  V8[141] = V8[145]
                  if V8[145] then _pc = 566 else _pc = 3238 end
                elseif _pc == 949 then
                  V8[15] = "Dark Master"
                  V8[21] = "NameMon"
                  V8[19] = "LevelQuest"
                  V8[26] = -357.35885620117
                  V8[18] = "Mon"
                  b[V8[18]] = V8[15]
                  V8[18] = 2
                  b[V8[19]] = V8[18]
                  V8[20] = "NameQuest"
                  V8[23] = "CFrame"
                  V8[19] = "SkyQuest"
                  V8[25] = -741.99621582031
                  b[V8[20]] = V8[19]
                  V8[20] = "Dark Master"
                  b[V8[21]] = V8[20]
                  V8[22] = b[V8[23]]
                  V8[23] = "new"
                  V8[24] = 967.68072509766
                  V8[21] = V8[22][V8[23]]
                  V8[23] = -4749.3466796875
                  V8[22] = V8[21](V8[23], V8[24], V8[25])
                  V8[21] = "CFrameQuest"
                  V8[24] = "CFrame"
                  b[V8[21]] = V8[22]
                  V8[23] = b[V8[24]]
                  V8[24] = "new"
                  V8[25] = 525.58447265625
                  V8[21] = V8[23][V8[24]]
                  V8[24] = -5309.0234375
                  V8[23] = V8[21](V8[24], V8[25], V8[26])
                  V8[21] = "CFrameMon"
                  b[V8[21]] = V8[23]
                  _pc = 2785
                elseif _pc == 977 then
                  V8[123] = "MyLevel"
                  V8[122] = b[V8[123]]
                  V8[123] = 799
                  V8[121] = V8[122]<=V8[123]
                  V8[117] = V8[121]
                  _pc = 2035
                elseif _pc == 987 then
                  V8[357] = "MyLevel"
                  V8[356] = b[V8[357]]
                  V8[357] = 2124
                  V8[355] = V8[356]<=V8[357]
                  V8[351] = V8[355]
                  _pc = 3128
                end
              else
                if _pc == 988 then
                  V8[435] = "MyLevel"
                  V8[434] = b[V8[435]]
                  V8[435] = 2474
                  V8[433] = V8[434]<=V8[435]
                  V8[429] = V8[433]
                  _pc = 1197
                elseif _pc == 991 then
                  V8[327] = "Living Zombie"
                  V8[340] = 1
                  V8[344] = -1
                  V8[342] = 1
                  V8[341] = 0
                  V8[346] = 0
                  V8[335] = "CFrame"
                  V8[330] = "Mon"
                  V8[338] = 0
                  b[V8[330]] = V8[327]
                  V8[337] = 5566.09277
                  V8[332] = "NameQuest"
                  V8[331] = "LevelQuest"
                  V8[345] = 0
                  V8[336] = 141.215088
                  V8[330] = 2
                  V8[339] = 0
                  b[V8[331]] = V8[330]
                  V8[343] = -0
                  V8[333] = "NameMon"
                  V8[331] = "HauntedQuest1"
                  b[V8[332]] = V8[331]
                  V8[332] = "Living Zombie"
                  b[V8[333]] = V8[332]
                  V8[334] = b[V8[335]]
                  V8[335] = "new"
                  V8[333] = V8[334][V8[335]]
                  V8[335] = -9479.2168
                  V8[334] = V8[333](V8[335], V8[336], V8[337], V8[338], V8[339], V8[340], V8[341], V8[342], V8[343], V8[344], V8[345], V8[346])
                  V8[338] = 5838.0888671875
                  V8[333] = "CFrameQuest"
                  b[V8[333]] = V8[334]
                  V8[336] = "CFrame"
                  V8[335] = b[V8[336]]
                  V8[336] = "new"
                  V8[333] = V8[335][V8[336]]
                  V8[336] = -10144.131835938
                  V8[337] = 138.6266784668
                  V8[335] = V8[333](V8[336], V8[337], V8[338])
                  V8[333] = "CFrameMon"
                  b[V8[333]] = V8[335]
                  _pc = 787
                elseif _pc == 1006 then
                  V8[9] = "MyLevel"
                  V8[8] = b[V8[9]]
                  V8[9] = 149
                  V8[7] = V8[8]<=V8[9]
                  V8[3] = V8[7]
                  _pc = 1431
                elseif _pc == 1011 then
                  V8[49] = "LevelQuest"
                  V8[50] = "NameQuest"
                  V8[48] = "Mon"
                  V8[53] = "CFrame"
                  V8[45] = "Military Soldier"
                  b[V8[48]] = V8[45]
                  V8[54] = 18.754501342773
                  V8[48] = 1
                  b[V8[49]] = V8[48]
                  V8[49] = "MagmaQuest"
                  V8[55] = 8480.642578125
                  b[V8[50]] = V8[49]
                  V8[50] = "Military Soldier"
                  V8[51] = "NameMon"
                  b[V8[51]] = V8[50]
                  V8[52] = b[V8[53]]
                  V8[53] = "new"
                  V8[51] = V8[52][V8[53]]
                  V8[53] = -5314.8203125
                  V8[52] = V8[51](V8[53], V8[54], V8[55])
                  V8[51] = "CFrameQuest"
                  V8[56] = 8473.73046875
                  V8[54] = "CFrame"
                  b[V8[51]] = V8[52]
                  V8[53] = b[V8[54]]
                  V8[55] = 78.354362487793
                  V8[54] = "new"
                  V8[51] = V8[53][V8[54]]
                  V8[54] = -5579.1435546875
                  V8[53] = V8[51](V8[54], V8[55], V8[56])
                  V8[51] = "CFrameMon"
                  b[V8[51]] = V8[53]
                  _pc = 2785
                elseif _pc == 1014 then
                  V8[429] = "MyLevel"
                  V8[428] = b[V8[429]]
                  V8[426] = O
                  V8[429] = 2425
                  V8[427] = V8[428]>=V8[429]
                  V8[423] = V8[427]
                  if V8[427] then _pc = 1157 else _pc = 3352 end
                elseif _pc == 1018 then
                  O = V8[402]
                  if V8[399] then _pc = 3253 else _pc = 1975 end
                end
              end
            else
              if _pc < 1067 then
                if _pc == 1024 then
                  V8[423] = "Snow Demon"
                  V8[427] = "LevelQuest"
                  V8[432] = 20.378934860229
                  V8[426] = "Mon"
                  b[V8[426]] = V8[423]
                  V8[431] = "CFrame"
                  V8[426] = 2
                  V8[434] = -14538.609375
                  b[V8[427]] = V8[426]
                  V8[429] = "NameMon"
                  V8[428] = "NameQuest"
                  V8[427] = "CandyQuest1"
                  b[V8[428]] = V8[427]
                  V8[433] = -14446.334960938
                  V8[428] = "Snow Demon"
                  b[V8[429]] = V8[428]
                  V8[430] = b[V8[431]]
                  V8[431] = "new"
                  V8[429] = V8[430][V8[431]]
                  V8[431] = -1150.0400390625
                  V8[430] = V8[429](V8[431], V8[432], V8[433])
                  V8[429] = "CFrameQuest"
                  b[V8[429]] = V8[430]
                  V8[433] = 71.247764587402
                  V8[432] = "CFrame"
                  V8[431] = b[V8[432]]
                  V8[432] = "new"
                  V8[429] = V8[431][V8[432]]
                  V8[432] = -880.20062255859
                  V8[431] = V8[429](V8[432], V8[433], V8[434])
                  V8[429] = "CFrameMon"
                  b[V8[429]] = V8[431]
                  _pc = 787
                elseif _pc == 1046 then
                  V8[417] = "NameMon"
                  V8[414] = "Mon"
                  V8[415] = "LevelQuest"
                  V8[411] = "Candy Rebel"
                  V8[416] = "NameQuest"
                  b[V8[414]] = V8[411]
                  V8[414] = 2
                  b[V8[415]] = V8[414]
                  V8[415] = "ChocQuest2"
                  b[V8[416]] = V8[415]
                  V8[416] = "Candy Rebel"
                  V8[419] = "CFrame"
                  V8[421] = -12774.502929688
                  b[V8[417]] = V8[416]
                  V8[420] = 30.693693161011
                  V8[418] = b[V8[419]]
                  V8[422] = -12876.547851563
                  V8[419] = "new"
                  V8[417] = V8[418][V8[419]]
                  V8[419] = 150.50663757324
                  V8[418] = V8[417](V8[419], V8[420], V8[421])
                  V8[420] = "CFrame"
                  V8[417] = "CFrameQuest"
                  b[V8[417]] = V8[418]
                  V8[419] = b[V8[420]]
                  V8[421] = 77.247680664063
                  V8[420] = "new"
                  V8[417] = V8[419][V8[420]]
                  V8[420] = 134.86563110352
                  V8[419] = V8[417](V8[420], V8[421], V8[422])
                  V8[417] = "CFrameMon"
                  b[V8[417]] = V8[419]
                  _pc = 787
                elseif _pc == 1049 then
                  V8[135] = "MyLevel"
                  V8[134] = b[V8[135]]
                  V8[135] = 899
                  V8[133] = V8[134]<=V8[135]
                  V8[129] = V8[133]
                  _pc = 3118
                elseif _pc == 1057 then
                  V8[201] = "Ship Steward"
                  V8[210] = 125.092171
                  V8[204] = "Mon"
                  b[V8[204]] = V8[201]
                  V8[205] = "LevelQuest"
                  V8[209] = "CFrame"
                  V8[206] = "NameQuest"
                  V8[211] = 33244.125
                  V8[204] = 1
                  b[V8[205]] = V8[204]
                  V8[205] = "ShipQuest2"
                  b[V8[206]] = V8[205]
                  V8[207] = "NameMon"
                  V8[206] = "Ship Steward"
                  b[V8[207]] = V8[206]
                  V8[208] = b[V8[209]]
                  V8[209] = "new"
                  V8[207] = V8[208][V8[209]]
                  V8[209] = 968.80957
                  V8[208] = V8[207](V8[209], V8[210], V8[211])
                  V8[210] = "CFrame"
                  V8[212] = 33436.03515625
                  V8[207] = "CFrameQuest"
                  b[V8[207]] = V8[208]
                  V8[209] = b[V8[210]]
                  V8[210] = "new"
                  V8[207] = V8[209][V8[210]]
                  V8[211] = 129.55599975586
                  V8[210] = 919.43853759766
                  V8[209] = V8[207](V8[210], V8[211], V8[212])
                  V8[207] = "CFrameMon"
                  b[V8[207]] = V8[209]
                  _pc = 2055
                elseif _pc == 1063 then
                  O = V8[126]
                  if V8[123] then _pc = 129 else _pc = 1168 end
                end
              else
                if _pc == 1067 then
                  U8 = "CFrame"
                  s8 = "Mon"
                  D8 = "Desert Officer"
                  t8 = "LevelQuest"
                  b[s8] = D8
                  p8 = 4198.7846679688
                  H8 = 9.4238529205322
                  B8 = "NameMon"
                  s8 = 2
                  k8 = 4051.2016601563
                  b[t8] = s8
                  t8 = "DesertQuest"
                  E8 = "NameQuest"
                  b[E8] = t8
                  E8 = "Desert Officer"
                  b[B8] = E8
                  Z8 = b[U8]
                  U8 = "new"
                  B8 = Z8[U8]
                  U8 = 928.87567138672
                  Z8 = B8(U8, H8, p8)
                  H8 = "CFrame"
                  B8 = "CFrameQuest"
                  b[B8] = Z8
                  U8 = b[H8]
                  H8 = "new"
                  p8 = 14.719701766968
                  B8 = U8[H8]
                  H8 = 1521.5589599609
                  U8 = B8(H8, p8, k8)
                  B8 = "CFrameMon"
                  b[B8] = U8
                  _pc = 2785
                elseif _pc == 1070 then
                  V8[153] = "MyLevel"
                  V8[152] = b[V8[153]]
                  V8[153] = 975
                  V8[150] = O
                  V8[151] = V8[152]>=V8[153]
                  V8[147] = V8[151]
                  if V8[151] then _pc = 514 else _pc = 1468 end
                elseif _pc == 1072 then
                  V8[169] = "LevelQuest"
                  V8[168] = "Mon"
                  V8[170] = "NameQuest"
                  V8[165] = "Lab Subordinate"
                  b[V8[168]] = V8[165]
                  V8[168] = 1
                  b[V8[169]] = V8[168]
                  V8[169] = "IceSideQuest"
                  V8[174] = 82.128692626953
                  V8[176] = -4523.7241210938
                  V8[173] = "CFrame"
                  b[V8[170]] = V8[169]
                  V8[171] = "NameMon"
                  V8[170] = "Lab Subordinate"
                  b[V8[171]] = V8[170]
                  V8[172] = b[V8[173]]
                  V8[173] = "new"
                  V8[171] = V8[172][V8[173]]
                  V8[175] = -4851.8383789063
                  V8[173] = -6229.7006835938
                  V8[172] = V8[171](V8[173], V8[174], V8[175])
                  V8[171] = "CFrameQuest"
                  b[V8[171]] = V8[172]
                  V8[174] = "CFrame"
                  V8[173] = b[V8[174]]
                  V8[174] = "new"
                  V8[171] = V8[173][V8[174]]
                  V8[174] = -5770.865234375
                  V8[175] = 82.135726928711
                  V8[173] = V8[171](V8[174], V8[175], V8[176])
                  V8[171] = "CFrameMon"
                  b[V8[171]] = V8[173]
                  _pc = 2055
                elseif _pc == 1085 then
                  V8[403] = 1.49904711e-08
                  V8[404] = -0.250778586
                  V8[402] = 1
                  V8[399] = 4.22142143e-08
                  V8[396] = 37.7981339
                  V8[387] = "Head Baker"
                  V8[390] = "Mon"
                  b[V8[390]] = V8[387]
                  V8[405] = 2.64211941e-08
                  V8[406] = -0.96804446
                  V8[392] = "NameQuest"
                  V8[390] = 2
                  V8[391] = "LevelQuest"
                  V8[400] = .250778586
                  b[V8[391]] = V8[390]
                  V8[391] = "CakeQuest2"
                  V8[401] = 4.74911062e-08
                  b[V8[392]] = V8[391]
                  V8[393] = "NameMon"
                  V8[392] = "Head Baker"
                  V8[395] = "CFrame"
                  b[V8[393]] = V8[392]
                  V8[397] = -12842.5391
                  V8[394] = b[V8[395]]
                  V8[395] = "new"
                  V8[398] = -0.96804446
                  V8[393] = V8[394][V8[395]]
                  V8[395] = -1927.91602
                  V8[394] = V8[393](V8[395], V8[396], V8[397], V8[398], V8[399], V8[400], V8[401], V8[402], V8[403], V8[404], V8[405], V8[406])
                  V8[396] = "CFrame"
                  V8[398] = -12869.293945313
                  V8[393] = "CFrameQuest"
                  V8[397] = 82.884521484375
                  b[V8[393]] = V8[394]
                  V8[395] = b[V8[396]]
                  V8[396] = "new"
                  V8[393] = V8[395][V8[396]]
                  V8[396] = -2216.1882324219
                  V8[395] = V8[393](V8[396], V8[397], V8[398])
                  V8[393] = "CFrameMon"
                  b[V8[393]] = V8[395]
                  _pc = 787
                elseif _pc == 1086 then
                  V8[175] = 0
                  V8[162] = "Mon"
                  V8[159] = "Winter Warrior"
                  V8[165] = "NameMon"
                  V8[163] = "LevelQuest"
                  b[V8[162]] = V8[159]
                  V8[162] = 2
                  V8[164] = "NameQuest"
                  b[V8[163]] = V8[162]
                  V8[171] = 0
                  V8[174] = 1
                  V8[172] = .92718488
                  V8[173] = 0
                  V8[163] = "SnowMountainQuest"
                  V8[167] = "CFrame"
                  b[V8[164]] = V8[163]
                  V8[164] = "Winter Warrior"
                  V8[178] = -0.374604106
                  b[V8[165]] = V8[164]
                  V8[176] = -0.92718488
                  V8[166] = b[V8[167]]
                  V8[177] = 0
                  V8[167] = "new"
                  V8[165] = V8[166][V8[167]]
                  V8[170] = -0.374604106
                  V8[167] = 609.858826
                  V8[168] = 400.119904
                  V8[169] = -5372.25928
                  V8[166] = V8[165](V8[167], V8[168], V8[169], V8[170], V8[171], V8[172], V8[173], V8[174], V8[175], V8[176], V8[177], V8[178])
                  V8[168] = "CFrame"
                  V8[165] = "CFrameQuest"
                  b[V8[165]] = V8[166]
                  V8[170] = -5199.4165039063
                  V8[169] = 475.63980102539
                  V8[167] = b[V8[168]]
                  V8[168] = "new"
                  V8[165] = V8[167][V8[168]]
                  V8[168] = 1142.7451171875
                  V8[167] = V8[165](V8[168], V8[169], V8[170])
                  V8[165] = "CFrameMon"
                  b[V8[165]] = V8[167]
                  _pc = 2055
                elseif _pc == 1092 then
                  V8[336] = "Mon"
                  V8[341] = "CFrame"
                  V8[339] = "NameMon"
                  V8[342] = 172.017181
                  V8[333] = "Demonic Soul"
                  V8[337] = "LevelQuest"
                  b[V8[336]] = V8[333]
                  V8[346] = -1
                  V8[336] = 1
                  V8[351] = 0
                  V8[352] = 0
                  b[V8[337]] = V8[336]
                  V8[350] = 1
                  V8[349] = 0
                  V8[338] = "NameQuest"
                  V8[343] = 6078.46533
                  V8[348] = 1
                  V8[337] = "HauntedQuest2"
                  b[V8[338]] = V8[337]
                  V8[338] = "Demonic Soul"
                  V8[345] = 0
                  b[V8[339]] = V8[338]
                  V8[340] = b[V8[341]]
                  V8[341] = "new"
                  V8[344] = 0
                  V8[339] = V8[340][V8[341]]
                  V8[347] = 0
                  V8[341] = -9516.99316
                  V8[340] = V8[339](V8[341], V8[342], V8[343], V8[344], V8[345], V8[346], V8[347], V8[348], V8[349], V8[350], V8[351], V8[352])
                  V8[339] = "CFrameQuest"
                  V8[344] = 6158.9931640625
                  V8[342] = "CFrame"
                  b[V8[339]] = V8[340]
                  V8[341] = b[V8[342]]
                  V8[342] = "new"
                  V8[339] = V8[341][V8[342]]
                  V8[343] = 172.10482788086
                  V8[342] = -9505.8720703125
                  V8[341] = V8[339](V8[342], V8[343], V8[344])
                  V8[339] = "CFrameMon"
                  b[V8[339]] = V8[341]
                  _pc = 787
                end
              end
            end
          else
            if _pc < 1197 then
              if _pc < 1152 then
                if _pc == 1115 then
                  V8[325] = -9902.01953
                  V8[318] = "Mon"
                  V8[324] = 389.971039
                  V8[315] = "Musketeer Pirate"
                  b[V8[318]] = V8[315]
                  V8[318] = 2
                  V8[333] = 0
                  V8[327] = 0
                  V8[319] = "LevelQuest"
                  V8[329] = 0
                  V8[320] = "NameQuest"
                  V8[332] = -0.996196866
                  b[V8[319]] = V8[318]
                  V8[319] = "DeepForestIsland2"
                  V8[323] = "CFrame"
                  b[V8[320]] = V8[319]
                  V8[321] = "NameMon"
                  V8[320] = "Musketeer Pirate"
                  b[V8[321]] = V8[320]
                  V8[322] = b[V8[323]]
                  V8[326] = -0.0871315002
                  V8[330] = 1
                  V8[334] = -0.0871315002
                  V8[331] = 0
                  V8[328] = .996196866
                  V8[323] = "new"
                  V8[321] = V8[322][V8[323]]
                  V8[323] = -12680.3818
                  V8[322] = V8[321](V8[323], V8[324], V8[325], V8[326], V8[327], V8[328], V8[329], V8[330], V8[331], V8[332], V8[333], V8[334])
                  V8[321] = "CFrameQuest"
                  V8[324] = "CFrame"
                  V8[325] = 391.54565429688
                  b[V8[321]] = V8[322]
                  V8[323] = b[V8[324]]
                  V8[326] = -9859.177734375
                  V8[324] = "new"
                  V8[321] = V8[323][V8[324]]
                  V8[324] = -13457.904296875
                  V8[323] = V8[321](V8[324], V8[325], V8[326])
                  V8[321] = "CFrameMon"
                  b[V8[321]] = V8[323]
                  _pc = 787
                elseif _pc == 1120 then
                  V8[396] = "Mon"
                  V8[393] = "Cocoa Warrior"
                  V8[397] = "LevelQuest"
                  b[V8[396]] = V8[393]
                  V8[396] = 1
                  b[V8[397]] = V8[396]
                  V8[398] = "NameQuest"
                  V8[402] = 29.876001358032
                  V8[401] = "CFrame"
                  V8[397] = "ChocQuest1"
                  b[V8[398]] = V8[397]
                  V8[399] = "NameMon"
                  V8[398] = "Cocoa Warrior"
                  b[V8[399]] = V8[398]
                  V8[400] = b[V8[401]]
                  V8[401] = "new"
                  V8[403] = -12201.233398438
                  V8[399] = V8[400][V8[401]]
                  V8[401] = 233.22836303711
                  V8[400] = V8[399](V8[401], V8[402], V8[403])
                  V8[399] = "CFrameQuest"
                  V8[402] = "CFrame"
                  b[V8[399]] = V8[400]
                  V8[401] = b[V8[402]]
                  V8[402] = "new"
                  V8[403] = 80.574996948242
                  V8[404] = -12352.387695313
                  V8[399] = V8[401][V8[402]]
                  V8[402] = -21.553283691406
                  V8[401] = V8[399](V8[402], V8[403], V8[404])
                  V8[399] = "CFrameMon"
                  b[V8[399]] = V8[401]
                  _pc = 787
                elseif _pc == 1134 then
                  O = V8[294]
                  if V8[291] then _pc = 1775 else _pc = 44 end
                elseif _pc == 1139 then
                  p = "Data"
                  H = B[D[1]]
                  Z = H[p]
                  H = "Level"
                  E = Z[H]
                  Z = "Value"
                  O = E[Z]
                  E = "MyLevel"
                  Z = "World1"
                  b[E] = O
                  E = b[Z]
                  if E then _pc = 141 else _pc = 295 end
                elseif _pc == 1147 then
                  O = V8[138]
                  if V8[135] then _pc = 2998 else _pc = 922 end
                end
              else
                if _pc == 1152 then
                  V8[183] = "MyLevel"
                  V8[182] = b[V8[183]]
                  V8[180] = O
                  V8[183] = 1175
                  V8[181] = V8[182]>=V8[183]
                  V8[177] = V8[181]
                  if V8[181] then _pc = 3193 else _pc = 1944 end
                elseif _pc == 1157 then
                  V8[429] = "MyLevel"
                  V8[428] = b[V8[429]]
                  V8[429] = 2449
                  V8[427] = V8[428]<=V8[429]
                  V8[423] = V8[427]
                  _pc = 3352
                elseif _pc == 1168 then
                  V8[132] = O
                  V8[135] = "MyLevel"
                  V8[134] = b[V8[135]]
                  V8[135] = 875
                  V8[133] = V8[134]>=V8[135]
                  V8[129] = V8[133]
                  if V8[133] then _pc = 1049 else _pc = 3118 end
                elseif _pc == 1186 then
                  O = V8[36]
                  if V8[33] then _pc = 3263 else _pc = 1233 end
                elseif _pc == 1189 then
                  V8[189] = "Ship Deckhand"
                  V8[192] = "Mon"
                  b[V8[192]] = V8[189]
                  V8[192] = 1
                  V8[199] = 32911.6016
                  V8[193] = "LevelQuest"
                  b[V8[193]] = V8[192]
                  V8[194] = "NameQuest"
                  V8[193] = "ShipQuest1"
                  b[V8[194]] = V8[193]
                  V8[195] = "NameMon"
                  V8[197] = "CFrame"
                  V8[194] = "Ship Deckhand"
                  b[V8[195]] = V8[194]
                  V8[196] = b[V8[197]]
                  V8[198] = 125.092171
                  V8[197] = "new"
                  V8[195] = V8[196][V8[197]]
                  V8[197] = 1037.80127
                  V8[196] = V8[195](V8[197], V8[198], V8[199])
                  V8[195] = "CFrameQuest"
                  b[V8[195]] = V8[196]
                  V8[198] = "CFrame"
                  V8[197] = b[V8[198]]
                  V8[198] = "new"
                  V8[200] = 33059.24609375
                  V8[195] = V8[197][V8[198]]
                  V8[198] = 1212.0111083984
                  V8[199] = 150.79205322266
                  V8[197] = V8[195](V8[198], V8[199], V8[200])
                  V8[195] = "CFrameMon"
                  b[V8[195]] = V8[197]
                  _pc = 2055
                elseif _pc == 1195 then
                  V8[270] = 1004.5042724609
                  V8[265] = "NameQuest"
                  V8[269] = "CFrame"
                  V8[267] = "NameMon"
                  V8[264] = "Mon"
                  V8[266] = "LevelQuest"
                  V8[261] = "Hydra Enforcer"
                  b[V8[264]] = V8[261]
                  V8[264] = "VenomCrewQuest"
                  V8[272] = 705.7958984375
                  b[V8[265]] = V8[264]
                  V8[265] = 1
                  b[V8[266]] = V8[265]
                  V8[266] = "Hydra Enforcer"
                  b[V8[267]] = V8[266]
                  V8[268] = b[V8[269]]
                  V8[271] = 758.69445800781
                  V8[269] = "new"
                  V8[267] = V8[268][V8[269]]
                  V8[269] = 5213.8740234375
                  V8[268] = V8[267](V8[269], V8[270], V8[271])
                  V8[267] = "CFrameQuest"
                  V8[270] = "CFrame"
                  b[V8[267]] = V8[268]
                  V8[269] = b[V8[270]]
                  V8[270] = "new"
                  V8[267] = V8[269][V8[270]]
                  V8[270] = 4584.6928710938
                  V8[271] = 1002.6435546875
                  V8[269] = V8[267](V8[270], V8[271], V8[272])
                  V8[267] = "CFrameMon"
                  b[V8[267]] = V8[269]
                  _pc = 787
                end
              end
            else
              if _pc < 1233 then
                if _pc == 1197 then
                  O = V8[432]
                  if V8[429] then _pc = 1298 else _pc = 2931 end
                elseif _pc == 1201 then
                  l = "MyLevel"
                  S = b[l]
                  l = 39
                  d = S<=l
                  g = d
                  _pc = 1359
                elseif _pc == 1205 then
                  O = V8[468]
                  if V8[465] then _pc = 3175 else _pc = 251 end
                elseif _pc == 1215 then
                  V8[279] = "MyLevel"
                  V8[278] = b[V8[279]]
                  V8[279] = 1724
                  V8[277] = V8[278]<=V8[279]
                  V8[273] = V8[277]
                  _pc = 1476
                elseif _pc == 1218 then
                  V8[315] = "MyLevel"
                  V8[314] = b[V8[315]]
                  V8[315] = 1924
                  V8[313] = V8[314]<=V8[315]
                  V8[309] = V8[313]
                  _pc = 863
                elseif _pc == 1226 then
                  D8 = "MyLevel"
                  r8 = O
                  b8 = b[D8]
                  D8 = 60
                  I = b8>=D8
                  L = I
                  if I then _pc = 1593 else _pc = 2467 end
                end
              else
                if _pc == 1233 then
                  V8[45] = "MyLevel"
                  V8[44] = b[V8[45]]
                  V8[42] = O
                  V8[45] = 275
                  V8[43] = V8[44]>=V8[45]
                  V8[39] = V8[43]
                  if V8[43] then _pc = 480 else _pc = 2446 end
                elseif _pc == 1242 then
                  V8[63] = "MyLevel"
                  V8[62] = b[V8[63]]
                  V8[63] = 399
                  V8[61] = V8[62]<=V8[63]
                  V8[57] = V8[61]
                  _pc = 236
                elseif _pc == 1251 then
                  V8[72] = 25.217861175537
                  V8[63] = "Fishman Commando"
                  V8[67] = "LevelQuest"
                  V8[66] = "Mon"
                  b[V8[66]] = V8[63]
                  V8[66] = 2
                  b[V8[67]] = V8[66]
                  V8[68] = "NameQuest"
                  V8[67] = "FishmanQuest"
                  b[V8[68]] = V8[67]
                  V8[69] = "NameMon"
                  V8[71] = "CFrame"
                  V8[68] = "Fishman Commando"
                  V8[73] = 1631.5725097656
                  b[V8[69]] = V8[68]
                  V8[70] = b[V8[71]]
                  V8[71] = "new"
                  V8[69] = V8[70][V8[71]]
                  V8[71] = 61402.93359375
                  V8[70] = V8[69](V8[71], V8[72], V8[73])
                  V8[69] = "CFrameQuest"
                  V8[73] = 57.614250183105
                  b[V8[69]] = V8[70]
                  V8[72] = "CFrame"
                  V8[71] = b[V8[72]]
                  V8[72] = "new"
                  V8[69] = V8[71][V8[72]]
                  V8[72] = 62045.4140625
                  V8[74] = 1278.9182128906
                  V8[71] = V8[69](V8[72], V8[73], V8[74])
                  V8[69] = "CFrameMon"
                  b[V8[69]] = V8[71]
                  _pc = 2785
                elseif _pc == 1253 then
                  V8[282] = O
                  V8[285] = "MyLevel"
                  V8[284] = b[V8[285]]
                  V8[285] = 1725
                  V8[283] = V8[284]>=V8[285]
                  V8[279] = V8[283]
                  if V8[283] then _pc = 237 else _pc = 3283 end
                elseif _pc == 1257 then
                  V8[99] = "MyLevel"
                  V8[98] = b[V8[99]]
                  V8[99] = 625
                  V8[96] = O
                  V8[97] = V8[98]>=V8[99]
                  V8[93] = V8[97]
                  if V8[97] then _pc = 1667 else _pc = 2296 end
                elseif _pc == 1264 then
                  V8[39] = "MyLevel"
                  V8[36] = O
                  V8[38] = b[V8[39]]
                  V8[39] = 250
                  V8[37] = V8[38]>=V8[39]
                  V8[33] = V8[37]
                  if V8[37] then _pc = 2385 else _pc = 1186 end
                end
              end
            end
          end
        else
          if _pc < 1468 then
            if _pc < 1359 then
              if _pc < 1310 then
                if _pc == 1267 then
                  O = V8[186]
                  if V8[183] then _pc = 2993 else _pc = 2956 end
                elseif _pc == 1275 then
                  O = V8[342]
                  if V8[339] then _pc = 2095 else _pc = 2244 end
                elseif _pc == 1286 then
                  V8[51] = "MyLevel"
                  V8[50] = b[V8[51]]
                  V8[51] = 324
                  V8[49] = V8[50]<=V8[51]
                  V8[45] = V8[49]
                  _pc = 2278
                elseif _pc == 1287 then
                  V8[459] = "MyLevel"
                  V8[456] = O
                  V8[458] = b[V8[459]]
                  V8[459] = 2575
                  V8[457] = V8[458]>=V8[459]
                  V8[453] = V8[457]
                  if V8[457] then _pc = 2542 else _pc = 2054 end
                elseif _pc == 1298 then
                  V8[432] = "Mon"
                  V8[433] = "LevelQuest"
                  V8[429] = "Isle Outlaw"
                  b[V8[432]] = V8[429]
                  V8[432] = 1
                  b[V8[433]] = V8[432]
                  V8[433] = "TikiQuest1"
                  V8[434] = "NameQuest"
                  V8[435] = "NameMon"
                  V8[438] = 61.135334014893
                  b[V8[434]] = V8[433]
                  V8[439] = -173.41360473633
                  V8[437] = "CFrame"
                  V8[440] = -264.46377563477
                  V8[434] = "Isle Outlaw"
                  b[V8[435]] = V8[434]
                  V8[436] = b[V8[437]]
                  V8[437] = "new"
                  V8[435] = V8[436][V8[437]]
                  V8[437] = -16547.748046875
                  V8[436] = V8[435](V8[437], V8[438], V8[439])
                  V8[435] = "CFrameQuest"
                  b[V8[435]] = V8[436]
                  V8[438] = "CFrame"
                  V8[437] = b[V8[438]]
                  V8[438] = "new"
                  V8[435] = V8[437][V8[438]]
                  V8[439] = 116.13899993896
                  V8[438] = -16442.814453125
                  V8[437] = V8[435](V8[438], V8[439], V8[440])
                  V8[435] = "CFrameMon"
                  b[V8[435]] = V8[437]
                  _pc = 787
                end
              else
                if _pc == 1310 then
                  V8[339] = "MyLevel"
                  V8[338] = b[V8[339]]
                  V8[339] = 2025
                  V8[337] = V8[338]>=V8[339]
                  V8[333] = V8[337]
                  V8[336] = O
                  if V8[337] then _pc = 3156 else _pc = 903 end
                elseif _pc == 1318 then
                  V8[186] = O
                  V8[189] = "MyLevel"
                  V8[188] = b[V8[189]]
                  V8[189] = 1200
                  V8[187] = V8[188]>=V8[189]
                  V8[183] = V8[187]
                  if V8[187] then _pc = 3277 else _pc = 1267 end
                elseif _pc == 1321 then
                  V8[99] = "Galley Captain"
                  V8[102] = "Mon"
                  b[V8[102]] = V8[99]
                  V8[103] = "LevelQuest"
                  V8[104] = "NameQuest"
                  V8[105] = "NameMon"
                  V8[107] = "CFrame"
                  V8[109] = 4087.6826171875
                  V8[102] = 2
                  b[V8[103]] = V8[102]
                  V8[103] = "FountainQuest"
                  b[V8[104]] = V8[103]
                  V8[104] = "Galley Captain"
                  V8[108] = 76.373168945313
                  b[V8[105]] = V8[104]
                  V8[106] = b[V8[107]]
                  V8[107] = "new"
                  V8[105] = V8[106][V8[107]]
                  V8[107] = 5259.7983398438
                  V8[106] = V8[105](V8[107], V8[108], V8[109])
                  V8[109] = 115.51163482666
                  V8[105] = "CFrameQuest"
                  b[V8[105]] = V8[106]
                  V8[108] = "CFrame"
                  V8[107] = b[V8[108]]
                  V8[110] = 4709.0668945313
                  V8[108] = "new"
                  V8[105] = V8[107][V8[108]]
                  V8[108] = 5651.3369140625
                  V8[107] = V8[105](V8[108], V8[109], V8[110])
                  V8[105] = "CFrameMon"
                  b[V8[105]] = V8[107]
                  _pc = 2785
                elseif _pc == 1330 then
                  V8[235] = "LevelQuest"
                  V8[239] = "CFrame"
                  V8[234] = "Mon"
                  V8[231] = "Water Fighter"
                  b[V8[234]] = V8[231]
                  V8[234] = 2
                  V8[236] = "NameQuest"
                  b[V8[235]] = V8[234]
                  V8[235] = "ForgottenQuest"
                  V8[237] = "NameMon"
                  b[V8[236]] = V8[235]
                  V8[236] = "Water Fighter"
                  b[V8[237]] = V8[236]
                  V8[238] = b[V8[239]]
                  V8[239] = "new"
                  V8[240] = 240
                  V8[237] = V8[238][V8[239]]
                  V8[239] = -3054
                  V8[241] = -10146
                  V8[238] = V8[237](V8[239], V8[240], V8[241])
                  V8[240] = "CFrame"
                  V8[237] = "CFrameQuest"
                  b[V8[237]] = V8[238]
                  V8[241] = 252
                  V8[239] = b[V8[240]]
                  V8[240] = "new"
                  V8[237] = V8[239][V8[240]]
                  V8[242] = -10501
                  V8[240] = -3291
                  V8[239] = V8[237](V8[240], V8[241], V8[242])
                  V8[237] = "CFrameMon"
                  b[V8[237]] = V8[239]
                  _pc = 2055
                elseif _pc == 1336 then
                  V8[311] = 0
                  V8[316] = .707134247
                  V8[301] = "LevelQuest"
                  V8[300] = "Mon"
                  V8[297] = "Forest Pirate"
                  b[V8[300]] = V8[297]
                  V8[300] = 1
                  V8[305] = "CFrame"
                  V8[312] = 1
                  V8[302] = "NameQuest"
                  b[V8[301]] = V8[300]
                  V8[301] = "DeepForestIsland"
                  V8[314] = .707079291
                  V8[313] = -0
                  b[V8[302]] = V8[301]
                  V8[302] = "Forest Pirate"
                  V8[310] = -0.707079291
                  V8[308] = .707134247
                  V8[303] = "NameMon"
                  b[V8[303]] = V8[302]
                  V8[307] = -7625.40137
                  V8[309] = -0
                  V8[306] = 331.488495
                  V8[304] = b[V8[305]]
                  V8[305] = "new"
                  V8[315] = 0
                  V8[303] = V8[304][V8[305]]
                  V8[305] = -13234.04
                  V8[304] = V8[303](V8[305], V8[306], V8[307], V8[308], V8[309], V8[310], V8[311], V8[312], V8[313], V8[314], V8[315], V8[316])
                  V8[303] = "CFrameQuest"
                  b[V8[303]] = V8[304]
                  V8[306] = "CFrame"
                  V8[305] = b[V8[306]]
                  V8[306] = "new"
                  V8[303] = V8[305][V8[306]]
                  V8[306] = -13274.478515625
                  V8[308] = -7769.5805664063
                  V8[307] = 332.37814331055
                  V8[305] = V8[303](V8[306], V8[307], V8[308])
                  V8[303] = "CFrameMon"
                  b[V8[303]] = V8[305]
                  _pc = 787
                elseif _pc == 1353 then
                  V8[21] = "MyLevel"
                  V8[20] = b[V8[21]]
                  V8[21] = 189
                  V8[19] = V8[20]<=V8[21]
                  V8[15] = V8[19]
                  _pc = 454
                end
              end
            else
              if _pc < 1385 then
                if _pc == 1359 then
                  O = A
                  if g then _pc = 2078 else _pc = 1373 end
                elseif _pc == 1368 then
                  O = N
                  if J then _pc = 1884 else _pc = 2960 end
                elseif _pc == 1373 then
                  L = "MyLevel"
                  c = O
                  O8 = b[L]
                  L = 40
                  e = O8>=L
                  l = e
                  if e then _pc = 284 else _pc = 2075 end
                elseif _pc == 1374 then
                  V8[129] = "Marine Lieutenant"
                  V8[145] = 0
                  V8[135] = "NameMon"
                  V8[143] = 0
                  V8[133] = "LevelQuest"
                  V8[134] = "NameQuest"
                  V8[132] = "Mon"
                  b[V8[132]] = V8[129]
                  V8[142] = .500031412
                  V8[141] = 0
                  V8[132] = 1
                  V8[146] = -0.500031412
                  V8[140] = .866007268
                  b[V8[133]] = V8[132]
                  V8[133] = "MarineQuest3"
                  b[V8[134]] = V8[133]
                  V8[138] = 71.7140732
                  V8[144] = 1
                  V8[134] = "Marine Lieutenant"
                  V8[147] = 0
                  b[V8[135]] = V8[134]
                  V8[137] = "CFrame"
                  V8[136] = b[V8[137]]
                  V8[137] = "new"
                  V8[135] = V8[136][V8[137]]
                  V8[139] = -3216.06812
                  V8[148] = .866007268
                  V8[137] = -2440.79639
                  V8[136] = V8[135](V8[137], V8[138], V8[139], V8[140], V8[141], V8[142], V8[143], V8[144], V8[145], V8[146], V8[147], V8[148])
                  V8[135] = "CFrameQuest"
                  V8[139] = 75.897277832031
                  V8[140] = -3070.0891113281
                  b[V8[135]] = V8[136]
                  V8[138] = "CFrame"
                  V8[137] = b[V8[138]]
                  V8[138] = "new"
                  V8[135] = V8[137][V8[138]]
                  V8[138] = -2821.3723144531
                  V8[137] = V8[135](V8[138], V8[139], V8[140])
                  V8[135] = "CFrameMon"
                  b[V8[135]] = V8[137]
                  _pc = 2055
                elseif _pc == 1377 then
                  O = V8[90]
                  if V8[87] then _pc = 660 else _pc = 1257 end
                end
              else
                if _pc == 1385 then
                  V8[156] = O
                  V8[159] = "MyLevel"
                  V8[158] = b[V8[159]]
                  V8[159] = 1000
                  V8[157] = V8[158]>=V8[159]
                  V8[153] = V8[157]
                  if V8[157] then _pc = 656 else _pc = 3100 end
                elseif _pc == 1392 then
                  V8[486] = "Mon"
                  V8[483] = "Grand Devotee"
                  b[V8[486]] = V8[483]
                  V8[486] = 2
                  V8[489] = "NameMon"
                  V8[488] = "NameQuest"
                  V8[487] = "LevelQuest"
                  V8[491] = "CFrame"
                  b[V8[487]] = V8[486]
                  V8[487] = "SubmergedQuest3"
                  b[V8[488]] = V8[487]
                  V8[488] = "Grand Devotee"
                  b[V8[489]] = V8[488]
                  V8[493] = 9614.3935546875
                  V8[494] = 9808.705078125
                  V8[490] = b[V8[491]]
                  V8[491] = "new"
                  V8[492] = -1992.4481201172
                  V8[489] = V8[490][V8[491]]
                  V8[491] = 9635.8701171875
                  V8[490] = V8[489](V8[491], V8[492], V8[493])
                  V8[489] = "CFrameQuest"
                  V8[492] = "CFrame"
                  b[V8[489]] = V8[490]
                  V8[493] = -1993.4742431641
                  V8[491] = b[V8[492]]
                  V8[492] = "new"
                  V8[489] = V8[491][V8[492]]
                  V8[492] = 9591.0546875
                  V8[491] = V8[489](V8[492], V8[493], V8[494])
                  V8[489] = "CFrameMon"
                  b[V8[489]] = V8[491]
                  _pc = 787
                elseif _pc == 1424 then
                  V8[87] = "MyLevel"
                  V8[86] = b[V8[87]]
                  V8[87] = 525
                  V8[84] = O
                  V8[85] = V8[86]>=V8[87]
                  V8[81] = V8[85]
                  if V8[85] then _pc = 2091 else _pc = 3027 end
                elseif _pc == 1431 then
                  O = V8[6]
                  if V8[3] then _pc = 396 else _pc = 837 end
                elseif _pc == 1449 then
                  V8[420] = "Mon"
                  V8[417] = "Candy Pirate"
                  V8[422] = "NameQuest"
                  V8[423] = "NameMon"
                  V8[426] = 20.378934860229
                  V8[427] = -14446.334960938
                  V8[421] = "LevelQuest"
                  b[V8[420]] = V8[417]
                  V8[420] = 1
                  b[V8[421]] = V8[420]
                  V8[425] = "CFrame"
                  V8[428] = -14562.404296875
                  V8[421] = "CandyQuest1"
                  b[V8[422]] = V8[421]
                  V8[422] = "Candy Pirate"
                  b[V8[423]] = V8[422]
                  V8[424] = b[V8[425]]
                  V8[425] = "new"
                  V8[423] = V8[424][V8[425]]
                  V8[425] = -1150.0400390625
                  V8[424] = V8[423](V8[425], V8[426], V8[427])
                  V8[423] = "CFrameQuest"
                  V8[426] = "CFrame"
                  b[V8[423]] = V8[424]
                  V8[427] = 26.016523361206
                  V8[425] = b[V8[426]]
                  V8[426] = "new"
                  V8[423] = V8[425][V8[426]]
                  V8[426] = -1310.5003662109
                  V8[425] = V8[423](V8[426], V8[427], V8[428])
                  V8[423] = "CFrameMon"
                  b[V8[423]] = V8[425]
                  _pc = 787
                elseif _pc == 1455 then
                  V8[378] = O
                  V8[381] = "MyLevel"
                  V8[380] = b[V8[381]]
                  V8[381] = 2225
                  V8[379] = V8[380]>=V8[381]
                  V8[375] = V8[379]
                  if V8[379] then _pc = 2320 else _pc = 605 end
                end
              end
            end
          else
            if _pc < 1593 then
              if _pc < 1496 then
                if _pc == 1468 then
                  O = V8[150]
                  if V8[147] then _pc = 2390 else _pc = 1385 end
                elseif _pc == 1472 then
                  V8[271] = "NameQuest"
                  V8[270] = "Mon"
                  V8[267] = "Venomous Assailant"
                  b[V8[270]] = V8[267]
                  V8[273] = "NameMon"
                  V8[270] = "VenomCrewQuest"
                  V8[275] = "CFrame"
                  b[V8[271]] = V8[270]
                  V8[272] = "LevelQuest"
                  V8[271] = 2
                  b[V8[272]] = V8[271]
                  V8[272] = "Venomous Assailant"
                  b[V8[273]] = V8[272]
                  V8[274] = b[V8[275]]
                  V8[275] = "new"
                  V8[276] = 1004.5042724609
                  V8[273] = V8[274][V8[275]]
                  V8[277] = 758.69445800781
                  V8[275] = 5213.8740234375
                  V8[274] = V8[273](V8[275], V8[276], V8[277])
                  V8[276] = "CFrame"
                  V8[277] = 1078.9409179688
                  V8[273] = "CFrameQuest"
                  b[V8[273]] = V8[274]
                  V8[275] = b[V8[276]]
                  V8[276] = "new"
                  V8[273] = V8[275][V8[276]]
                  V8[278] = 881.80023193359
                  V8[276] = 4638.7856445313
                  V8[275] = V8[273](V8[276], V8[277], V8[278])
                  V8[273] = "CFrameMon"
                  b[V8[273]] = V8[275]
                  _pc = 787
                elseif _pc == 1475 then
                  O = V8[210]
                  if V8[207] then _pc = 2775 else _pc = 1544 end
                elseif _pc == 1476 then
                  O = V8[276]
                  if V8[273] then _pc = 848 else _pc = 1253 end
                elseif _pc == 1485 then
                  V8[297] = "MyLevel"
                  V8[296] = b[V8[297]]
                  V8[294] = O
                  V8[297] = 1800
                  V8[295] = V8[296]>=V8[297]
                  V8[291] = V8[295]
                  if V8[295] then _pc = 875 else _pc = 1134 end
                end
              else
                if _pc == 1496 then
                  V8[411] = "MyLevel"
                  V8[410] = b[V8[411]]
                  V8[411] = 2374
                  V8[409] = V8[410]<=V8[411]
                  V8[405] = V8[409]
                  _pc = 1969
                elseif _pc == 1498 then
                  O = V8[246]
                  if V8[243] then _pc = 2561 else _pc = 2237 end
                elseif _pc == 1524 then
                  V8[447] = "MyLevel"
                  V8[446] = b[V8[447]]
                  V8[447] = 2550
                  V8[445] = V8[446]<=V8[447]
                  V8[441] = V8[445]
                  _pc = 1908
                elseif _pc == 1537 then
                  O = V8[480]
                  if V8[477] then _pc = 3292 else _pc = 1635 end
                elseif _pc == 1544 then
                  V8[216] = O
                  V8[219] = "MyLevel"
                  V8[218] = b[V8[219]]
                  V8[219] = 1350
                  V8[217] = V8[218]>=V8[219]
                  V8[213] = V8[217]
                  if V8[217] then _pc = 409 else _pc = 1864 end
                elseif _pc == 1554 then
                  V8[231] = "MyLevel"
                  V8[230] = b[V8[231]]
                  V8[228] = O
                  V8[231] = 1425
                  V8[229] = V8[230]>=V8[231]
                  V8[225] = V8[229]
                  if V8[229] then _pc = 157 else _pc = 2364 end
                end
              end
            else
              if _pc < 1641 then
                if _pc == 1593 then
                  D8 = "MyLevel"
                  b8 = b[D8]
                  D8 = 74
                  I = b8<=D8
                  L = I
                  _pc = 2467
                elseif _pc == 1597 then
                  O = V8[390]
                  if V8[387] then _pc = 1085 else _pc = 3381 end
                elseif _pc == 1609 then
                  V8[24] = O
                  V8[27] = "MyLevel"
                  V8[26] = b[V8[27]]
                  V8[27] = 190
                  V8[25] = V8[26]>=V8[27]
                  V8[21] = V8[25]
                  if V8[25] then _pc = 28 else _pc = 2335 end
                elseif _pc == 1614 then
                  V8[417] = "MyLevel"
                  V8[416] = b[V8[417]]
                  V8[417] = 2399
                  V8[415] = V8[416]<=V8[417]
                  V8[411] = V8[415]
                  _pc = 578
                elseif _pc == 1625 then
                  V8[288] = O
                  V8[291] = "MyLevel"
                  V8[290] = b[V8[291]]
                  V8[291] = 1775
                  V8[289] = V8[290]>=V8[291]
                  V8[285] = V8[289]
                  if V8[289] then _pc = 50 else _pc = 91 end
                elseif _pc == 1635 then
                  V8[487] = "MyLevel"
                  V8[486] = b[V8[487]]
                  V8[487] = 2700
                  V8[483] = V8[486]>=V8[487]
                  if V8[483] then _pc = 1392 else _pc = 787 end
                end
              else
                if _pc == 1641 then
                  V8[235] = "MyLevel"
                  V8[234] = b[V8[235]]
                  V8[235] = 1450
                  V8[231] = V8[234]>=V8[235]
                  if V8[231] then _pc = 1330 else _pc = 2055 end
                elseif _pc == 1662 then
                  V8[255] = "MyLevel"
                  V8[254] = b[V8[255]]
                  V8[255] = 1599
                  V8[253] = V8[254]<=V8[255]
                  V8[249] = V8[253]
                  _pc = 2146
                elseif _pc == 1667 then
                  V8[99] = "MyLevel"
                  V8[98] = b[V8[99]]
                  V8[99] = 649
                  V8[97] = V8[98]<=V8[99]
                  V8[93] = V8[97]
                  _pc = 2296
                elseif _pc == 1687 then
                  V8[351] = "MyLevel"
                  V8[350] = b[V8[351]]
                  V8[351] = 2099
                  V8[349] = V8[350]<=V8[351]
                  V8[345] = V8[349]
                  _pc = 2581
                elseif _pc == 1698 then
                  V8[187] = -5369.7431640625
                  V8[188] = -5474.6088867188
                  V8[185] = "CFrame"
                  V8[181] = "LevelQuest"
                  V8[177] = "Magma Ninja"
                  V8[182] = "NameQuest"
                  V8[180] = "Mon"
                  b[V8[180]] = V8[177]
                  V8[180] = 1
                  b[V8[181]] = V8[180]
                  V8[183] = "NameMon"
                  V8[181] = "FireSideQuest"
                  b[V8[182]] = V8[181]
                  V8[182] = "Magma Ninja"
                  V8[186] = 29.479633331299
                  b[V8[183]] = V8[182]
                  V8[184] = b[V8[185]]
                  V8[185] = "new"
                  V8[183] = V8[184][V8[185]]
                  V8[185] = -5404.1625976563
                  V8[184] = V8[183](V8[185], V8[186], V8[187])
                  V8[183] = "CFrameQuest"
                  b[V8[183]] = V8[184]
                  V8[186] = "CFrame"
                  V8[187] = 139.89270019531
                  V8[185] = b[V8[186]]
                  V8[186] = "new"
                  V8[183] = V8[185][V8[186]]
                  V8[186] = -5751.2529296875
                  V8[185] = V8[183](V8[186], V8[187], V8[188])
                  V8[183] = "CFrameMon"
                  b[V8[183]] = V8[185]
                  _pc = 2055
                elseif _pc == 1716 then
                  O = V8[78]
                  if V8[75] then _pc = 2764 else _pc = 1424 end
                end
              end
            end
          end
        end
      end
    else
      if _pc < 2574 then
        if _pc < 2237 then
          if _pc < 1975 then
            if _pc < 1884 then
              if _pc < 1830 then
                if _pc == 1766 then
                  V8[177] = "MyLevel"
                  V8[174] = O
                  V8[176] = b[V8[177]]
                  V8[177] = 1125
                  V8[175] = V8[176]>=V8[177]
                  V8[171] = V8[175]
                  if V8[175] then _pc = 342 else _pc = 1955 end
                elseif _pc == 1775 then
                  V8[295] = "LevelQuest"
                  V8[294] = "Mon"
                  V8[291] = "Fishman Captain"
                  V8[299] = "CFrame"
                  V8[310] = -0.882952213
                  V8[296] = "NameQuest"
                  b[V8[294]] = V8[291]
                  V8[294] = 2
                  V8[297] = "NameMon"
                  V8[304] = .469463557
                  V8[305] = 0
                  b[V8[295]] = V8[294]
                  V8[295] = "DeepForestIsland3"
                  b[V8[296]] = V8[295]
                  V8[303] = 0
                  V8[309] = 0
                  V8[296] = "Fishman Captain"
                  b[V8[297]] = V8[296]
                  V8[306] = 1
                  V8[300] = 330.872955
                  V8[298] = b[V8[299]]
                  V8[307] = 0
                  V8[301] = -8761.18652
                  V8[299] = "new"
                  V8[297] = V8[298][V8[299]]
                  V8[299] = -10581.6563
                  V8[308] = -0.469463557
                  V8[302] = -0.882952213
                  V8[298] = V8[297](V8[299], V8[300], V8[301], V8[302], V8[303], V8[304], V8[305], V8[306], V8[307], V8[308], V8[309], V8[310])
                  V8[297] = "CFrameQuest"
                  b[V8[297]] = V8[298]
                  V8[300] = "CFrame"
                  V8[299] = b[V8[300]]
                  V8[302] = -9002.1103515625
                  V8[301] = 352.38140869141
                  V8[300] = "new"
                  V8[297] = V8[299][V8[300]]
                  V8[300] = -10994.701171875
                  V8[299] = V8[297](V8[300], V8[301], V8[302])
                  V8[297] = "CFrameMon"
                  b[V8[297]] = V8[299]
                  _pc = 787
                elseif _pc == 1819 then
                  V8[309] = "NameMon"
                  V8[319] = -0
                  V8[308] = "NameQuest"
                  V8[318] = 1
                  V8[307] = "LevelQuest"
                  V8[311] = "CFrame"
                  V8[314] = .707134247
                  V8[303] = "Mythological Pirate"
                  V8[312] = 331.488495
                  V8[306] = "Mon"
                  V8[322] = .707134247
                  b[V8[306]] = V8[303]
                  V8[321] = 0
                  V8[306] = 2
                  V8[313] = -7625.40137
                  b[V8[307]] = V8[306]
                  V8[307] = "DeepForestIsland"
                  b[V8[308]] = V8[307]
                  V8[320] = .707079291
                  V8[317] = 0
                  V8[308] = "Mythological Pirate"
                  V8[316] = -0.707079291
                  b[V8[309]] = V8[308]
                  V8[310] = b[V8[311]]
                  V8[311] = "new"
                  V8[309] = V8[310][V8[311]]
                  V8[315] = -0
                  V8[311] = -13234.04
                  V8[310] = V8[309](V8[311], V8[312], V8[313], V8[314], V8[315], V8[316], V8[317], V8[318], V8[319], V8[320], V8[321], V8[322])
                  V8[309] = "CFrameQuest"
                  V8[312] = "CFrame"
                  V8[314] = -6991.189453125
                  b[V8[309]] = V8[310]
                  V8[311] = b[V8[312]]
                  V8[313] = 501.08154296875
                  V8[312] = "new"
                  V8[309] = V8[311][V8[312]]
                  V8[312] = -13680.607421875
                  V8[311] = V8[309](V8[312], V8[313], V8[314])
                  V8[309] = "CFrameMon"
                  b[V8[309]] = V8[311]
                  _pc = 787
                elseif _pc == 1825 then
                  return
                elseif _pc == 1827 then
                  V8[387] = "MyLevel"
                  V8[386] = b[V8[387]]
                  V8[387] = 2250
                  V8[384] = O
                  V8[385] = V8[386]>=V8[387]
                  V8[381] = V8[385]
                  if V8[385] then _pc = 523 else _pc = 359 end
                end
              else
                if _pc == 1830 then
                  V8[93] = "MyLevel"
                  V8[92] = b[V8[93]]
                  V8[93] = 550
                  V8[90] = O
                  V8[91] = V8[92]>=V8[93]
                  V8[87] = V8[91]
                  if V8[91] then _pc = 2458 else _pc = 1377 end
                elseif _pc == 1833 then
                  V8[447] = "NameMon"
                  V8[446] = "NameQuest"
                  V8[452] = 1031.2829589844
                  V8[449] = "CFrame"
                  V8[445] = "LevelQuest"
                  V8[441] = "Isle Champion"
                  V8[444] = "Mon"
                  b[V8[444]] = V8[441]
                  V8[444] = 2
                  b[V8[445]] = V8[444]
                  V8[451] = 1051.5738525391
                  V8[445] = "TikiQuest2"
                  b[V8[446]] = V8[445]
                  V8[446] = "Isle Champion"
                  b[V8[447]] = V8[446]
                  V8[450] = 55.686328887939
                  V8[448] = b[V8[449]]
                  V8[449] = "new"
                  V8[447] = V8[448][V8[449]]
                  V8[449] = -16539.078125
                  V8[448] = V8[447](V8[449], V8[450], V8[451])
                  V8[447] = "CFrameQuest"
                  V8[450] = "CFrame"
                  b[V8[447]] = V8[448]
                  V8[449] = b[V8[450]]
                  V8[451] = 235.78254699707
                  V8[450] = "new"
                  V8[447] = V8[449][V8[450]]
                  V8[450] = -16641.6796875
                  V8[449] = V8[447](V8[450], V8[451], V8[452])
                  V8[447] = "CFrameMon"
                  b[V8[447]] = V8[449]
                  _pc = 787
                elseif _pc == 1850 then
                  B8 = "MyLevel"
                  E8 = b[B8]
                  B8 = 89
                  t8 = E8<=B8
                  D8 = t8
                  _pc = 647
                elseif _pc == 1860 then
                  V8[462] = O
                  V8[465] = "MyLevel"
                  V8[464] = b[V8[465]]
                  V8[465] = 2600
                  V8[463] = V8[464]>=V8[465]
                  V8[459] = V8[463]
                  if V8[463] then _pc = 2290 else _pc = 2510 end
                elseif _pc == 1864 then
                  O = V8[216]
                  if V8[213] then _pc = 3372 else _pc = 3298 end
                elseif _pc == 1874 then
                  V8[345] = "MyLevel"
                  V8[344] = b[V8[345]]
                  V8[345] = 2074
                  V8[343] = V8[344]<=V8[345]
                  V8[339] = V8[343]
                  _pc = 1275
                end
              end
            else
              if _pc < 1940 then
                if _pc == 1884 then
                  J = "Gorilla"
                  j = "LevelQuest"
                  N = "Mon"
                  b[N] = J
                  W = "NameQuest"
                  N = 2
                  b[j] = N
                  A = 50.354400634766
                  j = "JungleQuest"
                  S = -598.86212158203
                  b[W] = j
                  y = "CFrame"
                  d = 173.05662536621
                  g = "NameMon"
                  W = "Gorilla"
                  b[g] = W
                  G = b[y]
                  y = "new"
                  g = G[y]
                  y = -1685.2711181641
                  G = g(y, A, d)
                  g = "CFrameQuest"
                  d = 16.588897705078
                  b[g] = G
                  A = "CFrame"
                  y = b[A]
                  A = "new"
                  g = y[A]
                  A = -1270.7570800781
                  y = g(A, d, S)
                  g = "CFrameMon"
                  b[g] = y
                  _pc = 2785
                elseif _pc == 1896 then
                  O = V8[264]
                  if V8[261] then _pc = 1195 else _pc = 2020 end
                elseif _pc == 1907 then
                  V8[111] = "MyLevel"
                  V8[108] = O
                  V8[110] = b[V8[111]]
                  V8[111] = 700
                  V8[109] = V8[110]>=V8[111]
                  V8[105] = V8[109]
                  if V8[109] then _pc = 651 else _pc = 3116 end
                elseif _pc == 1908 then
                  O = V8[444]
                  if V8[441] then _pc = 1833 else _pc = 2718 end
                elseif _pc == 1930 then
                  g = "MyLevel"
                  W = b[g]
                  g = 29
                  j = W<=g
                  J = j
                  _pc = 1368
                end
              else
                if _pc == 1940 then
                  V8[171] = "MyLevel"
                  V8[170] = b[V8[171]]
                  V8[171] = 1124
                  V8[169] = V8[170]<=V8[171]
                  V8[165] = V8[169]
                  _pc = 2160
                elseif _pc == 1944 then
                  O = V8[180]
                  if V8[177] then _pc = 1698 else _pc = 1318 end
                elseif _pc == 1955 then
                  O = V8[174]
                  if V8[171] then _pc = 2619 else _pc = 1152 end
                elseif _pc == 1957 then
                  V8[133] = 0
                  V8[125] = "CFrame"
                  V8[120] = "Mon"
                  V8[121] = "LevelQuest"
                  V8[126] = 71.769989
                  V8[117] = "Swan Pirate"
                  V8[130] = .99026376
                  V8[122] = "NameQuest"
                  V8[135] = 0
                  b[V8[120]] = V8[117]
                  V8[120] = 1
                  V8[128] = .139203906
                  b[V8[121]] = V8[120]
                  V8[123] = "NameMon"
                  V8[136] = .139203906
                  V8[134] = -0.99026376
                  V8[121] = "Area2Quest"
                  b[V8[122]] = V8[121]
                  V8[122] = "Swan Pirate"
                  V8[129] = 0
                  V8[132] = 1
                  b[V8[123]] = V8[122]
                  V8[131] = 0
                  V8[127] = 918.282898
                  V8[124] = b[V8[125]]
                  V8[125] = "new"
                  V8[123] = V8[124][V8[125]]
                  V8[125] = 638.43811
                  V8[124] = V8[123](V8[125], V8[126], V8[127], V8[128], V8[129], V8[130], V8[131], V8[132], V8[133], V8[134], V8[135], V8[136])
                  V8[123] = "CFrameQuest"
                  V8[128] = 1322.1060791016
                  V8[126] = "CFrame"
                  b[V8[123]] = V8[124]
                  V8[127] = 137.61428833008
                  V8[125] = b[V8[126]]
                  V8[126] = "new"
                  V8[123] = V8[125][V8[126]]
                  V8[126] = 1068.6643066406
                  V8[125] = V8[123](V8[126], V8[127], V8[128])
                  V8[123] = "CFrameMon"
                  b[V8[123]] = V8[125]
                  _pc = 2055
                elseif _pc == 1966 then
                  V8[252] = "Mon"
                  V8[253] = "LevelQuest"
                  V8[255] = "NameMon"
                  V8[257] = "CFrame"
                  V8[249] = "Dragon Crew Warrior"
                  b[V8[252]] = V8[249]
                  V8[252] = 1
                  b[V8[253]] = V8[252]
                  V8[258] = 127.81645965576
                  V8[254] = "NameQuest"
                  V8[253] = "DragonCrewQuest"
                  b[V8[254]] = V8[253]
                  V8[254] = "Dragon Crew Warrior"
                  V8[260] = -942.50445556641
                  b[V8[255]] = V8[254]
                  V8[256] = b[V8[257]]
                  V8[259] = -713.51147460938
                  V8[257] = "new"
                  V8[255] = V8[256][V8[257]]
                  V8[257] = 6738.9614257813
                  V8[256] = V8[255](V8[257], V8[258], V8[259])
                  V8[255] = "CFrameQuest"
                  V8[258] = "CFrame"
                  b[V8[255]] = V8[256]
                  V8[259] = 56.1559715271
                  V8[257] = b[V8[258]]
                  V8[258] = "new"
                  V8[255] = V8[257][V8[258]]
                  V8[258] = 6920.7143554688
                  V8[257] = V8[255](V8[258], V8[259], V8[260])
                  V8[255] = "CFrameMon"
                  b[V8[255]] = V8[257]
                  _pc = 787
                elseif _pc == 1969 then
                  O = V8[408]
                  if V8[405] then _pc = 397 else _pc = 516 end
                end
              end
            end
          else
            if _pc < 2087 then
              if _pc < 2054 then
                if _pc == 1975 then
                  V8[408] = O
                  V8[411] = "MyLevel"
                  V8[410] = b[V8[411]]
                  V8[411] = 2350
                  V8[409] = V8[410]>=V8[411]
                  V8[405] = V8[409]
                  if V8[409] then _pc = 1496 else _pc = 1969 end
                elseif _pc == 2020 then
                  V8[270] = O
                  V8[273] = "MyLevel"
                  V8[272] = b[V8[273]]
                  V8[273] = 1650
                  V8[271] = V8[272]>=V8[273]
                  V8[267] = V8[271]
                  if V8[271] then _pc = 378 else _pc = 762 end
                elseif _pc == 2024 then
                  V8[123] = 0
                  V8[111] = "Mercenary"
                  V8[122] = -0.22495985
                  V8[114] = "Mon"
                  V8[121] = 1836.18188
                  V8[115] = "LevelQuest"
                  V8[117] = "NameMon"
                  b[V8[114]] = V8[111]
                  V8[120] = 71.7699966
                  V8[119] = "CFrame"
                  V8[114] = 2
                  V8[125] = 0
                  V8[116] = "NameQuest"
                  V8[124] = -0.974368095
                  b[V8[115]] = V8[114]
                  V8[115] = "Area1Quest"
                  b[V8[116]] = V8[115]
                  V8[116] = "Mercenary"
                  b[V8[117]] = V8[116]
                  V8[126] = 1
                  V8[118] = b[V8[119]]
                  V8[127] = 0
                  V8[129] = 0
                  V8[130] = -0.22495985
                  V8[119] = "new"
                  V8[128] = .974368095
                  V8[117] = V8[118][V8[119]]
                  V8[119] = -429.543518
                  V8[118] = V8[117](V8[119], V8[120], V8[121], V8[122], V8[123], V8[124], V8[125], V8[126], V8[127], V8[128], V8[129], V8[130])
                  V8[117] = "CFrameQuest"
                  b[V8[117]] = V8[118]
                  V8[121] = 80.158866882324
                  V8[122] = 1424.6193847656
                  V8[120] = "CFrame"
                  V8[119] = b[V8[120]]
                  V8[120] = "new"
                  V8[117] = V8[119][V8[120]]
                  V8[120] = -1004.3244018555
                  V8[119] = V8[117](V8[120], V8[121], V8[122])
                  V8[117] = "CFrameMon"
                  b[V8[117]] = V8[119]
                  _pc = 2055
                elseif _pc == 2035 then
                  O = V8[120]
                  if V8[117] then _pc = 1957 else _pc = 2928 end
                elseif _pc == 2045 then
                  O = V8[300]
                  if V8[297] then _pc = 1336 else _pc = 907 end
                end
              else
                if _pc == 2054 then
                  O = V8[456]
                  if V8[453] then _pc = 3265 else _pc = 1860 end
                elseif _pc == 2055 then
                  _pc = 1825
                elseif _pc == 2057 then
                  f = "Mon"
                  n = "NameQuest"
                  u = "LevelQuest"
                  i = "Monkey"
                  N = 50.354400634766
                  J = "NameMon"
                  b[f] = i
                  f = 1
                  z = "CFrame"
                  b[u] = f
                  u = "JungleQuest"
                  b[n] = u
                  n = "Monkey"
                  b[J] = n
                  h = b[z]
                  z = "new"
                  j = 173.05662536621
                  J = h[z]
                  z = -1685.2711181641
                  h = J(z, N, j)
                  j = 35.104610443115
                  N = "CFrame"
                  J = "CFrameQuest"
                  b[J] = h
                  z = b[N]
                  N = "new"
                  J = z[N]
                  W = 172.7253112793
                  N = -1674.5958251953
                  z = J(N, j, W)
                  J = "CFrameMon"
                  b[J] = z
                  _pc = 2785
                elseif _pc == 2075 then
                  O = c
                  if l then _pc = 2407 else _pc = 1226 end
                elseif _pc == 2078 then
                  e = 3857.6650390625
                  l = "NameMon"
                  C = "CFrame"
                  A = "Mon"
                  d = "LevelQuest"
                  g = "Pirate"
                  b[A] = g
                  A = 1
                  b[d] = A
                  d = "BuggyQuest1"
                  S = "NameQuest"
                  b[S] = d
                  S = "Pirate"
                  b[l] = S
                  M = b[C]
                  C = "new"
                  O8 = 3920.1677246094
                  c = 17.579452514648
                  l = M[C]
                  C = -1148.6114501953
                  M = l(C, c, e)
                  l = "CFrameQuest"
                  c = "CFrame"
                  b[l] = M
                  C = b[c]
                  c = "new"
                  l = C[c]
                  e = 27.579448699951
                  c = -1081.28125
                  C = l(c, e, O8)
                  l = "CFrameMon"
                  b[l] = C
                  _pc = 2785
                elseif _pc == 2083 then
                  O = V8[330]
                  if V8[327] then _pc = 991 else _pc = 1310 end
                end
              end
            else
              if _pc < 2116 then
                if _pc == 2087 then
                  V8[75] = "MyLevel"
                  V8[74] = b[V8[75]]
                  V8[75] = 474
                  V8[73] = V8[74]<=V8[75]
                  V8[69] = V8[73]
                  _pc = 2716
                elseif _pc == 2089 then
                  O = V8[438]
                  if V8[435] then _pc = 137 else _pc = 3166 end
                elseif _pc == 2091 then
                  V8[87] = "MyLevel"
                  V8[86] = b[V8[87]]
                  V8[87] = 549
                  V8[85] = V8[86]<=V8[87]
                  V8[81] = V8[85]
                  _pc = 3027
                elseif _pc == 2095 then
                  V8[345] = "NameMon"
                  V8[342] = "Mon"
                  V8[339] = "Posessed Mummy"
                  V8[353] = 0
                  V8[358] = 0
                  V8[347] = "CFrame"
                  V8[344] = "NameQuest"
                  b[V8[342]] = V8[339]
                  V8[343] = "LevelQuest"
                  V8[342] = 2
                  V8[350] = 0
                  V8[351] = 0
                  b[V8[343]] = V8[342]
                  V8[343] = "HauntedQuest2"
                  b[V8[344]] = V8[343]
                  V8[356] = 1
                  V8[344] = "Posessed Mummy"
                  b[V8[345]] = V8[344]
                  V8[346] = b[V8[347]]
                  V8[348] = 172.017181
                  V8[357] = 0
                  V8[349] = 6078.46533
                  V8[347] = "new"
                  V8[352] = -1
                  V8[345] = V8[346][V8[347]]
                  V8[354] = 1
                  V8[347] = -9516.99316
                  V8[355] = 0
                  V8[346] = V8[345](V8[347], V8[348], V8[349], V8[350], V8[351], V8[352], V8[353], V8[354], V8[355], V8[356], V8[357], V8[358])
                  V8[345] = "CFrameQuest"
                  V8[349] = 6.2515273094177
                  b[V8[345]] = V8[346]
                  V8[348] = "CFrame"
                  V8[350] = 6205.478515625
                  V8[347] = b[V8[348]]
                  V8[348] = "new"
                  V8[345] = V8[347][V8[348]]
                  V8[348] = -9582.0224609375
                  V8[347] = V8[345](V8[348], V8[349], V8[350])
                  V8[345] = "CFrameMon"
                  b[V8[345]] = V8[347]
                  _pc = 787
                elseif _pc == 2101 then
                  V8[435] = "MyLevel"
                  V8[432] = O
                  V8[434] = b[V8[435]]
                  V8[435] = 2450
                  V8[433] = V8[434]>=V8[435]
                  V8[429] = V8[433]
                  if V8[433] then _pc = 988 else _pc = 1197 end
                elseif _pc == 2111 then
                  O = H8
                  if B8 then _pc = 114 else _pc = 2865 end
                end
              else
                if _pc == 2116 then
                  V8[309] = "Jungle Pirate"
                  V8[322] = .996196866
                  V8[320] = -0.0871315002
                  V8[326] = -0.996196866
                  V8[313] = "LevelQuest"
                  V8[328] = -0.0871315002
                  V8[321] = 0
                  V8[319] = -9902.01953
                  V8[325] = 0
                  V8[315] = "NameMon"
                  V8[327] = 0
                  V8[312] = "Mon"
                  V8[314] = "NameQuest"
                  b[V8[312]] = V8[309]
                  V8[312] = 1
                  b[V8[313]] = V8[312]
                  V8[313] = "DeepForestIsland2"
                  b[V8[314]] = V8[313]
                  V8[314] = "Jungle Pirate"
                  V8[324] = 1
                  b[V8[315]] = V8[314]
                  V8[323] = 0
                  V8[317] = "CFrame"
                  V8[316] = b[V8[317]]
                  V8[318] = 389.971039
                  V8[317] = "new"
                  V8[315] = V8[316][V8[317]]
                  V8[317] = -12680.3818
                  V8[316] = V8[315](V8[317], V8[318], V8[319], V8[320], V8[321], V8[322], V8[323], V8[324], V8[325], V8[326], V8[327], V8[328])
                  V8[318] = "CFrame"
                  V8[315] = "CFrameQuest"
                  b[V8[315]] = V8[316]
                  V8[317] = b[V8[318]]
                  V8[318] = "new"
                  V8[315] = V8[317][V8[318]]
                  V8[320] = -10485.836914063
                  V8[318] = -12256.16015625
                  V8[319] = 331.73828125
                  V8[317] = V8[315](V8[318], V8[319], V8[320])
                  V8[315] = "CFrameMon"
                  b[V8[315]] = V8[317]
                  _pc = 787
                elseif _pc == 2132 then
                  V8[474] = "Mon"
                  V8[479] = "CFrame"
                  V8[475] = "LevelQuest"
                  V8[471] = "Sea Chanter"
                  b[V8[474]] = V8[471]
                  V8[477] = "NameMon"
                  V8[476] = "NameQuest"
                  V8[474] = 1
                  V8[480] = -2086.1970214844
                  b[V8[475]] = V8[474]
                  V8[475] = "SubmergedQuest2"
                  V8[481] = 10032.196289063
                  b[V8[476]] = V8[475]
                  V8[482] = 10079.962890625
                  V8[476] = "Sea Chanter"
                  b[V8[477]] = V8[476]
                  V8[478] = b[V8[479]]
                  V8[479] = "new"
                  V8[477] = V8[478][V8[479]]
                  V8[479] = 10883.587890625
                  V8[478] = V8[477](V8[479], V8[480], V8[481])
                  V8[477] = "CFrameQuest"
                  V8[480] = "CFrame"
                  b[V8[477]] = V8[478]
                  V8[479] = b[V8[480]]
                  V8[480] = "new"
                  V8[477] = V8[479][V8[480]]
                  V8[480] = 10647.606445313
                  V8[481] = -2077.6257324219
                  V8[479] = V8[477](V8[480], V8[481], V8[482])
                  V8[477] = "CFrameMon"
                  b[V8[477]] = V8[479]
                  _pc = 787
                elseif _pc == 2135 then
                  V8[31] = "LevelQuest"
                  V8[36] = 19.836185455322
                  V8[30] = "Mon"
                  V8[27] = "Dangerous Prisoner"
                  V8[37] = 735.63702392578
                  b[V8[30]] = V8[27]
                  V8[35] = "CFrame"
                  V8[33] = "NameMon"
                  V8[30] = 2
                  b[V8[31]] = V8[30]
                  V8[31] = "PrisonerQuest"
                  V8[32] = "NameQuest"
                  V8[38] = 846.20446777344
                  b[V8[32]] = V8[31]
                  V8[32] = "Dangerous Prisoner"
                  b[V8[33]] = V8[32]
                  V8[34] = b[V8[35]]
                  V8[35] = "new"
                  V8[33] = V8[34][V8[35]]
                  V8[35] = 5202.3120117188
                  V8[34] = V8[33](V8[35], V8[36], V8[37])
                  V8[33] = "CFrameQuest"
                  b[V8[33]] = V8[34]
                  V8[36] = "CFrame"
                  V8[35] = b[V8[36]]
                  V8[36] = "new"
                  V8[33] = V8[35][V8[36]]
                  V8[36] = 5329.2456054688
                  V8[37] = 92.070159912109
                  V8[35] = V8[33](V8[36], V8[37], V8[38])
                  V8[33] = "CFrameMon"
                  b[V8[33]] = V8[35]
                  _pc = 2785
                elseif _pc == 2146 then
                  O = V8[252]
                  if V8[249] then _pc = 1966 else _pc = 734 end
                elseif _pc == 2160 then
                  O = V8[168]
                  if V8[165] then _pc = 1072 else _pc = 1766 end
                elseif _pc == 2198 then
                  V8[375] = "MyLevel"
                  V8[372] = O
                  V8[374] = b[V8[375]]
                  V8[375] = 2200
                  V8[373] = V8[374]>=V8[375]
                  V8[369] = V8[373]
                  if V8[373] then _pc = 2742 else _pc = 552 end
                end
              end
            end
          end
        else
          if _pc < 2390 then
            if _pc < 2335 then
              if _pc < 2289 then
                if _pc == 2237 then
                  V8[255] = "MyLevel"
                  V8[252] = O
                  V8[254] = b[V8[255]]
                  V8[255] = 1575
                  V8[253] = V8[254]>=V8[255]
                  V8[249] = V8[253]
                  if V8[253] then _pc = 1662 else _pc = 2146 end
                elseif _pc == 2244 then
                  V8[348] = O
                  V8[351] = "MyLevel"
                  V8[350] = b[V8[351]]
                  V8[351] = 2075
                  V8[349] = V8[350]>=V8[351]
                  V8[345] = V8[349]
                  if V8[349] then _pc = 1687 else _pc = 2581 end
                elseif _pc == 2262 then
                  V8[54] = O
                  V8[57] = "MyLevel"
                  V8[56] = b[V8[57]]
                  V8[57] = 325
                  V8[55] = V8[56]>=V8[57]
                  V8[51] = V8[55]
                  if V8[55] then _pc = 749 else _pc = 2555 end
                elseif _pc == 2278 then
                  O = V8[48]
                  if V8[45] then _pc = 1011 else _pc = 2262 end
                elseif _pc == 2280 then
                  V8[9] = "MyLevel"
                  V8[8] = b[V8[9]]
                  V8[9] = 120
                  V8[6] = O
                  V8[7] = V8[8]>=V8[9]
                  V8[3] = V8[7]
                  if V8[7] then _pc = 1006 else _pc = 1431 end
                end
              else
                if _pc == 2289 then
                  O = V8[318]
                  if V8[315] then _pc = 1115 else _pc = 180 end
                elseif _pc == 2290 then
                  V8[465] = "MyLevel"
                  V8[464] = b[V8[465]]
                  V8[465] = 2624
                  V8[463] = V8[464]<=V8[465]
                  V8[459] = V8[463]
                  _pc = 2510
                elseif _pc == 2292 then
                  V8[249] = "MyLevel"
                  V8[248] = b[V8[249]]
                  V8[249] = 1574
                  V8[247] = V8[248]<=V8[249]
                  V8[243] = V8[247]
                  _pc = 1498
                elseif _pc == 2296 then
                  O = V8[96]
                  if V8[93] then _pc = 721 else _pc = 2650 end
                elseif _pc == 2318 then
                  V8[168] = O
                  V8[171] = "MyLevel"
                  V8[170] = b[V8[171]]
                  V8[171] = 1100
                  V8[169] = V8[170]>=V8[171]
                  V8[165] = V8[169]
                  if V8[169] then _pc = 1940 else _pc = 2160 end
                elseif _pc == 2320 then
                  V8[381] = "MyLevel"
                  V8[380] = b[V8[381]]
                  V8[381] = 2249
                  V8[379] = V8[380]<=V8[381]
                  V8[375] = V8[379]
                  _pc = 605
                end
              end
            else
              if _pc < 2371 then
                if _pc == 2335 then
                  O = V8[24]
                  if V8[21] then _pc = 3457 else _pc = 2443 end
                elseif _pc == 2345 then
                  V8[51] = "MyLevel"
                  V8[48] = O
                  V8[50] = b[V8[51]]
                  V8[51] = 300
                  V8[49] = V8[50]>=V8[51]
                  V8[45] = V8[49]
                  if V8[49] then _pc = 1286 else _pc = 2278 end
                elseif _pc == 2350 then
                  V8[167] = 0
                  V8[170] = -0.92718488
                  V8[163] = -5372.25928
                  V8[158] = "NameQuest"
                  V8[171] = 0
                  V8[156] = "Mon"
                  V8[162] = 400.119904
                  V8[157] = "LevelQuest"
                  V8[172] = -0.374604106
                  V8[161] = "CFrame"
                  V8[169] = 0
                  V8[153] = "Snow Trooper"
                  V8[159] = "NameMon"
                  b[V8[156]] = V8[153]
                  V8[156] = 1
                  b[V8[157]] = V8[156]
                  V8[157] = "SnowMountainQuest"
                  V8[164] = -0.374604106
                  b[V8[158]] = V8[157]
                  V8[158] = "Snow Trooper"
                  V8[168] = 1
                  V8[165] = 0
                  b[V8[159]] = V8[158]
                  V8[160] = b[V8[161]]
                  V8[166] = .92718488
                  V8[161] = "new"
                  V8[159] = V8[160][V8[161]]
                  V8[161] = 609.858826
                  V8[160] = V8[159](V8[161], V8[162], V8[163], V8[164], V8[165], V8[166], V8[167], V8[168], V8[169], V8[170], V8[171], V8[172])
                  V8[159] = "CFrameQuest"
                  V8[162] = "CFrame"
                  b[V8[159]] = V8[160]
                  V8[161] = b[V8[162]]
                  V8[162] = "new"
                  V8[159] = V8[161][V8[162]]
                  V8[162] = 549.14733886719
                  V8[164] = -5563.6987304688
                  V8[163] = 427.38705444336
                  V8[161] = V8[159](V8[162], V8[163], V8[164])
                  V8[159] = "CFrameMon"
                  b[V8[159]] = V8[161]
                  _pc = 2055
                elseif _pc == 2356 then
                  O = V8[222]
                  if V8[219] then _pc = 2379 else _pc = 1554 end
                elseif _pc == 2364 then
                  O = V8[228]
                  if V8[225] then _pc = 3023 else _pc = 1641 end
                end
              else
                if _pc == 2371 then
                  V8[57] = "Fishman Warrior"
                  V8[68] = 1493.3590087891
                  V8[60] = "Mon"
                  b[V8[60]] = V8[57]
                  V8[67] = 1631.5725097656
                  V8[63] = "NameMon"
                  V8[61] = "LevelQuest"
                  V8[62] = "NameQuest"
                  V8[65] = "CFrame"
                  V8[60] = 1
                  b[V8[61]] = V8[60]
                  V8[61] = "FishmanQuest"
                  b[V8[62]] = V8[61]
                  V8[66] = 25.217861175537
                  V8[62] = "Fishman Warrior"
                  b[V8[63]] = V8[62]
                  V8[64] = b[V8[65]]
                  V8[65] = "new"
                  V8[63] = V8[64][V8[65]]
                  V8[65] = 61402.93359375
                  V8[64] = V8[63](V8[65], V8[66], V8[67])
                  V8[66] = "CFrame"
                  V8[67] = 96.343109130859
                  V8[63] = "CFrameQuest"
                  b[V8[63]] = V8[64]
                  V8[65] = b[V8[66]]
                  V8[66] = "new"
                  V8[63] = V8[65][V8[66]]
                  V8[66] = 60773.9296875
                  V8[65] = V8[63](V8[66], V8[67], V8[68])
                  V8[63] = "CFrameMon"
                  b[V8[63]] = V8[65]
                  _pc = 2785
                elseif _pc == 2374 then
                  V8[1] = "LevelQuest"
                  V8[2] = "NameQuest"
                  i8 = "Snowman"
                  T8 = "Mon"
                  V8[6] = 78.314002990723
                  V8[5] = "CFrame"
                  b[T8] = i8
                  T8 = 2
                  V8[8] = -1647.4649658203
                  b[V8[1]] = T8
                  V8[1] = "SnowQuest"
                  b[V8[2]] = V8[1]
                  V8[7] = -1307.2435302734
                  V8[3] = "NameMon"
                  V8[2] = "Snowman"
                  b[V8[3]] = V8[2]
                  V8[4] = b[V8[5]]
                  V8[5] = "new"
                  V8[3] = V8[4][V8[5]]
                  V8[5] = 1396.1287841797
                  V8[4] = V8[3](V8[5], V8[6], V8[7])
                  V8[3] = "CFrameQuest"
                  b[V8[3]] = V8[4]
                  V8[6] = "CFrame"
                  V8[7] = 113.75559234619
                  V8[5] = b[V8[6]]
                  V8[6] = "new"
                  V8[3] = V8[5][V8[6]]
                  V8[6] = 1149.2111816406
                  V8[5] = V8[3](V8[6], V8[7], V8[8])
                  V8[3] = "CFrameMon"
                  b[V8[3]] = V8[5]
                  _pc = 2785
                elseif _pc == 2379 then
                  V8[231] = 0
                  V8[222] = "Mon"
                  V8[225] = "NameMon"
                  V8[219] = "Snow Lurker"
                  V8[224] = "NameQuest"
                  V8[238] = -0.933587909
                  V8[223] = "LevelQuest"
                  V8[232] = -0.358349502
                  b[V8[222]] = V8[219]
                  V8[222] = 2
                  b[V8[223]] = V8[222]
                  V8[223] = "FrostQuest"
                  b[V8[224]] = V8[223]
                  V8[235] = 0
                  V8[224] = "Snow Lurker"
                  V8[229] = -6486.08984
                  V8[227] = "CFrame"
                  b[V8[225]] = V8[224]
                  V8[226] = b[V8[227]]
                  V8[228] = 26.7997818
                  V8[227] = "new"
                  V8[237] = 0
                  V8[230] = -0.933587909
                  V8[225] = V8[226][V8[227]]
                  V8[236] = .358349502
                  V8[227] = 5667.6582
                  V8[234] = 1
                  V8[233] = 0
                  V8[226] = V8[225](V8[227], V8[228], V8[229], V8[230], V8[231], V8[232], V8[233], V8[234], V8[235], V8[236], V8[237], V8[238])
                  V8[228] = "CFrame"
                  V8[230] = -6880.8803710938
                  V8[225] = "CFrameQuest"
                  b[V8[225]] = V8[226]
                  V8[229] = 69.194374084473
                  V8[227] = b[V8[228]]
                  V8[228] = "new"
                  V8[225] = V8[227][V8[228]]
                  V8[228] = 5407.0737304688
                  V8[227] = V8[225](V8[228], V8[229], V8[230])
                  V8[225] = "CFrameMon"
                  b[V8[225]] = V8[227]
                  _pc = 2055
                elseif _pc == 2384 then
                  I = "LevelQuest"
                  b8 = "NameQuest"
                  s8 = 9.4238529205322
                  t8 = 4198.7846679688
                  L = "Desert Bandit"
                  r8 = "Mon"
                  b[r8] = L
                  r8 = 1
                  D8 = "NameMon"
                  b[I] = r8
                  I = "DesertQuest"
                  K8 = "CFrame"
                  b[b8] = I
                  b8 = "Desert Bandit"
                  b[D8] = b8
                  w8 = b[K8]
                  K8 = "new"
                  D8 = w8[K8]
                  K8 = 928.87567138672
                  w8 = D8(K8, s8, t8)
                  t8 = 6.1831398010254
                  D8 = "CFrameQuest"
                  b[D8] = w8
                  s8 = "CFrame"
                  K8 = b[s8]
                  E8 = 4474.7563476563
                  s8 = "new"
                  D8 = K8[s8]
                  s8 = 831.09893798828
                  K8 = D8(s8, t8, E8)
                  D8 = "CFrameMon"
                  b[D8] = K8
                  _pc = 2785
                elseif _pc == 2385 then
                  V8[39] = "MyLevel"
                  V8[38] = b[V8[39]]
                  V8[39] = 274
                  V8[37] = V8[38]<=V8[39]
                  V8[33] = V8[37]
                  _pc = 1186
                elseif _pc == 2386 then
                  V8[441] = "MyLevel"
                  V8[440] = b[V8[441]]
                  V8[441] = 2524
                  V8[439] = V8[440]<=V8[441]
                  V8[435] = V8[439]
                  _pc = 2089
                end
              end
            end
          else
            if _pc < 2467 then
              if _pc < 2443 then
                if _pc == 2390 then
                  V8[166] = -0.29242146
                  V8[147] = "Vampire"
                  V8[152] = "NameQuest"
                  V8[163] = 0
                  V8[150] = "Mon"
                  V8[160] = -0.95628953
                  V8[157] = -795.237061
                  b[V8[150]] = V8[147]
                  V8[164] = .95628953
                  V8[150] = 2
                  V8[155] = "CFrame"
                  V8[151] = "LevelQuest"
                  b[V8[151]] = V8[150]
                  V8[153] = "NameMon"
                  V8[151] = "ZombieQuest"
                  b[V8[152]] = V8[151]
                  V8[152] = "Vampire"
                  b[V8[153]] = V8[152]
                  V8[154] = b[V8[155]]
                  V8[155] = "new"
                  V8[162] = 1
                  V8[156] = 47.5923004
                  V8[165] = 0
                  V8[153] = V8[154][V8[155]]
                  V8[159] = 0
                  V8[158] = -0.29242146
                  V8[161] = 0
                  V8[155] = -5497.06152
                  V8[154] = V8[153](V8[155], V8[156], V8[157], V8[158], V8[159], V8[160], V8[161], V8[162], V8[163], V8[164], V8[165], V8[166])
                  V8[156] = "CFrame"
                  V8[158] = -1340.6597900391
                  V8[153] = "CFrameQuest"
                  b[V8[153]] = V8[154]
                  V8[155] = b[V8[156]]
                  V8[156] = "new"
                  V8[157] = 32.184638977051
                  V8[153] = V8[155][V8[156]]
                  V8[156] = -6037.66796875
                  V8[155] = V8[153](V8[156], V8[157], V8[158])
                  V8[153] = "CFrameMon"
                  b[V8[153]] = V8[155]
                  _pc = 2055
                elseif _pc == 2407 then
                  l = "Brute"
                  e = "LevelQuest"
                  c = "Mon"
                  L = "NameMon"
                  b[c] = l
                  c = 2
                  O8 = "NameQuest"
                  b[e] = c
                  e = "BuggyQuest1"
                  b[O8] = e
                  I = 3857.6650390625
                  R = "CFrame"
                  r8 = 17.579452514648
                  O8 = "Brute"
                  b[L] = O8
                  X = b[R]
                  R = "new"
                  L = X[R]
                  R = -1148.6114501953
                  X = L(R, r8, I)
                  L = "CFrameQuest"
                  r8 = "CFrame"
                  b[L] = X
                  R = b[r8]
                  r8 = "new"
                  L = R[r8]
                  I = 34.388469696045
                  b8 = 4314.8779296875
                  r8 = -1439.1307373047
                  R = L(r8, I, b8)
                  L = "CFrameMon"
                  b[L] = R
                  _pc = 2785
                elseif _pc == 2421 then
                  V8[18] = O
                  V8[21] = "MyLevel"
                  V8[20] = b[V8[21]]
                  V8[21] = 175
                  V8[19] = V8[20]>=V8[21]
                  V8[15] = V8[19]
                  if V8[19] then _pc = 1353 else _pc = 454 end
                elseif _pc == 2437 then
                  O = V8[324]
                  if V8[321] then _pc = 2539 else _pc = 3455 end
                elseif _pc == 2440 then
                  O = V8[420]
                  if V8[417] then _pc = 1449 else _pc = 1014 end
                end
              else
                if _pc == 2443 then
                  V8[30] = O
                  V8[33] = "MyLevel"
                  V8[32] = b[V8[33]]
                  V8[33] = 210
                  V8[31] = V8[32]>=V8[33]
                  V8[27] = V8[31]
                  if V8[31] then _pc = 2915 else _pc = 3067 end
                elseif _pc == 2446 then
                  O = V8[42]
                  if V8[39] then _pc = 2657 else _pc = 2345 end
                elseif _pc == 2447 then
                  V8[354] = "Mon"
                  V8[359] = "CFrame"
                  V8[351] = "Peanut President"
                  V8[362] = 0
                  b[V8[354]] = V8[351]
                  V8[370] = 0
                  V8[367] = 0
                  V8[355] = "LevelQuest"
                  V8[354] = 2
                  b[V8[355]] = V8[354]
                  V8[357] = "NameMon"
                  V8[355] = "NutsIslandQuest"
                  V8[361] = -10194.21875
                  V8[356] = "NameQuest"
                  b[V8[356]] = V8[355]
                  V8[366] = 1
                  V8[356] = "Peanut President"
                  V8[368] = 1
                  b[V8[357]] = V8[356]
                  V8[358] = b[V8[359]]
                  V8[359] = "new"
                  V8[363] = 0
                  V8[364] = -1
                  V8[369] = 0
                  V8[357] = V8[358][V8[359]]
                  V8[365] = 0
                  V8[359] = -2104.3908691406
                  V8[360] = 38.104167938232
                  V8[358] = V8[357](V8[359], V8[360], V8[361], V8[362], V8[363], V8[364], V8[365], V8[366], V8[367], V8[368], V8[369], V8[370])
                  V8[357] = "CFrameQuest"
                  V8[361] = 38.103168487549
                  b[V8[357]] = V8[358]
                  V8[360] = "CFrame"
                  V8[359] = b[V8[360]]
                  V8[360] = "new"
                  V8[357] = V8[359][V8[360]]
                  V8[362] = -10422.4296875
                  V8[360] = -1859.3540039063
                  V8[359] = V8[357](V8[360], V8[361], V8[362])
                  V8[357] = "CFrameMon"
                  b[V8[357]] = V8[359]
                  _pc = 787
                elseif _pc == 2453 then
                  V8[453] = "MyLevel"
                  V8[452] = b[V8[453]]
                  V8[453] = 2574
                  V8[451] = V8[452]<=V8[453]
                  V8[447] = V8[451]
                  _pc = 3043
                elseif _pc == 2455 then
                  O = V8[12]
                  if V8[9] then _pc = 3085 else _pc = 2421 end
                elseif _pc == 2458 then
                  V8[93] = "MyLevel"
                  V8[92] = b[V8[93]]
                  V8[93] = 624
                  V8[91] = V8[92]<=V8[93]
                  V8[87] = V8[91]
                  _pc = 1377
                end
              end
            else
              if _pc < 2528 then
                if _pc == 2467 then
                  O = r8
                  if L then _pc = 2384 else _pc = 2528 end
                elseif _pc == 2480 then
                  V8[483] = "MyLevel"
                  V8[482] = b[V8[483]]
                  V8[483] = 2675
                  V8[481] = V8[482]>=V8[483]
                  V8[477] = V8[481]
                  V8[480] = O
                  if V8[481] then _pc = 32 else _pc = 1537 end
                elseif _pc == 2489 then
                  V8[141] = "MyLevel"
                  V8[140] = b[V8[141]]
                  V8[141] = 949
                  V8[139] = V8[140]<=V8[141]
                  V8[135] = V8[139]
                  _pc = 1147
                elseif _pc == 2509 then
                  O = T8
                  if i8 then _pc = 2374 else _pc = 2280 end
                elseif _pc == 2510 then
                  O = V8[462]
                  if V8[459] then _pc = 131 else _pc = 3126 end
                elseif _pc == 2516 then
                  V8[213] = "MyLevel"
                  V8[212] = b[V8[213]]
                  V8[213] = 1325
                  V8[211] = V8[212]>=V8[213]
                  V8[207] = V8[211]
                  V8[210] = O
                  if V8[211] then _pc = 309 else _pc = 1475 end
                end
              else
                if _pc == 2528 then
                  s8 = O
                  B8 = "MyLevel"
                  E8 = b[B8]
                  B8 = 75
                  t8 = E8>=B8
                  D8 = t8
                  if t8 then _pc = 1850 else _pc = 647 end
                elseif _pc == 2531 then
                  V8[327] = "MyLevel"
                  V8[326] = b[V8[327]]
                  V8[327] = 1999
                  V8[325] = V8[326]<=V8[327]
                  V8[321] = V8[325]
                  _pc = 2437
                elseif _pc == 2539 then
                  V8[324] = "Mon"
                  V8[326] = "NameQuest"
                  V8[321] = "Reborn Skeleton"
                  V8[329] = "CFrame"
                  V8[332] = 0
                  V8[327] = "NameMon"
                  b[V8[324]] = V8[321]
                  V8[325] = "LevelQuest"
                  V8[338] = -1
                  V8[330] = 141.215088
                  V8[324] = 1
                  b[V8[325]] = V8[324]
                  V8[335] = 0
                  V8[340] = 0
                  V8[339] = 0
                  V8[325] = "HauntedQuest1"
                  b[V8[326]] = V8[325]
                  V8[331] = 5566.09277
                  V8[326] = "Reborn Skeleton"
                  V8[337] = -0
                  V8[334] = 1
                  b[V8[327]] = V8[326]
                  V8[328] = b[V8[329]]
                  V8[336] = 1
                  V8[329] = "new"
                  V8[333] = 0
                  V8[327] = V8[328][V8[329]]
                  V8[329] = -9479.2168
                  V8[328] = V8[327](V8[329], V8[330], V8[331], V8[332], V8[333], V8[334], V8[335], V8[336], V8[337], V8[338], V8[339], V8[340])
                  V8[331] = 165.72299194336
                  V8[327] = "CFrameQuest"
                  V8[330] = "CFrame"
                  V8[332] = 6159.8618164063
                  b[V8[327]] = V8[328]
                  V8[329] = b[V8[330]]
                  V8[330] = "new"
                  V8[327] = V8[329][V8[330]]
                  V8[330] = -8763.7236328125
                  V8[329] = V8[327](V8[330], V8[331], V8[332])
                  V8[327] = "CFrameMon"
                  b[V8[327]] = V8[329]
                  _pc = 787
                elseif _pc == 2542 then
                  V8[459] = "MyLevel"
                  V8[458] = b[V8[459]]
                  V8[459] = 2599
                  V8[457] = V8[458]<=V8[459]
                  V8[453] = V8[457]
                  _pc = 2054
                elseif _pc == 2555 then
                  O = V8[54]
                  if V8[51] then _pc = 3218 else _pc = 164 end
                elseif _pc == 2561 then
                  V8[246] = "Mon"
                  V8[247] = "LevelQuest"
                  V8[243] = "Pistol Billionaire"
                  b[V8[246]] = V8[243]
                  V8[246] = 2
                  V8[248] = "NameQuest"
                  b[V8[247]] = V8[246]
                  V8[253] = 5948.7900390625
                  V8[249] = "NameMon"
                  V8[251] = "CFrame"
                  V8[247] = "PiratePortQuest"
                  b[V8[248]] = V8[247]
                  V8[248] = "Pistol Billionaire"
                  V8[252] = 108.63761138916
                  b[V8[249]] = V8[248]
                  V8[250] = b[V8[251]]
                  V8[251] = "new"
                  V8[249] = V8[250][V8[251]]
                  V8[254] = 6013.513671875
                  V8[251] = -449.86624145508
                  V8[250] = V8[249](V8[251], V8[252], V8[253])
                  V8[252] = "CFrame"
                  V8[249] = "CFrameQuest"
                  b[V8[249]] = V8[250]
                  V8[251] = b[V8[252]]
                  V8[253] = 86.239875793457
                  V8[252] = "new"
                  V8[249] = V8[251][V8[252]]
                  V8[252] = -187.33015441895
                  V8[251] = V8[249](V8[252], V8[253], V8[254])
                  V8[249] = "CFrameMon"
                  b[V8[249]] = V8[251]
                  _pc = 787
                end
              end
            end
          end
        end
      else
        if _pc < 3006 then
          if _pc < 2772 then
            if _pc < 2704 then
              if _pc < 2650 then
                if _pc == 2574 then
                  O = V8[162]
                  if V8[159] then _pc = 1086 else _pc = 2318 end
                elseif _pc == 2581 then
                  O = V8[348]
                  if V8[345] then _pc = 504 else _pc = 2679 end
                elseif _pc == 2600 then
                  V8[264] = O
                  V8[267] = "MyLevel"
                  V8[266] = b[V8[267]]
                  V8[267] = 1625
                  V8[265] = V8[266]>=V8[267]
                  V8[261] = V8[265]
                  if V8[265] then _pc = 340 else _pc = 1896 end
                elseif _pc == 2619 then
                  V8[174] = "Mon"
                  V8[176] = "NameQuest"
                  V8[175] = "LevelQuest"
                  V8[171] = "Horned Warrior"
                  b[V8[174]] = V8[171]
                  V8[174] = 2
                  b[V8[175]] = V8[174]
                  V8[180] = 82.128692626953
                  V8[175] = "IceSideQuest"
                  b[V8[176]] = V8[175]
                  V8[177] = "NameMon"
                  V8[176] = "Horned Warrior"
                  V8[179] = "CFrame"
                  b[V8[177]] = V8[176]
                  V8[178] = b[V8[179]]
                  V8[181] = -4851.8383789063
                  V8[179] = "new"
                  V8[177] = V8[178][V8[179]]
                  V8[179] = -6229.7006835938
                  V8[178] = V8[177](V8[179], V8[180], V8[181])
                  V8[181] = 29.495052337646
                  V8[182] = -5750.7221679688
                  V8[177] = "CFrameQuest"
                  b[V8[177]] = V8[178]
                  V8[180] = "CFrame"
                  V8[179] = b[V8[180]]
                  V8[180] = "new"
                  V8[177] = V8[179][V8[180]]
                  V8[180] = -6401.6787109375
                  V8[179] = V8[177](V8[180], V8[181], V8[182])
                  V8[177] = "CFrameMon"
                  b[V8[177]] = V8[179]
                  _pc = 2055
                elseif _pc == 2631 then
                  O = Z
                  if E then _pc = 366 else _pc = 676 end
                end
              else
                if _pc == 2650 then
                  V8[103] = "MyLevel"
                  V8[102] = b[V8[103]]
                  V8[103] = 650
                  V8[99] = V8[102]>=V8[103]
                  if V8[99] then _pc = 1321 else _pc = 2785 end
                elseif _pc == 2657 then
                  V8[39] = "Gladiator"
                  V8[50] = -3173.9035644531
                  V8[42] = "Mon"
                  V8[49] = -2925.8400878906
                  V8[43] = "LevelQuest"
                  V8[47] = "CFrame"
                  b[V8[42]] = V8[39]
                  V8[42] = 2
                  V8[45] = "NameMon"
                  b[V8[43]] = V8[42]
                  V8[43] = "ColosseumQuest"
                  V8[44] = "NameQuest"
                  b[V8[44]] = V8[43]
                  V8[44] = "Gladiator"
                  b[V8[45]] = V8[44]
                  V8[46] = b[V8[47]]
                  V8[47] = "new"
                  V8[45] = V8[46][V8[47]]
                  V8[47] = -1347.8530273438
                  V8[48] = 12.765586853027
                  V8[46] = V8[45](V8[47], V8[48], V8[49])
                  V8[45] = "CFrameQuest"
                  b[V8[45]] = V8[46]
                  V8[48] = "CFrame"
                  V8[49] = 12.493511199951
                  V8[47] = b[V8[48]]
                  V8[48] = "new"
                  V8[45] = V8[47][V8[48]]
                  V8[48] = -1152.7325439453
                  V8[47] = V8[45](V8[48], V8[49], V8[50])
                  V8[45] = "CFrameMon"
                  b[V8[45]] = V8[47]
                  _pc = 2785
                elseif _pc == 2675 then
                  O = V8[474]
                  if V8[471] then _pc = 2132 else _pc = 2480 end
                elseif _pc == 2679 then
                  V8[354] = O
                  V8[357] = "MyLevel"
                  V8[356] = b[V8[357]]
                  V8[357] = 2100
                  V8[355] = V8[356]>=V8[357]
                  V8[351] = V8[355]
                  if V8[355] then _pc = 987 else _pc = 3128 end
                elseif _pc == 2682 then
                  V8[369] = "MyLevel"
                  V8[368] = b[V8[369]]
                  V8[366] = O
                  V8[369] = 2150
                  V8[367] = V8[368]>=V8[369]
                  V8[363] = V8[367]
                  if V8[367] then _pc = 638 else _pc = 3074 end
                elseif _pc == 2695 then
                  V8[138] = O
                  V8[141] = "MyLevel"
                  V8[140] = b[V8[141]]
                  V8[141] = 900
                  V8[139] = V8[140]>=V8[141]
                  V8[135] = V8[139]
                  if V8[139] then _pc = 2489 else _pc = 1147 end
                end
              end
            else
              if _pc < 2735 then
                if _pc == 2704 then
                  V8[321] = "MyLevel"
                  V8[320] = b[V8[321]]
                  V8[321] = 1974
                  V8[319] = V8[320]<=V8[321]
                  V8[315] = V8[319]
                  _pc = 2289
                elseif _pc == 2716 then
                  O = V8[72]
                  if V8[69] then _pc = 219 else _pc = 835 end
                elseif _pc == 2718 then
                  V8[453] = "MyLevel"
                  V8[450] = O
                  V8[452] = b[V8[453]]
                  V8[453] = 2550
                  V8[451] = V8[452]>=V8[453]
                  V8[447] = V8[451]
                  if V8[451] then _pc = 2453 else _pc = 3043 end
                elseif _pc == 2729 then
                  V8[117] = "MyLevel"
                  V8[116] = b[V8[117]]
                  V8[117] = 774
                  V8[115] = V8[116]<=V8[117]
                  V8[111] = V8[115]
                  _pc = 2759
                elseif _pc == 2730 then
                  O = V8[192]
                  if V8[189] then _pc = 1189 else _pc = 879 end
                end
              else
                if _pc == 2735 then
                  V8[420] = O
                  V8[423] = "MyLevel"
                  V8[422] = b[V8[423]]
                  V8[423] = 2400
                  V8[421] = V8[422]>=V8[423]
                  V8[417] = V8[421]
                  if V8[421] then _pc = 649 else _pc = 2440 end
                elseif _pc == 2742 then
                  V8[375] = "MyLevel"
                  V8[374] = b[V8[375]]
                  V8[375] = 2224
                  V8[373] = V8[374]<=V8[375]
                  V8[369] = V8[373]
                  _pc = 552
                elseif _pc == 2751 then
                  V8[165] = "MyLevel"
                  V8[164] = b[V8[165]]
                  V8[165] = 1050
                  V8[163] = V8[164]>=V8[165]
                  V8[159] = V8[163]
                  V8[162] = O
                  if V8[163] then _pc = 2923 else _pc = 2574 end
                elseif _pc == 2754 then
                  V8[342] = O
                  V8[345] = "MyLevel"
                  V8[344] = b[V8[345]]
                  V8[345] = 2050
                  V8[343] = V8[344]>=V8[345]
                  V8[339] = V8[343]
                  if V8[343] then _pc = 1874 else _pc = 1275 end
                elseif _pc == 2759 then
                  O = V8[114]
                  if V8[111] then _pc = 2024 else _pc = 3213 end
                elseif _pc == 2764 then
                  V8[80] = "NameQuest"
                  V8[79] = "LevelQuest"
                  V8[75] = "Shanda"
                  V8[85] = 2091.9829101563
                  V8[78] = "Mon"
                  V8[83] = "CFrame"
                  b[V8[78]] = V8[75]
                  V8[78] = 2
                  b[V8[79]] = V8[78]
                  V8[79] = "SkyExp1Quest"
                  V8[81] = "NameMon"
                  b[V8[80]] = V8[79]
                  V8[80] = "Shanda"
                  b[V8[81]] = V8[80]
                  V8[82] = b[V8[83]]
                  V8[84] = 5469.4384765625
                  V8[83] = "new"
                  V8[81] = V8[82][V8[83]]
                  V8[83] = -5951.7973632813
                  V8[82] = V8[81](V8[83], V8[84], V8[85])
                  V8[81] = "CFrameQuest"
                  V8[84] = "CFrame"
                  V8[86] = 1825.6931152344
                  b[V8[81]] = V8[82]
                  V8[83] = b[V8[84]]
                  V8[84] = "new"
                  V8[81] = V8[83][V8[84]]
                  V8[85] = 5516.8115234375
                  V8[84] = -6037.6328125
                  V8[83] = V8[81](V8[84], V8[85], V8[86])
                  V8[81] = "CFrameMon"
                  b[V8[81]] = V8[83]
                  _pc = 2785
                end
              end
            end
          else
            if _pc < 2915 then
              if _pc < 2848 then
                if _pc == 2772 then
                  V8[207] = "MyLevel"
                  V8[204] = O
                  V8[206] = b[V8[207]]
                  V8[207] = 1300
                  V8[205] = V8[206]>=V8[207]
                  V8[201] = V8[205]
                  if V8[205] then _pc = 709 else _pc = 150 end
                elseif _pc == 2775 then
                  V8[215] = "CFrame"
                  V8[210] = "Mon"
                  V8[213] = "NameMon"
                  V8[212] = "NameQuest"
                  V8[207] = "Ship Officer"
                  b[V8[210]] = V8[207]
                  V8[210] = 2
                  V8[211] = "LevelQuest"
                  V8[217] = 33244.125
                  b[V8[211]] = V8[210]
                  V8[211] = "ShipQuest2"
                  b[V8[212]] = V8[211]
                  V8[212] = "Ship Officer"
                  b[V8[213]] = V8[212]
                  V8[216] = 125.092171
                  V8[214] = b[V8[215]]
                  V8[215] = "new"
                  V8[213] = V8[214][V8[215]]
                  V8[215] = 968.80957
                  V8[214] = V8[213](V8[215], V8[216], V8[217])
                  V8[218] = 33315.7265625
                  V8[213] = "CFrameQuest"
                  V8[216] = "CFrame"
                  V8[217] = 181.4390411377
                  b[V8[213]] = V8[214]
                  V8[215] = b[V8[216]]
                  V8[216] = "new"
                  V8[213] = V8[215][V8[216]]
                  V8[216] = 1036.0179443359
                  V8[215] = V8[213](V8[216], V8[217], V8[218])
                  V8[213] = "CFrameMon"
                  b[V8[213]] = V8[215]
                  _pc = 2055
                elseif _pc == 2785 then
                  _pc = 1825
                elseif _pc == 2811 then
                  V8[3] = "MyLevel"
                  V8[2] = b[V8[3]]
                  V8[3] = 119
                  V8[1] = V8[2]<=V8[3]
                  i8 = V8[1]
                  _pc = 2509
                elseif _pc == 2843 then
                  V8[377] = "CFrame"
                  V8[373] = "LevelQuest"
                  V8[374] = "NameQuest"
                  V8[372] = "Mon"
                  V8[369] = "Cookie Crafter"
                  V8[380] = .957576931
                  b[V8[372]] = V8[369]
                  V8[372] = 1
                  V8[383] = 6.9301187e-08
                  V8[381] = -8.80302053e-08
                  b[V8[373]] = V8[372]
                  V8[373] = "CakeQuest1"
                  V8[375] = "NameMon"
                  V8[384] = 1
                  V8[378] = 37.7982254
                  V8[379] = -12028.7295
                  V8[387] = -5.2032135e-08
                  b[V8[374]] = V8[373]
                  V8[385] = 7.51931211e-08
                  V8[374] = "Cookie Crafter"
                  b[V8[375]] = V8[374]
                  V8[388] = .957576931
                  V8[376] = b[V8[377]]
                  V8[386] = -0.288177818
                  V8[377] = "new"
                  V8[375] = V8[376][V8[377]]
                  V8[377] = -2021.32007
                  V8[382] = .288177818
                  V8[376] = V8[375](V8[377], V8[378], V8[379], V8[380], V8[381], V8[382], V8[383], V8[384], V8[385], V8[386], V8[387], V8[388])
                  V8[375] = "CFrameQuest"
                  V8[378] = "CFrame"
                  b[V8[375]] = V8[376]
                  V8[377] = b[V8[378]]
                  V8[379] = 37.798263549805
                  V8[378] = "new"
                  V8[375] = V8[377][V8[378]]
                  V8[378] = -2374.13671875
                  V8[380] = -12125.30859375
                  V8[377] = V8[375](V8[378], V8[379], V8[380])
                  V8[375] = "CFrameMon"
                  b[V8[375]] = V8[377]
                  _pc = 787
                end
              else
                if _pc == 2848 then
                  O = V8[306]
                  if V8[303] then _pc = 1819 else _pc = 188 end
                elseif _pc == 2861 then
                  V8[279] = "MyLevel"
                  V8[278] = b[V8[279]]
                  V8[279] = 1700
                  V8[277] = V8[278]>=V8[279]
                  V8[276] = O
                  V8[273] = V8[277]
                  if V8[277] then _pc = 1215 else _pc = 1476 end
                elseif _pc == 2865 then
                  V8[3] = "MyLevel"
                  T8 = O
                  V8[2] = b[V8[3]]
                  V8[3] = 100
                  V8[1] = V8[2]>=V8[3]
                  i8 = V8[1]
                  if V8[1] then _pc = 2811 else _pc = 2509 end
                elseif _pc == 2876 then
                  O = V8[396]
                  if V8[393] then _pc = 1120 else _pc = 2972 end
                elseif _pc == 2891 then
                  V8[81] = "MyLevel"
                  V8[80] = b[V8[81]]
                  V8[81] = 524
                  V8[79] = V8[80]<=V8[81]
                  V8[75] = V8[79]
                  _pc = 1716
                elseif _pc == 2897 then
                  V8[66] = O
                  V8[69] = "MyLevel"
                  V8[68] = b[V8[69]]
                  V8[69] = 400
                  V8[67] = V8[68]>=V8[69]
                  V8[63] = V8[67]
                  if V8[67] then _pc = 341 else _pc = 784 end
                end
              end
            else
              if _pc < 2956 then
                if _pc == 2915 then
                  V8[33] = "MyLevel"
                  V8[32] = b[V8[33]]
                  V8[33] = 249
                  V8[31] = V8[32]<=V8[33]
                  V8[27] = V8[31]
                  _pc = 3067
                elseif _pc == 2923 then
                  V8[165] = "MyLevel"
                  V8[164] = b[V8[165]]
                  V8[165] = 1099
                  V8[163] = V8[164]<=V8[165]
                  V8[159] = V8[163]
                  _pc = 2574
                elseif _pc == 2928 then
                  V8[129] = "MyLevel"
                  V8[126] = O
                  V8[128] = b[V8[129]]
                  V8[129] = 800
                  V8[127] = V8[128]>=V8[129]
                  V8[123] = V8[127]
                  if V8[127] then _pc = 115 else _pc = 1063 end
                elseif _pc == 2930 then
                  V8[318] = O
                  V8[321] = "MyLevel"
                  V8[320] = b[V8[321]]
                  V8[321] = 1925
                  V8[319] = V8[320]>=V8[321]
                  V8[315] = V8[319]
                  if V8[319] then _pc = 2704 else _pc = 2289 end
                elseif _pc == 2931 then
                  V8[441] = "MyLevel"
                  V8[438] = O
                  V8[440] = b[V8[441]]
                  V8[441] = 2475
                  V8[439] = V8[440]>=V8[441]
                  V8[435] = V8[439]
                  if V8[439] then _pc = 2386 else _pc = 2089 end
                elseif _pc == 2952 then
                  V8[198] = "Mon"
                  V8[195] = "Ship Engineer"
                  V8[199] = "LevelQuest"
                  V8[203] = "CFrame"
                  b[V8[198]] = V8[195]
                  V8[204] = 125.092171
                  V8[200] = "NameQuest"
                  V8[198] = 2
                  b[V8[199]] = V8[198]
                  V8[199] = "ShipQuest1"
                  b[V8[200]] = V8[199]
                  V8[200] = "Ship Engineer"
                  V8[205] = 32911.6016
                  V8[201] = "NameMon"
                  b[V8[201]] = V8[200]
                  V8[202] = b[V8[203]]
                  V8[203] = "new"
                  V8[201] = V8[202][V8[203]]
                  V8[203] = 1037.80127
                  V8[202] = V8[201](V8[203], V8[204], V8[205])
                  V8[201] = "CFrameQuest"
                  V8[204] = "CFrame"
                  b[V8[201]] = V8[202]
                  V8[203] = b[V8[204]]
                  V8[205] = 43.544013977051
                  V8[206] = 32779.96875
                  V8[204] = "new"
                  V8[201] = V8[203][V8[204]]
                  V8[204] = 919.47863769531
                  V8[203] = V8[201](V8[204], V8[205], V8[206])
                  V8[201] = "CFrameMon"
                  b[V8[201]] = V8[203]
                  _pc = 2055
                end
              else
                if _pc == 2956 then
                  V8[195] = "MyLevel"
                  V8[194] = b[V8[195]]
                  V8[195] = 1250
                  V8[193] = V8[194]>=V8[195]
                  V8[189] = V8[193]
                  V8[192] = O
                  if V8[193] then _pc = 806 else _pc = 2730 end
                elseif _pc == 2960 then
                  l = "MyLevel"
                  A = O
                  S = b[l]
                  l = 30
                  d = S>=l
                  g = d
                  if d then _pc = 1201 else _pc = 1359 end
                elseif _pc == 2972 then
                  V8[405] = "MyLevel"
                  V8[404] = b[V8[405]]
                  V8[405] = 2325
                  V8[403] = V8[404]>=V8[405]
                  V8[402] = O
                  V8[399] = V8[403]
                  if V8[403] then _pc = 588 else _pc = 1018 end
                elseif _pc == 2993 then
                  V8[187] = "LevelQuest"
                  V8[183] = "Lava Pirate"
                  V8[192] = 29.479633331299
                  V8[189] = "NameMon"
                  V8[186] = "Mon"
                  b[V8[186]] = V8[183]
                  V8[186] = 2
                  b[V8[187]] = V8[186]
                  V8[191] = "CFrame"
                  V8[188] = "NameQuest"
                  V8[194] = -5000.0288085938
                  V8[187] = "FireSideQuest"
                  b[V8[188]] = V8[187]
                  V8[193] = -5369.7431640625
                  V8[188] = "Lava Pirate"
                  b[V8[189]] = V8[188]
                  V8[190] = b[V8[191]]
                  V8[191] = "new"
                  V8[189] = V8[190][V8[191]]
                  V8[191] = -5404.1625976563
                  V8[190] = V8[189](V8[191], V8[192], V8[193])
                  V8[193] = 85.855773925781
                  V8[189] = "CFrameQuest"
                  b[V8[189]] = V8[190]
                  V8[192] = "CFrame"
                  V8[191] = b[V8[192]]
                  V8[192] = "new"
                  V8[189] = V8[191][V8[192]]
                  V8[192] = -5037.0166015625
                  V8[191] = V8[189](V8[192], V8[193], V8[194])
                  V8[189] = "CFrameMon"
                  b[V8[189]] = V8[191]
                  _pc = 2055
                elseif _pc == 2998 then
                  V8[139] = "LevelQuest"
                  V8[140] = "NameQuest"
                  V8[138] = "Mon"
                  V8[135] = "Marine Captain"
                  b[V8[138]] = V8[135]
                  V8[148] = .500031412
                  V8[138] = 2
                  V8[143] = "CFrame"
                  V8[150] = 1
                  V8[151] = 0
                  b[V8[139]] = V8[138]
                  V8[139] = "MarineQuest3"
                  V8[154] = .866007268
                  V8[149] = 0
                  b[V8[140]] = V8[139]
                  V8[145] = -3216.06812
                  V8[141] = "NameMon"
                  V8[140] = "Marine Captain"
                  V8[144] = 71.7140732
                  V8[146] = .866007268
                  b[V8[141]] = V8[140]
                  V8[147] = 0
                  V8[142] = b[V8[143]]
                  V8[152] = -0.500031412
                  V8[143] = "new"
                  V8[141] = V8[142][V8[143]]
                  V8[143] = -2440.79639
                  V8[153] = 0
                  V8[142] = V8[141](V8[143], V8[144], V8[145], V8[146], V8[147], V8[148], V8[149], V8[150], V8[151], V8[152], V8[153], V8[154])
                  V8[141] = "CFrameQuest"
                  b[V8[141]] = V8[142]
                  V8[146] = -3254.6975097656
                  V8[144] = "CFrame"
                  V8[145] = 80.176582336426
                  V8[143] = b[V8[144]]
                  V8[144] = "new"
                  V8[141] = V8[143][V8[144]]
                  V8[144] = -1861.2310791016
                  V8[143] = V8[141](V8[144], V8[145], V8[146])
                  V8[141] = "CFrameMon"
                  b[V8[141]] = V8[143]
                  _pc = 2055
                elseif _pc == 3000 then
                  V8[363] = "MyLevel"
                  V8[362] = b[V8[363]]
                  V8[363] = 2149
                  V8[361] = V8[362]<=V8[363]
                  V8[357] = V8[361]
                  _pc = 109
                end
              end
            end
          end
        else
          if _pc < 3175 then
            if _pc < 3100 then
              if _pc < 3047 then
                if _pc == 3006 then
                  V8[240] = "World3"
                  V8[237] = b[V8[240]]
                  if V8[237] then _pc = 3377 else _pc = 1825 end
                elseif _pc == 3023 then
                  V8[228] = "Mon"
                  V8[236] = .990270376
                  V8[230] = "NameQuest"
                  V8[225] = "Sea Soldier"
                  b[V8[228]] = V8[225]
                  V8[231] = "NameMon"
                  V8[229] = "LevelQuest"
                  V8[237] = -0
                  V8[242] = .13915664
                  V8[228] = 1
                  b[V8[229]] = V8[228]
                  V8[229] = "ForgottenQuest"
                  V8[241] = -0
                  V8[233] = "CFrame"
                  V8[240] = 1
                  b[V8[230]] = V8[229]
                  V8[235] = -10142.8193
                  V8[243] = 0
                  V8[238] = -0.13915664
                  V8[230] = "Sea Soldier"
                  V8[234] = 235.544281
                  b[V8[231]] = V8[230]
                  V8[232] = b[V8[233]]
                  V8[233] = "new"
                  V8[239] = 0
                  V8[244] = .990270376
                  V8[231] = V8[232][V8[233]]
                  V8[233] = -3054.44458
                  V8[232] = V8[231](V8[233], V8[234], V8[235], V8[236], V8[237], V8[238], V8[239], V8[240], V8[241], V8[242], V8[243], V8[244])
                  V8[231] = "CFrameQuest"
                  V8[234] = "CFrame"
                  b[V8[231]] = V8[232]
                  V8[233] = b[V8[234]]
                  V8[234] = "new"
                  V8[235] = 64.674514770508
                  V8[231] = V8[233][V8[234]]
                  V8[234] = -3028.2236328125
                  V8[236] = -9775.4267578125
                  V8[233] = V8[231](V8[234], V8[235], V8[236])
                  V8[231] = "CFrameMon"
                  b[V8[231]] = V8[233]
                  _pc = 2055
                elseif _pc == 3027 then
                  O = V8[84]
                  if V8[81] then _pc = 200 else _pc = 1830 end
                elseif _pc == 3030 then
                  V8[357] = "Ice Cream Chef"
                  V8[372] = 1
                  V8[360] = "Mon"
                  V8[371] = 0
                  V8[363] = "NameMon"
                  b[V8[360]] = V8[357]
                  V8[373] = 0
                  V8[360] = 1
                  V8[361] = "LevelQuest"
                  b[V8[361]] = V8[360]
                  V8[370] = -1
                  V8[368] = 0
                  V8[361] = "IceCreamIslandQuest"
                  V8[362] = "NameQuest"
                  V8[366] = 65.819526672363
                  b[V8[362]] = V8[361]
                  V8[362] = "Ice Cream Chef"
                  V8[365] = "CFrame"
                  b[V8[363]] = V8[362]
                  V8[364] = b[V8[365]]
                  V8[365] = "new"
                  V8[375] = 0
                  V8[367] = -10965.795898438
                  V8[363] = V8[364][V8[365]]
                  V8[376] = 0
                  V8[374] = 1
                  V8[369] = 0
                  V8[365] = -820.64825439453
                  V8[364] = V8[363](V8[365], V8[366], V8[367], V8[368], V8[369], V8[370], V8[371], V8[372], V8[373], V8[374], V8[375], V8[376])
                  V8[363] = "CFrameQuest"
                  V8[366] = "CFrame"
                  V8[367] = 65.81957244873
                  V8[368] = -10919.95703125
                  b[V8[363]] = V8[364]
                  V8[365] = b[V8[366]]
                  V8[366] = "new"
                  V8[363] = V8[365][V8[366]]
                  V8[366] = -872.24658203125
                  V8[365] = V8[363](V8[366], V8[367], V8[368])
                  V8[363] = "CFrameMon"
                  b[V8[363]] = V8[365]
                  _pc = 787
                elseif _pc == 3043 then
                  O = V8[450]
                  if V8[447] then _pc = 3121 else _pc = 1287 end
                end
              else
                if _pc == 3047 then
                  V8[399] = 2.64211941e-08
                  V8[389] = "CFrame"
                  V8[384] = "Mon"
                  V8[390] = 37.7981339
                  V8[392] = -0.96804446
                  V8[398] = -0.250778586
                  V8[397] = 1.49904711e-08
                  V8[396] = 1
                  V8[386] = "NameQuest"
                  V8[381] = "Baking Staff"
                  V8[391] = -12842.5391
                  V8[394] = .250778586
                  b[V8[384]] = V8[381]
                  V8[385] = "LevelQuest"
                  V8[400] = -0.96804446
                  V8[384] = 1
                  b[V8[385]] = V8[384]
                  V8[385] = "CakeQuest2"
                  b[V8[386]] = V8[385]
                  V8[395] = 4.74911062e-08
                  V8[386] = "Baking Staff"
                  V8[387] = "NameMon"
                  b[V8[387]] = V8[386]
                  V8[388] = b[V8[389]]
                  V8[389] = "new"
                  V8[393] = 4.22142143e-08
                  V8[387] = V8[388][V8[389]]
                  V8[389] = -1927.91602
                  V8[388] = V8[387](V8[389], V8[390], V8[391], V8[392], V8[393], V8[394], V8[395], V8[396], V8[397], V8[398], V8[399], V8[400])
                  V8[387] = "CFrameQuest"
                  b[V8[387]] = V8[388]
                  V8[390] = "CFrame"
                  V8[389] = b[V8[390]]
                  V8[391] = 77.618507385254
                  V8[390] = "new"
                  V8[392] = -12998.350585938
                  V8[387] = V8[389][V8[390]]
                  V8[390] = -1887.8099365234
                  V8[389] = V8[387](V8[390], V8[391], V8[392])
                  V8[387] = "CFrameMon"
                  b[V8[387]] = V8[389]
                  _pc = 787
                elseif _pc == 3058 then
                  O = V8[258]
                  if V8[255] then _pc = 3305 else _pc = 2600 end
                elseif _pc == 3067 then
                  O = V8[30]
                  if V8[27] then _pc = 2135 else _pc = 1264 end
                elseif _pc == 3073 then
                  O = V8[240]
                  if V8[237] then _pc = 811 else _pc = 324 end
                elseif _pc == 3074 then
                  O = V8[366]
                  if V8[363] then _pc = 834 else _pc = 2198 end
                elseif _pc == 3085 then
                  V8[19] = -741.99621582031
                  V8[18] = 967.68072509766
                  V8[12] = "Mon"
                  V8[9] = "Sky Bandit"
                  V8[15] = "NameMon"
                  b[V8[12]] = V8[9]
                  V8[14] = "NameQuest"
                  V8[12] = 1
                  V8[13] = "LevelQuest"
                  b[V8[13]] = V8[12]
                  V8[13] = "SkyQuest"
                  V8[20] = -1079.3662109375
                  b[V8[14]] = V8[13]
                  V8[14] = "Sky Bandit"
                  b[V8[15]] = V8[14]
                  V8[17] = "CFrame"
                  V8[16] = b[V8[17]]
                  V8[17] = "new"
                  V8[15] = V8[16][V8[17]]
                  V8[17] = -4749.3466796875
                  V8[16] = V8[15](V8[17], V8[18], V8[19])
                  V8[15] = "CFrameQuest"
                  b[V8[15]] = V8[16]
                  V8[18] = "CFrame"
                  V8[17] = b[V8[18]]
                  V8[18] = "new"
                  V8[19] = 378.30239868164
                  V8[15] = V8[17][V8[18]]
                  V8[18] = -5117.9814453125
                  V8[17] = V8[15](V8[18], V8[19], V8[20])
                  V8[15] = "CFrameMon"
                  b[V8[15]] = V8[17]
                  _pc = 2785
                end
              end
            else
              if _pc < 3133 then
                if _pc == 3100 then
                  O = V8[156]
                  if V8[153] then _pc = 2350 else _pc = 2751 end
                elseif _pc == 3116 then
                  O = V8[108]
                  if V8[105] then _pc = 3136 else _pc = 587 end
                elseif _pc == 3118 then
                  O = V8[132]
                  if V8[129] then _pc = 1374 else _pc = 2695 end
                elseif _pc == 3121 then
                  V8[464] = .308980465
                  V8[447] = "Serpent Hunter"
                  V8[452] = "NameQuest"
                  V8[455] = "CFrame"
                  V8[451] = "LevelQuest"
                  V8[459] = -0
                  V8[466] = .951068401
                  V8[450] = "Mon"
                  b[V8[450]] = V8[447]
                  V8[450] = 1
                  V8[456] = 104.596405
                  b[V8[451]] = V8[450]
                  V8[453] = "NameMon"
                  V8[451] = "TikiQuest3"
                  b[V8[452]] = V8[451]
                  V8[461] = 0
                  V8[465] = 0
                  V8[458] = .951068401
                  V8[452] = "Serpent Hunter"
                  b[V8[453]] = V8[452]
                  V8[454] = b[V8[455]]
                  V8[463] = -0
                  V8[455] = "new"
                  V8[453] = V8[454][V8[455]]
                  V8[457] = 1579.69434
                  V8[460] = -0.308980465
                  V8[455] = -16665.1914
                  V8[462] = 1
                  V8[454] = V8[453](V8[455], V8[456], V8[457], V8[458], V8[459], V8[460], V8[461], V8[462], V8[463], V8[464], V8[465], V8[466])
                  V8[453] = "CFrameQuest"
                  V8[460] = 0
                  V8[467] = .469467044
                  b[V8[453]] = V8[454]
                  V8[464] = 0
                  V8[459] = .469467044
                  V8[456] = "CFrame"
                  V8[455] = b[V8[456]]
                  V8[457] = 106.09285
                  V8[466] = 0
                  V8[465] = -0.882950008
                  V8[463] = 1
                  V8[462] = 0
                  V8[456] = "new"
                  V8[453] = V8[455][V8[456]]
                  V8[461] = .882950008
                  V8[458] = 1488.78467
                  V8[456] = -16521.0625
                  V8[455] = V8[453](V8[456], V8[457], V8[458], V8[459], V8[460], V8[461], V8[462], V8[463], V8[464], V8[465], V8[466], V8[467])
                  V8[453] = "CFrameMon"
                  b[V8[453]] = V8[455]
                  _pc = 787
                elseif _pc == 3126 then
                  V8[468] = O
                  V8[471] = "MyLevel"
                  V8[470] = b[V8[471]]
                  V8[471] = 2625
                  V8[469] = V8[470]>=V8[471]
                  V8[465] = V8[469]
                  if V8[469] then _pc = 3133 else _pc = 1205 end
                elseif _pc == 3128 then
                  O = V8[354]
                  if V8[351] then _pc = 2447 else _pc = 161 end
                end
              else
                if _pc == 3133 then
                  V8[471] = "MyLevel"
                  V8[470] = b[V8[471]]
                  V8[471] = 2649
                  V8[469] = V8[470]<=V8[471]
                  V8[465] = V8[469]
                  _pc = 1205
                elseif _pc == 3136 then
                  V8[114] = 71.7699966
                  V8[119] = 0
                  V8[115] = 1836.18188
                  V8[108] = "Mon"
                  V8[124] = -0.22495985
                  V8[105] = "Raider"
                  V8[120] = 1
                  V8[122] = .974368095
                  V8[121] = 0
                  b[V8[108]] = V8[105]
                  V8[116] = -0.22495985
                  V8[109] = "LevelQuest"
                  V8[108] = 1
                  V8[117] = 0
                  b[V8[109]] = V8[108]
                  V8[111] = "NameMon"
                  V8[109] = "Area1Quest"
                  V8[110] = "NameQuest"
                  b[V8[110]] = V8[109]
                  V8[110] = "Raider"
                  V8[123] = 0
                  V8[113] = "CFrame"
                  b[V8[111]] = V8[110]
                  V8[112] = b[V8[113]]
                  V8[113] = "new"
                  V8[111] = V8[112][V8[113]]
                  V8[118] = -0.974368095
                  V8[113] = -429.543518
                  V8[112] = V8[111](V8[113], V8[114], V8[115], V8[116], V8[117], V8[118], V8[119], V8[120], V8[121], V8[122], V8[123], V8[124])
                  V8[111] = "CFrameQuest"
                  b[V8[111]] = V8[112]
                  V8[114] = "CFrame"
                  V8[113] = b[V8[114]]
                  V8[116] = 2345.7705078125
                  V8[114] = "new"
                  V8[115] = 52.779319763184
                  V8[111] = V8[113][V8[114]]
                  V8[114] = -728.32672119141
                  V8[113] = V8[111](V8[114], V8[115], V8[116])
                  V8[111] = "CFrameMon"
                  b[V8[111]] = V8[113]
                  _pc = 2055
                elseif _pc == 3142 then
                  i = "MyLevel"
                  p = b[i]
                  i = 9
                  H = p<=i
                  E = H
                  _pc = 2631
                elseif _pc == 3143 then
                  i8 = "MyLevel"
                  H8 = O
                  k8 = b[i8]
                  i8 = 90
                  p8 = k8>=i8
                  B8 = p8
                  if p8 then _pc = 103 else _pc = 2111 end
                elseif _pc == 3156 then
                  V8[339] = "MyLevel"
                  V8[338] = b[V8[339]]
                  V8[339] = 2049
                  V8[337] = V8[338]<=V8[339]
                  V8[333] = V8[337]
                  _pc = 903
                elseif _pc == 3166 then
                  V8[444] = O
                  V8[447] = "MyLevel"
                  V8[446] = b[V8[447]]
                  V8[447] = 2525
                  V8[445] = V8[446]>=V8[447]
                  V8[441] = V8[445]
                  if V8[445] then _pc = 1524 else _pc = 1908 end
                end
              end
            end
          else
            if _pc < 3298 then
              if _pc < 3253 then
                if _pc == 3175 then
                  V8[465] = "Coral Pirate"
                  V8[481] = 1
                  V8[474] = -2087.7214355469
                  V8[478] = 7.02769976e-05
                  V8[480] = -7.02769976e-05
                  V8[469] = "LevelQuest"
                  V8[468] = "Mon"
                  b[V8[468]] = V8[465]
                  V8[468] = 2
                  V8[482] = -5.01261711e-05
                  V8[484] = -5.01261711e-05
                  V8[479] = .945506752
                  V8[471] = "NameMon"
                  b[V8[469]] = V8[468]
                  V8[470] = "NameQuest"
                  V8[469] = "SubmergedQuest1"
                  b[V8[470]] = V8[469]
                  V8[473] = "CFrame"
                  V8[470] = "Coral Pirate"
                  b[V8[471]] = V8[470]
                  V8[472] = b[V8[473]]
                  V8[477] = .325602472
                  V8[473] = "new"
                  V8[475] = 9261.865234375
                  V8[471] = V8[472][V8[473]]
                  V8[473] = 10780.107421875
                  V8[472] = V8[471](V8[473], V8[474], V8[475])
                  V8[474] = "CFrame"
                  V8[471] = "CFrameQuest"
                  V8[476] = 9307.14844
                  V8[485] = .325602472
                  b[V8[471]] = V8[472]
                  V8[473] = b[V8[474]]
                  V8[474] = "new"
                  V8[483] = -0.945506752
                  V8[471] = V8[473][V8[474]]
                  V8[475] = -2093.04517
                  V8[474] = 10713.4473
                  V8[473] = V8[471](V8[474], V8[475], V8[476], V8[477], V8[478], V8[479], V8[480], V8[481], V8[482], V8[483], V8[484], V8[485])
                  V8[471] = "CFrameMon"
                  b[V8[471]] = V8[473]
                  _pc = 787
                elseif _pc == 3193 then
                  V8[183] = "MyLevel"
                  V8[182] = b[V8[183]]
                  V8[183] = 1199
                  V8[181] = V8[182]<=V8[183]
                  V8[177] = V8[181]
                  _pc = 1944
                elseif _pc == 3213 then
                  V8[123] = "MyLevel"
                  V8[120] = O
                  V8[122] = b[V8[123]]
                  V8[123] = 775
                  V8[121] = V8[122]>=V8[123]
                  V8[117] = V8[121]
                  if V8[121] then _pc = 977 else _pc = 2035 end
                elseif _pc == 3218 then
                  V8[54] = "Mon"
                  V8[51] = "Military Spy"
                  b[V8[54]] = V8[51]
                  V8[55] = "LevelQuest"
                  V8[54] = 2
                  b[V8[55]] = V8[54]
                  V8[56] = "NameQuest"
                  V8[57] = "NameMon"
                  V8[60] = 18.754501342773
                  V8[55] = "MagmaQuest"
                  V8[59] = "CFrame"
                  b[V8[56]] = V8[55]
                  V8[56] = "Military Spy"
                  b[V8[57]] = V8[56]
                  V8[58] = b[V8[59]]
                  V8[61] = 8480.642578125
                  V8[59] = "new"
                  V8[57] = V8[58][V8[59]]
                  V8[59] = -5314.8203125
                  V8[58] = V8[57](V8[59], V8[60], V8[61])
                  V8[60] = "CFrame"
                  V8[57] = "CFrameQuest"
                  b[V8[57]] = V8[58]
                  V8[61] = 99.086082458496
                  V8[62] = 8803.7158203125
                  V8[59] = b[V8[60]]
                  V8[60] = "new"
                  V8[57] = V8[59][V8[60]]
                  V8[60] = -5870.458984375
                  V8[59] = V8[57](V8[60], V8[61], V8[62])
                  V8[57] = "CFrameMon"
                  b[V8[57]] = V8[59]
                  _pc = 2785
                elseif _pc == 3238 then
                  O = V8[144]
                  if V8[141] then _pc = 135 else _pc = 1070 end
                end
              else
                if _pc == 3253 then
                  V8[410] = -12463.162109375
                  V8[404] = "NameQuest"
                  V8[402] = "Mon"
                  V8[399] = "Chocolate Bar Battler"
                  V8[403] = "LevelQuest"
                  b[V8[402]] = V8[399]
                  V8[402] = 2
                  b[V8[403]] = V8[402]
                  V8[409] = -12201.233398438
                  V8[407] = "CFrame"
                  V8[403] = "ChocQuest1"
                  V8[405] = "NameMon"
                  b[V8[404]] = V8[403]
                  V8[408] = 29.876001358032
                  V8[404] = "Chocolate Bar Battler"
                  b[V8[405]] = V8[404]
                  V8[406] = b[V8[407]]
                  V8[407] = "new"
                  V8[405] = V8[406][V8[407]]
                  V8[407] = 233.22836303711
                  V8[406] = V8[405](V8[407], V8[408], V8[409])
                  V8[408] = "CFrame"
                  V8[405] = "CFrameQuest"
                  b[V8[405]] = V8[406]
                  V8[407] = b[V8[408]]
                  V8[409] = 77.188095092773
                  V8[408] = "new"
                  V8[405] = V8[407][V8[408]]
                  V8[408] = 582.59057617188
                  V8[407] = V8[405](V8[408], V8[409], V8[410])
                  V8[405] = "CFrameMon"
                  b[V8[405]] = V8[407]
                  _pc = 787
                elseif _pc == 3263 then
                  V8[38] = "NameQuest"
                  V8[36] = "Mon"
                  V8[33] = "Toga Warrior"
                  V8[44] = -2603.0979003906
                  V8[41] = "CFrame"
                  b[V8[36]] = V8[33]
                  V8[42] = 12.765586853027
                  V8[36] = 1
                  V8[39] = "NameMon"
                  V8[37] = "LevelQuest"
                  b[V8[37]] = V8[36]
                  V8[43] = -2925.8400878906
                  V8[37] = "ColosseumQuest"
                  b[V8[38]] = V8[37]
                  V8[38] = "Toga Warrior"
                  b[V8[39]] = V8[38]
                  V8[40] = b[V8[41]]
                  V8[41] = "new"
                  V8[39] = V8[40][V8[41]]
                  V8[41] = -1347.8530273438
                  V8[40] = V8[39](V8[41], V8[42], V8[43])
                  V8[42] = "CFrame"
                  V8[39] = "CFrameQuest"
                  b[V8[39]] = V8[40]
                  V8[41] = b[V8[42]]
                  V8[42] = "new"
                  V8[39] = V8[41][V8[42]]
                  V8[43] = 55.181999206543
                  V8[42] = -1744.2515869141
                  V8[41] = V8[39](V8[42], V8[43], V8[44])
                  V8[39] = "CFrameMon"
                  b[V8[39]] = V8[41]
                  _pc = 2785
                elseif _pc == 3265 then
                  V8[464] = .951068401
                  V8[461] = "CFrame"
                  V8[453] = "Skull Slayer"
                  V8[470] = .308980465
                  V8[463] = 1579.69434
                  V8[471] = 0
                  V8[456] = "Mon"
                  V8[458] = "NameQuest"
                  V8[473] = -0.999392271
                  V8[457] = "LevelQuest"
                  b[V8[456]] = V8[453]
                  V8[462] = 104.596405
                  V8[456] = 2
                  b[V8[457]] = V8[456]
                  V8[457] = "TikiQuest3"
                  V8[467] = 0
                  b[V8[458]] = V8[457]
                  V8[466] = -0.308980465
                  V8[458] = "Skull Slayer"
                  V8[459] = "NameMon"
                  V8[465] = -0
                  V8[468] = 1
                  b[V8[459]] = V8[458]
                  V8[460] = b[V8[461]]
                  V8[469] = -0
                  V8[472] = .951068401
                  V8[461] = "new"
                  V8[459] = V8[460][V8[461]]
                  V8[461] = -16665.1914
                  V8[460] = V8[459](V8[461], V8[462], V8[463], V8[464], V8[465], V8[466], V8[467], V8[468], V8[469], V8[470], V8[471], V8[472])
                  V8[467] = -0.0348687991
                  V8[459] = "CFrameQuest"
                  V8[463] = 122.457253
                  V8[464] = 1478.15308
                  b[V8[459]] = V8[460]
                  V8[462] = "CFrame"
                  V8[461] = b[V8[462]]
                  V8[465] = -0.999392271
                  V8[468] = 0
                  V8[462] = "new"
                  V8[471] = .0348687991
                  V8[470] = 0
                  V8[469] = 1
                  V8[459] = V8[461][V8[462]]
                  V8[472] = 0
                  V8[466] = 0
                  V8[462] = -16855.043
                  V8[461] = V8[459](V8[462], V8[463], V8[464], V8[465], V8[466], V8[467], V8[468], V8[469], V8[470], V8[471], V8[472], V8[473])
                  V8[459] = "CFrameMon"
                  b[V8[459]] = V8[461]
                  _pc = 787
                elseif _pc == 3277 then
                  V8[189] = "MyLevel"
                  V8[188] = b[V8[189]]
                  V8[189] = 1249
                  V8[187] = V8[188]<=V8[189]
                  V8[183] = V8[187]
                  _pc = 1267
                elseif _pc == 3283 then
                  O = V8[282]
                  if V8[279] then _pc = 3371 else _pc = 1625 end
                elseif _pc == 3292 then
                  V8[482] = "NameQuest"
                  V8[477] = "High Disciple"
                  V8[480] = "Mon"
                  V8[485] = "CFrame"
                  V8[481] = "LevelQuest"
                  b[V8[480]] = V8[477]
                  V8[480] = 1
                  b[V8[481]] = V8[480]
                  V8[483] = "NameMon"
                  V8[481] = "SubmergedQuest3"
                  V8[486] = -1992.4481201172
                  b[V8[482]] = V8[481]
                  V8[487] = 9614.3935546875
                  V8[482] = "High Disciple"
                  b[V8[483]] = V8[482]
                  V8[484] = b[V8[485]]
                  V8[485] = "new"
                  V8[483] = V8[484][V8[485]]
                  V8[485] = 9635.8701171875
                  V8[484] = V8[483](V8[485], V8[486], V8[487])
                  V8[483] = "CFrameQuest"
                  V8[487] = -1993.4559326172
                  V8[486] = "CFrame"
                  V8[488] = 9696.48046875
                  b[V8[483]] = V8[484]
                  V8[485] = b[V8[486]]
                  V8[486] = "new"
                  V8[483] = V8[485][V8[486]]
                  V8[486] = 9843.578125
                  V8[485] = V8[483](V8[486], V8[487], V8[488])
                  V8[483] = "CFrameMon"
                  b[V8[483]] = V8[485]
                  _pc = 787
                end
              end
            else
              if _pc < 3371 then
                if _pc == 3298 then
                  V8[225] = "MyLevel"
                  V8[224] = b[V8[225]]
                  V8[222] = O
                  V8[225] = 1375
                  V8[223] = V8[224]>=V8[225]
                  V8[219] = V8[223]
                  if V8[223] then _pc = 202 else _pc = 2356 end
                elseif _pc == 3305 then
                  V8[259] = "NameQuest"
                  V8[255] = "Dragon Crew Archer"
                  V8[258] = "Mon"
                  V8[261] = "NameMon"
                  b[V8[258]] = V8[255]
                  V8[258] = "DragonCrewQuest"
                  V8[266] = 513.41412353516
                  V8[265] = -713.51147460938
                  b[V8[259]] = V8[258]
                  V8[263] = "CFrame"
                  V8[259] = 2
                  V8[260] = "LevelQuest"
                  b[V8[260]] = V8[259]
                  V8[260] = "Dragon Crew Archer"
                  b[V8[261]] = V8[260]
                  V8[262] = b[V8[263]]
                  V8[263] = "new"
                  V8[261] = V8[262][V8[263]]
                  V8[263] = 6738.9614257813
                  V8[264] = 127.81645965576
                  V8[262] = V8[261](V8[263], V8[264], V8[265])
                  V8[261] = "CFrameQuest"
                  V8[264] = "CFrame"
                  b[V8[261]] = V8[262]
                  V8[265] = 484.80444335938
                  V8[263] = b[V8[264]]
                  V8[264] = "new"
                  V8[261] = V8[263][V8[264]]
                  V8[264] = 6817.9125976563
                  V8[263] = V8[261](V8[264], V8[265], V8[266])
                  V8[261] = "CFrameMon"
                  b[V8[261]] = V8[263]
                  _pc = 787
                elseif _pc == 3318 then
                  J = "MyLevel"
                  n = b[J]
                  J = 14
                  u = n<=J
                  i = u
                  _pc = 589
                elseif _pc == 3323 then
                  V8[393] = "MyLevel"
                  V8[392] = b[V8[393]]
                  V8[393] = 2275
                  V8[390] = O
                  V8[391] = V8[392]>=V8[393]
                  V8[387] = V8[391]
                  if V8[391] then _pc = 232 else _pc = 1597 end
                elseif _pc == 3352 then
                  O = V8[426]
                  if V8[423] then _pc = 1024 else _pc = 2101 end
                elseif _pc == 3362 then
                  V8[309] = "MyLevel"
                  V8[308] = b[V8[309]]
                  V8[309] = 1899
                  V8[307] = V8[308]<=V8[309]
                  V8[303] = V8[307]
                  _pc = 2848
                end
              else
                if _pc == 3371 then
                  V8[287] = "CFrame"
                  V8[290] = -7001.5986328125
                  V8[279] = "Marine Rear Admiral"
                  V8[282] = "Mon"
                  b[V8[282]] = V8[279]
                  V8[283] = "NameMon"
                  V8[282] = "Marine Rear Admiral"
                  V8[284] = "NameQuest"
                  b[V8[283]] = V8[282]
                  V8[283] = "MarineTreeIsland"
                  V8[288] = 28.731239318848
                  b[V8[284]] = V8[283]
                  V8[284] = 2
                  V8[285] = "LevelQuest"
                  b[V8[285]] = V8[284]
                  V8[286] = b[V8[287]]
                  V8[287] = "new"
                  V8[285] = V8[286][V8[287]]
                  V8[287] = 2179.98828125
                  V8[289] = -6740.0551757813
                  V8[286] = V8[285](V8[287], V8[288], V8[289])
                  V8[285] = "CFrameQuest"
                  b[V8[285]] = V8[286]
                  V8[288] = "CFrame"
                  V8[287] = b[V8[288]]
                  V8[288] = "new"
                  V8[285] = V8[287][V8[288]]
                  V8[289] = 160.52406311035
                  V8[288] = 3656.7736816406
                  V8[287] = V8[285](V8[288], V8[289], V8[290])
                  V8[285] = "CFrameMon"
                  b[V8[285]] = V8[287]
                  _pc = 787
                elseif _pc == 3372 then
                  V8[231] = 0
                  V8[213] = "Arctic Warrior"
                  V8[232] = -0.933587909
                  V8[216] = "Mon"
                  b[V8[216]] = V8[213]
                  V8[226] = -0.358349502
                  V8[217] = "LevelQuest"
                  V8[222] = 26.7997818
                  V8[216] = 1
                  b[V8[217]] = V8[216]
                  V8[223] = -6486.08984
                  V8[217] = "FrostQuest"
                  V8[218] = "NameQuest"
                  b[V8[218]] = V8[217]
                  V8[218] = "Arctic Warrior"
                  V8[219] = "NameMon"
                  V8[224] = -0.933587909
                  V8[221] = "CFrame"
                  V8[230] = .358349502
                  b[V8[219]] = V8[218]
                  V8[220] = b[V8[221]]
                  V8[229] = 0
                  V8[227] = 0
                  V8[221] = "new"
                  V8[225] = 0
                  V8[219] = V8[220][V8[221]]
                  V8[228] = 1
                  V8[221] = 5667.6582
                  V8[220] = V8[219](V8[221], V8[222], V8[223], V8[224], V8[225], V8[226], V8[227], V8[228], V8[229], V8[230], V8[231], V8[232])
                  V8[222] = "CFrame"
                  V8[219] = "CFrameQuest"
                  V8[223] = 62.970020294189
                  b[V8[219]] = V8[220]
                  V8[221] = b[V8[222]]
                  V8[224] = -6179.3828125
                  V8[222] = "new"
                  V8[219] = V8[221][V8[222]]
                  V8[222] = 5966.24609375
                  V8[221] = V8[219](V8[222], V8[223], V8[224])
                  V8[219] = "CFrameMon"
                  b[V8[219]] = V8[221]
                  _pc = 2055
                elseif _pc == 3377 then
                  V8[240] = O
                  V8[243] = "MyLevel"
                  V8[242] = b[V8[243]]
                  V8[243] = 1500
                  V8[241] = V8[242]>=V8[243]
                  V8[237] = V8[241]
                  if V8[241] then _pc = 98 else _pc = 3073 end
                elseif _pc == 3381 then
                  V8[399] = "MyLevel"
                  V8[398] = b[V8[399]]
                  V8[396] = O
                  V8[399] = 2300
                  V8[397] = V8[398]>=V8[399]
                  V8[393] = V8[397]
                  if V8[397] then _pc = 757 else _pc = 2876 end
                elseif _pc == 3455 then
                  V8[330] = O
                  V8[333] = "MyLevel"
                  V8[332] = b[V8[333]]
                  V8[333] = 2000
                  V8[331] = V8[332]>=V8[333]
                  V8[327] = V8[331]
                  if V8[331] then _pc = 272 else _pc = 2083 end
                elseif _pc == 3457 then
                  V8[24] = "Mon"
                  V8[25] = "LevelQuest"
                  V8[21] = "Prisoner"
                  V8[29] = "CFrame"
                  b[V8[24]] = V8[21]
                  V8[26] = "NameQuest"
                  V8[24] = 1
                  b[V8[25]] = V8[24]
                  V8[25] = "PrisonerQuest"
                  b[V8[26]] = V8[25]
                  V8[26] = "Prisoner"
                  V8[27] = "NameMon"
                  b[V8[27]] = V8[26]
                  V8[28] = b[V8[29]]
                  V8[31] = 735.63702392578
                  V8[29] = "new"
                  V8[27] = V8[28][V8[29]]
                  V8[32] = 414.86303710938
                  V8[29] = 5202.3120117188
                  V8[30] = 19.836185455322
                  V8[28] = V8[27](V8[29], V8[30], V8[31])
                  V8[27] = "CFrameQuest"
                  V8[30] = "CFrame"
                  b[V8[27]] = V8[28]
                  V8[29] = b[V8[30]]
                  V8[31] = 38.825580596924
                  V8[30] = "new"
                  V8[27] = V8[29][V8[30]]
                  V8[30] = 5355.5903320313
                  V8[29] = V8[27](V8[30], V8[31], V8[32])
                  V8[27] = "CFrameMon"
                  b[V8[27]] = V8[29]
                  _pc = 2785
                end
              end
            end
          end
        end
      end
    end
  end
end

_FNS[18] = function(w, D)
  local A, C, E, G, H, J, M, N, O, Q, S, W, Z, a, d, f, g, h, i, j, l, n, p, u, y, z
  local _pc = 1797
  while _pc do
    if _pc < 1790 then
      if _pc < 891 then
        if _pc < 473 then
          if _pc < 290 then
            if _pc == 13 then
              p = f
              O = u
              _pc = 1588
            elseif _pc == 33 then
              z = "Temple of Time"
              p = h==z
              if p then _pc = 1590 else _pc = 2949 end
            elseif _pc == 100 then
              h = O
              p = Q
              if Q then _pc = 685 else _pc = 2774 end
            elseif _pc == 125 then
              j = J
              W = O
              if J then _pc = 2890 else _pc = 1081 end
            elseif _pc == 218 then
              O = true
              B[D[3]] = O
              E = B[D[3]]
              if E then _pc = 1697 else _pc = 960 end
            elseif _pc == 222 then
              p = B[D[12]]
              h = p(J)
              _pc = 641
            elseif _pc == 276 then
              z = B[D[3]]
              h = not z
              n = h
              _pc = 2752
            end
          else
            if _pc == 290 then
              N = "task"
              z = b[N]
              N = "wait"
              p = z[N]
              N = 1.1
              z = p(N)
              W = "_G"
              j = b[W]
              z = O
              W = "StopTween"
              N = j[W]
              p = N
              if N then _pc = 1175 else _pc = 1401 end
            elseif _pc == 317 then
              G = "Gomap"
              g = b[G]
              G = g(Q)
              j = G
              _pc = 766
            elseif _pc == 326 then
              N = "Remotes"
              z = B[D[13]]
              h = z[N]
              N = "TeleportBack"
              z = "CommF_"
              p = h[z]
              z = "RaceV4Progress"
              h = "InvokeServer"
              h = p[h]
              h = h(p, z, N)
              _pc = 641
            elseif _pc == 343 then
              y = B[D[3]]
              G = not y
              W = G
              _pc = 2623
            elseif _pc == 349 then
              W = B[D[3]]
              j = not W
              z = j
              _pc = 2410
            elseif _pc == 393 then
              p = N
              O = j
              _pc = 1175
            elseif _pc == 455 then
              g = B[D[3]]
              W = not g
              N = W
              _pc = 1693
            end
          end
        else
          if _pc < 554 then
            if _pc == 473 then
              Q = "EquipWeapon"
              f = "Portal-Portal"
              p = b[Q]
              Q = p(f)
              n = "C"
              f = "CheckCooldownSkill"
              u = "Portal-Portal"
              Q = b[f]
              f = Q(u, n)
              p = not f
              if p then _pc = 3254 else _pc = 1867 end
            elseif _pc == 485 then
              if E then _pc = 830 else _pc = 2352 end
            elseif _pc == 487 then
              O = h
              if p then _pc = 982 else _pc = 2871 end
            elseif _pc == 507 then
              Q = "HRPBodyClip"
              p = b[Q]
              Q = "Destroy"
              Q = p[Q]
              Q = Q(p)
              _pc = 3353
            elseif _pc == 519 then
              N = "task"
              z = b[N]
              y = -7323
              W = "CFrame"
              N = "wait"
              p = z[N]
              N = .3
              g = 2280.9604492188
              z = p(N)
              p = B[D[11]]
              j = b[W]
              W = "new"
              G = -7323.7451171875
              N = j[W]
              W = 3031.8251953125
              j = {N(W, g, G)}
              z = p(K(j))
              g = "Vector3"
              G = 2280
              W = b[g]
              g = "new"
              j = W[g]
              g = 3031
              W = j(g, G, y)
              G = "Position"
              g = B[D[1]]
              j = g[G]
              N = W-j
              j = "Magnitude"
              z = N[j]
              N = 5
              p = z<=N
              if p then _pc = 2094 else _pc = 3244 end
            elseif _pc == 521 then
              p = N
              O = j
              _pc = 3444
            elseif _pc == 543 then
              g = O
              y = B[D[5]]
              A = "GetAttribute"
              A = y[A]
              d = "CurrentLocation"
              A = A(y, d)
              y = "Sealed Cavern"
              G = A==y
              W = G
              if G then _pc = 2623 else _pc = 343 end
            end
          else
            if _pc == 554 then
              N = "NotTpIsland"
              z = b[N]
              N = z(Q)
              h = not N
              n = h
              _pc = 561
            elseif _pc == 561 then
              O = J
              p = n
              _pc = 2257
            elseif _pc == 593 then
              N = "task"
              z = b[N]
              N = "wait"
              p = z[N]
              N = 1.1
              z = p(N)
              z = O
              W = "_G"
              j = b[W]
              W = "StopTween"
              N = j[W]
              p = N
              if N then _pc = 1804 else _pc = 1151 end
            elseif _pc == 641 then
              _pc = 891
            elseif _pc == 685 then
              N = O
              z = f
              if f then _pc = 1073 else _pc = 2304 end
            elseif _pc == 766 then
              O = W
              z = j
              _pc = 2304
            elseif _pc == 830 then
              return
            elseif _pc == 844 then
              f = n
              O = J
              _pc = 13
            end
          end
        end
      else
        if _pc < 1175 then
          if _pc < 979 then
            if _pc == 891 then
              z = "task"
              h = b[z]
              z = "wait"
              p = h[z]
              z = 1.1
              j = "_G"
              h = p(z)
              h = O
              N = b[j]
              j = "StopTween"
              z = N[j]
              p = z
              if z then _pc = 487 else _pc = 909 end
            elseif _pc == 908 then
              N = "task"
              W = "_G"
              z = b[N]
              N = "wait"
              p = z[N]
              N = 1.1
              z = p(N)
              j = b[W]
              z = O
              W = "StopTween"
              N = j[W]
              p = N
              if N then _pc = 3444 else _pc = 3300 end
            elseif _pc == 909 then
              W = B[D[5]]
              N = O
              g = "GetAttribute"
              G = "CurrentLocation"
              g = W[g]
              g = g(W, G)
              j = g~=u
              z = j
              if j then _pc = 2410 else _pc = 349 end
            elseif _pc == 926 then
              _pc = 3244
            elseif _pc == 944 then
              J = "CheckItemPlayer"
              n = b[J]
              h = "Portal-Portal"
              u = O
              J = n(h)
              f = J
              if J then _pc = 1859 else _pc = 13 end
            elseif _pc == 960 then
              J = "_G"
              E = B[D[4]]
              i = B[D[1]]
              f = "TweenInfo"
              h = "Enum"
              Q = b[f]
              f = "new"
              a = Q[f]
              n = b[J]
              J = "TweenSpeed"
              u = n[J]
              f = H/u
              p = "Create"
              p = E[p]
              J = b[h]
              h = "EasingStyle"
              n = J[h]
              J = "Linear"
              u = n[J]
              Q = a(f, u)
              f = "CFrame"
              a = {[f]=Z}
              p = p(E, i, Q, a)
              i = U()
              f = "_G"
              B[i] = p
              a = "table"
              p = b[a]
              a = "insert"
              E = p[a]
              Q = b[f]
              f = "toposTween"
              a = Q[f]
              Q = B[i]
              p = E(a, Q)
              p = "Play"
              E = B[i]
              p = E[p]
              Q = "_G"
              p = p(E)
              a = b[Q]
              Q = "StopTween"
              p = a[Q]
              a = true
              E = p==a
              if E then _pc = 3031 else _pc = 1031 end
            elseif _pc == 975 then
              y = 1819.7840576172
              N = B[D[13]]
              G = 11.68000793457
              j = "Remotes"
              z = N[j]
              g = "Vector3"
              N = "CommF_"
              p = z[N]
              z = "InvokeServer"
              N = "requestEntrance"
              W = b[g]
              g = "new"
              j = W[g]
              g = 61163.8515625
              z = p[z]
              W = {j(g, G, y)}
              z = z(p, N, K(W))
              _pc = 908
            end
          else
            if _pc == 979 then
              j = g
              O = G
              _pc = 1081
            elseif _pc == 982 then
              _pc = 1371
            elseif _pc == 1031 then
              n = "_G"
              u = b[n]
              n = "UsePortalTeleport"
              Q = O
              f = u[n]
              p = f
              if f then _pc = 944 else _pc = 1588 end
            elseif _pc == 1073 then
              W = O
              d = B[D[1]]
              S = "Position"
              A = d[S]
              y = f-A
              A = "Magnitude"
              G = y[A]
              y = 600
              g = G>=y
              j = g
              if g then _pc = 317 else _pc = 766 end
            elseif _pc == 1081 then
              O = W
              z = j
              _pc = 1358
            elseif _pc == 1099 then
              g = 21.315273284912
              N = "task"
              z = b[N]
              N = "wait"
              p = z[N]
              N = .3
              z = p(N)
              W = "CFrame"
              p = B[D[11]]
              j = b[W]
              W = "new"
              G = -1818.8760986328
              N = j[W]
              W = 4028.5385742188
              j = {N(W, g, G)}
              g = "Vector3"
              z = p(K(j))
              G = 21
              y = -1818
              W = b[g]
              g = "new"
              j = W[g]
              g = 4028
              W = j(g, G, y)
              g = B[D[1]]
              G = "Position"
              j = g[G]
              N = W-j
              j = "Magnitude"
              z = N[j]
              N = 5
              p = z<=N
              if p then _pc = 975 else _pc = 908 end
            elseif _pc == 1101 then
              _pc = 2949
            elseif _pc == 1151 then
              g = B[D[5]]
              y = "CurrentLocation"
              G = "GetAttribute"
              j = O
              G = g[G]
              G = G(g, y)
              g = "Submerged Island"
              W = G==g
              N = W
              if W then _pc = 1434 else _pc = 543 end
            end
          end
        else
          if _pc < 1590 then
            if _pc == 1175 then
              O = z
              if p then _pc = 1101 else _pc = 2185 end
            elseif _pc == 1358 then
              O = N
              p = z
              _pc = 1750
            elseif _pc == 1371 then
              h = B[i]
              Z = nil
              J = nil
              f = nil
              Q = nil
              z = "Completed"
              H = nil
              n = nil
              p = h[z]
              u = nil
              z = _C(233, {i;D[3]})
              h = "Connect"
              h = p[h]
              E = {}
              i = k(i)
              h = h(p, z)
              return K(E)
            elseif _pc == 1401 then
              j = O
              y = "CurrentLocation"
              G = "GetAttribute"
              g = B[D[5]]
              G = g[G]
              G = G(g, y)
              g = "Cursed Ship"
              W = G==g
              N = W
              if W then _pc = 393 else _pc = 1639 end
            elseif _pc == 1434 then
              O = j
              p = N
              _pc = 1804
            elseif _pc == 1478 then
              u = "EquipWeapon"
              n = "Portal-Portal"
              p = b[u]
              u = p(n)
              _pc = 3441
            elseif _pc == 1588 then
              O = Q
              if p then _pc = 473 else _pc = 3335 end
            end
          else
            if _pc == 1590 then
              z = "Cancel"
              p = B[i]
              z = p[z]
              z = z(p)
              _pc = 519
            elseif _pc == 1639 then
              g = B[D[3]]
              W = not g
              N = W
              _pc = 393
            elseif _pc == 1693 then
              p = N
              O = j
              _pc = 2724
            elseif _pc == 1697 then
              i = "FindFirstChild"
              a = "BodyClip"
              p = B[D[1]]
              i = p[i]
              i = i(p, a)
              E = not i
              if E then _pc = 3354 else _pc = 2937 end
            elseif _pc == 1730 then
              N = "task"
              W = "CFrame"
              g = 25.225637435913
              z = b[N]
              N = "wait"
              p = z[N]
              A = 1373.4439697266
              N = .3
              G = 1373.4439697266
              z = p(N)
              y = 25.225637435913
              p = B[D[11]]
              j = b[W]
              W = "new"
              N = j[W]
              W = -16269.143554688
              j = {N(W, g, G)}
              G = "CFrame"
              z = p(K(j))
              g = b[G]
              G = "new"
              W = g[G]
              G = -16269.143554688
              g = W(G, y, A)
              W = "Position"
              j = g[W]
              g = B[D[1]]
              G = "Position"
              W = g[G]
              N = j-W
              j = "Magnitude"
              z = N[j]
              N = 5
              p = z<=N
              if p then _pc = 3064 else _pc = 593 end
            elseif _pc == 1750 then
              O = h
              if p then _pc = 2343 else _pc = 100 end
            elseif _pc == 1762 then
              g = B[D[5]]
              y = "CurrentLocation"
              j = O
              G = "GetAttribute"
              G = g[G]
              G = G(g, y)
              g = "Temple of Time"
              W = G==g
              N = W
              if W then _pc = 1693 else _pc = 455 end
            elseif _pc == 1783 then
              y = 32852.83203125
              j = "Remotes"
              N = B[D[13]]
              g = "Vector3"
              z = N[j]
              N = "CommF_"
              p = z[N]
              N = "requestEntrance"
              W = b[g]
              g = "new"
              G = 126.9759979248
              j = W[g]
              g = 923.21301269531
              z = "InvokeServer"
              z = p[z]
              W = {j(g, G, y)}
              z = z(p, N, K(W))
              _pc = 290
            end
          end
        end
      end
    else
      if _pc < 2401 then
        if _pc < 2088 then
          if _pc < 1876 then
            if _pc == 1790 then
              _pc = 2949
            elseif _pc == 1797 then
              Z = w[1]
              H = not Z
              E = H
              if H then _pc = 485 else _pc = 2281 end
            elseif _pc == 1804 then
              O = z
              if p then _pc = 1893 else _pc = 1730 end
            elseif _pc == 1822 then
              N = B[D[13]]
              j = "MapStash"
              z = N[j]
              N = "Temple of Time"
              p = z[N]
              z = "Parent"
              W = "workspace"
              j = b[W]
              W = "Map"
              N = j[W]
              p[z] = N
              _pc = 926
            elseif _pc == 1844 then
              N = "GetAttribute"
              z = B[D[5]]
              N = z[N]
              j = "IslandRaiding"
              N = N(z, j)
              z = false
              h = N==z
              n = h
              _pc = 844
            elseif _pc == 1859 then
              J = O
              W = "CheckItemPlayer"
              j = b[W]
              g = "Portal-Portal"
              W = j(g)
              j = "Level"
              N = W[j]
              j = "Value"
              z = N[j]
              N = 200
              h = z>=N
              n = h
              if h then _pc = 1844 else _pc = 844 end
            elseif _pc == 1867 then
              _pc = 3335
            end
          else
            if _pc == 1876 then
              h = "Temple of Time"
              p = u~=h
              if p then _pc = 222 else _pc = 326 end
            elseif _pc == 1893 then
              _pc = 2949
            elseif _pc == 1927 then
              g = B[D[3]]
              W = not g
              N = W
              _pc = 521
            elseif _pc == 1947 then
              n = "task"
              u = b[n]
              n = "wait"
              p = u[n]
              n = .2
              h = "Main"
              u = p(n)
              J = B[D[7]]
              n = J[h]
              J = "Gateway"
              u = n[J]
              n = "Visible"
              p = u[n]
              if p then _pc = 2357 else _pc = 3209 end
            elseif _pc == 1954 then
              n = true
              p = B[D[9]]
              J = "C"
              h = false
              N = "game"
              u = "SendKeyEvent"
              z = b[N]
              u = p[u]
              N = "game"
              u = u(p, n, J, h, z)
              J = "C"
              n = .1
              u = "wait"
              p = b[u]
              u = p(n)
              n = false
              p = B[D[9]]
              u = "SendKeyEvent"
              h = false
              u = p[u]
              z = b[N]
              u = u(p, n, J, h, z)
              _pc = 3441
            elseif _pc == 2059 then
              p = B[i]
              u = "Cancel"
              u = p[u]
              u = u(p)
              _pc = 1947
            elseif _pc == 2086 then
              h = "Gomap"
              p = b[h]
              z = "Submerged Island"
              h = p(Q)
              p = h==z
              if p then _pc = 2922 else _pc = 2419 end
            end
          end
        else
          if _pc < 2257 then
            if _pc == 2088 then
              u = "CFrame"
              p = B[D[1]]
              N = "Vector3"
              z = "CFrame"
              h = B[D[1]]
              J = h[z]
              z = b[N]
              j = 50
              N = "new"
              W = 0
              h = z[N]
              N = 0
              z = h(N, j, W)
              n = J+z
              p[u] = n
              _pc = 2762
            elseif _pc == 2094 then
              j = "Remotes"
              N = B[D[13]]
              z = N[j]
              j = "Teleport"
              N = "CommF_"
              W = "Workspace"
              p = z[N]
              N = "RaceV4Progress"
              z = "InvokeServer"
              z = p[z]
              z = z(p, N, j)
              j = "game"
              N = b[j]
              j = "GetService"
              j = N[j]
              j = j(N, W)
              N = "Map"
              z = j[N]
              N = "FindFirstChild"
              j = "Temple of Time"
              N = z[N]
              N = N(z, j)
              p = not N
              if p then _pc = 1822 else _pc = 926 end
            elseif _pc == 2127 then
              z = "Cursed Ship"
              p = h==z
              if p then _pc = 2394 else _pc = 33 end
            elseif _pc == 2147 then
              f = "Health"
              Q = B[D[2]]
              a = Q[f]
              Q = 0
              i = a<=Q
              H = i
              _pc = 2246
            elseif _pc == 2149 then
              z = n
              N = O
              if n then _pc = 125 else _pc = 1358 end
            elseif _pc == 2185 then
              N = "task"
              g = 106.22871398926
              W = "CFrame"
              z = b[N]
              N = "wait"
              p = z[N]
              N = .3
              z = p(N)
              G = -123.2681350708
              p = B[D[11]]
              y = -123
              j = b[W]
              W = "new"
              N = j[W]
              W = -6498.7036132813
              j = {N(W, g, G)}
              z = p(K(j))
              g = "Vector3"
              G = 106
              W = b[g]
              g = "new"
              j = W[g]
              g = -6498
              W = j(g, G, y)
              G = "Position"
              g = B[D[1]]
              j = g[G]
              N = W-j
              j = "Magnitude"
              z = N[j]
              N = 5
              p = z<=N
              if p then _pc = 1783 else _pc = 290 end
            elseif _pc == 2246 then
              E = H
              O = p
              _pc = 485
            end
          else
            if _pc == 2257 then
              O = u
              if p then _pc = 2059 else _pc = 2762 end
            elseif _pc == 2281 then
              a = B[D[1]]
              i = not a
              H = i
              p = O
              if i then _pc = 2246 else _pc = 2147 end
            elseif _pc == 2304 then
              p = z
              O = N
              _pc = 2774
            elseif _pc == 2343 then
              p = B[i]
              h = "Cancel"
              h = p[h]
              h = h(p)
              _pc = 2871
            elseif _pc == 2352 then
              p = "Position"
              H = Z[p]
              i = B[D[1]]
              a = "Position"
              p = i[a]
              E = H-p
              H = "Magnitude"
              O = E[H]
              E = B[D[2]]
              p = "Sit"
              H = O
              O = E[p]
              if O then _pc = 3403 else _pc = 218 end
            elseif _pc == 2357 then
              u = "firesignal"
              p = b[u]
              g = "Main"
              W = B[D[7]]
              j = W[g]
              W = "Gateway"
              N = j[W]
              j = "MainContent"
              z = N[j]
              N = "ScrollingFrame"
              h = z[N]
              J = h[Q]
              h = "MouseButton1Click"
              n = J[h]
              u = p(n)
              _pc = 2471
            elseif _pc == 2365 then
              p = B[i]
              z = "Cancel"
              z = p[z]
              z = z(p)
              _pc = 1099
            elseif _pc == 2394 then
              z = "Cancel"
              p = B[i]
              z = p[z]
              z = z(p)
              _pc = 2185
            end
          end
        end
      else
        if _pc < 3031 then
          if _pc < 2752 then
            if _pc == 2401 then
              O = u
              if p then _pc = 2088 else _pc = 1947 end
            elseif _pc == 2410 then
              p = z
              O = N
              _pc = 487
            elseif _pc == 2419 then
              z = "Underwater City"
              p = h==z
              if p then _pc = 2365 else _pc = 2127 end
            elseif _pc == 2471 then
              h = "_G"
              u = O
              J = b[h]
              h = "StopTween"
              n = J[h]
              p = n
              if n then _pc = 2401 else _pc = 3418 end
            elseif _pc == 2515 then
              l = "Position"
              C = "Position"
              S = n[l]
              M = B[D[1]]
              l = M[C]
              d = S-l
              S = "Magnitude"
              A = d[S]
              d = 600
              y = A>=d
              g = y
              _pc = 979
            elseif _pc == 2623 then
              O = g
              N = W
              _pc = 1434
            elseif _pc == 2724 then
              O = z
              if p then _pc = 3431 else _pc = 519 end
            end
          else
            if _pc == 2752 then
              p = n
              O = J
              _pc = 2401
            elseif _pc == 2762 then
              f = nil
              Q = nil
              _pc = 1867
            elseif _pc == 2774 then
              O = h
              if p then _pc = 2086 else _pc = 1371 end
            elseif _pc == 2871 then
              z = "task"
              h = b[z]
              z = "wait"
              p = h[z]
              z = .3
              g = "Position"
              h = p(z)
              p = B[D[11]]
              h = p(n)
              j = "Position"
              N = n[j]
              W = B[D[1]]
              j = W[g]
              z = N-j
              N = "Magnitude"
              h = z[N]
              z = 5
              p = h<=z
              if p then _pc = 1876 else _pc = 891 end
            elseif _pc == 2890 then
              l = "Position"
              S = Z[l]
              C = "Position"
              M = B[D[1]]
              G = O
              l = M[C]
              d = S-l
              S = "Magnitude"
              A = d[S]
              d = 600
              y = A>=d
              g = y
              if y then _pc = 2515 else _pc = 979 end
            elseif _pc == 2922 then
              z = "Cancel"
              p = B[i]
              z = p[z]
              z = z(p)
              _pc = 1730
            elseif _pc == 2937 then
              _pc = 960
            elseif _pc == 2949 then
              h = nil
              _pc = 1371
            end
          end
        else
          if _pc < 3335 then
            if _pc == 3031 then
              E = B[i]
              p = "Cancel"
              p = E[p]
              p = p(E)
              E = false
              Q = "BodyClip"
              B[D[3]] = E
              p = B[D[1]]
              a = "FindFirstChild"
              a = p[a]
              a = a(p, Q)
              p = "HRPBodyClip"
              b[p] = a
              Q = "HRPBodyClip"
              p = b[Q]
              if p then _pc = 507 else _pc = 3353 end
            elseif _pc == 3064 then
              N = B[D[13]]
              j = "Modules"
              z = N[j]
              N = "Net"
              p = z[N]
              N = "RF/SubmarineWorkerSpeak"
              z = "FindFirstChild"
              z = p[z]
              z = z(p, N)
              p = "InvokeServer"
              p = z[p]
              N = "TravelToSubmergedIsland"
              p = p(z, N)
              _pc = 593
            elseif _pc == 3147 then
              g = "Position"
              W = B[D[1]]
              j = W[g]
              J = O
              N = f-j
              W = "_G"
              j = "Magnitude"
              z = N[j]
              j = b[W]
              W = "DistancePortalTp"
              N = j[W]
              h = z>=N
              n = h
              if h then _pc = 554 else _pc = 561 end
            elseif _pc == 3209 then
              u = "FindFirstChild"
              p = B[D[8]]
              u = p[u]
              n = "Portal-Portal"
              u = u(p, n)
              if u then _pc = 1954 else _pc = 1478 end
            elseif _pc == 3244 then
              N = "task"
              z = b[N]
              N = "wait"
              p = z[N]
              N = 1.1
              z = p(N)
              z = O
              W = "_G"
              j = b[W]
              W = "StopTween"
              N = j[W]
              p = N
              if N then _pc = 2724 else _pc = 1762 end
            elseif _pc == 3254 then
              p = B[D[6]]
              u = {p(Z)}
              Q = u[1]
              f = u[2]
              u = O
              p = Q
              if Q then _pc = 3147 else _pc = 2257 end
            elseif _pc == 3300 then
              j = O
              G = "GetAttribute"
              g = B[D[5]]
              G = g[G]
              y = "CurrentLocation"
              G = G(g, y)
              g = "Underwater City"
              W = G==g
              N = W
              if W then _pc = 521 else _pc = 1927 end
            end
          else
            if _pc == 3335 then
              p = B[D[10]]
              u = {p(Z)}
              f = u[2]
              Q = u[1]
              u = "ExitMap"
              p = b[u]
              h = {p(Q)}
              n = h[2]
              J = h[3]
              u = h[1]
              h = O
              p = u
              if u then _pc = 2149 else _pc = 1750 end
            elseif _pc == 3353 then
              return
            elseif _pc == 3354 then
              f = 100000
              i = "Instance"
              p = b[i]
              i = "new"
              E = p[i]
              i = "BodyVelocity"
              p = E(i)
              i = "BodyClip"
              E = "Name"
              Q = "Vector3"
              p[E] = i
              a = b[Q]
              E = "MaxForce"
              u = 100000
              Q = "new"
              i = a[Q]
              Q = 100000
              a = i(Q, f, u)
              Q = "Vector3"
              p[E] = a
              E = "Velocity"
              a = b[Q]
              Q = "new"
              i = a[Q]
              Q = 0
              u = 0
              f = 0
              a = i(Q, f, u)
              p[E] = a
              E = "Parent"
              i = B[D[1]]
              p[E] = i
              p = nil
              _pc = 2937
            elseif _pc == 3403 then
              p = false
              O = B[D[2]]
              E = "Sit"
              O[E] = p
              _pc = 218
            elseif _pc == 3418 then
              g = "Position"
              W = B[D[1]]
              j = W[g]
              J = O
              N = f-j
              j = "Magnitude"
              W = "_G"
              z = N[j]
              j = b[W]
              W = "DistancePortalTp"
              N = j[W]
              h = z<N
              n = h
              if h then _pc = 2752 else _pc = 276 end
            elseif _pc == 3431 then
              _pc = 2949
            elseif _pc == 3441 then
              _pc = 2471
            elseif _pc == 3444 then
              O = z
              if p then _pc = 1790 else _pc = 1099 end
            end
          end
        end
      end
    end
  end
end

_FNS[19] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 1834
  while _pc do
    if _pc == 1396 then
      return
    elseif _pc == 1834 then
      H = w[2]
      a = 2
      Z = w[1]
      p = "task"
      E = b[p]
      p = "wait"
      O = E[p]
      i = O
      p = Z or a
      E = O(p)
      a = "Check"
      p = O
      i = b[a]
      E = i
      if i then _pc = 2199 else _pc = 2803 end
    elseif _pc == 2073 then
      f = "os"
      E = {}
      H = nil
      i = U()
      p = U()
      B[p] = E
      E = ""
      B[i] = E
      Z = nil
      Q = b[f]
      f = "date"
      a = Q[f]
      f = "!*t"
      Q = a(f)
      a = "hour"
      E = Q[a]
      a = U()
      B[a] = E
      Q = "TPReturner"
      E = _C(234, {i, p, a, D[1]})
      b[Q] = E
      i = k(i)
      Q = "Teleport"
      a = k(a)
      E = _C(235, {})
      b[Q] = E
      p = k(p)
      Q = "Teleport"
      E = b[Q]
      Q = E()
      return
    elseif _pc == 2199 then
      i = H()
      E = i
      _pc = 2803
    elseif _pc == 2803 then
      O = p
      if E then _pc = 1396 else _pc = 2073 end
    end
  end
end

_FNS[20] = function(w, D)
  local E, H, O, Z, p
  local _pc = 2079
  while _pc do
    if _pc == 778 then
      return
    elseif _pc == 2079 then
      H = "HasBuso"
      E = B[D[1]]
      Z = "FindFirstChild"
      Z = E[Z]
      Z = Z(E, H)
      O = not Z
      if O then _pc = 2229 else _pc = 778 end
    elseif _pc == 2229 then
      H = "game"
      Z = b[H]
      H = "GetService"
      p = "ReplicatedStorage"
      H = Z[H]
      H = H(Z, p)
      Z = "Remotes"
      E = H[Z]
      Z = "CommF_"
      O = E[Z]
      Z = "Buso"
      E = "InvokeServer"
      E = O[E]
      E = E(O, Z)
      _pc = 778
    end
  end
end

_FNS[21] = function(w, D)
  local E, H, O, Z
  local _pc = 3019
  while _pc do
    if _pc == 1034 then
      E = "_G"
      O = b[E]
      H = true
      E = "NotAutoEquip"
      O[E] = H
      E = "wait"
      O = b[E]
      H = .5
      E = O(H)
      E = "FindFirstChild"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z)
      O = "Parent"
      H = B[D[2]]
      E[O] = H
      H = .1
      E = "wait"
      O = b[E]
      E = O(H)
      E = "_G"
      O = b[E]
      H = false
      E = "NotAutoEquip"
      O[E] = H
      _pc = 3104
    elseif _pc == 3019 then
      Z = w[1]
      E = "FindFirstChild"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z)
      if E then _pc = 1034 else _pc = 3104 end
    elseif _pc == 3104 then
      E = {}
      Z = nil
      return K(E)
    end
  end
end

_FNS[22] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 2905
  while _pc do
    if _pc == 810 then
      _pc = 2653
    elseif _pc == 2653 then
      Z = nil
      return
    elseif _pc == 2905 then
      Z = w[1]
      p = "_G"
      H = b[p]
      p = "NotAutoEquip"
      E = H[p]
      O = not E
      if O then _pc = 3387 else _pc = 2653 end
    elseif _pc == 3387 then
      O = B[D[1]]
      E = "FindFirstChild"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 3464 else _pc = 810 end
    elseif _pc == 3464 then
      H = "wait"
      O = B[D[1]]
      E = "FindFirstChild"
      p = .1
      E = O[E]
      E = E(O, Z)
      O = "Tool"
      i = "Tool"
      b[O] = E
      O = b[H]
      H = O(p)
      H = "EquipTool"
      O = B[D[2]]
      H = O[H]
      p = b[i]
      H = H(O, p)
      _pc = 810
    end
  end
end

_FNS[23] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 965
  while _pc do
    if _pc < 1700 then
      if _pc == 136 then
        g = "Value"
        W = f[g]
        g = 1
        j = W>=g
        z = j
        _pc = 2080
      elseif _pc == 368 then
        O = B[D[1]]
        E = "GetItems"
        i = "QUANTITY"
        p = B[D[2]]
        H = p[i]
        E = O[E]
        E = E(O, H)
        H = E
        E = "pairs"
        O = b[E]
        a = {O(H)}
        p = a[2]
        i = a[3]
        E = a[1]
        a = E
        _pc = 1918
      elseif _pc == 500 then
        if n then _pc = 1071 else _pc = 2753 end
      elseif _pc == 634 then
        O = false
        return K({O})
      elseif _pc == 965 then
        E = B[D[1]]
        Z = w[1]
        H = "IsInitialized"
        O = E[H]
        if O then _pc = 368 else _pc = 634 end
      elseif _pc == 1071 then
        O = true
        return K({O})
      elseif _pc == 1492 then
        H = nil
        _pc = 634
      end
    else
      if _pc == 1700 then
        n = "getDataFromId"
        u = B[D[3]]
        Q = i
        O = u[n]
        J = "ItemId"
        n = f[J]
        u = O(n)
        O = "unwrap"
        O = u[O]
        O = O(u)
        u = O
        n = u
        if u then _pc = 2432 else _pc = 500 end
      elseif _pc == 1918 then
        i, f = a(p, i)
        if i then _pc = 1700 else _pc = 1492 end
      elseif _pc == 2080 then
        J = z
        O = N
        _pc = 3237
      elseif _pc == 2376 then
        N = O
        g = "StorageKey"
        W = u[g]
        j = W==Z
        z = j
        if j then _pc = 136 else _pc = 2080 end
      elseif _pc == 2432 then
        h = O
        j = "Type"
        N = u[j]
        j = "Moveset"
        z = N==j
        J = z
        if z then _pc = 2376 else _pc = 3237 end
      elseif _pc == 2753 then
        Q = nil
        u = nil
        f = nil
        _pc = 1918
      elseif _pc == 3237 then
        O = h
        n = J
        _pc = 500
      end
    end
  end
end

_FNS[24] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 3239
  while _pc do
    if _pc == 83 then
      i, f = a(p, i)
      if i then _pc = 259 else _pc = 558 end
    elseif _pc == 259 then
      Q = i
      u = "pcall"
      O = U()
      B[O] = f
      f = O
      Q = nil
      O = b[u]
      n = _C(236, {f, D[1];H})
      f = k(f)
      u = O(n)
      _pc = 83
    elseif _pc == 558 then
      O = B[H]
      return K({O})
    elseif _pc == 3239 then
      J = "SanguineArt"
      f = "ElectricClaw"
      u = "DragonTalon"
      a = "DeathStep"
      Q = "SharkmanKarate"
      p = "DragonClaw"
      Z = "FishmanKarate"
      n = "Godhuman"
      E = "BlackLeg"
      i = "Superhuman"
      H = "Electro"
      O = {E;Z;H, p, i;a;Q;f;u, n;J}
      Z = O
      H = U()
      O = {}
      E = "ipairs"
      B[H] = O
      O = b[E]
      a = {O(Z)}
      p = a[2]
      E = a[1]
      i = a[3]
      a = E
      _pc = 83
    end
  end
end

_FNS[25] = function(w, D)
  local E, H, O, Z, i, p
  i = "GetMeleeList"
  Z = w[1]
  p = "table"
  H = b[p]
  p = "find"
  E = H[p]
  p = b[i]
  i = p()
  H = E(i, Z)
  E = nil
  O = H~=E
  return K({O})
end

_FNS[26] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 3163
  while _pc do
    if _pc < 2113 then
      if _pc == 106 then
        O = B[D[1]]
        i = "QUANTITY"
        p = B[D[2]]
        H = p[i]
        E = "GetItems"
        E = O[E]
        E = E(O, H)
        H = E
        E = "pairs"
        O = b[E]
        a = {O(H)}
        E = a[1]
        i = a[3]
        p = a[2]
        a = E
        _pc = 1669
      elseif _pc == 273 then
        f = nil
        u = nil
        Q = nil
        _pc = 1669
      elseif _pc == 288 then
        O = h
        n = J
        _pc = 2654
      elseif _pc == 347 then
        H = nil
        _pc = 3427
      elseif _pc == 501 then
        g = "StorageKey"
        W = u[g]
        j = W==Z
        N = O
        z = j
        if j then _pc = 2113 else _pc = 1995 end
      elseif _pc == 1669 then
        i, f = a(p, i)
        if i then _pc = 2710 else _pc = 347 end
      elseif _pc == 1995 then
        J = z
        O = N
        _pc = 288
      end
    else
      if _pc == 2113 then
        W = "Value"
        j = f[W]
        z = j
        _pc = 1995
      elseif _pc == 2517 then
        j = "Type"
        N = u[j]
        h = O
        j = "Material"
        z = N==j
        J = z
        if z then _pc = 501 else _pc = 288 end
      elseif _pc == 2654 then
        if n then _pc = 3252 else _pc = 273 end
      elseif _pc == 2710 then
        n = "getDataFromId"
        Q = i
        u = B[D[3]]
        J = "ItemId"
        O = u[n]
        n = f[J]
        u = O(n)
        O = "unwrap"
        O = u[O]
        O = O(u)
        u = O
        n = u
        if u then _pc = 2517 else _pc = 2654 end
      elseif _pc == 3163 then
        H = "IsInitialized"
        E = B[D[1]]
        O = E[H]
        Z = w[1]
        if O then _pc = 106 else _pc = 3427 end
      elseif _pc == 3252 then
        n = "Value"
        O = f[n]
        return K({O})
      elseif _pc == 3427 then
        O = 0
        return K({O})
      end
    end
  end
end

_FNS[27] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 2117
  while _pc do
    if _pc < 1245 then
      if _pc < 878 then
        if _pc == 15 then
          O = false
          return K({O})
        elseif _pc == 248 then
          O = false
          return K({O})
        elseif _pc == 254 then
          u = "topQ"
          f = b[u]
          Q = not f
          a = Q
          _pc = 878
        elseif _pc == 278 then
          f = O
          n = "topQ"
          u = b[n]
          Q = u
          if u then _pc = 1735 else _pc = 2260 end
        elseif _pc == 551 then
          p = "QuestWindow"
          i = "Windowq"
          H = "Areaq"
          O = b[H]
          H = "FindFirstChild"
          H = O[H]
          H = H(O, p)
          O = "Windowq"
          b[O] = H
          p = b[i]
          O = not p
          if O then _pc = 248 else _pc = 1314 end
        end
      else
        if _pc == 878 then
          if a then _pc = 15 else _pc = 1996 end
        elseif _pc == 1027 then
          O = f
          a = Q
          if Q then _pc = 1983 else _pc = 278 end
        elseif _pc == 1112 then
          O = false
          return K({O})
        elseif _pc == 1198 then
          n = "Windowq"
          Q = O
          u = b[n]
          n = "Content"
          f = u[n]
          u = "FindFirstChild"
          n = "TopFrame"
          u = f[u]
          u = u(f, n)
          a = u
          if u then _pc = 2387 else _pc = 1245 end
        elseif _pc == 1227 then
          O = "topQ"
          b[O] = i
          u = "titQ"
          f = b[u]
          Q = not f
          a = Q
          if Q then _pc = 254 else _pc = 878 end
        end
      end
    else
      if _pc < 1735 then
        if _pc == 1245 then
          i = a
          O = Q
          _pc = 1227
        elseif _pc == 1314 then
          i = "Title_1"
          p = "Windowq"
          Q = "Windowq"
          O = b[p]
          p = "FindFirstChild"
          p = O[p]
          p = p(O, i)
          O = "titQ"
          f = "Content"
          b[O] = p
          a = b[Q]
          Q = "FindFirstChild"
          Q = a[Q]
          Q = Q(a, f)
          i = Q
          if Q then _pc = 1198 else _pc = 1227 end
        elseif _pc == 1350 then
          O = false
          return K({O})
        elseif _pc == 1390 then
          J = "titQ"
          n = b[J]
          J = "Text"
          u = n[J]
          n = "find"
          n = u[n]
          n = n(u, Z)
          Q = n
          _pc = 1027
        elseif _pc == 1654 then
          O = true
          return K({O})
        end
      else
        if _pc == 1735 then
          J = "topQ"
          n = b[J]
          J = "Text"
          u = n[J]
          n = "find"
          n = u[n]
          n = n(u, Z)
          Q = n
          _pc = 2260
        elseif _pc == 1983 then
          if a then _pc = 1654 else _pc = 1350 end
        elseif _pc == 1996 then
          n = "titQ"
          f = O
          u = b[n]
          Q = u
          if u then _pc = 1390 else _pc = 1027 end
        elseif _pc == 2117 then
          Z = w[1]
          i = "HUDRoot"
          p = B[D[1]]
          H = p[i]
          p = "Root"
          E = H[p]
          p = "Areaq"
          H = "HUD"
          O = E[H]
          H = "CoreSafeArea"
          E = "FindFirstChild"
          E = O[E]
          E = E(O, H)
          O = "Areaq"
          b[O] = E
          H = b[p]
          O = not H
          if O then _pc = 1112 else _pc = 551 end
        elseif _pc == 2260 then
          O = f
          a = Q
          _pc = 1983
        elseif _pc == 2387 then
          J = "Windowq"
          n = b[J]
          J = "Content"
          u = n[J]
          n = "TopFrame"
          f = u[n]
          u = "FindFirstChild"
          n = "Task_1"
          u = f[u]
          u = u(f, n)
          a = u
          _pc = 1245
        end
      end
    end
  end
end

_FNS[28] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2579
  while _pc do
    if _pc < 1293 then
      if _pc < 527 then
        if _pc == 46 then
          h = "Name"
          J = "table"
          n = b[J]
          J = "find"
          a = i
          u = n[J]
          J = Q[h]
          n = u(Z, J)
          f = n
          if n then _pc = 2106 else _pc = 731 end
        elseif _pc == 110 then
          J = "table"
          n = b[J]
          J = "find"
          u = n[J]
          h = "Name"
          a = p
          J = Q[h]
          n = u(Z, J)
          f = n
          if n then _pc = 319 else _pc = 1547 end
        elseif _pc == 138 then
          a = nil
          Q = nil
          _pc = 776
        elseif _pc == 319 then
          n = O
          J = "FindFirstChild"
          J = Q[J]
          h = "Humanoid"
          J = J(Q, h)
          u = J
          if J then _pc = 1967 else _pc = 1367 end
        elseif _pc == 458 then
          z = "FindFirstChild"
          N = "HumanoidRootPart"
          h = O
          z = Q[z]
          z = z(Q, N)
          J = z
          if z then _pc = 1981 else _pc = 1293 end
        end
      else
        if _pc == 527 then
          p, Q = i(H, p)
          if p then _pc = 110 else _pc = 998 end
        elseif _pc == 636 then
          O = nil
          return K({O})
        elseif _pc == 731 then
          if f then _pc = 1349 else _pc = 138 end
        elseif _pc == 776 then
          i, Q = H(p, i)
          if i then _pc = 46 else _pc = 636 end
        elseif _pc == 998 then
          H = "ipairs"
          O = b[H]
          a = B[D[2]]
          f = "GetChildren"
          f = a[f]
          Q = {f(a)}
          a = {O(K(Q))}
          p = a[2]
          i = a[3]
          H = a[1]
          _pc = 776
        elseif _pc == 1248 then
          return K({Q})
        end
      end
    else
      if _pc < 1967 then
        if _pc == 1293 then
          O = h
          u = J
          _pc = 2658
        elseif _pc == 1349 then
          return K({Q})
        elseif _pc == 1366 then
          Q = nil
          a = nil
          _pc = 527
        elseif _pc == 1367 then
          O = n
          f = u
          _pc = 1547
        elseif _pc == 1531 then
          O = h
          u = J
          _pc = 1367
        elseif _pc == 1547 then
          if f then _pc = 1248 else _pc = 1366 end
        end
      else
        if _pc == 1967 then
          h = O
          N = "HumanoidRootPart"
          z = "FindFirstChild"
          z = Q[z]
          z = z(Q, N)
          J = z
          if z then _pc = 2909 else _pc = 1531 end
        elseif _pc == 1981 then
          W = "Humanoid"
          j = Q[W]
          W = "Health"
          N = j[W]
          j = 0
          z = N>j
          J = z
          _pc = 1293
        elseif _pc == 2106 then
          h = "Humanoid"
          J = "FindFirstChild"
          J = Q[J]
          J = J(Q, h)
          u = J
          n = O
          if J then _pc = 458 else _pc = 2658 end
        elseif _pc == 2579 then
          Z = w[1]
          E = "ipairs"
          Q = "GetChildren"
          O = b[E]
          i = B[D[1]]
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          p = i[3]
          H = i[2]
          E = i[1]
          i = E
          _pc = 527
        elseif _pc == 2658 then
          f = u
          O = n
          _pc = 731
        elseif _pc == 2909 then
          W = "Humanoid"
          j = Q[W]
          W = "Health"
          N = j[W]
          j = 0
          z = N>j
          J = z
          _pc = 1531
        end
      end
    end
  end
end

_FNS[29] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2572
  while _pc do
    if _pc < 1886 then
      if _pc < 1400 then
        if _pc == 271 then
          p, Q = i(H, p)
          if p then _pc = 2634 else _pc = 2548 end
        elseif _pc == 522 then
          n = O
          h = "Humanoid"
          J = "FindFirstChild"
          J = Q[J]
          J = J(Q, h)
          u = J
          if J then _pc = 937 else _pc = 2253 end
        elseif _pc == 814 then
          i, Q = H(p, i)
          if i then _pc = 1788 else _pc = 1870 end
        elseif _pc == 937 then
          h = O
          N = "HumanoidRootPart"
          z = "FindFirstChild"
          z = Q[z]
          z = z(Q, N)
          J = z
          if z then _pc = 1886 else _pc = 3089 end
        elseif _pc == 966 then
          O = h
          u = J
          _pc = 1419
        end
      else
        if _pc == 1400 then
          z = "FindFirstChild"
          z = Q[z]
          h = O
          N = "HumanoidRootPart"
          z = z(Q, N)
          J = z
          if z then _pc = 1407 else _pc = 966 end
        elseif _pc == 1407 then
          W = "Humanoid"
          j = Q[W]
          W = "Health"
          N = j[W]
          j = 0
          z = N>j
          J = z
          _pc = 966
        elseif _pc == 1419 then
          f = u
          O = n
          _pc = 2067
        elseif _pc == 1656 then
          Q = nil
          a = nil
          _pc = 814
        elseif _pc == 1788 then
          z = "Name"
          h = "table"
          J = b[h]
          a = i
          h = "find"
          n = J[h]
          h = Q[z]
          J = n(Z, h)
          u = not J
          f = u
          if u then _pc = 522 else _pc = 3168 end
        elseif _pc == 1870 then
          O = nil
          return K({O})
        end
      end
    else
      if _pc < 2548 then
        if _pc == 1886 then
          W = "Humanoid"
          j = Q[W]
          W = "Health"
          N = j[W]
          j = 0
          z = N>j
          J = z
          _pc = 3089
        elseif _pc == 1946 then
          return K({Q})
        elseif _pc == 2067 then
          if f then _pc = 3438 else _pc = 2247 end
        elseif _pc == 2247 then
          Q = nil
          a = nil
          _pc = 271
        elseif _pc == 2253 then
          f = u
          O = n
          _pc = 3168
        elseif _pc == 2462 then
          J = "FindFirstChild"
          n = O
          J = Q[J]
          h = "Humanoid"
          J = J(Q, h)
          u = J
          if J then _pc = 1400 else _pc = 1419 end
        end
      else
        if _pc == 2548 then
          H = "ipairs"
          O = b[H]
          f = "GetChildren"
          a = B[D[2]]
          f = a[f]
          Q = {f(a)}
          a = {O(K(Q))}
          i = a[3]
          H = a[1]
          p = a[2]
          _pc = 814
        elseif _pc == 2572 then
          Z = w[1]
          E = "ipairs"
          O = b[E]
          Q = "GetChildren"
          i = B[D[1]]
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          p = i[3]
          H = i[2]
          E = i[1]
          i = E
          _pc = 271
        elseif _pc == 2634 then
          h = "table"
          z = "Name"
          J = b[h]
          h = "find"
          a = p
          n = J[h]
          h = Q[z]
          J = n(Z, h)
          u = not J
          f = u
          if u then _pc = 2462 else _pc = 2067 end
        elseif _pc == 3089 then
          u = J
          O = h
          _pc = 2253
        elseif _pc == 3168 then
          if f then _pc = 1946 else _pc = 1656 end
        elseif _pc == 3438 then
          return K({Q})
        end
      end
    end
  end
end

_FNS[30] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 608
  while _pc do
    if _pc < 1599 then
      if _pc == 385 then
        f = "GetAttribute"
        f = Q[f]
        a = i
        u = "OriginalName"
        f = f(Q, u)
        O = f==Z
        if O then _pc = 1599 else _pc = 2825 end
      elseif _pc == 538 then
        a = nil
        Q = nil
        _pc = 2250
      elseif _pc == 608 then
        Z = w[1]
        E = "pairs"
        O = b[E]
        Q = "GetChildren"
        i = B[D[1]]
        Q = i[Q]
        a = {Q(i)}
        i = {O(K(a))}
        p = i[3]
        H = i[2]
        E = i[1]
        i = E
        _pc = 2250
      elseif _pc == 744 then
        i, Q = H(p, i)
        if i then _pc = 385 else _pc = 2150 end
      elseif _pc == 1234 then
        u = "OriginalName"
        a = p
        f = "GetAttribute"
        f = Q[f]
        f = f(Q, u)
        O = f==Z
        if O then _pc = 2264 else _pc = 538 end
      end
    else
      if _pc == 1599 then
        f = "Name"
        O = Q[f]
        return K({O})
      elseif _pc == 2150 then
        O = nil
        return K({O})
      elseif _pc == 2176 then
        f = "GetChildren"
        H = "pairs"
        O = b[H]
        a = B[D[2]]
        f = a[f]
        Q = {f(a)}
        a = {O(K(Q))}
        p = a[2]
        i = a[3]
        H = a[1]
        _pc = 744
      elseif _pc == 2250 then
        p, Q = i(H, p)
        if p then _pc = 1234 else _pc = 2176 end
      elseif _pc == 2264 then
        f = "Name"
        O = Q[f]
        return K({O})
      elseif _pc == 2825 then
        Q = nil
        a = nil
        _pc = 744
      end
    end
  end
end

_FNS[31] = function(w, D)
  local E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 906
  while _pc do
    if _pc < 906 then
      if _pc == 134 then
        E = u
        J = n
        p = E
        H = J
        _pc = 1615
      elseif _pc == 207 then
        p = "math"
        E = b[p]
        p = "huge"
        O = E[p]
        H = O
        _pc = 861
      elseif _pc == 351 then
        G = "Humanoid"
        g = u[G]
        G = "Health"
        W = g[G]
        g = 0
        j = W>g
        z = j
        _pc = 3302
      elseif _pc == 391 then
        N = O
        W = "HumanoidRootPart"
        j = "FindFirstChild"
        j = u[j]
        j = j(u, W)
        z = j
        if j then _pc = 351 else _pc = 3302 end
      elseif _pc == 592 then
        O = n
        if E then _pc = 711 else _pc = 1238 end
      elseif _pc == 693 then
        z = "FindFirstChild"
        z = u[z]
        h = O
        N = "Humanoid"
        z = z(u, N)
        J = z
        if z then _pc = 391 else _pc = 1592 end
      elseif _pc == 711 then
        z = "HumanoidRootPart"
        h = u[z]
        z = "Position"
        J = h[z]
        N = "Position"
        z = B[D[1]]
        h = z[N]
        n = J-h
        J = "Magnitude"
        E = n[J]
        n = E
        E = n<H
        if E then _pc = 134 else _pc = 1615 end
      elseif _pc == 861 then
        E = nil
        i = "pairs"
        n = "workspace"
        p = E
        E = b[i]
        u = b[n]
        n = "Enemies"
        f = u[n]
        n = "GetChildren"
        n = f[n]
        u = {n(f)}
        f = {E(K(u))}
        a = f[2]
        Q = f[3]
        i = f[1]
        _pc = 1413
      end
    else
      if _pc == 906 then
        H = w[2]
        O = not H
        Z = w[1]
        if O then _pc = 207 else _pc = 861 end
      elseif _pc == 1238 then
        u = nil
        f = nil
        _pc = 1413
      elseif _pc == 1413 then
        Q, u = i(a, Q)
        if Q then _pc = 3009 else _pc = 1480 end
      elseif _pc == 1480 then
        return K({p})
      elseif _pc == 1592 then
        O = h
        E = J
        _pc = 592
      elseif _pc == 1615 then
        n = nil
        _pc = 1238
      elseif _pc == 3009 then
        z = "table"
        f = Q
        h = b[z]
        N = "Name"
        n = O
        z = "find"
        J = h[z]
        z = u[N]
        h = J(Z, z)
        E = h
        if h then _pc = 693 else _pc = 592 end
      elseif _pc == 3302 then
        J = z
        O = N
        _pc = 1592
      end
    end
  end
end

_FNS[32] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 2771
  while _pc do
    if _pc == 699 then
      E = H
      _pc = 1568
    elseif _pc == 831 then
      E = "EquipWeapon"
      O = b[E]
      a = "_G"
      i = b[a]
      a = "SelectWeapon"
      p = i[a]
      E = O(p)
      E = "AutoHaki"
      O = b[E]
      E = O()
      O = B[D[1]]
      Q = "HumanoidRootPart"
      a = Z[Q]
      Q = "CFrame"
      i = a[Q]
      Q = "Pos"
      a = b[Q]
      p = i*a
      E = O(p)
      _pc = 3424
    elseif _pc == 1568 then
      if E then _pc = 831 else _pc = 3424 end
    elseif _pc == 2771 then
      Z = w[1]
      E = Z
      H = w[2]
      if Z then _pc = 699 else _pc = 1568 end
    elseif _pc == 3424 then
      H = nil
      E = {}
      Z = nil
      return K(E)
    end
  end
end

_FNS[33] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2974
  while _pc do
    if _pc < 2415 then
      if _pc == 195 then
        O = h
        n = J
        _pc = 2610
      elseif _pc == 817 then
        O = "FindFirstChild"
        E = "NotificationStack"
        O = H[O]
        O = O(H, E)
        p = O
        O = not p
        if O then _pc = 1312 else _pc = 2207 end
      elseif _pc == 1054 then
        f = nil
        u = nil
        _pc = 2557
      elseif _pc == 1312 then
        O = false
        return K({O})
      elseif _pc == 1324 then
        O = false
        return K({O})
      elseif _pc == 1784 then
        j = "TextTransparency"
        N = u[j]
        j = 1
        z = N<j
        J = z
        _pc = 195
      elseif _pc == 1807 then
        _pc = 1054
      elseif _pc == 2207 then
        E = "pairs"
        f = "GetDescendants"
        f = p[f]
        O = b[E]
        Q = {f(p)}
        f = {O(K(Q))}
        i = f[2]
        a = f[3]
        E = f[1]
        Q = E
        _pc = 2557
      end
    else
      if _pc == 2415 then
        O = true
        return K({O})
      elseif _pc == 2490 then
        h = O
        N = "Visible"
        z = u[N]
        J = z
        if z then _pc = 1784 else _pc = 195 end
      elseif _pc == 2557 then
        a, u = Q(i, a)
        if a then _pc = 3432 else _pc = 1324 end
      elseif _pc == 2610 then
        if n then _pc = 3304 else _pc = 1054 end
      elseif _pc == 2820 then
        O = false
        return K({O})
      elseif _pc == 2974 then
        Z = w[1]
        H = "Notifications"
        O = B[D[1]]
        E = "FindFirstChild"
        E = O[E]
        E = E(O, H)
        H = E
        O = not H
        if O then _pc = 2820 else _pc = 817 end
      elseif _pc == 3304 then
        J = "string"
        n = b[J]
        J = "find"
        O = n[J]
        N = true
        h = "Text"
        J = u[h]
        z = 1
        h = "lower"
        h = J[h]
        h = h(J)
        J = "lower"
        J = Z[J]
        J = J(Z)
        n = O(h, J, z, N)
        if n then _pc = 2415 else _pc = 1807 end
      elseif _pc == 3432 then
        h = "TextLabel"
        J = "IsA"
        f = a
        J = u[J]
        J = J(u, h)
        n = J
        if J then _pc = 2490 else _pc = 2610 end
      end
    end
  end
end

_FNS[34] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 1121
  while _pc do
    if _pc < 2063 then
      if _pc == 494 then
        O = false
        return K({O})
      elseif _pc == 1121 then
        E = "pairs"
        a = "GetChildren"
        O = b[E]
        p = B[D[1]]
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        Z = p[2]
        H = p[3]
        E = p[1]
        p = E
        _pc = 2234
      elseif _pc == 1346 then
        Q = "GetChildren"
        Z = "pairs"
        O = b[Z]
        i = B[D[2]]
        Q = i[Q]
        a = {Q(i)}
        i = {O(K(a))}
        H = i[2]
        Z = i[1]
        p = i[3]
        _pc = 2063
      elseif _pc == 1710 then
        i = nil
        a = nil
        _pc = 2234
      elseif _pc == 1796 then
        O = true
        return K({O})
      end
    else
      if _pc == 2063 then
        p, a = Z(H, p)
        if p then _pc = 2269 else _pc = 494 end
      elseif _pc == 2234 then
        H, a = p(Z, H)
        if H then _pc = 2362 else _pc = 1346 end
      elseif _pc == 2269 then
        f = "string"
        u = "Name"
        Q = b[f]
        f = "find"
        O = Q[f]
        f = a[u]
        u = "Fruit"
        i = p
        Q = O(f, u)
        if Q then _pc = 1796 else _pc = 2967 end
      elseif _pc == 2362 then
        i = H
        f = "string"
        u = "Name"
        Q = b[f]
        f = "find"
        O = Q[f]
        f = a[u]
        u = "Fruit"
        Q = O(f, u)
        if Q then _pc = 3044 else _pc = 1710 end
      elseif _pc == 2967 then
        a = nil
        i = nil
        _pc = 2063
      elseif _pc == 3044 then
        O = true
        return K({O})
      end
    end
  end
end

_FNS[35] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 889
  while _pc do
    if _pc < 2130 then
      if _pc == 174 then
        a = nil
        Q = nil
        _pc = 1421
      elseif _pc == 194 then
        if f then _pc = 2790 else _pc = 1861 end
      elseif _pc == 348 then
        E = {}
        Z = nil
        return K(E)
      elseif _pc == 889 then
        Z = w[1]
        Q = "workspace"
        E = "pairs"
        O = b[E]
        a = b[Q]
        Q = "NPCs"
        i = a[Q]
        Q = "GetChildren"
        Q = i[Q]
        a = {Q(i)}
        i = {O(K(a))}
        H = i[2]
        p = i[3]
        E = i[1]
        i = E
        _pc = 2341
      elseif _pc == 1122 then
        h = "Name"
        J = "table"
        a = i
        n = b[J]
        J = "find"
        u = n[J]
        J = Q[h]
        n = u(Z, J)
        f = n
        if n then _pc = 2209 else _pc = 2130 end
      elseif _pc == 1421 then
        i, Q = H(p, i)
        if i then _pc = 1122 else _pc = 348 end
      elseif _pc == 1861 then
        a = nil
        Q = nil
        _pc = 2341
      end
    else
      if _pc == 2130 then
        if f then _pc = 3159 else _pc = 174 end
      elseif _pc == 2209 then
        u = "FindFirstChild"
        u = Q[u]
        n = "HumanoidRootPart"
        u = u(Q, n)
        f = u
        _pc = 2130
      elseif _pc == 2249 then
        a = p
        J = "table"
        h = "Name"
        n = b[J]
        J = "find"
        u = n[J]
        J = Q[h]
        n = u(Z, J)
        f = n
        if n then _pc = 2388 else _pc = 194 end
      elseif _pc == 2341 then
        p, Q = i(H, p)
        if p then _pc = 2249 else _pc = 2932 end
      elseif _pc == 2388 then
        n = "HumanoidRootPart"
        u = "FindFirstChild"
        u = Q[u]
        u = u(Q, n)
        f = u
        _pc = 194
      elseif _pc == 2790 then
        return K({Q})
      elseif _pc == 2932 then
        H = "pairs"
        O = b[H]
        f = "NPCs"
        Q = B[D[1]]
        a = Q[f]
        f = "GetChildren"
        f = a[f]
        Q = {f(a)}
        a = {O(K(Q))}
        H = a[1]
        p = a[2]
        i = a[3]
        _pc = 1421
      elseif _pc == 3159 then
        return K({Q})
      end
    end
  end
end

_FNS[36] = function(w, D)
  local E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 994
  while _pc do
    if _pc < 1514 then
      if _pc < 994 then
        if _pc == 19 then
          O = B[D[1]]
          a = "QUANTITY"
          i = B[D[2]]
          E = "GetItems"
          p = i[a]
          E = O[E]
          E = E(O, p)
          p = E
          E = "pairs"
          O = b[E]
          Q = {O(p)}
          a = Q[3]
          E = Q[1]
          i = Q[2]
          Q = E
          _pc = 3334
        elseif _pc == 712 then
          h = "StorageKey"
          O = n[h]
          return K({O})
        elseif _pc == 808 then
          J = h
          O = z
          _pc = 2859
        elseif _pc == 884 then
          p = nil
          _pc = 1364
        end
      else
        if _pc == 994 then
          p = "IsInitialized"
          E = B[D[1]]
          O = E[p]
          Z = w[1]
          H = w[2]
          if O then _pc = 19 else _pc = 1364 end
        elseif _pc == 1015 then
          g = "StorageKey"
          j = O
          W = n[g]
          N = W
          if W then _pc = 3229 else _pc = 1565 end
        elseif _pc == 1074 then
          N = "LEGACY_BELI_ITEMS"
          z = B[D[4]]
          h = z[N]
          N = "StorageKey"
          z = n[N]
          J = h[z]
          h = "Price"
          O = J[h]
          J = O
          z = J>=Z
          h = z
          if z then _pc = 3350 else _pc = 2313 end
        elseif _pc == 1184 then
          J = nil
          _pc = 2817
        elseif _pc == 1364 then
          O = nil
          return K({O})
        end
      end
    else
      if _pc < 2817 then
        if _pc == 1514 then
          z = O
          W = "Type"
          j = n[W]
          W = "PhysicalMoveset"
          N = j==W
          h = N
          if N then _pc = 1015 else _pc = 808 end
        elseif _pc == 1549 then
          J = "getDataFromId"
          f = a
          h = "ItemId"
          n = B[D[3]]
          O = n[J]
          J = u[h]
          n = O(J)
          O = "unwrap"
          O = n[O]
          O = O(n)
          n = O
          J = n
          if n then _pc = 1514 else _pc = 2859 end
        elseif _pc == 1565 then
          O = j
          h = N
          _pc = 808
        elseif _pc == 2313 then
          if h then _pc = 712 else _pc = 1184 end
        end
      else
        if _pc == 2817 then
          f = nil
          u = nil
          n = nil
          _pc = 3334
        elseif _pc == 2859 then
          if J then _pc = 1074 else _pc = 2817 end
        elseif _pc == 3229 then
          G = "Value"
          g = u[G]
          G = 1
          W = g>=G
          N = W
          _pc = 1565
        elseif _pc == 3334 then
          a, u = Q(i, a)
          if a then _pc = 1549 else _pc = 884 end
        elseif _pc == 3350 then
          z = J<=H
          h = z
          _pc = 2313
        end
      end
    end
  end
end

_FNS[37] = function(w, D)
  local E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 2505
  while _pc do
    if _pc < 2131 then
      if _pc == 189 then
        h = O
        j = "Type"
        N = u[j]
        j = "PhysicalMoveset"
        z = N==j
        J = z
        if z then _pc = 1249 else _pc = 3330 end
      elseif _pc == 196 then
        u = B[D[3]]
        J = "ItemId"
        n = "getDataFromId"
        Q = i
        O = u[n]
        n = f[J]
        u = O(n)
        O = "unwrap"
        O = u[O]
        O = O(u)
        u = O
        n = u
        if u then _pc = 189 else _pc = 302 end
      elseif _pc == 302 then
        if n then _pc = 815 else _pc = 1699 end
      elseif _pc == 490 then
        i, f = a(p, i)
        if i then _pc = 196 else _pc = 2131 end
      elseif _pc == 815 then
        n = "StorageKey"
        O = u[n]
        return K({O})
      elseif _pc == 1249 then
        N = O
        g = "table"
        W = b[g]
        G = "StorageKey"
        g = "find"
        j = W[g]
        g = u[G]
        W = j(Z, g)
        z = W
        if W then _pc = 2143 else _pc = 2225 end
      elseif _pc == 1699 then
        Q = nil
        u = nil
        f = nil
        _pc = 490
      end
    else
      if _pc == 2131 then
        H = nil
        _pc = 2970
      elseif _pc == 2143 then
        g = "Value"
        W = f[g]
        g = 1
        j = W>=g
        z = j
        _pc = 2225
      elseif _pc == 2225 then
        O = N
        J = z
        _pc = 3330
      elseif _pc == 2300 then
        E = "GetItems"
        i = "QUANTITY"
        O = B[D[1]]
        p = B[D[2]]
        H = p[i]
        E = O[E]
        E = E(O, H)
        H = E
        E = "pairs"
        O = b[E]
        a = {O(H)}
        i = a[3]
        p = a[2]
        E = a[1]
        a = E
        _pc = 490
      elseif _pc == 2505 then
        Z = w[1]
        E = B[D[1]]
        H = "IsInitialized"
        O = E[H]
        if O then _pc = 2300 else _pc = 2970 end
      elseif _pc == 2970 then
        O = nil
        return K({O})
      elseif _pc == 3330 then
        O = h
        n = J
        _pc = 302
      end
    end
  end
end

_FNS[38] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 3324
  while _pc do
    if _pc < 1899 then
      if _pc == 363 then
        if f then _pc = 1613 else _pc = 1002 end
      elseif _pc == 369 then
        J = "ToolTip"
        n = Q[J]
        u = n==Z
        f = u
        _pc = 363
      elseif _pc == 484 then
        if f then _pc = 2532 else _pc = 2875 end
      elseif _pc == 1002 then
        Q = nil
        a = nil
        _pc = 2409
      elseif _pc == 1107 then
        p, Q = i(H, p)
        if p then _pc = 1899 else _pc = 1262 end
      elseif _pc == 1262 then
        f = "GetChildren"
        H = "pairs"
        O = b[H]
        a = B[D[2]]
        f = a[f]
        Q = {f(a)}
        a = {O(K(Q))}
        p = a[2]
        i = a[3]
        H = a[1]
        _pc = 2409
      elseif _pc == 1613 then
        f = "Name"
        O = Q[f]
        return K({O})
      end
    else
      if _pc == 1899 then
        u = "IsA"
        n = "Tool"
        u = Q[u]
        u = u(Q, n)
        a = p
        f = u
        if u then _pc = 3338 else _pc = 484 end
      elseif _pc == 2367 then
        Z = nil
        return
      elseif _pc == 2400 then
        a = i
        n = "Tool"
        u = "IsA"
        u = Q[u]
        u = u(Q, n)
        f = u
        if u then _pc = 369 else _pc = 363 end
      elseif _pc == 2409 then
        i, Q = H(p, i)
        if i then _pc = 2400 else _pc = 2367 end
      elseif _pc == 2532 then
        f = "Name"
        O = Q[f]
        return K({O})
      elseif _pc == 2875 then
        a = nil
        Q = nil
        _pc = 1107
      elseif _pc == 3324 then
        Q = "GetChildren"
        E = "pairs"
        O = b[E]
        Z = w[1]
        i = B[D[1]]
        Q = i[Q]
        a = {Q(i)}
        i = {O(K(a))}
        p = i[3]
        E = i[1]
        H = i[2]
        i = E
        _pc = 1107
      elseif _pc == 3338 then
        J = "ToolTip"
        n = Q[J]
        u = n==Z
        f = u
        _pc = 484
      end
    end
  end
end

_FNS[39] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 2391
  while _pc do
    if _pc < 1473 then
      if _pc == 339 then
        Q = "Name"
        O = a[Q]
        return K({O})
      elseif _pc == 372 then
        H, a = p(Z, H)
        if H then _pc = 1769 else _pc = 2030 end
      elseif _pc == 738 then
        Q = "Name"
        O = a[Q]
        return K({O})
      elseif _pc == 826 then
        a = nil
        i = nil
        _pc = 2538
      elseif _pc == 969 then
        if Q then _pc = 738 else _pc = 1682 end
      elseif _pc == 1220 then
        n = "ToolTip"
        u = a[n]
        n = "Gun"
        f = u==n
        Q = f
        _pc = 969
      elseif _pc == 1322 then
        if Q then _pc = 339 else _pc = 826 end
      end
    else
      if _pc == 1473 then
        u = "Tool"
        f = "IsA"
        f = a[f]
        f = f(a, u)
        i = p
        Q = f
        if f then _pc = 2068 else _pc = 1322 end
      elseif _pc == 1682 then
        a = nil
        i = nil
        _pc = 372
      elseif _pc == 1769 then
        f = "IsA"
        u = "Tool"
        i = H
        f = a[f]
        f = f(a, u)
        Q = f
        if f then _pc = 1220 else _pc = 969 end
      elseif _pc == 2030 then
        Z = "pairs"
        O = b[Z]
        i = B[D[2]]
        Q = "GetChildren"
        Q = i[Q]
        a = {Q(i)}
        i = {O(K(a))}
        Z = i[1]
        H = i[2]
        p = i[3]
        _pc = 2538
      elseif _pc == 2068 then
        n = "ToolTip"
        u = a[n]
        n = "Gun"
        f = u==n
        Q = f
        _pc = 1322
      elseif _pc == 2391 then
        E = "pairs"
        O = b[E]
        a = "GetChildren"
        p = B[D[1]]
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        H = p[3]
        E = p[1]
        Z = p[2]
        p = E
        _pc = 372
      elseif _pc == 2538 then
        p, a = Z(H, p)
        if p then _pc = 1473 else _pc = 3155 end
      elseif _pc == 3155 then
        return
      end
    end
  end
end

_FNS[40] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 7
  while _pc do
    if _pc == 7 then
      E = "GetGun"
      O = b[E]
      E = O()
      O = "UseGun"
      b[O] = E
      H = "UseGun"
      Z = b[H]
      O = not Z
      if O then _pc = 2288 else _pc = 1289 end
    elseif _pc == 1114 then
      p = "UseGun"
      Z = "EquipWeapon"
      O = b[Z]
      H = b[p]
      Z = O(H)
      _pc = 2939
    elseif _pc == 1289 then
      Z = B[D[1]]
      H = "FindFirstChild"
      i = "UseGun"
      H = Z[H]
      p = b[i]
      H = H(Z, p)
      O = not H
      if O then _pc = 1114 else _pc = 2939 end
    elseif _pc == 2288 then
      return
    elseif _pc == 2939 then
      return
    end
  end
end

_FNS[41] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  a = "ReplicatedStorage"
  H = w[2]
  i = "game"
  Z = w[1]
  u = "game"
  p = b[i]
  i = "GetService"
  i = p[i]
  Q = true
  i = i(p, a)
  p = "Modules"
  E = i[p]
  p = "Net"
  O = E[p]
  E = "FindFirstChild"
  E = O[E]
  p = "RE/ShootGunEvent"
  E = E(O, p)
  O = "FireServer"
  p = {H}
  a = 0
  O = E[O]
  O = O(E, Z, p)
  p = 0
  O = B[D[1]]
  i = 0
  f = b[u]
  Z = nil
  E = "SendMouseButtonEvent"
  u = 1
  E = O[E]
  E = E(O, p, i, a, Q, f, u)
  E = "wait"
  i = 0
  p = .05
  O = b[E]
  E = O(p)
  O = B[D[1]]
  u = "game"
  a = 0
  Q = false
  H = nil
  p = 0
  f = b[u]
  E = "SendMouseButtonEvent"
  E = O[E]
  u = 1
  E = E(O, p, i, a, Q, f, u)
  return
end

_FNS[42] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  E = 1
  Q = "Players"
  a = "game"
  Z = w[1]
  H = "TAP"
  p = 2
  O = {[E]=H, [p]=Z}
  H = O
  i = b[a]
  a = "GetService"
  a = i[a]
  a = a(i, Q)
  i = "LocalPlayer"
  p = a[i]
  i = "Character"
  E = p[i]
  p = "FindFirstChild"
  p = E[p]
  i = "Skull Guitar"
  p = p(E, i)
  E = "RemoteEvent"
  O = p[E]
  i = "unpack"
  p = b[i]
  i = {p(H)}
  E = "FireServer"
  E = O[E]
  E = E(O, K(i))
  H = nil
  E = {}
  Z = nil
  return K(E)
end

_FNS[43] = function(w, D)
  local A, E, G, H, J, N, O, Q, S, W, Z, a, d, f, g, h, i, j, n, p, u, y, z
  local _pc = 2879
  while _pc do
    if _pc < 1648 then
      if _pc < 868 then
        if _pc < 451 then
          if _pc == 11 then
            f = "Type"
            H = b[f]
            f = "Above"
            E = H==f
            if E then _pc = 1913 else _pc = 451 end
          elseif _pc == 42 then
            _pc = 1786
          elseif _pc == 245 then
            _pc = 2330
          elseif _pc == 266 then
            z = "_G"
            J = "CFrame"
            n = b[J]
            J = "new"
            E = n[J]
            h = b[z]
            z = "FarmDistace"
            J = h[z]
            z = 0
            h = 0
            n = E(J, h, z)
            E = "Pos"
            b[E] = n
            _pc = 2784
          elseif _pc == 387 then
            Q = "CFrame"
            a = b[Q]
            Q = "new"
            E = a[Q]
            Q = 0
            J = "_G"
            n = b[J]
            J = "FarmDistace"
            u = n[J]
            f = -u
            u = 0
            a = E(Q, f, u)
            E = "Pos"
            b[E] = a
            _pc = 42
          elseif _pc == 444 then
            i = "CFrame"
            p = b[i]
            i = "new"
            E = p[i]
            i = 0
            Q = 0
            a = 400
            p = E(i, a, Q)
            E = "Pos"
            b[E] = p
            _pc = 1786
          end
        else
          if _pc == 451 then
            z = "Type"
            f = b[z]
            z = "Below"
            E = f==z
            if E then _pc = 1909 else _pc = 773 end
          elseif _pc == 659 then
            n = 2
            E = f<n
            if E then _pc = 266 else _pc = 1270 end
          elseif _pc == 686 then
            g = "CFrame"
            W = b[g]
            g = "new"
            y = "_G"
            E = W[g]
            G = b[y]
            y = "FarmDistace"
            g = G[y]
            G = 0
            y = 0
            W = E(g, G, y)
            E = "Pos"
            b[E] = W
            _pc = 2002
          elseif _pc == 773 then
            N = "Type"
            z = b[N]
            N = "Horizontal"
            E = z==N
            if E then _pc = 1878 else _pc = 2231 end
          elseif _pc == 829 then
            W = "_G"
            z = "CFrame"
            h = b[z]
            z = "new"
            E = h[z]
            j = b[W]
            W = "FarmDistace"
            N = j[W]
            j = 0
            z = -N
            N = 0
            h = E(z, N, j)
            E = "Pos"
            b[E] = h
            _pc = 2784
          elseif _pc == 838 then
            j = "tick"
            N = b[j]
            j = N()
            N = 4
            E = j%N
            N = E
            j = 1
            E = N<j
            if E then _pc = 2076 else _pc = 2597 end
          end
        end
      else
        if _pc < 1269 then
          if _pc == 868 then
            f = "Type"
            Q = b[f]
            f = "Horizontal"
            E = Q==f
            if E then _pc = 2577 else _pc = 1429 end
          elseif _pc == 993 then
            H = B[D[1]]
            Z = not H
            E = Z
            if Z then _pc = 3271 else _pc = 2840 end
          elseif _pc == 1001 then
            p = "Health"
            i = "MaxHealth"
            H = B[D[2]]
            Z = H[p]
            p = B[D[2]]
            H = p[i]
            E = Z/H
            Z = 100
            O = E*Z
            H = "_G"
            E = b[H]
            Z = O
            H = "SafeHealthFarm"
            O = E[H]
            if O then _pc = 1557 else _pc = 11 end
          elseif _pc == 1125 then
            O = p
            p = 71
            E = H or p
            f = "_G"
            H = E
            Q = b[f]
            f = "HealthSafe"
            a = Q[f]
            i = O
            Q = 20
            p = a or Q
            E = Z<=p
            if E then _pc = 444 else _pc = 1648 end
          elseif _pc == 1161 then
            return
          elseif _pc == 1209 then
            Z = "task"
            E = b[Z]
            Z = "wait"
            O = E[Z]
            Z = .2
            E = O(Z)
            if E then _pc = 993 else _pc = 1161 end
          end
        else
          if _pc == 1269 then
            Q = "_G"
            a = b[Q]
            Q = "HealthBackFarm"
            i = a[Q]
            H = i
            _pc = 1125
          elseif _pc == 1270 then
            J = 3
            E = f<J
            if E then _pc = 3087 else _pc = 829 end
          elseif _pc == 1342 then
            O = a
            H = i
            if i then _pc = 1269 else _pc = 1125 end
          elseif _pc == 1365 then
            a = "CFrame"
            i = b[a]
            a = "new"
            E = i[a]
            u = "_G"
            a = 0
            f = b[u]
            u = "FarmDistace"
            Q = f[u]
            f = 0
            i = E(a, Q, f)
            E = "Pos"
            b[E] = i
            _pc = 42
          elseif _pc == 1429 then
            u = "Type"
            f = b[u]
            u = "Circle"
            E = f==u
            if E then _pc = 2645 else _pc = 42 end
          elseif _pc == 1557 then
            u = "_G"
            p = O
            f = b[u]
            a = O
            u = "HealthBackFarm"
            Q = f[u]
            i = Q
            if Q then _pc = 2862 else _pc = 1342 end
          end
        end
      end
    else
      if _pc < 2403 then
        if _pc < 2002 then
          if _pc == 1648 then
            E = Z>=H
            if E then _pc = 2403 else _pc = 1786 end
          elseif _pc == 1756 then
            return
          elseif _pc == 1786 then
            H = nil
            _pc = 2330
          elseif _pc == 1878 then
            j = 0
            N = "CFrame"
            z = b[N]
            y = "_G"
            N = "new"
            E = z[N]
            G = b[y]
            N = 0
            y = "FarmDistace"
            g = G[y]
            W = -g
            z = E(N, j, W)
            E = "Pos"
            b[E] = z
            _pc = 245
          elseif _pc == 1909 then
            z = "CFrame"
            f = b[z]
            z = "new"
            E = f[z]
            z = 0
            g = "_G"
            W = b[g]
            g = "FarmDistace"
            j = W[g]
            N = -j
            j = 0
            f = E(z, N, j)
            E = "Pos"
            b[E] = f
            _pc = 245
          elseif _pc == 1913 then
            f = "CFrame"
            H = b[f]
            f = "new"
            j = "_G"
            E = H[f]
            N = b[j]
            j = "FarmDistace"
            z = N[j]
            f = 0
            N = 0
            H = E(f, z, N)
            E = "Pos"
            b[E] = H
            _pc = 245
          end
        else
          if _pc == 2002 then
            N = nil
            _pc = 245
          elseif _pc == 2039 then
            n = "CFrame"
            u = b[n]
            n = "new"
            j = "_G"
            E = u[n]
            n = 0
            N = b[j]
            j = "FarmDistace"
            J = 0
            z = N[j]
            h = -z
            u = E(n, J, h)
            E = "Pos"
            b[E] = u
            _pc = 2784
          elseif _pc == 2076 then
            W = "CFrame"
            j = b[W]
            d = "_G"
            g = 0
            W = "new"
            E = j[W]
            A = b[d]
            d = "FarmDistace"
            W = 0
            y = A[d]
            G = -y
            j = E(W, g, G)
            E = "Pos"
            b[E] = j
            _pc = 2002
          elseif _pc == 2109 then
            G = "CFrame"
            g = b[G]
            G = "new"
            E = g[G]
            G = 0
            y = 0
            S = "_G"
            d = b[S]
            S = "FarmDistace"
            A = d[S]
            g = E(G, y, A)
            E = "Pos"
            b[E] = g
            _pc = 2002
          elseif _pc == 2231 then
            j = "Type"
            N = b[j]
            j = "Circle"
            E = N==j
            if E then _pc = 838 else _pc = 245 end
          elseif _pc == 2330 then
            Z = nil
            _pc = 1209
          end
        end
      else
        if _pc < 2862 then
          if _pc == 2403 then
            a = "Type"
            i = b[a]
            a = "Above"
            E = i==a
            if E then _pc = 1365 else _pc = 3301 end
          elseif _pc == 2577 then
            f = "CFrame"
            z = "_G"
            Q = b[f]
            u = 0
            f = "new"
            E = Q[f]
            h = b[z]
            f = 0
            z = "FarmDistace"
            J = h[z]
            n = -J
            Q = E(f, u, n)
            E = "Pos"
            b[E] = Q
            _pc = 42
          elseif _pc == 2597 then
            W = 2
            E = N<W
            if E then _pc = 686 else _pc = 3079 end
          elseif _pc == 2645 then
            u = "tick"
            f = b[u]
            u = f()
            f = 4
            E = u%f
            u = 1
            f = E
            E = f<u
            if E then _pc = 2039 else _pc = 659 end
          elseif _pc == 2784 then
            f = nil
            _pc = 42
          elseif _pc == 2840 then
            H = B[D[2]]
            Z = not H
            E = Z
            _pc = 3271
          end
        else
          if _pc == 2862 then
            z = "_G"
            n = "_G"
            u = b[n]
            n = "HealthBackFarm"
            f = u[n]
            n = O
            h = b[z]
            z = "HealthSafe"
            J = h[z]
            h = 20
            u = J or h
            Q = f>u
            i = Q
            _pc = 1342
          elseif _pc == 2879 then
            _pc = 1209
          elseif _pc == 3079 then
            g = 3
            E = N<g
            if E then _pc = 2109 else _pc = 3137 end
          elseif _pc == 3087 then
            h = "CFrame"
            J = b[h]
            W = "_G"
            h = "new"
            z = 0
            E = J[h]
            h = 0
            j = b[W]
            W = "FarmDistace"
            N = j[W]
            J = E(h, z, N)
            E = "Pos"
            b[E] = J
            _pc = 2784
          elseif _pc == 3137 then
            y = "CFrame"
            G = b[y]
            y = "new"
            S = "_G"
            E = G[y]
            d = b[S]
            S = "FarmDistace"
            A = d[S]
            d = 0
            y = -A
            A = 0
            G = E(y, A, d)
            E = "Pos"
            b[E] = G
            _pc = 2002
          elseif _pc == 3271 then
            if E then _pc = 1756 else _pc = 1001 end
          elseif _pc == 3301 then
            Q = "Type"
            a = b[Q]
            Q = "Below"
            E = a==Q
            if E then _pc = 387 else _pc = 868 end
          end
        end
      end
    end
  end
end

_FNS[44] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 1879
  while _pc do
    if _pc == 29 then
      O = false
      return K({O})
    elseif _pc == 168 then
      f = "_G"
      Q = b[f]
      O = Q[a]
      i = H
      if O then _pc = 1739 else _pc = 3227 end
    elseif _pc == 898 then
      H, a = p(Z, H)
      if H then _pc = 168 else _pc = 29 end
    elseif _pc == 1739 then
      O = true
      return K({O})
    elseif _pc == 1879 then
      E = "ipairs"
      O = b[E]
      p = B[D[1]]
      i = {O(p)}
      H = i[3]
      E = i[1]
      Z = i[2]
      p = E
      _pc = 898
    elseif _pc == 3227 then
      i = nil
      a = nil
      _pc = 898
    end
  end
end

_FNS[45] = function(w, D)
  local E, O, Z
  local _pc = 2383
  while _pc do
    if _pc == 654 then
      return
    elseif _pc == 899 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 2
      E = O(Z)
      if E then _pc = 1172 else _pc = 654 end
    elseif _pc == 1172 then
      O = B[D[1]]
      E = O()
      if E then _pc = 2839 else _pc = 1583 end
    elseif _pc == 1583 then
      _pc = 899
    elseif _pc == 2383 then
      _pc = 899
    elseif _pc == 2839 then
      E = "pcall"
      Z = _C(237, {D[2]})
      O = b[E]
      E = O(Z)
      _pc = 1583
    end
  end
end

_FNS[46] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 68
  while _pc do
    if _pc == 68 then
      _pc = 3246
    elseif _pc == 116 then
      _pc = 3246
    elseif _pc == 1206 then
      if E then _pc = 3090 else _pc = 116 end
    elseif _pc == 1408 then
      return
    elseif _pc == 1521 then
      H = B[D[2]]
      p = "GetAttribute"
      p = H[p]
      i = "KenActive"
      p = p(H, i)
      H = false
      Z = p==H
      E = Z
      _pc = 1206
    elseif _pc == 1690 then
      Z = B[D[1]]
      H = Z()
      E = H
      if H then _pc = 1521 else _pc = 1206 end
    elseif _pc == 3090 then
      H = "Remotes"
      Z = B[D[3]]
      E = Z[H]
      Z = "CommE"
      O = E[Z]
      H = true
      E = "FireServer"
      Z = "Ken"
      E = O[E]
      E = E(O, Z, H)
      _pc = 116
    elseif _pc == 3246 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 5
      E = O(Z)
      if E then _pc = 1690 else _pc = 1408 end
    end
  end
end

_FNS[47] = function(w, D)
  local A, C, E, G, H, J, M, N, O, O8, Q, S, W, Z, a, c, d, e, f, g, h, i, j, l, n, p, u, y, z
  local _pc = 902
  while _pc do
    if _pc < 1802 then
      if _pc < 1055 then
        if _pc < 542 then
          if _pc == 142 then
            O = h
            u = J
            _pc = 3078
          elseif _pc == 238 then
            S = "World2"
            d = b[S]
            y = d
            _pc = 1905
          elseif _pc == 467 then
            _pc = 3404
          elseif _pc == 536 then
            A = O
            l = "_G"
            S = b[l]
            l = "UpgradeRaceV2V3"
            d = S[l]
            y = d
            if d then _pc = 1069 else _pc = 2120 end
          end
        else
          if _pc == 542 then
            O = G
            j = g
            _pc = 2252
          elseif _pc == 570 then
            i = "tostring"
            E = b[i]
            i = E(H)
            E = "FireServer"
            O = i==E
            if O then _pc = 2129 else _pc = 3185 end
          elseif _pc == 596 then
            J = "NoAimSkull"
            n = b[J]
            u = not n
            Q = u
            _pc = 1326
          elseif _pc == 752 then
            Q = "_G"
            a = b[Q]
            Q = "AimbotSkill"
            i = a[Q]
            E = i
            if i then _pc = 1055 else _pc = 2071 end
          elseif _pc == 902 then
            Z = {t(1, K(w))}
            E = "getnamecallmethod"
            i = "tostring"
            O = b[E]
            E = O()
            O = {K(Z)}
            H = E
            E = b[i]
            p = O
            i = E(H)
            E = "lower"
            E = i[E]
            E = E(i)
            i = "kick"
            O = E==i
            if O then _pc = 3341 else _pc = 752 end
          end
        end
      else
        if _pc < 1255 then
          if _pc == 1055 then
            if E then _pc = 570 else _pc = 2630 end
          elseif _pc == 1062 then
            i = "MousePos"
            O = 2
            E = b[i]
            p[O] = E
            O = B[D[3]]
            a = "unpack"
            i = b[a]
            a = {i(p)}
            E = {O(K(a))}
            return K({K(E)})
          elseif _pc == 1069 then
            e = B[D[2]]
            S = O
            O8 = "Data"
            c = e[O8]
            e = "Race"
            C = c[e]
            c = "Value"
            M = C[c]
            C = "Skypiea"
            l = M==C
            d = l
            if l then _pc = 1325 else _pc = 3200 end
          elseif _pc == 1169 then
            y = "_G"
            G = b[y]
            W = O
            y = "FarmLeviathan"
            g = G[y]
            j = g
            if g then _pc = 2252 else _pc = 2123 end
          end
        else
          if _pc == 1255 then
            O = N
            J = z
            _pc = 142
          elseif _pc == 1279 then
            Q = "tostring"
            a = b[Q]
            u = 2
            f = p[u]
            Q = a(f)
            a = "true"
            i = Q~=a
            E = i
            if i then _pc = 1943 else _pc = 2182 end
          elseif _pc == 1325 then
            y = d
            O = S
            _pc = 2120
          elseif _pc == 1326 then
            O = f
            i = Q
            if Q then _pc = 3029 else _pc = 1771 end
          elseif _pc == 1771 then
            f = O
            J = "_G"
            n = b[J]
            J = "KillTriall"
            u = n[J]
            Q = u
            if u then _pc = 2058 else _pc = 2381 end
          end
        end
      end
    else
      if _pc < 2252 then
        if _pc < 2071 then
          if _pc == 1802 then
            g = "_G"
            N = O
            W = b[g]
            g = "FarmSeaEventMob"
            j = W[g]
            z = j
            if j then _pc = 1255 else _pc = 1169 end
          elseif _pc == 1905 then
            O = A
            g = y
            if y then _pc = 542 else _pc = 536 end
          elseif _pc == 1943 then
            Q = "tostring"
            u = 2
            a = b[Q]
            f = p[u]
            Q = a(f)
            a = "false"
            i = Q~=a
            E = i
            _pc = 2182
          elseif _pc == 2058 then
            i = Q
            O = f
            _pc = 3029
          end
        else
          if _pc == 2071 then
            f = O
            a = O
            J = "_G"
            n = b[J]
            J = "FarmMastery"
            u = n[J]
            Q = u
            if u then _pc = 596 else _pc = 1326 end
          elseif _pc == 2120 then
            O = A
            g = y
            _pc = 542
          elseif _pc == 2123 then
            l = "_G"
            S = b[l]
            G = O
            A = O
            l = "FarmSeaBeastSea2"
            d = S[l]
            y = d
            if d then _pc = 238 else _pc = 1905 end
          elseif _pc == 2129 then
            Q = 1
            i = "tostring"
            E = b[i]
            a = p[Q]
            i = E(a)
            E = "RemoteEvent"
            O = i==E
            if O then _pc = 1279 else _pc = 3404 end
          elseif _pc == 2182 then
            if E then _pc = 1062 else _pc = 467 end
          end
        end
      else
        if _pc < 3185 then
          if _pc == 2252 then
            O = W
            z = j
            _pc = 1255
          elseif _pc == 2381 then
            n = O
            z = "_G"
            h = b[z]
            z = "EventPrehistoric"
            J = h[z]
            u = J
            if J then _pc = 3078 else _pc = 3458 end
          elseif _pc == 2630 then
            O = B[D[3]]
            E = {O(K(Z))}
            return K({K(E)})
          elseif _pc == 3029 then
            O = a
            E = i
            _pc = 1055
          elseif _pc == 3078 then
            O = n
            Q = u
            _pc = 2058
          end
        else
          if _pc == 3185 then
            _pc = 2630
          elseif _pc == 3200 then
            e = B[D[2]]
            O8 = "Data"
            c = e[O8]
            e = "Race"
            C = c[e]
            c = "Value"
            M = C[c]
            C = "Ghoul"
            l = M==C
            d = l
            _pc = 1325
          elseif _pc == 3341 then
            i = "task"
            E = b[i]
            i = "spawn"
            O = E[i]
            i = _C(238, {D[1]})
            E = O(i)
            return
          elseif _pc == 3404 then
            _pc = 3185
          elseif _pc == 3458 then
            j = "_G"
            N = b[j]
            j = "DragonHunter"
            z = N[j]
            J = z
            h = O
            if z then _pc = 142 else _pc = 1802 end
          end
        end
      end
    end
  end
end

_FNS[48] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 2713
  while _pc do
    if _pc == 2228 then
      E = {}
      Z = nil
      return K(E)
    elseif _pc == 2713 then
      Z = w[1]
      O = not Z
      if O then _pc = 2714 else _pc = 2228 end
    elseif _pc == 2714 then
      E = "_G"
      O = b[E]
      H = true
      E = "StopTween"
      O[E] = H
      H = .2
      E = "wait"
      O = b[E]
      i = "CFrame"
      E = O(H)
      O = B[D[1]]
      p = B[D[2]]
      H = p[i]
      E = O(H)
      H = .2
      E = "wait"
      O = b[E]
      E = O(H)
      E = "_G"
      O = b[E]
      E = "StopTween"
      H = false
      O[E] = H
      _pc = 2228
    end
  end
end

_FNS[49] = function(w, D)
  local E, H, O, Z, i, p
  E = "game"
  Z = "VirtualUser"
  O = b[E]
  E = "GetService"
  p = "Vector2"
  E = O[E]
  E = E(O, Z)
  H = b[p]
  p = "new"
  Z = H[p]
  i = 0
  O = "ClickButton2"
  H = {Z()}
  O = E[O]
  p = "Vector2"
  O = O(E, K(H))
  E = "Button2Down"
  O = B[D[1]]
  H = b[p]
  p = "new"
  Z = H[p]
  p = 0
  E = O[E]
  H = Z(p, i)
  i = "CFrame"
  p = B[D[2]]
  Z = p[i]
  i = 0
  E = E(O, H, Z)
  p = "Vector2"
  Z = 1
  E = "wait"
  O = b[E]
  E = O(Z)
  E = "Button2Up"
  O = B[D[1]]
  H = b[p]
  p = "new"
  Z = H[p]
  p = 0
  E = O[E]
  H = Z(p, i)
  p = B[D[2]]
  i = "CFrame"
  Z = p[i]
  E = E(O, H, Z)
  return
end

_FNS[50] = function(w, D)
  local E, H, O, Z, a, i, p
  H = U()
  a = "task"
  Z = U()
  B[Z] = w[1]
  B[H] = w[2]
  p = U()
  B[p] = w[3]
  i = U()
  B[i] = w[4]
  E = b[a]
  a = "spawn"
  O = E[a]
  a = _C(239, {Z, H;p, i})
  Z = k(Z)
  p = k(p)
  E = O(a)
  i = k(i)
  H = k(H)
  return
end

_FNS[51] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 2625
  while _pc do
    if _pc == 35 then
      E = "game"
      Z = "HttpService"
      p = "_G"
      O = b[E]
      E = "GetService"
      E = O[E]
      E = E(O, Z)
      Z = E
      O = "JSONEncode"
      H = b[p]
      O = Z[O]
      p = "Settings"
      E = H[p]
      O = O(Z, E)
      E = "writefile"
      H = O
      O = b[E]
      if O then _pc = 235 else _pc = 1299 end
    elseif _pc == 235 then
      p = "isfolder"
      E = b[p]
      i = B[D[1]]
      p = E(i)
      O = not p
      if O then _pc = 277 else _pc = 264 end
    elseif _pc == 264 then
      E = "writefile"
      O = b[E]
      p = B[D[2]]
      E = O(p, H)
      _pc = 1299
    elseif _pc == 277 then
      E = "makefolder"
      O = b[E]
      p = B[D[1]]
      E = O(p)
      _pc = 264
    elseif _pc == 933 then
      return
    elseif _pc == 1299 then
      H = nil
      Z = nil
      _pc = 933
    elseif _pc == 2625 then
      Z = "_G"
      E = b[Z]
      Z = "SaveConfig"
      O = E[Z]
      if O then _pc = 35 else _pc = 933 end
    end
  end
end

_FNS[52] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 1567
  while _pc do
    if _pc < 2310 then
      if _pc == 171 then
        E = "game"
        Z = "HttpService"
        O = b[E]
        E = "GetService"
        E = O[E]
        E = E(O, Z)
        Z = U()
        B[Z] = E
        E = "isfile"
        O = b[E]
        H = B[D[1]]
        E = O(H)
        if E then _pc = 3417 else _pc = 1153 end
      elseif _pc == 286 then
        _pc = 2681
      elseif _pc == 800 then
        J = "_G"
        f = a
        n = b[J]
        J = "Settings"
        O = n[J]
        n = u
        O[f] = n
        f = nil
        u = nil
        _pc = 3405
      elseif _pc == 850 then
        E = "pairs"
        O = b[E]
        Q = {O(H)}
        i = Q[2]
        E = Q[1]
        a = Q[3]
        Q = E
        _pc = 3405
      elseif _pc == 1153 then
        Z = k(Z)
        _pc = 3021
      elseif _pc == 1567 then
        Z = "_G"
        E = b[Z]
        Z = "SaveConfig"
        O = E[Z]
        if O then _pc = 171 else _pc = 3021 end
      end
    else
      if _pc == 2310 then
        if E then _pc = 850 else _pc = 2681 end
      elseif _pc == 2681 then
        H = nil
        p = nil
        _pc = 1153
      elseif _pc == 3021 then
        return
      elseif _pc == 3242 then
        Q = "type"
        a = b[Q]
        Q = a(H)
        a = "table"
        i = Q==a
        E = i
        _pc = 2310
      elseif _pc == 3405 then
        a, u = Q(i, a)
        if a then _pc = 800 else _pc = 286 end
      elseif _pc == 3417 then
        p = _C(240, {Z;D[1]})
        E = "pcall"
        O = b[E]
        i = {O(p)}
        H = i[2]
        E = i[1]
        p = E
        E = p
        if p then _pc = 3242 else _pc = 2310 end
      end
    end
  end
end

_FNS[53] = function(w, D)
  local E, H, O, Z
  E = "setclipboard"
  O = b[E]
  H = "Bluexconfig"
  Z = b[H]
  E = O(Z)
  return
end

_FNS[54] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 2361
  while _pc do
    if _pc < 2118 then
      if _pc < 1116 then
        if _pc == 380 then
          p = "Lighting"
          H = b[p]
          i = "FantasySky"
          p = "FindFirstChild"
          p = H[p]
          p = p(H, i)
          Z = p
          if p then _pc = 2468 else _pc = 3425 end
        elseif _pc == 540 then
          a = "Sky"
          i = "Lighting"
          p = b[i]
          i = "FindFirstChild"
          i = p[i]
          i = i(p, a)
          H = i
          if i then _pc = 569 else _pc = 1618 end
        elseif _pc == 569 then
          O = "SkyMoon"
          a = "SkyMoon"
          b[O] = H
          i = b[a]
          p = i
          if i then _pc = 3020 else _pc = 3439 end
        elseif _pc == 1032 then
          i = "SkyMoon"
          p = b[i]
          i = "MoonTextureId"
          O = p[i]
          return K({O})
        end
      else
        if _pc == 1116 then
          p = "SkyMoon"
          H = b[p]
          p = "MoonTextureId"
          O = H[p]
          return K({O})
        elseif _pc == 1208 then
          p = "World2"
          H = b[p]
          Z = H
          _pc = 1241
        elseif _pc == 1241 then
          if Z then _pc = 380 else _pc = 2118 end
        elseif _pc == 1618 then
          a = "Sky"
          i = "Lighting"
          Q = 2
          p = b[i]
          i = "WaitForChild"
          i = p[i]
          i = i(p, a, Q)
          H = i
          _pc = 569
        elseif _pc == 1622 then
          _pc = 2987
        end
      end
    else
      if _pc < 2987 then
        if _pc == 2118 then
          H = "World3"
          O = b[H]
          if O then _pc = 540 else _pc = 2987 end
        elseif _pc == 2361 then
          Z = "Lighting"
          E = "game"
          O = b[E]
          E = "GetService"
          E = O[E]
          E = E(O, Z)
          O = "Lighting"
          b[O] = E
          p = "World1"
          H = b[p]
          Z = H
          if H then _pc = 1241 else _pc = 1208 end
        elseif _pc == 2468 then
          O = "SkyMoon"
          b[O] = Z
          i = "SkyMoon"
          p = b[i]
          H = p
          if p then _pc = 2838 else _pc = 2858 end
        elseif _pc == 2838 then
          a = "SkyMoon"
          i = b[a]
          a = "MoonTextureId"
          p = i[a]
          H = p
          _pc = 2858
        elseif _pc == 2858 then
          if H then _pc = 1116 else _pc = 3416 end
        end
      else
        if _pc == 2987 then
          O = nil
          return K({O})
        elseif _pc == 3020 then
          Q = "SkyMoon"
          a = b[Q]
          Q = "MoonTextureId"
          i = a[Q]
          p = i
          _pc = 3439
        elseif _pc == 3416 then
          _pc = 2987
        elseif _pc == 3425 then
          p = "Lighting"
          a = 2
          i = "FantasySky"
          H = b[p]
          p = "WaitForChild"
          p = H[p]
          p = p(H, i, a)
          Z = p
          _pc = 2468
        elseif _pc == 3439 then
          if p then _pc = 1032 else _pc = 1622 end
        end
      end
    end
  end
end

_FNS[55] = function(w, D)
  local E, O
  E = "Hop"
  O = b[E]
  E = O()
  return
end

_FNS[56] = function(w, D)
  local E, H, O, Z, p
  H = "game"
  Z = b[H]
  p = "ReplicatedStorage"
  H = "GetService"
  H = Z[H]
  H = H(Z, p)
  Z = "Remotes"
  E = H[Z]
  Z = "CommF_"
  O = E[Z]
  Z = "TravelMain"
  E = "InvokeServer"
  E = O[E]
  E = E(O, Z)
  return
end

_FNS[57] = function(w, D)
  local E, O, Z
  local _pc = 163
  while _pc do
    if _pc == 43 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 2484 else _pc = 1482 end
    elseif _pc == 163 then
      _pc = 43
    elseif _pc == 1482 then
      return
    elseif _pc == 2484 then
      E = "pcall"
      O = b[E]
      Z = _C(241, {D[1]})
      E = O(Z)
      _pc = 43
    end
  end
end

_FNS[58] = function(w, D)
  local E, O, Z
  local _pc = 1759
  while _pc do
    if _pc == 31 then
      E = "pcall"
      Z = _C(242, {D[1];D[2];D[3]})
      O = b[E]
      E = O(Z)
      _pc = 1104
    elseif _pc == 1104 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 31 else _pc = 2066 end
    elseif _pc == 1759 then
      _pc = 1104
    elseif _pc == 2066 then
      return
    end
  end
end

_FNS[59] = function(w, D)
  local E, O, Z
  local _pc = 2125
  while _pc do
    if _pc == 1676 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 2512 else _pc = 1778 end
    elseif _pc == 1778 then
      return
    elseif _pc == 2125 then
      _pc = 1676
    elseif _pc == 2512 then
      Z = _C(243, {D[1], D[2]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 1676
    end
  end
end

_FNS[60] = function(w, D)
  local E, O, Z
  local _pc = 672
  while _pc do
    if _pc == 92 then
      E = "pcall"
      O = b[E]
      Z = _C(244, {D[1];D[2], D[3]})
      E = O(Z)
      _pc = 2867
    elseif _pc == 672 then
      _pc = 2867
    elseif _pc == 1199 then
      return
    elseif _pc == 2867 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 92 else _pc = 1199 end
    end
  end
end

_FNS[61] = function(w, D)
  local E, O, Z
  local _pc = 1023
  while _pc do
    if _pc == 1023 then
      _pc = 1129
    elseif _pc == 1129 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 2389 else _pc = 2422 end
    elseif _pc == 2389 then
      E = "pcall"
      Z = _C(245, {D[1]})
      O = b[E]
      E = O(Z)
      _pc = 1129
    elseif _pc == 2422 then
      return
    end
  end
end

_FNS[62] = function(w, D)
  local E, O, Z
  local _pc = 162
  while _pc do
    if _pc == 162 then
      _pc = 2259
    elseif _pc == 958 then
      Z = _C(246, {D[1]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 2259
    elseif _pc == 2259 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 958 else _pc = 3076 end
    elseif _pc == 3076 then
      return
    end
  end
end

_FNS[63] = function(w, D)
  local E, O, Z
  local _pc = 407
  while _pc do
    if _pc == 407 then
      _pc = 1638
    elseif _pc == 1546 then
      return
    elseif _pc == 1638 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 3459 else _pc = 1546 end
    elseif _pc == 3459 then
      Z = _C(247, {D[1]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 1638
    end
  end
end

_FNS[64] = function(w, D)
  local E, O, Z
  local _pc = 2248
  while _pc do
    if _pc == 873 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 1906 else _pc = 1589 end
    elseif _pc == 1589 then
      return
    elseif _pc == 1906 then
      E = "pcall"
      Z = _C(248, {D[1]})
      O = b[E]
      E = O(Z)
      _pc = 873
    elseif _pc == 2248 then
      _pc = 873
    end
  end
end

_FNS[65] = function(w, D)
  local E, O, Z
  local _pc = 783
  while _pc do
    if _pc == 783 then
      _pc = 3399
    elseif _pc == 928 then
      Z = _C(249, {D[1]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 3399
    elseif _pc == 2179 then
      return
    elseif _pc == 3399 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 928 else _pc = 2179 end
    end
  end
end

_FNS[66] = function(w, D)
  local E, H, O, Z, p
  H = "game"
  p = "ReplicatedStorage"
  Z = b[H]
  H = "GetService"
  H = Z[H]
  H = H(Z, p)
  Z = "Remotes"
  E = H[Z]
  Z = "CommF_"
  O = E[Z]
  E = "InvokeServer"
  E = O[E]
  Z = "TravelDressrosa"
  E = E(O, Z)
  return
end

_FNS[67] = function(w, D)
  local E, H, O, Z, p
  H = "game"
  p = "ReplicatedStorage"
  Z = b[H]
  H = "GetService"
  H = Z[H]
  H = H(Z, p)
  Z = "Remotes"
  E = H[Z]
  Z = "CommF_"
  O = E[Z]
  Z = "TravelZou"
  E = "InvokeServer"
  E = O[E]
  E = E(O, Z)
  return
end

_FNS[68] = function(w, D)
  local E, H, O, Z, i, p
  i = "ReplicatedStorage"
  p = "game"
  H = b[p]
  p = "GetService"
  p = H[p]
  p = p(H, i)
  H = "Modules"
  Z = p[H]
  H = "Net"
  E = Z[H]
  H = false
  Z = "RF/DungeonNPCNetworkFunction"
  O = E[Z]
  Z = "TeleportToDungeonHub"
  E = "InvokeServer"
  E = O[E]
  E = E(O, Z, H)
  return
end

_FNS[69] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "ChonDao"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Island"
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[70] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  Z = w[1]
  H = Z
  O = b[E]
  E = "TpDao"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "TpIsland"
  i = "_G"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "TpDao"
  H = p[i]
  E = O(H)
  return
end

_FNS[71] = function(w, D)
  local E, O, Z
  local _pc = 3231
  while _pc do
    if _pc == 2809 then
      return
    elseif _pc == 3231 then
      _pc = 3374
    elseif _pc == 3374 then
      E = "wait"
      O = b[E]
      Z = 1
      E = O(Z)
      if E then _pc = 3446 else _pc = 2809 end
    elseif _pc == 3446 then
      E = "pcall"
      O = b[E]
      Z = _C(250, {D[1]})
      E = O(Z)
      _pc = 3374
    end
  end
end

_FNS[72] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "SelectStats"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[73] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "PointStats"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[74] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "AutoStats"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[75] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 2378
  while _pc do
    if _pc == 745 then
      Q = "_G"
      a = b[Q]
      Q = "Settings"
      i = a[Q]
      a = "SelectStats"
      p = i[a]
      H = #p
      p = 0
      Z = H>p
      E = Z
      _pc = 1528
    elseif _pc == 1078 then
      i = "_G"
      p = b[i]
      i = "Settings"
      H = p[i]
      p = "AutoStats"
      Z = H[p]
      E = Z
      if Z then _pc = 745 else _pc = 1528 end
    elseif _pc == 1528 then
      if E then _pc = 3092 else _pc = 2687 end
    elseif _pc == 2378 then
      _pc = 2444
    elseif _pc == 2444 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 1
      E = O(Z)
      if E then _pc = 1078 else _pc = 3119 end
    elseif _pc == 2687 then
      _pc = 2444
    elseif _pc == 3092 then
      Z = _C(251, {D[1];D[2]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 2687
    elseif _pc == 3119 then
      return
    end
  end
end

_FNS[76] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "SelectCode"
  O[E] = H
  Z = nil
  return
end

_FNS[77] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 2128
  while _pc do
    if _pc == 55 then
      H, a = p(Z, H)
      if H then _pc = 2885 else _pc = 1273 end
    elseif _pc == 1273 then
      return
    elseif _pc == 2128 then
      O = _C(252, {})
      E = "RedeemCode"
      b[E] = O
      E = "pairs"
      O = b[E]
      p = B[D[1]]
      i = {O(p)}
      H = i[3]
      E = i[1]
      p = E
      Z = i[2]
      _pc = 55
    elseif _pc == 2885 then
      i = H
      Q = "RedeemCode"
      O = b[Q]
      i = nil
      Q = O(a)
      a = nil
      _pc = 55
    end
  end
end

_FNS[78] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 352
  while _pc do
    if _pc == 352 then
      E = "ipairs"
      O = b[E]
      a = "_G"
      i = b[a]
      a = "SelectCode"
      p = i[a]
      i = {O(p)}
      Z = i[2]
      E = i[1]
      H = i[3]
      p = E
      _pc = 2459
    elseif _pc == 1470 then
      return
    elseif _pc == 2459 then
      H, a = p(Z, H)
      if H then _pc = 3382 else _pc = 1470 end
    elseif _pc == 3382 then
      i = H
      n = "ReplicatedStorage"
      u = "game"
      f = b[u]
      u = "GetService"
      u = f[u]
      u = u(f, n)
      f = "Remotes"
      Q = u[f]
      i = nil
      f = "Redeem"
      O = Q[f]
      Q = "InvokeServer"
      Q = O[Q]
      Q = Q(O, a)
      a = nil
      _pc = 2459
    end
  end
end

_FNS[79] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 2222
  while _pc do
    if _pc < 2041 then
      if _pc == 81 then
        Q = nil
        H = nil
        _pc = 2041
      elseif _pc == 442 then
        n = "FogDestroy"
        u = "CheckLightingLayers"
        H = a
        f = b[u]
        u = "FindFirstChild"
        u = f[u]
        u = u(f, Q)
        f = "FogDestroy"
        b[f] = u
        f = b[n]
        if f then _pc = 2044 else _pc = 81 end
      elseif _pc == 801 then
        _pc = 2254
      elseif _pc == 1207 then
        E = "game"
        H = "Lighting"
        O = b[E]
        E = "GetService"
        E = O[E]
        E = E(O, H)
        H = "LightingLayers"
        O = "FindFirstChild"
        O = E[O]
        O = O(E, H)
        E = "CheckLightingLayers"
        b[E] = O
        H = "CheckLightingLayers"
        E = b[H]
        if E then _pc = 2311 else _pc = 2254 end
      elseif _pc == 1495 then
        Z = nil
        return
      end
    else
      if _pc == 2041 then
        a, Q = p(i, a)
        if a then _pc = 442 else _pc = 801 end
      elseif _pc == 2044 then
        n = "FogDestroy"
        f = b[n]
        n = "Destroy"
        n = f[n]
        n = n(f)
        _pc = 81
      elseif _pc == 2222 then
        E = "_G"
        Z = w[1]
        O = b[E]
        E = "Fog"
        H = Z
        O[E] = H
        H = "_G"
        E = b[H]
        H = "Settings"
        O = E[H]
        E = "Fogg"
        H = Z
        O[E] = H
        E = "SaveSettings"
        O = b[E]
        E = O()
        if Z then _pc = 1207 else _pc = 1495 end
      elseif _pc == 2254 then
        _pc = 1495
      elseif _pc == 2311 then
        J = "TempleOfTimeStairs"
        p = "DarkFog"
        h = "rip_indra"
        Q = "LiberationFog"
        i = "Haze"
        n = "SubmergedIsland"
        H = "Atmosphere"
        a = "KitsuneFog"
        u = "PrehistoricFog"
        f = "Night"
        E = {H, p;i;a, Q, f;u, n;J, h}
        H = "Foglist"
        b[H] = E
        p = "ipairs"
        f = "Foglist"
        H = b[p]
        Q = b[f]
        f = {H(Q)}
        a = f[3]
        i = f[2]
        p = f[1]
        _pc = 2041
      end
    end
  end
end

_FNS[80] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 2946
  while _pc do
    if _pc == 945 then
      Z = nil
      return
    elseif _pc == 1808 then
      H = B[D[1]]
      p = "Map"
      i = "Vector3"
      E = H[p]
      H = "WaterBase-Plane"
      O = E[H]
      p = b[i]
      E = "Size"
      a = 112
      i = "new"
      Q = 1000
      H = p[i]
      i = 1000
      p = H(i, a, Q)
      O[E] = p
      _pc = 945
    elseif _pc == 2575 then
      i = "Vector3"
      a = 80
      H = B[D[1]]
      p = "Map"
      E = H[p]
      H = "WaterBase-Plane"
      O = E[H]
      E = "Size"
      Q = 1000
      p = b[i]
      i = "new"
      H = p[i]
      i = 1000
      p = H(i, a, Q)
      O[E] = p
      _pc = 945
    elseif _pc == 2946 then
      E = "_G"
      Z = w[1]
      H = Z
      O = b[E]
      E = "Water"
      O[E] = H
      H = "_G"
      E = b[H]
      H = "Settings"
      O = E[H]
      E = "Water"
      H = Z
      O[E] = H
      E = "SaveSettings"
      O = b[E]
      E = O()
      if Z then _pc = 1808 else _pc = 2575 end
    end
  end
end

_FNS[81] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "TweenSpeed"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "SpeedTween"
  H = Z
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[82] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  E = "FarmDistace"
  Z = w[1]
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "DistanceFarm"
  H = Z
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[83] = function(w, D)
  local E, H, O, Z, p
  Z = w[1]
  p = "_G"
  O = Z
  E = "Type"
  b[E] = O
  H = b[p]
  p = "Settings"
  E = H[p]
  p = Z
  H = "MethodFarm"
  Z = nil
  E[H] = p
  H = "SaveSettings"
  E = b[H]
  H = E()
  return
end

_FNS[84] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "SelectWeaponEquip"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Weapon"
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[85] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  Z = nil
  E = "FastAttack"
  O[E] = H
  return
end

_FNS[86] = function(w, D)
  local E, O, Z
  local _pc = 2268
  while _pc do
    if _pc == 430 then
      return
    elseif _pc == 1632 then
      Z = _C(253, {D[1]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 1968
    elseif _pc == 1968 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 1
      E = O(Z)
      if E then _pc = 1632 else _pc = 430 end
    elseif _pc == 2268 then
      _pc = 1968
    end
  end
end

_FNS[87] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  H = Z
  O = b[E]
  E = "GomQuai"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "BringMob"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[88] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  H = Z
  E = "DistancePortalTp"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "DistanceUsePortalTp"
  H = Z
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[89] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  H = Z
  E = "UsePortalTeleport"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "UsePortalTp"
  H = Z
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[90] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  H = Z
  E = "AutoAgility"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "Active"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = {}
  Z = nil
  return K(E)
end

_FNS[91] = function(w, D)
  local E, O, Z
  E = "pcall"
  O = b[E]
  Z = _C(254, {})
  E = O(Z)
  return
end

_FNS[92] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "ActiveRV4"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "ActiveV4"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[93] = function(w, D)
  local E, O, Z
  local _pc = 1281
  while _pc do
    if _pc == 513 then
      E = "pcall"
      Z = _C(255, {D[1];D[2]})
      O = b[E]
      E = O(Z)
      _pc = 827
    elseif _pc == 827 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 513 else _pc = 2911 end
    elseif _pc == 1281 then
      _pc = 827
    elseif _pc == 2911 then
      return
    end
  end
end

_FNS[94] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "AntiBan"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "HopAfter"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[95] = function(w, D)
  local E, O, Z
  local _pc = 2782
  while _pc do
    if _pc == 555 then
      Z = "_G"
      E = b[Z]
      Z = "AntiBan"
      O = E[Z]
      if O then _pc = 559 else _pc = 2413 end
    elseif _pc == 559 then
      E = "Hop"
      O = b[E]
      E = O()
      _pc = 2413
    elseif _pc == 1040 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 1800
      E = O(Z)
      if E then _pc = 555 else _pc = 1758 end
    elseif _pc == 1758 then
      return
    elseif _pc == 2413 then
      _pc = 1040
    elseif _pc == 2782 then
      _pc = 1040
    end
  end
end

_FNS[96] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  H = Z
  E = "HopIfAdminJoin"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "HopAdminJoin"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[97] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 3220
  while _pc do
    if _pc < 2755 then
      if _pc == 45 then
        Z = "_G"
        E = b[Z]
        Z = "HopIfAdminJoin"
        O = E[Z]
        if O then _pc = 525 else _pc = 1351 end
      elseif _pc == 525 then
        E = "pairs"
        a = "game"
        O = b[E]
        i = b[a]
        a = "Players"
        p = i[a]
        a = "GetPlayers"
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        E = p[1]
        H = p[3]
        Z = p[2]
        p = E
        _pc = 3132
      elseif _pc == 1351 then
        _pc = 2618
      elseif _pc == 1433 then
        return
      elseif _pc == 2618 then
        Z = "task"
        E = b[Z]
        Z = "wait"
        O = E[Z]
        Z = 1
        E = O(Z)
        if E then _pc = 45 else _pc = 1433 end
      end
    else
      if _pc == 2755 then
        _pc = 1351
      elseif _pc == 2907 then
        a = nil
        Q = "Hop"
        O = b[Q]
        i = nil
        Q = O()
        _pc = 2755
      elseif _pc == 3132 then
        H, a = p(Z, H)
        if H then _pc = 3170 else _pc = 2755 end
      elseif _pc == 3170 then
        i = H
        f = "table"
        Q = b[f]
        f = "find"
        O = Q[f]
        u = "AdminName"
        n = "Name"
        f = b[u]
        u = a[n]
        Q = O(f, u)
        if Q then _pc = 2907 else _pc = 3452 end
      elseif _pc == 3220 then
        _pc = 2618
      elseif _pc == 3452 then
        a = nil
        i = nil
        _pc = 3132
      end
    end
  end
end

_FNS[98] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  i = "_G"
  E = "_G"
  H = Z
  O = b[E]
  E = "AutoFarm"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "StartFarmNek"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "AutoFarm"
  H = p[i]
  Z = nil
  E = O(H)
  return
end

_FNS[99] = function(w, D)
  local A, E, G, H, J, N, O, Q, W, Z, a, d, f, g, h, i, j, n, p, u, y, z
  local _pc = 424
  while _pc do
    if _pc < 1934 then
      if _pc < 475 then
        if _pc == 84 then
          J = nil
          h = nil
          _pc = 2647
        elseif _pc == 140 then
          E = "CFrame"
          O = p[E]
          E = "ipairs"
          i = O
          O = b[E]
          f = B[D[3]]
          n = "GetChildren"
          n = f[n]
          u = {n(f)}
          f = {O(K(u))}
          E = f[1]
          Q = f[3]
          a = f[2]
          f = E
          _pc = 2177
        elseif _pc == 154 then
          d = "Humanoid"
          A = n[d]
          d = "Health"
          y = A[d]
          A = 0
          G = y>A
          W = G
          _pc = 2992
        elseif _pc == 193 then
          Q = "_G"
          a = b[Q]
          Q = "GomQuai"
          i = a[Q]
          p = not i
          E = p
          _pc = 557
        elseif _pc == 388 then
          J = "HumanoidRootPart"
          O = n[J]
          J = O
          N = "GetPivot"
          N = n[N]
          j = "Position"
          N = N(n)
          z = N[j]
          j = "Position"
          N = i[j]
          h = z-N
          z = "Magnitude"
          O = h[z]
          h = O
          j = 4
          N = h>j
          z = N
          if N then _pc = 819 else _pc = 1988 end
        elseif _pc == 424 then
          Z = w[1]
          H = w[2]
          i = B[D[1]]
          p = not i
          E = p
          if p then _pc = 557 else _pc = 193 end
        end
      else
        if _pc == 475 then
          N = "CFrame"
          G = "math"
          z = J[N]
          g = b[G]
          O = "CFrame"
          G = "min"
          N = "Lerp"
          W = g[G]
          G = 25
          g = W(h, G)
          N = z[N]
          j = g/h
          N = N(z, i, j)
          J[O] = N
          z = false
          N = 0
          O = "CanCollide"
          J[O] = z
          z = "Humanoid"
          O = n[z]
          z = "WalkSpeed"
          O[z] = N
          N = 0
          z = "Humanoid"
          O = n[z]
          z = "JumpPower"
          O[z] = N
          N = false
          z = "Humanoid"
          O = n[z]
          z = "AutoRotate"
          O[z] = N
          _pc = 84
        elseif _pc == 557 then
          if E then _pc = 2622 else _pc = 1486 end
        elseif _pc == 819 then
          j = 250
          N = h<=j
          z = N
          _pc = 1988
        elseif _pc == 843 then
          z = O
          j = O
          G = "Name"
          y = "Name"
          g = n[G]
          G = H[y]
          W = g==G
          N = W
          if W then _pc = 3421 else _pc = 2611 end
        elseif _pc == 1486 then
          E = "pcall"
          p = _C(256, {D[2]})
          O = b[E]
          E = O(p)
          E = "HumanoidRootPart"
          O = "FindFirstChild"
          O = H[O]
          O = O(H, E)
          p = O
          O = not p
          if O then _pc = 1720 else _pc = 140 end
        elseif _pc == 1720 then
          return
        elseif _pc == 1725 then
          h = n~=H
          J = h
          u = Q
          if h then _pc = 843 else _pc = 2936 end
        end
      end
    else
      if _pc < 2647 then
        if _pc == 1934 then
          J = h
          O = z
          _pc = 2936
        elseif _pc == 1988 then
          if z then _pc = 475 else _pc = 84 end
        elseif _pc == 2016 then
          p = nil
          H = nil
          E = {}
          Z = nil
          i = nil
          return K(E)
        elseif _pc == 2177 then
          Q, n = f(a, Q)
          if Q then _pc = 1725 else _pc = 2016 end
        elseif _pc == 2611 then
          y = "Name"
          G = "table"
          g = b[G]
          G = "find"
          W = g[G]
          G = n[y]
          g = W(Z, G)
          N = g
          _pc = 3421
        elseif _pc == 2622 then
          return
        end
      else
        if _pc == 2647 then
          u = nil
          n = nil
          _pc = 2177
        elseif _pc == 2705 then
          h = N
          O = j
          _pc = 1934
        elseif _pc == 2936 then
          if J then _pc = 388 else _pc = 2647 end
        elseif _pc == 2992 then
          N = W
          O = g
          _pc = 2705
        elseif _pc == 3070 then
          j = O
          W = "FindFirstChild"
          W = n[W]
          g = "HumanoidRootPart"
          W = W(n, g)
          N = W
          if W then _pc = 3437 else _pc = 2705 end
        elseif _pc == 3421 then
          h = N
          O = j
          if N then _pc = 3070 else _pc = 1934 end
        elseif _pc == 3437 then
          g = O
          y = "Humanoid"
          G = "FindFirstChild"
          G = n[G]
          G = G(n, y)
          W = G
          if G then _pc = 154 else _pc = 2992 end
        end
      end
    end
  end
end

_FNS[100] = function(w, D)
  local A, E, G, H, J, N, O, Q, W, Z, a, d, f, g, h, i, j, n, p, u, y, z
  local _pc = 459
  while _pc do
    if _pc < 1612 then
      if _pc < 780 then
        if _pc == 175 then
          Q = "_G"
          a = b[Q]
          Q = "GomQuai"
          i = a[Q]
          p = not i
          E = p
          _pc = 1164
        elseif _pc == 307 then
          d = "Humanoid"
          A = n[d]
          d = "Health"
          y = A[d]
          A = 0
          G = y>A
          W = G
          _pc = 1265
        elseif _pc == 308 then
          h = n~=H
          u = Q
          J = h
          if h then _pc = 547 else _pc = 3359 end
        elseif _pc == 401 then
          J = h
          O = z
          _pc = 3359
        elseif _pc == 459 then
          Z = w[1]
          i = B[D[1]]
          p = not i
          E = p
          H = w[2]
          if p then _pc = 1164 else _pc = 175 end
        elseif _pc == 547 then
          g = "table"
          z = O
          G = "Name"
          W = b[g]
          g = "find"
          j = W[g]
          g = n[G]
          W = j(Z, g)
          N = not W
          h = N
          if N then _pc = 780 else _pc = 401 end
        end
      else
        if _pc == 780 then
          j = O
          W = "FindFirstChild"
          g = "HumanoidRootPart"
          W = n[W]
          W = W(n, g)
          N = W
          if W then _pc = 3197 else _pc = 1612 end
        elseif _pc == 1164 then
          if E then _pc = 3235 else _pc = 1692 end
        elseif _pc == 1265 then
          N = W
          O = g
          _pc = 1612
        elseif _pc == 1435 then
          G = "math"
          O = "CFrame"
          N = "CFrame"
          z = J[N]
          g = b[G]
          G = "min"
          W = g[G]
          N = "Lerp"
          G = 25
          g = W(h, G)
          N = z[N]
          j = g/h
          N = N(z, i, j)
          J[O] = N
          z = false
          O = "CanCollide"
          N = 0
          J[O] = z
          z = "Humanoid"
          O = n[z]
          z = "WalkSpeed"
          O[z] = N
          z = "Humanoid"
          O = n[z]
          z = "JumpPower"
          N = 0
          O[z] = N
          N = false
          z = "Humanoid"
          O = n[z]
          z = "AutoRotate"
          O[z] = N
          _pc = 1898
        elseif _pc == 1469 then
          J = "HumanoidRootPart"
          N = "GetPivot"
          O = n[J]
          J = O
          j = "Position"
          N = n[N]
          N = N(n)
          z = N[j]
          j = "Position"
          N = i[j]
          h = z-N
          z = "Magnitude"
          O = h[z]
          h = O
          j = 4
          N = h>j
          z = N
          if N then _pc = 2070 else _pc = 2957 end
        elseif _pc == 1536 then
          i = nil
          E = {}
          H = nil
          p = nil
          Z = nil
          return K(E)
        end
      end
    else
      if _pc < 2347 then
        if _pc == 1612 then
          O = j
          h = N
          _pc = 401
        elseif _pc == 1678 then
          return
        elseif _pc == 1692 then
          p = _C(257, {D[2]})
          E = "pcall"
          O = b[E]
          E = O(p)
          O = "FindFirstChild"
          E = "HumanoidRootPart"
          O = H[O]
          O = O(H, E)
          p = O
          O = not p
          if O then _pc = 1678 else _pc = 2347 end
        elseif _pc == 1857 then
          u = nil
          n = nil
          _pc = 2920
        elseif _pc == 1898 then
          J = nil
          h = nil
          _pc = 1857
        elseif _pc == 2070 then
          j = 250
          N = h<=j
          z = N
          _pc = 2957
        end
      else
        if _pc == 2347 then
          E = "CFrame"
          O = p[E]
          E = "ipairs"
          n = "GetChildren"
          i = O
          O = b[E]
          f = B[D[3]]
          n = f[n]
          u = {n(f)}
          f = {O(K(u))}
          Q = f[3]
          E = f[1]
          a = f[2]
          f = E
          _pc = 2920
        elseif _pc == 2920 then
          Q, n = f(a, Q)
          if Q then _pc = 308 else _pc = 1536 end
        elseif _pc == 2957 then
          if z then _pc = 1435 else _pc = 1898 end
        elseif _pc == 3197 then
          g = O
          G = "FindFirstChild"
          y = "Humanoid"
          G = n[G]
          G = G(n, y)
          W = G
          if G then _pc = 307 else _pc = 1265 end
        elseif _pc == 3235 then
          return
        elseif _pc == 3359 then
          if J then _pc = 1469 else _pc = 1857 end
        end
      end
    end
  end
end

_FNS[101] = function(w, D)
  local E, O, Z
  local _pc = 3204
  while _pc do
    if _pc == 684 then
      Z = "_G"
      E = b[Z]
      Z = "AutoFarm"
      O = E[Z]
      if O then _pc = 2282 else _pc = 1393 end
    elseif _pc == 1296 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 2
      E = O(Z)
      if E then _pc = 684 else _pc = 2916 end
    elseif _pc == 1393 then
      _pc = 1296
    elseif _pc == 2282 then
      O = B[D[1]]
      E = O()
      _pc = 1393
    elseif _pc == 2916 then
      return
    elseif _pc == 3204 then
      _pc = 1296
    end
  end
end

_FNS[102] = function(w, D)
  local E, O, Z
  local _pc = 1333
  while _pc do
    if _pc == 365 then
      return
    elseif _pc == 1095 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .1
      E = O(Z)
      if E then _pc = 2321 else _pc = 365 end
    elseif _pc == 1333 then
      _pc = 1095
    elseif _pc == 2321 then
      Z = _C(258, {D[1];D[2];D[3];D[4]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 1095
    end
  end
end

_FNS[103] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "AutoFarmNearest"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "NearMob"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  i = "_G"
  p = b[i]
  i = "AutoFarmNearest"
  H = p[i]
  Z = nil
  E = O(H)
  return
end

_FNS[104] = function(w, D)
  local E, O, Z
  local _pc = 2896
  while _pc do
    if _pc == 1083 then
      return
    elseif _pc == 1327 then
      E = "pcall"
      Z = _C(259, {D[1];D[2], D[3], D[4]})
      O = b[E]
      E = O(Z)
      _pc = 3011
    elseif _pc == 2896 then
      _pc = 3011
    elseif _pc == 3011 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .1
      E = O(Z)
      if E then _pc = 1327 else _pc = 1083 end
    end
  end
end

_FNS[105] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  O = b[E]
  Z = w[1]
  E = "Bone"
  H = Z
  O[E] = H
  i = "_G"
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "StartBoneNek"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  Z = nil
  p = b[i]
  i = "Bone"
  H = p[i]
  E = O(H)
  return
end

_FNS[106] = function(w, D)
  local E, O, Z
  local _pc = 1403
  while _pc do
    if _pc == 80 then
      return
    elseif _pc == 374 then
      E = "wait"
      Z = .1
      O = b[E]
      E = O(Z)
      if E then _pc = 3138 else _pc = 80 end
    elseif _pc == 1403 then
      _pc = 374
    elseif _pc == 3138 then
      E = "pcall"
      O = b[E]
      Z = _C(260, {D[1], D[2], D[3], D[4]})
      E = O(Z)
      _pc = 374
    end
  end
end

_FNS[107] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "Auto_Random_Bone"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "RanBone"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[108] = function(w, D)
  local E, O, Z
  E = "pcall"
  O = b[E]
  Z = _C(261, {})
  E = O(Z)
  return
end

_FNS[109] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  O = b[E]
  E = "Cake"
  Z = w[1]
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "StartCakeNek"
  i = "_G"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "Cake"
  H = p[i]
  E = O(H)
  return
end

_FNS[110] = function(w, D)
  local E, O, Z
  local _pc = 3103
  while _pc do
    if _pc == 537 then
      return
    elseif _pc == 2040 then
      E = "pcall"
      Z = _C(262, {D[1];D[2], D[3];D[4];D[5];D[6], D[7], D[8]})
      O = b[E]
      E = O(Z)
      _pc = 2661
    elseif _pc == 2661 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .1
      E = O(Z)
      if E then _pc = 2040 else _pc = 537 end
    elseif _pc == 3103 then
      _pc = 2661
    end
  end
end

_FNS[111] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "SpawnCake"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "SpawnCakePrince"
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[112] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  H = Z
  E = "QuestAccept"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Quest"
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[113] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "Factoryy"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  i = "_G"
  O = E[H]
  E = "Factory"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "Factoryy"
  H = p[i]
  E = O(H)
  Z = nil
  return
end

_FNS[114] = function(w, D)
  local E, O, Z
  local _pc = 3311
  while _pc do
    if _pc == 332 then
      return
    elseif _pc == 1376 then
      E = "pcall"
      O = b[E]
      Z = _C(263, {D[1];D[2]})
      E = O(Z)
      _pc = 2914
    elseif _pc == 2914 then
      Z = .1
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 1376 else _pc = 332 end
    elseif _pc == 3311 then
      _pc = 2914
    end
  end
end

_FNS[115] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "SelectMob"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "SMob"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[116] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  O = b[E]
  Z = w[1]
  i = "_G"
  E = "FarmMob"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  Z = nil
  E = "FarmMob"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "FarmMob"
  H = p[i]
  E = O(H)
  return
end

_FNS[117] = function(w, D)
  local E, O, Z
  local _pc = 3312
  while _pc do
    if _pc == 2533 then
      Z = _C(264, {D[1], D[2];D[3]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 2638
    elseif _pc == 2638 then
      E = "wait"
      O = b[E]
      Z = .2
      E = O(Z)
      if E then _pc = 2533 else _pc = 3313 end
    elseif _pc == 3312 then
      _pc = 2638
    elseif _pc == 3313 then
      return
    end
  end
end

_FNS[118] = function(w, D)
  local E, H, O, Z, p
  Z = w[1]
  E = "SelectBoss"
  p = "_G"
  O = Z
  b[E] = O
  H = b[p]
  p = "Settings"
  E = H[p]
  p = Z
  H = "SBoss"
  E[H] = p
  H = "SaveSettings"
  Z = nil
  E = b[H]
  H = E()
  return
end

_FNS[119] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 182
  while _pc do
    if _pc < 1462 then
      if _pc == 56 then
        _pc = 678
      elseif _pc == 182 then
        _pc = 678
      elseif _pc == 233 then
        return
      elseif _pc == 644 then
        Z = B[D[1]]
        H = "FindFirstChild"
        i = "SelectBoss"
        H = Z[H]
        p = b[i]
        H = H(Z, p)
        E = H
        _pc = 3040
      elseif _pc == 678 then
        Z = "task"
        E = b[Z]
        Z = "wait"
        O = E[Z]
        Z = 2
        E = O(Z)
        if E then _pc = 1795 else _pc = 233 end
      elseif _pc == 1043 then
        _pc = 56
      end
    else
      if _pc == 1462 then
        Z = "Status Boss:"
        O = B[D[2]]
        H = "✅ Spawn"
        E = "Update"
        E = O[E]
        E = E(O, Z, H)
        _pc = 1043
      elseif _pc == 1795 then
        Z = "SelectBoss"
        E = b[Z]
        Z = ""
        O = E~=Z
        if O then _pc = 2485 else _pc = 2962 end
      elseif _pc == 2485 then
        p = "workspace"
        i = "SelectBoss"
        H = b[p]
        p = "Enemies"
        Z = H[p]
        p = b[i]
        H = "FindFirstChild"
        H = Z[H]
        H = H(Z, p)
        E = H
        if H then _pc = 3040 else _pc = 644 end
      elseif _pc == 2962 then
        Z = "Pls Select Boss"
        O = B[D[2]]
        H = ""
        E = "Update"
        E = O[E]
        E = E(O, Z, H)
        _pc = 56
      elseif _pc == 3040 then
        if E then _pc = 1462 else _pc = 3233 end
      elseif _pc == 3233 then
        O = B[D[2]]
        H = "❌ Not Spawn"
        Z = "Status Boss:"
        E = "Update"
        E = O[E]
        E = E(O, Z, H)
        _pc = 1043
      end
    end
  end
end

_FNS[120] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "Boss"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Boss"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  i = "_G"
  Z = nil
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "Boss"
  H = p[i]
  E = O(H)
  return
end

_FNS[121] = function(w, D)
  local E, O, Z
  local _pc = 1608
  while _pc do
    if _pc == 590 then
      _pc = 1671
    elseif _pc == 1038 then
      Z = _C(265, {D[1];D[2], D[3]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 590
    elseif _pc == 1608 then
      _pc = 1671
    elseif _pc == 1671 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .2
      E = O(Z)
      if E then _pc = 2165 else _pc = 3186 end
    elseif _pc == 2165 then
      Z = "_G"
      E = b[Z]
      Z = "Boss"
      O = E[Z]
      if O then _pc = 1038 else _pc = 590 end
    elseif _pc == 3186 then
      return
    end
  end
end

_FNS[122] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "SelectMaterial"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "MaterialFarm"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[123] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "FarmMaterial"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  i = "_G"
  E = "AutoMaterial"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "FarmMateterial"
  H = p[i]
  E = O(H)
  return
end

_FNS[124] = function(w, D)
  local E, O, Z
  local _pc = 2621
  while _pc do
    if _pc == 429 then
      E = "pcall"
      O = b[E]
      Z = _C(266, {})
      E = O(Z)
      _pc = 1815
    elseif _pc == 1815 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .5
      E = O(Z)
      if E then _pc = 429 else _pc = 2344 end
    elseif _pc == 2344 then
      return
    elseif _pc == 2621 then
      _pc = 1815
    end
  end
end

_FNS[125] = function(w, D)
  local E, O, Z
  local _pc = 2033
  while _pc do
    if _pc == 124 then
      _pc = 1900
    elseif _pc == 1404 then
      return
    elseif _pc == 1512 then
      E = "pcall"
      Z = _C(267, {D[1], D[2];D[3]})
      O = b[E]
      E = O(Z)
      _pc = 124
    elseif _pc == 1900 then
      Z = .2
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 2580 else _pc = 1404 end
    elseif _pc == 2033 then
      _pc = 1900
    elseif _pc == 2580 then
      Z = "_G"
      E = b[Z]
      Z = "FarmMaterial"
      O = E[Z]
      if O then _pc = 1512 else _pc = 124 end
    end
  end
end

_FNS[126] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "MethodFishing"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "MethodFish"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = {}
  Z = nil
  return K(E)
end

_FNS[127] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  H = Z
  E = "AutoFishing"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "StartFishing"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[128] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 1402
  while _pc do
    if _pc < 1928 then
      if _pc < 756 then
        if _pc < 311 then
          if _pc == 8 then
            O = Q
            if E then _pc = 1628 else _pc = 2195 end
          elseif _pc == 41 then
            Z = i
            O = a
            _pc = 1021
          elseif _pc == 94 then
            O = n
            Q = u
            _pc = 2983
          elseif _pc == 203 then
            a = nil
            Z = nil
            _pc = 1313
          elseif _pc == 310 then
            a = O
            u = "StateFishing"
            f = b[u]
            u = "StartCasting"
            Q = f==u
            i = Q
            if Q then _pc = 41 else _pc = 756 end
          end
        else
          if _pc == 311 then
            Q = "StateFishing"
            a = b[Q]
            Q = "Playing"
            i = a==Q
            Z = i
            _pc = 422
          elseif _pc == 384 then
            a = "midX"
            Z = B[D[3]]
            i = b[a]
            f = "midY"
            Q = b[f]
            f = 30
            a = Q-f
            n = "game"
            p = "SendMouseButtonEvent"
            f = true
            p = Z[p]
            Q = 0
            u = b[n]
            n = 0
            p = p(Z, i, a, Q, f, u, n)
            f = "midY"
            a = "midX"
            i = "task"
            p = b[i]
            i = "wait"
            Z = p[i]
            i = 1
            p = Z(i)
            Z = B[D[3]]
            i = b[a]
            n = "game"
            Q = b[f]
            f = 30
            p = "SendMouseButtonEvent"
            a = Q-f
            Q = 0
            f = false
            u = b[n]
            n = 0
            p = Z[p]
            p = p(Z, i, a, Q, f, u, n)
            p = "wait"
            Z = b[p]
            i = 1
            p = Z(i)
            _pc = 772
          elseif _pc == 422 then
            O = p
            if Z then _pc = 3391 else _pc = 772 end
          elseif _pc == 550 then
            _pc = 2966
          elseif _pc == 739 then
            f = O
            u = "IsA"
            n = "Tool"
            Z = i
            u = a[u]
            u = u(a, n)
            Q = u
            if u then _pc = 3309 else _pc = 1932 end
          end
        end
      else
        if _pc < 1313 then
          if _pc == 756 then
            f = O
            J = "StateFishing"
            n = b[J]
            J = "ReelingIn"
            u = n==J
            Q = u
            if u then _pc = 2983 else _pc = 3388 end
          elseif _pc == 772 then
            _pc = 550
          elseif _pc == 980 then
            z = "StateFishing"
            h = b[z]
            J = not h
            u = J
            _pc = 94
          elseif _pc == 1021 then
            O = p
            if Z then _pc = 384 else _pc = 1709 end
          elseif _pc == 1080 then
            _pc = 2511
          end
        else
          if _pc == 1313 then
            i, a = H(p, i)
            if i then _pc = 739 else _pc = 3247 end
          elseif _pc == 1402 then
            _pc = 2511
          elseif _pc == 1628 then
            Q = "RodFishing"
            E = a
            b[Q] = E
            a = nil
            i = nil
            _pc = 2599
          elseif _pc == 1709 then
            Q = "StateFishing"
            p = O
            a = b[Q]
            Q = "Biting"
            i = a==Q
            Z = i
            if i then _pc = 422 else _pc = 311 end
          elseif _pc == 1791 then
            f = "IsA"
            u = "Tool"
            Q = O
            i = p
            f = a[f]
            f = f(a, u)
            E = f
            if f then _pc = 2166 else _pc = 8 end
          elseif _pc == 1887 then
            f = "EquipWeapon"
            Q = b[f]
            n = "Name"
            Z = nil
            u = a[n]
            f = Q(u)
            a = nil
            _pc = 3247
          end
        end
      end
    else
      if _pc < 2529 then
        if _pc < 2114 then
          if _pc == 1928 then
            i = "_G"
            p = b[i]
            i = "MethodFishing"
            H = p[i]
            p = "Have Animation (Near Water)"
            Z = H==p
            if Z then _pc = 2048 else _pc = 1982 end
          elseif _pc == 1932 then
            O = f
            if Q then _pc = 1887 else _pc = 203 end
          elseif _pc == 1982 then
            a = "_G"
            i = b[a]
            a = "MethodFishing"
            p = i[a]
            i = "No Animation (Your Pos)"
            Z = p==i
            if Z then _pc = 2529 else _pc = 550 end
          elseif _pc == 2048 then
            H = "RodFishing"
            p = "State"
            Z = b[H]
            Q = "StateFishing"
            H = "GetAttribute"
            H = Z[H]
            H = H(Z, p)
            Z = "StateFishing"
            p = O
            b[Z] = H
            a = b[Q]
            Q = "ReeledIn"
            i = a==Q
            Z = i
            if i then _pc = 1021 else _pc = 310 end
          elseif _pc == 2098 then
            Z = "pairs"
            E = "RodFishing"
            O = nil
            Q = "GetChildren"
            b[E] = O
            E = b[Z]
            i = B[D[1]]
            Q = i[Q]
            a = {Q(i)}
            i = {E(K(a))}
            p = i[3]
            H = i[2]
            Z = i[1]
            _pc = 2852
          end
        else
          if _pc == 2114 then
            H = "RodFishing"
            Z = b[H]
            if Z then _pc = 1928 else _pc = 2966 end
          elseif _pc == 2166 then
            n = "ToolTip"
            u = a[n]
            n = "JobTool"
            f = u==n
            E = f
            _pc = 8
          elseif _pc == 2195 then
            i = nil
            a = nil
            _pc = 2852
          elseif _pc == 2314 then
            H = "pairs"
            Z = b[H]
            f = "GetChildren"
            a = B[D[2]]
            f = a[f]
            Q = {f(a)}
            a = {Z(K(Q))}
            H = a[1]
            p = a[2]
            i = a[3]
            _pc = 1313
          elseif _pc == 2511 then
            Z = "task"
            E = b[Z]
            Z = "wait"
            O = E[Z]
            Z = .2
            E = O(Z)
            if E then _pc = 3099 else _pc = 2965 end
          end
        end
      else
        if _pc < 2983 then
          if _pc == 2529 then
            i = B[D[4]]
            a = "FishReplicated"
            p = i[a]
            i = "FishingRequest"
            Z = p[i]
            i = "StartCasting"
            p = "InvokeServer"
            p = Z[p]
            p = p(Z, i)
            a = "FishReplicated"
            u = "CFrame"
            i = "task"
            p = b[i]
            i = "wait"
            Z = p[i]
            i = .5
            p = Z(i)
            i = B[D[4]]
            p = i[a]
            i = "FishingRequest"
            Z = p[i]
            f = B[D[5]]
            p = "InvokeServer"
            Q = f[u]
            p = Z[p]
            i = "CastLineAtLocation"
            f = "Position"
            a = Q[f]
            Q = 100
            f = true
            p = p(Z, i, a, Q, f)
            i = "task"
            p = b[i]
            i = "wait"
            Z = p[i]
            i = .1
            a = "FishReplicated"
            p = Z(i)
            i = B[D[4]]
            p = i[a]
            i = "FishingRequest"
            Z = p[i]
            i = "Catching"
            a = 1
            p = "InvokeServer"
            p = Z[p]
            p = p(Z, i, a)
            i = "task"
            p = b[i]
            a = "FishReplicated"
            i = "wait"
            Z = p[i]
            i = .6
            p = Z(i)
            i = B[D[4]]
            p = i[a]
            a = 1
            i = "FishingRequest"
            Z = p[i]
            p = "InvokeServer"
            i = "Catch"
            p = Z[p]
            p = p(Z, i, a)
            _pc = 550
          elseif _pc == 2599 then
            p = "RodFishing"
            H = b[p]
            Z = not H
            if Z then _pc = 2314 else _pc = 2114 end
          elseif _pc == 2852 then
            p, a = Z(H, p)
            if p then _pc = 1791 else _pc = 2599 end
          elseif _pc == 2965 then
            return
          elseif _pc == 2966 then
            _pc = 1080
          end
        else
          if _pc == 2983 then
            O = f
            i = Q
            _pc = 41
          elseif _pc == 3099 then
            Z = "_G"
            E = b[Z]
            Z = "AutoFishing"
            O = E[Z]
            if O then _pc = 2098 else _pc = 1080 end
          elseif _pc == 3247 then
            _pc = 2114
          elseif _pc == 3309 then
            J = "ToolTip"
            n = a[J]
            J = "JobTool"
            u = n==J
            Q = u
            _pc = 1932
          elseif _pc == 3388 then
            z = "StateFishing"
            h = b[z]
            n = O
            z = "Idle"
            J = h==z
            u = J
            if J then _pc = 94 else _pc = 980 end
          elseif _pc == 3391 then
            i = B[D[4]]
            a = "FishReplicated"
            p = i[a]
            a = 1
            i = "FishingRequest"
            Z = p[i]
            i = "Catching"
            p = "InvokeServer"
            p = Z[p]
            p = p(Z, i, a)
            i = "task"
            p = b[i]
            i = "wait"
            Z = p[i]
            i = .6
            p = Z(i)
            a = "FishReplicated"
            i = B[D[4]]
            p = i[a]
            i = "FishingRequest"
            Z = p[i]
            p = "InvokeServer"
            a = 1
            i = "Catch"
            p = Z[p]
            p = p(Z, i, a)
            _pc = 772
          end
        end
      end
    end
  end
end

_FNS[129] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  O = b[E]
  Z = w[1]
  E = "AutoElitehunter"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "Elite"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  i = "_G"
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "AutoElitehunter"
  H = p[i]
  E = O(H)
  return
end

_FNS[130] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 316
  while _pc do
    if _pc < 2110 then
      if _pc < 846 then
        if _pc < 428 then
          if _pc == 217 then
            H = "Elitelist"
            E = "GetMobAlive"
            O = b[E]
            Z = b[H]
            E = O(Z)
            O = "v"
            Z = "v"
            b[O] = E
            O = b[Z]
            if O then _pc = 2110 else _pc = 1163 end
          elseif _pc == 297 then
            _pc = 3326
          elseif _pc == 316 then
            _pc = 3288
          elseif _pc == 404 then
            if E then _pc = 2450 else _pc = 217 end
          end
        else
          if _pc == 428 then
            O = H
            E = Z
            _pc = 404
          elseif _pc == 466 then
            if E then _pc = 3436 else _pc = 3326 end
          elseif _pc == 695 then
            O = p
            Z = H
            _pc = 3258
          elseif _pc == 735 then
            _pc = 297
          elseif _pc == 820 then
            H = .1
            Z = "wait"
            O = b[Z]
            Z = O(H)
            H = B[D[3]]
            p = "Remotes"
            Z = H[p]
            H = "CommF_"
            O = Z[H]
            H = "EliteHunter"
            Z = "InvokeServer"
            Z = O[Z]
            Z = Z(O, H)
            _pc = 2552
          end
        end
      else
        if _pc < 1522 then
          if _pc == 846 then
            return
          elseif _pc == 1061 then
            p = O
            u = "v"
            f = b[u]
            u = "Humanoid"
            Q = f[u]
            f = "Health"
            a = Q[f]
            Q = 0
            i = a<=Q
            H = i
            if i then _pc = 695 else _pc = 2159 end
          elseif _pc == 1163 then
            H = "_G"
            Z = b[H]
            H = "HopElite"
            O = Z[H]
            if O then _pc = 2514 else _pc = 735 end
          elseif _pc == 1252 then
            i = "CheckItemPlayer"
            a = "Fist of Darkness"
            p = b[i]
            i = p(a)
            H = O
            Z = i
            if i then _pc = 428 else _pc = 2178 end
          end
        else
          if _pc == 1522 then
            f = "God's Chalice"
            Q = "CheckItemPlayer"
            a = b[Q]
            Q = a(f)
            p = Q
            _pc = 2629
          elseif _pc == 1571 then
            _pc = 297
          elseif _pc == 1719 then
            H = "World3"
            Z = b[H]
            E = Z
            _pc = 466
          elseif _pc == 1953 then
            if Z then _pc = 3052 else _pc = 2245 end
          elseif _pc == 1980 then
            a = "_G"
            H = "task"
            Z = b[H]
            H = "wait"
            O = Z[H]
            H = .2
            Z = O(H)
            p = "v"
            Z = "KillMobAlive"
            O = b[Z]
            H = b[p]
            i = b[a]
            a = "AutoElitehunter"
            p = i[a]
            a = "v"
            Z = O(H, p)
            i = b[a]
            a = "Parent"
            p = i[a]
            H = not p
            Z = H
            if H then _pc = 3258 else _pc = 1061 end
          end
        end
      end
    else
      if _pc < 2629 then
        if _pc < 2245 then
          if _pc == 2110 then
            a = "Diablo"
            i = "CheckHasQuest"
            p = b[i]
            i = p(a)
            H = not i
            Z = H
            if H then _pc = 2183 else _pc = 1953 end
          elseif _pc == 2159 then
            f = "_G"
            Q = b[f]
            f = "AutoElitehunter"
            a = Q[f]
            i = not a
            H = i
            _pc = 695
          elseif _pc == 2178 then
            i = O
            f = "Sweet Chalice"
            Q = "CheckItemPlayer"
            a = b[Q]
            Q = a(f)
            p = Q
            if Q then _pc = 2629 else _pc = 1522 end
          elseif _pc == 2183 then
            Q = "CheckHasQuest"
            f = "Deandre"
            a = b[Q]
            p = O
            Q = a(f)
            i = not Q
            H = i
            if i then _pc = 3211 else _pc = 2765 end
          end
        else
          if _pc == 2245 then
            _pc = 1980
          elseif _pc == 2450 then
            _pc = 846
          elseif _pc == 2514 then
            H = 1
            Z = "wait"
            O = b[Z]
            Z = O(H)
            Z = "Hop"
            O = b[Z]
            Z = O()
            _pc = 735
          elseif _pc == 2552 then
            _pc = 1571
          elseif _pc == 2617 then
            p = "_G"
            H = b[p]
            p = "AutoElitehunter"
            Z = H[p]
            E = Z
            if Z then _pc = 1719 else _pc = 466 end
          end
        end
      else
        if _pc < 3211 then
          if _pc == 2629 then
            O = i
            Z = p
            _pc = 428
          elseif _pc == 2765 then
            Z = H
            O = p
            _pc = 1953
          elseif _pc == 2973 then
            _pc = 1571
          elseif _pc == 3052 then
            p = "PosQuestElite"
            a = "PosQuestElite"
            O = B[D[1]]
            H = b[p]
            Q = "Position"
            Z = O(H)
            i = b[a]
            a = "Position"
            p = i[a]
            a = B[D[2]]
            i = a[Q]
            H = p-i
            p = "Magnitude"
            Z = H[p]
            H = 3
            O = Z<=H
            if O then _pc = 820 else _pc = 2552 end
          end
        else
          if _pc == 3211 then
            Q = "CheckHasQuest"
            f = "Urban"
            a = b[Q]
            Q = a(f)
            i = not Q
            H = i
            _pc = 2765
          elseif _pc == 3258 then
            if Z then _pc = 2973 else _pc = 1980 end
          elseif _pc == 3288 then
            E = "wait"
            O = b[E]
            Z = .2
            E = O(Z)
            if E then _pc = 2617 else _pc = 846 end
          elseif _pc == 3326 then
            _pc = 3288
          elseif _pc == 3436 then
            p = "_G"
            H = b[p]
            p = "StopElite"
            Z = H[p]
            E = Z
            if Z then _pc = 1252 else _pc = 404 end
          end
        end
      end
    end
  end
end

_FNS[131] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "StopElite"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "StopElite"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[132] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  E = "HopElite"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "HopElite"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[133] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  E = "ValueChest"
  Z = w[1]
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "ValueChestHop"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[134] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  i = "_G"
  E = "AutoCollectChest"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "ChestT"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  Z = nil
  p = b[i]
  i = "AutoCollectChest"
  H = p[i]
  E = O(H)
  return
end

_FNS[135] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 1154
  while _pc do
    if _pc < 1881 then
      if _pc < 1150 then
        if _pc < 798 then
          if _pc == 160 then
            _pc = 997
          elseif _pc == 601 then
            z = "_G"
            h = b[z]
            z = "AutoCollectChest"
            J = h[z]
            Q = not J
            i = Q
            _pc = 2461
          elseif _pc == 643 then
            E = "GetTagged"
            O = B[D[2]]
            E = O[E]
            H = "math"
            Z = "_ChestTagged"
            E = E(O, Z)
            O = "GetChest"
            b[O] = E
            Z = b[H]
            H = "huge"
            O = Z[H]
            f = "_G"
            H = "DistanceChest"
            Z = nil
            b[H] = O
            H = "NearChest"
            p = O
            b[H] = Z
            Q = b[f]
            f = "Settings"
            a = Q[f]
            Q = "StopChest"
            i = a[Q]
            H = i
            if i then _pc = 1030 else _pc = 2027 end
          elseif _pc == 664 then
            J = "God's Chalice"
            n = "CheckItemPlayer"
            u = b[n]
            n = u(J)
            Q = n
            _pc = 1881
          end
        else
          if _pc == 798 then
            H = nil
            Q = nil
            _pc = 2912
          elseif _pc == 839 then
            J = "GetPivot"
            h = "Position"
            z = "Position"
            J = Q[J]
            J = J(Q)
            H = a
            n = J[h]
            h = B[D[1]]
            J = h[z]
            u = n-J
            n = "Magnitude"
            f = u[n]
            z = "IsDisabled"
            n = O
            u = "NearDistanceChest"
            h = "GetAttribute"
            b[u] = f
            h = Q[h]
            h = h(Q, z)
            J = not h
            u = J
            if J then _pc = 2495 else _pc = 1219 end
          elseif _pc == 867 then
            i = "_G"
            p = b[i]
            i = "HopFarmChest"
            H = p[i]
            if H then _pc = 2564 else _pc = 3291 end
          elseif _pc == 997 then
            _pc = 3223
          elseif _pc == 1030 then
            f = "CheckItemPlayer"
            Q = b[f]
            a = O
            u = "Fist of Darkness"
            f = Q(u)
            i = f
            if f then _pc = 2212 else _pc = 3363 end
          end
        end
      else
        if _pc < 1603 then
          if _pc == 1150 then
            return
          elseif _pc == 1154 then
            _pc = 3161
          elseif _pc == 1219 then
            O = n
            if u then _pc = 3034 else _pc = 798 end
          elseif _pc == 1232 then
            _pc = 1921
          elseif _pc == 1534 then
            f = "GetChest"
            p = "ipairs"
            H = b[p]
            Q = b[f]
            f = {H(Q)}
            i = f[2]
            p = f[1]
            a = f[3]
            _pc = 2912
          end
        else
          if _pc == 1603 then
            p = "NearChest"
            H = b[p]
            if H then _pc = 1647 else _pc = 160 end
          elseif _pc == 1647 then
            _pc = 2758
          elseif _pc == 1726 then
            Z = "_G"
            E = b[Z]
            Z = "AutoCollectChest"
            O = E[Z]
            if O then _pc = 3423 else _pc = 3223 end
          elseif _pc == 1820 then
            p = O
            Q = "_G"
            a = b[Q]
            Q = "HopFarmChest"
            i = a[Q]
            H = i
            if i then _pc = 2393 else _pc = 2235 end
          elseif _pc == 1862 then
            a = O
            h = "NearChest"
            J = b[h]
            Q = not J
            i = Q
            if Q then _pc = 2461 else _pc = 601 end
          end
        end
      end
    else
      if _pc < 2564 then
        if _pc < 2235 then
          if _pc == 1881 then
            i = Q
            O = f
            _pc = 2212
          elseif _pc == 1921 then
            return
          elseif _pc == 2027 then
            O = p
            if H then _pc = 1232 else _pc = 1820 end
          elseif _pc == 2212 then
            O = a
            H = i
            _pc = 2027
          end
        else
          if _pc == 2235 then
            O = p
            if H then _pc = 2325 else _pc = 1534 end
          elseif _pc == 2325 then
            p = "Hop"
            H = b[p]
            p = H()
            _pc = 997
          elseif _pc == 2393 then
            Q = "CountChest"
            a = b[Q]
            u = "_G"
            f = b[u]
            u = "ValueChest"
            Q = f[u]
            i = a>=Q
            H = i
            _pc = 2235
          elseif _pc == 2461 then
            H = i
            O = a
            _pc = 3395
          elseif _pc == 2495 then
            z = "NearDistanceChest"
            h = b[z]
            N = "DistanceChest"
            z = b[N]
            J = h<z
            u = J
            _pc = 1219
          end
        end
      else
        if _pc < 3223 then
          if _pc == 2564 then
            H = 1
            p = "CountChest"
            b[p] = H
            _pc = 3291
          elseif _pc == 2758 then
            i = "task"
            h = "NearChest"
            p = b[i]
            Q = "CFrame"
            i = "wait"
            H = p[i]
            i = .2
            p = H(i)
            H = B[D[3]]
            a = b[Q]
            Q = "new"
            i = a[Q]
            J = b[h]
            h = "GetPivot"
            h = J[h]
            h = h(J)
            J = "Position"
            Q = h[J]
            a = {i(Q)}
            p = H(K(a))
            p = O
            a = "NearChest"
            i = b[a]
            a = "GetAttribute"
            a = i[a]
            Q = "IsDisabled"
            a = a(i, Q)
            H = a
            if a then _pc = 3395 else _pc = 1862 end
          elseif _pc == 2912 then
            a, Q = p(i, a)
            if a then _pc = 839 else _pc = 1603 end
          elseif _pc == 3034 then
            n = "NearDistanceChest"
            u = b[n]
            J = "DistanceChest"
            b[J] = u
            n = Q
            J = "NearChest"
            b[J] = n
            _pc = 798
          elseif _pc == 3161 then
            Z = .2
            E = "wait"
            O = b[E]
            E = O(Z)
            if E then _pc = 1726 else _pc = 1921 end
          end
        else
          if _pc == 3223 then
            _pc = 3161
          elseif _pc == 3291 then
            _pc = 160
          elseif _pc == 3363 then
            f = O
            n = "CheckItemPlayer"
            J = "Sweet Chalice"
            u = b[n]
            n = u(J)
            Q = n
            if n then _pc = 1881 else _pc = 664 end
          elseif _pc == 3395 then
            O = p
            if H then _pc = 867 else _pc = 2758 end
          elseif _pc == 3423 then
            E = B[D[1]]
            O = not E
            if O then _pc = 1150 else _pc = 643 end
          end
        end
      end
    end
  end
end

_FNS[136] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 147
  while _pc do
    if _pc < 1466 then
      if _pc == 0 then
        if E then _pc = 1466 else _pc = 2404 end
      elseif _pc == 147 then
        _pc = 1036
      elseif _pc == 918 then
        Z = B[D[1]]
        E = Z
        if Z then _pc = 3409 else _pc = 0 end
      elseif _pc == 1036 then
        Z = "task"
        E = b[Z]
        Z = "wait"
        O = E[Z]
        Z = 1.5
        E = O(Z)
        if E then _pc = 3086 else _pc = 3152 end
      elseif _pc == 1331 then
        _pc = 1036
      end
    else
      if _pc == 1466 then
        i = "Enum"
        O = B[D[2]]
        p = b[i]
        i = "HumanoidStateType"
        E = "ChangeState"
        H = p[i]
        p = "Jumping"
        Z = H[p]
        E = O[E]
        E = E(O, Z)
        _pc = 2404
      elseif _pc == 2404 then
        _pc = 1331
      elseif _pc == 3086 then
        Z = "_G"
        E = b[Z]
        Z = "AutoCollectChest"
        O = E[Z]
        if O then _pc = 918 else _pc = 1331 end
      elseif _pc == 3152 then
        return
      elseif _pc == 3409 then
        H = "FindFirstChild"
        p = "Humanoid"
        Z = B[D[1]]
        H = Z[H]
        H = H(Z, p)
        E = H
        _pc = 0
      end
    end
  end
end

_FNS[137] = function(w, D)
  local E, H, O, Z
  H = "_G"
  E = b[H]
  Z = w[1]
  H = "Settings"
  O = E[H]
  E = "StopChest"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[138] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  H = Z
  E = "HopFarmChest"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "HopChest"
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[139] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  O = b[E]
  E = "Auto_Saber"
  Z = w[1]
  H = Z
  O[E] = H
  i = "_G"
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Saber"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "Auto_Saber"
  H = p[i]
  Z = nil
  E = O(H)
  return
end

_FNS[140] = function(w, D)
  local E, O, Z
  local _pc = 1013
  while _pc do
    if _pc == 1013 then
      _pc = 2794
    elseif _pc == 1558 then
      E = "pcall"
      O = b[E]
      Z = _C(268, {D[1];D[2];D[3], D[4], D[5];D[6], D[7], D[8]})
      E = O(Z)
      _pc = 2794
    elseif _pc == 2700 then
      return
    elseif _pc == 2794 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .2
      E = O(Z)
      if E then _pc = 1558 else _pc = 2700 end
    end
  end
end

_FNS[141] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  i = "_G"
  H = Z
  O = b[E]
  E = "FarmRengoku"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "Rengoku"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "FarmRengoku"
  H = p[i]
  E = O(H)
  Z = nil
  return
end

_FNS[142] = function(w, D)
  local E, O, Z
  local _pc = 2684
  while _pc do
    if _pc == 263 then
      return
    elseif _pc == 1631 then
      E = "pcall"
      Z = _C(269, {D[1], D[2], D[3], D[4]})
      O = b[E]
      E = O(Z)
      _pc = 2399
    elseif _pc == 2399 then
      E = "wait"
      Z = .2
      O = b[E]
      E = O(Z)
      if E then _pc = 1631 else _pc = 263 end
    elseif _pc == 2684 then
      _pc = 2399
    end
  end
end

_FNS[143] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  H = Z
  E = "AutoYama"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Yama"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[144] = function(w, D)
  local E, O, Z
  local _pc = 315
  while _pc do
    if _pc == 315 then
      _pc = 386
    elseif _pc == 386 then
      Z = .1
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 954 else _pc = 2802 end
    elseif _pc == 954 then
      Z = _C(270, {D[1];D[2], D[3], D[4]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 386
    elseif _pc == 2802 then
      return
    end
  end
end

_FNS[145] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "BuyLegendarySword"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "BuyLegenSword"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[146] = function(w, D)
  local E, O, Z
  local _pc = 1258
  while _pc do
    if _pc == 437 then
      E = "pcall"
      Z = _C(271, {D[1], D[2], D[3]})
      O = b[E]
      E = O(Z)
      _pc = 1447
    elseif _pc == 1258 then
      _pc = 1447
    elseif _pc == 1447 then
      E = "wait"
      O = b[E]
      Z = .2
      E = O(Z)
      if E then _pc = 437 else _pc = 2293 end
    elseif _pc == 2293 then
      return
    end
  end
end

_FNS[147] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  Z = w[1]
  O = b[E]
  E = "NpcLegendarySword"
  H = Z
  O[E] = H
  i = "_G"
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "TpNpcLegenSword"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "NpcLegendarySword"
  H = p[i]
  E = O(H)
  return
end

_FNS[148] = function(w, D)
  local E, O, Z
  local _pc = 66
  while _pc do
    if _pc == 66 then
      _pc = 1306
    elseif _pc == 812 then
      return
    elseif _pc == 1306 then
      E = "wait"
      O = b[E]
      Z = .3
      E = O(Z)
      if E then _pc = 1972 else _pc = 812 end
    elseif _pc == 1972 then
      E = "pcall"
      O = b[E]
      Z = _C(272, {D[1]})
      E = O(Z)
      _pc = 1306
    end
  end
end

_FNS[149] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 1029
  while _pc do
    if _pc == 64 then
      return
    elseif _pc == 461 then
      H = "Remotes"
      Z = B[D[2]]
      E = Z[H]
      Z = "CommF_"
      O = E[Z]
      H = "2"
      E = "InvokeServer"
      Z = "MysteriousMan"
      E = O[E]
      E = E(O, Z, H)
      Z = .2
      E = "wait"
      O = b[E]
      E = O(Z)
      _pc = 64
    elseif _pc == 1029 then
      H = "True Triple Katana"
      E = B[D[1]]
      Z = E(H)
      O = not Z
      if O then _pc = 461 else _pc = 3125 end
    elseif _pc == 3125 then
      p = "Title"
      f = "Duration"
      a = "Text"
      O = B[D[3]]
      i = "Blue X Hub"
      E = "SetCore"
      Q = "Done True Triple Katana"
      E = O[E]
      Z = "SendNotification"
      n = "Icon"
      J = "rbxassetid://112260905957264"
      u = 5
      H = {[p]=i;[a]=Q, [f]=u, [n]=J}
      E = E(O, Z, H)
      _pc = 64
    end
  end
end

_FNS[150] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "HopFarmSword"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "HopSword"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[151] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "BuyUnlockHaki"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Haki"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[152] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 3172
  while _pc do
    if _pc < 1920 then
      if _pc == 52 then
        Z = "_G"
        E = b[Z]
        Z = "BuyUnlockHaki"
        O = E[Z]
        if O then _pc = 1179 else _pc = 2328 end
      elseif _pc == 225 then
        Q = "_G"
        p = O
        a = b[Q]
        Q = "BuyUnlockHaki"
        i = a[Q]
        H = i
        if i then _pc = 505 else _pc = 2192 end
      elseif _pc == 382 then
        Z = .1
        E = "wait"
        O = b[E]
        E = O(Z)
        if E then _pc = 52 else _pc = 3392 end
      elseif _pc == 505 then
        Q = "World1"
        a = b[Q]
        i = not a
        H = i
        _pc = 2192
      elseif _pc == 802 then
        E = "wait"
        O = b[E]
        H = 3
        E = O(H)
        E = "Hop"
        O = b[E]
        E = O()
        _pc = 2191
      elseif _pc == 1179 then
        H = 2
        Z = "ColorsDealer"
        E = 1
        p = "2"
        O = {[E]=Z, [H]=p}
        i = "ReplicatedStorage"
        Z = O
        p = "game"
        H = b[p]
        p = "GetService"
        p = H[p]
        p = p(H, i)
        H = "Remotes"
        E = p[H]
        i = "_G"
        p = "unpack"
        H = "CommF_"
        O = E[H]
        H = b[p]
        p = {H(Z)}
        E = "InvokeServer"
        E = O[E]
        E = E(O, K(p))
        p = b[i]
        i = "BuyUnlockHakiHop"
        H = p[i]
        E = H
        if H then _pc = 225 else _pc = 1920 end
      end
    else
      if _pc == 1920 then
        if E then _pc = 802 else _pc = 2191 end
      elseif _pc == 2191 then
        Z = nil
        _pc = 2328
      elseif _pc == 2192 then
        E = H
        O = p
        _pc = 1920
      elseif _pc == 2328 then
        _pc = 382
      elseif _pc == 3172 then
        _pc = 382
      elseif _pc == 3392 then
        return
      end
    end
  end
end

_FNS[153] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "BuyUnlockHakiHop"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "HakiHop"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[154] = function(w, D)
  local E, H, O, Z, i, p
  E = "_G"
  Z = w[1]
  i = "_G"
  O = b[E]
  H = Z
  E = "Auto_Rainbow_Haki"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "Rain"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  Z = nil
  p = b[i]
  i = "Auto_Rainbow_Haki"
  H = p[i]
  E = O(H)
  return
end

_FNS[155] = function(w, D)
  local E, O, Z
  local _pc = 694
  while _pc do
    if _pc == 170 then
      E = "pcall"
      Z = _C(273, {D[1], D[2], D[3]})
      O = b[E]
      E = O(Z)
      _pc = 3024
    elseif _pc == 694 then
      _pc = 3024
    elseif _pc == 1171 then
      return
    elseif _pc == 3024 then
      Z = .2
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 170 else _pc = 1171 end
    end
  end
end

_FNS[156] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "Random_Auto"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "RanFruit"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[157] = function(w, D)
  local E, O, Z
  E = "pcall"
  O = b[E]
  Z = _C(274, {D[1]})
  E = O(Z)
  return
end

_FNS[158] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  H = Z
  E = "CloseFruitsRandom"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "CloseRandom"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[159] = function(w, D)
  local E, O, Z
  local _pc = 992
  while _pc do
    if _pc == 463 then
      E = "pcall"
      Z = _C(275, {D[1]})
      O = b[E]
      E = O(Z)
      _pc = 1317
    elseif _pc == 992 then
      _pc = 1317
    elseif _pc == 1317 then
      E = "wait"
      Z = 3
      O = b[E]
      E = O(Z)
      if E then _pc = 463 else _pc = 3190 end
    elseif _pc == 3190 then
      return
    end
  end
end

_FNS[160] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  H = Z
  O = b[E]
  E = "AutoStoreFruit"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Store"
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[161] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 433
  while _pc do
    if _pc < 2126 then
      if _pc < 698 then
        if _pc == 169 then
          if Q then _pc = 655 else _pc = 2976 end
        elseif _pc == 224 then
          u = "GetAttribute"
          u = a[u]
          O = B[D[3]]
          n = "OriginalName"
          f = "StoreFruit"
          Q = "InvokeServer"
          Q = O[Q]
          u = u(a, n)
          Q = Q(O, f, u, a)
          Q = "wait"
          f = 1
          O = b[Q]
          Q = O(f)
          _pc = 760
        elseif _pc == 403 then
          Z = "ipairs"
          Q = "GetChildren"
          O = b[Z]
          i = B[D[4]]
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          H = i[2]
          p = i[3]
          Z = i[1]
          _pc = 3361
        elseif _pc == 433 then
          _pc = 1871
        elseif _pc == 655 then
          f = "CheckFruitsStore"
          h = "Data"
          Q = b[f]
          f = Q(a)
          J = B[D[2]]
          n = J[h]
          J = "FruitCap"
          u = n[J]
          n = "Value"
          Q = u[n]
          O = f<Q
          if O then _pc = 224 else _pc = 760 end
        elseif _pc == 657 then
          i = H
          u = "Tool"
          f = "IsA"
          f = a[f]
          f = f(a, u)
          Q = f
          if f then _pc = 2465 else _pc = 169 end
        end
      else
        if _pc == 698 then
          if Q then _pc = 2126 else _pc = 1937 end
        elseif _pc == 760 then
          _pc = 2976
        elseif _pc == 1375 then
          H, a = p(Z, H)
          if H then _pc = 657 else _pc = 403 end
        elseif _pc == 1838 then
          Z = "_G"
          E = b[Z]
          Z = "AutoStoreFruit"
          O = E[Z]
          if O then _pc = 3344 else _pc = 2173 end
        elseif _pc == 1871 then
          Z = "task"
          E = b[Z]
          Z = "wait"
          O = E[Z]
          Z = .2
          E = O(Z)
          if E then _pc = 1838 else _pc = 2898 end
        elseif _pc == 1937 then
          i = nil
          a = nil
          _pc = 3361
        end
      end
    else
      if _pc < 2898 then
        if _pc == 2126 then
          f = "CheckFruitsStore"
          Q = b[f]
          h = "Data"
          f = Q(a)
          J = B[D[2]]
          n = J[h]
          J = "FruitCap"
          u = n[J]
          n = "Value"
          Q = u[n]
          O = f<Q
          if O then _pc = 3082 else _pc = 2382 end
        elseif _pc == 2173 then
          _pc = 1871
        elseif _pc == 2312 then
          u = "Name"
          n = "Fruit"
          f = a[u]
          u = "find"
          u = f[u]
          u = u(f, n)
          Q = u
          _pc = 698
        elseif _pc == 2382 then
          _pc = 1937
        elseif _pc == 2465 then
          u = "Name"
          n = "Fruit"
          f = a[u]
          u = "find"
          u = f[u]
          u = u(f, n)
          Q = u
          _pc = 169
        elseif _pc == 2680 then
          _pc = 2173
        end
      else
        if _pc == 2898 then
          return
        elseif _pc == 2976 then
          i = nil
          a = nil
          _pc = 1375
        elseif _pc == 3082 then
          O = B[D[3]]
          u = "GetAttribute"
          u = a[u]
          Q = "InvokeServer"
          Q = O[Q]
          f = "StoreFruit"
          n = "OriginalName"
          u = u(a, n)
          Q = Q(O, f, u, a)
          Q = "wait"
          O = b[Q]
          f = 1
          Q = O(f)
          _pc = 2382
        elseif _pc == 3111 then
          i = p
          u = "Tool"
          f = "IsA"
          f = a[f]
          f = f(a, u)
          Q = f
          if f then _pc = 2312 else _pc = 698 end
        elseif _pc == 3344 then
          E = "ipairs"
          a = "GetChildren"
          O = b[E]
          p = B[D[1]]
          a = p[a]
          i = {a(p)}
          p = {O(K(i))}
          Z = p[2]
          E = p[1]
          H = p[3]
          p = E
          _pc = 1375
        elseif _pc == 3361 then
          p, a = Z(H, p)
          if p then _pc = 3111 else _pc = 2680 end
        end
      end
    end
  end
end

_FNS[162] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2979
  while _pc do
    if _pc < 1575 then
      if _pc == 118 then
        W = "OriginalName"
        j = "StorageKey"
        N = u[j]
        j = "GetAttribute"
        j = Z[j]
        j = j(Z, W)
        z = N==j
        J = z
        _pc = 215
      elseif _pc == 185 then
        O = B[D[1]]
        E = "GetItems"
        p = B[D[2]]
        E = O[E]
        i = "QUANTITY"
        H = p[i]
        E = E(O, H)
        H = E
        E = "pairs"
        O = b[E]
        a = {O(H)}
        p = a[2]
        i = a[3]
        E = a[1]
        a = E
        _pc = 1575
      elseif _pc == 215 then
        n = J
        O = h
        _pc = 1526
      elseif _pc == 377 then
        H = nil
        _pc = 1532
      elseif _pc == 1526 then
        if n then _pc = 2845 else _pc = 2886 end
      elseif _pc == 1532 then
        H = 0
        return K({H})
      end
    else
      if _pc == 1575 then
        i, f = a(p, i)
        if i then _pc = 2864 else _pc = 377 end
      elseif _pc == 2032 then
        h = O
        j = "Type"
        N = u[j]
        j = "PhysicalMoveset"
        z = N==j
        J = z
        if z then _pc = 118 else _pc = 215 end
      elseif _pc == 2845 then
        h = "Value"
        J = f[h]
        h = 1
        n = J or h
        return K({n})
      elseif _pc == 2864 then
        n = "getDataFromId"
        Q = i
        J = "ItemId"
        u = B[D[3]]
        O = u[n]
        n = f[J]
        u = O(n)
        O = "unwrap"
        O = u[O]
        O = O(u)
        u = O
        n = u
        if u then _pc = 2032 else _pc = 1526 end
      elseif _pc == 2886 then
        u = nil
        Q = nil
        f = nil
        _pc = 1575
      elseif _pc == 2979 then
        Z = w[1]
        H = "IsInitialized"
        E = B[D[1]]
        O = E[H]
        if O then _pc = 185 else _pc = 1532 end
      end
    end
  end
end

_FNS[163] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "TweenFruits"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  i = "_G"
  O = E[H]
  H = Z
  E = "FruitTween"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "TweenFruits"
  H = p[i]
  E = O(H)
  return
end

_FNS[164] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2818
  while _pc do
    if _pc < 1661 then
      if _pc < 581 then
        if _pc == 34 then
          E = "wait"
          Z = .1
          O = b[E]
          E = O(Z)
          if E then _pc = 1854 else _pc = 675 end
        elseif _pc == 79 then
          u = "FindFirstChild"
          u = Q[u]
          n = "Handle"
          u = u(Q, n)
          f = u
          _pc = 506
        elseif _pc == 187 then
          i = not Z
          p = O
          H = i
          if i then _pc = 916 else _pc = 1661 end
        elseif _pc == 481 then
          i = 5
          p = "wait"
          H = b[p]
          p = H(i)
          p = "Hop"
          H = b[p]
          p = H()
          _pc = 3269
        elseif _pc == 506 then
          if f then _pc = 3463 else _pc = 581 end
        end
      else
        if _pc == 581 then
          Q = nil
          a = nil
          _pc = 3216
        elseif _pc == 675 then
          return
        elseif _pc == 916 then
          Q = "_G"
          a = b[Q]
          Q = "HopFruits"
          i = a[Q]
          H = i
          _pc = 1661
        elseif _pc == 1102 then
          a = p
          J = "string"
          n = b[J]
          J = "find"
          h = "Name"
          u = n[J]
          J = Q[h]
          h = "Fruit"
          n = u(J, h)
          f = n
          if n then _pc = 79 else _pc = 506 end
        elseif _pc == 1247 then
          _pc = 34
        elseif _pc == 1361 then
          _pc = 581
        end
      end
    else
      if _pc < 3032 then
        if _pc == 1661 then
          O = p
          if H then _pc = 481 else _pc = 3269 end
        elseif _pc == 1679 then
          n = "task"
          h = "Handle"
          u = b[n]
          n = "wait"
          f = u[n]
          n = .2
          u = f(n)
          f = B[D[1]]
          J = Q[h]
          h = "CFrame"
          n = J[h]
          u = f(n)
          u = O
          h = "Parent"
          J = Q[h]
          n = not J
          f = n
          if n then _pc = 3179 else _pc = 3101 end
        elseif _pc == 1854 then
          Z = "_G"
          E = b[Z]
          Z = "TweenFruits"
          O = E[Z]
          if O then _pc = 2749 else _pc = 1247 end
        elseif _pc == 2749 then
          Q = "GetChildren"
          E = "pairs"
          O = false
          Z = O
          O = b[E]
          a = "workspace"
          i = b[a]
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          E = i[1]
          p = i[3]
          H = i[2]
          i = E
          _pc = 3216
        elseif _pc == 2818 then
          _pc = 34
        elseif _pc == 2964 then
          j = "_G"
          N = b[j]
          j = "TweenFruits"
          z = N[j]
          h = not z
          n = h
          _pc = 3032
        end
      else
        if _pc == 3032 then
          f = n
          O = J
          _pc = 3179
        elseif _pc == 3101 then
          N = "Parent"
          j = "workspace"
          z = Q[N]
          J = O
          N = b[j]
          h = z~=N
          n = h
          if h then _pc = 3032 else _pc = 2964 end
        elseif _pc == 3179 then
          O = u
          if f then _pc = 1361 else _pc = 1679 end
        elseif _pc == 3216 then
          p, Q = i(H, p)
          if p then _pc = 1102 else _pc = 187 end
        elseif _pc == 3269 then
          Z = nil
          _pc = 1247
        elseif _pc == 3463 then
          O = true
          Z = O
          _pc = 1679
        end
      end
    end
  end
end

_FNS[165] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  H = Z
  E = "HopFruits"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "HopFruits"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[166] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  H = Z
  O = b[E]
  E = "EspFruits"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "EspFruit"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[167] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 614
  while _pc do
    if _pc == 132 then
      return
    elseif _pc == 239 then
      H = "Instance"
      E = b[H]
      H = "new"
      O = E[H]
      H = "BillboardGui"
      E = O(H)
      u = 50
      H = U()
      B[H] = E
      f = 0
      O = B[H]
      E = "Parent"
      p = B[Z]
      O[E] = p
      E = "Adornee"
      O = B[H]
      a = "Handle"
      i = B[Z]
      p = i[a]
      O[E] = p
      Q = 200
      O = B[H]
      a = "UDim2"
      i = b[a]
      E = "Size"
      a = "new"
      p = i[a]
      a = 0
      i = p(a, Q, f, u)
      O[E] = i
      a = "Vector3"
      O = B[H]
      f = 0
      E = "StudsOffset"
      Q = 3
      i = b[a]
      a = "new"
      p = i[a]
      a = 0
      i = p(a, Q, f)
      p = true
      O[E] = i
      E = "AlwaysOnTop"
      O = B[H]
      O[E] = p
      p = "Instance"
      E = b[p]
      p = "new"
      O = E[p]
      p = "TextLabel"
      f = 0
      E = O(p)
      p = U()
      Q = "UDim2"
      B[p] = E
      E = "Parent"
      O = B[p]
      i = B[H]
      O[E] = i
      u = 1
      O = B[p]
      a = b[Q]
      Q = "new"
      i = a[Q]
      Q = 1
      E = "Size"
      n = 0
      a = i(Q, f, u, n)
      O[E] = a
      O = B[p]
      i = 1
      f = 1
      E = "BackgroundTransparency"
      O[E] = i
      E = "TextColor3"
      O = B[p]
      Q = "Color3"
      u = 1
      a = b[Q]
      Q = "new"
      i = a[Q]
      Q = 1
      a = i(Q, f, u)
      i = .2
      O[E] = a
      E = "TextStrokeTransparency"
      O = B[p]
      f = "Enum"
      O[E] = i
      E = "Font"
      O = B[p]
      Q = b[f]
      f = "Font"
      a = Q[f]
      Q = "GothamBold"
      i = a[Q]
      O[E] = i
      E = "TextScaled"
      i = true
      O = B[p]
      Q = "Name"
      O[E] = i
      O = B[p]
      E = "Text"
      a = B[Z]
      i = a[Q]
      a = "RenderStepped"
      O[E] = i
      O = nil
      i = U()
      B[i] = O
      E = B[D[1]]
      O = E[a]
      E = "Connect"
      a = _C(276, {H;D[2], i;D[3];Z, p})
      E = O[E]
      p = k(p)
      Z = k(Z)
      E = E(O, a)
      H = k(H)
      B[i] = E
      i = k(i)
      return
    elseif _pc == 614 then
      p = "_G"
      Z = U()
      B[Z] = w[1]
      H = b[p]
      p = "EspFruits"
      E = H[p]
      O = not E
      if O then _pc = 1131 else _pc = 674 end
    elseif _pc == 674 then
      E = "FindFirstChildWhichIsA"
      H = "BillboardGui"
      O = B[Z]
      E = O[E]
      E = E(O, H)
      if E then _pc = 132 else _pc = 1188 end
    elseif _pc == 1131 then
      return
    elseif _pc == 1188 then
      H = "FindFirstChild"
      p = "Handle"
      E = B[Z]
      H = E[H]
      H = H(E, p)
      O = not H
      if O then _pc = 2096 else _pc = 239 end
    elseif _pc == 2096 then
      return
    end
  end
end

_FNS[168] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 1885
  while _pc do
    if _pc < 1793 then
      if _pc == 492 then
        u = "Handle"
        f = "FindFirstChild"
        f = a[f]
        f = f(a, u)
        Q = f
        _pc = 1091
      elseif _pc == 1091 then
        if Q then _pc = 1600 else _pc = 1670 end
      elseif _pc == 1576 then
        return
      elseif _pc == 1600 then
        Q = "createFruitESP"
        O = b[Q]
        Q = O(a)
        _pc = 1670
      elseif _pc == 1670 then
        a = nil
        i = nil
        _pc = 2256
      end
    else
      if _pc == 1793 then
        i = H
        J = "Name"
        n = "string"
        u = b[n]
        n = "find"
        f = u[n]
        n = a[J]
        J = "Fruit"
        u = f(n, J)
        Q = u
        if u then _pc = 492 else _pc = 1091 end
      elseif _pc == 1885 then
        H = "_G"
        Z = b[H]
        H = "EspFruits"
        E = Z[H]
        O = not E
        if O then _pc = 1576 else _pc = 2795 end
      elseif _pc == 2256 then
        H, a = p(Z, H)
        if H then _pc = 1793 else _pc = 2958 end
      elseif _pc == 2795 then
        a = "GetChildren"
        E = "pairs"
        O = b[E]
        i = "workspace"
        p = b[i]
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        H = p[3]
        E = p[1]
        Z = p[2]
        p = E
        _pc = 2256
      elseif _pc == 2958 then
        return
      end
    end
  end
end

_FNS[169] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 1399
  while _pc do
    if _pc < 1399 then
      if _pc == 145 then
        H, a = p(Z, H)
        if H then _pc = 1191 else _pc = 1323 end
      elseif _pc == 280 then
        n = nil
        J = nil
        _pc = 2906
      elseif _pc == 1117 then
        O = "IsA"
        h = "BillboardGui"
        n = u
        O = J[O]
        O = O(J, h)
        if O then _pc = 2777 else _pc = 280 end
      elseif _pc == 1191 then
        u = "Name"
        f = "string"
        i = H
        Q = b[f]
        f = "find"
        O = Q[f]
        f = a[u]
        u = "Fruit"
        Q = O(f, u)
        if Q then _pc = 1605 else _pc = 3460 end
      elseif _pc == 1323 then
        return
      end
    else
      if _pc == 1399 then
        i = "workspace"
        E = "pairs"
        a = "GetChildren"
        O = b[E]
        p = b[i]
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        E = p[1]
        Z = p[2]
        H = p[3]
        p = E
        _pc = 145
      elseif _pc == 1605 then
        Q = "pairs"
        J = "GetChildren"
        O = b[Q]
        J = a[J]
        n = {J(a)}
        J = {O(K(n))}
        u = J[3]
        f = J[2]
        Q = J[1]
        _pc = 2906
      elseif _pc == 1747 then
        _pc = 3460
      elseif _pc == 2777 then
        O = "Destroy"
        O = J[O]
        O = O(J)
        _pc = 280
      elseif _pc == 2906 then
        u, J = Q(f, u)
        if u then _pc = 1117 else _pc = 1747 end
      elseif _pc == 3460 then
        i = nil
        a = nil
        _pc = 145
      end
    end
  end
end

_FNS[170] = function(w, D)
  local E, O, Z
  local _pc = 2473
  while _pc do
    if _pc == 87 then
      E = "wait"
      Z = 1
      O = b[E]
      E = O(Z)
      if E then _pc = 3181 else _pc = 3210 end
    elseif _pc == 212 then
      E = "clearFruitESP"
      O = b[E]
      E = O()
      _pc = 3165
    elseif _pc == 1761 then
      E = "setupFruitESP"
      O = b[E]
      E = O()
      _pc = 3165
    elseif _pc == 2473 then
      _pc = 87
    elseif _pc == 3165 then
      _pc = 87
    elseif _pc == 3181 then
      Z = "_G"
      E = b[Z]
      Z = "EspFruits"
      O = E[Z]
      if O then _pc = 1761 else _pc = 212 end
    elseif _pc == 3210 then
      return
    end
  end
end

_FNS[171] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "FruitsNotifi"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "NotifiFruits"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[172] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 1096
  while _pc do
    if _pc < 1890 then
      if _pc == 329 then
        return
      elseif _pc == 1087 then
        n = "_G"
        u = b[n]
        n = "SeenFruits"
        f = u[n]
        Q = f[a]
        O = not Q
        if O then _pc = 1866 else _pc = 2791 end
      elseif _pc == 1096 then
        _pc = 2968
      elseif _pc == 1391 then
        _pc = 2968
      elseif _pc == 1508 then
        f = "FindFirstChild"
        u = "Handle"
        f = a[f]
        f = f(a, u)
        Q = f
        _pc = 2285
      elseif _pc == 1659 then
        H, a = p(Z, H)
        if H then _pc = 1950 else _pc = 2172 end
      elseif _pc == 1866 then
        f = "_G"
        Q = b[f]
        J = "Blue X Hub"
        h = "Text"
        n = "Title"
        W = "Name"
        f = "SeenFruits"
        O = Q[f]
        f = "SendNotification"
        N = "Fruits Spawn: "
        Q = true
        O[a] = Q
        O = B[D[1]]
        Q = "SetCore"
        j = a[W]
        z = N..j
        j = 5
        N = "Duration"
        W = "Icon"
        g = "rbxassetid://112260905957264"
        Q = O[Q]
        u = {[n]=J;[h]=z, [N]=j, [W]=g}
        Q = Q(O, f, u)
        _pc = 2791
      end
    else
      if _pc == 1890 then
        a = nil
        i = nil
        _pc = 1659
      elseif _pc == 1950 then
        i = H
        n = "string"
        J = "Name"
        u = b[n]
        n = "find"
        f = u[n]
        n = a[J]
        J = "Fruit"
        u = f(n, J)
        Q = u
        if u then _pc = 1508 else _pc = 2285 end
      elseif _pc == 2138 then
        E = "ipairs"
        a = "GetChildren"
        O = b[E]
        i = "workspace"
        p = b[i]
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        H = p[3]
        Z = p[2]
        E = p[1]
        p = E
        _pc = 1659
      elseif _pc == 2172 then
        _pc = 1391
      elseif _pc == 2285 then
        if Q then _pc = 1087 else _pc = 1890 end
      elseif _pc == 2791 then
        _pc = 1890
      elseif _pc == 2968 then
        Z = "task"
        E = b[Z]
        Z = "wait"
        O = E[Z]
        Z = 1
        E = O(Z)
        if E then _pc = 3264 else _pc = 329 end
      elseif _pc == 3264 then
        Z = "_G"
        E = b[Z]
        Z = "FruitsNotifi"
        O = E[Z]
        if O then _pc = 2138 else _pc = 1391 end
      end
    end
  end
end

_FNS[173] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  E = "MiniumDungeon"
  Z = w[1]
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "PlayerDungeon"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[174] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  E = "DifficultyDungeon"
  Z = w[1]
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "ModeDungeon"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[175] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  E = "StartDungeon"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "JoinDungeon"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[176] = function(w, D)
  local E, O, Z
  local _pc = 2556
  while _pc do
    if _pc == 733 then
      Z = _C(277, {D[1], D[2]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 1877
    elseif _pc == 1877 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 1
      E = O(Z)
      if E then _pc = 733 else _pc = 1939 end
    elseif _pc == 1939 then
      return
    elseif _pc == 2556 then
      _pc = 1877
    end
  end
end

_FNS[177] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "SelectBuff"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  Z = nil
  E = "ChooseBuff"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[178] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  E = "ChangeBuff"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "ChangeBuff"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[179] = function(w, D)
  local E, O, Z
  local _pc = 1135
  while _pc do
    if _pc == 1135 then
      _pc = 1705
    elseif _pc == 1344 then
      E = "pcall"
      O = b[E]
      Z = _C(278, {D[1]})
      E = O(Z)
      _pc = 1705
    elseif _pc == 1705 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 1
      E = O(Z)
      if E then _pc = 1344 else _pc = 2953 end
    elseif _pc == 2953 then
      return
    end
  end
end

_FNS[180] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "FarmDungeon"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "FarmDungeonHub"
  H = Z
  O[E] = H
  E = "SaveSettings"
  i = "_G"
  O = b[E]
  E = O()
  E = "StopTween"
  Z = nil
  O = b[E]
  p = b[i]
  i = "FarmDungeon"
  H = p[i]
  E = O(H)
  return
end

_FNS[181] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 2464
  while _pc do
    if _pc < 1652 then
      if _pc == 355 then
        i = "math"
        p = b[i]
        i = "max"
        J = "GetBeforeFloor"
        Q = "FloorPresent"
        H = p[i]
        a = b[Q]
        Q = 1
        i = a-Q
        a = 1
        p = H(i, a)
        Q = "tostring"
        H = "GetBeforeFloor"
        b[H] = p
        i = "GetDungeon"
        H = b[i]
        i = "FindFirstChild"
        a = b[Q]
        i = H[i]
        u = b[J]
        Q = {a(u)}
        a = "MaxFloor"
        i = i(H, K(Q))
        H = "BeforeFloorDungeon"
        b[H] = i
        H = b[a]
        Q = "BeforeFloorDungeon"
        a = b[Q]
        return K({H, a})
      elseif _pc == 402 then
        i = "MaxFloor"
        p = b[i]
        H = not p
        if H then _pc = 791 else _pc = 355 end
      elseif _pc == 706 then
        H = nil
        u = nil
        Q = nil
        _pc = 1652
      elseif _pc == 730 then
        Z = "FloorPresent"
        p = "pairs"
        O = nil
        b[Z] = O
        H = "MaxFloor"
        Z = nil
        u = "GetChildren"
        f = "GetDungeon"
        b[H] = Z
        H = b[p]
        Q = b[f]
        u = Q[u]
        f = {u(Q)}
        Q = {H(K(f))}
        i = Q[2]
        p = Q[1]
        a = Q[3]
        _pc = 1652
      elseif _pc == 791 then
        H = nil
        p = nil
        return K({H, p})
      elseif _pc == 943 then
        u = "tonumber"
        f = b[u]
        J = "Name"
        H = a
        n = Q[J]
        u = f(n)
        n = O
        f = u
        if u then _pc = 976 else _pc = 2175 end
      elseif _pc == 976 then
        J = "FindFirstChild"
        h = "EntranceTeleporter"
        J = Q[J]
        J = J(Q, h)
        f = J
        _pc = 2175
      elseif _pc == 1578 then
        O = n
        if f then _pc = 2266 else _pc = 3274 end
      end
    else
      if _pc == 1652 then
        a, Q = p(i, a)
        if a then _pc = 943 else _pc = 402 end
      elseif _pc == 2175 then
        O = n
        if f then _pc = 2496 else _pc = 706 end
      elseif _pc == 2266 then
        f = u
        n = "FloorPresent"
        b[n] = f
        n = Q
        J = "MaxFloor"
        b[J] = n
        _pc = 3274
      elseif _pc == 2464 then
        Z = "workspace"
        E = b[Z]
        Z = "Map"
        H = "GetDungeon"
        O = E[Z]
        E = "FindFirstChild"
        E = O[E]
        Z = "Dungeon"
        E = E(O, Z)
        O = "GetDungeon"
        b[O] = E
        Z = b[H]
        O = not Z
        if O then _pc = 3289 else _pc = 730 end
      elseif _pc == 2478 then
        z = "FloorPresent"
        h = b[z]
        J = u>h
        f = J
        _pc = 1578
      elseif _pc == 2496 then
        n = O
        z = "FloorPresent"
        h = b[z]
        J = not h
        f = J
        if J then _pc = 1578 else _pc = 2478 end
      elseif _pc == 3274 then
        _pc = 706
      elseif _pc == 3289 then
        O = nil
        Z = nil
        return K({O;Z})
      end
    end
  end
end

_FNS[182] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 479
  while _pc do
    if _pc < 2258 then
      if _pc == 190 then
        J = "FindFirstChild"
        J = a[J]
        n = O
        h = "Humanoid"
        J = J(a, h)
        u = J
        if J then _pc = 646 else _pc = 1924 end
      elseif _pc == 479 then
        H = "ipairs"
        E = "MobDestroy"
        O = nil
        b[E] = O
        Z = "DistanceMobDestroy"
        f = "GetChildren"
        E = 600
        b[Z] = E
        Z = b[H]
        a = B[D[1]]
        f = a[f]
        Q = {f(a)}
        a = {Z(K(Q))}
        p = a[2]
        H = a[1]
        i = a[3]
        _pc = 602
      elseif _pc == 602 then
        i, a = H(p, i)
        if i then _pc = 3041 else _pc = 1665 end
      elseif _pc == 646 then
        z = "FindFirstChild"
        h = O
        N = "HumanoidRootPart"
        z = a[z]
        z = z(a, N)
        J = z
        if z then _pc = 3393 else _pc = 2303 end
      elseif _pc == 1665 then
        H = "MobDestroy"
        Z = b[H]
        return K({Z})
      elseif _pc == 1916 then
        _pc = 2984
      elseif _pc == 1924 then
        Q = u
        O = n
        _pc = 3287
      end
    else
      if _pc == 2258 then
        J = "HumanoidRootPart"
        n = a[J]
        h = "Position"
        J = "Position"
        u = n[J]
        J = B[D[2]]
        n = J[h]
        J = "DistanceMobDestroy"
        f = u-n
        u = "Magnitude"
        n = "DistMobDestroy"
        Q = f[u]
        f = "DistMobDestroy"
        b[f] = Q
        u = b[n]
        n = b[J]
        f = u<n
        if f then _pc = 2715 else _pc = 1916 end
      elseif _pc == 2303 then
        O = h
        u = J
        _pc = 1924
      elseif _pc == 2715 then
        u = "DistMobDestroy"
        n = "MobDestroy"
        f = b[u]
        u = "DistanceMobDestroy"
        b[u] = f
        u = a
        b[n] = u
        _pc = 1916
      elseif _pc == 2984 then
        Z = nil
        a = nil
        _pc = 602
      elseif _pc == 3041 then
        f = O
        J = "Name"
        n = a[J]
        J = "PropHitboxPlaceholder"
        Z = i
        u = n==J
        Q = u
        if u then _pc = 190 else _pc = 3287 end
      elseif _pc == 3287 then
        O = f
        if Q then _pc = 2258 else _pc = 2984 end
      elseif _pc == 3393 then
        W = "Humanoid"
        j = a[W]
        W = "Health"
        N = j[W]
        j = 0
        z = N>j
        J = z
        _pc = 2303
      end
    end
  end
end

_FNS[183] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2494
  while _pc do
    if _pc < 2368 then
      if _pc == 90 then
        Q = u
        O = n
        _pc = 1145
      elseif _pc == 1044 then
        J = "HumanoidRootPart"
        n = a[J]
        h = "Position"
        J = "Position"
        u = n[J]
        J = B[D[2]]
        n = J[h]
        f = u-n
        u = "Magnitude"
        Q = f[u]
        f = "DistMobDungeon"
        n = "DistMobDungeon"
        b[f] = Q
        J = "DistanceMobDungeon"
        u = b[n]
        n = b[J]
        f = u<n
        if f then _pc = 2319 else _pc = 2436 end
      elseif _pc == 1145 then
        O = f
        if Q then _pc = 1044 else _pc = 2021 end
      elseif _pc == 1291 then
        H = "MobDungeon"
        Z = b[H]
        return K({Z})
      elseif _pc == 1945 then
        i, a = H(p, i)
        if i then _pc = 2948 else _pc = 1291 end
      elseif _pc == 2021 then
        a = nil
        Z = nil
        _pc = 1945
      elseif _pc == 2319 then
        u = "DistMobDungeon"
        f = b[u]
        u = "DistanceMobDungeon"
        n = "MobDungeon"
        b[u] = f
        u = a
        b[n] = u
        _pc = 2436
      end
    else
      if _pc == 2368 then
        O = h
        u = J
        _pc = 90
      elseif _pc == 2436 then
        _pc = 2021
      elseif _pc == 2494 then
        H = "ipairs"
        E = "MobDungeon"
        O = nil
        Z = "DistanceMobDungeon"
        b[E] = O
        E = 600
        f = "GetChildren"
        b[Z] = E
        Z = b[H]
        a = B[D[1]]
        f = a[f]
        Q = {f(a)}
        a = {Z(K(Q))}
        i = a[3]
        p = a[2]
        H = a[1]
        _pc = 1945
      elseif _pc == 2591 then
        J = "FindFirstChild"
        h = "Humanoid"
        n = O
        J = a[J]
        J = J(a, h)
        u = J
        if J then _pc = 3189 else _pc = 90 end
      elseif _pc == 2696 then
        W = "Humanoid"
        j = a[W]
        W = "Health"
        N = j[W]
        j = 0
        z = N>j
        J = z
        _pc = 2368
      elseif _pc == 2948 then
        J = "Name"
        f = O
        Z = i
        n = a[J]
        J = "Blank Buddy"
        u = n~=J
        Q = u
        if u then _pc = 2591 else _pc = 1145 end
      elseif _pc == 3189 then
        h = O
        N = "HumanoidRootPart"
        z = "FindFirstChild"
        z = a[z]
        z = z(a, N)
        J = z
        if z then _pc = 2696 else _pc = 2368 end
      end
    end
  end
end

_FNS[184] = function(w, D)
  local E, O, Z
  local _pc = 186
  while _pc do
    if _pc == 186 then
      _pc = 1868
    elseif _pc == 1527 then
      return
    elseif _pc == 1868 then
      Z = .2
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 2200 else _pc = 1527 end
    elseif _pc == 2200 then
      E = "pcall"
      O = b[E]
      Z = _C(279, {D[1];D[2];D[3]})
      E = O(Z)
      _pc = 1868
    end
  end
end

_FNS[185] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "BackDungeon"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "ReturnDungeon"
  H = Z
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[186] = function(w, D)
  local E, O, Z
  E = "pcall"
  O = b[E]
  Z = _C(280, {D[1];D[2]})
  E = O(Z)
  return
end

_FNS[187] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  H = Z
  E = "RandomTrinket"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "RandomTrinketSpin"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[188] = function(w, D)
  local E, O, Z
  E = "pcall"
  O = b[E]
  Z = _C(281, {D[1]})
  E = O(Z)
  return
end

_FNS[189] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "ReconnectDungeon"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "ConnectDungeon"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[190] = function(w, D)
  local E, O, Z
  local _pc = 360
  while _pc do
    if _pc == 12 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 2
      E = O(Z)
      if E then _pc = 1777 else _pc = 209 end
    elseif _pc == 209 then
      return
    elseif _pc == 360 then
      _pc = 12
    elseif _pc == 1777 then
      E = "pcall"
      O = b[E]
      Z = _C(282, {D[1]})
      E = O(Z)
      _pc = 12
    end
  end
end

_FNS[191] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  H = Z
  E = "SelectChip"
  Z = nil
  O[E] = H
  return
end

_FNS[192] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "AutoBuyChip"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "BuyChip"
  H = Z
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[193] = function(w, D)
  local E, H, O, Z, a, i, p
  local _pc = 1000
  while _pc do
    if _pc < 1803 then
      if _pc == 231 then
        return
      elseif _pc == 642 then
        p = "GetAttribute"
        H = B[D[1]]
        p = H[p]
        i = "IslandRaiding"
        p = p(H, i)
        H = false
        Z = p==H
        E = Z
        if Z then _pc = 1744 else _pc = 2639 end
      elseif _pc == 1000 then
        _pc = 3059
      elseif _pc == 1686 then
        H = "Remotes"
        Z = B[D[2]]
        E = Z[H]
        H = "Select"
        Z = "CommF_"
        O = E[Z]
        E = "InvokeServer"
        Z = "RaidsNpc"
        a = "_G"
        E = O[E]
        i = b[a]
        a = "SelectChip"
        p = i[a]
        E = E(O, Z, H, p)
        _pc = 1803
      elseif _pc == 1744 then
        i = "Special Microchip"
        p = "CheckItemPlayer"
        H = b[p]
        p = H(i)
        Z = not p
        E = Z
        _pc = 2639
      end
    else
      if _pc == 1803 then
        _pc = 3347
      elseif _pc == 2639 then
        if E then _pc = 1686 else _pc = 1803 end
      elseif _pc == 2997 then
        Z = "_G"
        E = b[Z]
        Z = "AutoBuyChip"
        O = E[Z]
        if O then _pc = 642 else _pc = 3347 end
      elseif _pc == 3059 then
        Z = "task"
        E = b[Z]
        Z = "wait"
        O = E[Z]
        Z = 1
        E = O(Z)
        if E then _pc = 2997 else _pc = 231 end
      elseif _pc == 3347 then
        _pc = 3059
      end
    end
  end
end

_FNS[194] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "Auto_StartRaid"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "StartRaid"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[195] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 1240
  while _pc do
    if _pc < 2678 then
      if _pc < 2477 then
        if _pc == 338 then
          _pc = 2479
        elseif _pc == 1240 then
          _pc = 2479
        elseif _pc == 1502 then
          return
        elseif _pc == 1839 then
          Q = "fireclickdetector"
          O = b[Q]
          Q = O(a)
          _pc = 3109
        end
      else
        if _pc == 2477 then
          _pc = 3230
        elseif _pc == 2479 then
          Z = "task"
          E = b[Z]
          Z = "wait"
          O = E[Z]
          Z = 1
          E = O(Z)
          if E then _pc = 2603 else _pc = 1502 end
        elseif _pc == 2544 then
          i = H
          O = "IsA"
          Q = "ClickDetector"
          O = a[O]
          O = O(a, Q)
          if O then _pc = 1839 else _pc = 3109 end
        elseif _pc == 2603 then
          Z = "_G"
          E = b[Z]
          Z = "Auto_StartRaid"
          O = E[Z]
          if O then _pc = 2788 else _pc = 338 end
        elseif _pc == 2632 then
          E = "CFrame"
          p = "CFrame"
          O = B[D[2]]
          H = b[p]
          p = "new"
          Q = "workspace"
          i = 305.41494750977
          Z = H[p]
          a = -4797.841796875
          p = -6526.8486328125
          H = Z(p, i, a)
          Z = .1
          O[E] = H
          E = "wait"
          O = b[E]
          E = O(Z)
          E = "pairs"
          O = b[E]
          a = b[Q]
          Q = "Map"
          i = a[Q]
          a = "CircleIsland"
          p = i[a]
          a = "GetDescendants"
          a = p[a]
          i = {a(p)}
          p = {O(K(i))}
          H = p[3]
          E = p[1]
          Z = p[2]
          p = E
          _pc = 3098
        end
      end
    else
      if _pc < 3109 then
        if _pc == 2678 then
          _pc = 338
        elseif _pc == 2788 then
          H = B[D[1]]
          p = "GetAttribute"
          i = "IslandRaiding"
          p = H[p]
          p = p(H, i)
          H = false
          Z = p==H
          E = Z
          if Z then _pc = 3364 else _pc = 2943 end
        elseif _pc == 2829 then
          Z = "CFrame"
          O = B[D[2]]
          Q = -3093.75
          i = "CFrame"
          n = "Map"
          p = b[i]
          i = "new"
          H = p[i]
          i = -5016.93
          a = 322.53
          p = H(i, a, Q)
          H = .1
          O[Z] = p
          Z = "wait"
          O = b[Z]
          Z = O(H)
          Z = "fireclickdetector"
          O = b[Z]
          u = B[D[3]]
          f = u[n]
          u = "Boat Castle"
          Q = f[u]
          f = "RaidSummon2"
          a = Q[f]
          Q = "Button"
          i = a[Q]
          a = "Main"
          p = i[a]
          i = "ClickDetector"
          H = p[i]
          Z = O(H)
          _pc = 3230
        elseif _pc == 2943 then
          if E then _pc = 3145 else _pc = 2678 end
        elseif _pc == 3098 then
          H, a = p(Z, H)
          if H then _pc = 2544 else _pc = 2477 end
        end
      else
        if _pc == 3109 then
          i = nil
          a = nil
          _pc = 3098
        elseif _pc == 3145 then
          E = "UnEquipWeapon"
          O = b[E]
          Z = "Special Microchip"
          E = O(Z)
          E = "World2"
          O = b[E]
          if O then _pc = 2632 else _pc = 3369 end
        elseif _pc == 3230 then
          _pc = 2678
        elseif _pc == 3364 then
          H = "CheckItemPlayer"
          p = "Special Microchip"
          Z = b[H]
          H = Z(p)
          E = H
          _pc = 2943
        elseif _pc == 3369 then
          Z = "World3"
          O = b[Z]
          if O then _pc = 2829 else _pc = 3230 end
        end
      end
    end
  end
end

_FNS[196] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "FarmRaid"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "AttackRaid"
  H = Z
  i = "_G"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "FarmRaid"
  H = p[i]
  E = O(H)
  return
end

_FNS[197] = function(w, D)
  local E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, y, z
  local _pc = 1645
  while _pc do
    if _pc < 2498 then
      if _pc == 765 then
        if Q then _pc = 1003 else _pc = 2498 end
      elseif _pc == 872 then
        H = nil
        Z = nil
        return K({Z;H})
      elseif _pc == 1003 then
        return K({Q;a})
      elseif _pc == 1645 then
        E = "ipairs"
        i = "NumberIslandRaid"
        O = b[E]
        p = b[i]
        i = {O(p)}
        H = i[3]
        E = i[1]
        Z = i[2]
        p = E
        _pc = 2652
      elseif _pc == 1745 then
        O = nil
        W = "workspace"
        Q = O
        i = H
        u = "Island "
        O = 10000
        f = O
        O = u..a
        n = "pairs"
        u = O
        O = b[n]
        j = b[W]
        W = "_WorldOrigin"
        N = j[W]
        j = "Locations"
        z = N[j]
        j = "GetChildren"
        j = z[j]
        N = {j(z)}
        z = {O(K(N))}
        n = z[1]
        h = z[3]
        J = z[2]
        _pc = 2857
      elseif _pc == 1765 then
        g = "Position"
        W = N[g]
        G = B[D[1]]
        y = "Position"
        g = G[y]
        j = W-g
        W = "Magnitude"
        O = j[W]
        j = O
        O = j<f
        if O then _pc = 2602 else _pc = 3203 end
      end
    else
      if _pc == 2498 then
        a = nil
        i = nil
        u = nil
        f = nil
        Q = nil
        _pc = 2652
      elseif _pc == 2602 then
        O = j
        W = N
        f = O
        Q = W
        _pc = 3203
      elseif _pc == 2652 then
        H, a = p(Z, H)
        if H then _pc = 1745 else _pc = 872 end
      elseif _pc == 2857 then
        h, N = n(J, h)
        if h then _pc = 3110 else _pc = 765 end
      elseif _pc == 3016 then
        z = nil
        N = nil
        _pc = 2857
      elseif _pc == 3110 then
        z = h
        W = "Name"
        j = N[W]
        O = j==u
        if O then _pc = 1765 else _pc = 3016 end
      elseif _pc == 3203 then
        j = nil
        _pc = 3016
      end
    end
  end
end

_FNS[198] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 669
  while _pc do
    if _pc < 1800 then
      if _pc < 460 then
        if _pc == 6 then
          h = "HumanoidRootPart"
          J = a[h]
          h = "OriginalSize"
          n = J[h]
          J = "FindFirstChild"
          h = "EnemyNotifier"
          J = n[J]
          J = J(n, h)
          f = J
          _pc = 1800
        elseif _pc == 38 then
          n = "FindFirstChild"
          J = "Humanoid"
          n = a[n]
          n = n(a, J)
          u = O
          f = n
          if n then _pc = 3394 else _pc = 633 end
        elseif _pc == 101 then
          f = nil
          Q = nil
          _pc = 2064
        elseif _pc == 128 then
          h = "HumanoidRootPart"
          n = O
          J = a[h]
          z = "OriginalSize"
          h = "FindFirstChild"
          h = J[h]
          h = h(J, z)
          u = h
          if h then _pc = 3332 else _pc = 2665 end
        elseif _pc == 252 then
          i = H
          u = "HumanoidRootPart"
          f = "FindFirstChild"
          f = a[f]
          f = f(a, u)
          Q = f
          if f then _pc = 38 else _pc = 1149 end
        elseif _pc == 350 then
          n = "EnemyNotifier"
          u = "HumanoidRootPart"
          f = a[u]
          u = "FindFirstChild"
          u = f[u]
          u = u(f, n)
          Q = u
          if u then _pc = 1681 else _pc = 1305 end
        end
      else
        if _pc == 460 then
          O = J
          u = n
          if n then _pc = 2882 else _pc = 2981 end
        elseif _pc == 633 then
          Q = f
          O = u
          _pc = 1149
        elseif _pc == 669 then
          E = "pairs"
          a = "workspace"
          O = b[E]
          i = b[a]
          a = "Enemies"
          p = i[a]
          a = "GetChildren"
          a = p[a]
          i = {a(p)}
          p = {O(K(i))}
          Z = p[2]
          H = p[3]
          E = p[1]
          p = E
          _pc = 2500
        elseif _pc == 1149 then
          if Q then _pc = 350 else _pc = 2064 end
        elseif _pc == 1305 then
          u = O
          J = "HumanoidRootPart"
          n = a[J]
          J = "FindFirstChild"
          h = "OriginalSize"
          J = n[J]
          J = J(n, h)
          f = J
          if J then _pc = 6 else _pc = 1800 end
        elseif _pc == 1681 then
          n = "HumanoidRootPart"
          J = "BossNotifier"
          u = a[n]
          n = "FindFirstChild"
          n = u[n]
          n = n(u, J)
          f = n
          if n then _pc = 1910 else _pc = 128 end
        end
      end
    else
      if _pc < 2665 then
        if _pc == 1800 then
          O = u
          Q = f
          _pc = 1681
        elseif _pc == 1910 then
          J = O
          n = Q
          if Q then _pc = 460 else _pc = 2251 end
        elseif _pc == 2005 then
          O = nil
          return K({O})
        elseif _pc == 2064 then
          a = nil
          i = nil
          _pc = 2500
        elseif _pc == 2251 then
          n = f
          _pc = 460
        elseif _pc == 2500 then
          H, a = p(Z, H)
          if H then _pc = 252 else _pc = 2005 end
        end
      else
        if _pc == 2665 then
          f = u
          O = n
          _pc = 1910
        elseif _pc == 2882 then
          W = "Position"
          j = "HumanoidRootPart"
          N = a[j]
          j = "Position"
          z = N[j]
          j = B[D[1]]
          N = j[W]
          h = z-N
          z = "Magnitude"
          J = h[z]
          h = 400
          n = J<=h
          u = n
          _pc = 2981
        elseif _pc == 2981 then
          if u then _pc = 3088 else _pc = 101 end
        elseif _pc == 3088 then
          return K({a})
        elseif _pc == 3332 then
          z = "HumanoidRootPart"
          h = a[z]
          z = "OriginalSize"
          J = h[z]
          z = "BossNotifier"
          h = "FindFirstChild"
          h = J[h]
          h = h(J, z)
          u = h
          _pc = 2665
        elseif _pc == 3394 then
          z = "Humanoid"
          h = a[z]
          z = "Health"
          J = h[z]
          h = 0
          n = J>h
          f = n
          _pc = 633
        end
      end
    end
  end
end

_FNS[199] = function(w, D)
  local E, O, Z
  local _pc = 1572
  while _pc do
    if _pc == 1572 then
      _pc = 3296
    elseif _pc == 1841 then
      E = "pcall"
      Z = _C(283, {D[1];D[2];D[3], D[4]})
      O = b[E]
      E = O(Z)
      _pc = 3296
    elseif _pc == 2798 then
      return
    elseif _pc == 3296 then
      Z = .2
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 1841 else _pc = 2798 end
    end
  end
end

_FNS[200] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "AuraIsland"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "AuraKillIsland"
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[201] = function(w, D)
  local E, O, Z
  Z = w[1]
  O = Z
  E = "SelectPlayer"
  b[E] = O
  Z = nil
  return
end

_FNS[202] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  H = Z
  E = "_G"
  O = b[E]
  E = "Auto_Awakening"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "Awa"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[203] = function(w, D)
  local E, O, Z
  E = "pcall"
  O = b[E]
  Z = _C(284, {})
  E = O(Z)
  return
end

_FNS[204] = function(w, D)
  local E, H, O, Z
  E = "_G"
  O = b[E]
  Z = w[1]
  H = Z
  E = "AutoGetFruit"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "GetFruitM"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[205] = function(w, D)
  local E, O, Z
  local _pc = 1345
  while _pc do
    if _pc == 1160 then
      E = "wait"
      Z = 1
      O = b[E]
      E = O(Z)
      if E then _pc = 1457 else _pc = 1183 end
    elseif _pc == 1183 then
      return
    elseif _pc == 1345 then
      _pc = 1160
    elseif _pc == 1457 then
      Z = _C(285, {D[1];D[2]})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 1160
    end
  end
end

_FNS[206] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 3117
  while _pc do
    if _pc == 204 then
      p = "PlayerDropdown"
      H = b[p]
      p = "ADD_DROPDOWN_OPTION"
      O = H[p]
      H = O(Z)
      Z = nil
      return
    elseif _pc == 2797 then
      p, Q = i(H, p)
      if p then _pc = 2883 else _pc = 204 end
    elseif _pc == 2883 then
      n = "Name"
      a = p
      a = nil
      u = "table"
      f = b[u]
      u = "insert"
      O = f[u]
      u = Q[n]
      f = O(Z, u)
      Q = nil
      _pc = 2797
    elseif _pc == 3117 then
      Z = "PlayerDropdown"
      Q = "game"
      E = b[Z]
      Z = "CLEAR_DROPDOWN"
      O = E[Z]
      E = O()
      O = {}
      Z = O
      E = "pairs"
      O = b[E]
      a = b[Q]
      Q = "Players"
      i = a[Q]
      Q = "GetChildren"
      Q = i[Q]
      a = {Q(i)}
      i = {O(K(a))}
      p = i[3]
      H = i[2]
      E = i[1]
      i = E
      _pc = 2797
    end
  end
end

_FNS[207] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "TpPlayer"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "Tpp"
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  i = "_G"
  O = b[E]
  p = b[i]
  i = "TpPlayer"
  H = p[i]
  E = O(H)
  return
end

_FNS[208] = function(w, D)
  local E, O, Z
  local _pc = 1742
  while _pc do
    if _pc == 371 then
      Z = "_G"
      E = b[Z]
      Z = "TpPlayer"
      O = E[Z]
      if O then _pc = 825 else _pc = 2102 end
    elseif _pc == 620 then
      Z = .2
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 371 else _pc = 2800 end
    elseif _pc == 825 then
      E = "pcall"
      Z = _C(286, {D[1]})
      O = b[E]
      E = O(Z)
      _pc = 2102
    elseif _pc == 1742 then
      _pc = 620
    elseif _pc == 2102 then
      _pc = 620
    elseif _pc == 2800 then
      return
    end
  end
end

_FNS[209] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "EspPlayer"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "EspPlayers"
  O[E] = H
  Z = nil
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[210] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 1016
  while _pc do
    if _pc < 1301 then
      if _pc == 184 then
        Q = B[i]
        a = not Q
        E = a
        _pc = 2609
      elseif _pc == 493 then
        p = "HumanoidRootPart"
        O = B[H]
        E = "FindFirstChild"
        i = "Humanoid"
        E = O[E]
        E = E(O, p)
        p = U()
        B[p] = E
        E = "FindFirstChild"
        O = B[H]
        E = O[E]
        E = E(O, i)
        i = U()
        B[i] = E
        Q = B[p]
        a = not Q
        E = a
        if a then _pc = 2609 else _pc = 184 end
      elseif _pc == 518 then
        O = B[H]
        E = "FindFirstChild"
        E = O[E]
        a = "Esp Player Blue X"
        E = E(O, a)
        if E then _pc = 2084 else _pc = 1274 end
      elseif _pc == 688 then
        return
      elseif _pc == 1016 then
        Z = U()
        B[Z] = w[1]
        p = "_G"
        H = b[p]
        p = "EspPlayer"
        E = H[p]
        O = not E
        if O then _pc = 1442 else _pc = 3282 end
      elseif _pc == 1274 then
        J = 0
        Q = "Esp Player Blue X"
        a = "Instance"
        E = b[a]
        a = "new"
        O = E[a]
        a = "BillboardGui"
        E = O(a)
        a = U()
        B[a] = E
        E = "Name"
        O = B[a]
        O[E] = Q
        O = B[a]
        E = "Parent"
        Q = B[H]
        O[E] = Q
        E = "Adornee"
        h = 80
        O = B[a]
        Q = B[p]
        O[E] = Q
        O = B[a]
        u = "UDim2"
        f = b[u]
        n = 220
        E = "Size"
        u = "new"
        Q = f[u]
        u = 0
        f = Q(u, n, J, h)
        h = 1
        n = 3
        O[E] = f
        E = "StudsOffset"
        u = "Vector3"
        O = B[a]
        f = b[u]
        u = "new"
        Q = f[u]
        J = 0
        u = 0
        f = Q(u, n, J)
        Q = true
        O[E] = f
        J = 0
        O = B[a]
        E = "AlwaysOnTop"
        O[E] = Q
        Q = "Instance"
        E = b[Q]
        Q = "new"
        O = E[Q]
        z = 0
        Q = "TextLabel"
        E = O(Q)
        Q = U()
        B[Q] = E
        E = "Parent"
        O = B[Q]
        f = B[a]
        O[E] = f
        E = "Size"
        O = B[Q]
        n = "UDim2"
        u = b[n]
        n = "new"
        f = u[n]
        n = 1
        u = f(n, J, h, z)
        f = 1
        O[E] = u
        E = "BackgroundTransparency"
        n = "Color3"
        h = 255
        O = B[Q]
        O[E] = f
        J = 255
        E = "TextColor3"
        O = B[Q]
        u = b[n]
        n = "fromRGB"
        f = u[n]
        n = 255
        u = f(n, J, h)
        O[E] = u
        f = .2
        E = "TextStrokeTransparency"
        J = "Enum"
        O = B[Q]
        O[E] = f
        E = "Font"
        O = B[Q]
        n = b[J]
        J = "Font"
        u = n[J]
        n = "GothamBold"
        f = u[n]
        O[E] = f
        E = "TextScaled"
        f = true
        O = B[Q]
        O[E] = f
        O = nil
        f = U()
        B[f] = O
        u = "RenderStepped"
        E = B[D[2]]
        O = E[u]
        E = "Connect"
        u = _C(287, {H, a;f, D[3], p;i;Q;Z})
        E = O[E]
        a = k(a)
        H = k(H)
        E = E(O, u)
        Z = k(Z)
        B[f] = E
        Q = k(Q)
        i = k(i)
        p = k(p)
        E = {}
        f = k(f)
        return K(E)
      end
    else
      if _pc == 1301 then
        return
      elseif _pc == 1442 then
        return
      elseif _pc == 1657 then
        E = B[Z]
        H = "Character"
        O = E[H]
        H = U()
        B[H] = O
        E = B[H]
        O = not E
        if O then _pc = 1301 else _pc = 493 end
      elseif _pc == 2084 then
        return
      elseif _pc == 2298 then
        return
      elseif _pc == 2609 then
        if E then _pc = 688 else _pc = 518 end
      elseif _pc == 3282 then
        E = B[Z]
        H = B[D[1]]
        O = E==H
        if O then _pc = 2298 else _pc = 1657 end
      end
    end
  end
end

_FNS[211] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 1668
  while _pc do
    if _pc == 93 then
      Q = "CreateEspPlayer"
      i = H
      i = nil
      O = b[Q]
      Q = O(a)
      a = nil
      _pc = 737
    elseif _pc == 464 then
      E = "pairs"
      a = "GetPlayers"
      O = b[E]
      p = B[D[1]]
      a = p[a]
      i = {a(p)}
      p = {O(K(i))}
      H = p[3]
      Z = p[2]
      E = p[1]
      p = E
      _pc = 737
    elseif _pc == 737 then
      H, a = p(Z, H)
      if H then _pc = 93 else _pc = 2349 end
    elseif _pc == 1058 then
      return
    elseif _pc == 1668 then
      H = "_G"
      Z = b[H]
      H = "EspPlayer"
      E = Z[H]
      O = not E
      if O then _pc = 1058 else _pc = 464 end
    elseif _pc == 2349 then
      return
    end
  end
end

_FNS[212] = function(w, D)
  local E, O, Z
  local _pc = 3139
  while _pc do
    if _pc == 414 then
      _pc = 2402
    elseif _pc == 1510 then
      Z = "_G"
      E = b[Z]
      Z = "EspPlayer"
      O = E[Z]
      if O then _pc = 2487 else _pc = 1653 end
    elseif _pc == 1653 then
      E = "DestroyEspPlayer"
      O = b[E]
      E = O()
      _pc = 414
    elseif _pc == 2402 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 1
      E = O(Z)
      if E then _pc = 1510 else _pc = 2620 end
    elseif _pc == 2487 then
      E = "CheckEspPlayer"
      O = b[E]
      E = O()
      _pc = 414
    elseif _pc == 2620 then
      return
    elseif _pc == 3139 then
      _pc = 2402
    end
  end
end

_FNS[213] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 1382
  while _pc do
    if _pc == 299 then
      return
    elseif _pc == 529 then
      Q = nil
      _pc = 2019
    elseif _pc == 1382 then
      a = "GetPlayers"
      E = "pairs"
      O = b[E]
      p = B[D[1]]
      a = p[a]
      i = {a(p)}
      p = {O(K(i))}
      E = p[1]
      H = p[3]
      Z = p[2]
      p = E
      _pc = 2013
    elseif _pc == 1582 then
      O = "Destroy"
      O = Q[O]
      O = O(Q)
      _pc = 529
    elseif _pc == 1919 then
      i = H
      Q = "Character"
      O = a[Q]
      if O then _pc = 3295 else _pc = 2019 end
    elseif _pc == 2013 then
      H, a = p(Z, H)
      if H then _pc = 1919 else _pc = 299 end
    elseif _pc == 2019 then
      a = nil
      i = nil
      _pc = 2013
    elseif _pc == 3295 then
      Q = "Character"
      f = "Esp Player Blue X"
      O = a[Q]
      Q = "FindFirstChild"
      Q = O[Q]
      Q = Q(O, f)
      if Q then _pc = 1582 else _pc = 529 end
    end
  end
end

_FNS[214] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "UnbreakableSkill"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "UnbreakSkill"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  return
end

_FNS[215] = function(w, D)
  local E, H, O, Z
  local _pc = 1132
  while _pc do
    if _pc < 1643 then
      if _pc == 223 then
        return
      elseif _pc == 510 then
        Z = "task"
        E = b[Z]
        Z = "wait"
        O = E[Z]
        Z = 1
        E = O(Z)
        if E then _pc = 1643 else _pc = 223 end
      elseif _pc == 696 then
        Z = "GetAttribute"
        E = B[D[1]]
        Z = E[Z]
        H = "UnbreakableAll"
        Z = Z(E, H)
        E = true
        O = Z==E
        if O then _pc = 3384 else _pc = 2578 end
      elseif _pc == 1098 then
        E = B[D[1]]
        H = "UnbreakableAll"
        Z = "GetAttribute"
        Z = E[Z]
        Z = Z(E, H)
        E = false
        O = Z==E
        if O then _pc = 2698 else _pc = 3259 end
      elseif _pc == 1132 then
        _pc = 510
      end
    else
      if _pc == 1643 then
        Z = "_G"
        E = b[Z]
        Z = "UnbreakableSkill"
        O = E[Z]
        if O then _pc = 1098 else _pc = 696 end
      elseif _pc == 1707 then
        _pc = 510
      elseif _pc == 2578 then
        _pc = 1707
      elseif _pc == 2698 then
        E = "SetAttribute"
        Z = "UnbreakableAll"
        H = true
        O = B[D[1]]
        E = O[E]
        E = E(O, Z, H)
        _pc = 3259
      elseif _pc == 3259 then
        _pc = 1707
      elseif _pc == 3384 then
        E = "SetAttribute"
        O = B[D[1]]
        Z = "UnbreakableAll"
        H = false
        E = O[E]
        E = E(O, Z, H)
        _pc = 2578
      end
    end
  end
end

_FNS[216] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "MethodAim"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "MethodAimbot"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[217] = function(w, D)
  local E, H, O, Z
  E = "_G"
  Z = w[1]
  O = b[E]
  H = Z
  E = "DistanceAimbot"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "DistanceAim"
  O[E] = H
  E = "SaveSettings"
  Z = nil
  O = b[E]
  E = O()
  return
end

_FNS[218] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "AimbotSkill"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "AimSkill"
  H = Z
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  Z = nil
  return
end

_FNS[219] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 1515
  while _pc do
    if _pc < 1651 then
      if _pc < 789 then
        if _pc < 392 then
          if _pc == 4 then
            E = u
            z = "Character"
            h = f[z]
            H = E
            z = "HumanoidRootPart"
            J = h[z]
            h = "Position"
            n = J[h]
            Z = n
            _pc = 535
          elseif _pc == 51 then
            z = O
            j = "Character"
            N = f[j]
            h = N
            if N then _pc = 2834 else _pc = 3097 end
          elseif _pc == 117 then
            J = O
            z = "Character"
            h = i[z]
            u = h
            if h then _pc = 2667 else _pc = 3270 end
          elseif _pc == 144 then
            O = u
            if E then _pc = 573 else _pc = 789 end
          elseif _pc == 191 then
            u = "Team"
            f = B[D[2]]
            Q = f[u]
            f = "Name"
            a = Q[f]
            Q = "Pirates"
            i = a==Q
            if i then _pc = 2140 else _pc = 927 end
          elseif _pc == 210 then
            W = "Character"
            g = "HumanoidRootPart"
            j = u[W]
            W = "FindFirstChild"
            W = j[W]
            W = W(j, g)
            z = W
            _pc = 227
          elseif _pc == 227 then
            J = z
            O = N
            _pc = 2768
          end
        else
          if _pc == 392 then
            J = O
            j = "Team"
            N = f[j]
            j = "Name"
            z = N[j]
            N = "Marines"
            h = z~=N
            n = h
            if h then _pc = 51 else _pc = 2457 end
          elseif _pc == 476 then
            W = "Character"
            j = u[W]
            W = "HumanoidRootPart"
            N = j[W]
            j = "Position"
            W = "Position"
            z = N[j]
            j = B[D[1]]
            N = j[W]
            h = z-N
            z = "Magnitude"
            J = h[z]
            h = J<=H
            if h then _pc = 2728 else _pc = 1644 end
          elseif _pc == 489 then
            i = nil
            _pc = 1853
          elseif _pc == 535 then
            u = nil
            _pc = 789
          elseif _pc == 573 then
            z = "Character"
            h = f[z]
            z = "HumanoidRootPart"
            J = h[z]
            h = "Position"
            z = "Position"
            n = J[h]
            h = B[D[1]]
            J = h[z]
            u = n-J
            n = "Magnitude"
            E = u[n]
            u = E
            E = u<=H
            if E then _pc = 4 else _pc = 535 end
          elseif _pc == 579 then
            u = "Character"
            f = a[u]
            u = "HumanoidRootPart"
            Q = f[u]
            f = "Position"
            i = Q[f]
            Z = i
            _pc = 2317
          elseif _pc == 690 then
            O = nil
            i = "_G"
            p = b[i]
            i = "DistanceAimbot"
            Q = "Team"
            Z = O
            H = p[i]
            a = B[D[2]]
            p = 2500
            i = a[Q]
            E = H or p
            H = E
            a = "Name"
            p = i[a]
            i = "Marines"
            E = p==i
            if E then _pc = 3114 else _pc = 191 end
          end
        end
      else
        if _pc < 1277 then
          if _pc == 789 then
            f = nil
            Q = nil
            _pc = 3050
          elseif _pc == 836 then
            J = B[D[2]]
            Q = a
            u = O
            n = f~=J
            E = n
            if n then _pc = 392 else _pc = 144 end
          elseif _pc == 927 then
            return K({Z})
          elseif _pc == 1033 then
            _pc = 1853
          elseif _pc == 1158 then
            return
          elseif _pc == 1203 then
            f, u = a(Q, f)
            if f then _pc = 2633 else _pc = 2547 end
          elseif _pc == 1261 then
            N = "Character"
            u = O
            J = a[N]
            f = J
            if J then _pc = 3225 else _pc = 1383 end
          end
        else
          if _pc == 1277 then
            f = "SelectPlayer"
            Q = b[f]
            i = Q
            _pc = 2779
          elseif _pc == 1295 then
            f = O
            z = "Team"
            h = i[z]
            z = "Name"
            J = h[z]
            h = "Marines"
            u = J~=h
            Q = u
            if u then _pc = 117 else _pc = 2769 end
          elseif _pc == 1347 then
            i = nil
            u = nil
            _pc = 1203
          elseif _pc == 1383 then
            O = u
            i = f
            _pc = 3241
          elseif _pc == 1440 then
            J = "_G"
            a = O
            u = b[J]
            J = "MethodAim"
            f = u[J]
            u = "Select Player"
            Q = f==u
            i = Q
            if Q then _pc = 1277 else _pc = 2779 end
          elseif _pc == 1515 then
            E = B[D[1]]
            O = not E
            if O then _pc = 1158 else _pc = 690 end
          elseif _pc == 1644 then
            J = nil
            _pc = 1347
          end
        end
      end
    else
      if _pc < 2707 then
        if _pc < 2317 then
          if _pc == 1651 then
            O = a
            if p then _pc = 3349 else _pc = 489 end
          elseif _pc == 1853 then
            _pc = 927
          elseif _pc == 1958 then
            f = "SelectPlayer"
            i = B[D[3]]
            a = "FindFirstChild"
            a = i[a]
            Q = b[f]
            a = a(i, Q)
            Q = O
            i = a
            if a then _pc = 1261 else _pc = 3241 end
          elseif _pc == 2140 then
            f = "_G"
            Q = b[f]
            f = "MethodAim"
            a = Q[f]
            Q = "Near Player"
            i = a==Q
            if i then _pc = 2616 else _pc = 1440 end
          elseif _pc == 2151 then
            W = "Character"
            N = O
            j = u[W]
            z = j
            if j then _pc = 210 else _pc = 227 end
          elseif _pc == 2265 then
            Q = "SelectPlayer"
            a = b[Q]
            p = a
            _pc = 2287
          elseif _pc == 2287 then
            O = i
            if p then _pc = 3328 else _pc = 1853 end
          end
        else
          if _pc == 2317 then
            a = nil
            _pc = 3144
          elseif _pc == 2457 then
            O = J
            E = n
            _pc = 144
          elseif _pc == 2547 then
            _pc = 3144
          elseif _pc == 2593 then
            u = "_G"
            f = b[u]
            u = "MethodAim"
            i = O
            Q = f[u]
            f = "Select Player"
            a = Q==f
            p = a
            if a then _pc = 2265 else _pc = 2287 end
          elseif _pc == 2616 then
            a = "pairs"
            h = "GetPlayers"
            i = b[a]
            u = B[D[3]]
            h = u[h]
            J = {h(u)}
            u = {i(K(J))}
            f = u[3]
            Q = u[2]
            a = u[1]
            _pc = 1203
          elseif _pc == 2633 then
            h = O
            i = f
            N = B[D[2]]
            z = u~=N
            J = z
            if z then _pc = 2151 else _pc = 2768 end
          elseif _pc == 2667 then
            z = "Character"
            h = i[z]
            z = "FindFirstChild"
            N = "HumanoidRootPart"
            z = h[z]
            z = z(h, N)
            u = z
            _pc = 3270
          end
        end
      else
        if _pc < 3097 then
          if _pc == 2707 then
            u = "GetPlayers"
            p = "pairs"
            E = b[p]
            Q = B[D[3]]
            u = Q[u]
            f = {u(Q)}
            Q = {E(K(f))}
            i = Q[2]
            a = Q[3]
            p = Q[1]
            _pc = 3050
          elseif _pc == 2728 then
            h = J
            W = "Character"
            j = u[W]
            H = h
            W = "HumanoidRootPart"
            N = j[W]
            j = "Position"
            z = N[j]
            Z = z
            _pc = 1644
          elseif _pc == 2768 then
            O = h
            if J then _pc = 476 else _pc = 1347 end
          elseif _pc == 2769 then
            p = Q
            O = f
            _pc = 1651
          elseif _pc == 2779 then
            O = a
            if i then _pc = 1958 else _pc = 3144 end
          elseif _pc == 2834 then
            j = "Character"
            N = f[j]
            W = "HumanoidRootPart"
            j = "FindFirstChild"
            j = N[j]
            j = j(N, W)
            h = j
            _pc = 3097
          elseif _pc == 3050 then
            a, f = p(i, a)
            if a then _pc = 836 else _pc = 1033 end
          end
        else
          if _pc == 3097 then
            O = z
            n = h
            _pc = 2457
          elseif _pc == 3114 then
            a = "_G"
            i = b[a]
            a = "MethodAim"
            p = i[a]
            i = "Near Player"
            E = p==i
            if E then _pc = 2707 else _pc = 2593 end
          elseif _pc == 3144 then
            _pc = 927
          elseif _pc == 3225 then
            N = "Character"
            J = a[N]
            j = "HumanoidRootPart"
            N = "FindFirstChild"
            N = J[N]
            N = N(J, j)
            f = N
            _pc = 1383
          elseif _pc == 3241 then
            O = Q
            if i then _pc = 579 else _pc = 2317 end
          elseif _pc == 3270 then
            Q = u
            O = J
            _pc = 2769
          elseif _pc == 3328 then
            i = "FindFirstChild"
            p = B[D[3]]
            Q = "SelectPlayer"
            i = p[i]
            a = b[Q]
            i = i(p, a)
            p = i
            a = O
            if i then _pc = 1295 else _pc = 1651 end
          elseif _pc == 3349 then
            f = "Character"
            Q = i[f]
            f = "HumanoidRootPart"
            a = Q[f]
            Q = "Position"
            p = a[Q]
            Z = p
            _pc = 489
          end
        end
      end
    end
  end
end

_FNS[220] = function(w, D)
  local E, O, Z
  local _pc = 2214
  while _pc do
    if _pc == 658 then
      return
    elseif _pc == 971 then
      E = "pcall"
      Z = _C(288, {})
      O = b[E]
      E = O(Z)
      _pc = 2470
    elseif _pc == 2214 then
      _pc = 2470
    elseif _pc == 2470 then
      E = "wait"
      O = b[E]
      Z = .1
      E = O(Z)
      if E then _pc = 971 else _pc = 658 end
    end
  end
end

_FNS[221] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "_G"
  O = b[E]
  E = "AimbotCamera"
  H = Z
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  H = Z
  E = "AimbotCam"
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  Z = nil
  E = O()
  return
end

_FNS[222] = function(w, D)
  local E, O, Z
  local _pc = 1587
  while _pc do
    if _pc == 715 then
      E = "pcall"
      Z = _C(289, {D[1]})
      O = b[E]
      E = O(Z)
      _pc = 2049
    elseif _pc == 1204 then
      return
    elseif _pc == 1587 then
      _pc = 2049
    elseif _pc == 2049 then
      E = "wait"
      O = b[E]
      Z = .1
      E = O(Z)
      if E then _pc = 715 else _pc = 1204 end
    end
  end
end

_FNS[223] = function(w, D)
  local E, H, O, Q, Z, a, f, i, n, p, u
  local _pc = 1507
  while _pc do
    if _pc == 450 then
      f = "FindFirstChild"
      u = "LeftClickRemote"
      f = a[f]
      f = f(a, u)
      Q = f
      _pc = 1538
    elseif _pc == 545 then
      O = nil
      return K({O})
    elseif _pc == 788 then
      n = "ToolTip"
      u = a[n]
      i = H
      n = "Blox Fruit"
      f = u==n
      Q = f
      if f then _pc = 450 else _pc = 1538 end
    elseif _pc == 1292 then
      i = nil
      a = nil
      _pc = 1963
    elseif _pc == 1507 then
      E = "ipairs"
      O = b[E]
      a = "GetChildren"
      p = B[D[1]]
      a = p[a]
      i = {a(p)}
      p = {O(K(i))}
      E = p[1]
      H = p[3]
      Z = p[2]
      p = E
      _pc = 1963
    elseif _pc == 1538 then
      if Q then _pc = 2801 else _pc = 1292 end
    elseif _pc == 1963 then
      H, a = p(Z, H)
      if H then _pc = 788 else _pc = 545 end
    elseif _pc == 2801 then
      return K({a})
    end
  end
end

_FNS[224] = function(w, D)
  local E, H, O, Z, a, i, p
  E = "pcall"
  Z = U()
  H = U()
  i = _C(290, {Z;H})
  B[Z] = w[1]
  B[H] = w[2]
  O = b[E]
  a = {O(i)}
  p = a[2]
  E = a[1]
  i = E
  return K({p})
end

_FNS[225] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 69
  while _pc do
    if _pc == 69 then
      Z = w[1]
      E = Z
      if Z then _pc = 2302 else _pc = 1763 end
    elseif _pc == 1051 then
      f = "Humanoid"
      Q = Z[f]
      f = "Health"
      a = Q[f]
      Q = 0
      i = a>Q
      H = i
      _pc = 1438
    elseif _pc == 1438 then
      E = H
      O = p
      _pc = 1763
    elseif _pc == 1763 then
      return K({E})
    elseif _pc == 2302 then
      p = O
      a = "Humanoid"
      i = "FindFirstChild"
      i = Z[i]
      i = i(Z, a)
      H = i
      if i then _pc = 1051 else _pc = 1438 end
    end
  end
end

_FNS[226] = function(w, D)
  local E, O, Z
  Z = w[1]
  E = B[D[1]]
  O = Z~=E
  return K({O})
end

_FNS[227] = function(w, D)
  local A, E, G, H, J, M, N, O, Q, S, W, Z, a, d, f, g, h, i, j, l, n, p, u, y, z
  local _pc = 213
  while _pc do
    if _pc < 2038 then
      if _pc == 181 then
        Z = "rz_FastAttack"
        E = B[D[1]]
        O = E[Z]
        return K({O})
      elseif _pc == 213 then
        E = B[D[1]]
        Z = "rz_FastAttack"
        O = E[Z]
        if O then _pc = 181 else _pc = 3461 end
      elseif _pc == 1090 then
        N = _C(292, {D[15], Z})
        Q = U()
        f = U()
        O = nil
        J = _C(293, {D[6], D[7];D[8];D[5], D[9]})
        B[Q] = E
        n = U()
        u = "task"
        B[f] = O
        E = b[u]
        u = "defer"
        O = E[u]
        u = _C(294, {D[5], f})
        E = O(u)
        u = U()
        E = "Process"
        z = "Connections"
        O = 0
        B[u] = O
        O = _C(295, {u})
        B[n] = O
        O = B[Z]
        O[E] = J
        J = _C(296, {D[10], D[6]})
        E = "GetAllBladeHits"
        O = B[Z]
        O[E] = J
        E = "GetClosestEnemy"
        J = _C(297, {})
        O = B[Z]
        O[E] = J
        O = B[Z]
        J = _C(298, {})
        E = "GetCombo"
        O[E] = J
        E = "UseFruitM1"
        J = _C(299, {D[11], D[12];D[10];D[8], D[5]})
        O = B[Z]
        j = "Connect"
        O[E] = J
        O = B[Z]
        J = _C(300, {Q, f;H;p;D[13], D[14]})
        E = "UseNormalClick"
        O[E] = J
        O = B[Z]
        J = _C(301, {D[15], D[9], D[5], n;u})
        E = "Attack"
        O[E] = J
        J = "table"
        E = b[J]
        J = "insert"
        O = E[J]
        h = B[D[9]]
        J = h[z]
        h = B[D[16]]
        j = h[j]
        z = {j(h, N)}
        E = O(J, K(z))
        z = "Character"
        h = B[D[5]]
        J = h[z]
        E = J
        if J then _pc = 3408 else _pc = 2145 end
      elseif _pc == 1684 then
        H = B[D[3]]
        i = B[D[2]]
        a = "RE/RegisterAttack"
        p = H(i, a)
        E = p
        _pc = 3123
      elseif _pc == 1994 then
        p = B[D[3]]
        a = B[D[2]]
        Q = "RE/RegisterHit"
        i = p(a, Q)
        E = i
        _pc = 2038
      end
    else
      if _pc == 2038 then
        p = U()
        B[p] = E
        E = "pcall"
        a = _C(291, {D[4]})
        O = b[E]
        Q = {O(a)}
        E = Q[1]
        i = Q[2]
        a = E
        E = a
        if a then _pc = 2835 else _pc = 1090 end
      elseif _pc == 2145 then
        z = "CharacterAdded"
        h = B[D[5]]
        J = h[z]
        h = "Wait"
        h = J[h]
        h = h(J)
        E = h
        _pc = 3408
      elseif _pc == 2835 then
        E = i
        _pc = 1090
      elseif _pc == 3123 then
        H = U()
        B[H] = E
        p = B[D[2]]
        E = p
        if p then _pc = 1994 else _pc = 2038 end
      elseif _pc == 3408 then
        O = _C(302, {Z})
        J = E
        h = U()
        z = _C(303, {h})
        E = "ChildAdded"
        B[h] = O
        O = J[E]
        E = "Connect"
        E = O[E]
        J = nil
        E = E(O, z)
        z = "CharacterAdded"
        E = B[D[5]]
        O = E[z]
        z = _C(304, {h})
        E = "Connect"
        E = O[E]
        E = E(O, z)
        h = k(h)
        E = "rz_FastAttack"
        O = B[D[1]]
        J = B[Z]
        O[E] = J
        O = B[Z]
        return K({O})
      elseif _pc == 3461 then
        E = "Distance"
        i = "attackPlayers"
        n = 0
        N = 0
        a = true
        l = "RightHand"
        H = "attackMobs"
        y = "RightLowerArm"
        A = "RightUpperArm"
        W = nil
        f = nil
        Z = 100
        Q = "Equipped"
        J = "ComboDebounce"
        u = "Debounce"
        h = 0
        d = "LeftLowerArm"
        S = "LeftUpperArm"
        j = "EnemyRootPart"
        z = "M1Combo"
        p = true
        M = "LeftHand"
        g = "HitboxLimbs"
        G = {y;A, d, S, l, M}
        O = {[E]=Z;[H]=p;[i]=a, [Q]=f, [u]=n, [J]=h;[z]=N;[j]=W, [g]=G}
        Z = U()
        B[Z] = O
        H = B[D[2]]
        E = H
        if H then _pc = 1684 else _pc = 3123 end
      end
    end
  end
end

_FNS[228] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 2763
  while _pc do
    if _pc == 502 then
      Z = "_G"
      E = b[Z]
      Z = "StopTween"
      H = false
      E[Z] = H
      return
    elseif _pc == 560 then
      i = p
      E = U()
      i = nil
      Q = "pcall"
      B[E] = a
      a = E
      f = _C(305, {a})
      E = b[Q]
      a = k(a)
      Q = E(f)
      _pc = 1126
    elseif _pc == 841 then
      O = Z
      if E then _pc = 1360 else _pc = 502 end
    elseif _pc == 952 then
      Z = "_G"
      E = b[Z]
      Z = "toposTween"
      H = {}
      E[Z] = H
      Z = O
      H = B[D[2]]
      E = H
      if H then _pc = 999 else _pc = 841 end
    elseif _pc == 999 then
      H = B[D[2]]
      p = "FindFirstChild"
      i = "BodyClip"
      p = H[p]
      p = p(H, i)
      E = p
      _pc = 841
    elseif _pc == 1126 then
      p, a = Z(H, p)
      if p then _pc = 560 else _pc = 952 end
    elseif _pc == 1360 then
      Z = B[D[2]]
      H = "BodyClip"
      E = Z[H]
      Z = "Destroy"
      Z = E[Z]
      Z = Z(E)
      _pc = 502
    elseif _pc == 2763 then
      E = "_G"
      O = b[E]
      Z = true
      E = "StopTween"
      O[E] = Z
      Q = "_G"
      O = false
      Z = "ipairs"
      B[D[1]] = O
      E = b[Z]
      a = b[Q]
      Q = "toposTween"
      i = a[Q]
      a = {E(i)}
      p = a[3]
      Z = a[1]
      H = a[2]
      _pc = 1126
    end
  end
end

_FNS[229] = function(w, D)
  local E, Z
  Z = {t(1, K(w))}
  return K({K(Z)})
end

_FNS[230] = function(w, D)
  local E, H, O, Z, i, p
  p = "game"
  H = b[p]
  p = "GetService"
  i = "ReplicatedStorage"
  p = H[p]
  p = p(H, i)
  H = "Modules"
  Z = p[H]
  H = "Net"
  E = Z[H]
  H = false
  Z = "RF/DungeonNPCNetworkFunction"
  O = E[Z]
  Z = "TeleportToDungeonHub"
  E = "InvokeServer"
  E = O[E]
  E = E(O, Z, H)
  return
end

_FNS[231] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  E = "_G"
  H = Z
  O = b[E]
  E = "TapKichHaiTac"
  i = "_G"
  O[E] = H
  H = "_G"
  E = b[H]
  H = "Settings"
  O = E[H]
  E = "Piraid"
  H = Z
  Z = nil
  O[E] = H
  E = "SaveSettings"
  O = b[E]
  E = O()
  E = "StopTween"
  O = b[E]
  p = b[i]
  i = "TapKichHaiTac"
  H = p[i]
  E = O(H)
  return
end

_FNS[232] = function(w, D)
  local E, O, Z
  local _pc = 3370
  while _pc do
    if _pc == 1889 then
      return
    elseif _pc == 2408 then
      Z = _C(306, {})
      E = "pcall"
      O = b[E]
      E = O(Z)
      _pc = 2587
    elseif _pc == 2587 then
      Z = .1
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 2408 else _pc = 1889 end
    elseif _pc == 3370 then
      _pc = 2587
    end
  end
end

_FNS[233] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 1356
  while _pc do
    if _pc == 152 then
      Q = "_G"
      H = "task"
      E = b[H]
      H = "wait"
      O = E[H]
      H = .6
      E = O(H)
      E = "ipairs"
      O = b[E]
      a = b[Q]
      Q = "toposTween"
      i = a[Q]
      a = {O(i)}
      E = a[1]
      p = a[3]
      H = a[2]
      i = E
      _pc = 265
    elseif _pc == 265 then
      p, Q = i(H, p)
      if p then _pc = 1604 else _pc = 743 end
    elseif _pc == 617 then
      Z = nil
      return
    elseif _pc == 743 then
      O = false
      B[D[2]] = O
      _pc = 617
    elseif _pc == 1356 then
      i = "Enum"
      p = b[i]
      i = "PlaybackState"
      H = p[i]
      p = "Completed"
      E = H[p]
      Z = w[1]
      O = Z==E
      if O then _pc = 152 else _pc = 617 end
    elseif _pc == 1604 then
      f = B[D[1]]
      O = Q==f
      a = p
      if O then _pc = 2985 else _pc = 2686 end
    elseif _pc == 2686 then
      Q = nil
      a = nil
      _pc = 265
    elseif _pc == 2985 then
      u = "table"
      f = b[u]
      Q = nil
      u = "remove"
      O = f[u]
      J = "_G"
      n = b[J]
      J = "toposTween"
      u = n[J]
      f = O(u, a)
      a = nil
      _pc = 743
    end
  end
end

_FNS[234] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2037
  while _pc do
    if _pc < 2028 then
      if _pc < 729 then
        if _pc == 9 then
          _pc = 1381
        elseif _pc == 361 then
          E = {}
          Z = nil
          return K(E)
        elseif _pc == 443 then
          H = "HttpService"
          E = "game"
          O = b[E]
          a = "https://games.roblox.com/v1/games/"
          E = "GetService"
          p = "game"
          E = O[E]
          E = E(O, H)
          n = "game"
          H = b[p]
          u = b[n]
          n = "PlaceId"
          f = u[n]
          u = "/servers/Public?sortOrder=Asc&limit=100"
          Q = f..u
          i = a..Q
          a = "HttpGet"
          a = H[a]
          p = {a(H, i)}
          O = "JSONDecode"
          O = E[O]
          O = O(E, K(p))
          Z = O
          _pc = 2586
        elseif _pc == 532 then
          i = "pairs"
          p = b[i]
          u = "data"
          f = Z[u]
          u = {p(f)}
          i = u[1]
          a = u[2]
          Q = u[3]
          _pc = 3195
        end
      else
        if _pc == 729 then
          Q = "nextPageCursor"
          a = Z[Q]
          Q = "null"
          i = a~=Q
          H = i
          _pc = 1039
        elseif _pc == 1039 then
          O = p
          if H then _pc = 2163 else _pc = 532 end
        elseif _pc == 1142 then
          H = "game"
          p = "HttpService"
          E = b[H]
          H = "GetService"
          i = "game"
          H = E[H]
          H = H(E, p)
          p = b[i]
          Q = "https://games.roblox.com/v1/games/"
          J = "game"
          n = b[J]
          J = "PlaceId"
          u = n[J]
          J = "/servers/Public?sortOrder=Asc&limit=100&cursor="
          h = B[D[1]]
          n = J..h
          f = u..n
          a = Q..f
          Q = "HttpGet"
          E = "JSONDecode"
          Q = p[Q]
          i = {Q(p, a)}
          E = H[E]
          E = E(H, K(i))
          Z = E
          _pc = 2586
        elseif _pc == 1230 then
          u = true
          p = Q
          J = "tostring"
          n = b[J]
          z = "id"
          h = f[z]
          J = n(h)
          n = U()
          z = "playing"
          B[n] = J
          N = "maxPlayers"
          h = f[z]
          z = f[N]
          J = h<z
          if J then _pc = 2121 else _pc = 1381 end
        elseif _pc == 1381 then
          u = nil
          n = k(n)
          p = nil
          f = nil
          _pc = 3195
        end
      end
    else
      if _pc < 2881 then
        if _pc == 2028 then
          if u then _pc = 2881 else _pc = 9 end
        elseif _pc == 2037 then
          O = nil
          H = ""
          E = B[D[1]]
          Z = O
          O = E==H
          if O then _pc = 443 else _pc = 1142 end
        elseif _pc == 2121 then
          N = 1
          z = B[D[2]]
          h = z[N]
          z = B[D[3]]
          J = h~=z
          if J then _pc = 2902 else _pc = 3234 end
        elseif _pc == 2163 then
          p = "nextPageCursor"
          H = Z[p]
          B[D[1]] = H
          _pc = 532
        elseif _pc == 2586 then
          p = O
          a = "nextPageCursor"
          i = Z[a]
          H = i
          if i then _pc = 729 else _pc = 1039 end
        end
      else
        if _pc == 2881 then
          j = "table"
          N = b[j]
          j = "insert"
          z = N[j]
          j = B[D[2]]
          W = B[n]
          N = z(j, W)
          j = _C(307, {D[4], n})
          N = "pcall"
          z = b[N]
          E = {}
          N = z(j)
          j = "task"
          N = b[j]
          j = "wait"
          z = N[j]
          j = 4
          N = z(j)
          return K(E)
        elseif _pc == 2902 then
          N = "table"
          J = {}
          B[D[2]] = J
          z = b[N]
          N = "insert"
          h = z[N]
          N = B[D[2]]
          j = B[D[3]]
          z = h(N, j)
          _pc = 3234
        elseif _pc == 3195 then
          Q, f = i(a, Q)
          if Q then _pc = 1230 else _pc = 361 end
        elseif _pc == 3206 then
          h = false
          u = h
          _pc = 2028
        elseif _pc == 3234 then
          N = "table"
          z = b[N]
          N = "find"
          h = z[N]
          N = B[D[2]]
          j = B[n]
          z = h(N, j)
          if z then _pc = 3206 else _pc = 2028 end
        end
      end
    end
  end
end

_FNS[235] = function(w, D)
  local E, O, Z
  local _pc = 73
  while _pc do
    if _pc == 73 then
      _pc = 1666
    elseif _pc == 1666 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 4
      E = O(Z)
      if E then _pc = 2519 else _pc = 2894 end
    elseif _pc == 2519 then
      E = "TPReturner"
      O = b[E]
      E = O()
      _pc = 1666
    elseif _pc == 2894 then
      return
    end
  end
end

_FNS[236] = function(w, D)
  local E, H, O, Z, p
  local _pc = 1311
  while _pc do
    if _pc == 626 then
      return
    elseif _pc == 691 then
      E = "InvokeServer"
      O = B[D[2]]
      p = B[D[1]]
      H = "Buy"
      Z = H..p
      H = true
      E = O[E]
      E = E(O, Z, H)
      Z = E
      E = 1
      O = Z==E
      if O then _pc = 2636 else _pc = 2438 end
    elseif _pc == 1311 then
      Z = "DragonClaw"
      E = B[D[1]]
      O = E==Z
      if O then _pc = 2690 else _pc = 691 end
    elseif _pc == 2438 then
      Z = nil
      _pc = 626
    elseif _pc == 2590 then
      Z = nil
      _pc = 626
    elseif _pc == 2636 then
      H = "table"
      E = b[H]
      H = "insert"
      O = E[H]
      H = B[D[3]]
      p = B[D[1]]
      E = O(H, p)
      _pc = 2438
    elseif _pc == 2690 then
      p = "1"
      O = B[D[2]]
      E = "InvokeServer"
      H = "DragonClaw"
      Z = "BlackbeardReward"
      E = O[E]
      E = E(O, Z, H, p)
      Z = E
      E = 1
      O = Z==E
      if O then _pc = 3015 else _pc = 2590 end
    elseif _pc == 3015 then
      H = "table"
      E = b[H]
      H = "insert"
      O = E[H]
      p = "DragonClaw"
      H = B[D[3]]
      E = O(H, p)
      _pc = 2590
    end
  end
end

_FNS[237] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  local _pc = 305
  while _pc do
    if _pc == 305 then
      E = "ipairs"
      O = b[E]
      p = B[D[1]]
      a = "GetDescendants"
      a = p[a]
      i = {a(p)}
      p = {O(K(i))}
      E = p[1]
      Z = p[2]
      H = p[3]
      p = E
      _pc = 1285
    elseif _pc == 511 then
      return
    elseif _pc == 804 then
      i = nil
      a = nil
      _pc = 1285
    elseif _pc == 1285 then
      H, a = p(Z, H)
      if H then _pc = 2309 else _pc = 511 end
    elseif _pc == 1792 then
      O = "CanCollide"
      Q = false
      a[O] = Q
      _pc = 804
    elseif _pc == 2309 then
      Q = "BasePart"
      i = H
      O = "IsA"
      O = a[O]
      O = O(a, Q)
      if O then _pc = 1792 else _pc = 804 end
    end
  end
end

_FNS[238] = function(w, D)
  local E, H, O, Z, a, i, p
  a = "InvokeServer"
  Z = "teleport"
  O = B[D[1]]
  i = "getjob"
  E = "InvokeServer"
  H = B[D[1]]
  a = H[a]
  p = {a(H, i)}
  E = O[E]
  E = E(O, Z, K(p))
  return
end

_FNS[239] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 2301
  while _pc do
    if _pc == 2031 then
      Z = k(Z)
      E = {}
      p = nil
      H = nil
      return K(E)
    elseif _pc == 2301 then
      Z = B[D[1]]
      g = "os"
      J = 65280
      Q = B[D[2]]
      f = "description"
      H = "embeds"
      E = "content"
      N = "text"
      n = "color"
      h = "footer"
      a = "title"
      u = B[D[3]]
      j = "Blue X Hub"
      W = b[g]
      g = "date"
      z = {[N]=j}
      j = W[g]
      N = "timestamp"
      g = "!%Y-%m-%dT%H:%M:%SZ"
      W = j(g)
      i = {[a]=Q;[f]=u, [n]=J, [h]=z;[N]=W}
      p = {i}
      O = {[E]=Z;[H]=p}
      E = "pcall"
      Z = U()
      p = _C(308, {Z, D[4]})
      B[Z] = O
      O = b[E]
      i = {O(p)}
      H = i[2]
      E = i[1]
      p = E
      O = not p
      if O then _pc = 3435 else _pc = 2031 end
    elseif _pc == 3435 then
      E = "warn"
      i = "Send Webhook Error: "
      O = b[E]
      E = O(i, H)
      _pc = 2031
    end
  end
end

_FNS[240] = function(w, D)
  local E, H, O, Z, p
  H = "readfile"
  O = B[D[1]]
  Z = b[H]
  p = B[D[2]]
  H = {Z(p)}
  Z = "JSONDecode"
  Z = O[Z]
  E = {Z(O, K(H))}
  return K({K(E)})
end

_FNS[241] = function(w, D)
  local E, H, O, Z, p
  local _pc = 423
  while _pc do
    if _pc < 1831 then
      if _pc == 423 then
        E = "GetMoonInSea"
        O = b[E]
        E = O()
        O = "CheckMoon"
        b[O] = E
        H = "CheckMoon"
        p = "Moon0"
        Z = b[H]
        H = b[p]
        O = Z==H
        if O then _pc = 904 else _pc = 1148 end
      elseif _pc == 904 then
        Z = "Update"
        H = "Status Moon:"
        p = "0 / 7"
        O = B[D[1]]
        Z = O[Z]
        Z = Z(O, H, p)
        _pc = 2545
      elseif _pc == 1007 then
        p = "Moon2"
        H = "CheckMoon"
        Z = b[H]
        H = b[p]
        O = Z==H
        if O then _pc = 1872 else _pc = 3176 end
      elseif _pc == 1148 then
        p = "Moon1"
        H = "CheckMoon"
        Z = b[H]
        H = b[p]
        O = Z==H
        if O then _pc = 1414 else _pc = 1007 end
      elseif _pc == 1224 then
        p = "7 / 7"
        O = B[D[1]]
        H = "Status Moon:"
        Z = "Update"
        Z = O[Z]
        Z = Z(O, H, p)
        _pc = 2545
      elseif _pc == 1414 then
        Z = "Update"
        H = "Status Moon:"
        p = "1 / 7"
        O = B[D[1]]
        Z = O[Z]
        Z = Z(O, H, p)
        _pc = 2545
      elseif _pc == 1491 then
        H = "Status Moon:"
        Z = "Update"
        O = B[D[1]]
        Z = O[Z]
        p = "6 / 7"
        Z = Z(O, H, p)
        _pc = 2545
      elseif _pc == 1504 then
        p = "Moon7"
        H = "CheckMoon"
        Z = b[H]
        H = b[p]
        O = Z==H
        if O then _pc = 1224 else _pc = 2545 end
      end
    else
      if _pc < 2503 then
        if _pc == 1831 then
          p = "Moon5Last"
          H = "CheckMoon"
          Z = b[H]
          H = b[p]
          O = Z==H
          if O then _pc = 2475 else _pc = 2503 end
        elseif _pc == 1872 then
          p = "2 / 7"
          O = B[D[1]]
          H = "Status Moon:"
          Z = "Update"
          Z = O[Z]
          Z = Z(O, H, p)
          _pc = 2545
        elseif _pc == 1979 then
          H = "Status Moon:"
          Z = "Update"
          O = B[D[1]]
          Z = O[Z]
          p = "3 / 7 ( Next Night Full Moon)"
          Z = Z(O, H, p)
          _pc = 2545
        elseif _pc == 2475 then
          O = B[D[1]]
          Z = "Update"
          p = "5 / 7 ( Last Night )"
          H = "Status Moon:"
          Z = O[Z]
          Z = Z(O, H, p)
          _pc = 2545
        end
      else
        if _pc == 2503 then
          H = "CheckMoon"
          p = "Moon6"
          Z = b[H]
          H = b[p]
          O = Z==H
          if O then _pc = 1491 else _pc = 1504 end
        elseif _pc == 2545 then
          return
        elseif _pc == 2895 then
          H = "CheckMoon"
          p = "Moon4Full"
          Z = b[H]
          H = b[p]
          O = Z==H
          if O then _pc = 3173 else _pc = 1831 end
        elseif _pc == 3173 then
          O = B[D[1]]
          H = "Status Moon:"
          p = "4 / 7 ( Full Moon )"
          Z = "Update"
          Z = O[Z]
          Z = Z(O, H, p)
          _pc = 2545
        elseif _pc == 3176 then
          H = "CheckMoon"
          Z = b[H]
          p = "Moon3"
          H = b[p]
          O = Z==H
          if O then _pc = 1979 else _pc = 2895 end
        end
      end
    end
  end
end

_FNS[242] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 1563
  while _pc do
    if _pc < 1563 then
      if _pc == 121 then
        O = B[D[2]]
        f = "MobKillCake"
        p = "Update"
        i = "Status Cake Prince:"
        Q = b[f]
        p = O[p]
        f = "/500"
        a = Q..f
        p = p(O, i, a)
        O = false
        p = "CakeReadySpawn"
        b[p] = O
        _pc = 2738
      elseif _pc == 241 then
        h = "Dough King"
        J = "FindFirstChild"
        n = B[D[1]]
        J = n[J]
        J = J(n, h)
        f = J
        _pc = 871
      elseif _pc == 283 then
        Q = B[D[1]]
        f = "Remotes"
        a = Q[f]
        Q = "CommF_"
        i = a[Q]
        a = "InvokeServer"
        Q = "CakePrinceSpawner"
        a = i[a]
        a = a(i, Q)
        _pc = 3033
      elseif _pc == 871 then
        a = f
        O = u
        _pc = 1266
      elseif _pc == 882 then
        Z = B[D[1]]
        H = "Remotes"
        p = "RemoteCheckCake"
        E = Z[H]
        Z = "CommF_"
        O = E[Z]
        Z = "CakePrinceSpawner"
        E = "InvokeServer"
        H = true
        E = O[E]
        E = E(O, Z, H)
        O = "RemoteCheckCake"
        Z = "tostring"
        b[O] = E
        O = b[Z]
        H = b[p]
        Z = O(H)
        O = "GetTextCake"
        i = "GetTextCake"
        b[O] = Z
        p = "string"
        H = b[p]
        p = "match"
        O = H[p]
        p = b[i]
        i = "(%d+)"
        H = O(p, i)
        O = "MobKillCake"
        p = "MobKillCake"
        b[O] = H
        O = b[p]
        if O then _pc = 121 else _pc = 1650 end
      elseif _pc == 1076 then
        _pc = 2738
      elseif _pc == 1156 then
        O = i
        if p then _pc = 2913 else _pc = 2491 end
      elseif _pc == 1266 then
        p = a
        O = Q
        _pc = 1156
      end
    else
      if _pc < 2491 then
        if _pc == 1563 then
          E = "DungeonWorld"
          O = b[E]
          if O then _pc = 1961 else _pc = 882 end
        elseif _pc == 1650 then
          i = O
          a = B[D[3]]
          Q = "FindFirstChild"
          f = "Cake Prince"
          Q = a[Q]
          Q = Q(a, f)
          p = Q
          if Q then _pc = 1156 else _pc = 3285 end
        elseif _pc == 1961 then
          return
        elseif _pc == 1977 then
          n = B[D[3]]
          J = "FindFirstChild"
          u = O
          J = n[J]
          h = "Dough King"
          J = J(n, h)
          f = J
          if J then _pc = 871 else _pc = 241 end
        end
      else
        if _pc == 2491 then
          Q = "_G"
          a = b[Q]
          Q = "SpawnCake"
          i = a[Q]
          if i then _pc = 283 else _pc = 3033 end
        elseif _pc == 2738 then
          return
        elseif _pc == 2913 then
          a = "Status Cake Prince:"
          i = "Update"
          p = B[D[2]]
          i = p[i]
          Q = "✅️ Spawn"
          i = i(p, a, Q)
          i = "CakeReadySpawn"
          p = false
          b[i] = p
          _pc = 1076
        elseif _pc == 3033 then
          a = "Update"
          f = "0/500"
          Q = "Status Cake Prince:"
          i = B[D[2]]
          a = i[a]
          a = a(i, Q, f)
          a = "CakeReadySpawn"
          i = true
          b[a] = i
          _pc = 1076
        elseif _pc == 3285 then
          Q = O
          u = "FindFirstChild"
          n = "Cake Prince"
          f = B[D[1]]
          u = f[u]
          u = u(f, n)
          a = u
          if u then _pc = 1266 else _pc = 1977 end
        end
      end
    end
  end
end

_FNS[243] = function(w, D)
  local E, H, O, Z, p
  local _pc = 1714
  while _pc do
    if _pc == 754 then
      O = B[D[2]]
      E = "Update"
      E = O[E]
      H = "I Don't Know"
      Z = "Status Spy Leviathan:"
      E = E(O, Z, H)
      _pc = 946
    elseif _pc == 946 then
      _pc = 2664
    elseif _pc == 1229 then
      H = B[D[1]]
      p = "Remotes"
      Z = H[p]
      p = "1"
      H = "CommF_"
      E = Z[H]
      H = "InfoLeviathan"
      Z = "InvokeServer"
      Z = E[Z]
      Z = Z(E, H, p)
      E = 5
      O = Z==E
      if O then _pc = 3160 else _pc = 2406 end
    elseif _pc == 1714 then
      E = "World3"
      O = b[E]
      if O then _pc = 1229 else _pc = 2664 end
    elseif _pc == 2156 then
      O = B[D[2]]
      E = "Update"
      Z = "Status Spy Leviathan:"
      H = "Go To Buy Spy"
      E = O[E]
      E = E(O, Z, H)
      _pc = 946
    elseif _pc == 2406 then
      p = "Remotes"
      H = B[D[1]]
      Z = H[p]
      H = "CommF_"
      p = "1"
      E = Z[H]
      Z = "InvokeServer"
      Z = E[Z]
      H = "InfoLeviathan"
      Z = Z(E, H, p)
      E = -1
      O = Z==E
      if O then _pc = 754 else _pc = 2156 end
    elseif _pc == 2664 then
      return
    elseif _pc == 3160 then
      E = "Update"
      Z = "Status Spy Leviathan:"
      O = B[D[2]]
      H = "Go To Find Leviathan"
      E = O[E]
      E = E(O, Z, H)
      _pc = 946
    end
  end
end

_FNS[244] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 3207
  while _pc do
    if _pc < 2255 then
      if _pc == 30 then
        h = "Urban"
        J = "FindFirstChild"
        n = B[D[2]]
        J = n[J]
        J = J(n, h)
        f = J
        _pc = 849
      elseif _pc == 447 then
        O = H
        E = Z
        _pc = 2951
      elseif _pc == 457 then
        J = "FindFirstChild"
        n = B[D[2]]
        h = "Deandre"
        u = O
        J = n[J]
        J = J(n, h)
        f = J
        if J then _pc = 849 else _pc = 30 end
      elseif _pc == 482 then
        O = Q
        p = a
        _pc = 2651
      elseif _pc == 653 then
        O = B[D[3]]
        E = "Update"
        H = "❌️ Not Spawn"
        E = O[E]
        Z = "Status Elite Hunter:"
        E = E(O, Z, H)
        _pc = 2893
      elseif _pc == 849 then
        O = u
        a = f
        _pc = 482
      elseif _pc == 919 then
        a = B[D[1]]
        i = O
        f = "Urban"
        Q = "FindFirstChild"
        Q = a[Q]
        Q = Q(a, f)
        p = Q
        if Q then _pc = 2651 else _pc = 2255 end
      end
    else
      if _pc == 2255 then
        f = B[D[2]]
        u = "FindFirstChild"
        u = f[u]
        Q = O
        n = "Diablo"
        u = u(f, n)
        a = u
        if u then _pc = 482 else _pc = 457 end
      elseif _pc == 2651 then
        Z = p
        O = i
        _pc = 447
      elseif _pc == 2893 then
        return
      elseif _pc == 2951 then
        if E then _pc = 3038 else _pc = 653 end
      elseif _pc == 3038 then
        E = "Update"
        Z = "Status Elite Hunter:"
        H = "✅️ Spawn"
        O = B[D[3]]
        E = O[E]
        E = E(O, Z, H)
        _pc = 2893
      elseif _pc == 3207 then
        p = "Diablo"
        H = "FindFirstChild"
        Z = B[D[1]]
        H = Z[H]
        H = H(Z, p)
        E = H
        if H then _pc = 2951 else _pc = 3462 end
      elseif _pc == 3462 then
        H = O
        a = "Deandre"
        p = B[D[1]]
        i = "FindFirstChild"
        i = p[i]
        i = i(p, a)
        Z = i
        if i then _pc = 447 else _pc = 919 end
      end
    end
  end
end

_FNS[245] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 3215
  while _pc do
    if _pc < 1821 then
      if _pc < 896 then
        if _pc < 599 then
          if _pc == 65 then
            if E then _pc = 3400 else _pc = 1477 end
          elseif _pc == 167 then
            a = H
            i = "_G"
            p = b[i]
            i = "EyesCount"
            p[i] = a
            J = "tostring"
            p = B[D[1]]
            f = b[J]
            J = f(H)
            H = nil
            Z = nil
            f = " Eyes"
            a = "Status Eyes Tyrant:"
            Q = J..f
            E = {}
            i = "Update"
            i = p[i]
            i = i(p, a, Q)
            return K(E)
          elseif _pc == 294 then
            j = "Transparency"
            N = Q[j]
            j = 0
            z = N==j
            J = z
            _pc = 1280
          elseif _pc == 594 then
            u = Q
            n = O
            if Q then _pc = 880 else _pc = 2627 end
          end
        else
          if _pc == 599 then
            O = u
            if E then _pc = 1779 else _pc = 594 end
          elseif _pc == 618 then
            O = J
            E = n
            _pc = 599
          elseif _pc == 725 then
            f = E
            E = p
            if p then _pc = 3443 else _pc = 65 end
          elseif _pc == 842 then
            f = O
            u = "FindFirstChild"
            n = "E"
            u = a[u]
            u = u(a, n)
            Q = u
            if u then _pc = 1840 else _pc = 2736 end
          elseif _pc == 880 then
            z = "IsA"
            N = "BasePart"
            z = Q[z]
            h = O
            z = z(Q, N)
            J = z
            if z then _pc = 294 else _pc = 1280 end
          end
        end
      else
        if _pc < 1477 then
          if _pc == 896 then
            Z = E
            O = 0
            H = O
            if Z then _pc = 1999 else _pc = 167 end
          elseif _pc == 983 then
            N = "Transparency"
            z = i[N]
            N = 0
            h = z==N
            n = h
            _pc = 618
          elseif _pc == 1280 then
            u = J
            O = h
            _pc = 2627
          elseif _pc == 1422 then
            u = 1
            H += u
            _pc = 3256
          elseif _pc == 1430 then
            z = "Transparency"
            h = p[z]
            z = 0
            J = h==z
            u = J
            _pc = 2635
          end
        else
          if _pc == 1477 then
            u = O
            E = i
            if i then _pc = 1805 else _pc = 599 end
          elseif _pc == 1624 then
            O = J
            if n then _pc = 2750 else _pc = 2456 end
          elseif _pc == 1627 then
            Q = "workspace"
            a = b[Q]
            Q = "Map"
            i = a[Q]
            a = "TikiOutpost"
            p = i[a]
            a = "IslandModel"
            i = "FindFirstChild"
            i = p[i]
            i = i(p, a)
            Z = i
            _pc = 2980
          elseif _pc == 1779 then
            E = 1
            H += E
            _pc = 594
          elseif _pc == 1805 then
            h = "IsA"
            z = "BasePart"
            J = O
            h = i[h]
            h = h(i, z)
            n = h
            if h then _pc = 983 else _pc = 618 end
          end
        end
      end
    else
      if _pc < 2750 then
        if _pc < 2456 then
          if _pc == 1821 then
            W = "Transparency"
            j = f[W]
            W = 0
            N = j==W
            h = N
            _pc = 1998
          elseif _pc == 1840 then
            n = "E"
            J = "Eye3"
            u = a[n]
            n = "FindFirstChild"
            n = u[n]
            n = n(u, J)
            Q = n
            _pc = 2736
          elseif _pc == 1998 then
            O = z
            n = h
            _pc = 1624
          elseif _pc == 1999 then
            E = "Eye1"
            O = "FindFirstChild"
            O = Z[O]
            O = O(Z, E)
            E = "Eye2"
            p = O
            O = "FindFirstChild"
            O = Z[O]
            O = O(Z, E)
            i = O
            E = "IslandChunks"
            O = "FindFirstChild"
            O = Z[O]
            O = O(Z, E)
            a = O
            E = a
            if a then _pc = 842 else _pc = 2366 end
          elseif _pc == 2366 then
            Q = E
            E = a
            if a then _pc = 3120 else _pc = 725 end
          end
        else
          if _pc == 2456 then
            Q = nil
            i = nil
            f = nil
            a = nil
            p = nil
            _pc = 167
          elseif _pc == 2627 then
            O = n
            if u then _pc = 1422 else _pc = 3256 end
          elseif _pc == 2635 then
            E = u
            O = n
            _pc = 65
          elseif _pc == 2694 then
            J = "E"
            n = a[J]
            J = "FindFirstChild"
            h = "Eye4"
            J = n[J]
            J = J(n, h)
            f = J
            _pc = 3140
          elseif _pc == 2736 then
            E = Q
            O = f
            _pc = 2366
          end
        end
      else
        if _pc < 3215 then
          if _pc == 2750 then
            n = 1
            H += n
            _pc = 2456
          elseif _pc == 2980 then
            E = Z
            O = H
            _pc = 896
          elseif _pc == 2994 then
            H = O
            a = "workspace"
            i = b[a]
            a = "Map"
            p = i[a]
            a = "TikiOutpost"
            i = "FindFirstChild"
            i = p[i]
            i = i(p, a)
            Z = i
            if i then _pc = 1627 else _pc = 2980 end
          elseif _pc == 3120 then
            u = O
            J = "E"
            n = "FindFirstChild"
            n = a[n]
            n = n(a, J)
            f = n
            if n then _pc = 2694 else _pc = 3140 end
          elseif _pc == 3140 then
            O = u
            E = f
            _pc = 725
          end
        else
          if _pc == 3215 then
            H = "workspace"
            Z = b[H]
            H = "FindFirstChild"
            p = "Map"
            H = Z[H]
            H = H(Z, p)
            E = H
            if H then _pc = 2994 else _pc = 896 end
          elseif _pc == 3256 then
            n = f
            J = O
            if f then _pc = 3451 else _pc = 1624 end
          elseif _pc == 3400 then
            O = 1
            H += O
            _pc = 1477
          elseif _pc == 3443 then
            n = O
            h = "BasePart"
            J = "IsA"
            J = p[J]
            J = J(p, h)
            u = J
            if J then _pc = 1430 else _pc = 2635 end
          elseif _pc == 3451 then
            N = "IsA"
            j = "BasePart"
            N = f[N]
            N = N(f, j)
            h = N
            z = O
            if N then _pc = 1821 else _pc = 1998 end
          end
        end
      end
    end
  end
end

_FNS[246] = function(w, D)
  local E, H, O, Z, p
  local _pc = 327
  while _pc do
    if _pc == 327 then
      p = "game"
      H = b[p]
      p = "Workspace"
      Z = H[p]
      H = "_WorldOrigin"
      E = Z[H]
      Z = "Locations"
      O = E[Z]
      Z = "Mirage Island"
      E = "FindFirstChild"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 3129 else _pc = 1387 end
    elseif _pc == 1387 then
      Z = "Status Mirage Island:"
      E = "Update"
      O = B[D[1]]
      E = O[E]
      H = "❌ Not Spawn"
      E = E(O, Z, H)
      _pc = 2466
    elseif _pc == 2466 then
      return
    elseif _pc == 3129 then
      E = "Update"
      Z = "Status Mirage Island:"
      H = "✅ Spawn"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z, H)
      _pc = 2466
    end
  end
end

_FNS[247] = function(w, D)
  local E, H, O, Z, p
  local _pc = 2727
  while _pc do
    if _pc == 951 then
      return
    elseif _pc == 1708 then
      O = B[D[1]]
      E = "Update"
      H = "✅ Spawn"
      E = O[E]
      Z = "Status Kitsune Island:"
      E = E(O, Z, H)
      _pc = 951
    elseif _pc == 1933 then
      E = "Update"
      H = "❌ Not Spawn"
      O = B[D[1]]
      E = O[E]
      Z = "Status Kitsune Island:"
      E = E(O, Z, H)
      _pc = 951
    elseif _pc == 2727 then
      p = "game"
      H = b[p]
      p = "Workspace"
      Z = H[p]
      H = "_WorldOrigin"
      E = Z[H]
      Z = "Locations"
      O = E[Z]
      Z = "Kitsune Island"
      E = "FindFirstChild"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 1708 else _pc = 1933 end
    end
  end
end

_FNS[248] = function(w, D)
  local E, H, O, Z, p
  local _pc = 1772
  while _pc do
    if _pc == 1467 then
      E = "Update"
      O = B[D[1]]
      H = "❌ Not Spawn"
      Z = "Status Prehistoric Island:"
      E = O[E]
      E = E(O, Z, H)
      _pc = 2339
    elseif _pc == 1772 then
      p = "game"
      H = b[p]
      p = "Workspace"
      Z = H[p]
      H = "_WorldOrigin"
      E = Z[H]
      Z = "Locations"
      O = E[Z]
      Z = "Prehistoric Island"
      E = "FindFirstChild"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 2241 else _pc = 1467 end
    elseif _pc == 2241 then
      H = "✅ Spawn"
      E = "Update"
      Z = "Status Prehistoric Island:"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z, H)
      _pc = 2339
    elseif _pc == 2339 then
      return
    end
  end
end

_FNS[249] = function(w, D)
  local E, H, O, Z, p
  local _pc = 36
  while _pc do
    if _pc == 36 then
      p = "game"
      H = b[p]
      p = "Workspace"
      Z = H[p]
      H = "_WorldOrigin"
      E = Z[H]
      Z = "Locations"
      O = E[Z]
      E = "FindFirstChild"
      Z = "Frozen Dimension"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 2154 else _pc = 2637 end
    elseif _pc == 1715 then
      return
    elseif _pc == 2154 then
      O = B[D[1]]
      Z = "Status Frozen Dimension:"
      E = "Update"
      E = O[E]
      H = "✅ Spawn"
      E = E(O, Z, H)
      _pc = 1715
    elseif _pc == 2637 then
      H = "❌ Not Spawn"
      Z = "Status Frozen Dimension:"
      E = "Update"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z, H)
      _pc = 1715
    end
  end
end

_FNS[250] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 503
  while _pc do
    if _pc < 2139 then
      if _pc < 890 then
        if _pc < 416 then
          if _pc < 282 then
            if _pc == 21 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              p = "new"
              i = 36.852081298828
              a = 149.12843322754
              Z = H[p]
              p = -1612.7957763672
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 71 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Candy Island"
              O = E==Z
              if O then _pc = 855 else _pc = 3454 end
            elseif _pc == 77 then
              p = "CFrame"
              a = 609.2800292969
              O = B[D[1]]
              H = b[p]
              p = "new"
              i = 306.1306152344
              Z = H[p]
              p = -281.9370727539
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 148 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Floating Turtle"
              O = E==Z
              if O then _pc = 2607 else _pc = 1856 end
            elseif _pc == 166 then
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              p = "new"
              a = 1582.2380371094
              Z = H[p]
              i = 15.09425163269
              p = -690.33081054688
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 275 then
              p = "CFrame"
              i = 11.6796875
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              a = 1819.7841796875
              p = 61163.8515625
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          else
            if _pc == 282 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Ice Castle"
              O = E==Z
              if O then _pc = 2405 else _pc = 2703 end
            elseif _pc == 312 then
              i = 4.7514905929565
              O = B[D[1]]
              p = "CFrame"
              a = 3803.5456542969
              H = b[p]
              p = "new"
              Z = H[p]
              p = -1181.3093261719
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 313 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Castle On The Sea"
              O = E==Z
              if O then _pc = 3075 else _pc = 1181 end
            elseif _pc == 314 then
              _pc = 2874
            elseif _pc == 318 then
              p = "CFrame"
              i = 79.93204498291
              a = -10988.84765625
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              p = -902.56817626953
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 336 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Prison"
              O = E==Z
              if O then _pc = 3419 else _pc = 1065 end
            elseif _pc == 358 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Flamingo Mansion"
              O = E==Z
              if O then _pc = 77 else _pc = 2139 end
            end
          end
        else
          if _pc < 613 then
            if _pc == 416 then
              O = B[D[1]]
              i = 50.963626861572
              p = "CFrame"
              H = b[p]
              p = "new"
              a = 4281.0278320313
              Z = H[p]
              p = -4914.8212890625
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 503 then
              Z = "_G"
              E = b[Z]
              Z = "TpDao"
              O = E[Z]
              if O then _pc = 3068 else _pc = 2874 end
            elseif _pc == 515 then
              O = B[D[1]]
              i = 1682.8092041016
              p = "CFrame"
              H = b[p]
              p = "new"
              Z = H[p]
              a = -7190.9853515625
              p = 2681.2736816406
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 576 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              p = "new"
              a = 609.2800292969
              i = 306.1306152344
              Z = H[p]
              p = -281.9370727539
              H = {Z(p, i, a)}
              E = O(K(H))
              E = "wait"
              O = b[E]
              Z = .2
              E = O(Z)
              O = B[D[1]]
              i = 77.220390319824
              p = "CFrame"
              H = b[p]
              a = 255.82550048828
              p = "new"
              Z = H[p]
              p = -380.4792785645
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 580 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Two Snow Mountain"
              O = E==Z
              if O then _pc = 3321 else _pc = 2641 end
            elseif _pc == 603 then
              O = B[D[1]]
              p = "CFrame"
              i = 527.79504394531
              Q = "workspace"
              a = 405.89807128906
              H = b[p]
              p = "new"
              Z = H[p]
              p = -16571.857421875
              H = {Z(p, i, a)}
              Z = "InitiateTeleport"
              E = O(K(H))
              a = b[Q]
              H = 2
              Q = "Map"
              i = a[Q]
              Q = "Boat Castle"
              a = "FindFirstChild"
              E = 1
              a = i[a]
              a = a(i, Q)
              i = "MapTeleportC"
              p = a[i]
              O = {[E]=Z, [H]=p}
              i = "ReplicatedStorage"
              p = "game"
              Z = O
              H = b[p]
              p = "GetService"
              p = H[p]
              p = p(H, i)
              H = "Modules"
              E = p[H]
              H = "Net"
              p = "unpack"
              O = E[H]
              H = "RF/BoatCastleTeleporters"
              E = "FindFirstChild"
              E = O[E]
              E = E(O, H)
              O = "InvokeServer"
              O = E[O]
              H = b[p]
              p = {H(Z)}
              Z = nil
              O = O(E, K(p))
              _pc = 314
            end
          else
            if _pc == 613 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Marine"
              O = E==Z
              if O then _pc = 666 else _pc = 1789 end
            elseif _pc == 632 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Shank Room"
              O = E==Z
              if O then _pc = 3025 else _pc = 2541 end
            elseif _pc == 666 then
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              a = 2045.2561035156
              p = -2566.4296875
              i = 6.8556680679321
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 670 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Frist Spot"
              O = E==Z
              if O then _pc = 2741 else _pc = 2808 end
            elseif _pc == 723 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Sky Island 2"
              O = E==Z
              if O then _pc = 2242 else _pc = 1379 end
            elseif _pc == 828 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Pirate Village"
              O = E==Z
              if O then _pc = 312 else _pc = 2414 end
            elseif _pc == 855 then
              p = "CFrame"
              i = 149.11068725586
              a = -14555.962890625
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              p = -1014.4241943359
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          end
        end
      else
        if _pc < 1329 then
          if _pc < 1065 then
            if _pc == 890 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              p = "new"
              i = 125.05712890625
              a = 32885.875
              Z = H[p]
              p = 923.40197753906
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 892 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Cursed Ship"
              O = E==Z
              if O then _pc = 890 else _pc = 282 end
            elseif _pc == 894 then
              i = 7.2881078720093
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              p = "new"
              a = -2792.7722167969
              Z = H[p]
              p = -1427.6203613281
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 900 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Zombie Island"
              O = E==Z
              if O then _pc = 1845 else _pc = 580 end
            elseif _pc == 948 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Temple of Time"
              O = E==Z
              if O then _pc = 1271 else _pc = 314 end
            elseif _pc == 985 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Green Zone"
              O = E==Z
              if O then _pc = 1513 else _pc = 1137 end
            end
          else
            if _pc == 1065 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Magma Village"
              O = E==Z
              if O then _pc = 2274 else _pc = 3422 end
            elseif _pc == 1094 then
              a = -10232.568359375
              p = "CFrame"
              i = 50.473892211914
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              p = -2062.7475585938
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 1137 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Factory"
              O = E==Z
              if O then _pc = 2961 else _pc = 2136 end
            elseif _pc == 1159 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "MarineFord"
              O = E==Z
              if O then _pc = 416 else _pc = 2978 end
            elseif _pc == 1181 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "MiniSky"
              O = E==Z
              if O then _pc = 2995 else _pc = 2170 end
            elseif _pc == 1243 then
              p = "CFrame"
              i = 49326.31640625
              O = B[D[1]]
              H = b[p]
              p = "new"
              a = -35248.59375
              Z = H[p]
              p = -288.74060058594
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 1271 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              p = "new"
              a = -89.096557617188
              i = 14890.55078125
              Z = H[p]
              p = 28561.271484375
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          end
        else
          if _pc < 1579 then
            if _pc == 1329 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Great Tree"
              O = E==Z
              if O then _pc = 515 else _pc = 313 end
            elseif _pc == 1335 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Peanut Island"
              O = E==Z
              if O then _pc = 1094 else _pc = 3131 end
            elseif _pc == 1379 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Sky Island 3"
              O = E==Z
              if O then _pc = 2866 else _pc = 336 end
            elseif _pc == 1398 then
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              i = 7.39224768
              a = 5354.99268
              p = -2850.20068
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 1513 then
              O = B[D[1]]
              i = 73.0161056519
              p = "CFrame"
              H = b[p]
              p = "new"
              Z = H[p]
              a = -3210.6306152344
              p = -2448.5300292969
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 1523 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Jungle"
              O = E==Z
              if O then _pc = 21 else _pc = 828 end
            elseif _pc == 1574 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "The Cafe"
              O = E==Z
              if O then _pc = 576 else _pc = 670 end
            end
          else
            if _pc == 1579 then
              a = "hrp"
              O = B[D[1]]
              E = O(Z)
              i = b[a]
              a = "Position"
              p = i[a]
              a = "Position"
              i = Z[a]
              H = p-i
              p = "Magnitude"
              E = H[p]
              H = 5
              O = E<=H
              if O then _pc = 2492 else _pc = 3340 end
            elseif _pc == 1789 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Middle Town"
              O = E==Z
              if O then _pc = 166 else _pc = 1523 end
            elseif _pc == 1845 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              a = -781.78552246094
              p = "new"
              Z = H[p]
              i = 492.19604492188
              p = -5622.033203125
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 1856 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Mansion"
              O = E==Z
              if O then _pc = 3278 else _pc = 2585 end
            elseif _pc == 1951 then
              p = "CFrame"
              O = B[D[1]]
              a = 1369.3101806641
              H = b[p]
              p = "new"
              i = 219.7956237793
              Z = H[p]
              p = -1503.6224365234
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2092 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Mini Sky Island"
              O = E==Z
              if O then _pc = 1243 else _pc = 1329 end
            elseif _pc == 2136 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Colossuim"
              O = E==Z
              if O then _pc = 1951 else _pc = 900 end
            end
          end
        end
      end
    else
      if _pc < 2808 then
        if _pc < 2424 then
          if _pc < 2274 then
            if _pc == 2139 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Flamingo Room"
              O = E==Z
              if O then _pc = 3449 else _pc = 985 end
            elseif _pc == 2153 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              i = 14.689859390259
              a = -3499.3728027344
              p = "new"
              Z = H[p]
              p = 3776.5847167969
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2170 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Port Town"
              O = E==Z
              if O then _pc = 3262 else _pc = 3367 end
            elseif _pc == 2194 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Sky Island 1"
              O = E==Z
              if O then _pc = 2737 else _pc = 723 end
            elseif _pc == 2242 then
              a = -1667.55688
              O = B[D[1]]
              i = 872.54248
              p = "CFrame"
              H = b[p]
              p = "new"
              Z = H[p]
              p = -4607.82275
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2243 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Snow Island"
              O = E==Z
              if O then _pc = 3308 else _pc = 1159 end
            end
          else
            if _pc == 2274 then
              p = "CFrame"
              a = 8504.96875
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              p = -5247.7163085938
              i = 12.883934020996
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2307 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Ussop Island"
              O = E==Z
              if O then _pc = 3345 else _pc = 2092 end
            elseif _pc == 2338 then
              p = "CFrame"
              O = B[D[1]]
              a = -334.96499633789
              H = b[p]
              p = "new"
              Z = H[p]
              i = 1013.0907592773
              p = 5661.5322265625
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2380 then
              i = 19.3275260925
              O = B[D[1]]
              p = "CFrame"
              a = -11666.897460938
              H = b[p]
              p = "new"
              Z = H[p]
              p = -1884.7747802734
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2397 then
              Z = nil
              _pc = 314
            elseif _pc == 2405 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              a = -6741.1166992188
              i = 294.38687133789
              p = "new"
              Z = H[p]
              p = 6148.4116210938
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2414 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Desert"
              O = E==Z
              if O then _pc = 2424 else _pc = 2243 end
            end
          end
        else
          if _pc < 2607 then
            if _pc == 2424 then
              a = 4373.3002929688
              p = "CFrame"
              O = B[D[1]]
              i = 20.919729232788
              H = b[p]
              p = "new"
              Z = H[p]
              p = 944.15789794922
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2482 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Submerged Island"
              O = E==Z
              if O then _pc = 2598 else _pc = 948 end
            elseif _pc == 2492 then
              E = "TravelToSubmergedIsland"
              O = {E}
              H = O
              i = "game"
              a = "ReplicatedStorage"
              p = b[i]
              i = "GetService"
              i = p[i]
              i = i(p, a)
              p = "Modules"
              E = i[p]
              p = "Net"
              O = E[p]
              E = "FindFirstChild"
              p = "RF/SubmarineWorkerSpeak"
              E = O[E]
              E = E(O, p)
              i = "unpack"
              p = b[i]
              O = "InvokeServer"
              i = {p(H)}
              H = nil
              O = E[O]
              O = O(E, K(i))
              _pc = 3340
            elseif _pc == 2541 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Mob Island"
              O = E==Z
              if O then _pc = 1398 else _pc = 1574 end
            elseif _pc == 2543 then
              p = "CFrame"
              O = B[D[1]]
              a = -12319.46484375
              i = 73.55451202393
              H = b[p]
              p = "new"
              Z = H[p]
              p = 87.94276428223
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2585 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Haunted Castle"
              O = E==Z
              if O then _pc = 3445 else _pc = 3219 end
            elseif _pc == 2598 then
              n = .0605080314
              u = .998164296
              Z = "CFrame"
              E = b[Z]
              i = -0.999348342
              H = 24.7584076
              J = -0.036003489
              Q = .0357791297
              Z = "new"
              h = .0603748076
              p = 1371.70752
              O = E[Z]
              f = -0.00262145093
              z = -0.997526407
              a = -0.00479344372
              Z = -16269.4121
              E = O(Z, H, p, i, a, Q, f, u, n, J, h, z)
              Z = E
              Q = "hrp"
              a = "CFrameMon"
              i = b[a]
              a = "Position"
              p = i[a]
              a = b[Q]
              Q = "Position"
              i = a[Q]
              H = p-i
              p = "Magnitude"
              E = H[p]
              H = 10000
              O = E>H
              if O then _pc = 1579 else _pc = 2397 end
            end
          else
            if _pc == 2607 then
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              a = -7579.22265625
              p = "new"
              Z = H[p]
              p = -13274.528320313
              i = 531.82073974609
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2641 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Punk Hazard"
              O = E==Z
              if O then _pc = 3083 else _pc = 892 end
            elseif _pc == 2660 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Cocoa Island"
              O = E==Z
              if O then _pc = 2543 else _pc = 71 end
            elseif _pc == 2703 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Forgotten Island"
              O = E==Z
              if O then _pc = 3346 else _pc = 2307 end
            elseif _pc == 2737 then
              O = B[D[1]]
              i = 733.46051025391
              p = "CFrame"
              a = -2667.0180664063
              H = b[p]
              p = "new"
              Z = H[p]
              p = -4869.1025390625
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2740 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              p = "new"
              a = 1429.0466308594
              Z = H[p]
              i = 16.516613006592
              p = 979.79895019531
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2741 then
              O = B[D[1]]
              p = "CFrame"
              a = 2771.5224609375
              H = b[p]
              p = "new"
              i = 29.2767333984
              Z = H[p]
              p = -11.3114557266
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          end
        end
      else
        if _pc < 3219 then
          if _pc < 3014 then
            if _pc == 2808 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Dark Area"
              O = E==Z
              if O then _pc = 2153 else _pc = 358 end
            elseif _pc == 2866 then
              O = B[D[1]]
              a = -380.29119873047
              p = "CFrame"
              H = b[p]
              i = 5547.1416015625
              p = "new"
              Z = H[p]
              p = -7894.6176757813
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2874 then
              return
            elseif _pc == 2961 then
              p = "CFrame"
              O = B[D[1]]
              a = -427.54049682617
              H = b[p]
              p = "new"
              Z = H[p]
              i = 211.16171264648
              p = 424.12698364258
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 2978 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Colosseum"
              O = E==Z
              if O then _pc = 894 else _pc = 2194 end
            elseif _pc == 2995 then
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              p = "new"
              i = 49325.8046875
              Z = H[p]
              p = -260.65557861328
              a = -35253.5703125
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          else
            if _pc == 3014 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Fountain City"
              O = E==Z
              if O then _pc = 3212 else _pc = 632 end
            elseif _pc == 3025 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              a = -28.3547478
              p = "new"
              Z = H[p]
              p = -1442.16553
              i = 29.8788261
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3068 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "WindMill"
              O = E==Z
              if O then _pc = 2740 else _pc = 613 end
            elseif _pc == 3075 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              i = 314.51550292969
              p = "new"
              Z = H[p]
              a = -3150.0224609375
              p = -5075.5092773438
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3083 then
              O = B[D[1]]
              p = "CFrame"
              a = -5040.2861328125
              H = b[p]
              p = "new"
              Z = H[p]
              p = -6127.654296875
              i = 15.9517621994
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3131 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Cake Island"
              O = E==Z
              if O then _pc = 2380 else _pc = 2660 end
            elseif _pc == 3212 then
              i = 59.501365661621
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              p = "new"
              a = 4105.4458007813
              Z = H[p]
              p = 5127.1284179688
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          end
        else
          if _pc < 3346 then
            if _pc == 3219 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Ice Cream Island"
              O = E==Z
              if O then _pc = 318 else _pc = 1335 end
            elseif _pc == 3262 then
              p = "CFrame"
              a = 5343.5537109375
              O = B[D[1]]
              i = 6.72995281219
              H = b[p]
              p = "new"
              Z = H[p]
              p = -290.73767089844
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3278 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              i = 375.00942993164
              p = "new"
              Z = H[p]
              a = -7554.6254882813
              p = -12468.538085938
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3308 then
              i = 104.66806030273
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              p = "new"
              a = -1319.7370605469
              Z = H[p]
              p = 1347.8067626953
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3321 then
              p = "CFrame"
              a = -5274.6147460938
              O = B[D[1]]
              H = b[p]
              p = "new"
              Z = H[p]
              p = 753.14288330078
              i = 408.23559570313
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3340 then
              _pc = 2397
            elseif _pc == 3345 then
              O = B[D[1]]
              p = "CFrame"
              i = 8.4599885940552
              H = b[p]
              p = "new"
              Z = H[p]
              p = 4816.8618164063
              a = 2863.8195800781
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            end
          else
            if _pc == 3346 then
              O = B[D[1]]
              p = "CFrame"
              H = b[p]
              a = -10075.373046875
              i = 317.89672851563
              p = "new"
              Z = H[p]
              p = -3032.7641601563
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3367 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Hydra Island"
              O = E==Z
              if O then _pc = 2338 else _pc = 148 end
            elseif _pc == 3419 then
              p = "CFrame"
              O = B[D[1]]
              H = b[p]
              i = 5.6519818305969
              p = "new"
              a = 734.85021972656
              Z = H[p]
              p = 4875.330078125
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3422 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Under Water Island"
              O = E==Z
              if O then _pc = 275 else _pc = 3014 end
            elseif _pc == 3445 then
              O = B[D[1]]
              p = "CFrame"
              a = 5786.0610351562
              H = b[p]
              p = "new"
              Z = H[p]
              p = -9515.3720703125
              i = 164.00624084473
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3449 then
              p = "CFrame"
              O = B[D[1]]
              i = 15.1520347595
              H = b[p]
              p = "new"
              Z = H[p]
              a = 905.48291015625
              p = 2284.912109375
              H = {Z(p, i, a)}
              E = O(K(H))
              _pc = 314
            elseif _pc == 3454 then
              H = "_G"
              Z = b[H]
              H = "ChonDao"
              E = Z[H]
              Z = "Tiki Outpost"
              O = E==Z
              if O then _pc = 603 else _pc = 2482 end
            end
          end
        end
      end
    end
  end
end

_FNS[251] = function(w, D)
  local A, E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, y, z
  local _pc = 3115
  while _pc do
    if _pc < 1633 then
      if _pc < 724 then
        if _pc == 89 then
          H, a = p(Z, H)
          if H then _pc = 287 else _pc = 2224 end
        elseif _pc == 287 then
          O = nil
          i = H
          f = "Melee"
          Q = O
          O = a==f
          if O then _pc = 2142 else _pc = 1633 end
        elseif _pc == 650 then
          J = "Gun"
          n = a==J
          if n then _pc = 3046 else _pc = 1529 end
        elseif _pc == 710 then
          J = "Demon Fruit"
          Q = J
          _pc = 1542
        end
      else
        if _pc == 724 then
          E = "ipairs"
          O = b[E]
          Q = "_G"
          a = b[Q]
          Q = "Settings"
          i = a[Q]
          a = "SelectStats"
          p = i[a]
          i = {O(p)}
          Z = i[2]
          H = i[3]
          E = i[1]
          p = E
          _pc = 89
        elseif _pc == 1088 then
          n = "Sword"
          u = a==n
          if u then _pc = 1764 else _pc = 650 end
        elseif _pc == 1300 then
          W = 3
          z = 1
          A = "_G"
          y = b[A]
          j = 2
          A = "Settings"
          G = y[A]
          y = "PointStats"
          N = "AddPoint"
          g = G[y]
          h = {[z]=N, [j]=Q;[W]=g}
          j = B[D[2]]
          W = "Remotes"
          N = j[W]
          j = "CommF_"
          z = N[j]
          N = "InvokeServer"
          N = z[N]
          W = "unpack"
          j = b[W]
          W = {j(h)}
          j = "task"
          N = N(z, K(W))
          N = b[j]
          j = "wait"
          h = nil
          z = N[j]
          j = .1
          N = z(j)
          _pc = 2306
        elseif _pc == 1529 then
          h = "Fruits"
          J = a==h
          if J then _pc = 710 else _pc = 1542 end
        elseif _pc == 1542 then
          if Q then _pc = 1300 else _pc = 2306 end
        end
      end
    else
      if _pc < 2306 then
        if _pc == 1633 then
          u = "Defense"
          f = a==u
          if f then _pc = 2520 else _pc = 1088 end
        elseif _pc == 1764 then
          u = "Sword"
          Q = u
          _pc = 1542
        elseif _pc == 2142 then
          O = "Melee"
          Q = O
          _pc = 1542
        elseif _pc == 2224 then
          _pc = 3217
        end
      else
        if _pc == 2306 then
          a = nil
          i = nil
          Q = nil
          _pc = 89
        elseif _pc == 2520 then
          f = "Defense"
          Q = f
          _pc = 1542
        elseif _pc == 3046 then
          n = "Gun"
          Q = n
          _pc = 1542
        elseif _pc == 3115 then
          i = "Data"
          p = B[D[1]]
          H = p[i]
          p = "Points"
          Z = H[p]
          H = "Value"
          E = Z[H]
          Z = 0
          O = E>Z
          if O then _pc = 724 else _pc = 3217 end
        elseif _pc == 3217 then
          return
        end
      end
    end
  end
end

_FNS[252] = function(w, D)
  local E, H, O, Z, i, p
  Z = w[1]
  p = "game"
  H = b[p]
  i = "ReplicatedStorage"
  p = "GetService"
  p = H[p]
  p = p(H, i)
  H = "Remotes"
  E = p[H]
  H = "Redeem"
  O = E[H]
  E = "InvokeServer"
  E = O[E]
  E = E(O, Z)
  Z = nil
  return
end

_FNS[253] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 2706
  while _pc do
    if _pc < 2181 then
      if _pc < 967 then
        if _pc == 139 then
          i = nil
          Q = "_G"
          u = "Name"
          O = b[Q]
          f = a[u]
          a = nil
          Q = "SelectWeapon"
          O[Q] = f
          _pc = 1458
        elseif _pc == 289 then
          p = "_G"
          H = b[p]
          p = "SelectWeaponEquip"
          Z = H[p]
          H = "Fruit"
          O = Z==H
          if O then _pc = 3368 else _pc = 3113 end
        elseif _pc == 568 then
          _pc = 3113
        elseif _pc == 795 then
          i = nil
          a = nil
          _pc = 1516
        elseif _pc == 821 then
          u = "Name"
          Q = "_G"
          i = nil
          O = b[Q]
          Q = "SelectWeapon"
          f = a[u]
          a = nil
          O[Q] = f
          _pc = 962
        elseif _pc == 859 then
          i = nil
          u = "Name"
          Q = "_G"
          O = b[Q]
          f = a[u]
          a = nil
          Q = "SelectWeapon"
          O[Q] = f
          _pc = 568
        elseif _pc == 962 then
          _pc = 3113
        end
      else
        if _pc == 967 then
          f = "ToolTip"
          i = H
          Q = a[f]
          f = "Melee"
          O = Q==f
          if O then _pc = 821 else _pc = 2828 end
        elseif _pc == 1340 then
          Q = "_G"
          O = b[Q]
          i = nil
          Q = "SelectWeapon"
          u = "Name"
          f = a[u]
          a = nil
          O[Q] = f
          _pc = 3385
        elseif _pc == 1458 then
          _pc = 3113
        elseif _pc == 1481 then
          p = "_G"
          H = b[p]
          p = "SelectWeaponEquip"
          Z = H[p]
          H = "Gun"
          O = Z==H
          if O then _pc = 3268 else _pc = 289 end
        elseif _pc == 1516 then
          p, a = Z(H, p)
          if p then _pc = 2778 else _pc = 3385 end
        elseif _pc == 1965 then
          Z = "pairs"
          O = b[Z]
          i = B[D[1]]
          Q = "GetChildren"
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          p = i[3]
          H = i[2]
          Z = i[1]
          _pc = 1516
        elseif _pc == 2082 then
          i = nil
          a = nil
          _pc = 3077
        end
      end
    else
      if _pc < 2884 then
        if _pc == 2181 then
          p = "_G"
          H = b[p]
          p = "SelectWeaponEquip"
          Z = H[p]
          H = "Sword"
          O = Z==H
          if O then _pc = 1965 else _pc = 1481 end
        elseif _pc == 2377 then
          f = "ToolTip"
          i = p
          Q = a[f]
          f = "Gun"
          O = Q==f
          if O then _pc = 859 else _pc = 2569 end
        elseif _pc == 2523 then
          f = "ToolTip"
          Q = a[f]
          i = p
          f = "Blox Fruit"
          O = Q==f
          if O then _pc = 139 else _pc = 2082 end
        elseif _pc == 2569 then
          a = nil
          i = nil
          _pc = 3355
        elseif _pc == 2706 then
          H = "_G"
          Z = b[H]
          H = "SelectWeaponEquip"
          E = Z[H]
          Z = "Melee"
          O = E==Z
          if O then _pc = 2884 else _pc = 2181 end
        elseif _pc == 2778 then
          f = "ToolTip"
          Q = a[f]
          f = "Sword"
          i = p
          O = Q==f
          if O then _pc = 1340 else _pc = 795 end
        elseif _pc == 2828 then
          a = nil
          i = nil
          _pc = 3049
        end
      else
        if _pc == 2884 then
          E = "pairs"
          O = b[E]
          p = B[D[1]]
          a = "GetChildren"
          a = p[a]
          i = {a(p)}
          p = {O(K(i))}
          E = p[1]
          Z = p[2]
          H = p[3]
          p = E
          _pc = 3049
        elseif _pc == 3049 then
          H, a = p(Z, H)
          if H then _pc = 967 else _pc = 962 end
        elseif _pc == 3077 then
          p, a = Z(H, p)
          if p then _pc = 2523 else _pc = 1458 end
        elseif _pc == 3113 then
          return
        elseif _pc == 3268 then
          Z = "pairs"
          O = b[Z]
          Q = "GetChildren"
          i = B[D[1]]
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          H = i[2]
          p = i[3]
          Z = i[1]
          _pc = 3355
        elseif _pc == 3355 then
          p, a = Z(H, p)
          if p then _pc = 2377 else _pc = 568 end
        elseif _pc == 3368 then
          Z = "pairs"
          O = b[Z]
          Q = "GetChildren"
          i = B[D[1]]
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          p = i[3]
          Z = i[1]
          H = i[2]
          _pc = 3077
        elseif _pc == 3385 then
          _pc = 3113
        end
      end
    end
  end
end

_FNS[254] = function(w, D)
  local E, H, O, Z, p
  local _pc = 2929
  while _pc do
    if _pc == 86 then
      _pc = 1193
    elseif _pc == 1193 then
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = 3
      E = O(Z)
      if E then _pc = 2119 else _pc = 2689 end
    elseif _pc == 1412 then
      H = "game"
      Z = b[H]
      H = "GetService"
      H = Z[H]
      p = "ReplicatedStorage"
      H = H(Z, p)
      Z = "Remotes"
      E = H[Z]
      Z = "CommE"
      O = E[Z]
      E = "FireServer"
      E = O[E]
      Z = "ActivateAbility"
      E = E(O, Z)
      _pc = 86
    elseif _pc == 2119 then
      Z = "_G"
      E = b[Z]
      Z = "AutoAgility"
      O = E[Z]
      if O then _pc = 1412 else _pc = 86 end
    elseif _pc == 2689 then
      return
    elseif _pc == 2929 then
      _pc = 1193
    end
  end
end

_FNS[255] = function(w, D)
  local E, H, O, Z, a, i, p
  local _pc = 1075
  while _pc do
    if _pc == 1075 then
      Z = "_G"
      E = b[Z]
      Z = "ActiveRV4"
      O = E[Z]
      if O then _pc = 2003 else _pc = 2663 end
    elseif _pc == 2003 then
      H = "FindFirstChild"
      p = "RaceTransformed"
      Z = B[D[1]]
      H = Z[H]
      H = H(Z, p)
      Z = "Value"
      E = H[Z]
      Z = false
      O = E==Z
      if O then _pc = 2476 else _pc = 3280 end
    elseif _pc == 2029 then
      E = "SendKeyEvent"
      O = B[D[2]]
      E = O[E]
      Z = true
      p = false
      H = "Y"
      a = "game"
      i = b[a]
      E = E(O, Z, H, p, i)
      Z = "task"
      E = b[Z]
      Z = "wait"
      O = E[Z]
      Z = .2
      H = "Y"
      E = O(Z)
      E = "SendKeyEvent"
      p = false
      O = B[D[2]]
      Z = false
      a = "game"
      E = O[E]
      i = b[a]
      E = E(O, Z, H, p, i)
      _pc = 2412
    elseif _pc == 2412 then
      _pc = 3280
    elseif _pc == 2476 then
      p = "RaceEnergy"
      Z = B[D[1]]
      H = "FindFirstChild"
      H = Z[H]
      H = H(Z, p)
      Z = "Value"
      E = H[Z]
      Z = 1
      O = E==Z
      if O then _pc = 2029 else _pc = 2412 end
    elseif _pc == 2663 then
      return
    elseif _pc == 3280 then
      _pc = 2663
    end
  end
end

_FNS[256] = function(w, D)
  local E, H, O, Z, a, i, p
  H = "SimulationRadius"
  a = "math"
  E = "sethiddenproperty"
  O = b[E]
  Z = B[D[1]]
  i = b[a]
  a = "huge"
  p = i[a]
  E = O(Z, H, p)
  return
end

_FNS[257] = function(w, D)
  local E, H, O, Z, a, i, p
  a = "math"
  E = "sethiddenproperty"
  H = "SimulationRadius"
  O = b[E]
  Z = B[D[1]]
  i = b[a]
  a = "huge"
  p = i[a]
  E = O(Z, H, p)
  return
end

_FNS[258] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 3366
  while _pc do
    if _pc < 1922 then
      if _pc < 1425 then
        if _pc == 153 then
          p = "_G"
          E = "UnEquipWeapon"
          O = b[E]
          i = "Position"
          H = b[p]
          p = "SelectWeapon"
          Z = H[p]
          H = "CFrameQuest"
          E = O(Z)
          a = "CFrameQuest"
          O = B[D[1]]
          Z = b[H]
          E = O(Z)
          p = B[D[2]]
          H = p[i]
          i = b[a]
          a = "Position"
          p = i[a]
          Z = H-p
          H = "Magnitude"
          E = Z[H]
          Z = 2
          O = E<=Z
          if O then _pc = 3430 else _pc = 1990 end
        elseif _pc == 330 then
          Z = "CheckHasQuest"
          E = b[Z]
          p = "NameMon"
          H = b[p]
          Z = E(H)
          O = not Z
          if O then _pc = 153 else _pc = 781 end
        elseif _pc == 742 then
          p = "v"
          H = "task"
          Z = b[H]
          H = "wait"
          O = Z[H]
          H = .2
          Z = O(H)
          Z = "KillMobAlive"
          O = b[Z]
          H = b[p]
          a = "_G"
          i = b[a]
          a = "AutoFarm"
          Q = "v"
          p = i[a]
          Z = O(H, p)
          a = b[Q]
          Q = "HumanoidRootPart"
          i = a[Q]
          Q = "Position"
          a = "Position"
          p = i[a]
          a = B[D[2]]
          i = a[Q]
          H = p-i
          p = "Magnitude"
          Z = H[p]
          H = 50
          O = Z<=H
          if O then _pc = 1683 else _pc = 1973 end
        elseif _pc == 781 then
          p = "Mon"
          E = "GetMobAlive"
          O = b[E]
          H = b[p]
          Z = {H}
          E = O(Z)
          O = "v"
          Z = "v"
          b[O] = E
          O = b[Z]
          if O then _pc = 1696 else _pc = 2174 end
        end
      else
        if _pc == 1425 then
          O = p
          Z = H
          _pc = 2050
        elseif _pc == 1683 then
          i = "v"
          H = {}
          O = B[D[4]]
          p = b[i]
          Z = O(H, p)
          _pc = 1973
        elseif _pc == 1696 then
          _pc = 742
        elseif _pc == 1785 then
          f = "_G"
          Q = b[f]
          f = "AutoFarm"
          a = Q[f]
          i = not a
          H = i
          _pc = 1425
        elseif _pc == 1832 then
          _pc = 2065
        end
      end
    else
      if _pc < 2174 then
        if _pc == 1922 then
          f = "v"
          p = O
          Q = b[f]
          f = "Parent"
          a = Q[f]
          i = not a
          H = i
          if i then _pc = 1425 else _pc = 1785 end
        elseif _pc == 1973 then
          Q = "v"
          a = b[Q]
          Q = "Humanoid"
          i = a[Q]
          a = "Health"
          p = i[a]
          i = 0
          H = p<=i
          Z = H
          if H then _pc = 2050 else _pc = 1922 end
        elseif _pc == 1990 then
          _pc = 2613
        elseif _pc == 2050 then
          if Z then _pc = 1832 else _pc = 742 end
        elseif _pc == 2065 then
          _pc = 2613
        end
      else
        if _pc == 2174 then
          p = "CFrameMon"
          O = B[D[1]]
          H = b[p]
          Z = O(H)
          i = "_G"
          Z = "UnEquipWeapon"
          O = b[Z]
          p = b[i]
          i = "SelectWeapon"
          H = p[i]
          Z = O(H)
          _pc = 2065
        elseif _pc == 2613 then
          _pc = 2683
        elseif _pc == 2683 then
          return
        elseif _pc == 3366 then
          Z = "_G"
          E = b[Z]
          Z = "AutoFarm"
          O = E[Z]
          if O then _pc = 330 else _pc = 2683 end
        elseif _pc == 3430 then
          p = "NameQuest"
          Z = "task"
          E = b[Z]
          i = "LevelQuest"
          Z = "wait"
          O = E[Z]
          Z = 2
          H = "Remotes"
          E = O(Z)
          Z = B[D[3]]
          E = Z[H]
          Z = "CommF_"
          O = E[Z]
          H = b[p]
          p = b[i]
          E = "InvokeServer"
          E = O[E]
          Z = "StartQuest"
          E = E(O, Z, H, p)
          Z = "task"
          H = "CFrameMon"
          E = b[Z]
          Z = "wait"
          O = E[Z]
          Z = 1
          E = O(Z)
          O = B[D[1]]
          Z = b[H]
          E = O(Z)
          _pc = 1990
        end
      end
    end
  end
end

_FNS[259] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 1246
  while _pc do
    if _pc < 2011 then
      if _pc < 1445 then
        if _pc == 255 then
          return
        elseif _pc == 471 then
          O = H
          if Z then _pc = 1488 else _pc = 1445 end
        elseif _pc == 595 then
          H = O
          n = "_G"
          a = b[n]
          n = "AutoFarmNearest"
          i = a[n]
          p = not i
          Z = p
          if p then _pc = 471 else _pc = 1601 end
        elseif _pc == 665 then
          J = "HumanoidRootPart"
          h = "Position"
          n = a[J]
          J = "Position"
          u = n[J]
          J = B[D[1]]
          n = J[h]
          f = u-n
          u = "Magnitude"
          J = "DistanceFarmNear"
          Q = f[u]
          f = "GetDistanceMob"
          b[f] = Q
          n = "GetDistanceMob"
          u = b[n]
          n = b[J]
          f = u<n
          if f then _pc = 1680 else _pc = 722 end
        elseif _pc == 722 then
          _pc = 2934
        elseif _pc == 1246 then
          Z = "_G"
          E = b[Z]
          Z = "AutoFarmNearest"
          O = E[Z]
          if O then _pc = 2398 else _pc = 1505 end
        end
      else
        if _pc == 1445 then
          p = "task"
          H = b[p]
          p = "wait"
          Z = H[p]
          a = "_G"
          p = .1
          H = Z(p)
          H = "AutoHaki"
          Z = b[H]
          H = Z()
          H = "EquipWeapon"
          Z = b[H]
          i = b[a]
          a = "SelectWeapon"
          p = i[a]
          H = Z(p)
          J = "HasNearMob"
          Z = B[D[3]]
          n = b[J]
          J = "HumanoidRootPart"
          a = n[J]
          n = "CFrame"
          i = a[n]
          n = "Pos"
          a = b[n]
          p = i*a
          H = Z(p)
          J = "HasNearMob"
          n = b[J]
          J = "HumanoidRootPart"
          a = n[J]
          n = "Position"
          i = a[n]
          n = B[D[1]]
          J = "Position"
          a = n[J]
          p = i-a
          i = "Magnitude"
          H = p[i]
          p = 50
          Z = H<=p
          if Z then _pc = 2908 else _pc = 595 end
        elseif _pc == 1488 then
          _pc = 2011
        elseif _pc == 1505 then
          return
        elseif _pc == 1601 then
          h = "HasNearMob"
          i = O
          J = b[h]
          h = "Parent"
          n = J[h]
          a = not n
          p = a
          if a then _pc = 2518 else _pc = 3198 end
        elseif _pc == 1680 then
          u = "GetDistanceMob"
          n = "HasNearMob"
          f = b[u]
          u = "DistanceFarmNear"
          b[u] = f
          u = a
          b[n] = u
          _pc = 722
        elseif _pc == 1895 then
          H = "HasNearMob"
          Z = b[H]
          if Z then _pc = 2090 else _pc = 2011 end
        elseif _pc == 1985 then
          n = "Humanoid"
          u = "FindFirstChild"
          f = O
          u = a[u]
          u = u(a, n)
          Z = i
          Q = u
          if u then _pc = 2712 else _pc = 2240 end
        end
      end
    else
      if _pc < 2565 then
        if _pc == 2011 then
          _pc = 1505
        elseif _pc == 2090 then
          _pc = 1445
        elseif _pc == 2108 then
          O = n
          Q = u
          _pc = 2240
        elseif _pc == 2240 then
          O = f
          if Q then _pc = 665 else _pc = 2934 end
        elseif _pc == 2398 then
          E = B[D[1]]
          O = not E
          if O then _pc = 255 else _pc = 3336 end
        elseif _pc == 2518 then
          Z = p
          O = i
          _pc = 471
        end
      else
        if _pc == 2565 then
          i, a = H(p, i)
          if i then _pc = 1985 else _pc = 1895 end
        elseif _pc == 2712 then
          J = "FindFirstChild"
          J = a[J]
          h = "HumanoidRootPart"
          n = O
          J = J(a, h)
          u = J
          if J then _pc = 3290 else _pc = 2108 end
        elseif _pc == 2908 then
          a = "HasNearMob"
          p = {}
          Z = B[D[4]]
          i = b[a]
          H = Z(p, i)
          _pc = 595
        elseif _pc == 2934 then
          Z = nil
          a = nil
          _pc = 2565
        elseif _pc == 3198 then
          z = "HasNearMob"
          h = b[z]
          z = "Humanoid"
          J = h[z]
          h = "Health"
          n = J[h]
          J = 0
          a = n<=J
          p = a
          _pc = 2518
        elseif _pc == 3290 then
          N = "Humanoid"
          z = a[N]
          N = "Health"
          h = z[N]
          z = 0
          J = h>z
          u = J
          _pc = 2108
        elseif _pc == 3336 then
          E = "HasNearMob"
          f = "GetChildren"
          O = nil
          b[E] = O
          H = "math"
          Z = b[H]
          H = "huge"
          E = Z[H]
          Z = "DistanceFarmNear"
          H = "pairs"
          b[Z] = E
          Z = b[H]
          a = B[D[2]]
          f = a[f]
          Q = {f(a)}
          a = {Z(K(Q))}
          p = a[2]
          i = a[3]
          H = a[1]
          _pc = 2565
        end
      end
    end
  end
end

_FNS[260] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 105
  while _pc do
    if _pc < 2693 then
      if _pc < 1084 then
        if _pc == 105 then
          p = "_G"
          H = b[p]
          p = "Bone"
          Z = H[p]
          E = Z
          if Z then _pc = 1084 else _pc = 478 end
        elseif _pc == 478 then
          if E then _pc = 2872 else _pc = 2204 end
        elseif _pc == 611 then
          if E then _pc = 2832 else _pc = 3356 end
        elseif _pc == 761 then
          p = "ReplicatedStorage"
          Z = "task"
          E = b[Z]
          H = "game"
          Z = "wait"
          O = E[Z]
          Z = 2
          E = O(Z)
          Z = b[H]
          H = "GetService"
          H = Z[H]
          H = H(Z, p)
          Z = "Remotes"
          E = H[Z]
          Z = "CommF_"
          O = E[Z]
          E = "InvokeServer"
          H = "HauntedQuest2"
          Z = "StartQuest"
          p = 1
          E = O[E]
          E = E(O, Z, H, p)
          E = "wait"
          O = b[E]
          Z = .5
          E = O(Z)
          _pc = 866
        elseif _pc == 866 then
          _pc = 3248
        elseif _pc == 1066 then
          H = "task"
          Z = b[H]
          a = "_G"
          H = "wait"
          O = Z[H]
          Q = "v"
          H = .2
          Z = O(H)
          p = "v"
          Z = "KillMobAlive"
          O = b[Z]
          H = b[p]
          i = b[a]
          a = "Bone"
          p = i[a]
          Z = O(H, p)
          a = b[Q]
          Q = "HumanoidRootPart"
          i = a[Q]
          a = "Position"
          p = i[a]
          Q = "Position"
          a = B[D[2]]
          i = a[Q]
          H = p-i
          p = "Magnitude"
          Z = H[p]
          H = 50
          O = Z<=H
          if O then _pc = 3232 else _pc = 2944 end
        end
      else
        if _pc == 1084 then
          H = "World3"
          Z = b[H]
          E = Z
          _pc = 478
        elseif _pc == 1465 then
          _pc = 1066
        elseif _pc == 1712 then
          p = "_G"
          E = "UnEquipWeapon"
          O = b[E]
          H = b[p]
          p = "SelectWeapon"
          Z = H[p]
          E = O(Z)
          O = B[D[1]]
          H = "BonePos"
          Z = b[H]
          E = O(Z)
          a = "BonePos"
          p = B[D[2]]
          i = "Position"
          H = p[i]
          i = b[a]
          a = "Position"
          p = i[a]
          Z = H-p
          H = "Magnitude"
          E = Z[H]
          Z = 1
          O = E<=Z
          if O then _pc = 761 else _pc = 866 end
        elseif _pc == 2036 then
          f = "_G"
          Q = b[f]
          f = "Bone"
          a = Q[f]
          i = not a
          H = i
          _pc = 3319
        elseif _pc == 2204 then
          return
        elseif _pc == 2322 then
          if Z then _pc = 2807 else _pc = 1066 end
        elseif _pc == 2501 then
          _pc = 3356
        end
      end
    else
      if _pc < 3169 then
        if _pc == 2693 then
          p = O
          f = "v"
          Q = b[f]
          f = "Parent"
          a = Q[f]
          i = not a
          H = i
          if i then _pc = 3319 else _pc = 2036 end
        elseif _pc == 2781 then
          H = "CheckHasQuest"
          Z = b[H]
          p = "Demonic Soul"
          H = Z(p)
          E = H
          if H then _pc = 611 else _pc = 3240 end
        elseif _pc == 2807 then
          _pc = 2501
        elseif _pc == 2832 then
          E = "GetMobAlive"
          O = b[E]
          Z = B[D[3]]
          E = O(Z)
          O = "v"
          Z = "v"
          b[O] = E
          O = b[Z]
          if O then _pc = 1465 else _pc = 3412 end
        elseif _pc == 2872 then
          Z = "_G"
          E = b[Z]
          Z = "QuestAccept"
          O = E[Z]
          if O then _pc = 3169 else _pc = 2781 end
        elseif _pc == 2944 then
          Q = "v"
          a = b[Q]
          Q = "Humanoid"
          i = a[Q]
          a = "Health"
          p = i[a]
          i = 0
          H = p<=i
          Z = H
          if H then _pc = 2322 else _pc = 2693 end
        end
      else
        if _pc == 3169 then
          Z = "CheckHasQuest"
          E = b[Z]
          H = "Demonic Soul"
          Z = E(H)
          O = not Z
          if O then _pc = 1712 else _pc = 3248 end
        elseif _pc == 3232 then
          i = "v"
          H = {}
          O = B[D[4]]
          p = b[i]
          Z = O(H, p)
          _pc = 2944
        elseif _pc == 3240 then
          i = "_G"
          p = b[i]
          i = "QuestAccept"
          H = p[i]
          Z = not H
          E = Z
          _pc = 611
        elseif _pc == 3248 then
          _pc = 2781
        elseif _pc == 3319 then
          O = p
          Z = H
          _pc = 2322
        elseif _pc == 3356 then
          _pc = 2204
        elseif _pc == 3412 then
          p = "BonePos"
          O = B[D[1]]
          H = b[p]
          Z = O(H)
          i = "_G"
          Z = "UnEquipWeapon"
          O = b[Z]
          p = b[i]
          i = "SelectWeapon"
          H = p[i]
          Z = O(H)
          _pc = 2501
        end
      end
    end
  end
end

_FNS[261] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 498
  while _pc do
    if _pc == 498 then
      _pc = 3069
    elseif _pc == 571 then
      return
    elseif _pc == 1736 then
      H = "game"
      p = "ReplicatedStorage"
      Z = b[H]
      H = "GetService"
      H = Z[H]
      H = H(Z, p)
      Z = "Remotes"
      p = 1
      E = H[Z]
      Z = "CommF_"
      H = "Buy"
      O = E[Z]
      i = 1
      Z = "Bones"
      E = "InvokeServer"
      E = O[E]
      E = E(O, Z, H, p, i)
      _pc = 2526
    elseif _pc == 2022 then
      Z = "_G"
      E = b[Z]
      Z = "Auto_Random_Bone"
      O = E[Z]
      if O then _pc = 1736 else _pc = 2526 end
    elseif _pc == 2526 then
      _pc = 3069
    elseif _pc == 3069 then
      E = "wait"
      Z = .1
      O = b[E]
      E = O(Z)
      if E then _pc = 2022 else _pc = 571 end
    end
  end
end

_FNS[262] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 3036
  while _pc do
    if _pc < 1757 then
      if _pc < 1130 then
        if _pc < 586 then
          if _pc == 2 then
            if Z then _pc = 3007 else _pc = 1130 end
          elseif _pc == 40 then
            if H then _pc = 2701 else _pc = 1883 end
          elseif _pc == 63 then
            O = i
            Z = p
            _pc = 1703
          elseif _pc == 208 then
            a = "_G"
            i = b[a]
            a = "QuestAccept"
            p = i[a]
            H = not p
            Z = H
            _pc = 2863
          elseif _pc == 411 then
            f = n
            O = J
            _pc = 770
          elseif _pc == 530 then
            if E then _pc = 1658 else _pc = 1971 end
          elseif _pc == 572 then
            g = "_G"
            W = b[g]
            g = "Cake"
            j = W[g]
            N = not j
            h = N
            _pc = 1315
          end
        else
          if _pc == 586 then
            Z = "GetMobAlive"
            O = b[Z]
            H = B[D[7]]
            Z = O(H)
            O = "v"
            H = "v"
            b[O] = Z
            O = b[H]
            if O then _pc = 2672 else _pc = 2449 end
          elseif _pc == 770 then
            O = u
            a = f
            _pc = 2291
          elseif _pc == 796 then
            a = O
            n = "v"
            u = b[n]
            n = "Parent"
            f = u[n]
            Q = not f
            i = Q
            if Q then _pc = 1812 else _pc = 1338 end
          elseif _pc == 910 then
            i = "CFrame"
            O = B[D[4]]
            p = b[i]
            i = "new"
            Q = -12404.9053
            a = 149.315704
            H = p[i]
            i = -2151.82153
            p = {H(i, a, Q)}
            H = .2
            Z = O(K(p))
            Z = "wait"
            O = b[Z]
            Z = O(H)
            _pc = 1222
          elseif _pc == 915 then
            h = "game"
            J = b[h]
            h = "ReplicatedStorage"
            n = J[h]
            h = "Dough King"
            u = O
            J = "FindFirstChild"
            J = n[J]
            J = J(n, h)
            f = J
            if J then _pc = 770 else _pc = 3174 end
          elseif _pc == 936 then
            O = i
            H = p
            _pc = 40
          elseif _pc == 1127 then
            _pc = 2780
          end
        end
      else
        if _pc < 1503 then
          if _pc == 1130 then
            H = "task"
            Z = b[H]
            H = "wait"
            O = Z[H]
            H = .2
            a = "_G"
            Z = O(H)
            Z = "KillMobAlive"
            p = "v"
            O = b[Z]
            H = b[p]
            i = b[a]
            a = "Cake"
            p = i[a]
            a = "CurrentLocation"
            Z = O(H, p)
            p = B[D[2]]
            i = "GetAttribute"
            i = p[i]
            i = i(p, a)
            p = "Dimensional Shift"
            H = i~=p
            Z = H
            if H then _pc = 2 else _pc = 1818 end
          elseif _pc == 1165 then
            p = "Cookie Crafter"
            H = "CheckHasQuest"
            Z = b[H]
            H = Z(p)
            O = not H
            if O then _pc = 2668 else _pc = 2780 end
          elseif _pc == 1222 then
            _pc = 1717
          elseif _pc == 1315 then
            n = h
            O = z
            _pc = 411
          elseif _pc == 1338 then
            n = "_G"
            u = b[n]
            n = "Cake"
            f = u[n]
            Q = not f
            i = Q
            _pc = 1812
          elseif _pc == 1343 then
            _pc = 1971
          elseif _pc == 1500 then
            if E then _pc = 3273 else _pc = 1757 end
          end
        else
          if _pc == 1503 then
            _pc = 1343
          elseif _pc == 1642 then
            H = "World3"
            Z = b[H]
            E = Z
            _pc = 530
          elseif _pc == 1655 then
            a = "game"
            H = O
            i = b[a]
            a = "ReplicatedStorage"
            p = i[a]
            a = "Cake Prince"
            i = "FindFirstChild"
            i = p[i]
            i = i(p, a)
            Z = i
            if i then _pc = 1703 else _pc = 1806 end
          elseif _pc == 1658 then
            H = "FindFirstChild"
            Z = B[D[1]]
            p = "Cake Prince"
            H = Z[H]
            H = H(Z, p)
            E = H
            if H then _pc = 1500 else _pc = 1655 end
          elseif _pc == 1685 then
            Q = B[D[3]]
            f = "Map"
            a = Q[f]
            Q = "CakeLoaf"
            i = a[Q]
            a = "BigMirror"
            p = i[a]
            i = "Other"
            H = p[i]
            p = "Transparency"
            Z = H[p]
            H = 0
            O = Z==H
            if O then _pc = 910 else _pc = 1222 end
          elseif _pc == 1688 then
            H = "task"
            p = "game"
            Z = b[H]
            H = "wait"
            O = Z[H]
            H = 2
            Z = O(H)
            i = "ReplicatedStorage"
            H = b[p]
            p = "GetService"
            p = H[p]
            p = p(H, i)
            i = 1
            H = "Remotes"
            Z = p[H]
            H = "CommF_"
            p = "CakeQuest1"
            O = Z[H]
            Z = "InvokeServer"
            H = "StartQuest"
            Z = O[Z]
            Z = Z(O, H, p, i)
            Z = "wait"
            H = .5
            O = b[Z]
            Z = O(H)
            _pc = 1127
          elseif _pc == 1703 then
            E = Z
            O = H
            _pc = 1500
          elseif _pc == 1717 then
            _pc = 1503
          end
        end
      end
    else
      if _pc < 2291 then
        if _pc < 1970 then
          if _pc == 1757 then
            H = "_G"
            Z = b[H]
            H = "QuestAccept"
            O = Z[H]
            if O then _pc = 1165 else _pc = 2205 end
          elseif _pc == 1787 then
            f = "game"
            Q = b[f]
            f = "ReplicatedStorage"
            a = Q[f]
            Q = "FindFirstChild"
            f = "Dough King"
            Q = a[Q]
            Q = Q(a, f)
            p = Q
            _pc = 63
          elseif _pc == 1806 then
            a = B[D[1]]
            Q = "FindFirstChild"
            Q = a[Q]
            f = "Dough King"
            Q = Q(a, f)
            p = Q
            i = O
            if Q then _pc = 63 else _pc = 1787 end
          elseif _pc == 1812 then
            H = i
            O = a
            _pc = 1974
          elseif _pc == 1818 then
            p = O
            u = "v"
            f = b[u]
            u = "Humanoid"
            Q = f[u]
            f = "Health"
            a = Q[f]
            Q = 0
            i = a<=Q
            H = i
            if i then _pc = 1974 else _pc = 796 end
          elseif _pc == 1869 then
            H = "GetAttribute"
            Z = B[D[2]]
            p = "CurrentLocation"
            H = Z[H]
            H = H(Z, p)
            Z = "Dimensional Shift"
            O = H==Z
            if O then _pc = 2000 else _pc = 1685 end
          elseif _pc == 1883 then
            p = "task"
            H = b[p]
            f = "v"
            Q = "_G"
            p = "wait"
            i = "v"
            O = H[p]
            p = .2
            H = O(p)
            H = "KillMobAlive"
            O = b[H]
            p = b[i]
            a = b[Q]
            Q = "Cake"
            i = a[Q]
            H = O(p, i)
            Q = b[f]
            f = "HumanoidRootPart"
            a = Q[f]
            Q = "Position"
            i = a[Q]
            f = "Position"
            Q = B[D[6]]
            a = Q[f]
            p = i-a
            i = "Magnitude"
            H = p[i]
            p = 50
            O = H<=p
            if O then _pc = 1970 else _pc = 2469 end
          end
        else
          if _pc == 1970 then
            a = "v"
            p = {}
            O = B[D[8]]
            i = b[a]
            H = O(p, i)
            _pc = 2469
          elseif _pc == 1971 then
            return
          elseif _pc == 1974 then
            Z = H
            O = p
            _pc = 2
          elseif _pc == 2000 then
            _pc = 1130
          elseif _pc == 2034 then
            z = O
            g = "v"
            W = b[g]
            g = "Parent"
            j = W[g]
            N = not j
            h = N
            if N then _pc = 1315 else _pc = 572 end
          elseif _pc == 2180 then
            _pc = 1343
          elseif _pc == 2205 then
            p = "CheckHasQuest"
            H = b[p]
            i = "Cookie Crafter"
            p = H(i)
            Z = p
            if p then _pc = 2863 else _pc = 208 end
          end
        end
      else
        if _pc < 2780 then
          if _pc == 2291 then
            O = Q
            p = a
            _pc = 936
          elseif _pc == 2449 then
            O = B[D[4]]
            p = B[D[5]]
            H = O(p)
            _pc = 3162
          elseif _pc == 2469 then
            i = "FindFirstChild"
            p = B[D[1]]
            a = "Cake Prince"
            i = p[i]
            i = i(p, a)
            H = i
            if i then _pc = 40 else _pc = 2676 end
          elseif _pc == 2668 then
            Z = "UnEquipWeapon"
            O = b[Z]
            i = "_G"
            p = b[i]
            i = "SelectWeapon"
            H = p[i]
            Z = O(H)
            O = B[D[4]]
            Q = "Position"
            H = B[D[5]]
            Z = O(H)
            i = B[D[6]]
            a = "Position"
            p = i[a]
            a = B[D[5]]
            i = a[Q]
            H = p-i
            p = "Magnitude"
            Z = H[p]
            H = 1
            O = Z<=H
            if O then _pc = 1688 else _pc = 1127 end
          elseif _pc == 2672 then
            _pc = 1883
          elseif _pc == 2676 then
            i = O
            f = "game"
            Q = b[f]
            f = "ReplicatedStorage"
            a = Q[f]
            Q = "FindFirstChild"
            Q = a[Q]
            f = "Cake Prince"
            Q = Q(a, f)
            p = Q
            if Q then _pc = 936 else _pc = 3281 end
          elseif _pc == 2701 then
            _pc = 3162
          end
        else
          if _pc == 2780 then
            _pc = 2205
          elseif _pc == 2863 then
            if Z then _pc = 586 else _pc = 2180 end
          elseif _pc == 3007 then
            _pc = 1717
          elseif _pc == 3036 then
            p = "_G"
            H = b[p]
            p = "Cake"
            Z = H[p]
            E = Z
            if Z then _pc = 1642 else _pc = 530 end
          elseif _pc == 3162 then
            _pc = 2180
          elseif _pc == 3174 then
            J = O
            W = "v"
            j = b[W]
            W = "Humanoid"
            N = j[W]
            j = "Health"
            z = N[j]
            N = 0
            h = z<=N
            n = h
            if h then _pc = 411 else _pc = 2034 end
          elseif _pc == 3273 then
            p = "Dough King"
            E = "GetMobAlive"
            H = "Cake Prince"
            O = b[E]
            Z = {H;p}
            E = O(Z)
            Z = "v"
            O = "v"
            b[O] = E
            O = b[Z]
            if O then _pc = 1869 else _pc = 1503 end
          elseif _pc == 3281 then
            n = "Dough King"
            Q = O
            u = "FindFirstChild"
            f = B[D[1]]
            u = f[u]
            u = u(f, n)
            a = u
            if u then _pc = 2291 else _pc = 915 end
          end
        end
      end
    end
  end
end

_FNS[263] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 2748
  while _pc do
    if _pc < 1810 then
      if _pc == 70 then
        if Q then _pc = 2430 else _pc = 517 end
      elseif _pc == 517 then
        f = "task"
        Q = b[f]
        f = "wait"
        O = Q[f]
        f = .1
        Q = O(f)
        h = -441.389252
        Q = "AutoHaki"
        O = b[Q]
        n = "_G"
        Q = O()
        Q = "EquipWeapon"
        O = b[Q]
        u = b[n]
        n = "SelectWeapon"
        f = u[n]
        n = "CFrame"
        Q = O(f)
        O = B[D[2]]
        J = 199.356781
        u = b[n]
        n = "new"
        f = u[n]
        n = 448.46756
        u = {f(n, J, h)}
        Q = O(K(u))
        J = "Humanoid"
        n = a[J]
        J = "Health"
        u = n[J]
        n = 0
        f = u<=n
        Q = f
        if f then _pc = 70 else _pc = 1810 end
      elseif _pc == 704 then
        Q = f
        O = u
        _pc = 70
      elseif _pc == 989 then
        i = H
        n = "Name"
        u = a[n]
        n = "Core"
        f = u==n
        Q = f
        if f then _pc = 2411 else _pc = 1525 end
      elseif _pc == 1004 then
        return
      elseif _pc == 1133 then
        i = nil
        a = nil
        _pc = 2921
      elseif _pc == 1185 then
        E = "pairs"
        O = b[E]
        p = B[D[1]]
        a = "GetChildren"
        a = p[a]
        i = {a(p)}
        p = {O(K(i))}
        H = p[3]
        E = p[1]
        Z = p[2]
        p = E
        _pc = 2921
      elseif _pc == 1525 then
        if Q then _pc = 2927 else _pc = 1133 end
      end
    else
      if _pc == 1810 then
        u = O
        h = "CheckFactory"
        J = b[h]
        h = J()
        n = not h
        f = n
        if n then _pc = 704 else _pc = 2723 end
      elseif _pc == 2411 then
        J = "Humanoid"
        n = a[J]
        J = "Health"
        u = n[J]
        n = 0
        f = u>n
        Q = f
        _pc = 1525
      elseif _pc == 2430 then
        _pc = 1133
      elseif _pc == 2723 then
        z = "_G"
        h = b[z]
        z = "Factoryy"
        J = h[z]
        n = not J
        f = n
        _pc = 704
      elseif _pc == 2748 then
        Z = "_G"
        E = b[Z]
        Z = "Factoryy"
        O = E[Z]
        if O then _pc = 1185 else _pc = 1004 end
      elseif _pc == 2921 then
        H, a = p(Z, H)
        if H then _pc = 989 else _pc = 3060 end
      elseif _pc == 2927 then
        _pc = 517
      elseif _pc == 3060 then
        _pc = 1004
      end
    end
  end
end

_FNS[264] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 1180
  while _pc do
    if _pc < 1551 then
      if _pc < 897 then
        if _pc == 60 then
          if Z then _pc = 3202 else _pc = 2969 end
        elseif _pc == 246 then
          u = ""
          i = p
          Q = "Name"
          f = "%s*%b[]"
          J = "_G"
          O = a[Q]
          Q = "gsub"
          Q = O[Q]
          Q = Q(O, f, u)
          u = "table"
          f = b[u]
          u = "find"
          O = f[u]
          n = b[J]
          J = "SelectMob"
          u = n[J]
          f = O(u, Q)
          if f then _pc = 897 else _pc = 379 end
        elseif _pc == 379 then
          i = nil
          a = nil
          Q = nil
          _pc = 1811
        elseif _pc == 383 then
          j = "Position"
          n = O
          N = a[j]
          W = B[D[3]]
          g = "Position"
          j = W[g]
          z = N-j
          N = "Magnitude"
          h = z[N]
          z = 20
          J = h<=z
          u = J
          if J then _pc = 708 else _pc = 2261 end
        elseif _pc == 708 then
          f = u
          O = n
          _pc = 1551
        elseif _pc == 750 then
          f = "_G"
          Q = b[f]
          f = "FarmMob"
          a = Q[f]
          i = not a
          H = i
          _pc = 1483
        end
      else
        if _pc == 897 then
          _pc = 2854
        elseif _pc == 939 then
          return
        elseif _pc == 1180 then
          a = "_G"
          i = b[a]
          a = "SelectMob"
          p = i[a]
          H = #p
          p = 0
          Z = H>p
          E = Z
          if Z then _pc = 2433 else _pc = 1223 end
        elseif _pc == 1223 then
          if E then _pc = 1561 else _pc = 939 end
        elseif _pc == 1268 then
          _pc = 939
        elseif _pc == 1483 then
          O = p
          Z = H
          _pc = 60
        end
      end
    else
      if _pc < 2474 then
        if _pc == 1551 then
          if f then _pc = 1962 else _pc = 2854 end
        elseif _pc == 1561 then
          p = "_G"
          E = "GetMobAlive"
          O = b[E]
          H = b[p]
          p = "SelectMob"
          Z = H[p]
          E = O(Z)
          O = "v"
          Z = "v"
          b[O] = E
          O = b[Z]
          if O then _pc = 2873 else _pc = 2497 end
        elseif _pc == 1811 then
          p, a = Z(H, p)
          if p then _pc = 246 else _pc = 2796 end
        elseif _pc == 1962 then
          i = nil
          a = nil
          Q = nil
          _pc = 2796
        elseif _pc == 2261 then
          N = "_G"
          z = b[N]
          N = "FarmMob"
          h = z[N]
          J = not h
          u = J
          _pc = 708
        elseif _pc == 2433 then
          p = "_G"
          H = b[p]
          p = "FarmMob"
          Z = H[p]
          E = Z
          _pc = 1223
        end
      else
        if _pc == 2474 then
          f = "v"
          p = O
          Q = b[f]
          f = "Parent"
          a = Q[f]
          i = not a
          H = i
          if i then _pc = 1483 else _pc = 750 end
        elseif _pc == 2497 then
          Z = "pairs"
          O = b[Z]
          f = "workspace"
          Q = b[f]
          f = "_WorldOrigin"
          a = Q[f]
          Q = "EnemySpawns"
          i = a[Q]
          Q = "GetChildren"
          Q = i[Q]
          a = {Q(i)}
          i = {O(K(a))}
          H = i[2]
          Z = i[1]
          p = i[3]
          _pc = 1811
        elseif _pc == 2796 then
          _pc = 1268
        elseif _pc == 2854 then
          n = "CFrame"
          z = "_G"
          u = "task"
          f = b[u]
          u = "wait"
          O = f[u]
          u = .2
          f = O(u)
          O = B[D[2]]
          u = a[n]
          n = "GetMobAlive"
          f = O(u)
          u = b[n]
          h = b[z]
          z = "SelectMob"
          J = h[z]
          n = u(J)
          f = n
          if n then _pc = 1551 else _pc = 383 end
        elseif _pc == 2873 then
          _pc = 2969
        elseif _pc == 2969 then
          H = "task"
          Z = b[H]
          H = "wait"
          p = "v"
          a = "_G"
          Q = "v"
          O = Z[H]
          H = .2
          Z = O(H)
          Z = "KillMobAlive"
          O = b[Z]
          H = b[p]
          i = b[a]
          a = "FarmMob"
          p = i[a]
          Z = O(H, p)
          H = {}
          O = B[D[1]]
          i = "v"
          p = b[i]
          Z = O(H, p)
          a = b[Q]
          Q = "Humanoid"
          i = a[Q]
          a = "Health"
          p = i[a]
          i = 0
          H = p<=i
          Z = H
          if H then _pc = 60 else _pc = 2474 end
        elseif _pc == 3202 then
          _pc = 1268
        end
      end
    end
  end
end

_FNS[265] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2232
  while _pc do
    if _pc < 1555 then
      if _pc < 488 then
        if _pc == 123 then
          return
        elseif _pc == 183 then
          O = Q
          if E then _pc = 3196 else _pc = 228 end
        elseif _pc == 228 then
          i = nil
          a = nil
          _pc = 813
        elseif _pc == 431 then
          O = f
          if Q then _pc = 978 else _pc = 1144 end
        elseif _pc == 439 then
          Q = O
          n = "Name"
          J = "SelectBoss"
          u = a[n]
          i = p
          n = b[J]
          f = u==n
          E = f
          if f then _pc = 488 else _pc = 183 end
        elseif _pc == 468 then
          z = "HumanoidRootPart"
          J = O
          h = "FindFirstChild"
          h = a[h]
          h = h(a, z)
          n = h
          if h then _pc = 3062 else _pc = 2767 end
        end
      else
        if _pc == 488 then
          n = "FindFirstChild"
          J = "Humanoid"
          u = O
          n = a[n]
          n = n(a, J)
          f = n
          if n then _pc = 468 else _pc = 2081 end
        elseif _pc == 786 then
          i = "SelectBoss"
          Z = B[D[3]]
          p = b[i]
          H = "FindFirstChild"
          H = Z[H]
          a = "CheckBossSelect"
          H = H(Z, p)
          Z = "CheckBossSelect"
          b[Z] = H
          i = b[a]
          Z = i
          p = O
          if i then _pc = 968 else _pc = 1555 end
        elseif _pc == 813 then
          p, a = Z(H, p)
          if p then _pc = 439 else _pc = 3135 end
        elseif _pc == 968 then
          a = "CheckBossSelect"
          i = b[a]
          a = "FindFirstChild"
          a = i[a]
          Q = "HumanoidRootPart"
          a = a(i, Q)
          Z = a
          _pc = 1555
        elseif _pc == 978 then
          _pc = 228
        elseif _pc == 1144 then
          u = "task"
          f = b[u]
          u = "wait"
          Q = f[u]
          J = "_G"
          u = .2
          f = Q(u)
          f = "AutoHaki"
          h = "HumanoidRootPart"
          Q = b[f]
          f = Q()
          f = "EquipWeapon"
          Q = b[f]
          n = b[J]
          J = "SelectWeapon"
          u = n[J]
          f = Q(u)
          Q = B[D[2]]
          J = a[h]
          h = "CFrame"
          n = J[h]
          h = "Pos"
          J = b[h]
          u = n*J
          f = Q(u)
          f = O
          h = "Humanoid"
          J = a[h]
          h = "Health"
          n = J[h]
          J = 0
          u = n<=J
          Q = u
          if u then _pc = 431 else _pc = 2107 end
        end
      end
    else
      if _pc < 2270 then
        if _pc == 1555 then
          O = p
          if Z then _pc = 2270 else _pc = 1586 end
        elseif _pc == 1586 then
          _pc = 123
        elseif _pc == 2081 then
          E = f
          O = u
          _pc = 183
        elseif _pc == 2107 then
          z = "Parent"
          h = a[z]
          n = O
          J = not h
          u = J
          if J then _pc = 2721 else _pc = 2263 end
        elseif _pc == 2232 then
          E = "FoundBoss"
          Z = "pairs"
          O = false
          b[E] = O
          E = b[Z]
          i = B[D[1]]
          Q = "GetChildren"
          Q = i[Q]
          a = {Q(i)}
          i = {E(K(a))}
          H = i[2]
          p = i[3]
          Z = i[1]
          _pc = 813
        elseif _pc == 2263 then
          N = "_G"
          z = b[N]
          N = "Boss"
          h = z[N]
          J = not h
          u = J
          _pc = 2721
        end
      else
        if _pc == 2270 then
          Z = B[D[2]]
          u = "CheckBossSelect"
          f = b[u]
          u = "HumanoidRootPart"
          Q = f[u]
          f = "CFrame"
          a = Q[f]
          f = "Pos"
          Q = b[f]
          i = a*Q
          p = Z(i)
          _pc = 1586
        elseif _pc == 2721 then
          O = n
          Q = u
          _pc = 431
        elseif _pc == 2767 then
          f = n
          O = J
          _pc = 2081
        elseif _pc == 3062 then
          j = "Humanoid"
          N = a[j]
          j = "Health"
          z = N[j]
          N = 0
          h = z>N
          n = h
          _pc = 2767
        elseif _pc == 3135 then
          p = "FoundBoss"
          H = b[p]
          Z = not H
          if Z then _pc = 786 else _pc = 123 end
        elseif _pc == 3196 then
          Q = "FoundBoss"
          E = true
          b[Q] = E
          _pc = 1144
        end
      end
    end
  end
end

_FNS[266] = function(w, D)
  local A, C, D8, E, G, H, I, J, K8, L, M, N, O, O8, Q, R, S, W, X, Z, a, b8, c, d, e, f, g, h, i, j, l, n, p, r8, u, w8, y, z
  local _pc = 2910
  while _pc do
    if _pc < 1231 then
      if _pc < 681 then
        if _pc < 434 then
          if _pc == 54 then
            L = "Cocoa Warrior"
            r8 = "CFrame"
            X = "Chocolate Bar Battler"
            b8 = -12577.514
            D8 = -12203.891
            O8 = {L, X}
            L = "MobMaterialFarm"
            b[L] = O8
            R = b[r8]
            r8 = "new"
            X = R[r8]
            r8 = 626.8947
            I = 74.8553
            R = X(r8, I, b8)
            I = "CFrame"
            r8 = b[I]
            b8 = 128.8973
            I = "new"
            X = r8[I]
            I = -63.372
            r8 = {X(I, b8, D8)}
            X = "PosMobMaterial"
            L = {R;K(r8)}
            b[X] = L
            _pc = 687
          elseif _pc == 61 then
            E = "Pirate"
            Z = "Brute"
            O = {E;Z}
            p = "CFrame"
            E = "MobMaterialFarm"
            b[E] = O
            i = 65.022590637207
            a = 4023.408203125
            H = b[p]
            p = "new"
            Z = H[p]
            p = -1144.501953125
            H = Z(p, i, a)
            i = "CFrame"
            p = b[i]
            i = "new"
            Z = p[i]
            Q = 4322.3276367188
            i = -1160.0716552734
            a = 61.389827728271
            p = {Z(i, a, Q)}
            Z = "PosMobMaterial"
            E = {H, K(p)}
            b[Z] = E
            _pc = 2868
          elseif _pc == 206 then
            E = "World1"
            O = b[E]
            if O then _pc = 61 else _pc = 1025 end
          elseif _pc == 216 then
            if E then _pc = 2284 else _pc = 2294 end
          elseif _pc == 230 then
            z = "World1"
            h = b[z]
            if h then _pc = 1196 else _pc = 1858 end
          end
        else
          if _pc == 434 then
            J = "World2"
            n = b[J]
            if n then _pc = 2093 else _pc = 681 end
          elseif _pc == 435 then
            J = "_G"
            n = b[J]
            J = "SelectMaterial"
            u = n[J]
            n = "Magma Ore"
            f = u==n
            if f then _pc = 1417 else _pc = 465 end
          elseif _pc == 465 then
            j = "_G"
            N = b[j]
            j = "SelectMaterial"
            z = N[j]
            N = "Fish Tail"
            h = z==N
            if h then _pc = 230 else _pc = 1689 end
          elseif _pc == 577 then
            C = "Mythological Pirate"
            M = {C}
            O8 = "CFrame"
            C = "MobMaterialFarm"
            L = 469.6195
            b[C] = M
            e = b[O8]
            O8 = "new"
            X = -6874.971
            c = e[O8]
            O8 = -13425.0976
            e = {c(O8, L, X)}
            C = {K(e)}
            c = "PosMobMaterial"
            b[c] = C
            _pc = 687
          elseif _pc == 625 then
            w8 = -831.4082
            r8 = "Dragon Crew Warrior"
            R = "Dragon Crew Archer"
            X = {R, r8}
            b8 = "CFrame"
            R = "MobMaterialFarm"
            b[R] = X
            I = b[b8]
            b8 = "new"
            D8 = 92.1815
            r8 = I[b8]
            b8 = 6925.3666
            I = r8(b8, D8, w8)
            D8 = "CFrame"
            w8 = 522.2445
            b8 = b[D8]
            K8 = 277.1635
            D8 = "new"
            r8 = b8[D8]
            D8 = 6733.6049
            b8 = {r8(D8, w8, K8)}
            r8 = "PosMobMaterial"
            R = {I;K(b8)}
            b[r8] = R
            _pc = 687
          end
        end
      else
        if _pc < 809 then
          if _pc == 681 then
            _pc = 687
          elseif _pc == 687 then
            _pc = 2294
          elseif _pc == 707 then
            e = "_G"
            c = b[e]
            e = "SelectMaterial"
            C = c[e]
            c = "Mini Tusk"
            M = C==c
            if M then _pc = 577 else _pc = 2614 end
          elseif _pc == 728 then
            i = "World3"
            p = b[i]
            if p then _pc = 2069 else _pc = 2868 end
          elseif _pc == 741 then
            e = "Pistol Billionaire"
            c = {e}
            X = "CFrame"
            R = 137.0741
            I = 6193.3466
            e = "MobMaterialFarm"
            b[e] = c
            L = b[X]
            X = "new"
            O8 = L[X]
            X = -681.9965
            r8 = 6050.3217
            L = O8(X, R, r8)
            R = "CFrame"
            X = b[R]
            R = "new"
            O8 = X[R]
            R = -186.7041
            r8 = 169.3129
            X = {O8(R, r8, I)}
            O8 = "PosMobMaterial"
            e = {L;K(X)}
            b[O8] = e
            _pc = 687
          end
        else
          if _pc == 809 then
            l = "_G"
            S = b[l]
            l = "SelectMaterial"
            d = S[l]
            S = "Mystic Droplet"
            A = d==S
            if A then _pc = 3091 else _pc = 1718 end
          elseif _pc == 845 then
            d = "_G"
            A = b[d]
            d = "SelectMaterial"
            y = A[d]
            A = "Radioactive Material"
            G = y==A
            if G then _pc = 3456 else _pc = 809 end
          elseif _pc == 886 then
            j = "Fishman Raider"
            W = "Fishman Captain"
            G = "CFrame"
            N = {j;W}
            j = "MobMaterialFarm"
            b[j] = N
            g = b[G]
            G = "new"
            W = g[G]
            G = -10948.232
            y = 331.7976
            A = -8864.882
            g = W(G, y, A)
            y = "CFrame"
            G = b[y]
            y = "new"
            A = 331.7976
            d = -8443.332
            W = G[y]
            y = -10525.732
            G = {W(y, A, d)}
            j = {g, K(G)}
            W = "PosMobMaterial"
            b[W] = j
            _pc = 2072
          elseif _pc == 905 then
            i = "_G"
            p = b[i]
            i = "SelectMaterial"
            H = p[i]
            p = ""
            Z = H~=p
            E = Z
            _pc = 216
          elseif _pc == 1025 then
            H = "World2"
            Z = b[H]
            if Z then _pc = 1231 else _pc = 728 end
          elseif _pc == 1196 then
            G = 1512.0379638672
            N = "Fishman Warrior"
            z = "Fishman Lord"
            j = "Fishman Commando"
            h = {z;N, j}
            W = "CFrame"
            g = 114.28427124023
            z = "MobMaterialFarm"
            b[z] = h
            j = b[W]
            W = "new"
            N = j[W]
            W = 60766.7109375
            j = N(W, g, G)
            g = "CFrame"
            W = b[g]
            G = 52.801666259766
            y = 1322.4691162109
            g = "new"
            N = W[g]
            g = 62045.5703125
            W = N(g, G, y)
            G = "CFrame"
            g = b[G]
            G = "new"
            y = 65.228713989258
            N = g[G]
            A = 1192.0850830078
            G = 61350.671875
            g = {N(G, y, A)}
            z = {j, W, K(g)}
            N = "PosMobMaterial"
            b[N] = z
            _pc = 2072
          end
        end
      end
    else
      if _pc < 2284 then
        if _pc < 1689 then
          if _pc == 1231 then
            H = "Mercenary"
            Z = {H}
            a = "CFrame"
            H = "MobMaterialFarm"
            b[H] = Z
            i = b[a]
            a = "new"
            f = 1470.8189
            Q = 72.995
            p = i[a]
            a = -1072.5662
            i = {p(a, Q, f)}
            p = "PosMobMaterial"
            H = {K(i)}
            b[p] = H
            _pc = 2868
          elseif _pc == 1282 then
            l = "Vampire"
            S = {l}
            l = "MobMaterialFarm"
            b[l] = S
            c = "CFrame"
            C = b[c]
            c = "new"
            M = C[c]
            c = -6015.9819
            e = 6.438
            O8 = -1299.099
            C = {M(c, e, O8)}
            l = {K(C)}
            M = "PosMobMaterial"
            b[M] = l
            _pc = 687
          elseif _pc == 1370 then
            I = "_G"
            r8 = b[I]
            I = "SelectMaterial"
            R = r8[I]
            r8 = "Dragon Scale"
            X = R==r8
            if X then _pc = 625 else _pc = 687 end
          elseif _pc == 1417 then
            u = "World1"
            f = b[u]
            if f then _pc = 3028 else _pc = 434 end
          elseif _pc == 1663 then
            g = "Cursed Captain"
            G = "Ship Deckhand"
            A = "Ship Steward"
            d = "Ship Officer"
            y = "Ship Engineer"
            W = {g, G, y;A;d}
            d = 125.7637
            g = "MobMaterialFarm"
            b[g] = W
            A = "CFrame"
            y = b[A]
            A = "new"
            S = 33035.324
            G = y[A]
            A = 1208.5102
            y = G(A, d, S)
            l = 33109.781
            d = "CFrame"
            A = b[d]
            d = "new"
            S = 125.092
            G = A[d]
            d = 620.8538
            A = {G(d, S, l)}
            G = "PosMobMaterial"
            g = {y, K(A)}
            b[G] = g
            _pc = 687
          end
        else
          if _pc == 1689 then
            y = "_G"
            G = b[y]
            y = "SelectMaterial"
            g = G[y]
            G = "Ectoplasm"
            W = g==G
            if W then _pc = 1663 else _pc = 845 end
          elseif _pc == 1718 then
            C = "_G"
            M = b[C]
            C = "SelectMaterial"
            l = M[C]
            M = "Vampire Fang"
            S = l==M
            if S then _pc = 1282 else _pc = 707 end
          elseif _pc == 1858 then
            j = "World3"
            N = b[j]
            if N then _pc = 886 else _pc = 2072 end
          elseif _pc == 2069 then
            h = 6050.3217
            i = "Pirate Millionaire"
            f = "CFrame"
            a = "Pistol Billionaire"
            p = {i, a}
            i = "MobMaterialFarm"
            u = 110.5868
            n = 5746.4404
            b[i] = p
            Q = b[f]
            f = "new"
            a = Q[f]
            f = -245.4286
            Q = a(f, u, n)
            u = "CFrame"
            f = b[u]
            J = 5658.6059
            u = "new"
            n = 113.9412
            a = f[u]
            u = -536.2742
            f = a(u, n, J)
            n = "CFrame"
            u = b[n]
            n = "new"
            J = 137.0741
            a = u[n]
            n = -681.9965
            u = a(n, J, h)
            J = "CFrame"
            n = b[J]
            J = "new"
            h = 169.3129
            a = n[J]
            z = 6193.3466
            J = -186.7041
            n = {a(J, h, z)}
            i = {Q;f;u;K(n)}
            a = "PosMobMaterial"
            b[a] = i
            _pc = 2868
          elseif _pc == 2072 then
            _pc = 687
          elseif _pc == 2093 then
            h = "Magma Ninja"
            J = "Lava Pirate"
            W = -4782.935
            N = "CFrame"
            n = {J, h}
            j = 29.9576
            J = "MobMaterialFarm"
            b[J] = n
            z = b[N]
            N = "new"
            h = z[N]
            N = -5211.198
            z = h(N, j, W)
            j = "CFrame"
            N = b[j]
            j = "new"
            h = N[j]
            g = -5833.987
            j = -5503.383
            W = 109.9083
            N = {h(j, W, g)}
            h = "PosMobMaterial"
            J = {z;K(N)}
            b[h] = J
            _pc = 681
          end
        end
      else
        if _pc < 2732 then
          if _pc == 2284 then
            H = "_G"
            Z = b[H]
            H = "SelectMaterial"
            E = Z[H]
            Z = "Scrap Metal + Leather"
            O = E==Z
            if O then _pc = 206 else _pc = 2732 end
          elseif _pc == 2294 then
            return
          elseif _pc == 2486 then
            R = "_G"
            X = b[R]
            R = "SelectMaterial"
            L = X[R]
            X = "Conjured Cocoa"
            O8 = L==X
            if O8 then _pc = 54 else _pc = 1370 end
          elseif _pc == 2527 then
            Q = "Shanda"
            u = "Royal Soldier"
            f = "Royal Squad"
            n = "Wysper"
            J = "Thunder God"
            a = {Q, f, u, n, J}
            Q = "MobMaterialFarm"
            b[Q] = a
            n = "CFrame"
            u = b[n]
            J = 5515.2236328125
            n = "new"
            N = 313.77899169922
            h = 1824.1541748047
            f = u[n]
            n = -6054.9614257813
            u = f(n, J, h)
            J = "CFrame"
            n = b[J]
            z = 1094.0806884766
            J = "new"
            h = 5591.46875
            f = n[J]
            J = -6917.9497070313
            n = f(J, h, z)
            h = "CFrame"
            z = 5648.9892578125
            J = b[h]
            h = "new"
            f = J[h]
            h = -7233.12109375
            J = {f(h, z, N)}
            f = "PosMobMaterial"
            Q = {u, n, K(J)}
            b[f] = Q
            _pc = 687
          elseif _pc == 2614 then
            L = "_G"
            O8 = b[L]
            L = "SelectMaterial"
            e = O8[L]
            O8 = "Gunpowers"
            c = e==O8
            if c then _pc = 741 else _pc = 2486 end
          end
        else
          if _pc == 2732 then
            u = "_G"
            f = b[u]
            u = "SelectMaterial"
            Q = f[u]
            f = "Angel Wings"
            a = Q==f
            if a then _pc = 2527 else _pc = 435 end
          elseif _pc == 2868 then
            _pc = 687
          elseif _pc == 2910 then
            p = "_G"
            H = b[p]
            p = "FarmMaterial"
            Z = H[p]
            E = Z
            if Z then _pc = 905 else _pc = 216 end
          elseif _pc == 3028 then
            z = 77.778190612793
            n = "Military Spy"
            u = "Military Soldier"
            J = "Magma Admiral"
            f = {u;n;J}
            u = "MobMaterialFarm"
            h = "CFrame"
            b[u] = f
            J = b[h]
            N = 8667.443359375
            h = "new"
            n = J[h]
            h = -5514.08984375
            J = {n(h, z, N)}
            u = {K(J)}
            n = "PosMobMaterial"
            b[n] = u
            _pc = 681
          elseif _pc == 3091 then
            M = "CFrame"
            S = "Water Fighter"
            d = "Sea Soldier"
            A = {d, S}
            d = "MobMaterialFarm"
            c = -9645.64
            C = 54.4766
            b[d] = A
            l = b[M]
            M = "new"
            S = l[M]
            M = -3127.3879
            l = S(M, C, c)
            c = 275.3262
            C = "CFrame"
            M = b[C]
            C = "new"
            S = M[C]
            e = -10569.414
            C = -3445.531
            M = {S(C, c, e)}
            S = "PosMobMaterial"
            d = {l, K(M)}
            b[S] = d
            _pc = 687
          elseif _pc == 3456 then
            S = "CFrame"
            y = "Factory Staff"
            A = "Core"
            G = {y;A}
            l = 149.4673
            y = "MobMaterialFarm"
            b[y] = G
            d = b[S]
            S = "new"
            A = d[S]
            M = -289.7397
            S = -222.3027
            d = A(S, l, M)
            M = 92.4901
            l = "CFrame"
            S = b[l]
            l = "new"
            A = S[l]
            l = 694.2691
            C = 87.9384
            S = {A(l, M, C)}
            A = "PosMobMaterial"
            y = {d;K(S)}
            b[A] = y
            _pc = 687
          end
        end
      end
    end
  end
end

_FNS[267] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2887
  while _pc do
    if _pc < 2161 then
      if _pc < 1384 then
        if _pc == 151 then
          f = "_G"
          Q = b[f]
          f = "FarmMaterial"
          a = Q[f]
          i = not a
          H = i
          _pc = 853
        elseif _pc == 281 then
          Q = f
          O = u
          _pc = 3433
        elseif _pc == 853 then
          Z = H
          O = p
          _pc = 2425
        elseif _pc == 1260 then
          p = O
          f = "v"
          Q = b[f]
          f = "Parent"
          a = Q[f]
          i = not a
          H = i
          if i then _pc = 853 else _pc = 151 end
        elseif _pc == 1294 then
          _pc = 2502
        elseif _pc == 1337 then
          _pc = 2161
        end
      else
        if _pc == 1384 then
          H = {}
          O = B[D[2]]
          i = "v"
          p = b[i]
          Z = O(H, p)
          _pc = 1463
        elseif _pc == 1463 then
          Q = "v"
          a = b[Q]
          Q = "Humanoid"
          i = a[Q]
          a = "Health"
          p = i[a]
          i = 0
          H = p<=i
          Z = H
          if H then _pc = 2425 else _pc = 1260 end
        elseif _pc == 1837 then
          u = "_G"
          f = b[u]
          u = "FarmMaterial"
          Q = f[u]
          O = not Q
          if O then _pc = 1997 else _pc = 1984 end
        elseif _pc == 1931 then
          _pc = 2502
        elseif _pc == 1984 then
          _pc = 3380
        elseif _pc == 1997 then
          i = nil
          a = nil
          _pc = 1294
        end
      end
    else
      if _pc < 2850 then
        if _pc == 2161 then
          H = "task"
          Z = b[H]
          a = "_G"
          H = "wait"
          O = Z[H]
          H = .1
          Z = O(H)
          Q = "v"
          Z = "KillMobAlive"
          O = b[Z]
          p = "v"
          H = b[p]
          i = b[a]
          a = "FarmMaterial"
          p = i[a]
          Z = O(H, p)
          a = b[Q]
          Q = "HumanoidRootPart"
          i = a[Q]
          a = "Position"
          p = i[a]
          Q = "Position"
          a = B[D[1]]
          i = a[Q]
          H = p-i
          p = "Magnitude"
          Z = H[p]
          H = 50
          O = Z<=H
          if O then _pc = 1384 else _pc = 1463 end
        elseif _pc == 2425 then
          if Z then _pc = 1931 else _pc = 2161 end
        elseif _pc == 2502 then
          return
        elseif _pc == 2589 then
          _pc = 2756
        elseif _pc == 2743 then
          a = "PosMobMaterial"
          Z = "ipairs"
          O = b[Z]
          i = b[a]
          a = {O(i)}
          Z = a[1]
          p = a[3]
          H = a[2]
          _pc = 3222
        elseif _pc == 2756 then
          f = "task"
          Q = b[f]
          f = "wait"
          O = Q[f]
          f = .2
          Q = O(f)
          O = B[D[3]]
          u = "GetMobAlive"
          Q = O(a)
          J = "MobMaterialFarm"
          f = b[u]
          n = b[J]
          u = f(n)
          Q = u
          if u then _pc = 3433 else _pc = 3243 end
        end
      else
        if _pc == 2850 then
          i = p
          if a then _pc = 2589 else _pc = 3380 end
        elseif _pc == 2887 then
          E = "GetMobAlive"
          O = b[E]
          H = "MobMaterialFarm"
          Z = b[H]
          E = O(Z)
          O = "v"
          Z = "v"
          b[O] = E
          O = b[Z]
          if O then _pc = 1337 else _pc = 2743 end
        elseif _pc == 3184 then
          z = "_G"
          h = b[z]
          z = "FarmMaterial"
          J = h[z]
          n = not J
          f = n
          _pc = 281
        elseif _pc == 3222 then
          p, a = Z(H, p)
          if p then _pc = 2850 else _pc = 1294 end
        elseif _pc == 3243 then
          N = B[D[1]]
          j = "Position"
          u = O
          z = N[j]
          j = "Position"
          N = a[j]
          h = z-N
          z = "Magnitude"
          J = h[z]
          h = 5
          n = J<=h
          f = n
          if n then _pc = 281 else _pc = 3184 end
        elseif _pc == 3380 then
          i = nil
          a = nil
          _pc = 3222
        elseif _pc == 3433 then
          if Q then _pc = 1837 else _pc = 2756 end
        end
      end
    end
  end
end

_FNS[268] = function(w, D)
  local E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, z
  local _pc = 1319
  while _pc do
    if _pc < 1774 then
      if _pc < 1162 then
        if _pc < 663 then
          if _pc == 78 then
            if f then _pc = 1760 else _pc = 1372 end
          elseif _pc == 226 then
            H = "EquipWeapon"
            O = b[H]
            p = "Relic"
            H = O(p)
            i = "Remotes"
            p = B[D[3]]
            H = p[i]
            p = "CommF_"
            i = "RichSon"
            O = H[p]
            H = "InvokeServer"
            H = O[H]
            p = "ProQuestProgress"
            H = H(O, p, i)
            p = 1
            H = "wait"
            O = b[H]
            H = O(p)
            _pc = 2323
          elseif _pc == 240 then
            H = nil
            _pc = 3343
          elseif _pc == 306 then
            E = B[D[1]]
            H = "Saber"
            Z = E(H)
            O = not Z
            if O then _pc = 2692 else _pc = 1673 end
          elseif _pc == 356 then
            _pc = 240
          elseif _pc == 456 then
            _pc = 3343
          elseif _pc == 574 then
            Z = B[D[3]]
            H = "Remotes"
            E = Z[H]
            Z = "CommF_"
            O = E[Z]
            Z = "ProQuestProgress"
            E = "InvokeServer"
            E = O[E]
            E = E(O, Z)
            H = "UsedTorch"
            Z = E
            E = Z[H]
            H = false
            O = E==H
            if O then _pc = 1089 else _pc = 1552 end
          elseif _pc == 652 then
            n = "_G"
            u = b[n]
            n = "Auto_Saber"
            f = u[n]
            Q = not f
            i = Q
            _pc = 1254
          end
        else
          if _pc < 874 then
            if _pc == 663 then
              H = "EquipWeapon"
              n = "Cup"
              O = b[H]
              i = "Remotes"
              p = "Cup"
              H = O(p)
              p = B[D[3]]
              H = p[i]
              p = "CommF_"
              i = "FillCup"
              O = H[p]
              Q = O
              p = "ProQuestProgress"
              u = B[D[6]]
              f = u[n]
              a = f
              if f then _pc = 2530 else _pc = 1545 end
            elseif _pc == 755 then
              _pc = 2305
            elseif _pc == 799 then
              u = "FindFirstChild"
              u = Q[u]
              a = p
              n = "Button"
              u = u(Q, n)
              f = u
              if u then _pc = 807 else _pc = 78 end
            elseif _pc == 807 then
              h = "Button"
              J = Q[h]
              z = "Color3"
              h = "Color"
              n = J[h]
              h = b[z]
              z = "fromRGB"
              N = 125
              J = h[z]
              z = 58
              j = 21
              h = J(z, N, j)
              u = n~=h
              f = u
              _pc = 78
            end
          else
            if _pc == 874 then
              p = "UsedRelic"
              H = Z[p]
              p = false
              O = H==p
              if O then _pc = 2427 else _pc = 2733 end
            elseif _pc == 917 then
              E = "ipairs"
              O = b[E]
              u = "workspace"
              f = b[u]
              u = "Map"
              Q = f[u]
              f = "Jungle"
              a = Q[f]
              Q = "QuestPlates"
              i = a[Q]
              Q = "GetChildren"
              Q = i[Q]
              a = {Q(i)}
              i = {O(K(a))}
              p = i[3]
              H = i[2]
              E = i[1]
              i = E
              _pc = 1012
            elseif _pc == 974 then
              i = "Mob Leader"
              H = "GetMobAlive"
              p = {i}
              O = b[H]
              H = O(p)
              if H then _pc = 1308 else _pc = 2685 end
            elseif _pc == 1012 then
              p, Q = i(H, p)
              if p then _pc = 799 else _pc = 2211 end
            elseif _pc == 1089 then
              Q = B[D[4]]
              f = "Map"
              a = Q[f]
              Q = "Jungle"
              i = a[Q]
              a = "QuestPlates"
              p = i[a]
              i = "Door"
              H = p[i]
              p = "Transparency"
              E = H[p]
              H = 0
              O = E==H
              if O then _pc = 917 else _pc = 2553 end
            end
          end
        end
      else
        if _pc < 1451 then
          if _pc == 1162 then
            i = "task"
            p = b[i]
            i = "wait"
            O = p[i]
            i = .2
            p = O(i)
            p = "KillMobAlive"
            Q = "_G"
            O = b[p]
            a = b[Q]
            Q = "Auto_Saber"
            i = a[Q]
            f = "Humanoid"
            p = O(H, i)
            Q = H[f]
            f = "Health"
            a = Q[f]
            Q = 0
            i = a<=Q
            p = i
            if i then _pc = 3065 else _pc = 3149 end
          elseif _pc == 1182 then
            if p then _pc = 1518 else _pc = 2940 end
          elseif _pc == 1254 then
            p = i
            O = a
            _pc = 1182
          elseif _pc == 1263 then
            p = B[D[3]]
            i = "Remotes"
            H = p[i]
            p = "CommF_"
            i = "PlaceRelic"
            O = H[p]
            p = "ProQuestProgress"
            H = "InvokeServer"
            H = O[H]
            H = H(O, p, i)
            p = 1
            H = "wait"
            O = b[H]
            H = O(p)
            _pc = 2323
          elseif _pc == 1308 then
            _pc = 1162
          elseif _pc == 1319 then
            Z = "_G"
            E = b[Z]
            Z = "Auto_Saber"
            O = E[Z]
            if O then _pc = 306 else _pc = 2277 end
          elseif _pc == 1354 then
            f = "Need Level 200+"
            i = "Title"
            a = "Blue X Hub"
            O = B[D[8]]
            h = "rbxassetid://112260905957264"
            u = "Duration"
            Q = "Text"
            Z = "SetCore"
            J = "Icon"
            H = "SendNotification"
            n = 5
            p = {[i]=a;[Q]=f;[u]=n, [J]=h}
            Z = O[Z]
            Z = Z(O, H, p)
            H = .2
            Z = "wait"
            O = b[Z]
            Z = O(H)
            Z = "_G"
            O = b[Z]
            H = false
            Z = "Auto_Saber"
            O[Z] = H
            _pc = 2305
          elseif _pc == 1372 then
            a = nil
            Q = nil
            _pc = 1012
          end
        else
          if _pc < 1552 then
            if _pc == 1451 then
              a = "Remotes"
              i = B[D[3]]
              p = i[a]
              i = "CommF_"
              H = p[i]
              a = "RichSon"
              p = "InvokeServer"
              p = H[p]
              i = "ProQuestProgress"
              p = p(H, i, a)
              H = 0
              O = p==H
              if O then _pc = 974 else _pc = 874 end
            elseif _pc == 1501 then
              _pc = 456
            elseif _pc == 1518 then
              _pc = 240
            elseif _pc == 1545 then
              n = "Cup"
              u = B[D[7]]
              f = u[n]
              a = f
              _pc = 2530
            end
          else
            if _pc == 1552 then
              p = "UsedCup"
              H = Z[p]
              p = false
              O = H==p
              if O then _pc = 2133 else _pc = 1451 end
            elseif _pc == 1566 then
              u = -37.596477508545
              O = B[D[5]]
              Q = "CFrame"
              f = 29.887041091919
              a = b[Q]
              Q = "new"
              i = a[Q]
              Q = -1471.1016845703
              a = {i(Q, f, u)}
              i = "_G"
              p = O(K(a))
              p = b[i]
              i = "HopFarmSword"
              O = p[i]
              if O then _pc = 2745 else _pc = 356 end
            elseif _pc == 1673 then
              Z = "SetCore"
              Q = "Text"
              h = "rbxassetid://112260905957264"
              i = "Title"
              H = "SendNotification"
              a = "Blue X Hub"
              O = B[D[8]]
              u = "Duration"
              f = "Done Saber"
              n = 5
              J = "Icon"
              Z = O[Z]
              p = {[i]=a;[Q]=f, [u]=n;[J]=h}
              Z = Z(O, H, p)
              H = .2
              Z = "wait"
              O = b[Z]
              Z = O(H)
              H = false
              Z = "_G"
              O = b[Z]
              Z = "Auto_Saber"
              O[Z] = H
              _pc = 2739
            elseif _pc == 1722 then
              O = n
              f = u
              _pc = 1942
            elseif _pc == 1760 then
              _pc = 1925
            end
          end
        end
      end
    else
      if _pc < 2588 then
        if _pc < 2277 then
          if _pc == 1774 then
            _pc = 1372
          elseif _pc == 1925 then
            u = "task"
            f = b[u]
            u = "wait"
            O = f[u]
            h = "Button"
            u = .3
            f = O(u)
            J = "Button"
            O = B[D[5]]
            j = 21
            n = Q[J]
            z = "Color3"
            J = "CFrame"
            u = n[J]
            f = O(u)
            J = Q[h]
            h = "Color"
            n = J[h]
            N = 125
            h = b[z]
            z = "fromRGB"
            J = h[z]
            z = 58
            h = J(z, N, j)
            u = n==h
            f = u
            if u then _pc = 1942 else _pc = 3398 end
          elseif _pc == 1942 then
            if f then _pc = 1774 else _pc = 1925 end
          elseif _pc == 2018 then
            _pc = 2940
          elseif _pc == 2133 then
            H = "CheckItemPlayer"
            p = "Cup"
            O = b[H]
            H = O(p)
            if H then _pc = 663 else _pc = 2870 end
          elseif _pc == 2211 then
            _pc = 456
          elseif _pc == 2226 then
            H = nil
            _pc = 3343
          elseif _pc == 2236 then
            O = a
            p = i
            _pc = 3065
          end
        else
          if _pc < 2427 then
            if _pc == 2277 then
              return
            elseif _pc == 2305 then
              _pc = 2739
            elseif _pc == 2323 then
              _pc = 3343
            elseif _pc == 2333 then
              _pc = 3343
            end
          else
            if _pc == 2427 then
              H = "CheckItemPlayer"
              O = b[H]
              p = "Relic"
              H = O(p)
              if H then _pc = 226 else _pc = 1263 end
            elseif _pc == 2481 then
              N = "_G"
              z = b[N]
              N = "Auto_Saber"
              h = z[N]
              J = not h
              u = J
              _pc = 1722
            elseif _pc == 2521 then
              H = "GetMobAlive"
              O = b[H]
              i = "Saber Expert"
              p = {i}
              H = O(p)
              if H then _pc = 2018 else _pc = 1566 end
            elseif _pc == 2530 then
              O = Q
              H = "InvokeServer"
              H = O[H]
              H = H(O, p, i, a)
              p = 1
              H = "wait"
              O = b[H]
              H = O(p)
              _pc = 2333
            elseif _pc == 2553 then
              H = "CheckItemPlayer"
              O = b[H]
              p = "Torch"
              H = O(p)
              if H then _pc = 2588 else _pc = 3272 end
            end
          end
        end
      else
        if _pc < 2870 then
          if _pc < 2733 then
            if _pc == 2588 then
              H = "EquipWeapon"
              O = b[H]
              p = "Torch"
              H = O(p)
              i = "Remotes"
              p = B[D[3]]
              H = p[i]
              p = "CommF_"
              O = H[p]
              p = "ProQuestProgress"
              H = "InvokeServer"
              H = O[H]
              i = "DestroyTorch"
              H = H(O, p, i)
              H = "wait"
              O = b[H]
              p = 1
              H = O(p)
              _pc = 1501
            elseif _pc == 2640 then
              n = "_G"
              u = b[n]
              n = "Auto_Saber"
              f = u[n]
              Q = not f
              i = Q
              _pc = 2236
            elseif _pc == 2685 then
              u = 5484.470703125
              O = B[D[5]]
              Q = "CFrame"
              a = b[Q]
              f = 7.5970497131348
              Q = "new"
              i = a[Q]
              Q = -2834.7553710938
              a = {i(Q, f, u)}
              p = O(K(a))
              _pc = 2226
            elseif _pc == 2692 then
              p = B[D[2]]
              i = "Data"
              H = p[i]
              p = "Level"
              Z = H[p]
              H = "Value"
              E = Z[H]
              Z = 200
              O = E>=Z
              if O then _pc = 3360 else _pc = 1354 end
            end
          else
            if _pc == 2733 then
              p = "KilledShanks"
              H = Z[p]
              p = false
              O = H==p
              if O then _pc = 2521 else _pc = 3343 end
            elseif _pc == 2739 then
              _pc = 2277
            elseif _pc == 2745 then
              p = "Hop"
              O = b[p]
              p = O()
              _pc = 356
            elseif _pc == 2813 then
              p = "game"
              H = b[p]
              p = "GetService"
              p = H[p]
              i = "ReplicatedStorage"
              p = p(H, i)
              H = "Remotes"
              Z = p[H]
              H = "CommF_"
              O = Z[H]
              Z = "InvokeServer"
              Z = O[Z]
              H = "TravelMain"
              Z = Z(O, H)
              H = .2
              Z = "wait"
              O = b[Z]
              Z = O(H)
              H = false
              Z = "_G"
              O = b[Z]
              Z = "Auto_Saber"
              O[Z] = H
              _pc = 755
            elseif _pc == 2860 then
              _pc = 2226
            end
          end
        else
          if _pc < 3149 then
            if _pc == 2870 then
              i = "Remotes"
              p = B[D[3]]
              H = p[i]
              p = "CommF_"
              O = H[p]
              p = "ProQuestProgress"
              i = "GetCup"
              H = "InvokeServer"
              H = O[H]
              H = H(O, p, i)
              p = 1
              H = "wait"
              O = b[H]
              H = O(p)
              _pc = 2333
            elseif _pc == 2940 then
              i = "task"
              p = b[i]
              f = "Humanoid"
              i = "wait"
              O = p[i]
              i = .2
              p = O(i)
              p = "KillMobAlive"
              Q = "_G"
              O = b[p]
              a = b[Q]
              Q = "Auto_Saber"
              i = a[Q]
              p = O(H, i)
              Q = H[f]
              f = "Health"
              a = Q[f]
              Q = 0
              i = a<=Q
              p = i
              if i then _pc = 1182 else _pc = 3035 end
            elseif _pc == 3035 then
              a = O
              u = "Parent"
              f = H[u]
              Q = not f
              i = Q
              if Q then _pc = 1254 else _pc = 652 end
            elseif _pc == 3065 then
              if p then _pc = 2860 else _pc = 1162 end
            end
          else
            if _pc == 3149 then
              a = O
              u = "Parent"
              f = H[u]
              Q = not f
              i = Q
              if Q then _pc = 2236 else _pc = 2640 end
            elseif _pc == 3272 then
              i = "Remotes"
              p = B[D[3]]
              H = p[i]
              p = "CommF_"
              O = H[p]
              i = "GetTorch"
              p = "ProQuestProgress"
              H = "InvokeServer"
              H = O[H]
              H = H(O, p, i)
              p = 1
              H = "wait"
              O = b[H]
              H = O(p)
              _pc = 1501
            elseif _pc == 3343 then
              Z = nil
              _pc = 755
            elseif _pc == 3360 then
              E = "World1"
              O = b[E]
              if O then _pc = 574 else _pc = 2813 end
            elseif _pc == 3398 then
              n = O
              g = B[D[4]]
              G = "Map"
              W = g[G]
              g = "Jungle"
              j = W[g]
              W = "QuestPlates"
              N = j[W]
              j = "Door"
              z = N[j]
              N = "Transparency"
              h = z[N]
              z = 1
              J = h==z
              u = J
              if J then _pc = 1722 else _pc = 2481 end
            end
          end
        end
      end
    end
  end
end

_FNS[269] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 370
  while _pc do
    if _pc < 1166 then
      if _pc < 375 then
        if _pc == 26 then
          p = "Snow Lurker"
          E = "GetMobAlive"
          O = b[E]
          i = "Awakened Ice Admiral"
          H = "Arctic Warrior"
          Z = {H;p;i}
          E = O(Z)
          Z = "v"
          O = "v"
          b[O] = E
          O = b[Z]
          if O then _pc = 320 else _pc = 1042 end
        elseif _pc == 96 then
          E = B[D[1]]
          H = "Rengoku"
          Z = E(H)
          O = not Z
          if O then _pc = 2001 else _pc = 990 end
        elseif _pc == 261 then
          return
        elseif _pc == 320 then
          _pc = 1411
        elseif _pc == 370 then
          Z = "_G"
          E = b[Z]
          Z = "FarmRengoku"
          O = E[Z]
          if O then _pc = 96 else _pc = 261 end
        end
      else
        if _pc == 375 then
          _pc = 1283
        elseif _pc == 565 then
          _pc = 3164
        elseif _pc == 758 then
          E = "EquipWeapon"
          p = "CFrame"
          i = 296.77059936523
          Z = "Hidden Key"
          O = b[E]
          E = O(Z)
          O = B[D[2]]
          a = -6964.4814453125
          H = b[p]
          p = "new"
          Z = H[p]
          p = 6572.9643554688
          H = {Z(p, i, a)}
          E = O(K(H))
          _pc = 375
        elseif _pc == 990 then
          Q = "Text"
          i = "Title"
          n = 5
          O = B[D[4]]
          f = "Done Rengoku"
          a = "Blue X Hub"
          J = "Icon"
          Z = "SetCore"
          H = "SendNotification"
          u = "Duration"
          h = "rbxassetid://112260905957264"
          p = {[i]=a, [Q]=f;[u]=n, [J]=h}
          Z = O[Z]
          Z = Z(O, H, p)
          H = 1
          Z = "wait"
          O = b[Z]
          Z = O(H)
          Z = "_G"
          O = b[Z]
          Z = "FarmRengoku"
          H = false
          O[Z] = H
          _pc = 1675
        elseif _pc == 1042 then
          i = "CFrame"
          a = 99.204986572266
          O = B[D[2]]
          p = b[i]
          Q = -6603.7299804688
          i = "new"
          H = p[i]
          i = 5884.126953125
          p = {H(i, a, Q)}
          Z = O(K(p))
          _pc = 3164
        end
      end
    else
      if _pc < 1912 then
        if _pc == 1166 then
          E = "CheckItemPlayer"
          Z = "Hidden Key"
          O = b[E]
          E = O(Z)
          if E then _pc = 758 else _pc = 26 end
        elseif _pc == 1283 then
          _pc = 1675
        elseif _pc == 1411 then
          a = "_G"
          H = "task"
          Z = b[H]
          H = "wait"
          O = Z[H]
          H = .2
          Q = "v"
          Z = O(H)
          p = "v"
          Z = "KillMobAlive"
          O = b[Z]
          H = b[p]
          i = b[a]
          a = "FarmRengoku"
          p = i[a]
          Z = O(H, p)
          a = b[Q]
          Q = "Humanoid"
          i = a[Q]
          a = "Health"
          p = i[a]
          i = 0
          H = p<=i
          Z = H
          if H then _pc = 1677 else _pc = 1912 end
        elseif _pc == 1675 then
          _pc = 261
        elseif _pc == 1677 then
          if Z then _pc = 565 else _pc = 1411 end
        end
      else
        if _pc == 1912 then
          f = "v"
          Q = b[f]
          f = "Parent"
          a = Q[f]
          p = O
          i = not a
          H = i
          if i then _pc = 2375 else _pc = 3017 end
        elseif _pc == 2001 then
          E = "World2"
          O = b[E]
          if O then _pc = 1166 else _pc = 2789 end
        elseif _pc == 2375 then
          O = p
          Z = H
          _pc = 1677
        elseif _pc == 2789 then
          H = B[D[3]]
          p = "Remotes"
          Z = H[p]
          H = "CommF_"
          O = Z[H]
          Z = "InvokeServer"
          Z = O[Z]
          H = "TravelDressrosa"
          Z = Z(O, H)
          H = 1
          Z = "wait"
          O = b[Z]
          Z = O(H)
          _pc = 1283
        elseif _pc == 3017 then
          f = "_G"
          Q = b[f]
          f = "FarmRengoku"
          a = Q[f]
          i = not a
          H = i
          _pc = 2375
        elseif _pc == 3164 then
          _pc = 375
        end
      end
    end
  end
end

_FNS[270] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 805
  while _pc do
    if _pc < 1636 then
      if _pc < 805 then
        if _pc == 130 then
          if Z then _pc = 197 else _pc = 1748 end
        elseif _pc == 197 then
          Z = "_G"
          O = b[Z]
          Z = "AutoElitehunter"
          H = false
          i = "_G"
          O[Z] = H
          Z = "StopTween"
          O = b[Z]
          p = b[i]
          i = "AutoElitehunter"
          H = p[i]
          Z = O(H)
          H = "_G"
          Z = b[H]
          H = "HopFarmSword"
          O = Z[H]
          if O then _pc = 474 else _pc = 1118 end
        elseif _pc == 269 then
          if Z then _pc = 1176 else _pc = 2963 end
        elseif _pc == 474 then
          Z = "_G"
          O = b[Z]
          Z = "HopElite"
          H = false
          O[Z] = H
          _pc = 1118
        elseif _pc == 499 then
          a = "_G"
          i = b[a]
          a = "AutoYama"
          p = i[a]
          H = not p
          Z = H
          _pc = 269
        elseif _pc == 606 then
          _pc = 2355
        end
      else
        if _pc == 805 then
          Z = "_G"
          E = b[Z]
          Z = "AutoYama"
          O = E[Z]
          if O then _pc = 3151 else _pc = 2612 end
        elseif _pc == 1082 then
          n = 5
          Z = "SetCore"
          J = "Icon"
          O = B[D[4]]
          Q = "Text"
          a = "Blue X Hub"
          h = "rbxassetid://112260905957264"
          u = "Duration"
          i = "Title"
          Z = O[Z]
          H = "SendNotification"
          f = "Done Yama"
          p = {[i]=a, [Q]=f;[u]=n, [J]=h}
          Z = Z(O, H, p)
          Z = "wait"
          H = .5
          O = b[Z]
          Z = O(H)
          Z = "_G"
          H = false
          O = b[Z]
          Z = "AutoYama"
          O[Z] = H
          _pc = 2355
        elseif _pc == 1106 then
          O = B[D[2]]
          i = "CFrame"
          p = b[i]
          a = 17.965026855469
          i = "new"
          H = p[i]
          Q = 451.04794311523
          i = 5253.1005859375
          p = {H(i, a, Q)}
          Z = O(K(p))
          _pc = 1636
        elseif _pc == 1118 then
          _pc = 606
        elseif _pc == 1176 then
          _pc = 606
        elseif _pc == 1439 then
          a = "_G"
          i = b[a]
          a = "AutoYama"
          p = i[a]
          H = not p
          Z = H
          _pc = 130
        end
      end
    else
      if _pc < 2605 then
        if _pc == 1636 then
          i = "Yama"
          H = B[D[1]]
          p = H(i)
          Z = p
          if p then _pc = 269 else _pc = 499 end
        elseif _pc == 1694 then
          _pc = 1748
        elseif _pc == 1748 then
          H = "task"
          Z = b[H]
          H = "wait"
          O = Z[H]
          H = 1
          Z = O(H)
          H = true
          Z = "_G"
          O = b[Z]
          Z = "AutoElitehunter"
          O[Z] = H
          H = "_G"
          Z = b[H]
          H = "HopFarmSword"
          O = Z[H]
          if O then _pc = 2806 else _pc = 2773 end
        elseif _pc == 2047 then
          u = "workspace"
          Z = "fireclickdetector"
          O = b[Z]
          f = b[u]
          u = "Map"
          Q = f[u]
          f = "Waterfall"
          a = Q[f]
          Q = "SealedKatana"
          i = a[Q]
          a = "Hitbox"
          p = i[a]
          i = "ClickDetector"
          H = p[i]
          Z = O(H)
          _pc = 1636
        elseif _pc == 2169 then
          H = "game"
          p = "ReplicatedStorage"
          Z = b[H]
          H = "GetService"
          H = Z[H]
          H = H(Z, p)
          Z = "Remotes"
          E = H[Z]
          Z = "CommF_"
          O = E[Z]
          Z = "EliteHunter"
          E = "InvokeServer"
          H = "Progress"
          E = O[E]
          E = E(O, Z, H)
          H = "ProgressElite"
          O = "ProgressElite"
          b[O] = E
          Z = b[H]
          H = 30
          O = Z>=H
          if O then _pc = 2605 else _pc = 1694 end
        elseif _pc == 2355 then
          _pc = 2612
        end
      else
        if _pc == 2605 then
          _pc = 2963
        elseif _pc == 2612 then
          return
        elseif _pc == 2773 then
          a = B[D[3]]
          Q = "Remotes"
          i = a[Q]
          a = "CommF_"
          p = i[a]
          a = "EliteHunter"
          i = "InvokeServer"
          Q = "Progress"
          i = p[i]
          i = i(p, a, Q)
          p = 30
          H = i>=p
          Z = H
          if H then _pc = 130 else _pc = 1439 end
        elseif _pc == 2806 then
          Z = "_G"
          O = b[Z]
          H = true
          Z = "HopElite"
          O[Z] = H
          _pc = 2773
        elseif _pc == 2963 then
          H = "task"
          p = "workspace"
          Z = b[H]
          H = "wait"
          O = Z[H]
          H = .1
          Z = O(H)
          H = b[p]
          p = "Map"
          Z = H[p]
          H = "Waterfall"
          O = Z[H]
          Z = "FindFirstChild"
          H = "SealedKatana"
          Z = O[Z]
          Z = Z(O, H)
          if Z then _pc = 2047 else _pc = 1106 end
        elseif _pc == 3151 then
          E = B[D[1]]
          H = "Yama"
          Z = E(H)
          O = not Z
          if O then _pc = 2169 else _pc = 1082 end
        end
      end
    end
  end
end

_FNS[271] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 771
  while _pc do
    if _pc < 1394 then
      if _pc < 607 then
        if _pc == 126 then
          H = B[D[2]]
          p = "Remotes"
          Z = H[p]
          H = "CommF_"
          O = Z[H]
          H = "LegendarySwordDealer"
          p = "3"
          Z = "InvokeServer"
          Z = O[Z]
          Z = Z(O, H, p)
          H = .2
          Z = "wait"
          O = b[Z]
          Z = O(H)
          _pc = 133
        elseif _pc == 133 then
          _pc = 3003
        elseif _pc == 214 then
          f = "Done Legendary Sword"
          Z = "SetCore"
          Q = "Text"
          u = "Duration"
          i = "Title"
          a = "Blue X Hub"
          H = "SendNotification"
          J = "Icon"
          n = 5
          O = B[D[3]]
          h = "rbxassetid://112260905957264"
          p = {[i]=a, [Q]=f;[u]=n;[J]=h}
          Z = O[Z]
          Z = Z(O, H, p)
          Z = "wait"
          H = .2
          O = b[Z]
          Z = O(H)
          H = false
          Z = "_G"
          O = b[Z]
          Z = "BuyLegendarySword"
          O[Z] = H
          _pc = 1394
        elseif _pc == 415 then
          if E then _pc = 1976 else _pc = 2196 end
        elseif _pc == 553 then
          if E then _pc = 2097 else _pc = 214 end
        end
      else
        if _pc == 607 then
          p = "Shizu"
          Z = B[D[1]]
          H = Z(p)
          O = not H
          if O then _pc = 3329 else _pc = 736 end
        elseif _pc == 635 then
          Q = "Oroshi"
          H = O
          i = B[D[1]]
          a = i(Q)
          p = not a
          Z = p
          if p then _pc = 2420 else _pc = 2188 end
        elseif _pc == 736 then
          Z = B[D[1]]
          p = "Oroshi"
          H = Z(p)
          O = not H
          if O then _pc = 1140 else _pc = 1755 end
        elseif _pc == 771 then
          p = "_G"
          H = b[p]
          p = "BuyLegendarySword"
          Z = H[p]
          E = Z
          if Z then _pc = 2666 else _pc = 415 end
        elseif _pc == 860 then
          Z = "wait"
          O = b[Z]
          H = 3
          Z = O(H)
          Z = "Hop"
          O = b[Z]
          Z = O()
          _pc = 3003
        elseif _pc == 1140 then
          p = "Remotes"
          H = B[D[2]]
          Z = H[p]
          H = "CommF_"
          O = Z[H]
          p = "2"
          Z = "InvokeServer"
          H = "LegendarySwordDealer"
          Z = O[Z]
          Z = Z(O, H, p)
          Z = "wait"
          H = .2
          O = b[Z]
          Z = O(H)
          _pc = 1755
        end
      end
    else
      if _pc < 2188 then
        if _pc == 1394 then
          _pc = 2196
        elseif _pc == 1755 then
          Z = B[D[1]]
          p = "Saishi"
          H = Z(p)
          O = not H
          if O then _pc = 126 else _pc = 133 end
        elseif _pc == 1976 then
          H = B[D[1]]
          i = "Shizu"
          p = H(i)
          Z = not p
          E = Z
          if Z then _pc = 553 else _pc = 635 end
        elseif _pc == 2097 then
          H = "Legendary Sword Dealer"
          E = "GetNpc"
          O = b[E]
          Z = {H}
          E = O(Z)
          Z = "v"
          O = "v"
          b[O] = E
          O = b[Z]
          if O then _pc = 607 else _pc = 2152 end
        elseif _pc == 2152 then
          H = "_G"
          Z = b[H]
          H = "HopFarmSword"
          O = Z[H]
          if O then _pc = 860 else _pc = 3003 end
        end
      else
        if _pc == 2188 then
          Q = "Saishi"
          i = B[D[1]]
          a = i(Q)
          p = not a
          Z = p
          _pc = 2420
        elseif _pc == 2196 then
          return
        elseif _pc == 2420 then
          O = H
          E = Z
          _pc = 553
        elseif _pc == 2666 then
          H = "World2"
          Z = b[H]
          E = Z
          _pc = 415
        elseif _pc == 3003 then
          _pc = 1394
        elseif _pc == 3329 then
          H = B[D[2]]
          p = "Remotes"
          Z = H[p]
          p = "1"
          H = "CommF_"
          O = Z[H]
          Z = "InvokeServer"
          H = "LegendarySwordDealer"
          Z = O[Z]
          Z = Z(O, H, p)
          Z = "wait"
          O = b[Z]
          H = .2
          Z = O(H)
          _pc = 736
        end
      end
    end
  end
end

_FNS[272] = function(w, D)
  local E, H, O, Z, a, i, p
  local _pc = 1177
  while _pc do
    if _pc == 668 then
      H = "World2"
      Z = b[H]
      E = Z
      _pc = 1290
    elseif _pc == 1045 then
      return
    elseif _pc == 1177 then
      p = "_G"
      H = b[p]
      p = "NpcLegendarySword"
      Z = H[p]
      E = Z
      if Z then _pc = 668 else _pc = 1290 end
    elseif _pc == 1290 then
      if E then _pc = 3051 else _pc = 1045 end
    elseif _pc == 1992 then
      O = B[D[1]]
      a = "v"
      i = b[a]
      a = "HumanoidRootPart"
      p = i[a]
      i = "CFrame"
      H = p[i]
      Z = O(H)
      _pc = 2286
    elseif _pc == 2286 then
      _pc = 1045
    elseif _pc == 3051 then
      H = "Legendary Sword Dealer"
      Z = {H}
      E = "GetNpc"
      O = b[E]
      E = O(Z)
      Z = "v"
      O = "v"
      b[O] = E
      O = b[Z]
      if O then _pc = 1992 else _pc = 2286 end
    end
  end
end

_FNS[273] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 1948
  while _pc do
    if _pc < 1584 then
      if _pc < 888 then
        if _pc < 362 then
          if _pc < 258 then
            if _pc == 23 then
              if i then _pc = 2007 else _pc = 421 end
            elseif _pc == 75 then
              _pc = 323
            elseif _pc == 76 then
              Q = "task"
              f = "v"
              a = b[Q]
              Q = "wait"
              O = a[Q]
              Q = .2
              a = O(Q)
              a = "KillMobAlive"
              n = "_G"
              O = b[a]
              Q = b[f]
              u = b[n]
              n = "Auto_Rainbow_Haki"
              J = "v"
              f = u[n]
              a = O(Q, f)
              n = b[J]
              J = "Humanoid"
              u = n[J]
              n = "Health"
              f = u[n]
              u = 0
              Q = f<=u
              a = Q
              if Q then _pc = 1316 else _pc = 1724 end
            elseif _pc == 82 then
              f = _C(309, {})
              a = "Hop"
              Q = 3
              O = b[a]
              a = O(Q, f)
              _pc = 3095
            elseif _pc == 198 then
              Q = O
              J = "v"
              n = b[J]
              J = "Parent"
              u = n[J]
              f = not u
              a = f
              if f then _pc = 1009 else _pc = 3376 end
            end
          else
            if _pc == 258 then
              J = "Hydra Leader"
              n = "CheckHasQuest"
              u = b[n]
              Q = O
              n = u(J)
              f = not n
              a = f
              if f then _pc = 2677 else _pc = 524 end
            elseif _pc == 268 then
              if H then _pc = 864 else _pc = 323 end
            elseif _pc == 296 then
              _pc = 932
            elseif _pc == 323 then
              p = "task"
              H = b[p]
              p = "wait"
              O = H[p]
              p = .2
              i = "v"
              Q = "_G"
              H = O(p)
              f = "v"
              H = "KillMobAlive"
              O = b[H]
              p = b[i]
              a = b[Q]
              Q = "Auto_Rainbow_Haki"
              i = a[Q]
              H = O(p, i)
              Q = b[f]
              f = "Humanoid"
              a = Q[f]
              Q = "Health"
              i = a[Q]
              a = 0
              p = i<=a
              H = p
              if p then _pc = 268 else _pc = 934 end
            elseif _pc == 346 then
              if Z then _pc = 3390 else _pc = 2184 end
            end
          end
        else
          if _pc < 619 then
            if _pc == 362 then
              _pc = 932
            elseif _pc == 417 then
              _pc = 76
            elseif _pc == 421 then
              a = "task"
              i = b[a]
              u = "_G"
              a = "wait"
              O = i[a]
              Q = "v"
              a = .2
              i = O(a)
              i = "KillMobAlive"
              O = b[i]
              a = b[Q]
              f = b[u]
              n = "v"
              u = "Auto_Rainbow_Haki"
              Q = f[u]
              i = O(a, Q)
              u = b[n]
              n = "Humanoid"
              f = u[n]
              u = "Health"
              Q = f[u]
              f = 0
              a = Q<=f
              i = a
              if a then _pc = 23 else _pc = 198 end
            elseif _pc == 509 then
              _pc = 421
            elseif _pc == 524 then
              J = "_G"
              n = b[J]
              J = "Auto_Rainbow_Haki"
              u = n[J]
              f = not u
              a = f
              _pc = 2677
            end
          else
            if _pc == 619 then
              Z = "Hop"
              O = b[Z]
              Z = O()
              _pc = 362
            elseif _pc == 637 then
              n = "v"
              a = O
              u = b[n]
              n = "Parent"
              f = u[n]
              Q = not f
              i = Q
              if Q then _pc = 3426 else _pc = 3071 end
            elseif _pc == 667 then
              _pc = 932
            elseif _pc == 790 then
              _pc = 1123
            elseif _pc == 864 then
              _pc = 3148
            end
          end
        end
      else
        if _pc < 1064 then
          if _pc < 964 then
            if _pc == 888 then
              Z = "GetMobAlive"
              p = "Hydra Leader"
              O = b[Z]
              H = {p}
              Z = O(H)
              O = "v"
              b[O] = Z
              H = "v"
              O = b[H]
              if O then _pc = 75 else _pc = 964 end
            elseif _pc == 923 then
              n = "_G"
              u = b[n]
              n = "Auto_Rainbow_Haki"
              f = u[n]
              Q = not f
              i = Q
              _pc = 2904
            elseif _pc == 932 then
              _pc = 2711
            elseif _pc == 934 then
              u = "v"
              f = b[u]
              i = O
              u = "Parent"
              Q = f[u]
              a = not Q
              p = a
              if a then _pc = 2308 else _pc = 258 end
            elseif _pc == 950 then
              O = n
              Q = u
              _pc = 2340
            end
          else
            if _pc == 964 then
              H = "Hop"
              O = b[H]
              H = O()
              _pc = 3148
            elseif _pc == 973 then
              O = B[D[2]]
              u = "CFrame"
              h = 930.66723632813
              n = 930.66723632813
              z = -8759.7724609375
              f = b[u]
              u = "new"
              Q = f[u]
              J = -8759.7724609375
              u = -11891
              f = {Q(u, n, J)}
              J = "CFrame"
              a = O(K(f))
              n = b[J]
              J = "new"
              u = n[J]
              J = -11891
              n = u(J, h, z)
              u = "Position"
              f = n[u]
              n = B[D[3]]
              J = "Position"
              u = n[J]
              Q = f-u
              f = "Magnitude"
              a = Q[f]
              Q = 5
              O = a<=Q
              if O then _pc = 1138 else _pc = 296 end
            elseif _pc == 1009 then
              i = a
              O = Q
              _pc = 23
            elseif _pc == 1037 then
              p = "GetMobAlive"
              O = b[p]
              a = "Captain Elephant"
              i = {a}
              p = O(i)
              O = "v"
              i = "v"
              b[O] = p
              O = b[i]
              if O then _pc = 509 else _pc = 2726 end
            elseif _pc == 1056 then
              _pc = 667
            end
          end
        else
          if _pc < 1389 then
            if _pc == 1064 then
              _pc = 2184
            elseif _pc == 1123 then
              return
            elseif _pc == 1128 then
              Z = "CheckHasQuest"
              O = b[Z]
              H = "Hydra Leader"
              Z = O(H)
              if Z then _pc = 888 else _pc = 1436 end
            elseif _pc == 1138 then
              f = "Remotes"
              Q = B[D[1]]
              a = Q[f]
              Q = "CommF_"
              O = a[Q]
              a = "InvokeServer"
              f = "Bet"
              a = O[a]
              Q = "HornedMan"
              a = a(O, Q, f)
              a = "wait"
              O = b[a]
              Q = 1
              a = O(Q)
              _pc = 296
            elseif _pc == 1316 then
              if a then _pc = 1056 else _pc = 76 end
            end
          else
            if _pc == 1389 then
              _pc = 932
            elseif _pc == 1436 then
              p = "Kilo Admiral"
              H = "CheckHasQuest"
              O = b[H]
              H = O(p)
              if H then _pc = 2856 else _pc = 2009 end
            elseif _pc == 1456 then
              N = "_G"
              z = b[N]
              N = "Auto_Rainbow_Haki"
              h = z[N]
              J = not h
              u = J
              _pc = 950
            elseif _pc == 1509 then
              if p then _pc = 2804 else _pc = 1706 end
            elseif _pc == 1533 then
              z = "CheckHasQuest"
              n = O
              h = b[z]
              N = "Beautiful Pirate"
              z = h(N)
              J = not z
              u = J
              if J then _pc = 950 else _pc = 1456 end
            end
          end
        end
      end
    else
      if _pc < 2671 then
        if _pc < 1948 then
          if _pc < 1724 then
            if _pc == 1584 then
              p = O
              f = "v"
              Q = b[f]
              f = "Parent"
              a = Q[f]
              i = not a
              H = i
              if i then _pc = 2837 else _pc = 2642 end
            elseif _pc == 1621 then
              f = "Remotes"
              Q = B[D[1]]
              a = Q[f]
              Q = "CommF_"
              O = a[Q]
              a = "InvokeServer"
              Q = "TravelZou"
              a = O[a]
              a = a(O, Q)
              Q = 1
              a = "wait"
              O = b[a]
              a = O(Q)
              _pc = 2711
            elseif _pc == 1623 then
              i = "CheckHasQuest"
              a = "Beautiful Pirate"
              O = b[i]
              i = O(a)
              if i then _pc = 3201 else _pc = 973 end
            elseif _pc == 1646 then
              Q = "Notifier"
              J = "Done Haki Rainbow"
              z = 10
              N = "Icon"
              a = b[Q]
              h = "Duration"
              f = "Title"
              j = "rbxassetid://89532376213199"
              Q = "new"
              u = "Notification"
              n = "Content"
              O = a[Q]
              Q = {[f]=u;[n]=J, [h]=z, [N]=j}
              a = O(Q)
              Q = 1
              a = "wait"
              O = b[a]
              a = O(Q)
              Q = false
              a = "_G"
              O = b[a]
              a = "Auto_Rainbow_Haki"
              O[a] = Q
              _pc = 790
            elseif _pc == 1706 then
              i = "task"
              a = "v"
              f = "_G"
              p = b[i]
              i = "wait"
              O = p[i]
              i = .2
              p = O(i)
              p = "KillMobAlive"
              O = b[p]
              i = b[a]
              Q = b[f]
              f = "Auto_Rainbow_Haki"
              u = "v"
              a = Q[f]
              p = O(i, a)
              f = b[u]
              u = "Humanoid"
              Q = f[u]
              f = "Health"
              a = Q[f]
              Q = 0
              i = a<=Q
              p = i
              if i then _pc = 1509 else _pc = 637 end
            end
          else
            if _pc == 1724 then
              f = O
              h = "v"
              J = b[h]
              h = "Parent"
              n = J[h]
              u = not n
              Q = u
              if u then _pc = 2340 else _pc = 1533 end
            elseif _pc == 1770 then
              a = f
              O = u
              _pc = 1009
            elseif _pc == 1782 then
              p = "Hop"
              O = b[p]
              p = O()
              _pc = 1389
            elseif _pc == 1814 then
              _pc = 1706
            elseif _pc == 1842 then
              u = "GetMobAlive"
              f = b[u]
              J = "Beautiful Pirate"
              n = {J}
              u = f(n)
              Q = not u
              a = Q
              _pc = 2826
            end
          end
        else
          if _pc < 2308 then
            if _pc == 1948 then
              Z = "_G"
              E = b[Z]
              Z = "Auto_Rainbow_Haki"
              O = E[Z]
              if O then _pc = 3158 else _pc = 1123 end
            elseif _pc == 1959 then
              E = "World3"
              O = b[E]
              if O then _pc = 2935 else _pc = 1621 end
            elseif _pc == 2007 then
              _pc = 2567
            elseif _pc == 2009 then
              i = "Captain Elephant"
              p = "CheckHasQuest"
              O = b[p]
              p = O(i)
              if p then _pc = 1037 else _pc = 1623 end
            elseif _pc == 2184 then
              H = "task"
              Z = b[H]
              H = "wait"
              O = Z[H]
              p = "v"
              H = .2
              Z = O(H)
              Z = "KillMobAlive"
              O = b[Z]
              H = b[p]
              a = "_G"
              Q = "v"
              i = b[a]
              a = "Auto_Rainbow_Haki"
              p = i[a]
              Z = O(H, p)
              a = b[Q]
              Q = "Humanoid"
              i = a[Q]
              a = "Health"
              p = i[a]
              i = 0
              H = p<=i
              Z = H
              if H then _pc = 346 else _pc = 1584 end
            end
          else
            if _pc == 2308 then
              O = i
              H = p
              _pc = 268
            elseif _pc == 2340 then
              O = f
              a = Q
              _pc = 1316
            elseif _pc == 2567 then
              _pc = 932
            elseif _pc == 2570 then
              N = 50.118114471436
              u = "CFrame"
              O = B[D[2]]
              n = 50.118114471436
              j = -122.81352996826
              f = b[u]
              J = -122.81352996826
              z = "CFrame"
              u = "new"
              Q = f[u]
              u = 5541.279296875
              f = {Q(u, n, J)}
              a = O(K(f))
              h = b[z]
              z = "new"
              J = h[z]
              z = 5541.279296875
              h = J(z, N, j)
              J = "Position"
              n = h[J]
              z = "Position"
              h = B[D[3]]
              J = h[z]
              u = n-J
              n = "Magnitude"
              f = u[n]
              u = 15
              Q = f<=u
              a = Q
              if Q then _pc = 1842 else _pc = 2826 end
            elseif _pc == 2642 then
              n = "Stone"
              a = O
              u = "CheckHasQuest"
              f = b[u]
              u = f(n)
              Q = not u
              i = Q
              if Q then _pc = 2904 else _pc = 923 end
            end
          end
        end
      else
        if _pc < 2904 then
          if _pc < 2793 then
            if _pc == 2671 then
              H = "Stone"
              E = "GetMobAlive"
              Z = {H}
              O = b[E]
              E = O(Z)
              Z = "v"
              O = "v"
              b[O] = E
              O = b[Z]
              if O then _pc = 1064 else _pc = 619 end
            elseif _pc == 2677 then
              O = Q
              p = a
              _pc = 2308
            elseif _pc == 2699 then
              z = "_G"
              h = b[z]
              z = "Auto_Rainbow_Haki"
              J = h[z]
              n = not J
              f = n
              _pc = 1770
            elseif _pc == 2711 then
              _pc = 790
            elseif _pc == 2726 then
              i = "Hop"
              O = b[i]
              i = O()
              _pc = 2567
            end
          else
            if _pc == 2793 then
              i = Q
              O = f
              _pc = 3426
            elseif _pc == 2804 then
              _pc = 1389
            elseif _pc == 2826 then
              if a then _pc = 82 else _pc = 3095 end
            elseif _pc == 2837 then
              Z = H
              O = p
              _pc = 346
            elseif _pc == 2856 then
              H = "GetMobAlive"
              i = "Kilo Admiral"
              p = {i}
              O = b[H]
              H = O(p)
              p = "v"
              O = "v"
              b[O] = H
              O = b[p]
              if O then _pc = 1814 else _pc = 1782 end
            end
          end
        else
          if _pc < 3148 then
            if _pc == 2904 then
              O = a
              H = i
              _pc = 2837
            elseif _pc == 2933 then
              h = "_G"
              J = b[h]
              h = "Auto_Rainbow_Haki"
              n = J[h]
              u = not n
              Q = u
              _pc = 2793
            elseif _pc == 2935 then
              E = "CheckHasQuest"
              Z = "Stone"
              O = b[E]
              E = O(Z)
              if E then _pc = 2671 else _pc = 1128 end
            elseif _pc == 3071 then
              J = "CheckHasQuest"
              f = O
              n = b[J]
              h = "Kilo Admiral"
              J = n(h)
              u = not J
              Q = u
              if u then _pc = 2793 else _pc = 2933 end
            elseif _pc == 3095 then
              _pc = 667
            end
          else
            if _pc == 3148 then
              _pc = 932
            elseif _pc == 3158 then
              p = "Remotes"
              H = B[D[1]]
              Z = H[p]
              p = "Bet"
              H = "CommF_"
              E = Z[H]
              H = "HornedMan"
              Z = "InvokeServer"
              Z = E[Z]
              Z = Z(E, H, p)
              E = 1
              O = Z~=E
              if O then _pc = 1959 else _pc = 1646 end
            elseif _pc == 3201 then
              i = "GetMobAlive"
              Q = "Beautiful Pirate"
              a = {Q}
              O = b[i]
              i = O(a)
              O = "v"
              a = "v"
              b[O] = i
              O = b[a]
              if O then _pc = 417 else _pc = 2570 end
            elseif _pc == 3376 then
              z = "Captain Elephant"
              h = "CheckHasQuest"
              u = O
              J = b[h]
              h = J(z)
              n = not h
              f = n
              if n then _pc = 1770 else _pc = 2699 end
            elseif _pc == 3390 then
              _pc = 362
            elseif _pc == 3426 then
              O = a
              p = i
              _pc = 1509
            end
          end
        end
      end
    end
  end
end

_FNS[274] = function(w, D)
  local E, H, O, Z, a, i, p
  local _pc = 2190
  while _pc do
    if _pc == 920 then
      _pc = 1596
    elseif _pc == 1352 then
      Z = "_G"
      E = b[Z]
      Z = "Random_Auto"
      O = E[Z]
      if O then _pc = 3333 else _pc = 920 end
    elseif _pc == 1596 then
      E = "wait"
      Z = 1
      O = b[E]
      E = O(Z)
      if E then _pc = 1352 else _pc = 2337 end
    elseif _pc == 2190 then
      _pc = 1596
    elseif _pc == 2337 then
      return
    elseif _pc == 3333 then
      H = "Modules"
      p = "Purchase"
      Z = B[D[1]]
      E = Z[H]
      i = "BoxName"
      Z = "Net"
      a = "ZiolesGacha"
      O = E[Z]
      H = "Context"
      E = "FindFirstChild"
      Z = "RF/GachaNetworkRF"
      E = O[E]
      E = E(O, Z)
      Z = {[H]=p, [i]=a}
      O = "InvokeServer"
      O = E[O]
      O = O(E, Z)
      Z = 3
      E = "wait"
      O = b[E]
      E = O(Z)
      _pc = 920
    end
  end
end

_FNS[275] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 3154
  while _pc do
    if _pc == 616 then
      E = "firesignal"
      O = b[E]
      Q = B[D[1]]
      f = "SpinnerWindow"
      a = Q[f]
      Q = "AboveSpinner"
      i = a[Q]
      a = "Navigation"
      p = i[a]
      i = "CloseButton"
      H = p[i]
      p = "Activated"
      Z = H[p]
      E = O(Z)
      _pc = 2162
    elseif _pc == 824 then
      Z = "SpinnerWindow"
      E = "FindFirstChild"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z)
      if E then _pc = 616 else _pc = 2162 end
    elseif _pc == 2162 then
      _pc = 3122
    elseif _pc == 3122 then
      return
    elseif _pc == 3154 then
      Z = "_G"
      E = b[Z]
      Z = "CloseFruitsRandom"
      O = E[Z]
      if O then _pc = 824 else _pc = 3122 end
    end
  end
end

_FNS[276] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 512
  while _pc do
    if _pc < 2074 then
      if _pc == 108 then
        E = "Disconnect"
        O = B[D[3]]
        E = O[E]
        E = E(O)
        _pc = 1540
      elseif _pc == 173 then
        E = "Destroy"
        O = B[D[1]]
        E = O[E]
        E = E(O)
        O = B[D[3]]
        if O then _pc = 777 else _pc = 541 end
      elseif _pc == 242 then
        E = {}
        Z = nil
        return K(E)
      elseif _pc == 512 then
        i = "_G"
        p = b[i]
        i = "EspFruits"
        H = p[i]
        Z = not H
        E = Z
        if Z then _pc = 2217 else _pc = 2428 end
      elseif _pc == 541 then
        return
      elseif _pc == 777 then
        E = "Disconnect"
        O = B[D[3]]
        E = O[E]
        E = E(O)
        _pc = 541
      elseif _pc == 1540 then
        _pc = 242
      elseif _pc == 1836 then
        E = "FindFirstChild"
        Z = "Handle"
        O = B[D[5]]
        E = O[E]
        E = E(O, Z)
        Z = E
        if Z then _pc = 2074 else _pc = 2649 end
      end
    else
      if _pc == 2074 then
        i = "Position"
        p = B[D[4]]
        H = p[i]
        i = "Position"
        p = Z[i]
        E = H-p
        a = "string"
        H = "Magnitude"
        O = E[H]
        H = O
        E = "Text"
        O = B[D[6]]
        i = b[a]
        a = "format"
        u = "Name"
        p = i[a]
        a = "%s\n%.1f m"
        f = B[D[5]]
        Q = f[u]
        i = p(a, Q, H)
        O[E] = i
        H = nil
        _pc = 242
      elseif _pc == 2217 then
        if E then _pc = 173 else _pc = 3275 end
      elseif _pc == 2360 then
        O = H
        E = Z
        _pc = 2217
      elseif _pc == 2428 then
        H = O
        a = B[D[1]]
        Q = "Parent"
        i = a[Q]
        p = not i
        Z = p
        if p then _pc = 2360 else _pc = 2445 end
      elseif _pc == 2445 then
        Q = B[D[2]]
        f = "LocalPlayer"
        a = Q[f]
        Q = "Character"
        i = a[Q]
        p = not i
        Z = p
        _pc = 2360
      elseif _pc == 2649 then
        E = "Destroy"
        O = B[D[1]]
        E = O[E]
        E = E(O)
        O = B[D[3]]
        if O then _pc = 108 else _pc = 1540 end
      elseif _pc == 2941 then
        return
      elseif _pc == 3275 then
        E = B[D[4]]
        O = not E
        if O then _pc = 2941 else _pc = 1836 end
      end
    end
  end
end

_FNS[277] = function(w, D)
  local A, E, G, H, J, N, O, Q, W, Z, a, d, f, g, h, i, j, n, p, u, y, z
  local _pc = 1105
  while _pc do
    if _pc < 1022 then
      if _pc < 630 then
        if _pc < 354 then
          if _pc == 112 then
            y = "FoundPad"
            p = B[D[2]]
            f = b[y]
            y = "Pad"
            Q = f[y]
            f = "CFrame"
            a = Q[f]
            i = p(a)
            A = "FoundPad"
            y = b[A]
            A = "Pad"
            f = y[A]
            A = "Position"
            y = "Position"
            Q = f[y]
            y = B[D[1]]
            f = y[A]
            a = Q-f
            Q = "Magnitude"
            i = a[Q]
            a = 8
            p = i<=a
            if p then _pc = 2849 else _pc = 3337 end
          elseif _pc == 113 then
            a = "FoundPad"
            y = "_G"
            i = b[a]
            a = "DungeonSettingsChanged"
            p = i[a]
            a = "Difficulty"
            i = "FireServer"
            f = b[y]
            y = "DifficultyDungeon"
            Q = f[y]
            i = p[i]
            i = i(p, a, Q)
            i = "wait"
            a = 1
            p = b[i]
            i = p(a)
            _pc = 2023
          elseif _pc == 270 then
            return
          elseif _pc == 337 then
            p = "workspace"
            H = b[p]
            p = "GetAttribute"
            p = H[p]
            i = "IsDungeonHub"
            p = p(H, i)
            H = true
            Z = p==H
            E = Z
            _pc = 981
          end
        else
          if _pc == 354 then
            p = nil
            _pc = 1416
          elseif _pc == 472 then
            O = J
            if u then _pc = 680 else _pc = 354 end
          elseif _pc == 556 then
            h = "DungeonTeleported"
            J = b[h]
            p = nil
            h = "FoundPad"
            b[h] = J
            N = "_G"
            z = b[N]
            N = "MiniumDungeon"
            h = z[N]
            z = "PlayerInPad"
            b[z] = h
            _pc = 823
          elseif _pc == 591 then
            _pc = 354
          elseif _pc == 612 then
            n = "GetPadJoin"
            u = b[n]
            p = i
            h = "DUNGEON_TELEPORTER"
            n = "FindFirstChild"
            n = u[n]
            J = h..p
            n = n(u, J)
            u = "DungeonTeleported"
            J = O
            b[u] = n
            z = "DungeonTeleported"
            h = b[z]
            u = h
            if h then _pc = 3214 else _pc = 472 end
          end
        end
      else
        if _pc < 935 then
          if _pc == 630 then
            O = z
            u = h
            _pc = 472
          elseif _pc == 680 then
            j = "DungeonTeleported"
            N = b[j]
            j = "Pad"
            z = N[j]
            N = "TeleporterBillboard"
            h = z[N]
            z = "Status"
            j = "GetTextPad"
            J = h[z]
            h = "Text"
            u = J[h]
            J = "GetTextPad"
            b[J] = u
            N = b[j]
            j = "Teleport cancelled"
            z = N==j
            J = z
            h = O
            if z then _pc = 938 else _pc = 935 end
          elseif _pc == 779 then
            g = "match"
            W = "(%d+)%/(%d+)"
            y = "maxplayer"
            A = "playernow"
            N = "GetTextPad"
            G = "playernow"
            z = b[N]
            g = z[g]
            g = {g(z, W)}
            z = "playernow"
            N = g[1]
            b[z] = N
            W = "tonumber"
            j = g[2]
            z = "maxplayer"
            b[z] = j
            z = b[W]
            g = b[G]
            W = z(g)
            g = "tonumber"
            z = b[g]
            G = b[y]
            g = z(G)
            z = "playernow"
            G = O
            b[z] = W
            z = "maxplayer"
            b[z] = g
            y = b[A]
            z = y
            if y then _pc = 995 else _pc = 2702 end
          elseif _pc == 823 then
            i = "FoundPad"
            p = b[i]
            if p then _pc = 112 else _pc = 2814 end
          elseif _pc == 869 then
            H = "GetMapSimulation"
            Z = b[H]
            H = "Pads"
            O = Z[H]
            i = 3
            p = "PlayerInPad"
            Z = "GetPadJoin"
            b[Z] = O
            H = "FoundPad"
            Z = nil
            a = i
            b[H] = Z
            H = nil
            i = 1
            b[p] = H
            p = 1
            Q = i
            i = 0
            f = Q<i
            i = p-Q
            _pc = 1416
          end
        else
          if _pc == 935 then
            N = "GetTextPad"
            j = "Teleporting in"
            z = b[N]
            N = "match"
            N = z[N]
            N = N(z, j)
            J = N
            _pc = 938
          elseif _pc == 938 then
            O = h
            if J then _pc = 556 else _pc = 779 end
          elseif _pc == 957 then
            G = "DungeonTeleported"
            j = O
            g = b[G]
            G = "Pad"
            W = g[G]
            g = "FindFirstChild"
            g = W[g]
            G = "TeleporterBillboard"
            g = g(W, G)
            N = g
            if g then _pc = 1395 else _pc = 1753 end
          elseif _pc == 981 then
            if E then _pc = 1022 else _pc = 2429 end
          elseif _pc == 995 then
            A = "maxplayer"
            y = b[A]
            z = y
            _pc = 2702
          end
        end
      end
    else
      if _pc < 2429 then
        if _pc < 1753 then
          if _pc == 1022 then
            E = B[D[1]]
            O = not E
            if O then _pc = 2442 else _pc = 3208 end
          elseif _pc == 1105 then
            p = "_G"
            H = b[p]
            p = "StartDungeon"
            Z = H[p]
            E = Z
            if Z then _pc = 337 else _pc = 981 end
          elseif _pc == 1395 then
            y = "DungeonTeleported"
            G = b[y]
            y = "Pad"
            g = G[y]
            G = "TeleporterBillboard"
            W = g[G]
            g = "FindFirstChild"
            g = W[g]
            G = "Status"
            g = g(W, G)
            N = g
            _pc = 1753
          elseif _pc == 1416 then
            i = i+Q
            u = not f
            p = i<=a
            p = u and p
            u = i>=a
            u = f and u
            p = u or p
            if p then _pc = 612 else _pc = 823 end
          end
        else
          if _pc == 1753 then
            O = j
            h = N
            _pc = 630
          elseif _pc == 2023 then
            _pc = 3337
          elseif _pc == 2060 then
            _pc = 591
          elseif _pc == 2219 then
            a = "FoundPad"
            i = b[a]
            a = "DungeonSettingsChanged"
            p = i[a]
            i = "FireServer"
            i = p[i]
            a = "Start"
            i = i(p, a)
            a = 1
            i = "wait"
            p = b[i]
            i = p(a)
            _pc = 2023
          elseif _pc == 2426 then
            _pc = 2429
          end
        end
      else
        if _pc < 3208 then
          if _pc == 2429 then
            return
          elseif _pc == 2442 then
            return
          elseif _pc == 2702 then
            O = G
            if z then _pc = 3284 else _pc = 591 end
          elseif _pc == 2814 then
            f = "CFrame"
            p = B[D[2]]
            Q = b[f]
            y = 253.82789611816
            f = "new"
            a = Q[f]
            A = -330.17074584961
            f = -363.97525024414
            Q = {a(f, y, A)}
            i = p(K(Q))
            _pc = 2426
          elseif _pc == 2849 then
            f = "_G"
            a = "PlayerInPad"
            i = b[a]
            Q = b[f]
            f = "MiniumDungeon"
            a = Q[f]
            p = i>=a
            if p then _pc = 2219 else _pc = 113 end
          end
        else
          if _pc == 3208 then
            Z = "workspace"
            E = b[Z]
            Z = "Map"
            O = E[Z]
            Z = "Simulation Hub"
            H = "GetMapSimulation"
            E = "FindFirstChild"
            E = O[E]
            E = E(O, Z)
            O = "GetMapSimulation"
            b[O] = E
            Z = b[H]
            O = not Z
            if O then _pc = 270 else _pc = 869 end
          elseif _pc == 3214 then
            z = O
            j = "DungeonTeleported"
            W = "Pad"
            N = b[j]
            j = "FindFirstChild"
            j = N[j]
            j = j(N, W)
            h = j
            if j then _pc = 957 else _pc = 630 end
          elseif _pc == 3284 then
            y = "playernow"
            G = b[y]
            d = "_G"
            A = b[d]
            d = "MiniumDungeon"
            y = A[d]
            z = G>=y
            if z then _pc = 3327 else _pc = 2060 end
          elseif _pc == 3327 then
            y = "playernow"
            G = "DungeonTeleported"
            z = b[G]
            G = "FoundPad"
            b[G] = z
            G = b[y]
            p = nil
            y = "PlayerInPad"
            b[y] = G
            _pc = 823
          elseif _pc == 3337 then
            _pc = 2426
          end
        end
      end
    end
  end
end

_FNS[278] = function(w, D)
  local A, E, G, H, J, N, O, Q, W, Z, a, f, g, h, i, j, n, p, u, y, z
  local _pc = 2959
  while _pc do
    if _pc < 2010 then
      if _pc < 768 then
        if _pc == 257 then
          n, h = f(u, n)
          if n then _pc = 2218 else _pc = 549 end
        elseif _pc == 304 then
          H, a = p(Z, H)
          if H then _pc = 942 else _pc = 2336 end
        elseif _pc == 528 then
          g = "GetFrame2"
          W = b[g]
          g = "DisplayName"
          j = W[g]
          W = "Text"
          z = j[W]
          j = "GetText"
          b[j] = z
          W = "GetText"
          j = b[W]
          if j then _pc = 3026 else _pc = 2010 end
        elseif _pc == 549 then
          i = nil
          a = nil
          _pc = 304
        elseif _pc == 689 then
          g = "firesignal"
          j = b[g]
          A = "GetFrame2"
          y = b[A]
          A = "Activated"
          G = y[A]
          g = j(G)
          g = "wait"
          G = .3
          j = b[g]
          g = j(G)
          _pc = 2662
        end
      else
        if _pc == 768 then
          J = nil
          h = nil
          _pc = 257
        elseif _pc == 885 then
          return
        elseif _pc == 942 then
          f = "string"
          i = H
          Q = b[f]
          f = "lower"
          O = Q[f]
          Q = O(a)
          a = Q
          f = "ipairs"
          O = b[f]
          J = B[D[1]]
          z = "GetChildren"
          z = J[z]
          h = {z(J)}
          J = {O(K(h))}
          u = J[2]
          f = J[1]
          n = J[3]
          _pc = 257
        elseif _pc == 1047 then
          if E then _pc = 885 else _pc = 3236 end
        elseif _pc == 1190 then
          Q = "_G"
          p = "type"
          H = b[p]
          a = b[Q]
          Q = "SelectBuff"
          i = a[Q]
          p = H(i)
          H = "table"
          Z = p~=H
          E = Z
          if Z then _pc = 1047 else _pc = 1619 end
        elseif _pc == 1619 then
          a = "_G"
          i = b[a]
          a = "SelectBuff"
          p = i[a]
          H = #p
          p = 0
          Z = H==p
          E = Z
          _pc = 1047
        end
      end
    else
      if _pc < 2938 then
        if _pc == 2010 then
          _pc = 2220
        elseif _pc == 2218 then
          O = "FindFirstChild"
          z = "1"
          N = "GetFrame1"
          O = h[O]
          O = O(h, z)
          z = "GetFrame1"
          b[z] = O
          J = n
          z = b[N]
          if z then _pc = 2938 else _pc = 768 end
        elseif _pc == 2220 then
          _pc = 768
        elseif _pc == 2336 then
          _pc = 3365
        elseif _pc == 2504 then
          G = "DisplayName"
          g = "GetFrame2"
          W = b[g]
          g = "FindFirstChild"
          g = W[g]
          g = g(W, G)
          z = g
          _pc = 3187
        elseif _pc == 2662 then
          _pc = 2010
        end
      else
        if _pc == 2938 then
          j = "2"
          N = "GetFrame1"
          z = b[N]
          N = "FindFirstChild"
          N = z[N]
          N = N(z, j)
          j = O
          g = "GetFrame2"
          z = "GetFrame2"
          b[z] = N
          W = b[g]
          z = W
          if W then _pc = 2504 else _pc = 3187 end
        elseif _pc == 2959 then
          Z = "_G"
          E = b[Z]
          Z = "ChangeBuff"
          O = E[Z]
          if O then _pc = 1190 else _pc = 3365 end
        elseif _pc == 3026 then
          g = "string"
          y = "GetText"
          W = b[g]
          g = "lower"
          j = W[g]
          G = "GetText"
          g = b[G]
          W = j(g)
          G = "string"
          j = "GetText"
          b[j] = W
          g = b[G]
          G = "find"
          j = g[G]
          G = b[y]
          g = j(G, a)
          if g then _pc = 689 else _pc = 2662 end
        elseif _pc == 3187 then
          O = j
          if z then _pc = 528 else _pc = 2220 end
        elseif _pc == 3236 then
          E = "ipairs"
          a = "_G"
          O = b[E]
          i = b[a]
          a = "SelectBuff"
          p = i[a]
          i = {O(p)}
          Z = i[2]
          E = i[1]
          H = i[3]
          p = E
          _pc = 304
        elseif _pc == 3365 then
          return
        end
      end
    end
  end
end

_FNS[279] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2208
  while _pc do
    if _pc < 1443 then
      if _pc < 598 then
        if _pc < 97 then
          if _pc == 53 then
            O = B[D[3]]
            n = "BeforeFloor"
            u = b[n]
            n = "ExitTeleporter"
            f = u[n]
            u = "Root"
            Q = f[u]
            f = "CFrame"
            a = Q[f]
            i = O(a)
            _pc = 344
          elseif _pc == 57 then
            h = "CheckDestroy"
            a = "task"
            i = b[a]
            a = "wait"
            O = i[a]
            Q = "CheckDestroy"
            u = "_G"
            a = .1
            i = O(a)
            i = "KillMobAlive"
            O = b[i]
            a = b[Q]
            f = b[u]
            u = "FarmDungeon"
            Q = f[u]
            i = O(a, Q)
            J = b[h]
            h = "HumanoidRootPart"
            n = J[h]
            h = "Position"
            J = "Position"
            u = n[J]
            J = B[D[1]]
            n = J[h]
            f = u-n
            u = "Magnitude"
            Q = f[u]
            f = 600
            a = Q>f
            i = a
            if a then _pc = 1617 else _pc = 597 end
          elseif _pc == 74 then
            J = "GetFloor"
            n = b[J]
            J = "EntranceTeleporter"
            u = n[J]
            n = "Root"
            f = u[n]
            u = "Position"
            Q = f[u]
            u = B[D[1]]
            n = "Position"
            f = u[n]
            a = Q-f
            Q = "Magnitude"
            i = a[Q]
            a = 90
            O = i<=a
            if O then _pc = 1794 else _pc = 53 end
          elseif _pc == 95 then
            i = "CheckDestroy"
            O = b[i]
            if O then _pc = 702 else _pc = 3004 end
          end
        else
          if _pc == 97 then
            return
          elseif _pc == 146 then
            if i then _pc = 1460 else _pc = 718 end
          elseif _pc == 344 then
            i = "wait"
            O = b[i]
            a = .1
            i = O(a)
            _pc = 2493
          elseif _pc == 562 then
            N = "CheckMobDungeon"
            z = b[N]
            N = "Humanoid"
            u = O
            h = z[N]
            z = "Health"
            J = h[z]
            h = 0
            n = J<=h
            f = n
            if n then _pc = 1517 else _pc = 1888 end
          elseif _pc == 597 then
            Q = O
            h = "CheckDestroy"
            J = b[h]
            h = "Humanoid"
            n = J[h]
            J = "Health"
            u = n[J]
            n = 0
            f = u<=n
            a = f
            if f then _pc = 673 else _pc = 2717 end
          end
        end
      else
        if _pc < 702 then
          if _pc == 598 then
            f = "BeforeFloor"
            Q = b[f]
            a = not Q
            i = a
            _pc = 609
          elseif _pc == 609 then
            if i then _pc = 1595 else _pc = 95 end
          elseif _pc == 622 then
            f = n
            O = J
            _pc = 1517
          elseif _pc == 673 then
            i = a
            O = Q
            _pc = 1617
          end
        else
          if _pc == 702 then
            _pc = 57
          elseif _pc == 718 then
            u = "_G"
            Q = "CheckMobDungeon"
            a = "task"
            i = b[a]
            a = "wait"
            O = i[a]
            a = .1
            i = O(a)
            i = "KillMobAlive"
            O = b[i]
            a = b[Q]
            f = b[u]
            n = "CheckMobDungeon"
            u = "FarmDungeon"
            Q = f[u]
            i = O(a, Q)
            u = b[n]
            n = "HumanoidRootPart"
            f = u[n]
            u = "Position"
            n = "Position"
            Q = f[u]
            u = B[D[1]]
            f = u[n]
            a = Q-f
            Q = "Magnitude"
            i = a[Q]
            a = 50
            O = i<=a
            if O then _pc = 1363 else _pc = 1443 end
          elseif _pc == 941 then
            if E then _pc = 3429 else _pc = 97 end
          elseif _pc == 1357 then
            Q = O
            N = "CheckMobDungeon"
            z = b[N]
            N = "HumanoidRootPart"
            h = z[N]
            z = "Position"
            J = h[z]
            N = "Position"
            z = B[D[1]]
            h = z[N]
            n = J-h
            J = "Magnitude"
            u = n[J]
            n = 600
            f = u>n
            a = f
            if f then _pc = 2203 else _pc = 562 end
          elseif _pc == 1363 then
            O = B[D[2]]
            f = "PropHitboxPlaceholder"
            Q = "Blank Buddy"
            a = {Q;f}
            f = "CheckMobDungeon"
            Q = b[f]
            i = O(a, Q)
            _pc = 1443
          end
        end
      end
    else
      if _pc < 2493 then
        if _pc < 1617 then
          if _pc == 1443 then
            Q = "GetDestroyMob"
            a = b[Q]
            Q = a()
            i = Q
            if Q then _pc = 146 else _pc = 1357 end
          elseif _pc == 1460 then
            _pc = 2493
          elseif _pc == 1517 then
            O = u
            a = f
            _pc = 2203
          elseif _pc == 1595 then
            return
          end
        else
          if _pc == 1617 then
            if i then _pc = 2746 else _pc = 57 end
          elseif _pc == 1794 then
            n = "GetFloor"
            O = B[D[3]]
            u = b[n]
            n = "EntranceTeleporter"
            f = u[n]
            u = "Root"
            Q = f[u]
            f = "CFrame"
            a = Q[f]
            i = O(a)
            _pc = 344
          elseif _pc == 1888 then
            j = "CheckMobDungeon"
            N = b[j]
            j = "Parent"
            J = O
            z = N[j]
            h = not z
            n = h
            if h then _pc = 622 else _pc = 3012 end
          elseif _pc == 2203 then
            O = Q
            i = a
            _pc = 146
          elseif _pc == 2208 then
            p = "_G"
            H = b[p]
            p = "FarmDungeon"
            Z = H[p]
            E = Z
            if Z then _pc = 3022 else _pc = 941 end
          end
        end
      else
        if _pc < 3004 then
          if _pc == 2493 then
            _pc = 97
          elseif _pc == 2717 then
            u = O
            z = "CheckDestroy"
            h = b[z]
            z = "Parent"
            J = h[z]
            n = not J
            f = n
            if n then _pc = 3199 else _pc = 2844 end
          elseif _pc == 2746 then
            _pc = 2493
          elseif _pc == 2844 then
            z = "_G"
            h = b[z]
            z = "FarmDungeon"
            J = h[z]
            n = not J
            f = n
            _pc = 3199
          elseif _pc == 2847 then
            _pc = 718
          end
        else
          if _pc == 3004 then
            i = "CheckMobDungeon"
            O = b[i]
            if O then _pc = 2847 else _pc = 74 end
          elseif _pc == 3012 then
            j = "_G"
            N = b[j]
            j = "FarmDungeon"
            z = N[j]
            h = not z
            n = h
            _pc = 622
          elseif _pc == 3022 then
            p = "workspace"
            H = b[p]
            i = "IsDungeonInstance"
            p = "GetAttribute"
            p = H[p]
            p = p(H, i)
            H = true
            Z = p==H
            E = Z
            _pc = 941
          elseif _pc == 3199 then
            O = u
            a = f
            _pc = 673
          elseif _pc == 3429 then
            E = "GetDestroyMob"
            O = b[E]
            E = O()
            O = "CheckDestroy"
            Z = "GetMobDungeon"
            b[O] = E
            O = b[Z]
            Z = O()
            O = "CheckMobDungeon"
            b[O] = Z
            H = "CheckFloor"
            f = "GetFloor"
            O = b[H]
            i = {O()}
            O = "GetFloor"
            H = i[1]
            p = i[2]
            b[O] = H
            O = "BeforeFloor"
            b[O] = p
            Q = b[f]
            a = not Q
            i = a
            if a then _pc = 609 else _pc = 598 end
          end
        end
      end
    end
  end
end

_FNS[280] = function(w, D)
  local E, H, O, Z, p
  local _pc = 1235
  while _pc do
    if _pc == 604 then
      Z = "_G"
      E = b[Z]
      Z = "BackDungeon"
      O = E[Z]
      if O then _pc = 1991 else _pc = 1539 end
    elseif _pc == 1235 then
      _pc = 1607
    elseif _pc == 1539 then
      _pc = 1607
    elseif _pc == 1607 then
      Z = 1
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 604 else _pc = 1897 end
    elseif _pc == 1897 then
      return
    elseif _pc == 1991 then
      Z = "ReturningToHubShortly"
      O = B[D[1]]
      E = "FindFirstChild"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 2833 else _pc = 2822 end
    elseif _pc == 2822 then
      _pc = 1539
    elseif _pc == 2833 then
      p = "Modules"
      H = "DungeonShared"
      Z = B[D[2]]
      E = Z[H]
      Z = "ReturnToHub"
      O = E[Z]
      E = "FireServer"
      E = O[E]
      E = E(O)
      H = B[D[2]]
      Z = H[p]
      H = "Net"
      E = Z[H]
      Z = "RF/DungeonNPCNetworkFunction"
      O = E[Z]
      H = false
      Z = "TeleportToDungeonHub"
      E = "InvokeServer"
      E = O[E]
      E = E(O, Z, H)
      _pc = 2822
    end
  end
end

_FNS[281] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 1059
  while _pc do
    if _pc == 58 then
      return
    elseif _pc == 267 then
      i = "Simulation Data"
      H = B[D[1]]
      p = H(i)
      H = 200
      Z = p>=H
      E = Z
      _pc = 445
    elseif _pc == 445 then
      if E then _pc = 1767 else _pc = 2353 end
    elseif _pc == 1059 then
      _pc = 1929
    elseif _pc == 1767 then
      p = "ReplicatedStorage"
      H = "game"
      Z = b[H]
      H = "GetService"
      H = Z[H]
      H = H(Z, p)
      Z = "Remotes"
      E = H[Z]
      Z = "AccessoryInteract"
      O = E[Z]
      E = "InvokeServer"
      Z = "d"
      E = O[E]
      E = E(O, Z)
      _pc = 2353
    elseif _pc == 1929 then
      E = "wait"
      Z = 1
      O = b[E]
      E = O(Z)
      if E then _pc = 2899 else _pc = 58 end
    elseif _pc == 2353 then
      _pc = 1929
    elseif _pc == 2899 then
      p = "_G"
      H = b[p]
      p = "RandomTrinket"
      Z = H[p]
      E = Z
      if Z then _pc = 267 else _pc = 445 end
    end
  end
end

_FNS[282] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 692
  while _pc do
    if _pc == 692 then
      Z = "_G"
      E = b[Z]
      Z = "ReconnectDungeon"
      O = E[Z]
      if O then _pc = 3010 else _pc = 1956 end
    elseif _pc == 1956 then
      return
    elseif _pc == 2644 then
      E = "firesignal"
      O = b[E]
      Q = B[D[1]]
      f = "DungeonReconnectionPrompt"
      a = Q[f]
      Q = "Frame"
      i = a[Q]
      a = "4"
      p = i[a]
      i = "3"
      H = p[i]
      p = "Activated"
      Z = H[p]
      E = O(Z)
      _pc = 2722
    elseif _pc == 2722 then
      _pc = 2855
    elseif _pc == 2855 then
      _pc = 1956
    elseif _pc == 3010 then
      Z = "DungeonReconnectionPrompt"
      E = "FindFirstChild"
      O = B[D[1]]
      E = O[E]
      E = E(O, Z)
      if E then _pc = 3257 else _pc = 2855 end
    elseif _pc == 3257 then
      E = B[D[1]]
      Z = "DungeonReconnectionPrompt"
      O = E[Z]
      E = "FindFirstChild"
      Z = "Frame"
      E = O[E]
      E = E(O, Z)
      if E then _pc = 2644 else _pc = 2722 end
    end
  end
end

_FNS[283] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, n, p, u, z
  local _pc = 432
  while _pc do
    if _pc < 1448 then
      if _pc < 432 then
        if _pc < 234 then
          if _pc == 20 then
            O = a
            p = i
            _pc = 199
          elseif _pc == 59 then
            n = "_G"
            u = b[n]
            n = "FarmRaid"
            f = u[n]
            Q = not f
            i = Q
            _pc = 582
          elseif _pc == 119 then
            a = "loading map..."
            i = "CheckTextNotifi"
            p = b[i]
            i = p(a)
            O = not i
            if O then _pc = 1960 else _pc = 234 end
          elseif _pc == 122 then
            O = n
            Q = u
            _pc = 1143
          elseif _pc == 199 then
            if p then _pc = 2954 else _pc = 1776 end
          end
        else
          if _pc == 234 then
            _pc = 3406
          elseif _pc == 243 then
            E = "GetIslandRaid"
            O = b[E]
            H = {O()}
            E = H[1]
            Z = H[2]
            H = E
            if H then _pc = 1221 else _pc = 2115 end
          elseif _pc == 301 then
            f = 4
            Q = Z==f
            i = Q
            a = O
            if Q then _pc = 1217 else _pc = 713 end
          elseif _pc == 333 then
            H = "CheckTextNotifi"
            Z = b[H]
            p = "loading map..."
            H = Z(p)
            E = H
            _pc = 1256
          elseif _pc == 335 then
            _pc = 3406
          elseif _pc == 367 then
            u = "CFrame"
            O = B[D[4]]
            Q = "CFrame"
            a = H[Q]
            f = b[u]
            u = "new"
            Q = f[u]
            n = 60
            u = 0
            J = 0
            f = Q(u, n, J)
            i = a*f
            p = O(i)
            _pc = 335
          end
        end
      else
        if _pc < 1178 then
          if _pc == 432 then
            p = "_G"
            H = b[p]
            p = "FarmRaid"
            Z = H[p]
            E = Z
            if Z then _pc = 1448 else _pc = 3153 end
          elseif _pc == 548 then
            _pc = 1178
          elseif _pc == 582 then
            p = i
            O = a
            _pc = 3171
          elseif _pc == 713 then
            f = 5
            Q = Z==f
            i = Q
            _pc = 1217
          elseif _pc == 832 then
            z = "v"
            a = O
            h = b[z]
            z = "HumanoidRootPart"
            J = h[z]
            h = "Position"
            z = "Position"
            n = J[h]
            h = B[D[2]]
            J = h[z]
            u = n-J
            n = "Magnitude"
            f = u[n]
            u = 400
            Q = f>u
            i = Q
            if Q then _pc = 20 else _pc = 1926 end
          elseif _pc == 1143 then
            i = Q
            O = f
            _pc = 20
          end
        else
          if _pc == 1178 then
            i = "task"
            p = b[i]
            i = "wait"
            O = p[i]
            i = 1
            p = O(i)
            i = true
            p = "_G"
            O = b[p]
            p = "Kill_Aura"
            Q = "CheckMobRaidFruit"
            O[p] = i
            a = b[Q]
            Q = a()
            i = not Q
            p = i
            if i then _pc = 3171 else _pc = 1194 end
          elseif _pc == 1194 then
            n = "_G"
            a = O
            u = b[n]
            n = "AuraIsland"
            f = u[n]
            Q = not f
            i = Q
            if Q then _pc = 582 else _pc = 59 end
          elseif _pc == 1217 then
            p = i
            O = a
            _pc = 2674
          elseif _pc == 1221 then
            E = B[D[1]]
            p = "GetAttribute"
            i = "CurrentLocation"
            p = E[p]
            p = p(E, i)
            i = "Name"
            E = H[i]
            O = p==E
            if O then _pc = 1733 else _pc = 119 end
          elseif _pc == 1256 then
            if E then _pc = 243 else _pc = 2626 end
          elseif _pc == 1259 then
            return
          end
        end
      end
    else
      if _pc < 2604 then
        if _pc < 1926 then
          if _pc == 1448 then
            H = O
            i = "World2"
            p = b[i]
            Z = p
            if p then _pc = 3411 else _pc = 3413 end
          elseif _pc == 1471 then
            p = "_G"
            i = false
            O = b[p]
            p = "Kill_Aura"
            O[p] = i
            _pc = 2604
          elseif _pc == 1520 then
            Q = "v"
            O = B[D[3]]
            i = {}
            a = b[Q]
            p = O(i, a)
            _pc = 2006
          elseif _pc == 1733 then
            E = "CheckMobRaidFruit"
            p = "v"
            O = b[E]
            E = O()
            O = "v"
            b[O] = E
            O = b[p]
            if O then _pc = 3048 else _pc = 367 end
          elseif _pc == 1776 then
            i = "task"
            p = b[i]
            i = "wait"
            a = "v"
            O = p[i]
            i = .2
            f = "_G"
            p = O(i)
            u = "v"
            p = "KillMobAlive"
            O = b[p]
            i = b[a]
            Q = b[f]
            f = "FarmRaid"
            a = Q[f]
            p = O(i, a)
            f = b[u]
            u = "HumanoidRootPart"
            Q = f[u]
            f = "Position"
            a = Q[f]
            f = B[D[2]]
            u = "Position"
            Q = f[u]
            i = a-Q
            a = "Magnitude"
            p = i[a]
            i = 50
            O = p<=i
            if O then _pc = 1520 else _pc = 2006 end
          end
        else
          if _pc == 1926 then
            z = "v"
            f = O
            h = b[z]
            z = "Humanoid"
            J = h[z]
            h = "Health"
            n = J[h]
            J = 0
            u = n<=J
            Q = u
            if u then _pc = 1143 else _pc = 2877 end
          elseif _pc == 1960 then
            Q = "CFrame"
            O = B[D[4]]
            a = H[Q]
            u = "CFrame"
            f = b[u]
            u = "new"
            Q = f[u]
            J = 0
            n = 60
            u = 0
            f = Q(u, n, J)
            i = a*f
            p = O(i)
            _pc = 234
          elseif _pc == 2006 then
            f = "IslandRaiding"
            a = B[D[1]]
            Q = "GetAttribute"
            Q = a[Q]
            Q = Q(a, f)
            a = false
            i = Q==a
            p = i
            if i then _pc = 199 else _pc = 832 end
          elseif _pc == 2115 then
            Z = nil
            H = nil
            _pc = 2626
          elseif _pc == 2537 then
            N = "_G"
            z = b[N]
            N = "FarmRaid"
            h = z[N]
            J = not h
            u = J
            _pc = 122
          elseif _pc == 2596 then
            _pc = 1776
          end
        end
      else
        if _pc < 3080 then
          if _pc == 2604 then
            _pc = 335
          elseif _pc == 2626 then
            _pc = 1259
          elseif _pc == 2674 then
            if p then _pc = 548 else _pc = 2596 end
          elseif _pc == 2877 then
            n = O
            N = "v"
            z = b[N]
            N = "Parent"
            h = z[N]
            J = not h
            u = J
            if J then _pc = 122 else _pc = 2537 end
          elseif _pc == 2954 then
            _pc = 2604
          elseif _pc == 3048 then
            Q = "_G"
            a = b[Q]
            Q = "AuraIsland"
            i = a[Q]
            p = i
            if i then _pc = 301 else _pc = 2674 end
          end
        else
          if _pc == 3080 then
            p = "GetAttribute"
            H = B[D[1]]
            i = "IslandRaiding"
            p = H[p]
            p = p(H, i)
            H = true
            Z = p==H
            E = Z
            if Z then _pc = 1256 else _pc = 333 end
          elseif _pc == 3153 then
            if E then _pc = 3080 else _pc = 1259 end
          elseif _pc == 3171 then
            if p then _pc = 1471 else _pc = 1178 end
          elseif _pc == 3406 then
            _pc = 2115
          elseif _pc == 3411 then
            O = H
            E = Z
            _pc = 3153
          elseif _pc == 3413 then
            i = "World3"
            p = b[i]
            Z = p
            _pc = 3411
          end
        end
      end
    end
  end
end

_FNS[284] = function(w, D)
  local E, H, O, Z, p
  local _pc = 2012
  while _pc do
    if _pc == 353 then
      Z = .1
      E = "wait"
      O = b[E]
      E = O(Z)
      if E then _pc = 2295 else _pc = 947 end
    elseif _pc == 947 then
      return
    elseif _pc == 1816 then
      _pc = 353
    elseif _pc == 2012 then
      _pc = 353
    elseif _pc == 2295 then
      Z = "_G"
      E = b[Z]
      Z = "Auto_Awakener"
      O = E[Z]
      if O then _pc = 2836 else _pc = 1816 end
    elseif _pc == 2836 then
      H = "game"
      Z = b[H]
      p = "ReplicatedStorage"
      H = "GetService"
      H = Z[H]
      H = H(Z, p)
      Z = "Remotes"
      E = H[Z]
      Z = "CommF_"
      p = "ReplicatedStorage"
      H = "Check"
      O = E[Z]
      Z = "Awakener"
      E = "InvokeServer"
      E = O[E]
      E = E(O, Z, H)
      Z = 1
      E = "wait"
      H = "game"
      O = b[E]
      E = O(Z)
      Z = b[H]
      H = "GetService"
      H = Z[H]
      H = H(Z, p)
      Z = "Remotes"
      E = H[Z]
      H = "Awaken"
      Z = "CommF_"
      O = E[Z]
      E = "InvokeServer"
      Z = "Awakener"
      E = O[E]
      E = E(O, Z, H)
      _pc = 1816
    end
  end
end

_FNS[285] = function(w, D)
  local E, H, O, Z, i, p
  local _pc = 2812
  while _pc do
    if _pc == 1210 then
      Z = "CheckFruitBackpackPlayer"
      E = b[Z]
      Z = E()
      O = not Z
      if O then _pc = 2830 else _pc = 3042 end
    elseif _pc == 2271 then
      H = "LoadFruit"
      Z = "InvokeServer"
      i = "GetFruitsUnder1M"
      O = B[D[2]]
      p = b[i]
      Z = O[Z]
      Z = Z(O, H, p)
      H = 1
      Z = "wait"
      O = b[Z]
      Z = O(H)
      _pc = 3177
    elseif _pc == 2812 then
      Z = "_G"
      E = b[Z]
      Z = "AutoGetFruit"
      O = E[Z]
      if O then _pc = 1210 else _pc = 3106 end
    elseif _pc == 2830 then
      O = B[D[1]]
      Z = 5000
      H = 1000000
      E = O(Z, H)
      O = "GetFruitsUnder1M"
      b[O] = E
      Z = "GetFruitsUnder1M"
      O = b[Z]
      if O then _pc = 2271 else _pc = 3177 end
    elseif _pc == 3042 then
      _pc = 3106
    elseif _pc == 3106 then
      return
    elseif _pc == 3177 then
      _pc = 3042
    end
  end
end

_FNS[286] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 1865
  while _pc do
    if _pc == 1550 then
      return
    elseif _pc == 1865 then
      H = "SelectPlayer"
      Z = "game"
      E = b[Z]
      Z = "Players"
      O = E[Z]
      E = "FindFirstChild"
      E = O[E]
      Z = b[H]
      E = E(O, Z)
      if E then _pc = 2043 else _pc = 1550 end
    elseif _pc == 2043 then
      O = B[D[1]]
      f = "game"
      Q = b[f]
      f = "Players"
      a = Q[f]
      f = "SelectPlayer"
      Q = b[f]
      i = a[Q]
      a = "Character"
      p = i[a]
      i = "HumanoidRootPart"
      H = p[i]
      p = "CFrame"
      Z = H[p]
      E = O(Z)
      _pc = 1550
    end
  end
end

_FNS[287] = function(w, D)
  local E, H, J, O, Q, Z, a, f, h, i, n, p, u
  local _pc = 2709
  while _pc do
    if _pc < 1250 then
      if _pc == 220 then
        if E then _pc = 440 else _pc = 3001 end
      elseif _pc == 364 then
        E = "Disconnect"
        O = B[D[3]]
        E = O[E]
        E = E(O)
        _pc = 1915
      elseif _pc == 410 then
        Z = B[D[5]]
        E = Z
        if Z then _pc = 2562 else _pc = 220 end
      elseif _pc == 440 then
        Q = "Name"
        E = "Text"
        p = "string"
        O = B[D[7]]
        J = "Position"
        n = "Position"
        H = b[p]
        p = "format"
        Z = H[p]
        p = "%s\n%.1f m\n%d / %d"
        a = B[D[8]]
        h = "MaxHealth"
        i = a[Q]
        u = B[D[4]]
        f = u[n]
        n = B[D[5]]
        u = n[J]
        Q = f-u
        J = "Health"
        f = "Magnitude"
        a = Q[f]
        u = "math"
        f = b[u]
        u = "floor"
        Q = f[u]
        n = B[D[6]]
        u = n[J]
        n = "math"
        f = Q(u)
        u = b[n]
        n = "floor"
        Q = u[n]
        J = B[D[6]]
        n = J[h]
        u = {Q(n)}
        H = Z(p, i, a, f, K(u))
        O[E] = H
        _pc = 3001
      elseif _pc == 753 then
        return
      elseif _pc == 764 then
        O = B[D[2]]
        E = "Destroy"
        E = O[E]
        E = E(O)
        _pc = 1192
      elseif _pc == 1192 then
        return
      elseif _pc == 1214 then
        E = B[D[4]]
        O = not E
        if O then _pc = 753 else _pc = 410 end
      end
    else
      if _pc < 2562 then
        if _pc == 1250 then
          a = B[D[1]]
          Q = "Parent"
          i = a[Q]
          p = not i
          Z = p
          H = O
          if p then _pc = 1917 else _pc = 2977 end
        elseif _pc == 1915 then
          O = B[D[2]]
          if O then _pc = 764 else _pc = 1192 end
        elseif _pc == 1917 then
          E = Z
          O = H
          _pc = 2014
        elseif _pc == 2014 then
          if E then _pc = 2810 else _pc = 1214 end
        end
      else
        if _pc == 2562 then
          Z = B[D[6]]
          E = Z
          _pc = 220
        elseif _pc == 2709 then
          i = "_G"
          p = b[i]
          i = "EspPlayer"
          H = p[i]
          Z = not H
          E = Z
          if Z then _pc = 2014 else _pc = 1250 end
        elseif _pc == 2810 then
          O = B[D[3]]
          if O then _pc = 364 else _pc = 1915 end
        elseif _pc == 2977 then
          a = B[D[2]]
          Q = "Parent"
          i = a[Q]
          p = not i
          Z = p
          _pc = 1917
        elseif _pc == 3001 then
          return
        end
      end
    end
  end
end

_FNS[288] = function(w, D)
  local E, O, Z
  local _pc = 703
  while _pc do
    if _pc == 3 then
      Z = "HasPlayerAimbot"
      O = b[Z]
      Z = "MousePos"
      b[Z] = O
      _pc = 2656
    elseif _pc == 703 then
      Z = "_G"
      E = b[Z]
      Z = "AimbotSkill"
      O = E[Z]
      if O then _pc = 2210 else _pc = 759 end
    elseif _pc == 759 then
      return
    elseif _pc == 2210 then
      E = "GetPlayerAimbot"
      O = b[E]
      Z = "HasPlayerAimbot"
      E = O()
      O = "HasPlayerAimbot"
      b[O] = E
      O = b[Z]
      if O then _pc = 3 else _pc = 2656 end
    elseif _pc == 2656 then
      _pc = 759
    end
  end
end

_FNS[289] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 446
  while _pc do
    if _pc == 446 then
      Z = "_G"
      E = b[Z]
      Z = "AimbotCamera"
      O = E[Z]
      if O then _pc = 2488 else _pc = 462 end
    elseif _pc == 462 then
      return
    elseif _pc == 497 then
      i = "CFrame"
      O = B[D[1]]
      p = b[i]
      i = "new"
      H = p[i]
      Q = B[D[1]]
      Z = "CFrame"
      f = "CFrame"
      a = Q[f]
      Q = "Position"
      i = a[Q]
      Q = "HasPlayerAimbot"
      a = b[Q]
      p = H(i, a)
      O[Z] = p
      _pc = 2507
    elseif _pc == 2488 then
      E = "GetPlayerAimbot"
      Z = "HasPlayerAimbot"
      O = b[E]
      E = O()
      O = "HasPlayerAimbot"
      b[O] = E
      O = b[Z]
      if O then _pc = 497 else _pc = 2507 end
    elseif _pc == 2507 then
      _pc = 462
    end
  end
end

_FNS[290] = function(w, D)
  local E, H, O, Z
  O = B[D[1]]
  H = "WaitForChild"
  Z = B[D[2]]
  H = O[H]
  E = {H(O, Z)}
  return K({K(E)})
end

_FNS[291] = function(w, D)
  local E, H, Q, Z, a, i, p
  Q = "Flags"
  p = "require"
  H = b[p]
  a = B[D[1]]
  i = a[Q]
  p = H(i)
  H = "COMBAT_REMOTE_THREAD"
  Z = p[H]
  H = false
  E = Z or H
  return K({E})
end

_FNS[292] = function(w, D)
  local E, H, O, Z, p
  local _pc = 3056
  while _pc do
    if _pc == 176 then
      O = B[D[2]]
      E = "Attack"
      E = O[E]
      E = E(O)
      _pc = 3351
    elseif _pc == 1892 then
      if E then _pc = 176 else _pc = 3351 end
    elseif _pc == 2827 then
      p = "AutoClick"
      H = B[D[1]]
      Z = H[p]
      E = Z
      _pc = 1892
    elseif _pc == 3056 then
      p = "_G"
      H = b[p]
      p = "FastAttack"
      Z = H[p]
      E = Z
      if Z then _pc = 2827 else _pc = 1892 end
    elseif _pc == 3351 then
      return
    end
  end
end

_FNS[293] = function(w, D)
  local A, E, G, H, J, N, O, Q, S, W, Z, a, d, f, g, h, i, j, n, p, u, y, z
  local _pc = 2522
  while _pc do
    if _pc < 1577 then
      if _pc < 1026 then
        if _pc == 165 then
          O = g
          E = W
          _pc = 623
        elseif _pc == 413 then
          A = "EnemyRootPart"
          y = Z[A]
          G = not y
          E = G
          if G then _pc = 1577 else _pc = 1911 end
        elseif _pc == 567 then
          if E then _pc = 2563 else _pc = 767 end
        elseif _pc == 575 then
          G = g
          _pc = 1236
        elseif _pc == 623 then
          W = E
          y = "Humanoid"
          G = "FindFirstChildWhichIsA"
          G = j[G]
          G = G(j, y)
          g = not G
          E = g
          if g then _pc = 567 else _pc = 1453 end
        elseif _pc == 767 then
          A = "Parent"
          y = j[A]
          A = B[D[1]]
          G = y==A
          E = G
          if G then _pc = 1941 else _pc = 1598 end
        elseif _pc == 1019 then
          S = "Parent"
          y = O
          d = j[S]
          S = B[D[1]]
          A = d~=S
          G = A
          if A then _pc = 1236 else _pc = 575 end
        end
      else
        if _pc == 1026 then
          _pc = 1108
        elseif _pc == 1108 then
          _pc = 2451
        elseif _pc == 1236 then
          O = y
          E = G
          _pc = 1768
        elseif _pc == 1446 then
          y = B[D[5]]
          A = "IsAlive"
          G = y[A]
          y = G(j)
          E = y
          if y then _pc = 1519 else _pc = 2015 end
        elseif _pc == 1453 then
          g = not W
          E = g
          _pc = 567
        elseif _pc == 1489 then
          W = "FindFirstChild"
          N = n
          A = "math"
          O = u[N]
          j = O
          y = b[A]
          A = "random"
          G = y[A]
          A = #f
          y = G(A)
          W = j[W]
          g = f[y]
          W = W(j, g)
          E = W
          if W then _pc = 623 else _pc = 2982 end
        elseif _pc == 1519 then
          S = "Position"
          d = W[S]
          A = a-d
          d = "Magnitude"
          y = A[d]
          G = y<=Q
          E = G
          _pc = 2015
        elseif _pc == 1570 then
          G = "Humanoid"
          E = W
          O = "EnemyRootPart"
          Z[O] = E
          O = "EnemyHumanoid"
          E = j[G]
          Z[O] = E
          _pc = 1026
        end
      end
    else
      if _pc < 2186 then
        if _pc == 1577 then
          if E then _pc = 1570 else _pc = 2112 end
        elseif _pc == 1598 then
          g = E
          A = B[D[4]]
          d = "Character"
          y = A[d]
          G = j~=y
          E = G
          if G then _pc = 1019 else _pc = 1768 end
        elseif _pc == 1768 then
          if E then _pc = 1446 else _pc = 2451 end
        elseif _pc == 1911 then
          A = "EnemyHumanoid"
          y = Z[A]
          G = not y
          E = G
          _pc = 1577
        elseif _pc == 1941 then
          G = B[D[2]]
          S = "GetPlayerFromCharacter"
          A = B[D[3]]
          S = A[S]
          d = {S(A, j)}
          y = G(K(d))
          E = y
          _pc = 1598
        elseif _pc == 2015 then
          if E then _pc = 413 else _pc = 1108 end
        elseif _pc == 2112 then
          G = "table"
          E = b[G]
          G = "insert"
          O = E[G]
          A = "Humanoid"
          y = j[A]
          G = {j, W;y}
          E = O(i, G)
          _pc = 1026
        elseif _pc == 2155 then
          E = "HitboxLimbs"
          O = Z[E]
          f = O
          E = 1
          O = "GetChildren"
          O = p[O]
          O = O(p)
          u = O
          n = #u
          J = n
          n = 1
          h = n
          n = 0
          z = h<n
          n = E-h
          _pc = 2373
        end
      else
        if _pc == 2186 then
          H = nil
          p = nil
          a = nil
          f = nil
          Q = nil
          i = nil
          Z = nil
          u = nil
          return
        elseif _pc == 2373 then
          N = not z
          n = n+h
          E = n<=J
          E = N and E
          N = n>=J
          N = z and N
          E = N or E
          if E then _pc = 1489 else _pc = 2186 end
        elseif _pc == 2451 then
          g = nil
          N = nil
          j = nil
          W = nil
          _pc = 2373
        elseif _pc == 2522 then
          a = w[5]
          Z = w[1]
          H = w[2]
          O = not H
          p = w[3]
          Q = w[6]
          i = w[4]
          if O then _pc = 2534 else _pc = 2155 end
        elseif _pc == 2534 then
          return
        elseif _pc == 2563 then
          j = nil
          W = nil
          N = nil
          g = nil
          _pc = 2373
        elseif _pc == 2982 then
          G = "FindFirstChild"
          y = "HumanoidRootPart"
          g = O
          G = j[G]
          G = G(j, y)
          W = G
          if G then _pc = 165 else _pc = 3255 end
        elseif _pc == 3255 then
          y = "PrimaryPart"
          G = j[y]
          W = G
          _pc = 165
        end
      end
    end
  end
end

_FNS[294] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2472
  while _pc do
    if _pc < 1749 then
      if _pc == 5 then
        h = "SendHitsToServer"
        J = u[h]
        n = J
        _pc = 1200
      elseif _pc == 389 then
        N = "_G"
        z = u[N]
        h = O
        J = z
        if z then _pc = 1173 else _pc = 1851 end
      elseif _pc == 697 then
        if n then _pc = 389 else _pc = 870 end
      elseif _pc == 747 then
        p, Q = i(H, p)
        if p then _pc = 3224 else _pc = 2392 end
      elseif _pc == 870 then
        u = nil
        f = nil
        _pc = 2725
      elseif _pc == 955 then
        J = "Name"
        n = Q[J]
        J = "AccessoryRenderer"
        u = n==J
        f = u
        _pc = 2103
      elseif _pc == 1173 then
        j = "_G"
        N = u[j]
        j = "SendHitsToServer"
        z = N[j]
        J = z
        _pc = 1851
      elseif _pc == 1200 then
        E = {}
        B[D[2]] = n
        return K(E)
      end
    else
      if _pc == 1749 then
        f = "pcall"
        O = b[f]
        J = "getsenv"
        n = b[J]
        J = {O(n, Q)}
        f = J[1]
        u = J[2]
        n = f
        if f then _pc = 3306 else _pc = 697 end
      elseif _pc == 1851 then
        n = J
        O = h
        if J then _pc = 1200 else _pc = 5 end
      elseif _pc == 2103 then
        if f then _pc = 1749 else _pc = 2725 end
      elseif _pc == 2392 then
        p = _C(310, {D[2]})
        H = "ChildAdded"
        O = Z[H]
        H = "Connect"
        E = {}
        H = O[H]
        Z = nil
        H = H(O, p)
        return K(E)
      elseif _pc == 2472 then
        O = B[D[1]]
        Z = "PlayerScripts"
        E = "WaitForChild"
        E = O[E]
        E = E(O, Z)
        Z = E
        E = "ipairs"
        a = "GetChildren"
        O = b[E]
        a = Z[a]
        i = {a(Z)}
        a = {O(K(i))}
        p = a[3]
        E = a[1]
        H = a[2]
        i = E
        _pc = 747
      elseif _pc == 2725 then
        Q = nil
        a = nil
        _pc = 747
      elseif _pc == 3224 then
        a = p
        n = "LocalScript"
        u = "IsA"
        u = Q[u]
        u = u(Q, n)
        f = u
        if u then _pc = 955 else _pc = 2103 end
      elseif _pc == 3306 then
        n = u
        _pc = 697
      end
    end
  end
end

_FNS[295] = function(w, D)
  local E, H, O, Z, p
  Z = w[1]
  p = "tick"
  H = b[p]
  p = H()
  H = B[D[1]]
  E = p-H
  O = E>=Z
  return K({O})
end

_FNS[296] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 1993
  while _pc do
    if _pc == 1288 then
      f = "attackMobs"
      Q = Z[f]
      O = "Process"
      p = E
      O = Z[O]
      f = B[D[1]]
      O = O(Z, Q, f, a, i, p)
      E = {a}
      O = "Process"
      f = "attackPlayers"
      Q = Z[f]
      f = B[D[2]]
      O = Z[O]
      O = O(Z, Q, f, a, i, p)
      return K(E)
    elseif _pc == 1993 then
      i = "Position"
      E = "GetPivot"
      H = w[2]
      E = H[E]
      p = w[3]
      Z = w[1]
      E = E(H)
      O = E[i]
      E = p
      i = O
      O = {}
      a = O
      if p then _pc = 1288 else _pc = 2062 end
    elseif _pc == 2062 then
      f = "Distance"
      Q = Z[f]
      E = Q
      _pc = 1288
    end
  end
end

_FNS[297] = function(w, D)
  local A, E, G, H, J, N, O, Q, W, Z, a, d, f, g, h, i, j, n, p, u, y, z
  local _pc = 1781
  while _pc do
    if _pc < 1781 then
      if _pc == 441 then
        h = not J
        f = f+n
        E = f<=u
        E = h and E
        h = f>=u
        h = J and h
        E = h or E
        if E then _pc = 3081 else _pc = 3228 end
      elseif _pc == 881 then
        E = a
        _pc = 961
      elseif _pc == 961 then
        z = E
        O = z<=a
        if O then _pc = 2524 else _pc = 1174 end
      elseif _pc == 1174 then
        h = nil
        z = nil
        _pc = 441
      elseif _pc == 1423 then
        G = "Position"
        g = Q[G]
        A = i[h]
        d = 2
        y = A[d]
        A = "Position"
        G = y[A]
        W = g-G
        g = "Magnitude"
        j = W[g]
        z = j
        _pc = 3276
      end
    else
      if _pc == 1781 then
        Z = w[1]
        O = "GetAllBladeHits"
        O = Z[O]
        p = w[3]
        H = w[2]
        O = O(Z, H, p)
        i = O
        a = "math"
        E = b[a]
        a = "huge"
        O = E[a]
        a = O
        E = nil
        Q = E
        f = #i
        E = 1
        u = f
        f = 1
        n = f
        f = 0
        J = n<f
        f = E-n
        _pc = 441
      elseif _pc == 2524 then
        O = z
        N = i[h]
        j = 2
        a = O
        E = N[j]
        Q = E
        _pc = 1174
      elseif _pc == 3081 then
        z = Q
        N = O
        h = f
        if Q then _pc = 1423 else _pc = 3276 end
      elseif _pc == 3228 then
        return K({Q})
      elseif _pc == 3276 then
        E = z
        O = N
        if z then _pc = 961 else _pc = 881 end
      end
    end
  end
end

_FNS[298] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 399
  while _pc do
    if _pc == 149 then
      O = p
      p = "ComboDebounce"
      a = "tick"
      H = E
      i = b[a]
      a = i()
      Z[p] = a
      i = H
      E = {H}
      p = "M1Combo"
      Z[p] = i
      return K(E)
    elseif _pc == 399 then
      u = "ComboDebounce"
      f = "tick"
      Z = w[1]
      p = O
      Q = b[f]
      f = Q()
      Q = Z[u]
      a = f-Q
      Q = .4
      i = a<=Q
      H = i
      if i then _pc = 1239 else _pc = 1278 end
    elseif _pc == 1239 then
      a = "M1Combo"
      i = Z[a]
      H = i
      _pc = 1278
    elseif _pc == 1278 then
      f = 4
      O = p
      a = O
      p = 0
      E = H or p
      H = E
      p = O
      Q = H>=f
      f = 1
      i = Q and f
      E = i
      if i then _pc = 149 else _pc = 1848 end
    elseif _pc == 1848 then
      a = 1
      i = H+a
      E = i
      _pc = 149
    end
  end
end

_FNS[299] = function(w, D)
  local A, E, G, H, J, N, O, Q, S, W, Z, a, d, f, g, h, i, j, l, n, p, u, y, z
  local _pc = 1738
  while _pc do
    if _pc < 1773 then
      if _pc < 1328 then
        if _pc < 856 then
          if _pc == 14 then
            O = "FindFirstChild"
            O = J[O]
            h = "HumanoidRootPart"
            O = O(J, h)
            h = O
            z = h
            n = f
            if h then _pc = 1672 else _pc = 1493 end
          elseif _pc == 419 then
            y = "Health"
            G = z[y]
            y = 0
            g = G>y
            j = g
            _pc = 794
          elseif _pc == 491 then
            W = "Position"
            j = h[W]
            N = j-a
            j = "Unit"
            W = "FireServer"
            O = N[j]
            j = "LeftClickRemote"
            N = O
            O = p[j]
            W = O[W]
            j = {W(O, N, i)}
            return K({K(j)})
          elseif _pc == 794 then
            N = j
            O = W
            _pc = 1902
          end
        else
          if _pc == 856 then
            Q = "ipairs"
            h = "GetChildren"
            O = b[Q]
            n = B[D[3]]
            h = n[h]
            J = {h(n)}
            n = {O(K(J))}
            Q = n[1]
            u = n[3]
            f = n[2]
            _pc = 2233
          elseif _pc == 953 then
            n = nil
            J = nil
            _pc = 1936
          elseif _pc == 963 then
            W = "Character"
            j = J[W]
            W = "HumanoidRootPart"
            N = j[W]
            j = "Position"
            W = "Position"
            z = N[j]
            j = B[D[2]]
            N = j[W]
            h = z-N
            z = "Unit"
            O = h[z]
            z = "LeftClickRemote"
            N = "FireServer"
            h = O
            O = p[z]
            N = O[N]
            z = {N(O, h, i)}
            return K({K(z)})
          elseif _pc == 1097 then
            l = "Character"
            S = J[l]
            l = "Humanoid"
            d = S[l]
            S = "Health"
            A = d[S]
            d = 0
            y = A>d
            g = y
            _pc = 2816
          elseif _pc == 1103 then
            J = nil
            h = nil
            n = nil
            _pc = 3428
          end
        end
      else
        if _pc < 1493 then
          if _pc == 1328 then
            G = O
            A = "Character"
            y = J[A]
            d = "Humanoid"
            A = "FindFirstChild"
            A = y[A]
            A = A(y, d)
            g = A
            if A then _pc = 1097 else _pc = 2816 end
          elseif _pc == 1362 then
            h = z
            O = N
            _pc = 1855
          elseif _pc == 1427 then
            N = B[D[5]]
            n = u
            z = J~=N
            h = z
            if z then _pc = 2655 else _pc = 1855 end
          elseif _pc == 1452 then
            j = "Position"
            N = h[j]
            z = N-a
            j = "FireServer"
            N = "Unit"
            O = z[N]
            N = "LeftClickRemote"
            z = O
            O = p[N]
            j = O[j]
            N = {j(O, z, i)}
            return K({K(N)})
          end
        else
          if _pc == 1493 then
            if z then _pc = 2157 else _pc = 1103 end
          elseif _pc == 1497 then
            g = "Position"
            W = h[g]
            j = W-a
            W = "Magnitude"
            N = j[W]
            j = 50
            O = N<=j
            if O then _pc = 491 else _pc = 2315 end
          elseif _pc == 1672 then
            g = "Health"
            W = J[g]
            g = "Value"
            j = W[g]
            W = 0
            N = j>W
            z = N
            _pc = 1493
          elseif _pc == 1738 then
            i = w[4]
            a = "Position"
            E = "GetPivot"
            p = w[3]
            H = w[2]
            E = H[E]
            Z = w[1]
            E = E(H)
            J = "GetChildren"
            O = E[a]
            a = O
            E = "ipairs"
            O = b[E]
            u = B[D[1]]
            J = u[J]
            n = {J(u)}
            u = {O(K(n))}
            f = u[3]
            E = u[1]
            Q = u[2]
            u = E
            _pc = 3428
          elseif _pc == 1752 then
            O = W
            z = j
            _pc = 1362
          end
        end
      end
    else
      if _pc < 2655 then
        if _pc < 2105 then
          if _pc == 1773 then
            y = "HumanoidRootPart"
            G = "Character"
            g = J[G]
            W = O
            G = "FindFirstChild"
            G = g[G]
            G = G(g, y)
            j = G
            if G then _pc = 1328 else _pc = 1752 end
          elseif _pc == 1855 then
            if h then _pc = 2105 else _pc = 953 end
          elseif _pc == 1902 then
            if N then _pc = 1497 else _pc = 3096 end
          elseif _pc == 1936 then
            u, J = Q(f, u)
            if u then _pc = 1427 else _pc = 3183 end
          end
        else
          if _pc == 2105 then
            g = "Character"
            W = J[g]
            g = "HumanoidRootPart"
            j = W[g]
            W = "Position"
            N = j[W]
            W = B[D[2]]
            g = "Position"
            j = W[g]
            z = N-j
            N = "Magnitude"
            h = z[N]
            z = 50
            O = h<=z
            if O then _pc = 963 else _pc = 3205 end
          elseif _pc == 2157 then
            g = "Vector2"
            d = "Position"
            W = b[g]
            A = "Position"
            g = "new"
            j = W[g]
            y = B[D[2]]
            G = y[A]
            S = "HRPMob"
            y = "X"
            g = G[y]
            A = B[D[2]]
            y = A[d]
            A = "Z"
            G = y[A]
            W = j(g, G)
            A = "Position"
            G = "Vector2"
            g = b[G]
            G = "new"
            j = g[G]
            y = h[A]
            A = "X"
            G = y[A]
            d = b[S]
            S = "Position"
            A = d[S]
            d = "Z"
            y = A[d]
            g = j(G, y)
            N = W-g
            j = "Magnitude"
            z = N[j]
            N = 50
            O = z<=N
            if O then _pc = 1452 else _pc = 2559 end
          elseif _pc == 2233 then
            u, J = Q(f, u)
            if u then _pc = 3008 else _pc = 2823 end
          elseif _pc == 2315 then
            _pc = 3096
          elseif _pc == 2559 then
            _pc = 1103
          end
        end
      else
        if _pc < 3054 then
          if _pc == 2655 then
            W = "Character"
            j = J[W]
            N = O
            z = j
            if j then _pc = 1773 else _pc = 1362 end
          elseif _pc == 2816 then
            O = G
            j = g
            _pc = 1752
          elseif _pc == 2823 then
            Q = "ipairs"
            O = b[Q]
            n = B[D[4]]
            h = "GetChildren"
            h = n[h]
            J = {h(n)}
            n = {O(K(J))}
            u = n[3]
            Q = n[1]
            f = n[2]
            _pc = 1936
          elseif _pc == 3008 then
            n = u
            h = "HumanoidRootPart"
            O = "FindFirstChild"
            z = "Humanoid"
            O = J[O]
            O = O(J, h)
            h = O
            O = "FindFirstChild"
            O = J[O]
            O = O(J, z)
            N = h
            z = O
            if h then _pc = 3054 else _pc = 1902 end
          end
        else
          if _pc == 3054 then
            W = O
            j = z
            if z then _pc = 419 else _pc = 794 end
          elseif _pc == 3096 then
            z = nil
            J = nil
            n = nil
            h = nil
            _pc = 2233
          elseif _pc == 3183 then
            i = nil
            E = {}
            p = nil
            Z = nil
            a = nil
            H = nil
            return K(E)
          elseif _pc == 3205 then
            _pc = 953
          elseif _pc == 3428 then
            f, J = u(Q, f)
            if f then _pc = 14 else _pc = 856 end
          end
        end
      end
    end
  end
end

_FNS[300] = function(w, D)
  local E, H, J, N, O, Q, W, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2582
  while _pc do
    if _pc < 1691 then
      if _pc == 425 then
        u = B[D[1]]
        E = u
        if u then _pc = 2628 else _pc = 539 end
      elseif _pc == 539 then
        if E then _pc = 1077 else _pc = 1691 end
      elseif _pc == 628 then
        N = "Health"
        W = "MaxHealth"
        z = f[N]
        j = f[W]
        W = .2
        N = j*W
        h = z>=N
        n = h
        _pc = 3141
      elseif _pc == 1077 then
        E = "pcall"
        O = b[E]
        u = _C(311, {D[3], i})
        E = O(u)
        u = _C(312, {D[2];Q, a})
        E = "pcall"
        O = b[E]
        E = O(u)
        _pc = 2669
      elseif _pc == 1499 then
        E = "pcall"
        O = b[E]
        u = _C(315, {D[5]})
        E = O(u)
        _pc = 2669
      elseif _pc == 1530 then
        if E then _pc = 1629 else _pc = 3194 end
      elseif _pc == 1562 then
        J = O
        n = u
        if u then _pc = 628 else _pc = 3141 end
      elseif _pc == 1629 then
        z = -0.5
        E = "LeftClickRemote"
        N = -0.1
        h = "Vector3"
        O = u[E]
        J = b[h]
        h = "new"
        n = J[h]
        h = .12
        J = n(h, z, N)
        E = "FireServer"
        E = O[E]
        h = true
        n = 1
        E = E(O, J, n, h)
        _pc = 3194
      end
    else
      if _pc == 1691 then
        O = B[D[1]]
        if O then _pc = 1701 else _pc = 1499 end
      elseif _pc == 1701 then
        u = _C(313, {D[3], i})
        E = "pcall"
        O = b[E]
        E = O(u)
        E = "pcall"
        O = b[E]
        u = _C(314, {D[4];Q;a})
        E = O(u)
        _pc = 2669
      elseif _pc == 2582 then
        O = "EnemyRootPart"
        Q = U()
        Z = w[1]
        p = w[3]
        i = U()
        H = w[2]
        E = nil
        B[i] = w[4]
        Z[O] = E
        O = "EnemyHumanoid"
        E = nil
        a = U()
        Z[O] = E
        O = "GetAllBladeHits"
        O = Z[O]
        O = O(Z, p)
        B[a] = O
        E = "EnemyRootPart"
        O = Z[E]
        E = "EnemyHumanoid"
        B[Q] = O
        O = Z[E]
        f = O
        O = B[Q]
        if O then _pc = 425 else _pc = 3448 end
      elseif _pc == 2628 then
        u = B[D[2]]
        E = u
        _pc = 539
      elseif _pc == 2669 then
        O = B[D[6]]
        E = O()
        u = E
        E = f
        if f then _pc = 1562 else _pc = 1530 end
      elseif _pc == 3141 then
        E = n
        O = J
        _pc = 1530
      elseif _pc == 3194 then
        u = nil
        _pc = 3448
      elseif _pc == 3448 then
        a = k(a)
        p = nil
        E = {}
        H = nil
        Z = nil
        f = nil
        i = k(i)
        Q = k(Q)
        return K(E)
      end
    end
  end
end

_FNS[301] = function(w, D)
  local E, H, J, N, O, Q, Z, a, f, h, i, j, n, p, u, z
  local _pc = 2880
  while _pc do
    if _pc < 2221 then
      if _pc < 584 then
        if _pc == 18 then
          return
        elseif _pc == 22 then
          O = .05
          f = O
          O = B[D[4]]
          E = O(f)
          if E then _pc = 719 else _pc = 2327 end
        elseif _pc == 27 then
          O = h
          if J then _pc = 3420 else _pc = 3167 end
        elseif _pc == 39 then
          z = "Sword"
          h = a~=z
          n = h
          _pc = 2122
        elseif _pc == 127 then
          N = "Ice-Ice"
          z = Q==N
          h = O
          J = z
          if z then _pc = 27 else _pc = 1846 end
        elseif _pc == 274 then
          Q = E
          f = not i
          E = f
          if f then _pc = 2134 else _pc = 3018 end
        elseif _pc == 520 then
          J = O
          z = "Blox Fruit"
          h = a~=z
          n = h
          if h then _pc = 39 else _pc = 2122 end
        end
      else
        if _pc == 584 then
          a = E
          E = i
          if i then _pc = 2448 else _pc = 274 end
        elseif _pc == 719 then
          E = "tick"
          O = b[E]
          E = O()
          B[D[5]] = E
          O = "GetCombo"
          O = Z[O]
          O = O(Z)
          u = O
          J = O
          z = O
          j = 4
          z = 0
          N = u>=j
          j = .05
          h = N and j
          J = "Equipped"
          n = h or z
          O = f+n
          n = O
          f = n
          h = i
          z = "tick"
          Z[J] = h
          h = b[z]
          z = h()
          h = "Blox Fruit"
          J = "Debounce"
          Z[J] = z
          J = a==h
          if J then _pc = 127 else _pc = 3320 end
        elseif _pc == 924 then
          u = nil
          _pc = 2327
        elseif _pc == 1511 then
          return
        elseif _pc == 1846 then
          N = "Light-Light"
          z = Q==N
          J = z
          _pc = 27
        elseif _pc == 2122 then
          O = J
          f = n
          _pc = 2786
        elseif _pc == 2134 then
          if E then _pc = 2747 else _pc = 22 end
        end
      end
    else
      if _pc < 2786 then
        if _pc == 2221 then
          E = B[D[3]]
          H = "Character"
          O = E[H]
          E = "Humanoid"
          H = O
          O = H[E]
          E = "Tool"
          p = O
          O = "FindFirstChildOfClass"
          O = H[O]
          O = O(H, E)
          i = O
          E = i
          if i then _pc = 2624 else _pc = 584 end
        elseif _pc == 2327 then
          Q = nil
          E = {}
          i = nil
          p = nil
          a = nil
          Z = nil
          f = nil
          H = nil
          return K(E)
        elseif _pc == 2369 then
          H = B[D[2]]
          p = "IsAlive"
          E = H[p]
          a = "Character"
          i = B[D[3]]
          p = i[a]
          H = E(p)
          O = not H
          if O then _pc = 1511 else _pc = 2221 end
        elseif _pc == 2448 then
          f = "Name"
          Q = i[f]
          E = Q
          _pc = 274
        elseif _pc == 2592 then
          return
        elseif _pc == 2624 then
          Q = "ToolTip"
          a = i[Q]
          E = a
          _pc = 584
        elseif _pc == 2747 then
          return
        end
      else
        if _pc == 2786 then
          O = u
          E = f
          _pc = 2134
        elseif _pc == 2880 then
          p = "_G"
          Z = w[1]
          H = b[p]
          p = "FastAttack"
          E = H[p]
          O = not E
          if O then _pc = 2592 else _pc = 3245 end
        elseif _pc == 3018 then
          J = "Melee"
          n = a~=J
          f = n
          u = O
          if n then _pc = 520 else _pc = 2786 end
        elseif _pc == 3037 then
          h = "UseFruitM1"
          h = Z[h]
          J = {h(Z, H, i, u)}
          return K({K(J)})
        elseif _pc == 3167 then
          h = "LeftClickRemote"
          J = "FindFirstChild"
          J = i[J]
          J = J(i, h)
          if J then _pc = 3037 else _pc = 924 end
        elseif _pc == 3245 then
          p = "AutoClick"
          H = B[D[1]]
          E = H[p]
          O = not E
          if O then _pc = 18 else _pc = 2369 end
        elseif _pc == 3320 then
          h = "UseNormalClick"
          h = Z[h]
          J = {h(Z, p, H, f)}
          return K({K(J)})
        elseif _pc == 3420 then
          h = "UseNormalClick"
          h = Z[h]
          J = {h(Z, p, H, f)}
          return K({K(J)})
        end
      end
    end
  end
end

_FNS[302] = function(w, D)
  local E, O, Z
  Z = nil
  O = B[D[1]]
  E = "Equipped"
  O[E] = Z
  O = B[D[1]]
  Z = nil
  E = "EnemyRootPart"
  O[E] = Z
  O = B[D[1]]
  Z = 0
  E = "Debounce"
  O[E] = Z
  Z = 0
  E = "M1Combo"
  O = B[D[1]]
  O[E] = Z
  return
end

_FNS[303] = function(w, D)
  local E, O, Z
  local _pc = 913
  while _pc do
    if _pc == 913 then
      Z = w[1]
      O = "IsA"
      O = Z[O]
      E = "Tool"
      O = O(Z, E)
      if O then _pc = 2332 else _pc = 1487 end
    elseif _pc == 1487 then
      Z = nil
      return
    elseif _pc == 2332 then
      O = B[D[1]]
      E = O()
      _pc = 1487
    end
  end
end

_FNS[304] = function(w, D)
  local E, H, O, Z
  Z = w[1]
  E = "ChildAdded"
  O = Z[E]
  E = "Connect"
  H = _C(316, {D[1]})
  E = O[E]
  E = E(O, H)
  Z = nil
  O = B[D[1]]
  E = O()
  return
end

_FNS[305] = function(w, D)
  local E, O
  E = "Cancel"
  O = B[D[1]]
  E = O[E]
  E = E(O)
  return
end

_FNS[306] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p
  local _pc = 2999
  while _pc do
    if _pc < 1713 then
      if _pc == 1155 then
        return
      elseif _pc == 1170 then
        H = "MobPiratesRaid"
        E = "GetMobAlive"
        O = b[E]
        Z = b[H]
        E = O(Z)
        Z = E
        if Z then _pc = 1852 else _pc = 3249 end
      elseif _pc == 1187 then
        E = H
        O = p
        _pc = 1602
      elseif _pc == 1426 then
        H = "task"
        a = "Humanoid"
        E = b[H]
        H = "wait"
        O = E[H]
        H = .1
        i = "_G"
        E = O(H)
        E = "KillMobAlive"
        O = b[E]
        p = b[i]
        i = "TapKichHaiTac"
        H = p[i]
        E = O(Z, H)
        i = Z[a]
        a = "Health"
        p = i[a]
        i = 0
        H = p<=i
        E = H
        if H then _pc = 1602 else _pc = 1843 end
      elseif _pc == 1602 then
        if E then _pc = 3402 else _pc = 1426 end
      end
    else
      if _pc == 1713 then
        f = "_G"
        Q = b[f]
        f = "TapKichHaiTac"
        a = Q[f]
        i = not a
        H = i
        _pc = 1187
      elseif _pc == 1843 then
        p = O
        Q = "Parent"
        a = Z[Q]
        i = not a
        H = i
        if i then _pc = 1187 else _pc = 1713 end
      elseif _pc == 1852 then
        _pc = 1426
      elseif _pc == 2999 then
        Z = "_G"
        E = b[Z]
        Z = "TapKichHaiTac"
        O = E[Z]
        if O then _pc = 1170 else _pc = 1155 end
      elseif _pc == 3249 then
        Z = nil
        _pc = 1155
      elseif _pc == 3402 then
        _pc = 3249
      end
    end
  end
end

_FNS[307] = function(w, D)
  local E, H, O, Z
  O = B[D[1]]
  Z = "teleport"
  E = "InvokeServer"
  E = O[E]
  H = B[D[2]]
  E = E(O, Z, H)
  return
end

_FNS[308] = function(w, D)
  local E, H, J, O, Q, Z, a, f, i, n, p, u
  local _pc = 986
  while _pc do
    if _pc < 1212 then
      if _pc == 381 then
        p = O
        a = "request"
        i = b[a]
        H = i
        if i then _pc = 996 else _pc = 1212 end
      elseif _pc == 420 then
        E = "warn"
        O = b[E]
        p = "Exploit không hỗ trợ gửi HTTP Request"
        E = O(p)
        _pc = 1405
      elseif _pc == 901 then
        H = E
        if H then _pc = 2583 else _pc = 420 end
      elseif _pc == 986 then
        E = "game"
        O = b[E]
        Z = "HttpService"
        E = "GetService"
        E = O[E]
        E = E(O, Z)
        p = "http_request"
        Z = B[D[1]]
        O = "JSONEncode"
        O = E[O]
        O = O(E, Z)
        Z = O
        H = b[p]
        E = H
        if H then _pc = 901 else _pc = 381 end
      elseif _pc == 996 then
        O = p
        E = H
        _pc = 901
      end
    else
      if _pc == 1212 then
        a = O
        f = "HttpPost"
        Q = b[f]
        i = Q
        if Q then _pc = 2648 else _pc = 2077 end
      elseif _pc == 1405 then
        H = nil
        E = {}
        Z = nil
        return K(E)
      elseif _pc == 2077 then
        u = "syn"
        f = b[u]
        u = "request"
        Q = f[u]
        i = Q
        _pc = 2648
      elseif _pc == 2583 then
        a = "Method"
        n = "Content-Type"
        J = "application/json"
        Q = "POST"
        u = {[n]=J}
        i = B[D[2]]
        n = "Body"
        f = "Headers"
        p = "Url"
        E = {[p]=i, [a]=Q;[f]=u, [n]=Z}
        O = H(E)
        _pc = 1405
      elseif _pc == 2648 then
        O = a
        H = i
        _pc = 996
      end
    end
  end
end

_FNS[309] = function(w, D)
  local E, H, O, Z
  H = "Beautiful Pirate"
  Z = {H}
  E = "GetMobAlive"
  O = b[E]
  E = {O(Z)}
  return K({K(E)})
end

_FNS[310] = function(w, D)
  local E, H, O, Q, Z, a, f, i, p, u
  local _pc = 2416
  while _pc do
    if _pc < 2540 then
      if _pc == 486 then
        if E then _pc = 803 else _pc = 2540 end
      elseif _pc == 803 then
        H = "task"
        E = b[H]
        H = "wait"
        O = E[H]
        H = .2
        E = O(H)
        i = "getsenv"
        E = "pcall"
        O = b[E]
        p = b[i]
        i = {O(p, Z)}
        H = i[2]
        E = i[1]
        p = E
        E = p
        if p then _pc = 2283 else _pc = 2560 end
      elseif _pc == 1723 then
        B[D[1]] = E
        _pc = 3061
      elseif _pc == 1728 then
        E = i
        O = a
        if i then _pc = 1723 else _pc = 2919 end
      elseif _pc == 2283 then
        E = H
        _pc = 2560
      elseif _pc == 2416 then
        p = "LocalScript"
        H = "IsA"
        Z = w[1]
        H = Z[H]
        H = H(Z, p)
        E = H
        if H then _pc = 2846 else _pc = 486 end
      end
    else
      if _pc == 2540 then
        Z = nil
        return
      elseif _pc == 2560 then
        if E then _pc = 2697 else _pc = 3061 end
      elseif _pc == 2697 then
        a = O
        f = "_G"
        Q = H[f]
        i = Q
        if Q then _pc = 2900 else _pc = 1728 end
      elseif _pc == 2846 then
        i = "Name"
        p = Z[i]
        i = "AccessoryRenderer"
        H = p==i
        E = H
        _pc = 486
      elseif _pc == 2900 then
        u = "_G"
        f = H[u]
        u = "SendHitsToServer"
        Q = f[u]
        i = Q
        _pc = 1728
      elseif _pc == 2919 then
        a = "SendHitsToServer"
        i = H[a]
        E = i
        _pc = 1723
      elseif _pc == 3061 then
        H = nil
        p = nil
        _pc = 2540
      end
    end
  end
end

_FNS[311] = function(w, D)
  local E, O, Z
  O = B[D[1]]
  Z = B[D[2]]
  E = "FireServer"
  E = O[E]
  E = E(O, Z)
  return
end

_FNS[312] = function(w, D)
  local E, H, O, Z
  O = B[D[1]]
  Z = B[D[2]]
  H = B[D[3]]
  E = O(Z, H)
  return
end

_FNS[313] = function(w, D)
  local E, O, Z
  E = "FireServer"
  O = B[D[1]]
  Z = B[D[2]]
  E = O[E]
  E = E(O, Z)
  return
end

_FNS[314] = function(w, D)
  local E, H, O, Z
  O = B[D[1]]
  E = "FireServer"
  E = O[E]
  Z = B[D[2]]
  H = B[D[3]]
  E = E(O, Z, H)
  return
end

_FNS[315] = function(w, D)
  local E, H, O, Q, Z, a, i, p
  H = 0
  O = B[D[1]]
  p = 0
  i = true
  Q = "game"
  E = "SendMouseButtonEvent"
  E = O[E]
  Z = 0
  a = b[Q]
  Q = 1
  E = E(O, Z, H, p, i, a, Q)
  i = false
  Z = "task"
  E = b[Z]
  Z = "wait"
  O = E[Z]
  Q = "game"
  Z = .05
  E = O(Z)
  H = 0
  Z = 0
  O = B[D[1]]
  p = 0
  a = b[Q]
  Q = 1
  E = "SendMouseButtonEvent"
  E = O[E]
  E = E(O, Z, H, p, i, a, Q)
  return
end

_FNS[316] = function(w, D)
  local E, O, Z
  local _pc = 2991
  while _pc do
    if _pc == 1826 then
      O = B[D[1]]
      E = O()
      _pc = 2821
    elseif _pc == 2821 then
      E = {}
      Z = nil
      return K(E)
    elseif _pc == 2991 then
      E = "Tool"
      Z = w[1]
      O = "IsA"
      O = Z[O]
      O = O(Z, E)
      if O then _pc = 1826 else _pc = 2821 end
    end
  end
end

return _C(0, {})(...)