local _0x430F = game:GetService(string.char(80,108,97,121,101,114,115))
local _0xE1C0 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0x3D38 = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x4908 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0x6C0E = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0xDE8A = game:GetService(string.char(84,101,120,116,83,101,114,118,105,99,101))
local _0x2AB9 = game:GetService(string.char(76,111,99,97,108,105,122,97,116,105,111,110,83,101,114,118,105,99,101))
local _0x4266 = game:GetService(string.char(76,105,103,104,116,105,110,103))
local _0x9BF0 = _0x430F.LocalPlayer
local function _0x938B()
if _0x9BF0 and _0x9BF0.Parent then return _0x9BF0 end
_0x9BF0 = _0x430F.LocalPlayer
return _0x9BF0
end
local function _0x2A3D()
local _0x96ED = _0x938B()
if not _0x96ED then return nil end
return _0x96ED:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
end
local _0x9021 = {
Name =string.char(84,111,116,116,97,108,121,32,83,116,117,100,105,111),
Codename =string.char(84,111,116,97,108,108,121,103,117,105),
Version =string.char(51,46,56,46,55),
Build =string.char(50,48,50,54,46,49,50,46,49,48),
Locked = false,
LockReason ="",
}
local _0xD615, _0xF7C8, _0x6FF0, _0xA01E, _0x6E8B, _0x2A08, _0xD115, _0x5C22
local _0x7F8E: any
local _0x36D4 = rawget(_G,string.char(98,105,116,51,50))
local function _0xAF81(_0x1186, _0x52EC)
if _0x36D4 then return _0x36D4.bxor(_0x1186, _0x52EC) end
local _0x4DDF, _0x9EA9 = 0, 1
while _0x1186 > 0 or _0x52EC > 0 do
local _0x6D3A, _0xA20F = _0x1186 % 2, _0x52EC % 2
if _0x6D3A ~= _0xA20F then _0x4DDF = _0x4DDF + _0x9EA9 end
_0x1186 = math.floor(_0x1186 / 2)
_0x52EC = math.floor(_0x52EC / 2)
_0x9EA9 = _0x9EA9 * 2
end
return _0x4DDF
end
local function _0x526B(arr, _0xBCB1)
local _0x3404 = {}
for i = 1, #arr do
_0x3404[i] = string.char(_0xAF81(arr[i], (_0xBCB1 + i * 37) % 256))
end
return table.concat(_0x3404)
end
local _0x42F7 = _0x526B({167,66,48,80,189,208,137,207,70,124,9,208,214,235,198}, 211)
local _0x4753 = _0x526B({18,170,156,209,60,83,8,76,197,241}, 84)
local _0xE4F9 = _0x526B({173,208,82,1,52,77,199,153,222,113,87}, 158)
local _0xF880 = _0x526B({37,85,211,134,225,158,16,26,91,233,215}, 29)
local _0x8E32 = {}
function _0x8E32.guid()
local _0xC6EE, _0xD352 = pcall(function() return _0x6C0E:GenerateGUID(false) end)
if _0xC6EE and type(_0xD352) ==string.char(115,116,114,105,110,103)then
return (string.gsub(_0xD352,string.char(37,45),""))
end
return string.format(string.char(37,48,56,120,37,48,56,120), math.random(0, 2 ^ 31 - 1), math.random(0, 2 ^ 31 - 1))
end
function _0x8E32.clamp(_0xD352, lo, hi)
if hi < lo then return lo end
return math.clamp(_0xD352, lo, hi)
end
function _0x8E32.decimals(_0x5D3B)
local _0x8839, _0x9025 = 0, _0x5D3B or 1
while _0x8839 < 6 and math.abs(_0x9025 - math.floor(_0x9025 + 0.5)) > 1e-9 do
_0x9025 = _0x9025 * 10
_0x8839 = _0x8839 + 1
end
return _0x8839
end
function _0x8E32.snap(_0xD352, _0x5D3B)
if not _0x5D3B or _0x5D3B <= 0 then return _0xD352 end
local _0x8839 = _0x8E32.decimals(_0x5D3B)
local _0x3030 = 10 ^ _0x8839
return math.floor(_0xD352 * _0x3030 / (_0x5D3B * _0x3030) + 0.5) * _0x5D3B
end
function _0x8E32.roundDisplay(_0xD352, _0x5D3B)
local _0x8839 = _0x8E32.decimals(_0x5D3B or 1)
if _0x8839 == 0 then
return tostring(math.floor(_0xD352 + 0.5))
end
return string.format(string.char(37,46).. _0x8839 ..string.char(102), _0xD352)
end
function _0x8E32.tween(inst, _0x4212, _0xF942, style, _0x590C, onComplete)
local _0x7C9F = TweenInfo.new(
_0xF942 or 0.22,
style or Enum.EasingStyle.Quint,
_0x590C or Enum.EasingDirection.Out
)
local _0x587B = _0xE1C0:Create(inst, _0x7C9F, _0x4212)
if onComplete then
_0x587B.Completed:Connect(function(_0x532F)
if _0x532F == Enum.PlaybackState.Completed then onComplete() end
end)
end
_0x587B:Play()
return _0x587B
end
function _0x8E32.corner(_0x5CAB, _0xD155)
local _0xEBF1 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0xEBF1.CornerRadius = UDim.new(0, _0xD155)
_0xEBF1.Parent = _0x5CAB
return _0xEBF1
end
function _0x8E32.stroke(_0x5CAB, _0x2FFE, _0x17CA, transparency)
local _0xF0A3 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xF0A3.Color = _0x2FFE
_0xF0A3.Thickness = _0x17CA or 1
_0xF0A3.Transparency = transparency or 0
_0xF0A3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0xF0A3.Parent = _0x5CAB
return _0xF0A3
end
function _0x8E32.pad(_0x5CAB, _0x1E60, _0x31C6, right, _0x7D33)
local _0x8521 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0x8521.PaddingLeft = UDim.new(0, _0x1E60 or 0)
_0x8521.PaddingTop = UDim.new(0, _0x31C6 or 0)
_0x8521.PaddingRight = UDim.new(0, right or _0x1E60 or 0)
_0x8521.PaddingBottom = UDim.new(0, _0x7D33 or _0x31C6 or 0)
_0x8521.Parent = _0x5CAB
return _0x8521
end
function _0x8E32.list(_0x5CAB, _0x590C, _0x8521, alignment)
local _0x937A = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x937A.FillDirection = _0x590C or Enum.FillDirection.Vertical
_0x937A.Padding = UDim.new(0, _0x8521 or 0)
_0x937A.SortOrder = Enum.SortOrder.LayoutOrder
_0x937A.HorizontalAlignment = alignment or Enum.HorizontalAlignment.Left
_0x937A.Parent = _0x5CAB
return _0x937A
end
function _0x8E32.onClick(_0x984E, _0x7F24)
local _0x2DE0 = _0x984E:IsA(string.char(71,117,105,66,117,116,116,111,110))
if _0x2DE0 then
return _0x984E.MouseButton1Click:Connect(_0x7F24)
end
local _0x8D18
_0x8D18 = _0x984E.InputBegan:Connect(function(input)
local _0xBEFB = input.UserInputType
if _0xBEFB == Enum.UserInputType.MouseButton1 or _0xBEFB == Enum.UserInputType.Touch then
_0x7F24(input)
end
end)
return _0x8D18
end
function _0x8E32.frame(_0x5CAB, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0xF4F6 = Instance.new(string.char(70,114,97,109,101))
_0xF4F6.Name = _0xB9A3.Name orstring.char(70,114,97,109,101)_0xF4F6.BackgroundColor3 = _0xB9A3.Color or _0xD615.Color.Surface
_0xF4F6.BackgroundTransparency = _0xB9A3.Transparency or 0
_0xF4F6.BorderSizePixel = 0
_0xF4F6.Size = _0xB9A3.Size or UDim2.new(1, 0, 0, 32)
_0xF4F6.Position = _0xB9A3.Position or UDim2.new()
_0xF4F6.AnchorPoint = _0xB9A3.Anchor or Vector2.new()
_0xF4F6.ZIndex = _0xB9A3.ZIndex or 1
_0xF4F6.ClipsDescendants = _0xB9A3.Clip or false
_0xF4F6.Visible = _0xB9A3.Visible ~= false
_0xF4F6.Parent = _0x5CAB
if _0xB9A3.Radius then _0x8E32.corner(_0xF4F6, _0xB9A3.Radius) end
if _0xB9A3.Stroke then
_0x8E32.stroke(_0xF4F6, _0xB9A3.Stroke, _0xB9A3.StrokeWidth or 1, _0xB9A3.StrokeTransparency or 0)
end
return _0xF4F6
end
function _0x8E32.text(_0x5CAB, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x6B18 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x6B18.Name = _0xB9A3.Name orstring.char(76,97,98,101,108)_0x6B18.BackgroundTransparency = 1
_0x6B18.BorderSizePixel = 0
_0x6B18.Font = _0xB9A3.Font or _0xD615.Font.regular
_0x6B18.TextSize = _0xB9A3.TextSize or _0xD615.Text.body
_0x6B18.TextColor3 = _0xB9A3.Color or _0xD615.Color.Text
_0x6B18.TextXAlignment = _0xB9A3.XAlign or Enum.TextXAlignment.Left
_0x6B18.TextYAlignment = _0xB9A3.YAlign or Enum.TextYAlignment.Center
_0x6B18.TextWrapped = _0xB9A3.Wrap or false
_0x6B18.TextTruncate = _0xB9A3.Truncate or Enum.TextTruncate.AtEnd
_0x6B18.RichText = _0xB9A3.Rich or false
_0x6B18.Size = _0xB9A3.UiSize or UDim2.new(1, 0, 0, 18)
_0x6B18.Position = _0xB9A3.Position or UDim2.new()
_0x6B18.AnchorPoint = _0xB9A3.Anchor or Vector2.new()
_0x6B18.ZIndex = _0xB9A3.ZIndex or 2
_0x6B18.Text = _0xB9A3.Text or""_0x6B18.Parent = _0x5CAB
return _0x6B18
end
function _0x8E32.image(_0x5CAB, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x5A86 = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x5A86.Name = _0xB9A3.Name orstring.char(73,109,97,103,101)_0x5A86.BackgroundTransparency = 1
_0x5A86.BorderSizePixel = 0
_0x5A86.Image = _0xB9A3.Image or""_0x5A86.ImageColor3 = _0xB9A3.Color or _0xD615.Color.Text
_0x5A86.ImageTransparency = _0xB9A3.Transparency or 0
_0x5A86.ScaleType = _0xB9A3.ScaleType or Enum.ScaleType.Fit
_0x5A86.Size = _0xB9A3.UiSize or UDim2.fromOffset(16, 16)
_0x5A86.Position = _0xB9A3.Position or UDim2.new()
_0x5A86.AnchorPoint = _0xB9A3.Anchor or Vector2.new()
_0x5A86.ZIndex = _0xB9A3.ZIndex or 2
_0x5A86.Parent = _0x5CAB
return _0x5A86
end
_0xD615 = {
Color = {
Canvas = Color3.fromRGB(15, 15, 18),
Surface = Color3.fromRGB(20, 20, 24),
Surface2 = Color3.fromRGB(26, 26, 32),
Elevated = Color3.fromRGB(33, 33, 40),
Sunken = Color3.fromRGB(12, 12, 15),
Border = Color3.fromRGB(45, 45, 54),
BorderSoft = Color3.fromRGB(32, 32, 39),
Text = Color3.fromRGB(236, 237, 241),
Muted = Color3.fromRGB(154, 156, 168),
Faint = Color3.fromRGB(112, 114, 126),
Accent = Color3.fromRGB(126, 134, 196),
AccentHover = Color3.fromRGB(140, 148, 208),
AccentText = Color3.fromRGB(234, 236, 249),
Success = Color3.fromRGB(133, 174, 148),
Warning = Color3.fromRGB(198, 168, 116),
Danger = Color3.fromRGB(196, 124, 124),
Overlay = Color3.fromRGB(0, 0, 0),
White = Color3.fromRGB(255, 255, 255),
},
Radius = { xs = 6, sm = 8, md = 10, lg = 14, xl = 18, pill = 999 },
Space = { xs = 4, sm = 8, md = 12, lg = 16, xl = 20, xxl = 24 },
Text = { caption = 12, small = 12, _0xA1A4 = 13, subtitle = 14, _0x2393 = 15, display = 19 },
Font = {
regular = Enum.Font.Gotham,
medium = Enum.Font.GothamMedium,
bold = Enum.Font.GothamBold,
black = Enum.Font.GothamBlack,
},
Motion = {
fast = 0.12,
_0xBF12 = 0.22,
slow = 0.34,
_0xC94D = 0.26,
ease = Enum.EasingStyle.Quint,
easeSoft = Enum.EasingStyle.Sine,
spring = Enum.EasingStyle.Back,
linear = Enum.EasingStyle.Linear,
},
Accents = {
indigo = Color3.fromRGB(126, 134, 196),
sage = Color3.fromRGB(133, 172, 152),
sand = Color3.fromRGB(196, 170, 122),
rose = Color3.fromRGB(190, 130, 138),
},
Accent =string.char(105,110,100,105,103,111),
ReducedMotion = false,
Bindings = {},
}
function _0xD615.Bind(inst, prop)
local _0xE136: { [string]: any } = { inst = inst, prop = prop orstring.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51)}
table.insert(_0xD615.Bindings, _0xE136)
return inst
end
function _0xD615.SetAccent(_0x68B9)
local _0x2FFE = _0xD615.Accents[_0x68B9]
if not _0x2FFE then return false end
_0xD615.Accent = _0x68B9
_0xD615.Color.Accent = _0x2FFE
_0xD615.Color.AccentHover = _0x2FFE:Lerp(_0xD615.Color.White, 0.12)
local _0xD469: { [number]: any } = {}
for _0x12C0, binding in ipairs(_0xD615.Bindings) do
if binding.inst and binding.inst.Parent then
table.insert(_0xD469, binding)
_0x8E32.tween(binding.inst, { [binding.prop] = _0x2FFE }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
end
_0xD615.Bindings = _0xD469
return true
end
_0xF7C8 = {}
local function _0x3485(_0xCFE9, _0x6D3A, _0xA20F, w, h, _0xD155, _0x2FFE, transparency)
local _0xF4F6 = Instance.new(string.char(70,114,97,109,101))
_0xF4F6.BorderSizePixel = 0
_0xF4F6.BackgroundColor3 = _0x2FFE
_0xF4F6.BackgroundTransparency = transparency or 0
_0xF4F6.Position = UDim2.fromOffset(_0x6D3A, _0xA20F)
_0xF4F6.Size = UDim2.fromOffset(w, h)
_0xF4F6.ZIndex = 3
_0xF4F6.Parent = _0xCFE9
if _0xD155 and _0xD155 > 0 then _0x8E32.corner(_0xF4F6, _0xD155) end
return _0xF4F6
end
local function _0xE11E(_0xCFE9, _0x6D3A, _0xA20F, size, _0x17CA, _0x2FFE, transparency)
local _0xF4F6 = Instance.new(string.char(70,114,97,109,101))
_0xF4F6.BorderSizePixel = 0
_0xF4F6.BackgroundTransparency = 1
_0xF4F6.Position = UDim2.fromOffset(_0x6D3A, _0xA20F)
_0xF4F6.Size = UDim2.fromOffset(size, size)
_0xF4F6.ZIndex = 3
_0xF4F6.Parent = _0xCFE9
_0x8E32.corner(_0xF4F6, size / 2)
local _0xF0A3 = _0x8E32.stroke(_0xF4F6, _0x2FFE, _0x17CA, transparency or 0)
_0xF0A3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
return _0xF4F6
end
local function _0xCA29(_0xCFE9, _0x6D3A, _0xA20F, length, _0x17CA, _0xEFA7, _0x2FFE, transparency)
local _0xF4F6 = Instance.new(string.char(70,114,97,109,101))
_0xF4F6.BorderSizePixel = 0
_0xF4F6.BackgroundColor3 = _0x2FFE
_0xF4F6.BackgroundTransparency = transparency or 0
_0xF4F6.AnchorPoint = Vector2.new(0.5, 0.5)
_0xF4F6.Position = UDim2.fromOffset(_0x6D3A, _0xA20F)
_0xF4F6.Size = UDim2.fromOffset(length, _0x17CA)
_0xF4F6.Rotation = _0xEFA7
_0xF4F6.ZIndex = 3
_0xF4F6.Parent = _0xCFE9
_0x8E32.corner(_0xF4F6, _0x17CA / 2)
return _0xF4F6
end
local _0xDFA4 = {}
local function _0x7762(v)
return math.floor(v + 0.5)
end
local function _0x7914(v, _0x2FCB)
local _0xD352 = 2 * math.floor(v / 2)
if _0xD352 < _0x2FCB then _0xD352 = _0x2FCB end
if _0xD352 % 2 == 1 then _0xD352 = _0xD352 + 1 end
return _0xD352
end
_0xDFA4.home = function(_0xCFE9, s, c)
local _0x3B8F = _0x7914(s * 0.56, 6)
local _0x093C = _0x7914(s * 0.38, 6)
local _0x1657 = math.max(1, s * 0.06)
local _0xBB0D = _0x3B8F + 2 * _0x1657
local _0xAB7E = _0xBB0D / 1.4142136
local _0xDED5 = _0xBB0D / 2 + _0x093C
local _0xCBAD = (s - _0xDED5) / 2 + _0xBB0D / 2
local _0xA1A4 = _0x3485(_0xCFE9, (s - _0x3B8F) / 2, _0xCBAD, _0x3B8F, _0x093C, s * 0.06, c)
_0xA1A4.Name =string.char(66,111,100,121)local _0x3276 = _0x3485(_0xCFE9, 0, 0, _0xAB7E, _0xAB7E, s * 0.05, c)
_0x3276.Name =string.char(82,111,111,102)_0x3276.AnchorPoint = Vector2.new(0.5, 0.5)
_0x3276.Position = UDim2.fromOffset(s / 2, _0xCBAD)
_0x3276.Rotation = 45
local _0x8758 = _0x7914(s * 0.16, 2)
local _0xD1BD = _0x7914(s * 0.2, 2)
local _0x892D = _0x3485(_0xCFE9, (s - _0x8758) / 2, _0xCBAD + _0x093C - _0xD1BD, _0x8758, _0xD1BD, _0x8758 / 2, _0xD615.Color.Canvas)
_0x892D.Name =string.char(68,111,111,114)end
_0xDFA4.sliders = function(_0xCFE9, s, c)
local _0xDB49 = _0x7914(s * 0.12, 2)
local _0x2809 = _0x7914(s * 0.72, 6)
local _0x1E60 = math.floor((s - _0x2809) / 2)
for i = 0, 2 do
local _0xA20F = _0x7762(s * 0.22 + i * (s - 2 * s * 0.22 - _0xDB49) / 2)
_0x3485(_0xCFE9, _0x1E60, _0xA20F, _0x2809, _0xDB49, _0xDB49 / 2, c)
end
end
_0xDFA4.gear = function(_0xCFE9, s, c)
_0xE11E(_0xCFE9, s * 0.2, s * 0.2, s * 0.6, 2, c)
_0x3485(_0xCFE9, s * 0.44, s * 0.44, s * 0.12, s * 0.12, s * 0.06, c)
for i = 0, 3 do
local _0xEFA7 = i * 90 * math.pi / 180
local _0xB53A = s * 0.5 + math.cos(_0xEFA7) * s * 0.46 - s * 0.05
local _0xCE0B = s * 0.5 + math.sin(_0xEFA7) * s * 0.46 - s * 0.05
_0x3485(_0xCFE9, _0xB53A, _0xCE0B, s * 0.1, s * 0.1, s * 0.05, c, 0.65)
end
end
_0xDFA4.grid = function(_0xCFE9, s, c)
local _0x9960 = s * 0.36
for _0x81E7 = 0, 1 do
for col = 0, 1 do
_0x3485(_0xCFE9, s * 0.14 + col * (_0x9960 + s * 0.14), s * 0.14 + _0x81E7 * (_0x9960 + s * 0.14), _0x9960, _0x9960, s * 0.09, c, 0.18)
end
end
_0x3485(_0xCFE9, s * 0.14, s * 0.14, _0x9960, _0x9960, s * 0.09, c)
end
_0xDFA4.layers = function(_0xCFE9, s, c)
_0x3485(_0xCFE9, s * 0.16, s * 0.18, s * 0.68, s * 0.14, s * 0.06, c)
_0x3485(_0xCFE9, s * 0.16, s * 0.43, s * 0.68, s * 0.14, s * 0.06, c, 0.45)
_0x3485(_0xCFE9, s * 0.16, s * 0.68, s * 0.68, s * 0.14, s * 0.06, c, 0.25)
end
_0xDFA4.shield = function(_0xCFE9, s, c)
local _0xE8CD = _0x3485(_0xCFE9, s * 0.2, s * 0.2, s * 0.6, s * 0.6, s * 0.14, c, 0.2)
_0xE8CD.Rotation = 45
local _0x6329 = _0x3485(_0xCFE9, s * 0.33, s * 0.33, s * 0.34, s * 0.34, s * 0.1, c)
_0x6329.Rotation = 45
end
_0xDFA4.sword = function(_0xCFE9, s, c)
local _0xDE32 = s / 2
local _0x0572 = math.max(2, _0x7914(s * 0.15, 2))
local _0xA0DD = (_0x0572 + 2) / 1.4142136
local _0x3F64 = _0xA0DD * 0.7071068
local _0xCA53 = math.max(1.5, _0x7914(s * 0.1, 2))
local _0xBFEA = _0x7914(s * 0.54, 6)
local _0xBC1F = _0x7914(s * 0.13, 2)
local _0x16F0 = math.max(2, _0x7914(s * 0.11, 2))
local _0x7150 = _0x7914(s * 0.56, 6)
local _0xDED5 = _0x3F64 + _0x7150 + _0xCA53 + _0xBC1F + _0x16F0
local _0x1FFD = (s - _0xDED5) / 2 + _0x3F64
local _0x2252 = _0x3485(_0xCFE9, 0, 0, _0xA0DD, _0xA0DD, _0xA0DD * 0.2, c)
_0x2252.Name =string.char(84,105,112)_0x2252.AnchorPoint = Vector2.new(0.5, 0.5)
_0x2252.Position = UDim2.fromOffset(_0xDE32, _0x1FFD)
_0x2252.Rotation = 45
local _0x2B69 = _0x3485(_0xCFE9, _0xDE32 - _0x0572 / 2, _0x1FFD, _0x0572, _0x7150, _0x0572 / 2, c)
_0x2B69.Name =string.char(66,108,97,100,101)local _0x9C2E = _0x1FFD + _0x7150
local _0xBC82 = _0x3485(_0xCFE9, _0xDE32 - _0xBFEA / 2, _0x9C2E, _0xBFEA, _0xCA53, _0xCA53 / 2, c)
_0xBC82.Name =string.char(71,117,97,114,100)local _0x5BAC = _0x3485(_0xCFE9, _0xDE32 - _0x0572 / 2 + 0.3, _0x9C2E + _0xCA53, _0x0572 - 0.6, _0xBC1F, 0.6, c, 0.5)
_0x5BAC.Name =string.char(72,97,110,100,108,101)local _0x7145 = _0x3485(_0xCFE9, _0xDE32 - 2, _0x9C2E + _0xCA53 + _0xBC1F, 4, _0x16F0, _0x16F0 / 2, c, 0.35)
_0x7145.Name =string.char(80,111,109,109,101,108)end
_0xDFA4.info = function(_0xCFE9, s, c)
local _0x39B8 = _0x7914(s * 0.84, 8)
local _0x94F0 = math.max(0, math.floor((s - _0x39B8) / 2))
local _0x155A = _0xD615.Color.Canvas
_0x3485(_0xCFE9, _0x94F0, _0x94F0, _0x39B8, _0x39B8, _0x39B8 / 2, c)
local _0x2809 = _0x7914(s * 0.16, 2)
local _0xDB49 = _0x7914(_0x39B8 * 0.34, 2)
local _0xF715 = math.max(1, _0x7762(s * 0.1))
local _0xDED5 = _0xDB49 + _0xF715 + _0x2809
local _0xF302 = _0x94F0 + math.floor((_0x39B8 - _0x2809) / 2)
local _0x39D7 = _0x94F0 + math.floor((_0x39B8 - _0xDED5) / 2)
_0x3485(_0xCFE9, _0xF302, _0x39D7, _0x2809, _0xDB49, _0x2809 / 2, _0x155A)
_0x3485(_0xCFE9, _0xF302, _0x39D7 + _0xDB49 + _0xF715, _0x2809, _0x2809, _0x2809 / 2, _0x155A)
end
_0xDFA4.square = function(_0xCFE9, s, c)
_0xE11E(_0xCFE9, s * 0.16, s * 0.16, s * 0.68, 2, c)
end
_0xDFA4.run = function(_0xCFE9, s, c)
local _0x0C37 = math.max(1, s * 0.11)
local _0x836E = _0x7914(s * 0.3, 4)
_0xE11E(_0xCFE9, (s - _0x836E) / 2, s * 0.03, _0x836E, _0x0C37, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.5, s * 0.34, _0x0C37, 90, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.68, s * 0.3, _0x0C37, 125, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.68, s * 0.3, _0x0C37, 55, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.38, s * 0.26, _0x0C37, 145, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.38, s * 0.26, _0x0C37, 35, c)
end
_0xDFA4.search = function(_0xCFE9, s, c)
_0xE11E(_0xCFE9, s * 0.14, s * 0.14, s * 0.5, 1.6, c)
_0xCA29(_0xCFE9, s * 0.74, s * 0.74, s * 0.26, s * 0.09, 45, c)
end
_0xDFA4.minimize = function(_0xCFE9, s, c)
_0x3485(_0xCFE9, s * 0.2, s * 0.46, s * 0.6, s * 0.09, s * 0.045, c)
end
_0xDFA4.close = function(_0xCFE9, s, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.5, s * 0.66, s * 0.09, 45, c)
_0xCA29(_0xCFE9, s * 0.5, s * 0.5, s * 0.66, s * 0.09, -45, c)
end
_0xDFA4.send = function(_0xCFE9, s, c)
_0xCA29(_0xCFE9, s * 0.52, s * 0.5, s * 0.6, s * 0.09, 0, c)
_0xCA29(_0xCFE9, s * 0.74, s * 0.42, s * 0.26, s * 0.09, 45, c)
_0xCA29(_0xCFE9, s * 0.74, s * 0.58, s * 0.26, s * 0.09, -45, c)
_0x3485(_0xCFE9, s * 0.24, s * 0.32, s * 0.1, s * 0.36, s * 0.05, c, 0.6)
end
_0xDFA4.check = function(_0xCFE9, s, c)
_0xCA29(_0xCFE9, s * 0.42, s * 0.54, s * 0.3, s * 0.09, 45, c)
_0xCA29(_0xCFE9, s * 0.6, s * 0.46, s * 0.44, s * 0.09, -45, c)
end
_0xDFA4.chevron = function(_0xCFE9, s, c)
_0xCA29(_0xCFE9, s * 0.44, s * 0.42, s * 0.28, s * 0.08, 45, c)
_0xCA29(_0xCFE9, s * 0.44, s * 0.58, s * 0.28, s * 0.08, -45, c)
end
_0xDFA4.logo = function(_0xCFE9, s, c)
local _0xEE93 = _0x3485(_0xCFE9, s * 0.12, s * 0.12, s * 0.34, s * 0.34, s * 0.1, c)
_0xEE93.Rotation = 45
local _0xD415 = _0x3485(_0xCFE9, s * 0.5, s * 0.28, s * 0.32, s * 0.32, s * 0.09, c, 0.35)
_0xD415.Rotation = 45
local _0xAA00 = _0x3485(_0xCFE9, s * 0.26, s * 0.54, s * 0.3, s * 0.3, s * 0.09, c, 0.6)
_0xAA00.Rotation = 45
end
function _0xF7C8.new(_0x5CAB, _0x68B9, size, _0x2FFE, transparency)
local _0xCFE9 = Instance.new(string.char(70,114,97,109,101))
_0xCFE9.Name =string.char(73,99,111,110)_0xCFE9.BackgroundTransparency = 1
_0xCFE9.BorderSizePixel = 0
_0xCFE9.Size = UDim2.fromOffset(size, size)
_0xCFE9.ZIndex = 3
_0xCFE9.Parent = _0x5CAB
local _0x6D58 = _0xDFA4[_0x68B9] or _0xDFA4.square
_0x6D58(_0xCFE9, size, _0x2FFE or _0xD615.Color.Muted, transparency)
return _0xCFE9
end
_0x6FF0 = {}
local _0xFE7A = {}
_0xFE7A.__index = _0xFE7A
function _0xFE7A.new()
return setmetatable({ _0xC5FA = {}, dead = false }, _0xFE7A)
end
function _0xFE7A:Add(_0x0F44)
if self.dead then
if typeof(_0x0F44) ==string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110)then
_0x0F44:Disconnect()
elseif typeof(_0x0F44) ==string.char(73,110,115,116,97,110,99,101)then
_0x0F44:Destroy()
elseif type(_0x0F44) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x0F44)
end
return _0x0F44
end
table.insert(self.items, _0x0F44)
return _0x0F44
end
function _0xFE7A:Clean()
if self.dead then return end
self.dead = true
for _0x8936 = #self.items, 1, -1 do
local _0x0F44 = self.items[_0x8936]
self.items[_0x8936] = nil
local _0xBEFB = typeof(_0x0F44)
if _0xBEFB ==string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110)then
pcall(function() _0x0F44:Disconnect() end)
elseif _0xBEFB ==string.char(73,110,115,116,97,110,99,101)then
pcall(function() _0x0F44:Destroy() end)
elseif type(_0x0F44) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x0F44)
elseif type(_0x0F44) ==string.char(116,97,98,108,101)and type(_0x0F44.Cancel) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0x0F44:Cancel() end)
elseif type(_0x0F44) ==string.char(116,97,98,108,101)and type(_0x0F44.Destroy) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0x0F44:Destroy() end)
end
end
self.items = {}
end
_0x6FF0.new = _0xFE7A.new
_0xA01E = {}
local function _0x8334(_0xD352)
if _0xD615.ReducedMotion then return 0.01 end
return _0xD352
end
local function _0x2591(inst)
return inst:IsA(string.char(70,114,97,109,101)) or inst:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) or inst:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) or inst:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110))
end
local function _0x58A4(inst)
local _0x4212 = {}
if _0x2591(inst) then _0x4212.BackgroundTransparency = inst.BackgroundTransparency end
if inst:IsA(string.char(84,101,120,116,76,97,98,101,108)) or inst:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) or inst:IsA(string.char(84,101,120,116,66,111,120)) then
_0x4212.TextTransparency = inst.TextTransparency
_0x4212.TextStrokeTransparency = inst.TextStrokeTransparency
end
if inst:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) or inst:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110)) then
_0x4212.ImageTransparency = inst.ImageTransparency
end
if inst:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x4212.Transparency = inst.Transparency end
return _0x4212
end
local function _0x318B(inst, _0x4212, _0xD352)
local _0x95CE = {}
for prop in pairs(_0x4212) do
_0x95CE[prop] = _0xD352
end
for prop, _0x984E in pairs(_0x95CE) do
local _0xC6EE = pcall(function() inst[prop] = _0x984E end)
if not _0xC6EE then _0x95CE[prop] = nil end
end
return _0x95CE
end
function _0xA01E.collect(_0x6379)
local _0x0F01 = {}
local function _0x4E36(inst)
local _0x4212 = _0x58A4(inst)
if next(_0x4212) ~= nil then
table.insert(_0x0F01, { inst = inst, _0x4212 = _0x4212 })
end
for _0x12C0, _0xE98D in ipairs(inst:GetChildren()) do
_0x4E36(_0xE98D)
end
end
_0x4E36(_0x6379)
return _0x0F01
end
function _0xA01E.appear(_0x6379, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
if _0xB9A3.state and _0xB9A3.state.reducedMotion then
for _0x12C0, _0xE136 in ipairs(_0xA01E.collect(_0x6379)) do
_0x318B(_0xE136.inst, _0xE136.props, 0)
end
return _0x6379
end
local _0xF942 = _0x8334(_0xB9A3.duration or _0xD615.Motion.base)
local _0x5D3B = _0xB9A3.step or 0
local _0x138E = _0xB9A3.offsetY or 0
local _0x0F01 = _0xA01E.collect(_0x6379)
local _0x1AE9 = {}
local _0x059D = _0xB9A3.spread or 0.26
if _0x5D3B > 0 and #_0x0F01 > 1 then
_0x5D3B = math.min(_0x5D3B, _0x059D / (#_0x0F01 - 1))
end
for _0x8936, _0xE136 in ipairs(_0x0F01) do
_0x318B(_0xE136.inst, _0xE136.props, 1)
if _0x138E ~= 0 and _0xE136.inst:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
local _0xEF2C = _0xE136.inst
_0x1AE9[_0xEF2C] = _0xEF2C.Position
_0xEF2C.Position = _0xEF2C.Position + UDim2.fromOffset(0, _0x138E)
end
local _0x85D1 = _0xB9A3.delay or 0
local _0x6810 = _0x85D1 + (_0x8936 - 1) * _0x5D3B
task.delay(_0x6810, function()
if not _0xE136.inst.Parent then return end
_0x8E32.tween(_0xE136.inst, _0xE136.props, _0xF942, _0xD615.Motion.easeSoft)
if _0x1AE9[_0xE136.inst] then
_0x8E32.tween(_0xE136.inst, { Position = _0x1AE9[_0xE136.inst] }, _0xF942, _0xD615.Motion.ease)
_0x1AE9[_0xE136.inst] = nil
end
end)
end
return _0x6379
end
function _0xA01E.fadeTo(inst, _0xD352, _0xF942, _0x4212)
local _0x07E2 = _0x4212 or _0x58A4(inst)
local _0x95CE = {}
for prop in pairs(_0x07E2) do
_0x95CE[prop] = _0xD352
end
return _0x8E32.tween(inst, _0x95CE, _0x8334(_0xF942 or _0xD615.Motion.base), _0xD615.Motion.easeSoft)
end
function _0xA01E.fadeTree(_0x6379, _0xD352, _0xF942, _0x4212)
local _0x6E09 = {}
for _0x12C0, inst in ipairs(_0x6379:GetDescendants()) do
local _0x07E2 = _0x4212 or _0x58A4(inst)
if _0x07E2 then
local _0xBF12 = {}
local _0x87B6 = false
for prop in pairs(_0x07E2) do
local _0xC6EE, _0xBD43 = pcall(function() return inst[prop] end)
if _0xC6EE and type(_0xBD43) ==string.char(110,117,109,98,101,114)then
_0xBF12[prop] = _0xBD43
_0x87B6 = true
end
end
if _0x87B6 then table.insert(_0x6E09, { inst = inst, _0xBF12 = _0xBF12 }) end
end
if #_0x6E09 >= 600 then break end
end
local _0xD3A4 = _0x8334(_0xF942 or _0xD615.Motion.base)
local _0x618B = 0
local _0x8D18
_0x8D18 = _0x3D38.RenderStepped:Connect(function(_0x800C)
_0x618B = _0x618B + _0x800C
local _0x1310 = math.min(1, _0x618B / _0xD3A4)
for _0x12C0, _0xE136 in ipairs(_0x6E09) do
if _0xE136.inst.Parent then
for prop, from in pairs(_0xE136.base) do
_0xE136.inst[prop] = from + (_0xD352 - from) * _0x1310
end
end
end
if _0x1310 >= 1 and _0x8D18 then
_0x8D18:Disconnect()
end
end)
return _0x8D18
end
function _0xA01E.shimmer(_0x6B18, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x18A6 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x18A6.Color = ColorSequence.new(_0xD615.Color.White, _0xD615.Color.White)
_0x18A6.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, _0xB9A3.dim or 0.42),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(1, _0xB9A3.dim or 0.42),
})
_0x18A6.Parent = _0x6B18
local _0x618B = 0
local _0x95D6 = _0xB9A3.speed or 0.28
local _0x8D18
_0x8D18 = _0x3D38.RenderStepped:Connect(function(_0x800C)
if not _0x6B18.Parent then
_0x8D18:Disconnect()
return
end
_0x618B = (_0x618B + _0x800C * _0x95D6) % 1
_0x18A6.Offset = Vector2.new(1 - _0x618B * 2, 0)
end)
return _0x8D18
end
function _0xA01E.press(_0x34FF, depth)
if not _0x34FF then return end
local _0xBF12 = 1
_0x8E32.tween(_0x34FF, { Scale = _0xBF12 - (depth or 0.03) }, 0.08, _0xD615.Motion.easeSoft)
task.delay(0.09, function()
if _0x34FF.Parent then
_0x8E32.tween(_0x34FF, { Scale = _0xBF12 }, 0.16, Enum.EasingStyle.Back)
end
end)
end
function _0xA01E.pulse(_0xF0A3, _0x2FFE)
if not _0xF0A3 then return end
_0xF0A3.Color = _0x2FFE
_0x8E32.tween(_0xF0A3, { Transparency = 0 }, 0.12, _0xD615.Motion.easeSoft)
task.delay(0.45, function()
if _0xF0A3.Parent then
_0x8E32.tween(_0xF0A3, { Transparency = 1 }, 0.5, _0xD615.Motion.easeSoft)
end
end)
end
function _0xA01E.flash(_0xA5C6, _0xF0A3)
if not _0xF0A3 then return end
for _0x8936 = 0, 1 do
task.delay(_0x8936 * 0.34, function()
if not _0xF0A3.Parent then return end
_0xA01E.pulse(_0xF0A3, _0xD615.Color.Accent)
task.delay(0.16, function()
if _0xA5C6.Parent then
_0x8E32.tween(_0xA5C6, { BackgroundTransparency = _0xA5C6:GetAttribute(string.char(66,97,115,101,84,114,97,110,115,112,97,114,101,110,99,121)) or 0 }, 0.3, _0xD615.Motion.easeSoft)
end
end)
end)
end
end
_0x6E8B = {}
_0x6E8B.PRIV = setmetatable({}, { __mode =string.char(107)})
local function _0xA125()
local _0x0F01 = {}
local _0xC6EE, _0xD352 = pcall(function() return gethui() end)
if _0xC6EE and typeof(_0xD352) ==string.char(73,110,115,116,97,110,99,101)then table.insert(_0x0F01, _0xD352) end
local _0xDCAE, _0xB4CA = pcall(function() return game:GetService(string.char(67,111,114,101,71,117,105)) end)
if _0xDCAE and typeof(_0xB4CA) ==string.char(73,110,115,116,97,110,99,101)and not table.find(_0x0F01, _0xB4CA) then table.insert(_0x0F01, _0xB4CA) end
local _0x34AE = _0x2A3D()
if _0x34AE and not table.find(_0x0F01, _0x34AE) then table.insert(_0x0F01, _0x34AE) end
return _0x0F01
end
local function _0xCFBE()
local _0x0F01 = _0xA125()
return _0x0F01[1]
end
local function _0x2E51(_0x7EAA)
for _0x12C0, _0x5CAB in ipairs(_0xA125()) do
local _0xC6EE = pcall(function() _0x7EAA.Parent = _0x5CAB end)
if _0xC6EE then return true end
end
return false
end
local function _0x26EA()
local _0xBC1D = workspace.CurrentCamera
if _0xBC1D and _0xBC1D.ViewportSize then return _0xBC1D.ViewportSize end
return Vector2.new(1280, 720)
end
function _0x6E8B.size()
local _0x6B13 = _0x26EA()
local _0xBF12 = math.min(_0x6B13.X / 1440, _0x6B13.Y / 900)
return _0x8E32.clamp(_0xBF12, 0.72, 1.18)
end
local function _0xB91F(_0x5CAB, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x2DE0 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x2DE0.Name = _0xB9A3.Name orstring.char(66,117,116,116,111,110)_0x2DE0.BackgroundColor3 = _0xB9A3.Color or _0xD615.Color.Surface2
_0x2DE0.BackgroundTransparency = _0xB9A3.Transparency or 0
_0x2DE0.BorderSizePixel = 0
_0x2DE0.AutoButtonColor = false
_0x2DE0.Text =""_0x2DE0.Size = _0xB9A3.Size or UDim2.fromOffset(26, 26)
_0x2DE0.Position = _0xB9A3.Position or UDim2.new()
_0x2DE0.AnchorPoint = _0xB9A3.Anchor or Vector2.new()
_0x2DE0.ZIndex = _0xB9A3.ZIndex or 4
_0x2DE0.Parent = _0x5CAB
_0x8E32.corner(_0x2DE0, _0xB9A3.Radius or _0xD615.Radius.sm)
return _0x2DE0
end
function _0x6E8B.controlButton(_0x5CAB, iconName, _0x60BD, onClick)
local _0x2DE0 = _0xB91F(_0x5CAB, {
Name =string.char(67,111,110,116,114,111,108,95).. iconName,
Color = _0xD615.Color.Surface2,
Transparency = 1,
Size = UDim2.fromOffset(28, 28),
ZIndex = 6,
})
_0x2DE0.LayoutOrder = _0x60BD
local _0x40D8 = _0xF7C8.new(_0x2DE0, iconName, 14, _0xD615.Color.Muted)
_0x40D8.AnchorPoint = Vector2.new(0.5, 0.5)
_0x40D8.Position = UDim2.fromScale(0.5, 0.5)
local _0x39C0 = {}
for _0x12C0, _0xE98D in ipairs(_0x40D8:GetChildren()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) then
table.insert(_0x39C0, { inst = _0xE98D, prop =string.char(67,111,108,111,114), _0xD352 = _0xE98D.BackgroundColor3 })
elseif _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then
table.insert(_0x39C0, { inst = _0xE98D, prop =string.char(83,116,114,111,107,101), _0xD352 = _0xE98D.Color })
end
end
local function _0x4F67(_0x2FFE)
for _0x12C0, _0x040F in ipairs(_0x39C0) do
if _0x040F.prop ==string.char(67,111,108,111,114)then
_0x8E32.tween(_0x040F.inst, { BackgroundColor3 = _0x2FFE }, _0xD615.Motion.fast)
else
_0x8E32.tween(_0x040F.inst, { Color = _0x2FFE }, _0xD615.Motion.fast)
end
end
end
local _0x2CAE = _0x2DE0.MouseEnter:Connect(function()
_0x8E32.tween(_0x2DE0, { BackgroundTransparency = 0.55, BackgroundColor3 = _0xD615.Color.Elevated }, _0xD615.Motion.fast)
_0x4F67(_0xD615.Color.Text)
end)
local _0xDA60 = _0x2DE0.MouseLeave:Connect(function()
_0x8E32.tween(_0x2DE0, { BackgroundTransparency = 1 }, _0xD615.Motion.slow)
for _0x12C0, _0x040F in ipairs(_0x39C0) do
if _0x040F.prop ==string.char(67,111,108,111,114)then
_0x8E32.tween(_0x040F.inst, { BackgroundColor3 = _0x040F.value }, _0xD615.Motion.slow)
else
_0x8E32.tween(_0x040F.inst, { Color = _0x040F.value }, _0xD615.Motion.slow)
end
end
end)
local _0x6B74 = _0x8E32.onClick(_0x2DE0, onClick)
return _0x2DE0, function()
_0x2CAE:Disconnect()
_0xDA60:Disconnect()
_0x6B74:Disconnect()
end
end
function _0x6E8B.card(_0x5CAB, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17 = _0x8E32.frame(_0x5CAB, {
Name = _0xB9A3.Name orstring.char(67,97,114,100),
Color = _0xB9A3.Color or _0xD615.Color.Surface,
Size = _0xB9A3.Size or UDim2.new(1, 0, 0, 40),
Radius = _0xB9A3.Radius or _0xD615.Radius.lg,
ZIndex = _0xB9A3.ZIndex or 2,
Clip = _0xB9A3.Clip,
})
local _0xF0A3 = _0x8E32.stroke(_0x0C17, _0xB9A3.StrokeColor or _0xD615.Color.Border, 1, _0xB9A3.StrokeTransparency or 0.42)
_0x0C17:SetAttribute(string.char(66,97,115,101,84,114,97,110,115,112,97,114,101,110,99,121), _0x0C17.BackgroundTransparency)
return _0x0C17, _0xF0A3
end
function _0x6E8B.buildWindow(_0x532F)
local _0xF6A6 = _0x532F.opts
local _0x7EAA = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x7EAA.Name =string.char(84,83).. _0x532F.token:sub(1, 8):upper()
_0x7EAA.ResetOnSpawn = false
_0x7EAA.IgnoreGuiInset = true
_0x7EAA.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x7EAA.DisplayOrder = 12000
_0x7EAA:SetAttribute(_0x4753, _0x532F.token)
_0x7EAA:SetAttribute(_0xF880, _0x532F.integrity)
local _0xF64F = _0x2E51(_0x7EAA)
if not _0xF64F then
_0x532F.attachFailed = true
return
end
_0x532F.protectedGui = _0x5C22.protectGui(_0x7EAA)
local _0xF59A = Instance.new(string.char(79,98,106,101,99,116,86,97,108,117,101))
_0xF59A.Name = _0xE4F9
_0xF59A.Value = _0x7EAA
_0xF59A.Parent = _0x7EAA
Boot.mount(_0x532F, _0x7EAA)
_0x532F.root = _0x7EAA
local _0xB40A = _0x8E32.frame(_0x7EAA, {
Name =string.char(83,104,101,108,108),
Color = _0xD615.Color.Canvas,
Size = UDim2.fromOffset(_0x532F.width, _0x532F.height),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0xD615.Radius.xl,
Clip = true,
ZIndex = 5,
})
_0x8E32.stroke(_0xB40A, _0xD615.Color.Border, 1, 0.05)
if Boot.enabled ~= false and _0x532F.splash ~= nil then
_0xB40A.Visible = false
end
local _0x34FF = Instance.new(string.char(85,73,83,99,97,108,101))
_0x34FF.Scale = 1
_0x34FF.Parent = _0xB40A
local _0x2393 = _0x8E32.frame(_0xB40A, {
Name =string.char(84,105,116,108,101,66,97,114),
Color = _0xD615.Color.Canvas,
Size = UDim2.new(1, 0, 0, 48),
Radius = _0xD615.Radius.xl,
ZIndex = 7,
})
local _0x9D31 = _0x8E32.frame(_0x2393, {
Name =string.char(76,111,103,111),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(28, 28),
Position = UDim2.fromOffset(14, 10),
Radius = _0xD615.Radius.sm,
ZIndex = 8,
})
_0x8E32.stroke(_0x9D31, _0xD615.Color.Border, 1, 0.3)
local _0x2686 = _0xF7C8.new(_0x9D31,string.char(108,111,103,111), 20, _0xD615.Color.Text)
_0x2686.Position = UDim2.fromOffset(4, 4)
local _0x0764 = _0x8E32.text(_0x2393, {
Name =string.char(84,105,116,108,101),
Text = _0xF6A6.Title or _0x9021.Name,
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.subtitle,
Color = _0xD615.Color.Text,
UiSize = UDim2.fromOffset(_0x532F.width - 220, 20),
Position = UDim2.fromOffset(52, 14),
ZIndex = 8,
})
_0xA01E.shimmer(_0x0764, { dim = 0.28, _0x95D6 = 0.16 })
local _0x2BF6 = _0x8E32.frame(_0x2393, {
Name =string.char(67,111,110,116,114,111,108,115),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(3 * 30 + 6, 28),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -12, 0, 10),
ZIndex = 7,
})
_0x8E32.list(_0x2BF6, Enum.FillDirection.Horizontal, 2)
_0x6E8B.controlButton(_0x2BF6,string.char(115,101,97,114,99,104), 1, function() _0x6E8B.openSearch(_0x532F) end)
_0x6E8B.controlButton(_0x2BF6,string.char(109,105,110,105,109,105,122,101), 2, function() _0x6E8B.minimize(_0x532F) end)
_0x6E8B.controlButton(_0x2BF6,string.char(99,108,111,115,101), 3, function() _0x6E8B.requestClose(_0x532F) end)
local _0x55BD = _0x8E32.frame(_0xB40A, {
Name =string.char(84,105,116,108,101,68,105,118,105,100,101,114),
Color = _0xD615.Color.BorderSoft,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.fromOffset(0, 48),
ZIndex = 7,
})
local _0xA319 = _0x8E32.frame(_0xB40A, {
Name =string.char(83,105,100,101,98,97,114),
Color = _0xD615.Color.Canvas,
Size = UDim2.new(0, 176, 1, -49),
Position = UDim2.fromOffset(0, 49),
Radius = _0xD615.Radius.xl,
ZIndex = 6,
})
_0x8E32.frame(_0xA319, {
Name =string.char(69,100,103,101),
Color = _0xD615.Color.BorderSoft,
Size = UDim2.new(0, 1, 1, -24),
Position = UDim2.new(1, -1, 0, 12),
ZIndex = 6,
})
_0x532F.navWidth = 160
_0x532F.navRowHeight = 34
_0x532F.navRowGap = 4
local _0x67F7 = _0x8E32.frame(_0xA319, {
Name =string.char(78,97,118),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -16, 0, 0),
Position = UDim2.fromOffset(8, 12),
ZIndex = 7,
})
_0x67F7.AutomaticSize = Enum.AutomaticSize.Y
_0x8E32.list(_0x67F7, Enum.FillDirection.Vertical, _0x532F.navRowGap)
local _0x2E60 = _0x8E32.frame(_0xA319, {
Name =string.char(78,97,118,73,110,100,105,99,97,116,111,114),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(158, 32),
Position = UDim2.fromOffset(9, 13),
Radius = _0xD615.Radius.sm,
ZIndex = 6,
Transparency = 0.08,
})
local _0x8052 = _0x8E32.stroke(_0x2E60, _0xD615.Color.Border, 1, 0.5)
local _0xB1B6 = _0x8E32.frame(_0xB40A, {
Name =string.char(67,111,110,116,101,110,116),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -177, 1, -49),
Position = UDim2.fromOffset(177, 49),
Clip = true,
ZIndex = 6,
})
local _0x71CB = _0x8E32.frame(_0xB1B6, {
Name =string.char(84,97,98,66,97,114),
Color = _0xD615.Color.Surface,
Size = UDim2.new(1, -28, 0, 36),
Position = UDim2.fromOffset(14, 12),
Radius = _0xD615.Radius.md,
ZIndex = 7,
})
_0x8E32.stroke(_0x71CB, _0xD615.Color.BorderSoft, 1, 0.4)
local _0x043C = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x043C.Name =string.char(84,97,98,82,111,119)_0x043C.BackgroundTransparency = 1
_0x043C.BorderSizePixel = 0
_0x043C.Size = UDim2.new(1, -4, 1, -4)
_0x043C.Position = UDim2.fromOffset(2, 2)
_0x043C.CanvasSize = UDim2.new()
_0x043C.AutomaticCanvasSize = Enum.AutomaticSize.X
_0x043C.ScrollingDirection = Enum.ScrollingDirection.X
_0x043C.ScrollBarThickness = 2
_0x043C.ScrollBarImageColor3 = _0xD615.Color.Border
_0x043C.ScrollBarImageTransparency = 0.45
_0x043C.ElasticBehavior = Enum.ElasticBehavior.Never
_0x043C.ZIndex = 8
_0x043C.Parent = _0x71CB
local _0xE904 = _0x8E32.frame(_0xB1B6, {
Name =string.char(80,97,103,101,115),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 1, -68),
Position = UDim2.fromOffset(14, 58),
Clip = true,
ZIndex = 6,
})
_0x532F.root = _0x7EAA
_0x532F.shell = _0xB40A
_0x532F.scale = _0x34FF
_0x532F.title = _0x2393
_0x532F.titleLabel = _0x0764
_0x532F.sidebar = _0xA319
_0x532F.navHolder = _0x67F7
_0x532F.navIndicator = _0x2E60
_0x532F.navIndicatorStroke = _0x8052
_0x532F.content = _0xB1B6
_0x532F.tabBar = _0x71CB
_0x532F.tabRow = _0x043C
_0x532F.pages = _0xE904
_0x532F.titleDivider = _0x55BD
_0x6E8B.setupDrag(_0x532F, _0x2393)
_0x6E8B.setupShortcuts(_0x532F)
_0x6E8B.setupResponsive(_0x532F)
if Boot.enabled == false then
_0xA01E.appear(_0xB40A, { _0xF942 = _0xD615.Motion.slow, _0x5D3B = 0.005 })
_0x6E8B.reveal(_0x532F, true, _0xD615.Motion.slow)
else
Boot.start(_0x532F)
end
end
function _0x6E8B.setupDrag(_0x532F, _0x6742)
local _0xFBDE = false
local _0x55AB, _0x99E2, _0xB083 = nil, nil, nil
local _0x30E8 = _0x6742.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
_0xFBDE = true
_0x55AB = input.Position
_0x6E8B.stopReveal(_0x532F)
_0x99E2 = _0x532F.restX or 0.5
_0xB083 = _0x532F.restY or 0.5
if _0x532F.scale then _0x532F.scale.Scale = _0x6E8B.size() end
_0x532F.shell.Position = UDim2.fromScale(_0x99E2, _0xB083)
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0xFBDE = false
end
end)
end)
local _0x47E7 = _0x4908.InputChanged:Connect(function(input)
if not _0xFBDE then return end
if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x800C = input.Position - _0x55AB
local _0x6B13 = _0x26EA()
_0x532F.restX = _0x99E2 + _0x800C.X / _0x6B13.X
_0x532F.restY = _0xB083 + _0x800C.Y / _0x6B13.Y
_0x6E8B.fitRect(_0x532F)
if _0x532F.shell then
_0x532F.shell.Position = UDim2.fromScale(_0x532F.restX, _0x532F.restY)
end
end)
_0x532F.jan:Add(_0x30E8)
_0x532F.jan:Add(_0x47E7)
end
function _0x6E8B.setupResponsive(_0x532F)
local _0xBC1D = workspace.CurrentCamera
if not _0xBC1D then return end
local _0xD54A = _0xBC1D.ViewportSize
local _0x8D18 = _0xBC1D:GetPropertyChangedSignal(string.char(86,105,101,119,112,111,114,116,83,105,122,101)):Connect(function()
if _0xBC1D.ViewportSize == _0xD54A then return end
_0xD54A = _0xBC1D.ViewportSize
_0x6E8B.keepOnScreen(_0x532F)
if _0x532F.scale and _0x532F.scale.Parent then
_0x8E32.tween(_0x532F.scale, { Scale = _0x6E8B.size() }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
end)
_0x532F.jan:Add(_0x8D18)
end
function _0x6E8B.setupShortcuts(_0x532F)
local _0x8D18 = _0x4908.InputBegan:Connect(function(input, processed)
if processed then return end
if _0x532F.capturingKey then return end
if input.KeyCode == Enum.KeyCode.K and _0x4908:IsKeyDown(Enum.KeyCode.LeftControl) then
_0x6E8B.openSearch(_0x532F)
elseif input.KeyCode == Enum.KeyCode.Escape then
if _0x532F.configBrowser then
_0x6E8B.closeConfigBrowser(_0x532F)
elseif _0x532F.search then
_0x6E8B.closeSearch(_0x532F)
else
_0x6E8B.requestClose(_0x532F)
end
end
end)
_0x532F.jan:Add(_0x8D18)
end
local function _0x2CB8(_0x532F)
local _0xC94D = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0xC94D.Name =string.char(80,97,103,101)_0xC94D.BackgroundTransparency = 1
_0xC94D.BorderSizePixel = 0
_0xC94D.Size = UDim2.fromScale(1, 1)
_0xC94D.Position = UDim2.new()
_0xC94D.CanvasSize = UDim2.new()
_0xC94D.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0xC94D.ScrollBarThickness = 3
_0xC94D.ScrollBarImageColor3 = _0xD615.Color.Border
_0xC94D.ScrollBarImageTransparency = 0.35
_0xC94D.ScrollingDirection = Enum.ScrollingDirection.Y
_0xC94D.ElasticBehavior = Enum.ElasticBehavior.Never
_0xC94D.Visible = false
_0xC94D.ZIndex = 7
_0xC94D.Parent = _0x532F.pages
_0x8E32.pad(_0xC94D, 3, 3, 10, 18)
_0x8E32.list(_0xC94D, Enum.FillDirection.Vertical, _0xD615.Space.sm + 2)
return _0xC94D
end
function _0x6E8B.addTab(_0x532F, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0xF773: { [string]: any } = {
_0x68B9 = _0xB9A3.Name or (string.char(84,97,98,32).. (#_0x532F.tabs + 1)),
_0x40D8 = _0xB9A3.Icon orstring.char(115,113,117,97,114,101),
_0x5864 = _0xB9A3.Badge,
subs = {},
_0xBC3F = 1,
_0x532F = _0x532F,
}
local _0xEF2C = _0x8E32.frame(_0x532F.navHolder, {
Name =string.char(78,97,118,95).. _0xF773.name,
Color = _0xD615.Color.Surface2,
Transparency = 1,
Size = UDim2.new(1, 0, 0, _0x532F.navRowHeight or 34),
Radius = _0xD615.Radius.sm,
ZIndex = 8,
})
_0xEF2C.LayoutOrder = #_0x532F.tabs + 1
local _0x40D8 = _0xF7C8.new(_0xEF2C, _0xF773.icon, 16, _0xD615.Color.Faint)
_0x40D8.Position = UDim2.fromOffset(12, 9)
local _0x6B18 = _0x8E32.text(_0xEF2C, {
Name =string.char(76,97,98,101,108),
Text = _0xF773.name,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Muted,
UiSize = UDim2.new(1, -56, 1, 0),
Position = UDim2.fromOffset(38, 0),
ZIndex = 9,
})
local _0xE1F8 = _0xF7C8.new(_0xEF2C,string.char(99,104,101,118,114,111,110), 12, _0xD615.Color.Faint, 0.4)
_0xE1F8.Position = UDim2.new(1, -22, 0, 11)
_0xE1F8.Visible = _0xB9A3.Locked == true
_0xEF2C.MouseEnter:Connect(function()
_0x532F.hoveredTab = _0xF773
if _0x532F.activeTab == _0xF773 then return end
_0x8E32.tween(_0xEF2C, { BackgroundTransparency = 0.88, BackgroundColor3 = _0xD615.Color.Elevated }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0x6B18, { TextColor3 = _0xD615.Color.Text }, _0xD615.Motion.fast)
for _0x12C0, _0xE98D in ipairs(_0x40D8:GetChildren()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) then _0x8E32.tween(_0xE98D, { BackgroundColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast) end
if _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x8E32.tween(_0xE98D, { Color = _0xD615.Color.Muted }, _0xD615.Motion.fast) end
end
end)
_0xEF2C.MouseLeave:Connect(function()
_0x532F.hoveredTab = nil
_0x8E32.tween(_0xEF2C, { BackgroundTransparency = 1 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
if _0x532F.activeTab == _0xF773 then return end
_0x8E32.tween(_0x6B18, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.base)
for _0x12C0, _0xE98D in ipairs(_0x40D8:GetChildren()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) then _0x8E32.tween(_0xE98D, { BackgroundColor3 = _0xD615.Color.Faint }, _0xD615.Motion.base) end
if _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x8E32.tween(_0xE98D, { Color = _0xD615.Color.Faint }, _0xD615.Motion.base) end
end
end)
_0x8E32.onClick(_0xEF2C, function()
_0x6E8B.selectTab(_0x532F, _0xF773)
end)
_0xF773.holder = _0xEF2C
_0xF773.label = _0x6B18
_0xF773.icon = _0x40D8
local _0x3371 = _0xB9A3.SubTabs
if not _0x3371 or #_0x3371 == 0 then
_0x3371 = { { Name = _0xB9A3.Name or _0xF773.name } }
end
for _0x8936, definition in ipairs(_0x3371) do
local _0xE136: { [string]: any } = {
_0x68B9 = definition.Name or (string.char(86,105,101,119,32).. _0x8936),
_0xF4F6 = _0x2CB8(_0x532F),
_0x8936 = _0x8936,
}
table.insert(_0xF773.subs, _0xE136)
end
local _0x0A05 = #_0x532F.tabs + 1
if _0x532F.pinnedTab then
for _0x8936, _0x0F44 in ipairs(_0x532F.tabs) do
if _0x0F44 == _0x532F.pinnedTab then
_0x0A05 = _0x8936
break
end
end
end
table.insert(_0x532F.tabs, _0x0A05, _0xF773)
for _0x8936, _0x0F44 in ipairs(_0x532F.tabs) do
if _0x0F44.holder then _0x0F44.holder.LayoutOrder = _0x8936 end
end
return _0xF773
end
function _0x6E8B.ensureSubLayout(_0x532F)
local _0x81E7 = _0x532F.tabRow
if not _0x81E7 then return end
local _0x7BCD = _0x532F.subLayout
if _0x7BCD and _0x7BCD.Parent == _0x81E7 then return end
for _0x12C0, _0xE98D in ipairs(_0x81E7:GetChildren()) do
if _0xE98D:IsA(string.char(85,73,76,105,115,116,76,97,121,111,117,116)) or _0xE98D:IsA(string.char(85,73,80,97,100,100,105,110,103)) then _0xE98D:Destroy() end
end
_0x8E32.pad(_0x81E7, 3, 2, 3, 2)
local _0x937A = _0x8E32.list(_0x81E7, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left)
_0x937A.VerticalAlignment = Enum.VerticalAlignment.Center
_0x532F.subLayout = _0x937A
end
function _0x6E8B.paintSub(_0x532F, _0xF773, _0x8936)
for buttonIndex, _0xE136 in pairs(_0xF773.buttons or {}) do
local _0xBC3F = buttonIndex == _0x8936
_0x8E32.tween(_0xE136.button, {
BackgroundTransparency = _0xBC3F and 0.08 or 1,
BackgroundColor3 = _0xD615.Color.Surface2,
}, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
if _0xE136.stroke then
_0x8E32.tween(_0xE136.stroke, { Transparency = _0xBC3F and 0.45 or 1 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
_0x8E32.tween(_0xE136.label, { TextColor3 = _0xBC3F and _0xD615.Color.Text or _0xD615.Color.Muted }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
end
function _0x6E8B.buildSubTabs(_0x532F, _0xF773)
for _0x12C0, _0xE98D in ipairs(_0x532F.tabRow:GetChildren()) do
if _0xE98D:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) then _0xE98D:Destroy() end
end
_0x6E8B.ensureSubLayout(_0x532F)
_0xF773.buttons = {}
for _0x8936, _0x2B02 in ipairs(_0xF773.subs) do
local _0x2DE0 = _0xB91F(_0x532F.tabRow, {
Name =string.char(83,117,98,84,97,98,95).. _0x8936,
Color = _0xD615.Color.Surface2,
Transparency = 1,
Size = UDim2.new(0, 0, 0, 28),
Radius = _0xD615.Radius.sm,
ZIndex = 10,
})
_0x2DE0.AutomaticSize = Enum.AutomaticSize.X
_0x2DE0.LayoutOrder = _0x8936
_0x8E32.pad(_0x2DE0, 14, 0, 14, 0)
local _0xF0A3 = _0x8E32.stroke(_0x2DE0, _0xD615.Color.Border, 1, 1)
_0xF0A3.ZIndex = 10
local _0x6B18 = _0x8E32.text(_0x2DE0, {
Text = _0x2B02.name,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Muted,
UiSize = UDim2.new(0, 0, 1, 0),
XAlign = Enum.TextXAlignment.Center,
Truncate = Enum.TextTruncate.None,
ZIndex = 11,
})
_0x6B18.AutomaticSize = Enum.AutomaticSize.X
_0x2DE0.MouseEnter:Connect(function()
if _0xF773.active ~= _0x8936 then
_0x8E32.tween(_0x6B18, { TextColor3 = _0xD615.Color.Text }, _0xD615.Motion.fast)
end
end)
_0x2DE0.MouseLeave:Connect(function()
if _0xF773.active ~= _0x8936 then
_0x8E32.tween(_0x6B18, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast)
end
end)
_0x8E32.onClick(_0x2DE0, function()
_0x6E8B.selectSub(_0x532F, _0xF773, _0x8936)
end)
_0xF773.buttons[_0x8936] = { _0x2DE0 = _0x2DE0, _0x6B18 = _0x6B18, _0xF0A3 = _0xF0A3 }
end
_0x6E8B.paintSub(_0x532F, _0xF773, _0xF773.active or 1)
if _0x532F.tabRow then
_0x532F.tabRow.CanvasSize = UDim2.new()
end
_0x6E8B.syncTabScroll(_0x532F)
end
function _0x6E8B.syncTabScroll(_0x532F)
local _0x81E7 = _0x532F.tabRow
if not _0x81E7 or not _0x81E7.Parent then return end
local _0xE191 = _0x81E7.CanvasSize.X.Offset > _0x81E7.AbsoluteSize.X
_0x81E7.ScrollBarImageTransparency = _0xE191 and 0.45 or 1
end
function _0x6E8B.selectSub(_0x532F, _0xF773, _0x8936)
if not _0xF773 or not _0xF773.subs[_0x8936] then return end
if _0xF773.active == _0x8936 and _0xF773.subs[_0x8936].frame.Visible then
_0x6E8B.paintSub(_0x532F, _0xF773, _0x8936)
return
end
local _0x0948 = _0xF773.subs[_0xF773.active]
local _0xDE37 = _0xF773.active
_0xF773.active = _0x8936
if _0x0948 and _0x0948.frame.Visible then
_0x8E32.tween(_0x0948.frame, { Position = UDim2.fromOffset(-10, 0) }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft, nil, function()
if _0xF773.active ~= _0xDE37 then _0x0948.frame.Visible = false end
_0x0948.frame.Position = UDim2.new()
end)
end
local _0xBD43 = _0xF773.subs[_0x8936]
_0xBD43.frame.Position = UDim2.fromOffset(12, 0)
_0xBD43.frame.Visible = true
_0x8E32.tween(_0xBD43.frame, { Position = UDim2.new() }, _0xD615.Motion.page, _0xD615.Motion.ease)
_0xA01E.appear(_0xBD43.frame, { _0xF942 = _0xD615.Motion.base, _0x5D3B = 0.015 })
_0x6E8B.paintSub(_0x532F, _0xF773, _0x8936)
end
function _0x6E8B.resetNavItems(_0x532F, keep)
for _0x12C0, _0x0F44 in ipairs(_0x532F.tabs) do
if _0x0F44 ~= keep then
_0x8E32.tween(_0x0F44.holder, { BackgroundTransparency = 1 }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0x0F44.label, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast)
for _0x12C0, _0xE98D in ipairs(_0x0F44.icon:GetChildren()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) then _0x8E32.tween(_0xE98D, { BackgroundColor3 = _0xD615.Color.Faint }, _0xD615.Motion.fast) end
if _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x8E32.tween(_0xE98D, { Color = _0xD615.Color.Faint }, _0xD615.Motion.fast) end
end
else
_0x8E32.tween(_0x0F44.holder, { BackgroundTransparency = 1 }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
end
end
end
function _0x6E8B.selectTab(_0x532F, _0x984E)
local _0xF773 = _0x984E
if type(_0x984E) ==string.char(115,116,114,105,110,103)then
for _0x12C0, _0x0F44 in ipairs(_0x532F.tabs) do
if _0x0F44.name == _0x984E then
_0xF773 = _0x0F44
break
end
end
elseif type(_0x984E) ==string.char(110,117,109,98,101,114)then
_0xF773 = _0x532F.tabs[_0x984E]
end
if type(_0xF773) ~=string.char(116,97,98,108,101)or not _0xF773.subs then return end
if _0x532F.activeTab == _0xF773 then
_0x6E8B.selectSub(_0x532F, _0xF773, _0xF773.active)
return
end
local _0xA798 = _0x532F.activeTab
_0x532F.activeTab = _0xF773
if _0xA798 then
local _0x630F = _0xA798.subs[_0xA798.active]
if _0x630F and _0x630F.frame.Visible then
_0x8E32.tween(_0x630F.frame, { Position = UDim2.fromOffset(-14, 0) }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft, nil, function()
if _0x532F.activeTab ~= _0xA798 then _0x630F.frame.Visible = false end
_0x630F.frame.Position = UDim2.new()
end)
end
_0x8E32.tween(_0xA798.label, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast)
for _0x12C0, _0xE98D in ipairs(_0xA798.icon:GetChildren()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) then _0x8E32.tween(_0xE98D, { BackgroundColor3 = _0xD615.Color.Faint }, _0xD615.Motion.fast) end
if _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x8E32.tween(_0xE98D, { Color = _0xD615.Color.Faint }, _0xD615.Motion.fast) end
end
end
_0x6E8B.resetNavItems(_0x532F, _0xF773)
_0x6E8B.buildSubTabs(_0x532F, _0xF773)
_0x6E8B.setTabBarVisible(_0x532F, #_0xF773.subs > 1)
_0x8E32.tween(_0xF773.label, { TextColor3 = _0xD615.Color.Text }, _0xD615.Motion.base)
for _0x12C0, _0xE98D in ipairs(_0xF773.icon:GetChildren()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) then _0x8E32.tween(_0xE98D, { BackgroundColor3 = _0xD615.Color.Accent }, _0xD615.Motion.base) end
if _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x8E32.tween(_0xE98D, { Color = _0xD615.Color.Accent }, _0xD615.Motion.base) end
end
local _0x1CA3 = _0xF773.active or 1
_0x6E8B.selectSub(_0x532F, _0xF773, _0x1CA3)local _0x8936 = _0xF773.holder.LayoutOrder or 1
local _0x5D3B = (_0x532F.navRowHeight or 34) + (_0x532F.navRowGap or 4)
local _0x740C = _0x532F.navHolder and _0x532F.navHolder.Position or UDim2.new()
_0x8E32.tween(_0x532F.navIndicator, {
Position = UDim2.fromOffset(
_0x740C.X.Offset + 1,
_0x740C.Y.Offset + (_0x8936 - 1) * _0x5D3B + 1
),
Size = UDim2.fromOffset((_0x532F.navWidth or 160) - 2, (_0x532F.navRowHeight or 34) - 2),
}, _0xD615.Motion.slow, _0xD615.Motion.ease)
end
function _0x6E8B.setTabBarVisible(_0x532F, _0x98BD)
if _0x532F.tabBarVisible == _0x98BD then return end
_0x532F.tabBarVisible = _0x98BD
if _0x98BD then
_0x532F.tabBar.Visible = true
_0x8E32.tween(_0x532F.tabBar, { BackgroundTransparency = 0 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0x532F.pages, { Position = UDim2.fromOffset(14, 58), Size = UDim2.new(1, -28, 1, -68) }, _0xD615.Motion.page, _0xD615.Motion.ease)
else
_0x8E32.tween(_0x532F.tabBar, { BackgroundTransparency = 1 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft, nil, function()
if not _0x532F.tabBarVisible then _0x532F.tabBar.Visible = false end
end)
_0x8E32.tween(_0x532F.pages, { Position = UDim2.fromOffset(14, 12), Size = UDim2.new(1, -28, 1, -22) }, _0xD615.Motion.page, _0xD615.Motion.ease)
end
end
function _0x6E8B.minimize(_0x532F)
_0x532F.minimized = not _0x532F.minimized
local _0x984E = _0x532F.minimized
local _0xB40A = _0x532F.shell
if _0x984E then
_0x532F.restoreSize = _0xB40A.Size
_0xB40A.ClipsDescendants = true
_0x532F.content.Visible = false
_0x532F.sidebar.Visible = false
_0x532F.titleDivider.Visible = false
_0x8E32.tween(_0xB40A, { Size = UDim2.fromOffset(math.min(_0x532F.width, 360), 48) }, _0xD615.Motion.slow, _0xD615.Motion.ease, nil, function()
_0x6E8B.keepOnScreen(_0x532F)
end)
else
_0x8E32.tween(_0xB40A, { Size = _0x532F.restoreSize or UDim2.fromOffset(_0x532F.width, _0x532F.height) }, _0xD615.Motion.slow, _0xD615.Motion.ease, nil, function()
if not _0x532F.minimized then
_0x532F.content.Visible = true
_0x532F.sidebar.Visible = true
_0x532F.titleDivider.Visible = true
end
_0x6E8B.keepOnScreen(_0x532F)
end)
end
end
function _0x6E8B.setVisible(_0x532F, _0x98BD)
_0x532F.visible = _0x98BD
local _0x6379 = _0x532F.root
if not _0x6379 then return end
if _0x98BD then
_0x6379.Enabled = true
_0x532F.shell.Visible = true
_0x8E32.tween(_0x532F.shell, { BackgroundTransparency = 0 }, _0xD615.Motion.base)
_0x6E8B.reveal(_0x532F, true, _0xD615.Motion.slow)
else
_0x6E8B.reveal(_0x532F, false, _0xD615.Motion.base)
_0x8E32.tween(_0x532F.shell, { BackgroundTransparency = 1 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft, nil, function()
if not _0x532F.visible then
_0x532F.shell.Visible = false
end
end)
end
end
function _0x6E8B.requestClose(_0x532F)
if _0x532F.closing or _0x532F.destroyed then return end
_0x532F.closing = true
_0x6E8B.clearToasts(_0x532F)
if _0x532F.search then _0x6E8B.closeSearch(_0x532F) end
local function _0xB73D()
local _0x2ABB = _0x7F8E.ActiveState == _0x532F
_0x5C22.retire(_0x532F)
_0x6E8B.destroy(_0x532F)
_0x532F.shell = nil
_0x532F.closing = false
_0x532F.visible = false
if _0x2ABB then
_0x7F8E.ActiveState = nil
_0x7F8E.ActiveWindow = nil
end
end
local _0xB40A = _0x532F.shell
if not _0xB40A or not _0xB40A.Parent then
_0xB73D()
return
end
_0x6E8B.reveal(_0x532F, false, _0xD615.Motion.base)
_0xA01E.fadeTree(_0xB40A, 1, _0xD615.Motion.base)
task.delay(_0xD615.Motion.base + 0.04, _0xB73D)
end
local _0xC22C = {
_0x7C9F = _0xD615.Color.Accent,
success = _0xD615.Color.Success,
warning = _0xD615.Color.Warning,
error = _0xD615.Color.Danger,
}
function _0x6E8B.notify(_0x532F, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
if not _0x532F.root or not _0x532F.root.Parent then return end
if not _0x532F.toastHolder then return end
_0x532F.toasts = _0x532F.toasts or {}
while #_0x532F.toasts >= 3 do
local _0x055A = table.remove(_0x532F.toasts, 1)
if _0x055A and _0x055A.dismiss then pcall(_0x055A.dismiss) end
end
local _0x2FFE = _0xC22C[_0xB9A3.Type orstring.char(105,110,102,111)] or _0xD615.Color.Accent
local _0x0C17 = _0x6E8B.card(_0x532F.toastHolder, {
Name =string.char(84,111,97,115,116),
Color = _0xD615.Color.Elevated,
Size = UDim2.new(1, 0, 0, 0),
ZIndex = 40,
StrokeColor = _0xD615.Color.Border,
})
_0x0C17.AutomaticSize = Enum.AutomaticSize.Y
_0x8E32.pad(_0x0C17, 12, 10, 10, 11)
_0x8E32.list(_0x0C17, Enum.FillDirection.Vertical, 5)
local _0x22D0 = _0x8E32.frame(_0x0C17, {
Name =string.char(72,101,97,100),
Color = _0xD615.Color.Elevated,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 16),
ZIndex = 41,
})
_0x22D0.LayoutOrder = 1
_0x22D0.AutomaticSize = Enum.AutomaticSize.Y
_0x8E32.list(_0x22D0, Enum.FillDirection.Horizontal, 7)
local _0xCB81 = _0x8E32.frame(_0x22D0, {
Name =string.char(68,111,116),
Color = _0x2FFE,
Size = UDim2.fromOffset(6, 6),
Anchor = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0, 8),
Radius = _0xD615.Radius.pill,
ZIndex = 42,
})
_0xCB81.LayoutOrder = 1
local _0x2393 = _0x8E32.text(_0x22D0, {
Name =string.char(84,105,116,108,101),
Text = _0xB9A3.Title orstring.char(78,111,116,105,99,101),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -18, 0, 16),
ZIndex = 42,
})
_0x2393.LayoutOrder = 2
local _0xA1A4 = _0x8E32.text(_0x0C17, {
Name =string.char(84,101,120,116),
Text = _0xB9A3.Text or"",
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, -14, 0, 0),
Position = UDim2.fromOffset(14, 0),
ZIndex = 41,
})
_0xA1A4.LayoutOrder = 2
_0xA1A4.AutomaticSize = Enum.AutomaticSize.Y
local _0x34FF = Instance.new(string.char(85,73,83,99,97,108,101))
_0x34FF.Scale = 0.96
_0x34FF.Parent = _0x0C17
local _0xF942 = _0xB9A3.Duration or 3.6
local _0x1310 = _0x8E32.frame(_0x0C17, {
Name =string.char(80,114,111,103,114,101,115,115),
Color = _0x2FFE,
Size = UDim2.new(1, 0, 0, 2),
Anchor = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Transparency = 0.45,
ZIndex = 41,
})
local _0xBCA0 = false
local function _0xCCFB()
for _0x8936, _0xE136 in ipairs(_0x532F.toasts or {}) do
if _0xE136.card == _0x0C17 then
table.remove(_0x532F.toasts, _0x8936)
break
end
end
pcall(function() _0x0C17:Destroy() end)
end
local function _0x69A0()
if _0xBCA0 then return end
_0xBCA0 = true
_0x8E32.tween(_0x34FF, { Scale = 0.97 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0x0C17, { BackgroundTransparency = 0.35 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
for _0x12C0, _0xE98D in ipairs(_0x0C17:GetDescendants()) do
if _0xE98D:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0x8E32.tween(_0xE98D, { TextTransparency = 1 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
elseif _0xE98D:IsA(string.char(70,114,97,109,101)) then
_0x8E32.tween(_0xE98D, { BackgroundTransparency = math.min(1, (_0xE98D.BackgroundTransparency or 0) + 0.55) }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
elseif _0xE98D:IsA(string.char(85,73,83,116,114,111,107,101)) then
_0x8E32.tween(_0xE98D, { Transparency = 1 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
end
task.delay(0.22, _0xCCFB)
end
table.insert(_0x532F.toasts, { _0x0C17 = _0x0C17, _0x69A0 = _0x69A0 })
_0xA01E.appear(_0x0C17, { _0xF942 = _0xD615.Motion.base, _0x5D3B = 0.01 })
_0x8E32.tween(_0x34FF, { Scale = 1 }, _0xD615.Motion.slow, _0xD615.Motion.ease)
_0x8E32.tween(_0x1310, { Size = UDim2.new(0, 0, 0, 2) }, _0xF942, _0xD615.Motion.linear)
_0x0C17.MouseEnter:Connect(function()
if not _0xBCA0 then _0x1310.Visible = false end
end)
_0x0C17.MouseLeave:Connect(function()
if not _0xBCA0 then _0x1310.Visible = true end
end)
_0x8E32.onClick(_0x0C17, _0x69A0)
task.delay(_0xF942, _0x69A0)
return _0x0C17
end
function _0x6E8B.clearToasts(_0x532F)
for _0x12C0, _0xE136 in ipairs(_0x532F.toasts or {}) do
if _0xE136.dismiss then pcall(_0xE136.dismiss) end
end
_0x532F.toasts = {}
end
local _0x0512 = {string.char(83,101,97,114,99,104,32,99,111,109,112,111,110,101,110,116,115,46,46,46),string.char(84,114,121,58,32,102,112,115,44,32,117,112,116,105,109,101,44,32,108,111,97,100,111,117,116),string.char(67,116,114,108,43,75,32,99,108,111,115,101,115,32,97,110,100,32,111,112,101,110,115),string.char(69,118,101,114,121,32,115,101,99,116,105,111,110,32,105,115,32,105,110,100,101,120,101,100),
}
local function _0xCAFD(_0x6B18, messages, cps)
local _0x8FDD = false
task.spawn(function()
local _0x8936 = 1
while not _0x8FDD do
local _0xF932 = messages[_0x8936]
local _0x3EED = {}
local _0x0A05 = 1
while _0x0A05 <= #_0xF932 do
local _0xFD46 = utf8.offset(_0xF932, 2, _0x0A05) or (#_0xF932 + 1)
table.insert(_0x3EED, string.sub(_0xF932, _0x0A05, _0xFD46 - 1))
_0x0A05 = _0xFD46
end
for _0x5D3B = 1, #_0x3EED do
if _0x8FDD or not _0x6B18.Parent then return end
_0x6B18.Text = table.concat(_0x3EED,"", 1, _0x5D3B)
task.wait(1 / (cps or 26))
end
task.wait(1.6)
for _0x5D3B = #_0x3EED, 0, -1 do
if _0x8FDD or not _0x6B18.Parent then return end
_0x6B18.Text = table.concat(_0x3EED,"", 1, _0x5D3B)
task.wait(1 / 46)
end
_0x8936 = _0x8936 % #messages + 1
end
end)
return function()
_0x8FDD = true
end
end
local function _0x0BDB(_0x532F, query)
local _0xECE7: { [number]: any } = {}
local _0x2B97 = string.lower(query)
for _0x12C0, _0xE136 in ipairs(_0x532F.index) do
local _0x9DFA = string.lower(_0xE136.name ..string.char(32).. _0xE136.section ..string.char(32).. _0xE136.tabName)
if _0x2B97 ==""or string.find(_0x9DFA, _0x2B97, 1, true) then
table.insert(_0xECE7, _0xE136)
end
end
table.sort(_0xECE7, function(_0x1186, _0x52EC)
return string.lower(_0x1186.name) < string.lower(_0x52EC.name)
end)
return _0xECE7
end
function _0x6E8B.focusElement(_0x532F, _0xE136)
if not _0xE136 then return end
_0x6E8B.closeSearch(_0x532F)
_0x6E8B.selectTab(_0x532F, _0xE136.tab)
if _0xE136.sub then
_0x6E8B.selectSub(_0x532F, _0xE136.tab, _0xE136.sub)
end
task.delay(0.34, function()
local _0xC94D = _0xE136.page
if not _0xC94D or not _0xC94D.Parent or not _0xE136.target.Parent then return end
local _0xEC4F = _0xE136.target.AbsolutePosition.Y - _0xC94D.AbsolutePosition.Y
local _0x984E = math.max(0, _0xC94D.CanvasPosition.Y + _0xEC4F - 88)
_0x8E32.tween(_0xC94D, { CanvasPosition = Vector2.new(0, _0x984E) }, _0xD615.Motion.slow, _0xD615.Motion.ease)
if _0xE136.stroke then
_0xA01E.flash(_0xE136.target, _0xE136.stroke)
end
end)
end
function _0x6E8B.closeSearch(_0x532F)
if not _0x532F.search then return end
local _0xA0D7 = _0x532F.search.layer
_0x532F.search = nil
if _0x532F.searchCancel then
pcall(_0x532F.searchCancel)
_0x532F.searchCancel = nil
end
_0xA01E.fadeTo(_0xA0D7, 1, 0.16)
_0x8E32.tween(_0xA0D7, { BackgroundTransparency = 1 }, 0.16)
for _0x12C0, _0xE98D in ipairs(_0xA0D7:GetDescendants()) do
if _0xE98D:IsA(string.char(70,114,97,109,101)) and _0xE98D.Name ==string.char(80,97,110,101,108)then
_0x8E32.tween(_0xE98D, { BackgroundTransparency = 1 }, 0.16)
end
end
task.delay(0.18, function()
if _0xA0D7 then _0xA0D7:Destroy() end
end)
end
function _0x6E8B.openSearch(_0x532F)
if _0x532F.search or not _0x532F.root then return end
if _0x532F.visible == false then _0x6E8B.setVisible(_0x532F, true) end
local _0xA0D7 = _0x8E32.frame(_0x532F.root, {
Name =string.char(83,101,97,114,99,104,76,97,121,101,114),
Color = _0xD615.Color.Overlay,
Size = UDim2.fromScale(1, 1),
Transparency = 1,
ZIndex = 50,
})
_0x8E32.tween(_0xA0D7, { BackgroundTransparency = 0.55 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
local _0xE09C = _0x8E32.frame(_0xA0D7, {
Name =string.char(80,97,110,101,108),
Color = _0xD615.Color.Surface,
Size = UDim2.fromOffset(486, 396),
Anchor = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 84),
Radius = _0xD615.Radius.lg,
ZIndex = 51,
})
_0x8E32.stroke(_0xE09C, _0xD615.Color.Border, 1, 0.1)
_0xE09C.BackgroundTransparency = 1
_0x8E32.tween(_0xE09C, { BackgroundTransparency = 0 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
local _0x7BE1 = Instance.new(string.char(85,73,83,99,97,108,101))
_0x7BE1.Scale = 0.97
_0x7BE1.Parent = _0xE09C
_0x8E32.tween(_0x7BE1, { Scale = 1 }, _0xD615.Motion.base, _0xD615.Motion.ease)
local _0x0995 = _0xF7C8.new(_0xE09C,string.char(115,101,97,114,99,104), 16, _0xD615.Color.Faint)
_0x0995.Position = UDim2.fromOffset(16, 16)
local _0x39B8 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x39B8.Name =string.char(81,117,101,114,121)_0x39B8.BackgroundTransparency = 1
_0x39B8.BorderSizePixel = 0
_0x39B8.ClearTextOnFocus = false
_0x39B8.Font = _0xD615.Font.medium
_0x39B8.TextSize = _0xD615.Text.subtitle
_0x39B8.TextColor3 = _0xD615.Color.Text
_0x39B8.TextXAlignment = Enum.TextXAlignment.Left
_0x39B8.PlaceholderText =""_0x39B8.Text =""_0x39B8.Position = UDim2.fromOffset(44, 0)
_0x39B8.Size = UDim2.new(1, -96, 0, 48)
_0x39B8.ZIndex = 52
_0x39B8.Parent = _0xE09C
local _0x1CD9 = _0x8E32.text(_0xE09C, {
Name =string.char(72,105,110,116),
Text ="",
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.subtitle,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -96, 0, 48),
Position = UDim2.fromOffset(44, 0),
ZIndex = 52,
})
local _0x9AC2 = _0xB91F(_0xE09C, {
Name =string.char(69,115,99,97,112,101),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(38, 22),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 13),
Radius = _0xD615.Radius.xs,
ZIndex = 52,
})
_0x8E32.stroke(_0x9AC2, _0xD615.Color.Border, 1, 0.25)
local _0x9534 = _0x8E32.text(_0x9AC2, {
Name =string.char(76,97,98,101,108),
Text =string.char(69,83,67),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 53,
})
_0x9AC2.MouseEnter:Connect(function()
_0x8E32.tween(_0x9AC2, { BackgroundColor3 = _0xD615.Color.Elevated }, _0xD615.Motion.fast)
_0x8E32.tween(_0x9534, { TextColor3 = _0xD615.Color.Text }, _0xD615.Motion.fast)
end)
_0x9AC2.MouseLeave:Connect(function()
_0x8E32.tween(_0x9AC2, { BackgroundColor3 = _0xD615.Color.Surface2 }, _0xD615.Motion.fast)
_0x8E32.tween(_0x9534, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast)
end)
_0x8E32.onClick(_0x9AC2, function() _0x6E8B.closeSearch(_0x532F) end)
_0x8E32.frame(_0xE09C, {
Name =string.char(68,105,118,105,100,101,114),
Color = _0xD615.Color.BorderSoft,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.fromOffset(0, 48),
ZIndex = 52,
})
local _0x0F01 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x0F01.Name =string.char(82,101,115,117,108,116,115)_0x0F01.BackgroundTransparency = 1
_0x0F01.BorderSizePixel = 0
_0x0F01.Position = UDim2.fromOffset(0, 50)
_0x0F01.Size = UDim2.new(1, 0, 1, -50)
_0x0F01.CanvasSize = UDim2.new()
_0x0F01.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x0F01.ScrollBarThickness = 2
_0x0F01.ScrollBarImageColor3 = _0xD615.Color.Border
_0x0F01.ZIndex = 52
_0x0F01.Parent = _0xE09C
_0x8E32.pad(_0x0F01, 8, 8, 8, 8)
_0x8E32.list(_0x0F01, Enum.FillDirection.Vertical, 2)
local _0x43C2 = _0x8E32.text(_0xE09C, {
Name =string.char(69,109,112,116,121),
Text =string.char(78,111,32,99,111,109,112,111,110,101,110,116,115,32,109,97,116,99,104,32,116,104,105,115,32,113,117,101,114,121,46),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Faint,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -32, 0, 0),
Anchor = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 96),
Visible = false,
ZIndex = 53,
})
_0x43C2.AutomaticSize = Enum.AutomaticSize.Y
local _0xB716 = {}
local _0xDE2E = 1
local function _0xFD24()
for _0x12C0, _0x81E7 in ipairs(_0xB716) do _0x81E7:Destroy() end
_0xB716 = {}
local _0x448F = _0x0BDB(_0x532F, _0x39B8.Text)
_0x43C2.Visible = #_0x448F == 0
_0xDE2E = 1
for _0x8936, _0xE136 in ipairs(_0x448F) do
if _0x8936 > 40 then break end
local _0x81E7 = _0xB91F(_0x0F01, {
Name =string.char(82,111,119).. _0x8936,
Color = _0xD615.Color.Surface2,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 42),
Radius = _0xD615.Radius.sm,
ZIndex = 53,
})
_0x81E7.LayoutOrder = _0x8936
local _0xE1F8 = _0xF7C8.new(_0x81E7,string.char(99,104,101,118,114,111,110), 12, _0xD615.Color.Faint, 0.5)
_0xE1F8.Position = UDim2.fromOffset(10, 15)
_0x8E32.text(_0x81E7, {
Text = _0xE136.name,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -60, 0, 16),
Position = UDim2.fromOffset(30, 6),
ZIndex = 54,
})
_0x8E32.text(_0x81E7, {
Text = _0xE136.tabName ..string.char(32,32,226,128,186,32,32).. _0xE136.section,
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -60, 0, 14),
Position = UDim2.fromOffset(30, 22),
ZIndex = 54,
})
_0x81E7.MouseEnter:Connect(function()
_0x8E32.tween(_0x81E7, { BackgroundTransparency = 0.45 }, _0xD615.Motion.fast)
end)
_0x81E7.MouseLeave:Connect(function()
if _0xB716[_0xDE2E] ~= _0x81E7 then
_0x8E32.tween(_0x81E7, { BackgroundTransparency = 1 }, _0xD615.Motion.fast)
end
end)
_0x8E32.onClick(_0x81E7, function()
_0x6E8B.focusElement(_0x532F, _0xE136)
end)
table.insert(_0xB716, _0x81E7)
_0x81E7:SetAttribute(string.char(69,110,116,114,121,73,110,100,101,120), _0x8936)
_0xA01E.appear(_0x81E7, { _0xF942 = _0xD615.Motion.fast, _0x5D3B = 0.008 })
end
if _0xB716[_0xDE2E] then
_0xB716[_0xDE2E].BackgroundTransparency = 0.45
end
_0x532F.searchEntries = _0x448F
end
local function _0x231D(_0x590C)
if #_0xB716 == 0 then return end
if _0xB716[_0xDE2E] then _0xB716[_0xDE2E].BackgroundTransparency = 1 end
_0xDE2E = _0x8E32.clamp(_0xDE2E + _0x590C, 1, #_0xB716)
local _0x81E7 = _0xB716[_0xDE2E]
_0x81E7.BackgroundTransparency = 0.45
local _0x31C6 = (_0xDE2E - 1) * 44
local _0x7D33 = _0x31C6 + 42
if _0x31C6 < _0x0F01.CanvasPosition.Y then
_0x8E32.tween(_0x0F01, { CanvasPosition = Vector2.new(0, _0x31C6) }, 0.16)
elseif _0x7D33 > _0x0F01.CanvasPosition.Y + _0x0F01.AbsoluteWindowSize.Y then
_0x8E32.tween(_0x0F01, { CanvasPosition = Vector2.new(0, _0x7D33 - _0x0F01.AbsoluteWindowSize.Y) }, 0.16)
end
end
_0x532F.search = { _0xA0D7 = _0xA0D7, _0xE09C = _0xE09C, _0x39B8 = _0x39B8, _0x0F01 = _0x0F01 }
_0x532F.searchCancel = _0xCAFD(_0x1CD9, _0x0512, 30)
local _0xE574 = _0x39B8:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(function()
_0x1CD9.Visible = _0x39B8.Text ==""if _0x532F.searchCancel then
_0x532F.searchCancel()
_0x532F.searchCancel = nil
end
_0xFD24()
end)
local _0x0691 = _0x4908.InputBegan:Connect(function(input, processed)
if not _0x532F.search then return end
if processed then return end
if input.KeyCode == Enum.KeyCode.Down then
_0x231D(1)
elseif input.KeyCode == Enum.KeyCode.Up then
_0x231D(-1)
elseif input.KeyCode == Enum.KeyCode.Return then
local _0xE136 = _0x532F.searchEntries and _0x532F.searchEntries[_0xDE2E]
if _0xE136 then _0x6E8B.focusElement(_0x532F, _0xE136) end
elseif input.KeyCode == Enum.KeyCode.Escape then
_0x6E8B.closeSearch(_0x532F)
end
end)
local _0x54E7 = _0xA0D7.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
_0x6E8B.closeSearch(_0x532F)
end
end)
_0xA0D7.Destroying:Connect(function()
_0xE574:Disconnect()
_0x0691:Disconnect()
_0x54E7:Disconnect()
end)
_0xFD24()
task.defer(function()
if _0x39B8.Parent then
_0x39B8:CaptureFocus()
end
end)
end
function _0x6E8B.setupToggleKey(_0x532F)
local _0xD229 = _0x532F.opts.ToggleKeyName orstring.char(82,105,103,104,116,83,104,105,102,116)local _0xAE20 = Enum.KeyCode[_0xD229] or Enum.KeyCode.RightShift
_0x532F.toggleKeyName = tostring(_0xAE20.Name)
local _0x8D18 = _0x4908.InputBegan:Connect(function(input, processed)
if processed then return end
if input.KeyCode == _0xAE20 then
_0x6E8B.setVisible(_0x532F, not _0x532F.visible)
end
end)
_0x532F.jan:Add(_0x8D18)
end
local _0xBD3D
function _0x6E8B.destroy(_0x532F)
_0x532F.destroyed = true
_0x532F.cursorOn = false
pcall(function() _0xBD3D.Restore(_0x532F) end)
_0x6E8B.stopReveal(_0x532F)
_0x6E8B.holdCursor(_0x532F, false)
if _0x532F.search then _0x6E8B.closeSearch(_0x532F) end
if _0x532F.jan then _0x532F.jan:Clean() end
if _0x532F.root then
pcall(function() _0x532F.root:Destroy() end)
end
_0x532F.root = nil
_0x532F.tabs = {}
_0x532F.index = {}
end
local function _0xCFFC(_0xF773, subName)
local _0x2B02: any
if subName then
for _0x12C0, _0xE136 in ipairs(_0xF773.subs) do
if _0xE136.name == subName then
_0x2B02 = _0xE136
break
end
end
end
_0x2B02 = _0x2B02 or _0xF773.subs[_0xF773.active or 1]
return _0x2B02, _0x2B02.frame
end
local function _0xB1DB(_0xF773, subName, _0x6B18, _0x984E, _0xF0A3)
local _0x532F = _0xF773.state
local _0x2B02: any = _0xCFFC(_0xF773, subName)
local _0xE136: { [string]: any } = {
_0x68B9 = _0x6B18,
section = _0x2B02.frame:GetAttribute(string.char(83,101,99,116,105,111,110,78,97,109,101)) orstring.char(79,118,101,114,118,105,101,119),
tabName = _0xF773.name,
tab = _0xF773,
_0x2B02 = _0x2B02.index,
_0xC94D = _0x2B02.frame,
_0x984E = _0x984E,
_0xF0A3 = _0xF0A3,
}
table.insert(_0x532F.index, _0xE136)
end
function _0x6E8B.flag(_0x532F, _0x68B9, default, _0x7897)
if not _0x68B9 then return nil end
local _0xF773 = {
_0x68B9 = _0x68B9,
_0xD352 = default,
default = default,
_0x7897 = _0x7897,
_0xBEFB = type(default),
}
_0x532F.flags[_0x68B9] = _0xF773
return _0xF773
end
function _0x6E8B.commit(_0x532F, _0xF773, _0xD352, silent)
if not _0xF773 then return end
_0xF773.value = _0xD352
if not silent and _0xF773.apply then
pcall(_0xF773.apply, _0xD352)
end
if not silent and _0x532F.onFlagChanged then
_0x532F.onFlagChanged(_0xF773.name, _0xD352)
end
end
function _0x6E8B.section(_0xF773, _0x2393, subtitle, iconName, subName)
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, subName)
_0xF4F6:SetAttribute(string.char(83,101,99,116,105,111,110,78,97,109,101), _0x2393 orstring.char(79,118,101,114,118,105,101,119))
local _0xEF2C = _0x8E32.frame(_0xF4F6, {
Name =string.char(83,101,99,116,105,111,110,95).. (_0x2393 orstring.char(79,118,101,114,118,105,101,119)),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, subtitle and 42 or 28),
ZIndex = 8,
})
_0xEF2C.LayoutOrder = #_0xF4F6:GetChildren()
if iconName then
local _0x40D8 = _0xF7C8.new(_0xEF2C, iconName, 14, _0xD615.Color.Accent, 0)
_0x40D8.Position = UDim2.fromOffset(0, 4)
end
local _0xEC4F = iconName and 22 or 0
_0x8E32.text(_0xEF2C, {
Name =string.char(84,105,116,108,101),
Text = _0x2393 or"",
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -_0xEC4F, 0, 18),
Position = UDim2.fromOffset(_0xEC4F, 1),
ZIndex = 9,
})
if subtitle then
_0x8E32.text(_0xEF2C, {
Name =string.char(83,117,98,116,105,116,108,101),
Text = subtitle,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
UiSize = UDim2.new(1, -_0xEC4F, 0, 16),
Position = UDim2.fromOffset(_0xEC4F, 19),
ZIndex = 9,
})
end
_0xB1DB(_0xF773, subName, _0x2393 orstring.char(79,118,101,114,118,105,101,119), _0xEF2C, nil)
return _0xEF2C
end
function _0x6E8B.paragraph(_0xF773, _0xDC71, subName)
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, subName)
local _0x0C17, _0xF0A3 = _0x6E8B.card(_0xF4F6, { Size = UDim2.new(1, 0, 0, 0), Color = _0xD615.Color.Surface })
_0x0C17.AutomaticSize = Enum.AutomaticSize.Y
_0x0C17.LayoutOrder = #_0xF4F6:GetChildren()
_0x8E32.pad(_0x0C17, 14, 12, 14, 12)
local _0x6B18 = _0x8E32.text(_0x0C17, {
Text = _0xDC71,
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, 0, 0, 0),
ZIndex = 9,
})
_0x6B18.AutomaticSize = Enum.AutomaticSize.Y
_0xB1DB(_0xF773, subName, _0xDC71:sub(1, 34), _0x0C17, _0xF0A3)
return _0x0C17
end
function _0x6E8B.divider(_0xF773, subName)
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, subName)
local _0xCA29 = _0x8E32.frame(_0xF4F6, {
Color = _0xD615.Color.BorderSoft,
Size = UDim2.new(1, 0, 0, 1),
Transparency = 0.2,
ZIndex = 8,
})
_0xCA29.LayoutOrder = #_0xF4F6:GetChildren()
return _0xCA29
end
local function _0xCE52(_0xF773, subName, _0x6B18, _0x9156, _0xAB26, rightInset)
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, subName)
local _0x0C17, _0xF0A3 = _0x6E8B.card(_0xF4F6, { Size = UDim2.new(1, 0, 0, _0xAB26 or (_0x9156 and 58 or 46)) })
_0x0C17.LayoutOrder = #_0xF4F6:GetChildren()
local _0x94F0 = rightInset or 42
local _0x2393 = _0x8E32.text(_0x0C17, {
Name =string.char(82,111,119,84,105,116,108,101),
Text = _0x6B18,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -(14 + _0x94F0), 0, _0x9156 and 16 or 20),
Position = UDim2.fromOffset(14, _0x9156 and 11 or 13),
ZIndex = 9,
})
_0x2393.TextTruncate = Enum.TextTruncate.AtEnd
if _0x9156 then
local _0xE9CE = _0x8E32.text(_0x0C17, {
Name =string.char(82,111,119,68,101,115,99,114,105,112,116,105,111,110),
Text = _0x9156,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
UiSize = UDim2.new(1, -(14 + _0x94F0), 0, 16),
Position = UDim2.fromOffset(14, 29),
ZIndex = 9,
})
_0xE9CE.TextTruncate = Enum.TextTruncate.AtEnd
end
_0xB1DB(_0xF773, subName, _0x6B18, _0x0C17, _0xF0A3)
return _0x0C17, _0xF0A3, _0x2393
end
local function _0xCA79(_0x0C17, _0x34FF, _0xF0A3)
local _0x34B5 = _0x0C17.BackgroundColor3
local _0x5AFD = _0x0C17.BackgroundTransparency
local _0x0315, _0x2DF9
if _0xF0A3 then
_0x0315 = _0xF0A3.Color
_0x2DF9 = _0xF0A3.Transparency
end
_0x0C17.MouseEnter:Connect(function()
if _0x0C17:GetAttribute(string.char(68,105,115,97,98,108,101,100)) then return end
_0x8E32.tween(_0x0C17, { BackgroundColor3 = _0xD615.Color.Surface2 }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
if _0xF0A3 then
_0x8E32.tween(_0xF0A3, { Color = _0xD615.Color.Accent, Transparency = 0.55 }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
end
end)
_0x0C17.MouseLeave:Connect(function()
_0x8E32.tween(_0x0C17, { BackgroundColor3 = _0x34B5, BackgroundTransparency = _0x5AFD }, _0xD615.Motion.slow)
if _0x34FF then _0x8E32.tween(_0x34FF, { Scale = 1 }, _0xD615.Motion.fast) end
if _0xF0A3 then
_0x8E32.tween(_0xF0A3, { Color = _0x0315, Transparency = _0x2DF9 }, _0xD615.Motion.slow)
end
end)
end
function _0x6E8B.button(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17, _0xF0A3, _0x2393 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(65,99,116,105,111,110), _0xB9A3.Description, 48)
_0x2393.TextColor3 = _0xB9A3.Danger and _0xD615.Color.Danger or _0xD615.Color.Text
local _0xE1F8 = _0xF7C8.new(_0x0C17,string.char(99,104,101,118,114,111,110), 13, _0xB9A3.Danger and _0xD615.Color.Danger or _0xD615.Color.Faint, 0.25)
_0xE1F8.AnchorPoint = Vector2.new(1, 0.5)
_0xE1F8.Position = UDim2.new(1, -14, 0.5, 0)
local _0x34FF = Instance.new(string.char(85,73,83,99,97,108,101))
_0x34FF.Parent = _0x0C17
local _0x90FC = _0xB9A3.Disabled == true
if _0x90FC then
_0x0C17:SetAttribute(string.char(68,105,115,97,98,108,101,100), true)
_0x0C17.BackgroundTransparency = 0.5
_0x2393.TextColor3 = _0xD615.Color.Faint
_0xE1F8.Visible = false
end
local _0xF8CF = _0xB9A3.Variant ==string.char(97,99,99,101,110,116)if _0xF8CF then
_0x0C17.BackgroundColor3 = _0xD615.Color.Accent
_0x2393.TextColor3 = _0xD615.Color.AccentText
_0xE1F8.Visible = false
_0xF0A3.Color = _0xD615.Color.AccentHover
_0xF0A3.Transparency = 0.25
local _0xE9CE = _0x0C17:FindFirstChild(string.char(82,111,119,68,101,115,99,114,105,112,116,105,111,110))
if _0xE9CE then
_0xE9CE.TextColor3 = _0xD615.Color.AccentText
_0xE9CE.TextTransparency = 0.25
end
end
if _0xB9A3.Icon then
local _0x40D8 = _0xF7C8.new(_0x0C17, _0xB9A3.Icon, 14, _0xF8CF and _0xD615.Color.AccentText or _0xD615.Color.Muted)
_0x40D8.Position = UDim2.fromOffset(14, 17)
_0x2393.Position = UDim2.fromOffset(38, _0xB9A3.Description and 11 or 13)
_0x2393.Size = UDim2.new(1, -66, 0, _0xB9A3.Description and 16 or 20)
local _0xE9CE = _0x0C17:FindFirstChild(string.char(82,111,119,68,101,115,99,114,105,112,116,105,111,110))
if _0xE9CE then _0xE9CE.Position = UDim2.fromOffset(38, 29) end
end
if _0xB9A3.Badge then
local _0x5864 = _0x8E32.frame(_0x0C17, {
Name =string.char(66,97,100,103,101),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(24, 18),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -34, 0.5, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 9,
})
_0x8E32.text(_0x5864, {
Text = tostring(_0xB9A3.Badge),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 10,
})
end
local _0xA99D = false
if _0xB9A3.Variant ==string.char(108,111,97,100,105,110,103)and not _0x90FC then
local _0xFACF = {}
for _0x8936 = 1, 3 do
local _0xCB81 = _0x8E32.frame(_0x0C17, {
Name =string.char(68,111,116).. _0x8936,
Color = _0xD615.Color.Accent,
Size = UDim2.fromOffset(5, 5),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -18 - (3 - _0x8936) * 9, 0.5, 0),
Radius = _0xD615.Radius.pill,
Transparency = 1,
ZIndex = 9,
})
_0xFACF[_0x8936] = _0xCB81
end
local _0x8D18
_0x8D18 = _0x3D38.Heartbeat:Connect(function()
if not _0x0C17.Parent then
_0x8D18:Disconnect()
return
end
if not _0xA99D then return end
for _0x8936, _0xCB81 in ipairs(_0xFACF) do
local _0x9B09 = (os.clock() * 3 + _0x8936 * 0.4) % 2
_0xCB81.BackgroundTransparency = _0x9B09 > 1 and 0.7 or 0.05
end
end)
_0xF773.state.jan:Add(_0x8D18)
end
if not _0x90FC then
_0xCA79(_0x0C17, _0x34FF, _0xF0A3)
_0x0C17.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xA01E.press(_0x34FF, 0.015)
end
end)
local _0x8D18 = _0x0C17.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
if _0xB9A3.Variant ==string.char(108,111,97,100,105,110,103)then
_0xA99D = true
task.delay(1.4, function() _0xA99D = false end)
end
if _0xB9A3.Callback then
local _0xC6EE, _0xE94D = pcall(_0xB9A3.Callback)
if not _0xC6EE then
_0x6E8B.notify(_0xF773.state, { Title =string.char(65,99,116,105,111,110,32,102,97,105,108,101,100), Text = tostring(_0xE94D), Type =string.char(101,114,114,111,114)})
end
end
end)
_0xF773.state.jan:Add(_0x8D18)
end
return _0x0C17
end
function _0x6E8B.toggle(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(84,111,103,103,108,101), _0xB9A3.Description, _0xB9A3.Description and 56 or 46)
local _0x0B4D = _0x8E32.frame(_0x0C17, {
Name =string.char(84,114,97,99,107),
Color = _0xD615.Color.Border,
Size = UDim2.fromOffset(40, 22),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
_0x8E32.stroke(_0x0B4D, _0xD615.Color.Border, 1, 0.55)
local _0x84ED = _0x8E32.frame(_0x0B4D, {
Name =string.char(75,110,111,98),
Color = _0xD615.Color.Text,
Size = UDim2.fromOffset(16, 16),
Position = UDim2.fromOffset(3, 3),
Radius = _0xD615.Radius.pill,
ZIndex = 11,
})
local _0xD352 = _0xB9A3.Default == true
local _0x90FC = _0xB9A3.Disabled == true
local _0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xD352, function(_0x4191)
_0xD352 = _0x4191
_0x8E32.tween(_0x84ED, { Position = UDim2.fromOffset(_0x4191 and 21 or 3, 3) }, _0xD615.Motion.base, _0xD615.Motion.ease)
_0x8E32.tween(_0x0B4D, { BackgroundColor3 = _0x4191 and _0xD615.Color.Accent or _0xD615.Color.Border }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0x4191) end
end)
_0x84ED.Position = UDim2.fromOffset(_0xD352 and 21 or 3, 3)
_0x0B4D.BackgroundColor3 = _0xD352 and _0xD615.Color.Accent or _0xD615.Color.Border
if _0x90FC then
_0x0C17.BackgroundTransparency = 0.35
_0x0B4D.BackgroundTransparency = 0.45
_0x84ED.BackgroundTransparency = 0.45
else
_0xCA79(_0x0C17, nil)
_0x0C17.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x4191 = not _0xD352
if _0x3DAA then _0x3DAA.value = _0x4191 end
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, false)
if not _0x3DAA then
_0xD352 = _0x4191
_0x0B4D.BackgroundColor3 = _0x4191 and _0xD615.Color.Accent or _0xD615.Color.Border
_0x84ED.Position = UDim2.fromOffset(_0x4191 and 21 or 3, 3)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0x4191) end
end
end)
end
return {
Get = function() return _0xD352 end,
Set = function(_0x4191, silent) _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, silent) end,
}
end
function _0x6E8B.slider(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(83,108,105,100,101,114), _0xB9A3.Description, _0xB9A3.Description and 74 or 64)
local _0x2FCB = _0xB9A3.Min or 0
local _0x9F04 = _0xB9A3.Max or 100
local _0x5D3B = _0xB9A3.Step or 1
local _0xBB7F = _0xB9A3.Suffix or""local _0xD352 = _0x8E32.clamp(_0xB9A3.Default or _0x2FCB, _0x2FCB, _0x9F04)
local _0xED7B = _0x8E32.text(_0x0C17, {
Name =string.char(86,97,108,117,101),
Text = _0x8E32.roundDisplay(_0xD352, _0x5D3B) .. _0xBB7F,
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(80, 20),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 12),
ZIndex = 10,
})
local _0x0B4D = _0x8E32.frame(_0x0C17, {
Name =string.char(84,114,97,99,107),
Color = _0xD615.Color.Border,
Size = UDim2.new(1, -28, 0, 4),
Position = UDim2.new(0, 14, 1, -18),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
_0x0B4D.Active = true
local _0xBC99 = _0x8E32.frame(_0x0B4D, {
Name =string.char(70,105,108,108),
Color = _0xD615.Color.Accent,
Size = UDim2.fromScale(0, 1),
Radius = _0xD615.Radius.pill,
ZIndex = 11,
})
_0xD615.Bind(_0xBC99,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51))
local _0x84ED = _0x8E32.frame(_0x0B4D, {
Name =string.char(75,110,111,98),
Color = _0xD615.Color.Text,
Size = UDim2.fromOffset(12, 12),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 12,
})
local _0x1DEB = _0x8E32.frame(_0x84ED, {
Name =string.char(82,105,110,103),
Color = _0xD615.Color.Accent,
Transparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 11,
})
_0x8E32.corner(_0x1DEB, _0xD615.Radius.pill)
_0x8E32.stroke(_0x1DEB, _0xD615.Color.Accent, 1, 1)
local _0x86D5 = 6
local _0x118E = _0x8E32.frame(_0x0C17, {
Name =string.char(71,114,97,98),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -16, 0, 22),
Position = UDim2.new(0, 8, 1, -27),
ZIndex = 14,
})
_0x118E.Active = true
local _0x90FC = _0xB9A3.Disabled == true
local function _0xCAE1(_0x8F0D)
return UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 0.5, 0)
end
local function _0x4F67(_0x4191, animate)
local _0x8F0D = (_0x9F04 - _0x2FCB == 0) and 0 or (_0x4191 - _0x2FCB) / (_0x9F04 - _0x2FCB)
local _0x984E = _0xCAE1(_0x8F0D)
if animate then
_0x8E32.tween(_0xBC99, { Size = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 1, 0) }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0x84ED, { Position = _0x984E }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
else
_0xBC99.Size = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 1, 0)
_0x84ED.Position = _0x984E
end
_0xED7B.Text = _0x8E32.roundDisplay(_0x4191, _0x5D3B) .. _0xBB7F
end
local _0x3DAA
_0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xD352, function(_0x4191)
local _0x1086 = tonumber(_0x4191)
if _0x1086 == nil and type(_0x4191) ==string.char(115,116,114,105,110,103)and _0xB9A3.Alias then _0x1086 = tonumber(_0xB9A3.Alias[_0x4191]) end
if _0x1086 == nil then _0x1086 = tonumber(_0xB9A3.Default) or _0x2FCB end
_0xD352 = _0x8E32.clamp(_0x1086, _0x2FCB, _0x9F04)
if _0x3DAA then _0x3DAA.value = _0xD352 end
_0x4F67(_0xD352, true)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xD352) end
end)
_0x4F67(_0xD352, false)
if _0x90FC then
_0x0C17.BackgroundTransparency = 0.35
_0x0B4D.BackgroundTransparency = 0.45
_0x84ED.BackgroundTransparency = 0.45
else
_0xCA79(_0x0C17, nil)
local _0xFBDE = false
local function _0xCBB5(inputX)
local _0x2976 = math.max(_0x0B4D.AbsoluteSize.X, 1)
local _0xC165 = math.max(_0x2976 - 2 * _0x86D5, 1)
local _0xCCB8 = (inputX - _0x0B4D.AbsolutePosition.X - _0x86D5) / _0xC165
local _0x4191 = _0x8E32.clamp(_0x8E32.snap(_0x2FCB + _0x8E32.clamp(_0xCCB8, 0, 1) * (_0x9F04 - _0x2FCB), _0x5D3B), _0x2FCB, _0x9F04)
if _0x4191 == _0xD352 then return end
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, false)
if not _0x3DAA then
_0xD352 = _0x4191
_0x4F67(_0xD352, false)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xD352) end
end
end
local function _0x0BA8(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = true
_0xCBB5(input.Position.X)
end
end
_0x118E.InputBegan:Connect(_0x0BA8)
_0x0B4D.InputBegan:Connect(_0x0BA8)
_0xF773.state.jan:Add(_0x4908.InputChanged:Connect(function(input)
if not _0xFBDE then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xCBB5(input.Position.X)
end
end))
_0xF773.state.jan:Add(_0x4908.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = false
end
end))
_0x118E.MouseEnter:Connect(function()
_0x8E32.tween(_0x1DEB, { BackgroundTransparency = 0.75 }, _0xD615.Motion.fast)
end)
_0x118E.MouseLeave:Connect(function()
_0x8E32.tween(_0x1DEB, { BackgroundTransparency = 1 }, _0xD615.Motion.fast)
end)
end
return {
Get = function() return _0xD352 end,
Set = function(_0x4191, silent) _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, silent) end,
}
end
function _0x6E8B.segmented(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x8BF9 = _0xB9A3.Options or {}
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(84,97,98,115), _0xB9A3.Description, _0xB9A3.Description and 82 or 72, 24)
local _0xC73E = _0x8E32.frame(_0x0C17, {
Name =string.char(83,101,103,109,101,110,116,115),
Color = _0xD615.Color.Sunken,
Size = UDim2.new(1, -28, 0, 30),
Position = UDim2.fromOffset(14, _0xB9A3.Description and 48 or 38),
Radius = _0xD615.Radius.sm,
ZIndex = 9,
})
_0x8E32.stroke(_0xC73E, _0xD615.Color.BorderSoft, 1, 0.4)
local _0x8521 = 3
local _0x2E60 = _0x8E32.frame(_0xC73E, {
Name =string.char(73,110,100,105,99,97,116,111,114),
Color = _0xD615.Color.Surface2,
Size = UDim2.new(1 / math.max(1, #_0x8BF9), -_0x8521 * 2, 1, -_0x8521 * 2),
Position = UDim2.fromOffset(_0x8521, _0x8521),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
_0x8E32.stroke(_0x2E60, _0xD615.Color.Border, 1, 0.35)
local _0xEC7B = {}
local _0x6411 = 1
for _0x8936, option in ipairs(_0x8BF9) do
local _0x6B18 = type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)
local _0x2DE0 = _0xB91F(_0xC73E, {
Name =string.char(83,101,103,109,101,110,116,95).. _0x8936,
Color = _0xD615.Color.Sunken,
Transparency = 1,
Size = UDim2.new(1 / math.max(1, #_0x8BF9), 0, 1, 0),
Position = UDim2.fromScale((_0x8936 - 1) / math.max(1, #_0x8BF9), 0),
Radius = _0xD615.Radius.xs,
ZIndex = 11,
})
local _0xDC71 = _0x8E32.text(_0x2DE0, {
Text = _0x6B18,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 12,
})
_0xDC71.TextTruncate = Enum.TextTruncate.AtEnd
_0x2DE0.MouseEnter:Connect(function()
if _0x6411 ~= _0x8936 then _0x8E32.tween(_0xDC71, { TextColor3 = _0xD615.Color.Text }, _0xD615.Motion.fast) end
end)
_0x2DE0.MouseLeave:Connect(function()
if _0x6411 ~= _0x8936 then _0x8E32.tween(_0xDC71, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast) end
end)
_0xEC7B[_0x8936] = { _0x2DE0 = _0x2DE0, _0x6B18 = _0xDC71, _0x68B9 = _0x6B18 }
end
local _0x3DAA = nil
local function _0x4F67(_0x8936, animate)
_0x6411 = _0x8936
for buttonIndex, _0xE136 in ipairs(_0xEC7B) do
_0x8E32.tween(_0xE136.label, { TextColor3 = buttonIndex == _0x8936 and _0xD615.Color.Text or _0xD615.Color.Muted }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
end
local _0x984E = UDim2.new((_0x8936 - 1) / math.max(1, #_0xEC7B), _0x8521, 0, _0x8521)
if animate then
_0x8E32.tween(_0x2E60, { Position = _0x984E }, _0xD615.Motion.base, _0xD615.Motion.ease)
else
_0x2E60.Position = _0x984E
end
end
for _0x8936, _0xE136 in ipairs(_0xEC7B) do
_0x8E32.onClick(_0xE136.button, function()
if _0x6411 == _0x8936 then return end
_0x4F67(_0x8936, true)
if _0x3DAA then _0x6E8B.commit(_0xF773.state, _0x3DAA, _0xE136.name, false) end
end)
end
local _0x57BE = 1
for _0x8936, _0xE136 in ipairs(_0xEC7B) do
if _0xE136.name == _0xB9A3.Default then _0x57BE = _0x8936 end
end
_0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xEC7B[_0x57BE] and _0xEC7B[_0x57BE].name or nil, function(_0xD352)
for _0x8936, _0xE136 in ipairs(_0xEC7B) do
if _0xE136.name == _0xD352 then _0x4F67(_0x8936, true) end
end
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xD352) end
end)
_0x4F67(_0x57BE, false)
return {
Get = function() return _0xEC7B[_0x6411] and _0xEC7B[_0x6411].name end,
Set = function(_0xD352, silent)
for _0x8936, _0xE136 in ipairs(_0xEC7B) do
if _0xE136.name == _0xD352 then
_0x4F67(_0x8936, false)
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0xD352, silent)
return
end
end
end,
}
end
function _0x6E8B.chips(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x8BF9 = _0xB9A3.Options or {}
local _0xF7B2 = math.max(1, math.min(_0xB9A3.Columns or 3, 4))
local _0xB716 = math.max(1, math.ceil(#_0x8BF9 / _0xF7B2))
local _0xF715 = 6
local _0x1088 = 26
local _0x4BB8 = _0xB716 * _0x1088 + (_0xB716 - 1) * _0xF715
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(79,112,116,105,111,110,115), _0xB9A3.Description, (_0xB9A3.Description and 48 or 38) + _0x4BB8, 24)
local _0xEF2C = _0x8E32.frame(_0x0C17, {
Name =string.char(67,104,105,112,115),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, _0x4BB8),
Position = UDim2.fromOffset(14, _0xB9A3.Description and 46 or 36),
ZIndex = 9,
})
local _0x937A = Instance.new(string.char(85,73,71,114,105,100,76,97,121,111,117,116))
_0x937A.Name =string.char(67,104,105,112,115,76,97,121,111,117,116)_0x937A.CellSize = UDim2.new(1 / _0xF7B2, -(_0xF715 * (_0xF7B2 - 1)) / _0xF7B2, 0, _0x1088)
_0x937A.CellPadding = UDim2.fromOffset(_0xF715, _0xF715)
_0x937A.FillDirection = Enum.FillDirection.Horizontal
_0x937A.FillDirectionMaxCells = _0xF7B2
_0x937A.SortOrder = Enum.SortOrder.LayoutOrder
_0x937A.Parent = _0xEF2C
local _0xDE2E = {}
local _0x0A30 = {}
local _0x3DAA = nil
local function _0xFD24()
for _0x68B9, chip in pairs(_0x0A30) do
local _0x2BBE = _0xDE2E[_0x68B9] == true
_0x8E32.tween(chip.button, { BackgroundColor3 = _0x2BBE and _0xD615.Color.Accent or _0xD615.Color.Sunken }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
_0x8E32.tween(chip.stroke, { Color = _0x2BBE and _0xD615.Color.Accent or _0xD615.Color.Border, Transparency = _0x2BBE and 0.4 or 0.5 }, _0xD615.Motion.fast)
_0x8E32.tween(chip.label, { TextColor3 = _0x2BBE and _0xD615.Color.AccentText or _0xD615.Color.Muted }, _0xD615.Motion.fast)
end
end
for _0x12C0, option in ipairs(_0x8BF9) do
local _0x68B9 = type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)
local _0x2DE0 = _0xB91F(_0xEF2C, {
Name =string.char(67,104,105,112,95).. _0x68B9,
Color = _0xD615.Color.Sunken,
Size = UDim2.new(1 / _0xF7B2, -(_0xF715 * (_0xF7B2 - 1)) / _0xF7B2, 0, _0x1088),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
local _0xF0A3 = _0x8E32.stroke(_0x2DE0, _0xD615.Color.Border, 1, 0.5)
local _0x6B18 = _0x8E32.text(_0x2DE0, {
Text = _0x68B9,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -12, 1, 0),
Position = UDim2.fromOffset(6, 0),
ZIndex = 11,
})
_0x2DE0.LayoutOrder = #_0x8BF9
for _0x12C0, option in ipairs(_0x8BF9) do
if (type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)) == _0x68B9 then
_0x2DE0.LayoutOrder = table.find(_0x8BF9, option) or 1
end
end
_0x0A30[_0x68B9] = { _0x2DE0 = _0x2DE0, _0xF0A3 = _0xF0A3, _0x6B18 = _0x6B18 }
_0x8E32.onClick(_0x2DE0, function()
_0xDE2E[_0x68B9] = not _0xDE2E[_0x68B9]
if _0xDE2E[_0x68B9] then _0xDE2E[_0x68B9] = true end
_0xFD24()
if _0x3DAA then _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x6E8B.chipsValue(_0xDE2E), false) end
end)
end
local _0xC342 = _0xB9A3.Default or {}
for _0x12C0, _0x68B9 in ipairs(_0xC342) do _0xDE2E[_0x68B9] = true end
_0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0x6E8B.chipsValue(_0xDE2E), function(_0xD352)
_0xDE2E = {}
if type(_0xD352) ==string.char(116,97,98,108,101)then
for _0x68B9, _0x2BBE in pairs(_0xD352) do
if _0x2BBE == true then _0xDE2E[_0x68B9] = true end
end
end
_0xFD24()
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0x6E8B.chipsValue(_0xDE2E)) end
end)
_0xFD24()
return {
Get = function() return _0x6E8B.chipsValue(_0xDE2E) end,
Set = function(_0xD352, silent)
_0xDE2E = {}
for _0x68B9, _0x2BBE in pairs(_0xD352 or {}) do
if _0x2BBE == true then _0xDE2E[_0x68B9] = true end
end
_0xFD24()
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x6E8B.chipsValue(_0xDE2E), silent)
end,
}
end
function _0x6E8B.chipsValue(_0xDE2E)
local _0x3404 = {}
for _0x68B9, _0x2BBE in pairs(_0xDE2E) do
_0x3404[_0x68B9] = _0x2BBE == true
end
return _0x3404
end
function _0x6E8B.sliderInput(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(83,108,105,100,101,114), _0xB9A3.Description, _0xB9A3.Description and 78 or 68, 108)
local _0x2FCB = _0xB9A3.Min or 0
local _0x9F04 = _0xB9A3.Max or 100
local _0x5D3B = _0xB9A3.Step or 1
local _0xD352 = _0x8E32.clamp(_0xB9A3.Default or _0x2FCB, _0x2FCB, _0x9F04)
local _0x39B8 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x39B8.Name =string.char(86,97,108,117,101)_0x39B8.BackgroundColor3 = _0xD615.Color.Sunken
_0x39B8.BorderSizePixel = 0
_0x39B8.ClearTextOnFocus = false
_0x39B8.Font = _0xD615.Font.medium
_0x39B8.TextSize = _0xD615.Text.small
_0x39B8.TextColor3 = _0xD615.Color.Text
_0x39B8.Text = _0x8E32.roundDisplay(_0xD352, _0x5D3B)
_0x39B8.TextXAlignment = Enum.TextXAlignment.Center
_0x39B8.Size = UDim2.fromOffset(62, 28)
_0x39B8.AnchorPoint = Vector2.new(1, 0)
_0x39B8.Position = UDim2.new(1, -78, 0, _0xB9A3.Description and 11 or 13)
_0x39B8.ZIndex = 10
_0x39B8.Parent = _0x0C17
_0x8E32.corner(_0x39B8, _0xD615.Radius.xs)
local _0x3DBF = _0x8E32.stroke(_0x39B8, _0xD615.Color.Border, 1, 0.3)
local _0x7897 = _0xB91F(_0x0C17, {
Name =string.char(65,112,112,108,121),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(56, 28),
Position = UDim2.new(1, -70, 0, _0xB9A3.Description and 11 or 13),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
_0x8E32.stroke(_0x7897, _0xD615.Color.Border, 1, 0.4)
local _0x950B = _0x8E32.text(_0x7897, {
Text =string.char(83,101,116),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0x0B4D = _0x8E32.frame(_0x0C17, {
Name =string.char(84,114,97,99,107),
Color = _0xD615.Color.Border,
Size = UDim2.new(1, -28, 0, 4),
Position = UDim2.new(0, 14, 1, -16),
Radius = _0xD615.Radius.pill,
ZIndex = 9,
})
_0x0B4D.Active = true
local _0xBC99 = _0x8E32.frame(_0x0B4D, {
Name =string.char(70,105,108,108),
Color = _0xD615.Color.Accent,
Size = UDim2.fromScale(0, 1),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
local _0xE6C2 = _0x8E32.frame(_0x0B4D, {
Name =string.char(84,104,117,109,98),
Color = _0xD615.Color.Text,
Size = UDim2.fromOffset(12, 12),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 11,
})
local _0x86D5 = 6
local _0x118E = _0x8E32.frame(_0x0C17, {
Name =string.char(71,114,97,98),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -16, 0, 22),
Position = UDim2.new(0, 8, 1, -25),
ZIndex = 14,
})
_0x118E.Active = true
local function _0x4F67(_0x4191, animate)
local _0x8F0D = (_0x9F04 - _0x2FCB == 0) and 0 or (_0x4191 - _0x2FCB) / (_0x9F04 - _0x2FCB)
local _0x984E = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 0.5, 0)
if animate then
_0x8E32.tween(_0xBC99, { Size = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 1, 0) }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0xE6C2, { Position = _0x984E }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
else
_0xBC99.Size = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 1, 0)
_0xE6C2.Position = _0x984E
end
_0x39B8.Text = _0x8E32.roundDisplay(_0x4191, _0x5D3B)
end
local _0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xD352, function(_0x4191)
_0xD352 = _0x8E32.clamp(tonumber(_0x4191) or _0xD352, _0x2FCB, _0x9F04)
_0x4F67(_0xD352, true)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xD352) end
end)
_0x4F67(_0xD352, false)
local function _0xB379()
local _0x4D72 = tonumber(_0x39B8.Text)
if not _0x4D72 then
_0x4F67(_0xD352, true)
return
end
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x8E32.clamp(_0x8E32.snap(_0x4D72, _0x5D3B), _0x2FCB, _0x9F04), false)
end
local _0xFBDE = false
local function _0xCBB5(inputX)
local _0x2976 = math.max(_0x0B4D.AbsoluteSize.X, 1)
local _0xC165 = math.max(_0x2976 - 2 * _0x86D5, 1)
local _0xCCB8 = (inputX - _0x0B4D.AbsolutePosition.X - _0x86D5) / _0xC165
local _0x4191 = _0x8E32.clamp(_0x8E32.snap(_0x2FCB + _0x8E32.clamp(_0xCCB8, 0, 1) * (_0x9F04 - _0x2FCB), _0x5D3B), _0x2FCB, _0x9F04)
if _0x4191 == _0xD352 then return end
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, false)
end
local function _0x0BA8(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = true
_0xCBB5(input.Position.X)
end
end
_0x118E.InputBegan:Connect(_0x0BA8)
_0x0B4D.InputBegan:Connect(_0x0BA8)
_0xF773.state.jan:Add(_0x4908.InputChanged:Connect(function(input)
if not _0xFBDE then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xCBB5(input.Position.X)
end
end))
_0xF773.state.jan:Add(_0x4908.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = false
end
end))
_0x39B8.Focused:Connect(function() _0x8E32.tween(_0x3DBF, { Color = _0xD615.Color.Accent, Transparency = 0 }, _0xD615.Motion.fast) end)
_0x39B8.FocusLost:Connect(function(enterPressed)
_0x8E32.tween(_0x3DBF, { Color = _0xD615.Color.Border, Transparency = 0.3 }, _0xD615.Motion.fast)
if enterPressed then _0xB379() end
end)
_0x8E32.onClick(_0x7897, _0xB379)
_0x7897.MouseEnter:Connect(function()
_0x8E32.tween(_0x7897, { BackgroundColor3 = _0xD615.Color.Elevated }, _0xD615.Motion.fast)
_0x8E32.tween(_0x950B, { TextColor3 = _0xD615.Color.Text }, _0xD615.Motion.fast)
end)
_0x7897.MouseLeave:Connect(function()
_0x8E32.tween(_0x7897, { BackgroundColor3 = _0xD615.Color.Surface2 }, _0xD615.Motion.fast)
_0x8E32.tween(_0x950B, { TextColor3 = _0xD615.Color.Muted }, _0xD615.Motion.fast)
end)
return {
Get = function() return _0xD352 end,
Set = function(_0x4191, silent) _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, silent) end,
}
end
function _0x6E8B.numberField(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(78,117,109,98,101,114), _0xB9A3.Description, _0xB9A3.Description and 104 or 94, 108)
local _0x2FCB = _0xB9A3.Min or 0
local _0x9F04 = _0xB9A3.Max or 9999
local _0xD352 = _0x8E32.clamp(_0xB9A3.Default or _0x2FCB, _0x2FCB, _0x9F04)
local _0x39B8 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x39B8.Name =string.char(70,105,101,108,100)_0x39B8.BackgroundColor3 = _0xD615.Color.Sunken
_0x39B8.BorderSizePixel = 0
_0x39B8.ClearTextOnFocus = false
_0x39B8.Font = _0xD615.Font.medium
_0x39B8.TextSize = _0xD615.Text.small
_0x39B8.TextColor3 = _0xD615.Color.Text
_0x39B8.Text = tostring(_0xD352)
_0x39B8.TextXAlignment = Enum.TextXAlignment.Center
_0x39B8.Size = UDim2.fromOffset(72, 28)
_0x39B8.AnchorPoint = Vector2.new(1, 0)
_0x39B8.Position = UDim2.new(1, -78, 0, _0xB9A3.Description and 11 or 13)
_0x39B8.ZIndex = 10
_0x39B8.Parent = _0x0C17
_0x8E32.corner(_0x39B8, _0xD615.Radius.xs)
local _0x3DBF = _0x8E32.stroke(_0x39B8, _0xD615.Color.Border, 1, 0.3)
local _0x7897 = _0xB91F(_0x0C17, {
Name =string.char(65,112,112,108,121),
Color = _0xD615.Color.Accent,
Size = UDim2.fromOffset(56, 28),
Position = UDim2.new(1, -70, 0, _0xB9A3.Description and 11 or 13),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
local _0x950B = _0x8E32.text(_0x7897, {
Text =string.char(65,112,112,108,121),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.AccentText,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0x07C3 = _0xB9A3.Presets or {}
local _0x81E7 = _0x8E32.frame(_0x0C17, {
Name =string.char(80,114,101,115,101,116,115),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 24),
Position = UDim2.fromOffset(14, _0xB9A3.Description and 56 or 48),
ZIndex = 9,
})
_0x8E32.list(_0x81E7, Enum.FillDirection.Horizontal, 6)
local _0x3DAA = nil
local function _0x4F67(_0x4191)
_0xD352 = _0x8E32.clamp(_0x4191, _0x2FCB, _0x9F04)
_0x39B8.Text = tostring(math.floor(_0xD352 + 0.5))
end
for _0x12C0, preset in ipairs(_0x07C3) do
local _0x2DE0 = _0xB91F(_0x81E7, {
Name =string.char(80,114,101,115,101,116,95).. tostring(preset),
Color = _0xD615.Color.Sunken,
Size = UDim2.fromOffset(48, 22),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
_0x8E32.stroke(_0x2DE0, _0xD615.Color.Border, 1, 0.5)
_0x8E32.text(_0x2DE0, {
Text = tostring(preset),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
_0x8E32.onClick(_0x2DE0, function()
if _0x3DAA then _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x8E32.clamp(preset, _0x2FCB, _0x9F04), false) end
end)
end
_0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xD352, function(_0x4191)
local _0xCB3E = tonumber(_0x4191) or _0xD352
_0x4F67(_0xCB3E)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xCB3E) end
end)
local function _0xB379()
local _0x4D72 = tonumber(_0x39B8.Text)
if not _0x4D72 then
_0x4F67(_0xD352)
return
end
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x8E32.clamp(math.floor(_0x4D72 + 0.5), _0x2FCB, _0x9F04), false)
end
_0x39B8.Focused:Connect(function() _0x8E32.tween(_0x3DBF, { Color = _0xD615.Color.Accent, Transparency = 0 }, _0xD615.Motion.fast) end)
_0x39B8.FocusLost:Connect(function(enterPressed)
_0x8E32.tween(_0x3DBF, { Color = _0xD615.Color.Border, Transparency = 0.3 }, _0xD615.Motion.fast)
if enterPressed then _0xB379() end
end)
_0x8E32.onClick(_0x7897, _0xB379)
_0x7897.MouseEnter:Connect(function() _0x8E32.tween(_0x7897, { BackgroundColor3 = _0xD615.Color.AccentHover }, _0xD615.Motion.fast) end)
_0x7897.MouseLeave:Connect(function() _0x8E32.tween(_0x7897, { BackgroundColor3 = _0xD615.Color.Accent }, _0xD615.Motion.fast) end)
if _0x950B then _0x950B.Visible = true end
return {
Get = function() return _0xD352 end,
Set = function(_0x4191, silent) _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, silent) end,
}
end
local _0xAB88 = { Off = 0, Slow = 45, Normal = 120, Fast = 240 }
local _0xF1C1 = 28
function _0x6E8B.settleCursor(_0x532F, instant)
local _0xA9D7 = _0x532F.cursorSpinLayer
if not _0xA9D7 or not _0xA9D7.Parent then return end
if _0x532F.cursorSettleTween then
pcall(function() _0x532F.cursorSettleTween:Cancel() end)
_0x532F.cursorSettleTween = nil
end
local _0xEFA7 = _0x532F.cursorBiased or _0xA9D7.Rotation or 0
local _0x984E = math.floor(_0xEFA7 / 90 + 0.5) * 90
_0x532F.cursorBiased = _0x984E % 360
if instant or _0xD615.ReducedMotion then
_0xA9D7.Rotation = _0x984E
return _0x984E
end
_0x532F.cursorSettleTween = _0x8E32.tween(_0xA9D7, { Rotation = _0x984E }, _0xD615.Motion.base, _0xD615.Motion.easeSoft, nil, function()
_0x532F.cursorSettleTween = nil
if _0xA9D7.Parent then _0xA9D7.Rotation = _0x984E % 360 end
end)
return _0x984E
end
function _0x6E8B.setCursorSpin(_0x532F, _0xD352)
local _0x95D6 = _0xAB88[_0xD352]
if type(_0xD352) ==string.char(110,117,109,98,101,114)then _0x95D6 = _0xD352 end
if _0x95D6 == nil then
_0x95D6 = _0xAB88.Normal
_0xD352 =string.char(78,111,114,109,97,108)end
_0x532F.cursorSpin = _0x95D6
_0x532F.cursorSpinName = _0xD352
if _0x95D6 <= 0 then
_0x6E8B.settleCursor(_0x532F)
else
if _0x532F.cursorSettleTween then
pcall(function() _0x532F.cursorSettleTween:Cancel() end)
_0x532F.cursorSettleTween = nil
end
local _0xA9D7 = _0x532F.cursorSpinLayer
if _0xA9D7 and _0xA9D7.Parent then _0x532F.cursorBiased = _0xA9D7.Rotation % 360 end
end
return _0x95D6
end
local function _0xAE19(_0xCFE9, _0x68B9, _0x6D3A, _0xA20F, _0x2976, _0xAB26)
return _0x8E32.frame(_0xCFE9, {
Name = _0x68B9,
Color = _0xD615.Color.Text,
Transparency = 0.1,
Size = UDim2.fromOffset(_0x2976, _0xAB26),
Position = UDim2.fromOffset(_0x6D3A, _0xA20F),
Radius = _0xD615.Radius.xs,
ZIndex = 5001,
})
end
function _0x6E8B.cursorLayer(_0x532F)
if _0x532F.cursorLayer and _0x532F.cursorLayer.Parent then return _0x532F.cursorLayer end
if not _0x532F.root or not _0x532F.root.Parent then return nil end
local _0xA0D7 = _0x8E32.frame(_0x532F.root, {
Name =string.char(67,117,114,115,111,114),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(_0xF1C1, _0xF1C1),
Anchor = Vector2.new(0.5, 0.5),
ZIndex = 5000,
})
local _0xA9D7 = _0x8E32.frame(_0xA0D7, {
Name =string.char(83,112,105,110),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.fromScale(1, 1),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
ZIndex = 5000,
})
local _0xF715 = 10
local _0x17CA = 2
local _0x33C8 = math.floor((_0xF1C1 - _0xF715) / 2)
local _0xDE32 = math.floor((_0xF1C1 - _0x17CA) / 2)
_0xAE19(_0xA9D7,string.char(65,114,109,84,111,112), _0xDE32, 0, _0x17CA, _0x33C8)
_0xAE19(_0xA9D7,string.char(65,114,109,66,111,116,116,111,109), _0xDE32, _0xF1C1 - _0x33C8, _0x17CA, _0x33C8)
_0xAE19(_0xA9D7,string.char(65,114,109,76,101,102,116), 0, _0xDE32, _0x33C8, _0x17CA)
_0xAE19(_0xA9D7,string.char(65,114,109,82,105,103,104,116), _0xF1C1 - _0x33C8, _0xDE32, _0x33C8, _0x17CA)
_0x8E32.frame(_0xA9D7, {
Name =string.char(68,111,116),
Color = _0xD615.Color.Accent,
Size = UDim2.fromOffset(4, 4),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0xD615.Radius.pill,
ZIndex = 5002,
})
_0x532F.cursorLayer = _0xA0D7
_0x532F.cursorSpinLayer = _0xA9D7
_0x532F.cursorBiased = _0x532F.cursorBiased or 0
local _0x0A05 = _0x4908:GetMouseLocation()
_0xA0D7.Position = UDim2.fromOffset(_0x0A05.X, _0x0A05.Y)
local _0x8D18 = _0x3D38.Heartbeat:Connect(function(_0x800C)
if not _0xA0D7.Parent then return end
local _0xBD43 = _0x4908:GetMouseLocation()
_0xA0D7.Position = UDim2.fromOffset(_0xBD43.X, _0xBD43.Y)
local _0x95D6 = _0x532F.cursorSpin or 0
if _0x95D6 <= 0 or not _0xA9D7.Parent then return end
_0x532F.cursorBiased = ((_0x532F.cursorBiased or 0) + _0x95D6 * (_0x800C or 0.016)) % 360
_0xA9D7.Rotation = _0x532F.cursorBiased
end)
if _0x532F.jan then _0x532F.jan:Add(_0x8D18) end
_0x532F.cursorConnection = _0x8D18
local _0xE520 = _0x532F.cursorSpin
if _0xE520 == nil then _0xE520 = _0x532F.cursorSpinName end
_0x6E8B.setCursorSpin(_0x532F, _0xE520)
return _0xA0D7
endlocal _0xB778 = 120
local _0x94DA = 10
local function _0xC33F(_0x532F, factory)
local _0xC6EE, _0x8D18 = pcall(factory)
if not _0xC6EE or not _0x8D18 then return false end
_0x532F.cursorExtra = _0x532F.cursorExtra or {}
table.insert(_0x532F.cursorExtra, _0x8D18)
if _0x532F.jan then _0x532F.jan:Add(_0x8D18) end
return true
end
local function _0xF2BF(_0x532F)
local _0x0F01 = _0x532F.cursorExtra
_0x532F.cursorExtra = nil
if not _0x0F01 then return end
for _0x12C0, _0x8D18 in ipairs(_0x0F01) do
pcall(function() _0x8D18:Disconnect() end)
end
end
local function _0xF8B5(_0x532F)
local function _0xFAAD() _0x6E8B.pulseCursor(_0x532F) end
_0xC33F(_0x532F, function()
return _0x4908:GetPropertyChangedSignal(string.char(77,111,117,115,101,66,101,104,97,118,105,111,114)):Connect(_0xFAAD)
end)
local _0x96ED = _0x938B()
if not _0x96ED then return end
_0xC33F(_0x532F, function()
return _0x96ED:GetPropertyChangedSignal(string.char(67,97,109,101,114,97,77,111,100,101)):Connect(_0xFAAD)
end)
local function _0x82C0(tool)
if not tool or tool.ClassName ~=string.char(84,111,111,108)then return end
_0xC33F(_0x532F, function() return tool.Equipped:Connect(_0xFAAD) end)
_0xC33F(_0x532F, function() return tool.Unequipped:Connect(_0xFAAD) end)
end
local function _0x2930(_0xF581)
if not _0xF581 then return end
_0xC33F(_0x532F, function()
return _0xF581.ChildAdded:Connect(function(_0xE98D)
_0x82C0(_0xE98D)
_0xFAAD()
end)
end)
_0xC33F(_0x532F, function()
return _0xF581.ChildRemoved:Connect(function(_0xE98D)
if _0xE98D and _0xE98D.ClassName ==string.char(84,111,111,108)then _0xFAAD() end
end)
end)
for _0x12C0, _0xE98D in ipairs(_0xF581:GetChildren()) do
_0x82C0(_0xE98D)
end
end
_0x2930(_0x96ED.Character)
_0xC33F(_0x532F, function()
return _0x96ED.CharacterAdded:Connect(function(_0xF581)
_0xFAAD()
_0x2930(_0xF581)
end)
end)
endlocal _0xAB31 = {
crosshair = true,
cross = true,
reticle = true,
crosshairgui = true,
cursor = true,
_0x0F8B = true,
aimdot = true,
sight = true,
}
local _0x6C94 = {}
local _0xC20E = {string.char(75,97,122,97,110,72,85,68,46,67,114,111,115,115,104,97,105,114),string.char(75,97,122,97,110,72,85,68,46,70,114,97,109,101),
}
local function _0xC1EF(_0x27CF)
if type(_0x27CF) ~=string.char(115,116,114,105,110,103)or _0x27CF ==""then return false end
local _0x9DD7 = string.lower(_0x27CF)
_0x6C94[_0x9DD7] = true
for _0x12C0, _0x7BCD in ipairs(_0xC20E) do
if string.lower(_0x7BCD) == _0x9DD7 then return true end
end
table.insert(_0xC20E, _0x27CF)
return true
end
for _0x12C0, _0x27CF in ipairs(_0xC20E) do _0x6C94[string.lower(_0x27CF)] = true end
local function _0x1CBE()
local _0x96ED = _0x938B()
if not _0x96ED then return nil end
local _0xC6EE, _0x7EAA = pcall(function() return _0x96ED:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105)) end)
if _0xC6EE and _0x7EAA then return _0x7EAA end
return nil
end
local function _0x45C5(_0x6379, _0xBEA8, maxParts)
if not _0x6379 then return nil end
local _0xF2C6 = {}
local _0x0623 = _0xBEA8
for _0x12C0 = 1, maxParts or 48 do
if not _0x0623 then return nil end
if _0x0623 == _0x6379 then
if #_0xF2C6 == 0 then return nil end
return table.concat(_0xF2C6,string.char(46))
end
local _0xD1CD, _0x68B9 = pcall(function() return _0x0623.Name end)
if not _0xD1CD or type(_0x68B9) ~=string.char(115,116,114,105,110,103)then return nil end
table.insert(_0xF2C6, 1, _0x68B9)
local _0xAAD8, _0x5CAB = pcall(function() return _0x0623.Parent end)
if not _0xAAD8 then return nil end
_0x0623 = _0x5CAB
end
return nil
end
local _0x2760 = 0
local function _0xC4F2()
if _0x2760 > 0 then return _0x2760 end
for _0x27CF in pairs(_0x6C94) do
local _0x12C0, _0xFACF = string.gsub(_0x27CF,string.char(37,46),"")
if _0xFACF + 1 > _0x2760 then _0x2760 = _0xFACF + 1 end
end
if _0x2760 == 0 then _0x2760 = 1 end
return _0x2760
end
local function _0x2664(_0x7EAA, _0xBEA8)
if next(_0x6C94) == nil then return false end
local _0x7321 = _0x45C5(_0x7EAA, _0xBEA8, _0xC4F2() + 1)
if _0x7321 == nil then return false end
return _0x6C94[string.lower(_0x7321)] == true
end
local function _0x177F(_0x532F, _0xBEA8)
local _0x6379 = _0x532F.root
if not _0x6379 then return false end
local _0xBB31, _0x68F5 = pcall(function() return _0xBEA8:IsDescendantOf(_0x6379) end)
if _0xBB31 and type(_0x68F5) ==string.char(98,111,111,108,101,97,110)then return _0x68F5 end
local _0x5CAB = _0xBEA8
for _0x12C0 = 1, 32 do
if not _0x5CAB then return false end
if _0x5CAB == _0x6379 then return true end
local _0xC6EE, _0x7155 = pcall(function() return _0x5CAB.Parent end)
if not _0xC6EE then return false end
_0x5CAB = _0x7155
end
return false
end
local function _0x5325(_0xBEA8)
local _0xC6EE, _0xD352 = pcall(function()
if _0xBEA8:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114)) then return _0xBEA8.Enabled end
return _0xBEA8.Visible
end)
if not _0xC6EE then return false, true end
return true, _0xD352
end
local function _0x9BEE(_0xBEA8)
local _0xC6EE, _0x08F7 = pcall(function() return _0xBEA8:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114)) end)
if _0xC6EE and _0x08F7 then returnstring.char(69,110,97,98,108,101,100)end
returnstring.char(86,105,115,105,98,108,101)end
local function _0x906C(_0xBEA8, _0xD352)
pcall(function()
if _0xBEA8:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114)) then
_0xBEA8.Enabled = _0xD352
else
_0xBEA8.Visible = _0xD352
end
end)
end
function _0x6E8B.scanGameCrosshair(_0x532F)
_0x532F.cursorScans = (_0x532F.cursorScans or 0) + 1
local _0x7EAA = _0x1CBE()
if not _0x7EAA then return 0 end
local _0x1FCB, _0xFC95 = pcall(function() return _0x7EAA:GetDescendants() end)
if not _0x1FCB or type(_0xFC95) ~=string.char(116,97,98,108,101)then return 0 end
local _0x0F01 = _0x532F.crosshairList or {}
local _0x33CA = {}
for _0x12C0, _0x0F44 in ipairs(_0x0F01) do _0x33CA[_0x0F44] = true end
local _0x1A73 = 0
for _0x12C0, _0x0F44 in ipairs(_0xFC95) do
local _0xD1CD, _0x68B9 = pcall(function() return _0x0F44.Name end)
local _0xF5E6 = _0xD1CD and type(_0x68B9) ==string.char(115,116,114,105,110,103)and _0xAB31[string.lower(_0x68B9)] == true
local _0x391F = (not _0xF5E6) and _0x2664(_0x7EAA, _0x0F44)
if (_0xF5E6 or _0x391F) and not _0x33CA[_0x0F44] and not _0x177F(_0x532F, _0x0F44) then
table.insert(_0x0F01, _0x0F44)
_0x33CA[_0x0F44] = true
_0x1A73 = _0x1A73 + 1
local _0x5197, _0xDD5C = _0x5325(_0x0F44)
_0x532F.crosshairPrev = _0x532F.crosshairPrev or {}
_0x532F.crosshairPrev[_0x0F44] = (_0x5197 and _0xDD5C) or true
end
end
_0x532F.crosshairList = _0x0F01
return _0x1A73
end
function _0x6E8B.muteGameCrosshair(_0x532F)
if _0x532F.cursorOn ~= true then return 0 end
local _0x0F01 = _0x532F.crosshairList
if not _0x0F01 then return 0 end
local _0xD744 = 0
for _0x8936 = #_0x0F01, 1, -1 do
local _0x0F44 = _0x0F01[_0x8936]
local _0xAAD8, _0x5CAB = pcall(function() return _0x0F44.Parent end)
if not _0xAAD8 or not _0x5CAB then
table.remove(_0x0F01, _0x8936)
if _0x532F.crosshairGuards and _0x532F.crosshairGuards[_0x0F44] then
pcall(function() _0x532F.crosshairGuards[_0x0F44]:Disconnect() end)
_0x532F.crosshairGuards[_0x0F44] = nil
end
else
local _0x5197, _0xDD5C = _0x5325(_0x0F44)
if _0x5197 and _0xDD5C then
_0x906C(_0x0F44, false)
_0xD744 = _0xD744 + 1
end
_0x6E8B.guardCrosshair(_0x532F, _0x0F44)
end
end
if _0xD744 > 0 then _0x532F.crosshairFights = (_0x532F.crosshairFights or 0) + _0xD744 end
return _0xD744
end
function _0x6E8B.guardCrosshair(_0x532F, _0x0F44)
if not _0x0F44 then return false end
_0x532F.crosshairGuards = _0x532F.crosshairGuards or {}
if _0x532F.crosshairGuards[_0x0F44] then return false end
local _0xBCB1 = _0x9BEE(_0x0F44)
local _0xC6EE, _0x8D18 = pcall(function()
return _0x0F44:GetPropertyChangedSignal(_0xBCB1):Connect(function()
if _0x532F.cursorOn ~= true then return end
local _0x5197, _0xDD5C = _0x5325(_0x0F44)
if not _0x5197 or not _0xDD5C then return end
if _0x177F(_0x532F, _0x0F44) then return end
_0x906C(_0x0F44, false)
_0x532F.cursorFights = (_0x532F.cursorFights or 0) + 1
_0x532F.crosshairFights = (_0x532F.crosshairFights or 0) + 1
end)
end)
if not _0xC6EE or not _0x8D18 then return false end
_0x532F.crosshairGuards[_0x0F44] = _0x8D18
if _0x532F.jan then _0x532F.jan:Add(_0x8D18) end
return true
end
function _0x6E8B.muteCursorPaths(_0x532F)
local _0x7EAA = _0x1CBE()
if not _0x7EAA then return 0 end
local _0x0F01 = _0x532F.crosshairList or {}
_0x532F.crosshairList = _0x0F01
local _0x33CA = {}
for _0x12C0, _0x0F44 in ipairs(_0x0F01) do _0x33CA[_0x0F44] = true end
local _0x337D = 0
for _0x12C0, _0x27CF in ipairs(_0xC20E) do
local _0x0623 = _0x7EAA
for _0xE5F6 in string.gmatch(_0x27CF,string.char(91,94,37,46,93,43)) do
if not _0x0623 then break end
local _0x9BBB, _0xE98D = pcall(function() return _0x0623:FindFirstChild(_0xE5F6) end)
_0x0623 = (_0x9BBB and _0xE98D) or nil
end
if _0x0623 and not _0x177F(_0x532F, _0x0623) then
if not _0x33CA[_0x0623] then
table.insert(_0x0F01, _0x0623)
_0x33CA[_0x0623] = true
local _0x0AF5, _0x934A = _0x5325(_0x0623)
_0x532F.crosshairPrev = _0x532F.crosshairPrev or {}
_0x532F.crosshairPrev[_0x0623] = (_0x0AF5 and _0x934A) or true
end
local _0x5197, _0xDD5C = _0x5325(_0x0623)
if _0x5197 and _0xDD5C then
_0x906C(_0x0623, false)
_0x337D = _0x337D + 1
end
_0x6E8B.guardCrosshair(_0x532F, _0x0623)
end
end
if _0x337D > 0 then _0x532F.cursorPathHits = (_0x532F.cursorPathHits or 0) + _0x337D end
return _0x337D
end
function _0x6E8B.restoreGameCrosshair(_0x532F)
local _0xD3C4 = _0x532F.crosshairGuards
_0x532F.crosshairGuards = nil
if _0xD3C4 then
for _0x12C0, _0x8D18 in pairs(_0xD3C4) do
pcall(function() _0x8D18:Disconnect() end)
end
end
local _0x6F73 = _0x532F.crosshairPrev
_0x532F.crosshairPrev = nil
_0x532F.crosshairList = nil
if not _0x6F73 then return end
for _0x0F44, _0xDD5C in pairs(_0x6F73) do
local _0xAAD8, _0x5CAB = pcall(function() return _0x0F44.Parent end)
if _0xAAD8 and _0x5CAB and _0xDD5C ~= nil then _0x906C(_0x0F44, _0xDD5C) end
end
endfunction _0x6E8B.muteMouseIcon(_0x532F)
if _0x532F.cursorOn ~= true then return 0 end
local _0xA573 = 0
local _0xBE19, _0x40D8 = pcall(function() return _0x4908.MouseIcon end)
if _0xBE19 and type(_0x40D8) ==string.char(115,116,114,105,110,103)and _0x40D8 ~=""then
if not _0x532F.cursorIconSaved then
_0x532F.cursorIconSaved = true
_0x532F.cursorIconPrev = _0x40D8
end
pcall(function() _0x4908.MouseIcon =""end)
_0xA573 = _0xA573 + 1
end
local _0x96ED = _0x938B()
if _0x96ED then
local _0x23C2, _0xBBD9 = pcall(function() return _0x96ED:GetMouse() end)
if _0x23C2 and _0xBBD9 and typeof(_0xBBD9) ==string.char(73,110,115,116,97,110,99,101)then
local _0x5197, _0x9140 = pcall(function() return _0xBBD9.Icon end)
if _0x5197 and type(_0x9140) ==string.char(115,116,114,105,110,103)and _0x9140 ~=""then
if not _0x532F.cursorLegacySaved then
_0x532F.cursorLegacySaved = true
_0x532F.cursorLegacyPrev = _0x9140
end
pcall(function() _0xBBD9.Icon =""end)
_0xA573 = _0xA573 + 1
end
end
end
return _0xA573
end
function _0x6E8B.restoreMouseIcon(_0x532F)
local _0x40D8 = _0x532F.cursorIconPrev
local _0x448B = _0x532F.cursorIconSaved
_0x532F.cursorIconPrev = nil
_0x532F.cursorIconSaved = nil
if _0x448B and type(_0x40D8) ==string.char(115,116,114,105,110,103)and _0x40D8 ~=""then
pcall(function() _0x4908.MouseIcon = _0x40D8 end)
end
local _0x9140 = _0x532F.cursorLegacyPrev
local _0xD585 = _0x532F.cursorLegacySaved
_0x532F.cursorLegacyPrev = nil
_0x532F.cursorLegacySaved = nil
if _0xD585 and type(_0x9140) ==string.char(115,116,114,105,110,103)and _0x9140 ~=""then
local _0x96ED = _0x938B()
if _0x96ED then
local _0x23C2, _0xBBD9 = pcall(function() return _0x96ED:GetMouse() end)
if _0x23C2 and _0xBBD9 then pcall(function() _0xBBD9.Icon = _0x9140 end) end
end
end
end
local function _0x4116()
pcall(function() _0x4908.MouseIconEnabled = false end)
end
function _0x6E8B.pulseCursor(_0x532F)
if _0x532F.cursorOn ~= true then return false end
local _0xC6EE = pcall(function()
_0x4908.MouseIconEnabled = true
_0x4908.MouseIconEnabled = false
end)
_0x532F.cursorPulses = (_0x532F.cursorPulses or 0) + 1
return _0xC6EE
end
function _0x6E8B.holdCursor(_0x532F, _0x2BBE)
_0xF2BF(_0x532F)
for _0x12C0, _0xBCB1 in ipairs({string.char(99,117,114,115,111,114,71,117,97,114,100),string.char(99,117,114,115,111,114,77,111,117,115,101,71,117,97,114,100),string.char(99,117,114,115,111,114,70,114,97,109,101),string.char(99,117,114,115,111,114,87,105,110,100,111,119)}) do
local _0x6742 = _0x532F[_0xBCB1]
if _0x6742 then
pcall(function() _0x6742:Disconnect() end)
_0x532F[_0xBCB1] = nil
end
end
if _0x2BBE then
if _0x532F.cursorPrevIcon == nil then
local _0x3F54, _0x0948 = pcall(function() return _0x4908.MouseIconEnabled end)
if not _0x3F54 then _0x0948 = true end
_0x532F.cursorPrevIcon = _0x0948
end
_0x4116()
local _0xC6EE, _0x8D18 = pcall(function()
return _0x4908:GetPropertyChangedSignal(string.char(77,111,117,115,101,73,99,111,110,69,110,97,98,108,101,100)):Connect(function()
if _0x532F.cursorOn ~= true then return end
_0x532F.cursorFights = (_0x532F.cursorFights or 0) + 1
_0x4116()
end)
end)
if _0xC6EE and _0x8D18 then
_0x532F.cursorGuard = _0x8D18
if _0x532F.jan then _0x532F.jan:Add(_0x8D18) end
end
local _0x23C2, _0x9D43 = pcall(function()
return _0x4908:GetPropertyChangedSignal(string.char(77,111,117,115,101,69,110,97,98,108,101,100)):Connect(function()
if _0x532F.cursorOn ~= true then return end
_0x4116()
end)
end)
if _0x23C2 and _0x9D43 then
_0x532F.cursorMouseGuard = _0x9D43
if _0x532F.jan then _0x532F.jan:Add(_0x9D43) end
end
local _0x0E76, _0xF44C = pcall(function()
return _0x3D38.RenderStepped:Connect(function()
if _0x532F.cursorOn ~= true then return end
local _0x5197, _0xDD5C = pcall(function() return _0x4908.MouseIconEnabled end)
if not _0x5197 or _0xDD5C then
_0x532F.cursorFights = (_0x532F.cursorFights or 0) + 1
_0x4116()
end
_0x6E8B.muteCursorPaths(_0x532F)
_0x6E8B.muteGameCrosshair(_0x532F)
_0x6E8B.muteMouseIcon(_0x532F)
_0x532F.cursorFrames = (_0x532F.cursorFrames or 0) + 1
local _0x4E02 = _0x532F.cursorScanCooldown or 0
if _0x4E02 > 0 then
_0x532F.cursorScanCooldown = _0x4E02 - 1
elseif _0x532F.crosshairScanPending then
_0x532F.crosshairScanPending = false
_0x532F.cursorScanCooldown = _0x94DA
_0x6E8B.scanGameCrosshair(_0x532F)
_0x6E8B.muteGameCrosshair(_0x532F)
end
if _0x532F.cursorFrames % _0xB778 == 0 then
_0x6E8B.scanGameCrosshair(_0x532F)
_0x6E8B.muteGameCrosshair(_0x532F)
_0x6E8B.pulseCursor(_0x532F)
end
end)
end)
if _0x0E76 and _0xF44C then
_0x532F.cursorFrame = _0xF44C
if _0x532F.jan then _0x532F.jan:Add(_0xF44C) end
end
local _0xC382, _0x806D = pcall(function()
return _0x4908.WindowFocused:Connect(function()
_0x6E8B.pulseCursor(_0x532F)
end)
end)
if _0xC382 and _0x806D then
_0x532F.cursorWindow = _0x806D
if _0x532F.jan then _0x532F.jan:Add(_0x806D) end
end
_0xF8B5(_0x532F)
local _0x7EAA = _0x1CBE()
if _0x7EAA then
_0xC33F(_0x532F, function()
return _0x7EAA.DescendantAdded:Connect(function()
if _0x532F.cursorOn ~= true then return end
_0x532F.crosshairScanPending = true
_0x532F.cursorDescendantHits = (_0x532F.cursorDescendantHits or 0) + 1
end)
end)
end
_0x6E8B.scanGameCrosshair(_0x532F)
_0x6E8B.muteCursorPaths(_0x532F)
_0x6E8B.muteGameCrosshair(_0x532F)
_0x6E8B.muteMouseIcon(_0x532F)
_0x6E8B.pulseCursor(_0x532F)
return true
end
_0x532F.crosshairScanPending = nil
_0x532F.cursorScanCooldown = nil
_0x6E8B.restoreGameCrosshair(_0x532F)
_0x6E8B.restoreMouseIcon(_0x532F)
local _0x0948 = _0x532F.cursorPrevIcon
_0x532F.cursorPrevIcon = nil
if _0x0948 == nil then _0x0948 = true end
pcall(function() _0x4908.MouseIconEnabled = _0x0948 end)
return false
end
_0xBD3D = {}
local _0x9D15 = {
off = false,
_0xBC1D = nil,
cameraPrev = nil,
patches = {},
connections = {},
scans = 0,
applied = 0,
}
local _0x4BD7 = {string.char(114,101,99,111,105,108),string.char(103,117,110,82,101,99,111,105,108)}
local _0x3617 = {string.char(115,104,97,107,101),string.char(114,101,99,111,105,108),string.char(112,117,110,99,104,70,111,118)}
local _0x7CA6 = {string.char(98,111,98,83,112,101,101,100),string.char(98,114,101,97,116,104,105,110,103,68,105,115,116)}
local _0x259E =string.char(84,111,116,116,97,108,121,83,104,97,107,101,80,105,110)local function _0x8264()
local _0x96ED = _0x938B()
if not _0x96ED then return nil end
local _0x1762, _0x78C2 = pcall(function() return _0x96ED:FindFirstChild(string.char(80,108,97,121,101,114,83,99,114,105,112,116,115)) end)
local _0x7AF8, _0x6E98 = pcall(function() return _0x96ED:FindFirstChild(string.char(66,97,99,107,112,97,99,107)) end)
local _0xC463, _0xF581 = pcall(function() return _0x96ED.Character end)
return {
_0x78C2 = (_0x1762 and _0x78C2) or nil,
_0x6E98 = (_0x7AF8 and _0x6E98) or nil,
_0xF581 = (_0xC463 and _0xF581) or nil,
}
end
local function _0x3816(_0x78C2, wanted)
if not _0x78C2 then return nil end
local _0x1FCB, _0x0F01 = pcall(function() return _0x78C2:GetDescendants() end)
if not _0x1FCB or type(_0x0F01) ~=string.char(116,97,98,108,101)then return nil end
for _0x12C0, _0x0F44 in ipairs(_0x0F01) do
local _0xD1CD, _0x68B9 = pcall(function() return _0x0F44.Name end)
if _0xD1CD and _0x68B9 == wanted then
local _0xB8A3, _0x7A9B = pcall(function() return _0x0F44:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) end)
if _0xB8A3 and _0x7A9B then return _0x0F44 end
end
end
return nil
end
function _0xBD3D.PatchCamera()
if _0x9D15.camera then return true end
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0xCB2F = _0x8264()
local _0x61D8 = _0x3816(_0xCB2F and _0xCB2F.scripts,string.char(67,97,109,101,114,97,70,88))
if not _0x61D8 then return false end
local _0xC796, _0xAC7C = pcall(require, _0x61D8)
if not _0xC796 or type(_0xAC7C) ~=string.char(116,97,98,108,101)then return false end
local _0x0948 = {}
for _0x12C0, _0x5368 in ipairs(_0x3617) do
local _0x5197, _0x9F73 = pcall(function() return _0xAC7C[_0x5368] end)
if _0x5197 and type(_0x9F73) ==string.char(102,117,110,99,116,105,111,110)then _0x0948[_0x5368] = _0x9F73 end
end
if next(_0x0948) == nil then return false end
for _0x5368 in pairs(_0x0948) do
local _0x476F = pcall(function() _0xAC7C[_0x5368] = function() end end)
if not _0x476F then
for _0x68B9, _0x9F73 in pairs(_0x0948) do pcall(function() _0xAC7C[_0x68B9] = _0x9F73 end) end
return false
end
end
_0x9D15.camera = _0xAC7C
_0x9D15.cameraPrev = _0x0948
return true
end
local function _0x4DF6()
local _0x95E1, _0xCB1F = pcall(function() return game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)) end)
if not _0x95E1 or not _0xCB1F then return nil end
local _0xC02C, _0x2D21 = pcall(function() return _0xCB1F:FindFirstChild(string.char(83,80,72,95,65,115,115,101,116,115)) end)
local _0xEF2C = (_0xC02C and _0x2D21) or _0xCB1F
local _0xB11B, _0x61D8 = pcall(function() return _0xEF2C:FindFirstChild(string.char(71,97,109,101,67,111,110,102,105,103)) end)
if _0xB11B and _0x61D8 then return _0x61D8 end
local _0x1FCB, _0x0F01 = pcall(function() return _0xCB1F:GetDescendants() end)
if not _0x1FCB or type(_0x0F01) ~=string.char(116,97,98,108,101)then return nil end
for _0x12C0, _0x0F44 in ipairs(_0x0F01) do
local _0xD1CD, _0x68B9 = pcall(function() return _0x0F44.Name end)
if _0xD1CD and _0x68B9 ==string.char(71,97,109,101,67,111,110,102,105,103)then return _0x0F44 end
end
return nil
end
function _0xBD3D.PatchConfig()
if _0x9D15.config then return false end
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0x61D8 = _0x4DF6()
if not _0x61D8 then return false end
local _0xC796, _0xAC7C = pcall(require, _0x61D8)
if not _0xC796 or type(_0xAC7C) ~=string.char(116,97,98,108,101)then return false end
local _0x0948 = {}
for _0x12C0, _0xF34B in ipairs(_0x7CA6) do
local _0x5197, _0xD352 = pcall(function() return _0xAC7C[_0xF34B] end)
if _0x5197 and type(_0xD352) ==string.char(110,117,109,98,101,114)then
table.insert(_0x0948, { _0x08C6 = _0xAC7C, _0xBCB1 = _0xF34B, _0xD352 = _0xD352 })
pcall(function() _0xAC7C[_0xF34B] = 0 end)
end
end
if #_0x0948 == 0 then return false end
_0x9D15.config = _0x0948
return true
end
function _0xBD3D.PatchSettings()
if _0x9D15.settings then return false end
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0xCB2F = _0x8264()
local _0x61D8 = _0x3816(_0xCB2F and _0xCB2F.scripts,string.char(83,101,116,116,105,110,103,115))
if not _0x61D8 then return false end
local _0xC796, _0xAC7C = pcall(require, _0x61D8)
if not _0xC796 or type(_0xAC7C) ~=string.char(116,97,98,108,101)then return false end
if type(_0xAC7C.get) ~=string.char(102,117,110,99,116,105,111,110)or type(_0xAC7C.set) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0x5197, _0xC9E8 = pcall(function() return _0xAC7C.get(string.char(67,97,109,101,114,97,66,111,98)) end)
if not _0x5197 then return false end
local _0xCC29 = pcall(function() _0xAC7C.set(string.char(67,97,109,101,114,97,66,111,98), false) end)
if not _0xCC29 then return false end
_0x9D15.settings = { _0xAC7C = _0xAC7C, _0x0948 = _0xC9E8 }
return true
end
function _0xBD3D.PinCamera()
if _0x9D15.pinned then return true end
local _0xC6EE, _0xF4D9 = pcall(function()
_0x3D38:BindToRenderStep(_0x259E, Enum.RenderPriority.Camera.Value + 2, function()
if not _0x9D15.off then return end
local _0x96ED = _0x938B()
local _0xF581 = _0x96ED and _0x96ED.Character
local _0x3B3E = _0xF581 and _0xF581:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x3B3E then return end
local _0xEC4F = _0x3B3E.CameraOffset
if _0xEC4F and _0xEC4F.Magnitude and _0xEC4F.Magnitude < 0.5 then
pcall(function() _0x3B3E.CameraOffset = Vector3.new(0, 0, 0) end)
_0x9D15.pins = (_0x9D15.pins or 0) + 1
end
end)
end)
_0x9D15.pinned = _0xC6EE
if _0xC6EE then
_0x9D15.pinError = nil
else
_0x9D15.pinError = tostring(_0xF4D9)
end
return _0xC6EE
end
function _0xBD3D.PatchTools()
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return 0 end
local _0xCB2F = _0x8264()
if not _0xCB2F then return 0 end
local _0x5C72 = 0
for _0x12C0, _0xA5C6 in ipairs({ _0xCB2F.backpack, _0xCB2F.character }) do
if _0xA5C6 then
local _0xE69A, _0x5CC1 = pcall(function() return _0xA5C6:GetChildren() end)
if _0xE69A and type(_0x5CC1) ==string.char(116,97,98,108,101)then
for _0x12C0, tool in ipairs(_0x5CC1) do
local _0x9D10, _0x8943 = pcall(function() return tool:IsA(string.char(84,111,111,108)) end)
local _0x9750 = nil
if _0x9D10 and _0x8943 then
local _0x5C78, _0x5D9E = pcall(function() return tool:FindFirstChild(string.char(83,80,72,95,87,101,97,112,111,110)) end)
if _0x5C78 and _0x5D9E then
local _0xBA6F, _0xCED1 = pcall(function() return _0x5D9E:FindFirstChild(string.char(87,101,97,112,111,110,83,116,97,116,115)) end)
if _0xBA6F then _0x9750 = _0xCED1 end
end
end
if _0x9750 and not _0x9D15.patches[_0x9750] then
local _0xC796, _0xAC7C = pcall(require, _0x9750)
if _0xC796 and type(_0xAC7C) ==string.char(116,97,98,108,101)then
local _0x0948 = {}
for _0x12C0, group in ipairs(_0x4BD7) do
local _0xFC9C, _0x08C6 = pcall(function() return _0xAC7C[group] end)
if _0xFC9C and type(_0x08C6) ==string.char(116,97,98,108,101)then
for _0xBCB1, _0xD352 in pairs(_0x08C6) do
if type(_0xD352) ==string.char(110,117,109,98,101,114)then
table.insert(_0x0948, { _0x08C6 = _0x08C6, _0xBCB1 = _0xBCB1, _0xD352 = _0xD352 })
_0x08C6[_0xBCB1] = 0
end
end
end
end
_0x9D15.patches[_0x9750] = _0x0948
_0x5C72 = _0x5C72 + 1
end
end
end
end
end
end
return _0x5C72
end
function _0xBD3D.Apply(live)
_0x9D15.scans = (_0x9D15.scans or 0) + 1
_0x9D15.applied = _0x9D15.applied + _0xBD3D.PatchTools()
_0xBD3D.PatchCamera()
_0xBD3D.PatchConfig()
_0xBD3D.PatchSettings()
_0xBD3D.PinCamera()
if live then
live.shakeOff = _0x9D15.off
live.shakeStats = _0x9D15.applied
live.shakeCamera = _0x9D15.camera ~= nil
live.shakeBob = _0x9D15.config ~= nil
live.shakeSettings = _0x9D15.settings ~= nil
live.shakePins = _0x9D15.pins or 0
live.shakeScans = _0x9D15.scans
end
return _0x9D15.applied
end
function _0xBD3D.Watch(live)
local _0xCB2F = _0x8264()
if not _0xCB2F then return false end
for _0x12C0, _0xA5C6 in ipairs({ _0xCB2F.backpack, _0xCB2F.character, _0xCB2F.scripts }) do
if _0xA5C6 then
local _0xC6EE, _0x8D18 = pcall(function()
return _0xA5C6.ChildAdded:Connect(function()
if not _0x9D15.off then return end
_0xBD3D.Apply(live)
end)
end)
if _0xC6EE and _0x8D18 then table.insert(_0x9D15.connections, _0x8D18) end
end
end
return true
end
function _0xBD3D.Off(_0xB935, live)
_0x9D15.off = _0xB935 ~= false
if _0x9D15.off then
_0xBD3D.Apply(live)
_0xBD3D.Watch(live)
return true
end
_0xBD3D.Restore(live)
return false
end
function _0xBD3D.IsOff()
return _0x9D15.off == true
end
function _0xBD3D.Restore(live)
_0x9D15.off = false
for _0x12C0, _0x8D18 in ipairs(_0x9D15.connections) do
pcall(function() _0x8D18:Disconnect() end)
end
_0x9D15.connections = {}
if _0x9D15.camera and _0x9D15.cameraPrev then
local _0xAC7C = _0x9D15.camera
for _0x68B9, _0x9F73 in pairs(_0x9D15.cameraPrev) do
pcall(function() _0xAC7C[_0x68B9] = _0x9F73 end)
end
end
_0x9D15.camera = nil
_0x9D15.cameraPrev = nil
if _0x9D15.config then
for _0x12C0, _0xE136 in ipairs(_0x9D15.config) do
pcall(function() _0xE136.fields[_0xE136.key] = _0xE136.value end)
end
end
_0x9D15.config = nil
if _0x9D15.settings then
local _0xF773 = _0x9D15.settings
pcall(function() _0xF773.module.set(string.char(67,97,109,101,114,97,66,111,98), _0xF773.previous) end)
end
_0x9D15.settings = nil
if _0x9D15.pinned then
pcall(function() _0x3D38:UnbindFromRenderStep(_0x259E) end)
end
_0x9D15.pinned = false
for _0x12C0, patch in pairs(_0x9D15.patches) do
for _0x12C0, _0xE136 in ipairs(patch) do
pcall(function() _0xE136.fields[_0xE136.key] = _0xE136.value end)
end
end
_0x9D15.patches = {}
_0x9D15.applied = 0
if live then
live.shakeOff = false
live.shakeStats = 0
live.shakeCamera = false
live.shakeBob = false
live.shakeSettings = false
end
return true
end
function _0xBD3D.State()
local _0xFF35 = 0
for _0x12C0 in pairs(_0x9D15.patches) do _0xFF35 = _0xFF35 + 1 end
return {
off = _0x9D15.off == true,
_0xBC1D = _0x9D15.camera ~= nil,
_0x9750 = _0xFF35,
bob = _0x9D15.config ~= nil,
_0x410C = _0x9D15.settings ~= nil,
pinned = _0x9D15.pinned == true,
pinError = _0x9D15.pinError,
pins = _0x9D15.pins or 0,
scans = _0x9D15.scans or 0,
}
end
Optimize = {}
local _0x1340 = {
_0x6BDF = false,
_0xF439 = 0,
_0x8397 = {},
motion = nil,
}
local _0xFAE7 = {
BloomEffect = true,
BlurEffect = true,
DepthOfFieldEffect = true,
SunRaysEffect = true,
ColorCorrectionEffect = true,
Atmosphere = true,
}
local _0x7CA7 = {
ParticleEmitter = true,
Beam = true,
Trail = true,
Smoke = true,
Fire = true,
Sparkles = true,
Highlight = true,
Explosion = true,
}
local _0xFF68 = {
PointLight = true,
SpotLight = true,
SurfaceLight = true,
}
local _0xA179 = 60000
local function _0x07B4(_0xBEA8)
local _0xC6EE, _0x68B9 = pcall(function() return _0xBEA8.ClassName end)
if _0xC6EE and type(_0x68B9) ==string.char(115,116,114,105,110,103)then return _0x68B9 end
return nil
end
local function _0xBFE4(_0xBEA8, prop)
local _0xC6EE, _0xD352 = pcall(function() return _0xBEA8[prop] end)
if _0xC6EE then return _0xD352, true end
return nil, false
end
local function _0x29A0(_0xBEA8, prop, _0xD352)
return (pcall(function() _0xBEA8[prop] = _0xD352 end))
end
local function _0xF8FF(_0xBEA8, prop)
local _0xD352, _0xC6EE = _0xBFE4(_0xBEA8, prop)
if not _0xC6EE then return end
for _0x12C0, _0xE136 in ipairs(_0x1340.snapshot) do
if _0xE136.inst == _0xBEA8 and _0xE136.prop == prop then return end
end
table.insert(_0x1340.snapshot, { inst = _0xBEA8, prop = prop, _0xD352 = _0xD352 })
end
local function _0x92C9(_0xBEA8)
local _0xFF36 = _0x07B4(_0xBEA8)
if not _0xFF36 then return false end
if _0xFF36 ==string.char(69,120,112,108,111,115,105,111,110)then
return (pcall(function() _0xBEA8:Destroy() end))
end
if _0xFF36 ==string.char(65,116,109,111,115,112,104,101,114,101)then
local _0x3B6A = _0xBFE4(_0xBEA8,string.char(68,101,110,115,105,116,121))
local _0x4082 = _0xBFE4(_0xBEA8,string.char(72,97,122,101))
if _0x3B6A == 0 and _0x4082 == 0 then return false end
_0xF8FF(_0xBEA8,string.char(68,101,110,115,105,116,121))
_0xF8FF(_0xBEA8,string.char(72,97,122,101))
_0x29A0(_0xBEA8,string.char(68,101,110,115,105,116,121), 0)
return _0x29A0(_0xBEA8,string.char(72,97,122,101), 0)
end
local _0xB935, _0xC6EE = _0xBFE4(_0xBEA8,string.char(69,110,97,98,108,101,100))
if not _0xC6EE or _0xB935 == false then return false end
_0xF8FF(_0xBEA8,string.char(69,110,97,98,108,101,100))
return _0x29A0(_0xBEA8,string.char(69,110,97,98,108,101,100), false)
end
local function _0xDBE0(_0xBEA8)
local _0x46EA, _0xC6EE = _0xBFE4(_0xBEA8,string.char(83,104,97,100,111,119,115))
if not _0xC6EE or _0x46EA == false then return false end
_0xF8FF(_0xBEA8,string.char(83,104,97,100,111,119,115))
return _0x29A0(_0xBEA8,string.char(83,104,97,100,111,119,115), false)
end
local function _0xF252(_0x6379, _0xF439)
if not _0x6379 then return _0xF439 end
local _0xC6EE, _0x0F01 = pcall(function() return _0x6379:GetDescendants() end)
if not _0xC6EE or type(_0x0F01) ~=string.char(116,97,98,108,101)then return _0xF439 end
local _0xC844 = 0
for _0x12C0, _0x0F44 in ipairs(_0x0F01) do
_0xC844 = _0xC844 + 1
if _0xC844 > _0xA179 then break end
local _0xFF36 = _0x07B4(_0x0F44)
if _0xFF36 then
if _0xFAE7[_0xFF36] or _0x7CA7[_0xFF36] then
if _0x92C9(_0x0F44) then _0xF439 = _0xF439 + 1 end
elseif _0xFF68[_0xFF36] then
if _0xDBE0(_0x0F44) then _0xF439 = _0xF439 + 1 end
end
end
end
return _0xF439
end
function Optimize.Run(live)
if _0x1340.motion == nil then
_0x1340.motion = _0xD615.ReducedMotion
end
local _0xF439 = 0
local _0xE38F, _0x49AB = pcall(function() return game:GetService(string.char(76,105,103,104,116,105,110,103)) end)
if _0xE38F and _0x49AB then
local _0xE69A, _0x5CC1 = pcall(function() return _0x49AB:GetChildren() end)
if _0xE69A and type(_0x5CC1) ==string.char(116,97,98,108,101)then
for _0x12C0, _0xE98D in ipairs(_0x5CC1) do
local _0xFF36 = _0x07B4(_0xE98D)
if _0xFF36 and _0xFAE7[_0xFF36] then
if _0x92C9(_0xE98D) then _0xF439 = _0xF439 + 1 end
end
end
end
_0xF8FF(_0x49AB,string.char(71,108,111,98,97,108,83,104,97,100,111,119,115))
_0x29A0(_0x49AB,string.char(71,108,111,98,97,108,83,104,97,100,111,119,115), false)
_0xF8FF(_0x49AB,string.char(69,110,118,105,114,111,110,109,101,110,116,68,105,102,102,117,115,101,83,99,97,108,101))
_0x29A0(_0x49AB,string.char(69,110,118,105,114,111,110,109,101,110,116,68,105,102,102,117,115,101,83,99,97,108,101), 0)
_0xF8FF(_0x49AB,string.char(69,110,118,105,114,111,110,109,101,110,116,83,112,101,99,117,108,97,114,83,99,97,108,101))
_0x29A0(_0x49AB,string.char(69,110,118,105,114,111,110,109,101,110,116,83,112,101,99,117,108,97,114,83,99,97,108,101), 0)
end
local _0x0BBE, _0x91AE = pcall(function() return game:GetService(string.char(87,111,114,107,115,112,97,99,101)) end)
if _0x0BBE and _0x91AE then
_0xF439 = _0xF252(_0x91AE, _0xF439)
end
_0xD615.ReducedMotion = true
if live then live.reducedMotion = true end
_0x1340.done = true
_0x1340.removed = _0xF439
if live then live.optimizeDone = true end
return _0xF439
end
function Optimize.Restore(live)
for _0x8936 = #_0x1340.snapshot, 1, -1 do
local _0xE136 = _0x1340.snapshot[_0x8936]
_0x29A0(_0xE136.inst, _0xE136.prop, _0xE136.value)
end
_0x1340.snapshot = {}
if _0x1340.motion ~= nil then
_0xD615.ReducedMotion = _0x1340.motion
_0x1340.motion = nil
end
_0x1340.done = false
_0x1340.removed = 0
if live then live.optimizeDone = false end
return true
end
function Optimize.State()
return {
_0x6BDF = _0x1340.done,
_0xF439 = _0x1340.removed,
}
end
function _0x6E8B.setCursor(_0x532F, _0xB935)
_0x532F.cursorOn = _0xB935 ~= false
if _0x532F.cursorOn then
_0x6E8B.cursorLayer(_0x532F)
_0x6E8B.holdCursor(_0x532F, true)
return true
end
if _0x532F.cursorConnection then
pcall(function() _0x532F.cursorConnection:Disconnect() end)
_0x532F.cursorConnection = nil
end
if _0x532F.cursorLayer then
pcall(function() _0x532F.cursorLayer:Destroy() end)
_0x532F.cursorLayer = nil
end
_0x532F.cursorLayer = nil
_0x532F.cursorSpinLayer = nil
_0x6E8B.holdCursor(_0x532F, false)
return false
end
local _0xBBD7 = 12
local _0xA088 = 0.86
local _0x481C = 0.9
function _0x6E8B.fitRect(_0x532F)
local _0xB40A = _0x532F.shell
if not _0xB40A or not _0xB40A.Parent then return nil end
local _0x6B13 = _0x26EA()
if not _0x6B13 or _0x6B13.X <= 0 or _0x6B13.Y <= 0 then return nil end
local _0x3030 = _0x6E8B.size()
local _0x1C62 = _0xB40A.Size.X.Offset
local _0x7D84 = _0xB40A.Size.Y.Offset
if not _0x1C62 or _0x1C62 <= 0 then _0x1C62 = _0x532F.width or 736 end
if not _0x7D84 or _0x7D84 <= 0 then _0x7D84 = _0x532F.height or 552 end
local _0x2976 = _0x1C62 * _0x3030
local _0xAB26 = _0x7D84 * _0x3030
local _0x9D5A = _0xBBD7
local _0xB53A = (_0x532F.restX or 0.5) * _0x6B13.X
local _0xCE0B = (_0x532F.restY or 0.5) * _0x6B13.Y
local _0x8974, _0x746D =string.char(99,101,110,116,101,114),string.char(99,101,110,116,101,114)local _0x63CB, _0x2D69 = _0x9D5A + _0x2976 / 2, _0x6B13.X - _0x9D5A - _0x2976 / 2
if _0x63CB > _0x2D69 then
_0xB53A = _0x6B13.X / 2
elseif _0xB53A <= _0x63CB + 0.5 then
_0xB53A = _0x63CB
_0x8974 =string.char(115,116,97,114,116)elseif _0xB53A >= _0x2D69 - 0.5 then
_0xB53A = _0x2D69
_0x8974 =string.char(101,110,100)end
local _0x5A06, _0x195D = _0x9D5A + _0xAB26 / 2, _0x6B13.Y - _0x9D5A - _0xAB26 / 2
if _0x5A06 > _0x195D then
_0xCE0B = _0x6B13.Y / 2
elseif _0xCE0B <= _0x5A06 + 0.5 then
_0xCE0B = _0x5A06
_0x746D =string.char(115,116,97,114,116)elseif _0xCE0B >= _0x195D - 0.5 then
_0xCE0B = _0x195D
_0x746D =string.char(101,110,100)end
_0x532F.restX = _0xB53A / _0x6B13.X
_0x532F.restY = _0xCE0B / _0x6B13.Y
return {
_0x6B13 = _0x6B13,
_0x3030 = _0x3030,
_0x2976 = _0x2976,
_0xAB26 = _0xAB26,
_0xB53A = _0xB53A,
_0xCE0B = _0xCE0B,
_0x8974 = _0x8974,
_0x746D = _0x746D,
}
end
function _0x6E8B.pinnedCenter(_0x33DA, k)
local _0x2976 = _0x33DA.width * k
local _0xAB26 = _0x33DA.height * k
local _0x1E60, _0x31C6
if _0x33DA.pinX ==string.char(115,116,97,114,116)then
_0x1E60 = _0x33DA.cx - _0x33DA.width / 2
elseif _0x33DA.pinX ==string.char(101,110,100)then
_0x1E60 = _0x33DA.cx + _0x33DA.width / 2 - _0x2976
else
_0x1E60 = _0x33DA.cx - _0x2976 / 2
end
if _0x33DA.pinY ==string.char(115,116,97,114,116)then
_0x31C6 = _0x33DA.cy - _0x33DA.height / 2
elseif _0x33DA.pinY ==string.char(101,110,100)then
_0x31C6 = _0x33DA.cy + _0x33DA.height / 2 - _0xAB26
else
_0x31C6 = _0x33DA.cy - _0xAB26 / 2
end
return _0x1E60 + _0x2976 / 2, _0x31C6 + _0xAB26 / 2
end
function _0x6E8B.stopReveal(_0x532F)
local _0x0F01 = _0x532F.revealTweens
_0x532F.revealTweens = nil
if not _0x0F01 then return end
for _0x12C0, _0x587B in ipairs(_0x0F01) do
pcall(function() _0x587B:Cancel() end)
end
end
function _0x6E8B.reveal(_0x532F, open, _0xF942, startScale)
local _0xB40A = _0x532F.shell
if not _0xB40A or not _0xB40A.Parent then return nil end
_0x6E8B.stopReveal(_0x532F)
local _0x33DA = _0x6E8B.fitRect(_0x532F)
if not _0x33DA then return nil end
local _0x6B13 = _0x33DA.viewport
local _0xC8CD = open and (startScale or _0xA088) or 1
local _0x18E7 = open and 1 or _0x481C
local _0x1DE0, _0x4711 = _0x6E8B.pinnedCenter(_0x33DA, _0xC8CD)
local _0x612F, _0x7EE5 = _0x6E8B.pinnedCenter(_0x33DA, _0x18E7)
_0x33DA.from = { _0x6D3A = _0x1DE0, _0xA20F = _0x4711, k = _0xC8CD }
_0x33DA.to = { _0x6D3A = _0x612F, _0xA20F = _0x7EE5, k = _0x18E7 }
_0x532F.revealPlan = _0x33DA
local _0x984E = UDim2.fromScale(_0x612F / _0x6B13.X, _0x7EE5 / _0x6B13.Y)
_0xB40A.Position = UDim2.fromScale(_0x1DE0 / _0x6B13.X, _0x4711 / _0x6B13.Y)
if _0x532F.scale then _0x532F.scale.Scale = _0x33DA.factor * _0xC8CD end
if _0xD615.ReducedMotion then
_0xB40A.Position = _0x984E
if _0x532F.scale then _0x532F.scale.Scale = _0x33DA.factor * _0x18E7 end
return _0x33DA
end
local _0xD3A4 = _0x8334(_0xF942 or _0xD615.Motion.slow)
local _0x0F01 = { _0x8E32.tween(_0xB40A, { Position = _0x984E }, _0xD3A4, _0xD615.Motion.ease) }
if _0x532F.scale then
table.insert(_0x0F01, _0x8E32.tween(_0x532F.scale, { Scale = _0x33DA.factor * _0x18E7 }, _0xD3A4, _0xD615.Motion.ease))
end
_0x532F.revealTweens = _0x0F01
return _0x33DA
end
function _0x6E8B.keepOnScreen(_0x532F, instant)
local _0xB40A = _0x532F.shell
if not _0xB40A or not _0xB40A.Parent then return end
_0x6E8B.stopReveal(_0x532F)
local _0x33DA = _0x6E8B.fitRect(_0x532F)
if not _0x33DA then return end
if _0x532F.scale then _0x532F.scale.Scale = _0x33DA.factor end
local _0x984E = UDim2.fromScale(_0x532F.restX or 0.5, _0x532F.restY or 0.5)
if instant or _0xD615.ReducedMotion then
_0xB40A.Position = _0x984E
return
end
_0x8E32.tween(_0xB40A, { Position = _0x984E }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
Boot = {}
Boot.enabled = true
Boot.width = 300
Boot.height = 80
Boot.tasks = {}
Boot.minDuration = 0.5
Boot.defaultTimeout = 10
Boot.attempts = 0
function Boot.reset()
Boot.tasks = {}
Boot.attempts = 0
end
function Boot.add(_0x1186, _0x52EC)
local _0xD9D8 = _0x52EC or _0x1186
if type(_0xD9D8) ~=string.char(116,97,98,108,101)or type(_0xD9D8.Run) ~=string.char(102,117,110,99,116,105,111,110)then return false end
table.insert(Boot.tasks, _0xD9D8)
return true
end
function Boot.addHttp(_0x1186, _0x52EC)
local _0xD9D8 = _0x52EC or _0x1186
if type(_0xD9D8) ~=string.char(116,97,98,108,101)or type(_0xD9D8.Url) ~=string.char(115,116,114,105,110,103)then return false end
return Boot.add({
Name = _0xD9D8.Name orstring.char(208,151,208,176,208,179,209,128,209,131,208,183,208,186,208,176,32,208,180,208,176,208,189,208,189,209,139,209,133),
Required = _0xD9D8.Required == true,
Timeout = _0xD9D8.Timeout,
Retry = _0xD9D8.Retry,
Attempts = _0xD9D8.Attempts,
Run = function(_0x6BDF, fail)
local _0xC6EE, _0xA1A4 = pcall(function() return _0x6C0E:GetAsync(_0xD9D8.Url, true) end)
if not _0xC6EE or type(_0xA1A4) ~=string.char(115,116,114,105,110,103)then
fail(string.char(208,189,208,181,209,130,32,208,190,209,130,208,178,208,181,209,130,208,176))
return
end
if _0xD9D8.OnDone then pcall(_0xD9D8.OnDone, _0xA1A4) end
_0x6BDF()
end,
})
end
function Boot.setStatus(_0x532F, _0xDC71)
_0x532F.bootStatus = tostring(_0xDC71)
local _0x6B18 = _0x532F.splashStatus
if _0x6B18 and _0x6B18.Parent then _0x6B18.Text = _0x532F.bootStatus end
end
function Boot.paint(_0x532F, percent)
local _0xD352 = _0x8E32.clamp(math.floor((tonumber(percent) or 0) + 0.5), 0, 100)
_0x532F.bootProgress = _0xD352
local _0xBC99 = _0x532F.splashBar
if _0xBC99 and _0xBC99.Parent then
_0xBC99.Size = UDim2.new(_0xD352 / 100, 0, 1, 0)
end
Boot.setStatus(_0x532F,string.char(208,151,208,176,208,179,209,128,209,131,208,183,208,186,208,176,32,194,183,32).. _0xD352 ..string.char(37))
return _0xD352
end
function Boot.percent(_0x532F)
local _0xDED5 = _0x532F.bootTotal or 0
if _0xDED5 <= 0 then
return (_0x532F.bootFinishing or _0x532F.bootSkipped) and 100 or 0
end
local _0x6BDF = _0x532F.bootDone or 0
if _0x532F.bootFinishing or _0x532F.bootSkipped then _0x6BDF = _0xDED5 end
return math.floor((_0x6BDF / _0xDED5) * 100 + 0.5)
end
function Boot.refresh(_0x532F)
return Boot.paint(_0x532F, Boot.percent(_0x532F))
end
function Boot.setProgress(_0x532F, _0xD352)
_0x532F.bootRatio = _0x8E32.clamp(tonumber(_0xD352) or 0, 0, 1)
return Boot.paint(_0x532F, _0x532F.bootRatio * 100)
end
function Boot.buildSplash(_0x532F, _0x5CAB)
local _0xA609 = _0x8E32.frame(_0x5CAB or _0x532F.root, {
Name =string.char(83,112,108,97,115,104),
Color = _0xD615.Color.Canvas,
Size = UDim2.fromOffset(Boot.width, Boot.height),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0xD615.Radius.lg,
Clip = true,
ZIndex = 4500,
})
_0x8E32.stroke(_0xA609, _0xD615.Color.Border, 1, 0.05)
local _0x040F = _0x8E32.frame(_0xA609, {
Name =string.char(77,97,114,107),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(34, 34),
Position = UDim2.fromOffset(14, 14),
Radius = _0xD615.Radius.md,
ZIndex = 4502,
})
_0x8E32.stroke(_0x040F, _0xD615.Color.Border, 1, 0.3)
local _0x7B7B = _0xF7C8.new(_0x040F,string.char(108,111,103,111), 18, _0xD615.Color.Text)
_0x7B7B.Position = UDim2.fromOffset(8, 8)
local _0x2393 = _0x8E32.text(_0xA609, {
Name =string.char(84,105,116,108,101),
Text = _0x9021.Name,
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.subtitle,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -70, 0, 18),
Position = UDim2.fromOffset(58, 16),
ZIndex = 4502,
})
local _0xF947 = _0x8E32.text(_0xA609, {
Name =string.char(83,116,97,116,117,115),
Text =string.char(208,151,208,176,208,179,209,128,209,131,208,183,208,186,208,176,32,194,183,32,48,37),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
Truncate = Enum.TextTruncate.AtEnd,
UiSize = UDim2.new(1, -70, 0, 15),
Position = UDim2.fromOffset(58, 36),
ZIndex = 4502,
})
local _0x0B4D = _0x8E32.frame(_0xA609, {
Name =string.char(66,97,114),
Color = _0xD615.Color.BorderSoft,
Size = UDim2.new(1, -28, 0, 3),
Position = UDim2.fromOffset(14, 62),
Radius = _0xD615.Radius.pill,
ZIndex = 4502,
})
local _0xBC99 = _0x8E32.frame(_0x0B4D, {
Name =string.char(70,105,108,108),
Color = _0xD615.Color.Accent,
Size = UDim2.new(0, 0, 1, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 4503,
})
_0xA01E.appear(_0xA609, { _0xF942 = _0xD615.Motion.fast })
return { _0x6379 = _0xA609, _0xBC99 = _0xBC99, _0xF947 = _0xF947, _0x2393 = _0x2393 }
end
function Boot.mount(_0x532F, _0x5CAB)
if Boot.enabled == false or not _0x5CAB then return end
if _0x532F.splash and _0x532F.splash.Parent then return end
local _0x779F = Boot.buildSplash(_0x532F, _0x5CAB)
_0x532F.splash = _0x779F.root
_0x532F.splashBar = _0x779F.fill
_0x532F.splashStatus = _0x779F.status
Boot.refresh(_0x532F)
end
function Boot.start(_0x532F)
if not _0x532F or not _0x532F.root or not _0x532F.root.Parent then return end
if _0x532F.bootPending or _0x532F.bootFinishing then return end
local _0x0F01 = Boot.tasks
Boot.tasks = {}
Boot.list = _0x0F01
Boot.index = 0
Boot.attempts = 0
Boot.startedAt = os.clock()
_0x532F.bootPending = true
_0x532F.bootFault = nil
_0x532F.bootList = _0x0F01
_0x532F.bootTotal = #_0x0F01
_0x532F.bootDone = 0
local _0xB40A = _0x532F.shell
if _0xB40A then _0xB40A.Visible = false end
Boot.mount(_0x532F, _0x532F.root)
Boot.nextTask(_0x532F)
end
function Boot.nextTask(_0x532F)
if _0x532F.destroyed or _0x532F.bootFinishing or _0x532F.bootSkipped then return end
if Boot.index >= #(Boot.list or {}) then
Boot.complete(_0x532F)
return
end
Boot.attempt(_0x532F, Boot.list[Boot.index + 1], 1)
end
function Boot.attempt(_0x532F, _0xD9D8, attempt)
if _0x532F.destroyed or _0x532F.bootFinishing or _0x532F.bootSkipped then return end
Boot.attempts = Boot.attempts + 1
_0x532F.bootAttempts = Boot.attempts
local _0x80B5 = false
local function _0x4355()
Boot.index = Boot.index + 1
_0x532F.bootDone = Boot.index
Boot.refresh(_0x532F)
task.defer(Boot.nextTask, _0x532F)
end
local function _0x8286()
if _0x80B5 then return end
_0x80B5 = true
_0x4355()
end
local function _0x39E4()
if _0x80B5 then return end
_0x80B5 = true
local _0x518A = _0xD9D8.Attempts
if _0x518A == nil then _0x518A = _0xD9D8.Required and math.huge or 2 end
if attempt < _0x518A then
Boot.refresh(_0x532F)
task.delay(_0xD9D8.Retry or 3, function()
if not _0x532F.destroyed and not _0x532F.bootFinishing then
Boot.attempt(_0x532F, _0xD9D8, attempt + 1)
end
end)
return
end
Boot.refresh(_0x532F)
if type(_0xD9D8.OnSkip) ==string.char(102,117,110,99,116,105,111,110)then
local _0x3AE8 = pcall(_0xD9D8.OnSkip, _0x532F)
if _0x3AE8 and (_0x532F.destroyed or _0x532F.bootFinishing) then return end
end
_0x4355()
end
local _0x9C12 = _0xD9D8.Timeout
if _0x9C12 == nil then _0x9C12 = Boot.defaultTimeout end
if _0x9C12 > 0 then
task.delay(_0x9C12, function()
if _0x80B5 or _0x532F.destroyed then return end
_0x39E4()
end)
end
local _0xC6EE, _0xE94D = pcall(_0xD9D8.Run, _0x8286, _0x39E4)
if not _0xC6EE then _0x39E4(tostring(_0xE94D)) end
end
function Boot.complete(_0x532F)
if _0x532F.destroyed or _0x532F.bootFinishing or _0x532F.bootSkipped then return end
local _0x618B = os.clock() - (Boot.startedAt or 0)
local _0x2C17 = Boot.minDuration - _0x618B
if _0x2C17 > 0 then
task.delay(_0x2C17, function()
Boot.finish(_0x532F)
end)
return
end
Boot.finish(_0x532F)
end
function Boot.finish(_0x532F)
if not _0x532F or _0x532F.bootFinishing or _0x532F.destroyed then return end
_0x532F.bootFinishing = true
_0x532F.bootPending = false
Boot.paint(_0x532F, 100)
local _0xA609 = _0x532F.splash
_0x532F.splash = nil
_0x532F.splashBar = nil
_0x532F.splashStatus = nil
if _0xA609 and _0xA609.Parent then
_0xA01E.fadeTree(_0xA609, 1, _0xD615.Motion.fast)
end
Boot.revealWindow(_0x532F)
task.delay(_0xD615.Motion.fast + 0.02, function()
if _0xA609 and _0xA609.Parent then _0xA609:Destroy() end
end)
end
function Boot.startScale(_0x532F)
local _0x2976 = _0x532F.width or 736
if _0x2976 <= 0 then return 1 end
return math.clamp(Boot.width / _0x2976, 0.05, 1)
end
function Boot.revealWindow(_0x532F)
if not _0x532F or _0x532F.destroyed then return end
local _0xB40A = _0x532F.shell
if not _0xB40A or not _0xB40A.Parent then return end
_0xB40A.Visible = true
_0xA01E.appear(_0xB40A, { _0xF942 = _0xD615.Motion.slow, _0x5D3B = 0.005 })
_0x6E8B.reveal(_0x532F, true, _0xD615.Motion.slow, Boot.startScale(_0x532F))
end
function Boot.skip(_0x532F)
if not _0x532F then return end
_0x532F.bootSkipped = true
Boot.finish(_0x532F)
end
function _0x6E8B.closeConfigBrowser(_0x532F)
if _0x532F.browserJan then
_0x532F.browserJan:Clean()
_0x532F.browserJan = nil
end
if not _0x532F.configBrowser then return end
local _0xE09C = _0x532F.configBrowser
_0x532F.configBrowser = nil
_0xA01E.fadeTree(_0xE09C, 0, _0xD615.Motion.fast)
task.delay(_0xD615.Motion.fast + 0.02, function()
if _0xE09C and _0xE09C.Parent then _0xE09C:Destroy() end
end)
end
function _0x6E8B.configBrowser(_0x532F)
if _0x532F.configBrowser and _0x532F.configBrowser.Parent then return _0x532F.configBrowser end
local _0x6D5B = _0x8E32.frame(_0x532F.shell, {
Name =string.char(67,111,110,102,105,103,66,114,111,119,115,101,114),
Color = _0xD615.Color.Overlay,
Transparency = 0.45,
Size = UDim2.fromScale(1, 1),
ZIndex = 60,
})
_0x532F.configBrowser = _0x6D5B
local _0xE09C = _0x8E32.frame(_0x6D5B, {
Name =string.char(80,97,110,101,108),
Color = _0xD615.Color.Surface,
Size = UDim2.fromOffset(380, 404),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0xD615.Radius.lg,
ZIndex = 61,
})
_0x8E32.stroke(_0xE09C, _0xD615.Color.Border, 1, 0.25)
_0x8E32.text(_0xE09C, {
Name =string.char(66,114,111,119,115,101,114,84,105,116,108,101),
Text =string.char(67,111,110,102,105,103,115),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.subtitle,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -110, 0, 20),
Position = UDim2.fromOffset(18, 16),
ZIndex = 62,
})
local _0xD813 = _0xB91F(_0xE09C, {
Name =string.char(66,114,111,119,115,101,114,67,108,111,115,101),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(28, 28),
Position = UDim2.new(1, -46, 0, 14),
Radius = _0xD615.Radius.sm,
ZIndex = 62,
})
local _0xD5E9 = _0xF7C8.new(_0xD813,string.char(99,108,111,115,101), 12, _0xD615.Color.Muted)
_0xD5E9.Position = UDim2.fromOffset(8, 8)
_0x8E32.text(_0xE09C, {
Name =string.char(66,114,111,119,115,101,114,72,105,110,116),
Text =string.char(80,105,99,107,32,97,32,102,105,108,101,32,116,111,32,108,111,97,100,44,32,111,114,32,116,121,112,101,32,97,32,110,97,109,101,32,97,110,100,32,115,97,118,101),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
UiSize = UDim2.new(1, -36, 0, 16),
Position = UDim2.fromOffset(18, 40),
ZIndex = 62,
})
local _0xF34B = Instance.new(string.char(84,101,120,116,66,111,120))
_0xF34B.Name =string.char(66,114,111,119,115,101,114,78,97,109,101)_0xF34B.BackgroundColor3 = _0xD615.Color.Sunken
_0xF34B.BorderSizePixel = 0
_0xF34B.ClearTextOnFocus = false
_0xF34B.Font = _0xD615.Font.regular
_0xF34B.TextSize = _0xD615.Text.small
_0xF34B.TextColor3 = _0xD615.Color.Text
_0xF34B.PlaceholderText =string.char(99,111,110,102,105,103,32,110,97,109,101)_0xF34B.PlaceholderColor3 = _0xD615.Color.Faint
_0xF34B.TextXAlignment = Enum.TextXAlignment.Left
_0xF34B.Text = _0x532F.configName orstring.char(100,101,102,97,117,108,116)_0xF34B.Size = UDim2.new(1, -128, 0, 30)
_0xF34B.Position = UDim2.fromOffset(18, 64)
_0xF34B.ZIndex = 62
_0xF34B.Parent = _0xE09C
_0x8E32.corner(_0xF34B, _0xD615.Radius.xs)
local _0x06C8 = _0x8E32.stroke(_0xF34B, _0xD615.Color.Border, 1, 0.25)
_0x8E32.pad(_0xF34B, 10, 0, 10, 0)
local _0x1672 = _0xB91F(_0xE09C, {
Name =string.char(66,114,111,119,115,101,114,83,97,118,101),
Color = _0xD615.Color.Accent,
Size = UDim2.fromOffset(86, 30),
Position = UDim2.new(1, -104, 0, 64),
Radius = _0xD615.Radius.xs,
ZIndex = 62,
})
_0x8E32.text(_0x1672, {
Text =string.char(83,97,118,101),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.AccentText,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 63,
})
local _0xF947 = _0x8E32.text(_0xE09C, {
Name =string.char(66,114,111,119,115,101,114,83,116,97,116,117,115),
Text =string.char(78,111,32,102,105,108,101,32,115,101,108,101,99,116,101,100),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
UiSize = UDim2.new(1, -36, 0, 16),
Position = UDim2.fromOffset(18, 100),
ZIndex = 62,
})
local _0x0F01 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x0F01.Name =string.char(66,114,111,119,115,101,114,76,105,115,116)_0x0F01.BackgroundColor3 = _0xD615.Color.Canvas
_0x0F01.BackgroundTransparency = 1
_0x0F01.BorderSizePixel = 0
_0x0F01.Size = UDim2.new(1, -36, 1, -142)
_0x0F01.Position = UDim2.fromOffset(18, 122)
_0x0F01.CanvasSize = UDim2.new()
_0x0F01.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x0F01.ScrollBarThickness = 0
_0x0F01.ScrollingEnabled = false
_0x0F01.Active = false
_0x0F01.ScrollingDirection = Enum.ScrollingDirection.Y
_0x0F01.ElasticBehavior = Enum.ElasticBehavior.Never
_0x0F01.ZIndex = 62
_0x0F01.Parent = _0xE09C
_0x8E32.pad(_0x0F01, 2, 2, 2, 2)
_0x8E32.list(_0x0F01, Enum.FillDirection.Vertical, 6)
local _0x9E26 = 46
local _0xA049 = 6
local _0xA352 = 122
local _0xAF03 = 142
local _0x47E5 = 404
local _0x134E = 0
local function _0x7CEB()
return _0x47E5 - _0xAF03
end
local function _0xC21D(_0xFF35)
if _0xFF35 <= 0 then return 0 end
return _0xFF35 * _0x9E26 + (_0xFF35 - 1) * _0xA049 + 4
end
local function _0x2CCD()
return math.max(0, _0xC21D(_0x134E) - _0x7CEB())
end
local _0xC73E = _0x8E32.frame(_0xE09C, {
Name =string.char(66,114,111,119,115,101,114,66,97,114),
Color = _0xD615.Color.Border,
Transparency = 1,
Size = UDim2.fromOffset(3, _0x7CEB() - 2),
Position = UDim2.new(1, -22, 0, _0xA352 + 1),
Radius = _0xD615.Radius.pill,
ZIndex = 64,
})
local _0xE6C2 = _0x8E32.frame(_0xC73E, {
Name =string.char(66,114,111,119,115,101,114,84,104,117,109,98),
Color = _0xD615.Color.Muted,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 24),
Position = UDim2.new(),
Radius = _0xD615.Radius.pill,
ZIndex = 65,
})
local _0xA5C0 = 0
local function _0x8E9F()
local _0xD3A4 = _0x2CCD()
local _0x98BD = _0x7CEB()
local _0xB1B6 = _0xC21D(_0x134E)
local _0xAB26 = _0x98BD
if _0xB1B6 > 0 and _0xD3A4 > 0 then
_0xAB26 = math.clamp(_0x98BD * _0x98BD / _0xB1B6, 18, _0x98BD - 2)
end
_0xE6C2.Size = UDim2.fromOffset(3, _0xAB26)
local _0xA20F = 0
if _0xD3A4 > 0 then
_0xA20F = (_0x0F01.CanvasPosition.Y / _0xD3A4) * (_0x98BD - 2 - _0xAB26)
end
_0xE6C2.Position = UDim2.fromOffset(0, math.clamp(_0xA20F, 0, math.max(0, _0x98BD - 2 - _0xAB26)))
end
local function _0xAE9B()
_0xA5C0 = _0xA5C0 + 1
local _0x1373 = _0xA5C0
task.delay(1.1, function()
if _0x1373 ~= _0xA5C0 then return end
_0x8E32.tween(_0xC73E, { BackgroundTransparency = 1 }, _0xD615.Motion.base)
_0x8E32.tween(_0xE6C2, { BackgroundTransparency = 1 }, _0xD615.Motion.base)
end)
end
local function _0xDC45()
_0x8E9F()
_0x8E32.tween(_0xC73E, { BackgroundTransparency = 0.6 }, _0xD615.Motion.fast)
_0x8E32.tween(_0xE6C2, { BackgroundTransparency = 0.25 }, _0xD615.Motion.fast)
_0xAE9B()
end
local function _0x7E30(_0x800C)
local _0xD3A4 = _0x2CCD()
if _0xD3A4 <= 0 then
_0xDC45()
return
end
local _0x18D0 = _0x8E32.clamp(_0x0F01.CanvasPosition.Y + _0x800C, 0, _0xD3A4)
_0x0F01.CanvasPosition = Vector2.new(0, _0x18D0)
_0xDC45()
end
local _0x84F6 = false
_0x0F01.MouseEnter:Connect(function()
_0x84F6 = true
_0xDC45()
end)
_0x0F01.MouseLeave:Connect(function()
_0x84F6 = false
end)
local _0xFBDE = false
local _0xAC88, _0xD9BA = 0, 0
_0xC73E.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if _0x2CCD() <= 0 then
_0xDC45()
return
end
_0xFBDE = true
_0xAC88 = _0x4908:GetMouseLocation().Y
_0xD9BA = _0x0F01.CanvasPosition.Y
_0xDC45()
end)
_0x532F.browserJan = _0x6FF0.new()
_0x532F.browserJan:Add(_0x4908.InputChanged:Connect(function(input)
if _0xFBDE and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local _0x00CA = _0x4908:GetMouseLocation().Y - _0xAC88
local _0xD3A4 = _0x2CCD()
local _0x34FF = _0xD3A4 / math.max(1, _0x7CEB() - _0xE6C2.Size.Y.Offset)
_0x0F01.CanvasPosition = Vector2.new(0, _0x8E32.clamp(_0xD9BA + _0x00CA * _0x34FF, 0, _0xD3A4))
_0xDC45()
return
end
if input.UserInputType ~= Enum.UserInputType.MouseWheel then return end
if not _0x6D5B.Parent then return end
if not _0x84F6 then return end
local _0x5A33 = 0
local _0x0A05 = input.Position
if _0x0A05 ~= nil and _0x0A05.Z ~= nil then
_0x5A33 = _0x0A05.Z
end
if _0x5A33 == 0 then return end
_0x7E30(-_0x5A33 * 44)
end))
_0x532F.browserJan:Add(_0x4908.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = false
end
end))
_0x0F01:GetPropertyChangedSignal(string.char(67,97,110,118,97,115,80,111,115,105,116,105,111,110)):Connect(function()
_0x8E9F()
if _0x2CCD() > 0 then _0xDC45() end
end)
local function _0xBC99()
for _0x12C0, _0xE98D in ipairs(_0x0F01:GetChildren()) do
if _0xE98D:IsA(string.char(71,117,105,79,98,106,101,99,116)) then _0xE98D:Destroy() end
end
local _0xBF38 = _0xD115.List(_0x532F)
_0x134E = #_0xBF38
_0xF947.Text = #_0xBF38 == 0 andstring.char(78,111,32,115,97,118,101,100,32,99,111,110,102,105,103,115,32,121,101,116)or (#_0xBF38 ..string.char(32,115,97,118,101,100))
if #_0xBF38 == 0 then
local _0x43C2 = _0x8E32.text(_0x0F01, {
Name =string.char(66,114,111,119,115,101,114,69,109,112,116,121),
Text =string.char(83,97,118,101,100,32,99,111,110,102,105,103,115,32,97,112,112,101,97,114,32,104,101,114,101,46),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, 0, 0, 40),
ZIndex = 63,
})
_0x43C2.LayoutOrder = 1
_0x8E9F()
return
end
for _0x8936, _0x68B9 in ipairs(_0xBF38) do
local _0x81E7 = _0x6E8B.card(_0x0F01, { Size = UDim2.new(1, 0, 0, _0x9E26) })
_0x81E7.LayoutOrder = _0x8936
_0x81E7.Name =string.char(66,114,111,119,115,101,114,82,111,119,95).. _0x68B9
local _0x6B18 = _0x8E32.text(_0x81E7, {
Name =string.char(78,97,109,101),
Text = _0x68B9,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -150, 0, 18),
Position = UDim2.fromOffset(14, 14),
ZIndex = 63,
})
_0x6B18.TextTruncate = Enum.TextTruncate.AtEnd
local _0x73AC = _0xB91F(_0x81E7, {
Name =string.char(66,114,111,119,115,101,114,76,111,97,100),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -134, 0, 10),
Radius = _0xD615.Radius.xs,
ZIndex = 63,
})
_0x8E32.stroke(_0x73AC, _0xD615.Color.Border, 1, 0.4)
_0x8E32.text(_0x73AC, {
Text =string.char(76,111,97,100),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 64,
})
local _0x795F = _0xB91F(_0x81E7, {
Name =string.char(66,114,111,119,115,101,114,68,101,108,101,116,101),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -72, 0, 10),
Radius = _0xD615.Radius.xs,
ZIndex = 63,
})
_0x8E32.stroke(_0x795F, _0xD615.Color.Danger, 1, 0.55)
_0x8E32.text(_0x795F, {
Text =string.char(68,101,108,101,116,101),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Danger,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 64,
})
_0x8E32.onClick(_0x73AC, function()
local _0xC6EE, _0xE94D = _0xD115.Load(_0x532F, _0x68B9)
if _0xC6EE then
_0xF34B.Text = _0x68B9
_0x532F.configName = _0x68B9
_0xBC99()
_0xF947.Text =string.char(76,111,97,100,101,100,32).. _0x68B9
else
_0xF947.Text = tostring(_0xE94D)
end
end)
_0x8E32.onClick(_0x795F, function()
_0xD115.Delete(_0x532F, _0x68B9)
_0xBC99()
_0xF947.Text =string.char(68,101,108,101,116,101,100,32).. _0x68B9
end)
end
_0x8E9F()
end
_0xF34B.Focused:Connect(function() _0x8E32.tween(_0x06C8, { Color = _0xD615.Color.Accent, Transparency = 0 }, _0xD615.Motion.fast) end)
_0xF34B.FocusLost:Connect(function()
_0x8E32.tween(_0x06C8, { Color = _0xD615.Color.Border, Transparency = 0.25 }, _0xD615.Motion.fast)
if #_0xF34B.Text > 0 then _0x532F.configName = _0xF34B.Text end
end)
_0x8E32.onClick(_0x1672, function()
local _0xAA4E = _0xF34B.Text
local _0xC6EE, _0xE94D = _0xD115.Save(_0x532F, _0xAA4E)
if _0xC6EE then
_0x532F.configName = _0xAA4E
_0xBC99()
_0xF947.Text =string.char(83,97,118,101,100,32).. _0xAA4E
else
_0xF947.Text = tostring(_0xE94D)
end
end)
_0x8E32.onClick(_0xD813, function() _0x6E8B.closeConfigBrowser(_0x532F) end)
_0x8E32.onClick(_0x6D5B, function() _0x6E8B.closeConfigBrowser(_0x532F) end)
_0xBC99()
_0xA01E.appear(_0xE09C, { _0xF942 = _0xD615.Motion.base, _0x138E = 6 })
return _0x6D5B
end
function _0x6E8B.configManager(_0xF773, _0x532F)
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773)
local _0x0C17 = _0x6E8B.card(_0xF4F6, { Size = UDim2.new(1, 0, 0, 104) })
_0x0C17.LayoutOrder = #_0xF4F6:GetChildren()
local _0x2393 = _0x8E32.text(_0x0C17, {
Name =string.char(84,105,116,108,101),
Text =string.char(83,97,118,101,32,97,115),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -260, 0, 18),
Position = UDim2.fromOffset(14, 12),
ZIndex = 9,
})
_0x2393.TextTruncate = Enum.TextTruncate.AtEnd
local _0x060A = _0x8E32.text(_0x0C17, {
Name =string.char(72,105,110,116),
Text =string.char(69,110,99,114,121,112,116,101,100,32,102,105,108,101,44,32,114,101,97,100,97,98,108,101,32,111,110,108,121,32,98,121,32,116,104,105,115,32,99,108,105,101,110,116),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -260, 0, 14),
Position = UDim2.fromOffset(14, 30),
ZIndex = 9,
})
_0x060A.TextTruncate = Enum.TextTruncate.AtEnd
local _0xF34B = Instance.new(string.char(84,101,120,116,66,111,120))
_0xF34B.Name =string.char(67,111,110,102,105,103,78,97,109,101)_0xF34B.BackgroundColor3 = _0xD615.Color.Sunken
_0xF34B.BorderSizePixel = 0
_0xF34B.ClearTextOnFocus = false
_0xF34B.Font = _0xD615.Font.regular
_0xF34B.TextSize = _0xD615.Text.small
_0xF34B.TextColor3 = _0xD615.Color.Text
_0xF34B.PlaceholderText =string.char(99,111,110,102,105,103,32,110,97,109,101)_0xF34B.PlaceholderColor3 = _0xD615.Color.Faint
_0xF34B.TextXAlignment = Enum.TextXAlignment.Left
_0xF34B.Text = _0x532F.configName orstring.char(100,101,102,97,117,108,116)_0xF34B.Size = UDim2.fromOffset(170, 30)
_0xF34B.AnchorPoint = Vector2.new(1, 0)
_0xF34B.Position = UDim2.new(1, -96, 0, 12)
_0xF34B.ZIndex = 10
_0xF34B.Parent = _0x0C17
_0x8E32.corner(_0xF34B, _0xD615.Radius.xs)
local _0x06C8 = _0x8E32.stroke(_0xF34B, _0xD615.Color.Border, 1, 0.25)
_0x8E32.pad(_0xF34B, 10, 0, 10, 0)
local _0x1672 = _0xB91F(_0x0C17, {
Name =string.char(83,97,118,101,67,111,110,102,105,103),
Color = _0xD615.Color.Accent,
Size = UDim2.fromOffset(74, 30),
Position = UDim2.new(1, -88, 0, 12),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
_0x8E32.text(_0x1672, {
Text =string.char(83,97,118,101),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.AccentText,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0xF947 = _0x8E32.text(_0x0C17, {
Name =string.char(83,116,97,116,117,115),
Text =string.char(78,111,32,102,105,108,101,32,115,101,108,101,99,116,101,100),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -28, 0, 14),
Position = UDim2.fromOffset(14, 56),
ZIndex = 9,
})
_0xF947.TextTruncate = Enum.TextTruncate.AtEnd
local _0x8935 = _0x8E32.frame(_0x0C17, {
Name =string.char(65,117,116,111,82,111,119),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 26),
Position = UDim2.fromOffset(14, 74),
ZIndex = 9,
})
_0x8E32.list(_0x8935, Enum.FillDirection.Horizontal, 8)
local _0x43C0 = _0x6E8B.toggleInline(_0x8935, {
Label =string.char(65,117,116,111,115,97,118,101),
Default = _0x532F.autoSave ~= false,
Callback = function(_0xD352)
_0x532F.autoSave = _0xD352
_0xD115.SetAutoSave(_0x532F, _0xD352)
end,
})
local _0x94AA = _0x8E32.frame(_0xF4F6, {
Name =string.char(67,111,110,102,105,103,76,105,115,116),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 0),
ZIndex = 8,
})
_0x94AA.LayoutOrder = #_0xF4F6:GetChildren()
_0x94AA.AutomaticSize = Enum.AutomaticSize.Y
_0x8E32.list(_0x94AA, Enum.FillDirection.Vertical, 6)
local function _0x9C80(_0x68B9)
_0xF34B.Text = _0x68B9
_0x532F.configName = _0x68B9
local _0x3DAA = _0x532F.flags[string.char(67,111,110,102,105,103,78,97,109,101)]
if _0x3DAA then _0x6E8B.commit(_0x532F, _0x3DAA, _0x68B9, true) end
end
local function _0xFD24()
for _0x12C0, _0xE98D in ipairs(_0x94AA:GetChildren()) do
if _0xE98D:IsA(string.char(71,117,105,79,98,106,101,99,116)) then _0xE98D:Destroy() end
end
local _0xBF38 = _0xD115.List(_0x532F)
_0xF947.Text = #_0xBF38 == 0 andstring.char(78,111,32,115,97,118,101,100,32,99,111,110,102,105,103,115,32,121,101,116)or (#_0xBF38 ..string.char(32,115,97,118,101,100))
if #_0xBF38 == 0 then
local _0x43C2 = _0x8E32.text(_0x94AA, {
Name =string.char(69,109,112,116,121),
Text =string.char(83,97,118,101,100,32,99,111,110,102,105,103,115,32,97,112,112,101,97,114,32,104,101,114,101,46),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -8, 0, 26),
XAlign = Enum.TextXAlignment.Center,
ZIndex = 9,
})
_0x43C2.LayoutOrder = 1
return
end
for _0x8936, _0x68B9 in ipairs(_0xBF38) do
local _0x81E7 = _0x6E8B.card(_0x94AA, { Size = UDim2.new(1, 0, 0, 44) })
_0x81E7.LayoutOrder = _0x8936
local _0x81EC = _0x8E32.text(_0x81E7, {
Name =string.char(78,97,109,101),
Text = _0x68B9,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -170, 0, 18),
Position = UDim2.fromOffset(14, 13),
ZIndex = 9,
})
_0x81EC.TextTruncate = Enum.TextTruncate.AtEnd
local _0x73AC = _0xB91F(_0x81E7, {
Name =string.char(76,111,97,100,95).. _0x68B9,
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -134, 0, 9),
Radius = _0xD615.Radius.xs,
ZIndex = 9,
})
_0x8E32.stroke(_0x73AC, _0xD615.Color.Border, 1, 0.45)
_0x8E32.text(_0x73AC, {
Text =string.char(76,111,97,100),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 10,
})
local _0x795F = _0xB91F(_0x81E7, {
Name =string.char(68,101,108,101,116,101,95).. _0x68B9,
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -72, 0, 9),
Radius = _0xD615.Radius.xs,
ZIndex = 9,
})
_0x8E32.stroke(_0x795F, _0xD615.Color.Danger, 1, 0.55)
_0x8E32.text(_0x795F, {
Text =string.char(68,101,108,101,116,101),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Danger,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 10,
})
local function _0x22CF()
local _0xC6EE, _0xE94D = _0xD115.Load(_0x532F, _0x68B9)
_0xF947.Text = _0xC6EE and (string.char(76,111,97,100,101,100,32).. _0x68B9) or tostring(_0xE94D)
_0x9C80(_0x68B9)
if _0xC6EE then _0xFD24() end
end
_0x8E32.onClick(_0x73AC, _0x22CF)
_0x8E32.onClick(_0x795F, function()
_0xD115.Delete(_0x532F, _0x68B9)
_0xF947.Text =string.char(68,101,108,101,116,101,100,32).. _0x68B9
_0xFD24()
end)
_0x81E7.MouseEnter:Connect(function() _0x8E32.tween(_0x81E7, { BackgroundColor3 = _0xD615.Color.Surface2 }, _0xD615.Motion.fast) end)
_0x81E7.MouseLeave:Connect(function() _0x8E32.tween(_0x81E7, { BackgroundColor3 = _0xD615.Color.Surface }, _0xD615.Motion.fast) end)
end
end
_0xF34B.Focused:Connect(function() _0x8E32.tween(_0x06C8, { Color = _0xD615.Color.Accent, Transparency = 0 }, _0xD615.Motion.fast) end)
_0xF34B.FocusLost:Connect(function()
_0x8E32.tween(_0x06C8, { Color = _0xD615.Color.Border, Transparency = 0.25 }, _0xD615.Motion.fast)
if #_0xF34B.Text > 0 then _0x9C80(_0xF34B.Text) end
end)
_0x8E32.onClick(_0x1672, function()
local _0xC6EE, _0xE94D = _0xD115.Save(_0x532F, _0xF34B.Text)
_0xF947.Text = _0xC6EE and (string.char(83,97,118,101,100,32).. _0xF34B.Text) or tostring(_0xE94D)
if _0xC6EE then
_0x9C80(_0xF34B.Text)
_0xFD24()
end
end)
_0x6E8B.flag(_0x532F,string.char(67,111,110,102,105,103,78,97,109,101), _0x532F.configName orstring.char(100,101,102,97,117,108,116), function(_0xD352)
_0xF34B.Text = tostring(_0xD352)
_0x532F.configName = tostring(_0xD352)
end)
_0xFD24()
_0xB1DB(_0xF773, nil,string.char(67,111,110,102,105,103,115), _0x0C17, nil)
local _0x12C0 = _0x43C0
return { Refresh = _0xFD24 }
end
function _0x6E8B.toggleInline(_0x5CAB, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0xEF2C = _0x8E32.frame(_0x5CAB, {
Name =string.char(73,110,108,105,110,101,95).. tostring(_0xB9A3.Label orstring.char(84,111,103,103,108,101)),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(140, 26),
ZIndex = 10,
})
_0x8E32.list(_0xEF2C, Enum.FillDirection.Horizontal, 8)
local _0x6B18 = _0x8E32.text(_0xEF2C, {
Text = _0xB9A3.Label orstring.char(84,111,103,103,108,101),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
UiSize = UDim2.fromOffset(70, 26),
ZIndex = 10,
})
_0x6B18.TextTruncate = Enum.TextTruncate.AtEnd
local _0x0B4D = _0x8E32.frame(_0xEF2C, {
Name =string.char(84,114,97,99,107),
Color = _0xD615.Color.Border,
Size = UDim2.fromOffset(34, 18),
Position = UDim2.fromOffset(0, 4),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
_0x8E32.stroke(_0x0B4D, _0xD615.Color.Border, 1, 0.55)
local _0x84ED = _0x8E32.frame(_0x0B4D, {
Name =string.char(75,110,111,98),
Color = _0xD615.Color.Text,
Size = UDim2.fromOffset(14, 14),
Position = UDim2.fromOffset(2, 2),
Radius = _0xD615.Radius.pill,
ZIndex = 11,
})
local _0xD352 = _0xB9A3.Default == true
local function _0x4F67(animate)
local _0x984E = UDim2.fromOffset(_0xD352 and 18 or 2, 2)
if animate then
_0x8E32.tween(_0x84ED, { Position = _0x984E }, _0xD615.Motion.base, _0xD615.Motion.ease)
_0x8E32.tween(_0x0B4D, { BackgroundColor3 = _0xD352 and _0xD615.Color.Accent or _0xD615.Color.Border }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
else
_0x84ED.Position = _0x984E
_0x0B4D.BackgroundColor3 = _0xD352 and _0xD615.Color.Accent or _0xD615.Color.Border
end
end
_0x4F67(false)
_0x8E32.onClick(_0xEF2C, function()
_0xD352 = not _0xD352
_0x4F67(true)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xD352) end
end)
return { Get = function() return _0xD352 end }
end
function _0x6E8B.dropdown(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x8BF9 = _0xB9A3.Options or {}
local _0x9156 = _0xB9A3.Description
local _0x5651 = _0x9156 and 56 or 46
local _0xB4EC = 34
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(83,101,108,101,99,116), _0x9156, _0x5651)
_0x0C17.ClipsDescendants = true
local _0xA5C6 = _0x0C17
local _0xD352 = _0xB9A3.Default or (_0x8BF9[1] and (type(_0x8BF9[1]) ==string.char(116,97,98,108,101)and _0x8BF9[1].Name or _0x8BF9[1])) or""local _0xED7B = _0x8E32.text(_0x0C17, {
Name =string.char(67,117,114,114,101,110,116),
Text = tostring(_0xD352),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(150, 20),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -34, 0, _0x9156 and 18 or 13),
ZIndex = 10,
})
local _0xE1F8 = _0xF7C8.new(_0x0C17,string.char(99,104,101,118,114,111,110), 12, _0xD615.Color.Faint)
_0xE1F8.AnchorPoint = Vector2.new(1, 0)
_0xE1F8.Position = UDim2.new(1, -14, 0, _0x9156 and 22 or 17)
local _0x94AA = _0x8E32.frame(_0x0C17, {
Name =string.char(79,112,116,105,111,110,115),
Color = _0xD615.Color.Surface,
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.fromOffset(0, _0x5651),
Clip = true,
ZIndex = 9,
})
_0x8E32.pad(_0x94AA, 10, 2, 10, 8)
_0x8E32.list(_0x94AA, Enum.FillDirection.Vertical, 2)
local _0xEC7B = {}
local _0x3DAA
local _0xA343 = false
local _0xAEFF = 0
local function _0x3646(_0x4191, silent)
_0xD352 = _0x4191
_0xED7B.Text = tostring(_0x4191)
for _0xBCB1, _0xE136 in pairs(_0xEC7B) do
local _0xBC3F = _0xBCB1 == _0x4191
_0x8E32.tween(_0xE136.label, { TextColor3 = _0xBC3F and _0xD615.Color.Text or _0xD615.Color.Muted }, _0xD615.Motion.fast)
_0xE136.mark.Visible = _0xBC3F
end
if not silent and _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0x4191) end
end
for _0x8936, option in ipairs(_0x8BF9) do
local _0x2F72 = type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)
local _0x1C7B = type(option) ==string.char(116,97,98,108,101)and option.Description or nil
local _0x2DE0 = _0xB91F(_0x94AA, {
Name =string.char(79,112,116,105,111,110).. _0x8936,
Color = _0xD615.Color.Surface2,
Transparency = 1,
Size = UDim2.new(1, 0, 0, _0xB4EC),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
_0x2DE0.LayoutOrder = _0x8936
local _0x6B18 = _0x8E32.text(_0x2DE0, {
Text = _0x2F72,
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.small,
Color = _0x2F72 == _0xD352 and _0xD615.Color.Text or _0xD615.Color.Muted,
UiSize = UDim2.new(1, -30, 0, _0x1C7B and 14 or 34),
Position = UDim2.fromOffset(10, _0x1C7B and 4 or 0),
ZIndex = 11,
})
if _0x1C7B then
_0x8E32.text(_0x2DE0, {
Text = _0x1C7B,
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -30, 0, 12),
Position = UDim2.fromOffset(10, 18),
ZIndex = 11,
})
end
local _0x040F = _0xF7C8.new(_0x2DE0,string.char(99,104,101,99,107), 12, _0xD615.Color.Accent)
_0x040F.AnchorPoint = Vector2.new(1, 0.5)
_0x040F.Position = UDim2.new(1, -10, 0.5, 0)
_0x040F.Visible = _0x2F72 == _0xD352
_0x2DE0.MouseEnter:Connect(function()
_0x8E32.tween(_0x2DE0, { BackgroundTransparency = 0.45 }, _0xD615.Motion.fast)
end)
_0x2DE0.MouseLeave:Connect(function()
_0x8E32.tween(_0x2DE0, { BackgroundTransparency = 1 }, _0xD615.Motion.fast)
end)
_0x8E32.onClick(_0x2DE0, function()
_0xAEFF = os.clock() + 0.2
_0x3646(_0x2F72, false)
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x2F72, false)
_0xA343 = false
_0x8E32.tween(_0xA5C6, { Size = UDim2.new(1, 0, 0, _0x5651) }, _0xD615.Motion.base, _0xD615.Motion.ease)
_0x8E32.tween(_0xE1F8, { Rotation = 0 }, _0xD615.Motion.base, _0xD615.Motion.ease)
end)
_0xEC7B[_0x2F72] = { _0x6B18 = _0x6B18, _0x040F = _0x040F }
end
_0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xD352, function(_0x4191)
_0x3646(_0x4191, true)
end)
_0xA5C6.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if os.clock() < _0xAEFF then return end
_0xA343 = not _0xA343
local _0x4D76 = _0x5651 + (_0xA343 and (#_0x8BF9 * (_0xB4EC + 2) + 10) or 0)
_0x8E32.tween(_0xA5C6, { Size = UDim2.new(1, 0, 0, _0x4D76) }, _0xD615.Motion.base, _0xD615.Motion.ease)
_0x8E32.tween(_0xE1F8, { Rotation = _0xA343 and 180 or 0 }, _0xD615.Motion.base, _0xD615.Motion.ease)
if _0xA343 then
_0x94AA.Size = UDim2.new(1, 0, 0, #_0x8BF9 * (_0xB4EC + 2) + 10)
_0xA01E.appear(_0x94AA, { _0xF942 = _0xD615.Motion.fast, _0x5D3B = 0.012 })
end
end)
return {
Get = function() return _0xD352 end,
Set = function(_0x4191, silent) _0x3646(_0x4191, silent) end,
}
end
function _0x6E8B.input(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x9026 = _0xB9A3.Width or 170
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(73,110,112,117,116), _0xB9A3.Description, _0xB9A3.Description and 56 or 46, _0x9026 + 28)
local _0x39B8 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x39B8.Name =string.char(70,105,101,108,100)_0x39B8.BackgroundColor3 = _0xD615.Color.Sunken
_0x39B8.BorderSizePixel = 0
_0x39B8.ClearTextOnFocus = false
_0x39B8.Font = _0xD615.Font.regular
_0x39B8.TextSize = _0xD615.Text.small
_0x39B8.TextColor3 = _0xD615.Color.Text
_0x39B8.PlaceholderText = _0xB9A3.Placeholder orstring.char(84,121,112,101,32,104,101,114,101,46,46,46)_0x39B8.PlaceholderColor3 = _0xD615.Color.Faint
_0x39B8.TextXAlignment = Enum.TextXAlignment.Left
_0x39B8.Text = _0xB9A3.Default or""_0x39B8.Size = UDim2.fromOffset(_0x9026, 30)
_0x39B8.AnchorPoint = Vector2.new(1, 0.5)
_0x39B8.Position = UDim2.new(1, -14, 0.5, 0)
_0x39B8.ZIndex = 10
_0x39B8.Parent = _0x0C17
_0x8E32.corner(_0x39B8, _0xD615.Radius.xs)
local _0xF0A3 = _0x8E32.stroke(_0x39B8, _0xD615.Color.Border, 1, 0.2)
_0x8E32.pad(_0x39B8, 10, 0, 10, 0)
_0x39B8.Focused:Connect(function()
_0x8E32.tween(_0xF0A3, { Color = _0xD615.Color.Accent, Transparency = 0 }, _0xD615.Motion.fast)
end)
_0x39B8.FocusLost:Connect(function(enterPressed)
_0x8E32.tween(_0xF0A3, { Color = _0xD615.Color.Border, Transparency = 0.2 }, _0xD615.Motion.base)
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0x39B8.Text, enterPressed) end
local _0x3DAA = _0xF773.state.flags[_0xB9A3.Flag]
if _0x3DAA then
_0x3DAA.value = _0x39B8.Text
if _0xF773.state.onFlagChanged then _0xF773.state.onFlagChanged(_0xB9A3.Flag, _0x39B8.Text) end
end
end)
local _0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0x39B8.Text, function(_0x4191)
_0x39B8.Text = tostring(_0x4191)
end)
return {
Get = function() return _0x39B8.Text end,
Set = function(_0x4191, silent)
_0x39B8.Text = tostring(_0x4191)
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, silent)
end,
}
end
local function _0x9A61(input)
local _0x41FC = input.UserInputType
if _0x41FC == Enum.UserInputType.Keyboard then
return input.KeyCode.Name
end
local _0x68B9 = _0x41FC.Name
if _0x68B9:sub(1, 11) ==string.char(77,111,117,115,101,66,117,116,116,111,110)then
return _0x68B9
end
if _0x68B9:sub(1, 7) ==string.char(71,97,109,101,112,97,100)then
return input.KeyCode.Name
end
if _0x41FC == Enum.UserInputType.MouseWheel then
returnstring.char(77,111,117,115,101,87,104,101,101,108)end
return nil
end
function _0x6E8B.keybind(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x0C17 = _0xCE52(_0xF773, _0xB9A3.Sub, _0xB9A3.Name orstring.char(75,101,121,98,105,110,100), _0xB9A3.Description, _0xB9A3.Description and 56 or 46)
local _0x2DE0 = _0xB91F(_0x0C17, {
Name =string.char(75,101,121),
Color = _0xD615.Color.Sunken,
Size = UDim2.fromOffset(108, 28),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0),
Radius = _0xD615.Radius.xs,
ZIndex = 10,
})
_0x8E32.stroke(_0x2DE0, _0xD615.Color.Border, 1, 0.2)
local _0x8738 = _0x8E32.text(_0x2DE0, {
Text = _0xB9A3.Default orstring.char(78,111,110,101),
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0xD352 = _0xB9A3.Default orstring.char(78,111,110,101)local _0xB711 = false
local _0x3DAA = _0x6E8B.flag(_0xF773.state, _0xB9A3.Flag, _0xD352, function(_0x4191)
_0xD352 = tostring(_0x4191)
_0x8738.Text = _0xD352
_0x8738.TextColor3 = _0xD615.Color.Text
_0x8E32.tween(_0x2DE0, { BackgroundColor3 = _0xD615.Color.Accent }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft, nil, function()
_0x8E32.tween(_0x2DE0, { BackgroundColor3 = _0xD615.Color.Sunken }, _0xD615.Motion.slow)
end)
end)
_0x8E32.onClick(_0x2DE0, function()
_0xB711 = true
_0xF773.state.capturingKey = true
_0x8738.Text =string.char(80,114,101,115,115,32,97,110,121,32,107,101,121)_0x8738.TextColor3 = _0xD615.Color.Accent
end)
_0xF773.state.jan:Add(_0x4908.InputBegan:Connect(function(input, processed)
if not _0xB711 or processed then return end
local _0xD229 = _0x9A61(input)
if not _0xD229 then return end
_0xB711 = false
_0xF773.state.capturingKey = nil
if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.Escape then
_0x8738.Text = _0xD352
_0x8738.TextColor3 = _0xD615.Color.Muted
return
end
_0x6E8B.commit(_0xF773.state, _0x3DAA, _0xD229, false)
if not _0x3DAA then
_0xD352 = _0xD229
_0x8738.Text = _0xD229
_0x8738.TextColor3 = _0xD615.Color.Text
end
if _0xB9A3.Callback then pcall(_0xB9A3.Callback, _0xD229) end
end))
return {
Get = function() return _0xD352 end,
Set = function(_0x4191, silent) _0x6E8B.commit(_0xF773.state, _0x3DAA, _0x4191, silent) end,
}
end
function _0x6E8B.note(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, _0xB9A3.Sub)
local _0x0C17 = _0x6E8B.card(_0xF4F6, { Size = UDim2.new(1, 0, 0, 0), Color = _0xD615.Color.Surface })
_0x0C17.LayoutOrder = #_0xF4F6:GetChildren()
_0x0C17.AutomaticSize = Enum.AutomaticSize.Y
_0x8E32.pad(_0x0C17, 14, 12, 14, 12)
_0x8E32.list(_0x0C17, Enum.FillDirection.Vertical, 6)
local _0x2393 = _0x8E32.text(_0x0C17, {
Name =string.char(78,111,116,101,84,105,116,108,101),
Text = _0xB9A3.Title or"",
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, 0, 0, 18),
ZIndex = 9,
})
_0x2393.TextTruncate = Enum.TextTruncate.AtEnd
local _0xA1A4 = _0x8E32.text(_0x0C17, {
Name =string.char(78,111,116,101,84,101,120,116),
Text = _0xB9A3.Text or"",
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, 0, 0, 0),
ZIndex = 9,
})
_0xA1A4.AutomaticSize = Enum.AutomaticSize.Y
_0xB1DB(_0xF773, _0xB9A3.Sub, _0xB9A3.Title orstring.char(78,111,116,101), _0x0C17, nil)
return _0x0C17
end
function _0x6E8B.emptyState(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, _0xB9A3.Sub)
local _0x0C17 = _0x6E8B.card(_0xF4F6, { Size = UDim2.new(1, 0, 0, 156), Color = _0xD615.Color.Surface })
_0x0C17.LayoutOrder = #_0xF4F6:GetChildren()
local _0x266C = _0x8E32.frame(_0x0C17, {
Name =string.char(73,99,111,110),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(40, 40),
Anchor = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 24),
Radius = _0xD615.Radius.md,
ZIndex = 9,
})
local _0x40D8 = _0xF7C8.new(_0x266C, _0xB9A3.Icon orstring.char(115,113,117,97,114,101), 20, _0xD615.Color.Faint)
_0x40D8.Position = UDim2.fromOffset(10, 10)
_0x8E32.text(_0x0C17, {
Name =string.char(84,105,116,108,101),
Text = _0xB9A3.Title orstring.char(78,111,116,104,105,110,103,32,104,101,114,101,32,121,101,116),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -40, 0, 18),
Position = UDim2.fromOffset(20, 76),
ZIndex = 9,
})
local _0xA1A4 = _0x8E32.text(_0x0C17, {
Name =string.char(84,101,120,116),
Text = _0xB9A3.Text or"",
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
Wrap = true,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -60, 0, 0),
Position = UDim2.fromOffset(30, 98),
ZIndex = 9,
})
_0xA1A4.AutomaticSize = Enum.AutomaticSize.Y
_0xB1DB(_0xF773, _0xB9A3.Sub, _0xB9A3.Title orstring.char(78,111,116,104,105,110,103,32,104,101,114,101,32,121,101,116), _0x0C17, nil)
return _0x0C17
end
function _0x6E8B.infoGrid(_0xF773, _0xF6A6)
local _0xB9A3 = _0xF6A6 or {}
local _0xC5FA = _0xB9A3.Items or {}
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773, _0xB9A3.Sub)
local _0xF7B2 = math.max(1, math.min(_0xB9A3.Columns or 2, 4))
local _0x1088 = 58
local _0xF715 = 8
local _0xB716 = math.max(1, math.ceil(#_0xC5FA / _0xF7B2))
local _0xCEAF = _0x8E32.frame(_0xF4F6, {
Name =string.char(73,110,102,111,71,114,105,100),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, _0xB716 * _0x1088 + (_0xB716 - 1) * _0xF715),
ZIndex = 8,
})
_0xCEAF.LayoutOrder = #_0xF4F6:GetChildren()
local _0x937A = Instance.new(string.char(85,73,71,114,105,100,76,97,121,111,117,116))
_0x937A.Name =string.char(71,114,105,100,76,97,121,111,117,116)_0x937A.CellSize = UDim2.new(1 / _0xF7B2, -(_0xF715 * (_0xF7B2 - 1)) / _0xF7B2, 0, _0x1088)
_0x937A.CellPadding = UDim2.fromOffset(_0xF715, _0xF715)
_0x937A.FillDirectionMaxCells = _0xF7B2
_0x937A.FillDirection = Enum.FillDirection.Horizontal
_0x937A.SortOrder = Enum.SortOrder.LayoutOrder
_0x937A.Parent = _0xCEAF
local _0x3417 = {}
for _0x8936, _0x0F44 in ipairs(_0xC5FA) do
local _0x9960, _0xF0A3 = _0x6E8B.card(_0xCEAF, {
Name =string.char(67,101,108,108,95).. (_0x0F44.Label or _0x8936),
Color = _0xD615.Color.Surface,
Size = UDim2.new(1 / _0xF7B2, -(_0xF715 * (_0xF7B2 - 1)) / _0xF7B2, 0, _0x1088),
ZIndex = 9,
})
_0x9960.LayoutOrder = _0x8936
local _0x6B18 = _0x8E32.text(_0x9960, {
Text = string.upper(_0x0F44.Label or""),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -28, 0, 14),
Position = UDim2.fromOffset(14, 12),
ZIndex = 10,
})
_0x6B18.TextTruncate = Enum.TextTruncate.AtEnd
local _0xD352 = _0x8E32.text(_0x9960, {
Text = tostring(_0x0F44.Value orstring.char(226,128,148)),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.subtitle,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -28, 0, 20),
Position = UDim2.fromOffset(14, 28),
ZIndex = 10,
})
_0xD352.TextTruncate = Enum.TextTruncate.AtEnd
_0x3417[_0x0F44.Label or tostring(_0x8936)] = { _0x9960 = _0x9960, _0x6B18 = _0x6B18, _0xD352 = _0xD352, _0xF0A3 = _0xF0A3 }
_0xB1DB(_0xF773, _0xB9A3.Sub, _0x0F44.Label or (string.char(67,101,108,108,32).. _0x8936), _0x9960, _0xF0A3)
end
return {
Cells = _0x3417,
Set = function(_0x6B18, _0xD352, _0x2FFE)
local _0xE136 = _0x3417[_0x6B18]
if not _0xE136 then return end
if _0xE136.value.Text ~= tostring(_0xD352) then
_0xE136.value.Text = tostring(_0xD352)
if _0x2FFE then _0xE136.value.TextColor3 = _0x2FFE end
end
end,
}
end
_0x2A08 = {}
local function _0x0105()
local _0xEA71 = tonumber(os.date(string.char(37,72))) or 12
if _0xEA71 < 5 then returnstring.char(71,111,111,100,32,110,105,103,104,116)end
if _0xEA71 < 12 then returnstring.char(71,111,111,100,32,109,111,114,110,105,110,103)end
if _0xEA71 < 18 then returnstring.char(71,111,111,100,32,97,102,116,101,114,110,111,111,110)end
returnstring.char(71,111,111,100,32,101,118,101,110,105,110,103)end
local function _0xB2BC()
local _0xF405 = _0x4266.ClockTime
local _0x9C77 = math.floor(_0xF405) % 24
local _0x8967 = math.floor((_0xF405 - math.floor(_0xF405)) * 60)
return string.format(string.char(37,48,50,100,58,37,48,50,100), _0x9C77, _0x8967)
end
local function _0xD6C4(_0x7A6D)
local _0xDED5 = math.max(0, math.floor(tonumber(_0x7A6D) or 0))
local _0x9C77 = math.floor(_0xDED5 / 3600)
local _0x8967 = math.floor((_0xDED5 % 3600) / 60)
if _0x9C77 > 0 then
return string.format(string.char(37,100,104,32,37,48,50,100,109), _0x9C77, _0x8967)
end
return string.format(string.char(37,100,109,32,37,48,50,100,115), _0x8967, _0xDED5 % 60)
end
local function _0xA55D()
local _0xC6EE, _0xD352 = pcall(function() return identifyexecutor() end)
if _0xC6EE and type(_0xD352) ==string.char(115,116,114,105,110,103)then return _0xD352 end
returnstring.char(85,110,107,110,111,119,110)end
_0x2A08.liveStats = function(_0x532F, _0xCEAF)
local _0xCBBC, _0x618B, _0xA2CB = 0, 0, 60
_0x532F.jan:Add(_0x3D38.RenderStepped:Connect(function(_0x800C)
_0xCBBC = _0xCBBC + 1
_0x618B = _0x618B + _0x800C
if _0x618B >= 0.5 then
_0xA2CB = math.floor(_0xCBBC / _0x618B + 0.5)
_0xCBBC = 0
_0x618B = 0
end
end))
local _0xA156 =string.char(68,101,116,101,99,116,105,110,103)task.spawn(function()
local _0x96ED = _0x938B()
local _0xC6EE, _0xD352 = pcall(function()
return _0x2AB9:GetCountryRegionForPlayerAsync(_0x96ED)
end)
if _0xC6EE and type(_0xD352) ==string.char(115,116,114,105,110,103)and #_0xD352 > 0 then
_0xA156 = _0xD352
else
_0xA156 =string.char(72,105,100,100,101,110)end
end)
local _0x9BA6 = 0
task.spawn(function()
local _0xEDA8
pcall(function()
local _0x9750 = game:GetService(string.char(83,116,97,116,115))
_0xEDA8 = _0x9750.Network.ServerStatsItem[string.char(68,97,116,97,32,80,105,110,103)]
end)
while not _0x532F.destroyed do
if _0xEDA8 then
local _0xC6EE, _0xD352 = pcall(function() return _0xEDA8:GetValue() end)
if _0xC6EE and type(_0xD352) ==string.char(110,117,109,98,101,114)then _0x9BA6 = math.floor(_0xD352 + 0.5) end
end
_0xCEAF.Set(string.char(80,105,110,103), _0x9BA6 ..string.char(32,109,115))
task.wait(1)
end
end)
task.spawn(function()
local _0xDA3E = (_0xD115 and _0xD115.Runs and _0xD115.Runs()) or 1
_0xCEAF.Set(string.char(69,120,101,99,117,116,111,114), _0xA55D())
_0xCEAF.Set(string.char(69,120,101,99,117,116,105,111,110,115), tostring(_0xDA3E))
while not _0x532F.destroyed do
_0xCEAF.Set(string.char(70,80,83), tostring(_0xA2CB))
_0xCEAF.Set(string.char(83,101,114,118,101,114,32,82,101,103,105,111,110), _0xA156)
_0xCEAF.Set(string.char(84,105,109,101,32,111,102,32,68,97,121), _0xB2BC())
local _0xA08B, _0x0F01 = pcall(function() return _0x430F:GetPlayers() end)
if _0xA08B and type(_0x0F01) ==string.char(116,97,98,108,101)then
_0xCEAF.Set(string.char(80,108,97,121,101,114,115), tostring(#_0x0F01))
end
local _0x705A, _0x1817 = pcall(function() return workspace.DistributedGameTime end)
if _0x705A and type(_0x1817) ==string.char(110,117,109,98,101,114)then
_0xCEAF.Set(string.char(83,101,114,118,101,114,32,85,112,116,105,109,101), _0xD6C4(_0x1817))
else
_0xCEAF.Set(string.char(83,101,114,118,101,114,32,85,112,116,105,109,101), _0xD6C4(os.clock()))
end
task.wait(0.5)
end
end)
end
local function _0x67E6(_0xF773, _0x532F)
local _0x12C0, _0xF4F6 = _0xCFFC(_0xF773)
local _0x0C17, _0xF0A3 = _0x6E8B.card(_0xF4F6, { Size = UDim2.new(1, 0, 0, 88) })
_0x0C17.LayoutOrder = #_0xF4F6:GetChildren()
_0xB1DB(_0xF773, nil,string.char(80,114,111,102,105,108,101,32,99,97,114,100), _0x0C17, _0xF0A3)
local _0x96ED = _0x938B()
local _0xB159 = _0x96ED and _0x96ED.Name orstring.char(80,108,97,121,101,114)local _0x07EC = _0x96ED and _0x96ED.DisplayName or _0xB159
local _0xD186 = _0x96ED and _0x96ED.UserId or 0
local _0xB65B = _0x8E32.frame(_0x0C17, {
Name =string.char(65,118,97,116,97,114),
Color = _0xD615.Color.Surface2,
Size = UDim2.fromOffset(46, 46),
Position = UDim2.fromOffset(16, 21),
Radius = _0xD615.Radius.md,
ZIndex = 10,
})
_0x8E32.stroke(_0xB65B, _0xD615.Color.Border, 1, 0.2)
local _0xC342 = _0x8E32.text(_0xB65B, {
Text = string.upper(string.sub(_0xB159, 1, 1)),
Font = _0xD615.Font.black,
TextSize = 18,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
task.spawn(function()
local _0xC6EE, _0x5A86 = pcall(function()
return _0x430F:GetUserThumbnailAsync(_0xD186, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
end)
if _0xC6EE and _0x5A86 and _0xB65B.Parent then
local _0x44CB = _0x8E32.image(_0xB65B, {
Image = _0x5A86,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 12,
})
_0x8E32.corner(_0x44CB, _0xD615.Radius.md)
_0xC342.Visible = false
_0xA01E.appear(_0x44CB, { _0xF942 = _0xD615.Motion.slow })
end
end)
local _0x54D4 = _0x8E32.text(_0x0C17, {
Name =string.char(72,101,108,108,111),
Text =string.char(72,101,108,108,111,44,32).. _0x07EC,
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.subtitle,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -292, 0, 20),
Position = UDim2.fromOffset(74, 23),
ZIndex = 10,
})
_0x54D4.TextTruncate = Enum.TextTruncate.AtEnd
_0x8E32.text(_0x0C17, {
Name =string.char(71,114,101,101,116,105,110,103),
Text = _0x0105(),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -292, 0, 16),
Position = UDim2.fromOffset(74, 45),
ZIndex = 10,
})
local _0x6742 = _0x8E32.text(_0x0C17, {
Name =string.char(72,97,110,100,108,101),
Text =string.char(64).. _0xB159,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(190, 16),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -16, 0, 24),
ZIndex = 10,
})
_0x6742.TextTruncate = Enum.TextTruncate.AtEnd
local _0xA307 = _0x8E32.text(_0x0C17, {
Name =string.char(83,101,115,115,105,111,110),
Text =string.char(115,101,115,115,105,111,110,32,48,58,48,48),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(190, 16),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -16, 0, 44),
ZIndex = 10,
})
local _0x0A53 = os.clock()
_0x532F.jan:Add(_0x3D38.Heartbeat:Connect(function()
if not _0xA307.Parent then return end
local _0x7A6D = math.floor(os.clock() - _0x0A53)
_0xA307.Text = string.format(string.char(115,101,115,115,105,111,110,32,37,100,58,37,48,50,100), math.floor(_0x7A6D / 60), _0x7A6D % 60)
end))
return _0x0C17
end
_0x2A08.home = function(_0xF773, _0x532F)
local _0xF230 =string.char(68,101,116,97,105,108,115,32,65,110,100,32,73,110,102,111)_0x67E6(_0xF773, _0x532F)
_0x6E8B.section(_0xF773,string.char(83,121,115,116,101,109,32,73,110,102,111),string.char(76,105,118,101,32,99,108,105,101,110,116,44,32,115,101,115,115,105,111,110,32,97,110,100,32,115,101,114,118,101,114,32,105,110,102,111),string.char(103,114,105,100), _0xF230)
local _0xCEAF = _0x6E8B.infoGrid(_0xF773, {
Sub = _0xF230,
Items = {
{ Label =string.char(70,80,83), Value =string.char(54,48)},
{ Label =string.char(80,105,110,103), Value =string.char(48,32,109,115)},
{ Label =string.char(69,120,101,99,117,116,111,114), Value = _0xA55D() },
{ Label =string.char(69,120,101,99,117,116,105,111,110,115), Value =string.char(49)},
{ Label =string.char(80,108,97,121,101,114,115), Value =string.char(45,45)},
{ Label =string.char(83,101,114,118,101,114,32,85,112,116,105,109,101), Value =string.char(45,45)},
{ Label =string.char(83,101,114,118,101,114,32,82,101,103,105,111,110), Value =string.char(68,101,116,101,99,116,105,110,103)},
{ Label =string.char(84,105,109,101,32,111,102,32,68,97,121), Value = _0xB2BC() },
},
})
_0x2A08.liveStats(_0x532F, _0xCEAF)
_0x6E8B.section(_0xF773,string.char(65,99,99,111,117,110,116),string.char(87,104,111,32,105,115,32,98,101,104,105,110,100,32,116,104,105,115,32,99,108,105,101,110,116),string.char(105,110,102,111), _0xF230)
local _0x96ED = _0x938B()
local _0xAE16 = _0x96ED and _0x96ED.AccountAge or 0
_0x6E8B.infoGrid(_0xF773, {
Sub = _0xF230,
Items = {
{ Label =string.char(85,115,101,114,110,97,109,101), Value = _0x96ED and _0x96ED.Name orstring.char(80,108,97,121,101,114)},
{ Label =string.char(85,115,101,114,32,73,68), Value = tostring(_0x96ED and _0x96ED.UserId or 0) },
{ Label =string.char(65,99,99,111,117,110,116,32,65,103,101), Value = tostring(_0xAE16) ..string.char(32,100)},
{ Label =string.char(80,108,97,99,101,32,73,68), Value = tostring(game.PlaceId or 0) },
},
})
local _0xAFA6 =string.char(83,99,114,105,112,116,32,67,104,97,110,103,101,108,111,103)_0x6E8B.section(_0xF773,string.char(82,101,108,101,97,115,101,32,110,111,116,101,115),string.char(87,104,97,116,32,105,115,32,105,110,115,105,100,101,32,116,104,105,115,32,98,117,105,108,100),string.char(108,97,121,101,114,115), _0xAFA6)
local _0x7952 = {
{ Version =string.char(49), Date =string.char(51,49,46,49,49,46,50,54), Notes = {string.char(72,117,98,32,99,114,101,97,116,101,100,58,32,119,105,110,100,111,119,44,32,115,105,100,101,98,97,114,44,32,115,117,98,116,97,98,115,32,97,110,100,32,112,97,103,101,32,116,114,97,110,115,105,116,105,111,110,115),string.char(67,111,110,116,114,111,108,115,58,32,98,117,116,116,111,110,44,32,115,119,105,116,99,104,44,32,115,108,105,100,101,114,32,119,105,116,104,32,97,32,110,117,109,98,101,114,44,32,110,117,109,98,101,114,32,102,105,101,108,100,32,97,110,100,32,116,97,98,115),string.char(67,111,110,102,105,103,115,58,32,101,110,99,114,121,112,116,101,100,32,102,105,108,101,115,44,32,97,117,116,111,115,97,118,101,32,97,110,100,32,109,97,110,117,97,108,32,115,97,118,101,32,111,114,32,108,111,97,100),string.char(79,110,101,32,105,110,115,116,97,110,99,101,32,111,110,108,121,58,32,97,32,110,101,119,101,114,32,99,111,112,121,32,114,101,116,105,114,101,115,32,116,104,101,32,111,108,100,32,111,110,101,44,32,99,108,111,115,101,32,114,101,109,111,118,101,115,32,101,118,101,114,121,116,104,105,110,103),
} },
}
for _0x12C0, release in ipairs(_0x7952) do
local _0x0C17 = _0x6E8B.card(_0xF773.subs[2].frame, { Size = UDim2.new(1, 0, 0, 0) })
_0x0C17.AutomaticSize = Enum.AutomaticSize.Y
_0x0C17.LayoutOrder = #_0xF773.subs[2].frame:GetChildren()
_0x8E32.pad(_0x0C17, 16, 14, 16, 14)
_0x8E32.list(_0x0C17, Enum.FillDirection.Vertical, 6)
local _0x81E7 = _0x8E32.frame(_0x0C17, { Color = _0xD615.Color.Canvas, Transparency = 1, Size = UDim2.new(1, 0, 0, 20) })
_0x81E7.LayoutOrder = 1
local _0x1FAB = _0x8E32.text(_0x81E7, {
Text =string.char(118).. release.Version,
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.fromOffset(60, 20),
ZIndex = 10,
})
_0x1FAB.TextTruncate = Enum.TextTruncate.AtEnd
local _0xA891 = _0x8E32.text(_0x81E7, {
Text = release.Date,
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Faint,
UiSize = UDim2.new(1, -70, 0, 20),
Position = UDim2.fromOffset(62, 0),
ZIndex = 10,
})
_0xA891.TextTruncate = Enum.TextTruncate.AtEnd
for noteIndex, note in ipairs(release.Notes) do
local _0x6B18 = _0x8E32.text(_0x0C17, {
Text =string.char(226,128,162,32,32).. note,
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.small,
Color = _0xD615.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, 0, 0, 0),
ZIndex = 10,
})
_0x6B18.LayoutOrder = 1 + noteIndex
_0x6B18.AutomaticSize = Enum.AutomaticSize.Y
end
end
end
local _0x2C62 = {}
_0x2C62.supported = false
_0x2C62.combat = nil
_0x2C62.reason = nil
_0x2C62.state = nil
_0x2C62.bulletPatched = false
_0x2C62.indicator = nil
_0x2C62.rotationConn = nil
_0x2C62.lastDiag = 0
function _0x2C62.isActive(_0x532F)
if not _0x2C62.supported or not _0x532F or _0x532F.destroyed then
return false
end
local _0xF773 = _0x532F.flags and _0x532F.flags.HelpUse
return _0xF773 ~= nil and _0xF773.value == true
end
local function _0x238C(_0x532F, _0x68B9)
local _0xF773 = _0x532F and _0x532F.flags and _0x532F.flags[_0x68B9]
return _0xF773 and _0xF773.value
end
function _0x2C62.number(_0x532F, _0x68B9, fallback)
local _0xD352 = tonumber(_0x238C(_0x532F, _0x68B9))
if _0xD352 then return _0xD352 end
return fallback
end
function _0x2C62.text(_0x532F, _0x68B9, fallback)
local _0xD352 = _0x238C(_0x532F, _0x68B9)
if type(_0xD352) ==string.char(115,116,114,105,110,103)then return _0xD352 end
return fallback
end
function _0x2C62.bool(_0x532F, _0x68B9, fallback)
local _0xD352 = _0x238C(_0x532F, _0x68B9)
if type(_0xD352) ==string.char(98,111,111,108,101,97,110)then return _0xD352 end
return fallback
end
local function _0xA048()
return game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
end
local function _0x2B44(raw)
local _0x90A6 = {}
local _0xFF35 = 0
for _0x68B9 in string.gmatch(raw or"",string.char(91,94,44,59,93,43)) do
_0x68B9 = string.match(_0x68B9,string.char(94,37,115,42,40,46,45,41,37,115,42,36))
if _0x68B9 ~=""then
_0x90A6[_0x68B9] = true
_0xFF35 = _0xFF35 + 1
end
end
if _0xFF35 == 0 then return nil end
return _0x90A6
end
local function _0x9720(_0x28AC)
local _0x64F8 = RaycastParams.new()
_0x64F8.FilterType = Enum.RaycastFilterType.Exclude
_0x64F8.IgnoreWater = true
local _0x25EF = {}
if _0x28AC and _0x28AC.Character then table.insert(_0x25EF, _0x28AC.Character) end
local _0xBC1D = workspace.CurrentCamera
if _0xBC1D then table.insert(_0x25EF, _0xBC1D) end
local _0x56CF = workspace:FindFirstChild(string.char(69,102,102,101,99,116,115))
if _0x56CF then table.insert(_0x25EF, _0x56CF) end
local _0x4940 = workspace:FindFirstChild(string.char(80,105,99,107,117,112,115))
if _0x4940 then table.insert(_0x25EF, _0x4940) end
local _0x2E2E = workspace:FindFirstChild(string.char(83,80,72,95,87,111,114,107,115,112,97,99,101))
if _0x2E2E then table.insert(_0x25EF, _0x2E2E) end
_0x64F8.FilterDescendantsInstances = _0x25EF
return _0x64F8
end
local function _0xD99D(_0xE5F6)
local _0xBA49 = _0xE5F6:FindFirstAncestorOfClass(string.char(77,111,100,101,108))
while _0xBA49 do
if _0xBA49:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100)) then
return _0xBA49
end
_0xBA49 = _0xBA49:FindFirstAncestorOfClass(string.char(77,111,100,101,108))
end
return nil
end
local function _0x225B(_0x740C, _0x1CC9, _0x9C10)
local _0x64F8 = RaycastParams.new()
_0x64F8.FilterType = Enum.RaycastFilterType.Exclude
_0x64F8.IgnoreWater = true
local _0x25EF = {}
if _0x9C10 then table.insert(_0x25EF, _0x9C10) end
local _0xBC1D = workspace.CurrentCamera
if _0xBC1D then table.insert(_0x25EF, _0xBC1D) end
local _0x2E2E = workspace:FindFirstChild(string.char(83,80,72,95,87,111,114,107,115,112,97,99,101))
if _0x2E2E then table.insert(_0x25EF, _0x2E2E) end
local _0x56CF = workspace:FindFirstChild(string.char(69,102,102,101,99,116,115))
if _0x56CF then table.insert(_0x25EF, _0x56CF) end
local _0x4940 = workspace:FindFirstChild(string.char(80,105,99,107,117,112,115))
if _0x4940 then table.insert(_0x25EF, _0x4940) end
_0x64F8.FilterDescendantsInstances = _0x25EF
for _0x12C0 = 1, 6 do
local _0x9729 = workspace:Raycast(_0x740C, _0x1CC9 * 1500, _0x64F8)
if not _0x9729 then
return nil, nil
end
local _0xBEA8 = _0x9729.Instance
local _0xBA49 = _0xD99D(_0xBEA8)
if _0xBA49 and _0xBEA8.Name ==string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)then
table.insert(_0x25EF, _0xBEA8)
_0x64F8.FilterDescendantsInstances = _0x25EF
elseif _0xBA49 then
if _0xBA49 ~= _0x9C10 then
return _0xBEA8, _0x9729.Position
end
return nil, nil
elseif _0xBEA8.Transparency >= 0.9 then
table.insert(_0x25EF, _0xBEA8)
_0x64F8.FilterDescendantsInstances = _0x25EF
elseif not _0xBEA8.CanCollide and _0xBEA8.Transparency > 0.3 then
table.insert(_0x25EF, _0xBEA8)
_0x64F8.FilterDescendantsInstances = _0x25EF
else
return nil, nil
end
end
return nil, nil
end
function _0x2C62.selectTarget(_0x532F)
local _0xBC1D = workspace.CurrentCamera
if not _0xBC1D then return nil end
local _0x6B13 = _0xBC1D.ViewportSize
local _0x1BF0 = _0x4908:GetMouseLocation()
local _0x035E = Vector2.new(_0x1BF0.X, _0x1BF0.Y)
local _0xD155 = _0x2C62.number(_0x532F,string.char(72,101,108,112,85,115,101,70,79,86), 100)
local _0x2B72 = _0x2C62.bool(_0x532F,string.char(72,101,108,112,85,115,101,79,119,110,84,101,97,109), true)
local _0xAF48 = _0x2C62.bool(_0x532F,string.char(72,101,108,112,85,115,101,87,97,108,108,67,104,101,99,107), true)
local _0xE219 = _0x2B44(_0x2C62.text(_0x532F,string.char(72,101,108,112,85,115,101,84,101,97,109,115),""))
local _0x28AC = _0xA048()
local _0xF0D3 = _0x28AC and _0x28AC.Team
local _0x64F8 = _0x9720(_0x28AC)
local _0x68EC = nil
local _0x32E8 = nil
for _0x12C0, _0x96ED in ipairs(_0x430F:GetPlayers()) do
if _0x96ED ~= _0x28AC then
local _0x643C = _0x96ED.Team
local _0xA925 = false
if _0x2B72 and _0x643C ~= nil and _0xF0D3 ~= nil and _0x643C == _0xF0D3 then
_0xA925 = true
end
if not _0xA925 and _0xE219 ~= nil and _0x643C ~= nil and _0xE219[_0x643C.Name] then
_0xA925 = true
end
if not _0xA925 then
local _0xF581 = _0x96ED.Character
local _0x3B3E = _0xF581 and _0xF581:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x22D0 = _0xF581 and _0xF581:FindFirstChild(string.char(72,101,97,100))
if _0x3B3E and _0x3B3E.Health > 0 and _0x22D0 then
local _0x6F30 = { _0x22D0 }
local _0xE08D = _0xF581:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xE08D then
table.insert(_0x6F30, _0xE08D)
end
local _0x5814 = _0xF581:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0xF581:FindFirstChild(string.char(84,111,114,115,111))
if _0x5814 then
table.insert(_0x6F30, _0x5814)
end
local _0xCD4C = nil
for _0x12C0, _0xE5F6 in ipairs(_0x6F30) do
local _0xE5D1, _0xB731 = _0xBC1D:WorldToViewportPoint(_0xE5F6.Position)
if _0xB731 and _0xE5D1.Z > 0 then
local _0x9D0C = (Vector2.new(_0xE5D1.X, _0xE5D1.Y) - _0x035E).Magnitude
if _0xCD4C == nil or _0x9D0C < _0xCD4C then
_0xCD4C = _0x9D0C
end
end
end
if _0xCD4C ~= nil and _0xCD4C <= _0xD155 then
local _0x740C = _0xBC1D.CFrame.Position
local _0x0890 = _0x22D0.Position - _0x740C
local _0xA916 = true
if _0xAF48 and _0x0890.Magnitude > 0.5 then
local _0xB78D = workspace:Raycast(_0x740C, _0x0890, _0x64F8)
_0xA916 = _0xB78D == nil or _0xB78D.Instance:IsDescendantOf(_0xF581)
end
if _0xA916 and (_0x32E8 == nil or _0xCD4C < _0x32E8 or (_0xCD4C == _0x32E8 and _0x96ED.UserId < _0x68EC.userId)) then
_0x68EC = { _0xD186 = _0x96ED.UserId, _0xE5F6 = _0x22D0 }
_0x32E8 = _0xCD4C
end
end
end
end
end
end
return _0x68EC
end
function _0x2C62.rewriteFireArgs(_0x88BD, _0x5EC9)
local _0x532F = _0x2C62.state
if not _0x2C62.isActive(_0x532F) then return end
local _0x740C = _0x88BD[_0x5EC9 + 2]
if typeof(_0x740C) ~=string.char(86,101,99,116,111,114,51)then return end
local _0x984E = _0x2C62.selectTarget(_0x532F)
if not _0x984E then return end
local _0x0F8B = _0x984E.part.Position
local _0x590C = _0x0F8B - _0x740C
local _0x0EC2 = _0x590C.Magnitude
if _0x0EC2 < 0.5 or _0x0EC2 ~= _0x0EC2 then return end
local _0x1CC9 = _0x590C.Unit
local _0x28AC = _0xA048()
local _0x9C10 = _0x28AC and _0x28AC.Character
local _0x6379 = _0x9C10 and _0x9C10:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x6379 then
local _0xA386 = Vector3.new(_0x0F8B.X, _0x6379.Position.Y, _0x0F8B.Z)
if (_0xA386 - _0x6379.Position).Magnitude > 0.1 then
local _0x3B3E = _0x9C10:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0x3B3E then
_0x3B3E.AutoRotate = false
task.delay(0.2, function()
if _0x3B3E.Parent then
_0x3B3E.AutoRotate = true
end
end)
end
_0x6379.CFrame = CFrame.lookAt(_0x6379.Position, _0xA386)
end
end
local _0x4A64 = _0x740C
local _0xE5F6, _0x1C5A = _0x225B(_0x4A64, _0x1CC9, _0x9C10)
_0x88BD[_0x5EC9 + 2] = _0x4A64
_0x88BD[_0x5EC9 + 3] = _0x1CC9
_0x88BD[_0x5EC9 + 4] = _0xE5F6
_0x88BD[_0x5EC9 + 5] = _0x1C5A
_0x88BD.n = _0xE5F6 and (_0x5EC9 + 5) or (_0x5EC9 + 3)
end
function _0x2C62.rewriteBulletArgs(_0x88BD)
local _0x532F = _0x2C62.state
if not _0x2C62.isActive(_0x532F) then return end
local _0xB8F9 = _0x88BD[2]
if typeof(_0xB8F9) ~=string.char(86,101,99,116,111,114,51)then return end
local _0x984E = _0x2C62.selectTarget(_0x532F)
if not _0x984E then return end
local _0x0F8B = _0x984E.part.Position
local _0x590C = _0x0F8B - _0xB8F9
local _0x0EC2 = _0x590C.Magnitude
if _0x0EC2 < 0.5 or _0x0EC2 ~= _0x0EC2 then return end
local _0x9110 = _0x88BD[4]
local _0x95D6 = typeof(_0x9110) ==string.char(86,101,99,116,111,114,51)and _0x9110.Magnitude or 0
_0x88BD[3] = _0x590C.Unit
if _0x95D6 > 0 then _0x88BD[4] = _0x590C.Unit * _0x95D6 end
end
local function _0x92B3()
local _0x515C
local _0x1586 = function(self, ...)
local _0x5368 = getnamecallmethod()
if _0x5368 ==string.char(70,105,114,101,83,101,114,118,101,114)and self == _0x2C62.combat then
local _0x88BD = table.pack(...)
local _0x1797 = table.pack(...)
local _0x5EC9 = _0x88BD[1] ==string.char(70,105,114,101)and 1 or (_0x88BD[2] ==string.char(70,105,114,101)and 2 or nil)
if _0x5EC9 then
pcall(_0x2C62.rewriteFireArgs, _0x88BD, _0x5EC9)
end
local _0xECE7 = table.pack(pcall(function()
local _0x26D4 = self[_0x5368]
if type(_0x26D4) ~=string.char(102,117,110,99,116,105,111,110)then
error(_0x5368 ..string.char(32,105,115,32,110,111,116,32,97,32,102,117,110,99,116,105,111,110))
end
return _0x26D4(self, table.unpack(_0x88BD, 1, _0x88BD.n))
end))
if _0xECE7[1] then
return table.unpack(_0xECE7, 2, _0xECE7.n)
end
_0xECE7 = table.pack(pcall(_0x515C, self, table.unpack(_0x88BD, 1, _0x88BD.n)))
if _0xECE7[1] then
return table.unpack(_0xECE7, 2, _0xECE7.n)
end
_0xECE7 = table.pack(pcall(_0x515C, self, table.unpack(_0x1797, 1, _0x1797.n)))
if _0xECE7[1] then
return table.unpack(_0xECE7, 2, _0xECE7.n)
end
error(_0xECE7[2])
end
local _0xECE7 = table.pack(pcall(_0x515C, self, ...))
if _0xECE7[1] then
return table.unpack(_0xECE7, 2, _0xECE7.n)
end
error(_0xECE7[2])
end
return _0x1586, function(_0xD352)
_0x515C = _0xD352
end
end
function _0x2C62.installPacketHook(_0xEBBB)
if type(getrawmetatable) ==string.char(102,117,110,99,116,105,111,110)and type(setreadonly) ==string.char(102,117,110,99,116,105,111,110)and type(getnamecallmethod) ==string.char(102,117,110,99,116,105,111,110)then
local _0xC6EE, _0x31B7 = pcall(getrawmetatable, game)
if _0xC6EE and type(_0x31B7) ==string.char(116,97,98,108,101)and type(_0x31B7.__namecall) ==string.char(102,117,110,99,116,105,111,110)then
local _0x1586, _0xF8B3 = _0x92B3()
_0xF8B3(_0x31B7.__namecall)
local _0x82AE = false
local _0xA8F2 = pcall(function()
setreadonly(_0x31B7, false)
_0x31B7.__namecall = _0x1586
setreadonly(_0x31B7, true)
_0x82AE = _0x31B7.__namecall == _0x1586
end)
pcall(setreadonly, _0x31B7, true)
if _0xA8F2 and _0x82AE then return true end
end
end
if type(hookmetamethod) ==string.char(102,117,110,99,116,105,111,110)and type(getnamecallmethod) ==string.char(102,117,110,99,116,105,111,110)then
local _0x492E = function() end
local _0x2C0B, _0x6AD4 = pcall(function()
local _0x9025 = newproxy(true)
return hookmetamethod(_0x9025,string.char(95,95,110,97,109,101,99,97,108,108), _0x492E)
end)
if _0x2C0B and type(_0x6AD4) ==string.char(102,117,110,99,116,105,111,110)and _0x6AD4 ~= _0x492E then
local _0x1586, _0xF8B3 = _0x92B3()
local _0xA8F2, _0xA57D = pcall(function()
return hookmetamethod(game,string.char(95,95,110,97,109,101,99,97,108,108), _0x1586)
end)
if _0xA8F2 and type(_0xA57D) ==string.char(102,117,110,99,116,105,111,110)and _0xA57D ~= _0x1586 then
_0xF8B3(_0xA57D)
return true
end
end
end
return false
end
function _0x2C62.patchBulletHandler()
if _0x2C62.bulletPatched then return true end
local _0xC6EE, _0x7F24 = pcall(function()
local _0xCB1F = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0x2D21 = _0xCB1F:FindFirstChild(string.char(83,80,72,95,65,115,115,101,116,115))
local _0x9F2C = _0x2D21 and _0x2D21:FindFirstChild(string.char(77,111,100,117,108,101,115))
local _0x716A = _0x9F2C and _0x9F2C:FindFirstChild(string.char(66,117,108,108,101,116,72,97,110,100,108,101,114))
if not _0x716A or not _0x716A:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) then return nil end
return require(_0x716A)
end)
if not _0xC6EE or type(_0x7F24) ~=string.char(116,97,98,108,101)or type(_0x7F24.FireBullet) ~=string.char(102,117,110,99,116,105,111,110)then
_0x2C62.reason =string.char(66,117,108,108,101,116,72,97,110,100,108,101,114,32,117,110,97,118,97,105,108,97,98,108,101)return false
end
local _0x515C = _0x7F24.FireBullet
_0x7F24.FireBullet = function(...)
local _0x8397 = table.pack(...)
local _0x88BD = table.pack(...)
local _0x8FDB = false
if _0x88BD[6] == _0xA048() and _0x88BD[8] ~= true then
local _0xB3F3 = pcall(_0x2C62.rewriteBulletArgs, _0x88BD)
if _0xB3F3 then
_0x8FDB = true
end
end
local _0xECE7 = table.pack(pcall(_0x515C, table.unpack(_0x88BD, 1, _0x88BD.n)))
if _0xECE7[1] then
return table.unpack(_0xECE7, 2, _0xECE7.n)
end
if _0x8FDB then
_0xECE7 = table.pack(pcall(_0x515C, table.unpack(_0x8397, 1, _0x8397.n)))
if _0xECE7[1] then
return table.unpack(_0xECE7, 2, _0xECE7.n)
end
end
error(_0xECE7[2])
end
_0x2C62.bulletPatched = true
return true
end
function _0x2C62.ensureIndicator(_0x532F)
local _0x7BCD = _0x2C62.indicator
if _0x7BCD and _0x7BCD.Parent then return _0x7BCD end
local _0xF4F6 = Instance.new(string.char(70,114,97,109,101))
_0xF4F6.Name =string.char(72,101,108,112,85,115,101,73,110,100,105,99,97,116,111,114)_0xF4F6.AnchorPoint = Vector2.new(0.5, 0)
_0xF4F6.Position = UDim2.new(0.5, 0, 0, 12)
_0xF4F6.Size = UDim2.fromOffset(110, 26)
_0xF4F6.BackgroundColor3 = _0xD615.Color.Sunken
_0xF4F6.BackgroundTransparency = 0
_0xF4F6.BorderSizePixel = 0
_0xF4F6.ZIndex = 45
_0xF4F6.Visible = false
_0xF4F6.Parent = _0x532F.root
local _0xEBF1 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0xEBF1.CornerRadius = UDim.new(0, 13)
_0xEBF1.Parent = _0xF4F6
local _0x6B18 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x6B18.BackgroundTransparency = 1
_0x6B18.Size = UDim2.new(1, 0, 1, 0)
_0x6B18.Font = _0xD615.Font.medium
_0x6B18.TextSize = _0xD615.Text.caption
_0x6B18.TextColor3 = _0xD615.Color.Text
_0x6B18.Text =string.char(83,105,108,101,110,116,32,65,105,109)_0x6B18.ZIndex = 46
_0x6B18.Parent = _0xF4F6
_0x2C62.indicator = _0xF4F6
return _0xF4F6
end
function _0x2C62.ensureFOV(_0x532F)
local _0x7BCD = _0x2C62.fovRing
if _0x7BCD and _0x7BCD.Parent then return _0x7BCD end
local _0xE11E = Instance.new(string.char(70,114,97,109,101))
_0xE11E.Name =string.char(72,101,108,112,85,115,101,70,79,86,82,105,110,103)_0xE11E.AnchorPoint = Vector2.new(0.5, 0.5)
_0xE11E.Position = UDim2.fromScale(0.5, 0.5)
_0xE11E.Size = UDim2.fromOffset(200, 200)
_0xE11E.BackgroundColor3 = _0xD615.Color.Sunken
_0xE11E.BackgroundTransparency = 1
_0xE11E.BorderSizePixel = 0
_0xE11E.ZIndex = 6
_0xE11E.Visible = false
_0xE11E.Parent = _0x532F.root
local _0xEBF1 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0xEBF1.CornerRadius = UDim.new(0.5, 0)
_0xEBF1.Parent = _0xE11E
local _0xF0A3 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xF0A3.Color = _0xD615.Color.Border
_0xF0A3.Thickness = 1.5
_0xF0A3.Transparency = 0.2
_0xF0A3.Parent = _0xE11E
_0x2C62.fovRing = _0xE11E
return _0xE11E
end
function _0x2C62.showFOV(_0x532F)
local _0xE11E = _0x2C62.ensureFOV(_0x532F)
local _0xD155 = _0x2C62.number(_0x532F,string.char(72,101,108,112,85,115,101,70,79,86), 100)
_0xE11E.Size = UDim2.fromOffset(_0xD155 * 2, _0xD155 * 2)
local _0x1BF0 = _0x4908:GetMouseLocation()
_0xE11E.Position = UDim2.fromOffset(_0x1BF0.X, _0x1BF0.Y)
_0xE11E.Visible = true
_0x8E32.tween(_0xE11E, { BackgroundTransparency = 0.93 }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
if _0x2C62.fovConn then _0x2C62.fovConn:Disconnect() end
_0x2C62.fovConn = _0x3D38.RenderStepped:Connect(function()
local _0xBD43 = _0x2C62.number(_0x532F,string.char(72,101,108,112,85,115,101,70,79,86), 100)
local _0xCC5D = UDim2.fromOffset(_0xBD43 * 2, _0xBD43 * 2)
if _0xE11E.Size ~= _0xCC5D then _0xE11E.Size = _0xCC5D end
local _0xD5D3 = _0x4908:GetMouseLocation()
local _0x6A58 = _0xE11E.Position
local _0xD227 = Vector2.new(_0x6A58.X.Offset, _0x6A58.Y.Offset):Lerp(Vector2.new(_0xD5D3.X, _0xD5D3.Y), 0.35)
_0xE11E.Position = UDim2.fromOffset(_0xD227.X, _0xD227.Y)
end)
end
function _0x2C62.hideFOV()
if _0x2C62.fovConn then
_0x2C62.fovConn:Disconnect()
_0x2C62.fovConn = nil
end
if _0x2C62.fovRing then
_0x2C62.fovRing.Visible = false
end
end
function _0x2C62.stopRotation()
local _0xBDDF = _0x2C62.rotationConn
_0x2C62.rotationConn = nil
if _0xBDDF then
_0xBDDF:Disconnect()
end
local _0x28AC = _0xA048()
local _0xF581 = _0x28AC and _0x28AC.Character
local _0x3B3E = _0xF581 and _0xF581:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0x3B3E then
_0x3B3E.AutoRotate = true
end
end
function _0x2C62.enable(_0x532F)
_0x2C62.state = _0x532F
local _0x2E60 = _0x2C62.ensureIndicator(_0x532F)
_0x2E60.Visible = true
_0x2C62.showFOV(_0x532F)
if not _0x2C62.bulletPatched then
task.spawn(function()
if not _0x2C62.isActive(_0x2C62.state) then return end
local _0x5828 = workspace:WaitForChild(string.char(83,80,72,95,87,111,114,107,115,112,97,99,101), 10)
local _0x2E2E = _0x5828 and _0x5828:WaitForChild(string.char(80,114,111,106,101,99,116,105,108,101,115), 10)
local _0x8408 = _0x5828 and _0x5828:WaitForChild(string.char(67,97,99,104,101), 10)
if not _0x2C62.isActive(_0x2C62.state) then return end
if not (_0x5828 and _0x2E2E and _0x8408) then
_0x2C62.reason =string.char(83,80,72,95,87,111,114,107,115,112,97,99,101,32,110,111,116,32,114,101,97,100,121)elseif _0x2C62.patchBulletHandler() then
_0x2C62.reason = nil
else
_0x2C62.reason = _0x2C62.reason orstring.char(66,117,108,108,101,116,72,97,110,100,108,101,114,32,112,97,116,99,104,32,102,97,105,108,101,100)end
if _0x2C62.reason then
_0x6E8B.notify(_0x532F, { Title =string.char(83,105,108,101,110,116,32,65,105,109), Text =string.char(208,161,209,128,208,181,208,180,208,176,32,208,189,208,181,32,208,191,208,190,208,180,208,180,208,181,209,128,208,182,208,184,208,178,208,176,208,181,209,130,209,129,209,143), Type =string.char(119,97,114,110,105,110,103), Duration = 2.5 })
_0x6E8B.commit(_0x532F, _0x532F.flags.HelpUse, false, false)
end
end)
end
end
function _0x2C62.disable(_0x532F)
_0x2C62.stopRotation()
_0x2C62.hideFOV()
if _0x2C62.indicator then
_0x2C62.indicator.Visible = false
end
end
function _0x2C62.apply(_0x532F, _0xD352)
local _0xC6EE, _0xF932 = pcall(function()
if _0xD352 then
if not _0x2C62.supported then
_0x2C62.test(_0x532F)
end
if not _0x2C62.supported then
_0x6E8B.notify(_0x532F, { Title =string.char(83,105,108,101,110,116,32,65,105,109), Text =string.char(208,161,209,128,208,181,208,180,208,176,32,208,189,208,181,32,208,191,208,190,208,180,208,180,208,181,209,128,208,182,208,184,208,178,208,176,208,181,209,130,209,129,209,143), Type =string.char(119,97,114,110,105,110,103), Duration = 2.5 })
_0x6E8B.commit(_0x532F, _0x532F.flags.HelpUse, false, false)
return
end
_0x2C62.enable(_0x532F)
else
_0x2C62.disable(_0x532F)
end
end)
if not _0xC6EE then
pcall(function() _0x2C62.disable(_0x532F) end)
if _0xD352 and _0x532F.flags and _0x532F.flags.HelpUse and _0x532F.flags.HelpUse.value then
pcall(function() _0x6E8B.commit(_0x532F, _0x532F.flags.HelpUse, false, false) end)
end
end
end
function _0x2C62.test(_0x532F)
_0x2C62.supported = false
_0x2C62.reason = nil
local _0xCB1F = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0xE797 = _0xCB1F:FindFirstChild(string.char(75,97,122,97,110))
local _0xC065 = _0xE797 and _0xE797:FindFirstChild(string.char(82,101,109,111,116,101,115))
local _0xEBBB = _0xC065 and _0xC065:FindFirstChild(string.char(67,111,109,98,97,116))
local _0x2D21 = _0xCB1F:FindFirstChild(string.char(83,80,72,95,65,115,115,101,116,115))
local _0x9F2C = _0x2D21 and _0x2D21:FindFirstChild(string.char(77,111,100,117,108,101,115))
local _0x716A = _0x9F2C and _0x9F2C:FindFirstChild(string.char(66,117,108,108,101,116,72,97,110,100,108,101,114))
_0x2C62.combat = _0xEBBB
if not _0xEBBB or not _0xEBBB:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
_0x2C62.reason =string.char(75,97,122,97,110,46,82,101,109,111,116,101,115,46,67,111,109,98,97,116,32,110,111,116,32,102,111,117,110,100)elseif not _0x716A or not _0x716A:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) then
_0x2C62.reason =string.char(83,80,72,95,65,115,115,101,116,115,46,77,111,100,117,108,101,115,46,66,117,108,108,101,116,72,97,110,100,108,101,114,32,110,111,116,32,102,111,117,110,100)elseif not _0x2C62.installPacketHook(_0xEBBB) then
_0x2C62.reason =string.char(110,97,109,101,99,97,108,108,32,104,111,111,107,32,65,80,73,32,117,110,97,118,97,105,108,97,98,108,101)end
if _0x2C62.reason then
return false
end
_0x2C62.supported = true
return true
end
function _0x2C62.start(_0x532F)
_0x2C62.state = _0x532F
_0x2C62.supported = false
_0x2C62.reason = nil
_0x2C62.test(_0x532F)
end
local function _0x9C96(_0x5CAB, _0xA20F, labelText, _0x3DAA, _0x532F)
local _0x81E7 = _0x8E32.frame(_0x5CAB, {
Name =string.char(82,111,119),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 30),
Position = UDim2.fromOffset(14, _0xA20F),
ZIndex = 9,
})
local _0x6B18 = _0x8E32.text(_0x81E7, {
Text = labelText,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -70, 1, 0),
ZIndex = 10,
})
local _0x0B4D = _0x8E32.frame(_0x81E7, {
Name =string.char(84,114,97,99,107),
Color = _0xD615.Color.Border,
Size = UDim2.fromOffset(40, 22),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
_0x8E32.stroke(_0x0B4D, _0xD615.Color.Border, 1, 0.55)
local _0x84ED = _0x8E32.frame(_0x0B4D, {
Name =string.char(75,110,111,98),
Color = _0xD615.Color.Text,
Size = UDim2.fromOffset(16, 16),
Position = UDim2.fromOffset(3, 3),
Radius = _0xD615.Radius.pill,
ZIndex = 11,
})
local _0xD352 = _0x3DAA ~= nil and _0x3DAA.value == true
local function _0x4F67(animate)
local _0x984E = UDim2.fromOffset(_0xD352 and 21 or 3, 3)
local _0x2FFE = _0xD352 and _0xD615.Color.Accent or _0xD615.Color.Border
if animate then
_0x8E32.tween(_0x84ED, { Position = _0x984E }, _0xD615.Motion.base, _0xD615.Motion.ease)
_0x8E32.tween(_0x0B4D, { BackgroundColor3 = _0x2FFE }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
else
_0x84ED.Position = _0x984E
_0x0B4D.BackgroundColor3 = _0x2FFE
end
end
_0x4F67(false)
_0x8E32.onClick(_0x81E7, function()
_0xD352 = not _0xD352
_0x4F67(true)
if _0x3DAA then _0x6E8B.commit(_0x532F, _0x3DAA, _0xD352, false) end
end)
_0x81E7.MouseEnter:Connect(function()
_0x8E32.tween(_0x81E7, { BackgroundColor3 = _0xD615.Color.Surface2, BackgroundTransparency = 0.92 }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
end)
_0x81E7.MouseLeave:Connect(function()
_0x8E32.tween(_0x81E7, { BackgroundColor3 = _0xD615.Color.Canvas, BackgroundTransparency = 1 }, _0xD615.Motion.slow)
end)
return function(_0x4191)
_0x4191 = _0x4191 == true
if _0x4191 ~= _0xD352 then
_0xD352 = _0x4191
_0x4F67(false)
end
end
end
local function _0x01A5(_0x5CAB, _0xA20F, labelText, _0x1CD9, _0x3DAA, _0x532F)
local _0x81E7 = _0x8E32.frame(_0x5CAB, {
Name =string.char(82,111,119),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 34),
Position = UDim2.fromOffset(8, _0xA20F),
ZIndex = 9,
})
_0x8E32.text(_0x81E7, {
Text = labelText,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -190, 1, 0),
ZIndex = 10,
})
local _0x39B8 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x39B8.Name =string.char(70,105,101,108,100)_0x39B8.BackgroundColor3 = _0xD615.Color.Sunken
_0x39B8.BorderSizePixel = 0
_0x39B8.ClearTextOnFocus = false
_0x39B8.Font = _0xD615.Font.regular
_0x39B8.TextSize = _0xD615.Text.small
_0x39B8.PlaceholderText = _0x1CD9
_0x39B8.PlaceholderColor3 = _0xD615.Color.Faint
_0x39B8.TextXAlignment = Enum.TextXAlignment.Left
_0x39B8.Text = _0x3DAA ~= nil and tostring(_0x3DAA.value or"") or""_0x39B8.Size = UDim2.fromOffset(170, 30)
_0x39B8.AnchorPoint = Vector2.new(1, 0.5)
_0x39B8.Position = UDim2.new(1, -14, 0.5, 0)
_0x39B8.ZIndex = 10
_0x39B8.Parent = _0x81E7
local _0x5DEA = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0x5DEA.PaddingLeft = UDim.new(0, 8)
_0x5DEA.Parent = _0x39B8
_0x8E32.corner(_0x39B8, _0xD615.Radius.xs)
_0x8E32.stroke(_0x39B8, _0xD615.Color.Border, 1, 0.3)
_0x39B8.FocusLost:Connect(function()
if _0x3DAA then _0x6E8B.commit(_0x532F, _0x3DAA, _0x39B8.Text, false) end
end)
return function(_0x4191)
_0x39B8.Text = tostring(_0x4191 or"")
end
end
local function _0x8856(_0x5CAB, _0xA20F, labelText, _0x3DAA, _0x532F, _0x2FCB, _0x9F04, _0x5D3B)
local _0x81E7 = _0x8E32.frame(_0x5CAB, {
Name =string.char(82,111,119),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 48),
Position = UDim2.fromOffset(14, _0xA20F),
ZIndex = 9,
})
_0x8E32.text(_0x81E7, {
Text = labelText,
Font = _0xD615.Font.medium,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -110, 0, 18),
ZIndex = 10,
})
local _0xD352 = _0x8E32.clamp(tonumber(_0x3DAA and _0x3DAA.value) or _0x2FCB, _0x2FCB, _0x9F04)
local _0xED7B = _0x8E32.text(_0x81E7, {
Name =string.char(86,97,108,117,101),
Text = _0x8E32.roundDisplay(_0xD352, _0x5D3B),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(80, 18),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
ZIndex = 10,
})
local _0x0B4D = _0x8E32.frame(_0x81E7, {
Name =string.char(84,114,97,99,107),
Color = _0xD615.Color.Border,
Size = UDim2.new(1, 0, 0, 4),
Position = UDim2.new(0, 0, 1, -14),
Radius = _0xD615.Radius.pill,
ZIndex = 10,
})
_0x0B4D.Active = true
local _0xBC99 = _0x8E32.frame(_0x0B4D, {
Name =string.char(70,105,108,108),
Color = _0xD615.Color.Accent,
Size = UDim2.fromScale(0, 1),
Radius = _0xD615.Radius.pill,
ZIndex = 11,
})
_0xD615.Bind(_0xBC99,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51))
local _0x84ED = _0x8E32.frame(_0x0B4D, {
Name =string.char(75,110,111,98),
Color = _0xD615.Color.Text,
Size = UDim2.fromOffset(12, 12),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Radius = _0xD615.Radius.pill,
ZIndex = 12,
})
local _0x1DEB = _0x8E32.frame(_0x84ED, {
Name =string.char(82,105,110,103),
Color = _0xD615.Color.Accent,
Transparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 11,
})
_0x8E32.corner(_0x1DEB, _0xD615.Radius.pill)
_0x8E32.stroke(_0x1DEB, _0xD615.Color.Accent, 1, 1)
local _0x86D5 = 6
local _0x118E = _0x8E32.frame(_0x81E7, {
Name =string.char(71,114,97,98),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 22),
Position = UDim2.new(0, 0, 1, -24),
ZIndex = 14,
})
_0x118E.Active = true
local function _0xCAE1(_0x8F0D)
return UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 0.5, 0)
end
local function _0x4F67(_0x4191, animate)
local _0x8F0D = (_0x9F04 - _0x2FCB == 0) and 0 or (_0x4191 - _0x2FCB) / (_0x9F04 - _0x2FCB)
local _0x984E = _0xCAE1(_0x8F0D)
if animate then
_0x8E32.tween(_0xBC99, { Size = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 1, 0) }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
_0x8E32.tween(_0x84ED, { Position = _0x984E }, _0xD615.Motion.fast, _0xD615.Motion.easeSoft)
else
_0xBC99.Size = UDim2.new(_0x8F0D, _0x86D5 - 2 * _0x86D5 * _0x8F0D, 1, 0)
_0x84ED.Position = _0x984E
end
_0xED7B.Text = _0x8E32.roundDisplay(_0x4191, _0x5D3B)
end
_0x4F67(_0xD352, false)
local _0xFBDE = false
local function _0xCBB5(inputX)
local _0x2976 = math.max(_0x0B4D.AbsoluteSize.X, 1)
local _0xC165 = math.max(_0x2976 - 2 * _0x86D5, 1)
local _0xCCB8 = (inputX - _0x0B4D.AbsolutePosition.X - _0x86D5) / _0xC165
local _0x4191 = _0x8E32.clamp(_0x8E32.snap(_0x2FCB + _0x8E32.clamp(_0xCCB8, 0, 1) * (_0x9F04 - _0x2FCB), _0x5D3B), _0x2FCB, _0x9F04)
if _0x4191 == _0xD352 then return end
_0xD352 = _0x4191
_0x4F67(_0xD352, false)
if _0x3DAA then _0x6E8B.commit(_0x532F, _0x3DAA, _0xD352, false) end
end
local function _0x0BA8(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = true
_0xCBB5(input.Position.X)
end
end
_0x118E.InputBegan:Connect(_0x0BA8)
_0x0B4D.InputBegan:Connect(_0x0BA8)
_0x532F.jan:Add(_0x4908.InputChanged:Connect(function(input)
if not _0xFBDE then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xCBB5(input.Position.X)
end
end))
_0x532F.jan:Add(_0x4908.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xFBDE = false
end
end))
_0x118E.MouseEnter:Connect(function()
_0x8E32.tween(_0x1DEB, { BackgroundTransparency = 0.75 }, _0xD615.Motion.fast)
end)
_0x118E.MouseLeave:Connect(function()
_0x8E32.tween(_0x1DEB, { BackgroundTransparency = 1 }, _0xD615.Motion.fast)
end)
return function(_0x4191)
local _0x1086 = tonumber(_0x4191)
if _0x1086 == nil then return end
_0xD352 = _0x8E32.clamp(_0x1086, _0x2FCB, _0x9F04)
_0x4F67(_0xD352, false)
end
end
_0x2A08.combat = function(_0xF773, _0x532F)
local _0xEF2C = _0x6E8B.section(_0xF773,string.char(67,111,109,98,97,116),string.char(208,146,209,129,208,191,208,190,208,188,208,190,208,179,208,176,209,130,208,181,208,187,209,140,208,189,208,176,209,143,32,208,191,208,190,208,180,208,178,208,190,208,180,208,186,208,176,32,208,178,209,139,209,129,209,130,209,128,208,181,208,187,208,176),string.char(115,119,111,114,100))
local _0xC94D = _0xEF2C.Parent
local _0x87A2
local _0xA95A = _0x6E8B.flag(_0x532F,string.char(72,101,108,112,85,115,101), false, function(_0xD352)
if _0x87A2 then _0x87A2(_0xD352) end
_0x2C62.apply(_0x532F, _0xD352)
end)
local _0x7D37
local _0xC397 = _0x6E8B.flag(_0x532F,string.char(72,101,108,112,85,115,101,79,119,110,84,101,97,109), true, function(_0xD352)
if _0x7D37 then _0x7D37(_0xD352) end
end)
local _0x3112
local _0x7BB5 = _0x6E8B.flag(_0x532F,string.char(72,101,108,112,85,115,101,84,101,97,109,115),"", function(_0xD352)
if _0x3112 then _0x3112(_0xD352) end
end)
local _0x6F2C
local _0x4330 = _0x6E8B.flag(_0x532F,string.char(72,101,108,112,85,115,101,70,79,86), 100, function(_0xD352)
if _0x6F2C then _0x6F2C(_0xD352) end
end)
local _0x413F
local _0xC5E9 = _0x6E8B.flag(_0x532F,string.char(72,101,108,112,85,115,101,87,97,108,108,67,104,101,99,107), true, function(_0xD352)
if _0x413F then _0x413F(_0xD352) end
end)
local _0x0C17 = _0x6E8B.card(_0xC94D, { Name =string.char(83,105,108,101,110,116,65,105,109,67,97,114,100), Size = UDim2.new(1, 0, 0, 214) })
_0x0C17.LayoutOrder = #_0xC94D:GetChildren()
_0x87A2 = _0x9C96(_0x0C17, 10,string.char(83,105,108,101,110,116,32,65,105,109), _0xA95A, _0x532F)
_0x7D37 = _0x9C96(_0x0C17, 44,string.char(84,101,97,109,99,104,101,99,107), _0xC397, _0x532F)
_0x413F = _0x9C96(_0x0C17, 78,string.char(87,97,108,108,99,104,101,99,107), _0xC5E9, _0x532F)
_0x3112 = _0x01A5(_0x0C17, 112,string.char(208,154,208,190,208,188,208,176,208,189,208,180,209,139,44,32,208,186,208,190,209,130,208,190,209,128,209,139,208,181,32,208,189,208,181,32,208,176,209,130,208,176,208,186,208,190,208,178,208,176,209,130,209,140),string.char(208,156,208,184,208,187,208,184,209,134,208,184,209,143,44,32,208,158,208,156,208,158,208,157), _0x7BB5, _0x532F)
_0x6F2C = _0x8856(_0x0C17, 150,string.char(70,79,86), _0x4330, _0x532F, 0, 300, 5)
_0x2C62.start(_0x532F)
end
local _0xE97A = { _0xBDDF = nil }
function _0xE97A.clear()
for _0x12C0, _0x96ED in ipairs(_0x430F:GetPlayers()) do
local _0xF581 = _0x96ED.Character
local _0x040F = _0xF581 and _0xF581:FindFirstChild(string.char(67,104,97,109,115,77,97,114,107))
if _0x040F then
_0x040F:Destroy()
end
end
end
function _0xE97A.set(_0x532F, _0xB935)
if _0xE97A.conn then
_0xE97A.conn:Disconnect()
_0xE97A.conn = nil
end
_0xE97A.clear()
if not _0xB935 then
return
end
local _0x0BAE = 0
_0xE97A.conn = _0x3D38.Heartbeat:Connect(function(dt)
if not _0x532F.root or not _0x532F.root.Parent then
_0xE97A.set(_0x532F, false)
return
end
_0x0BAE = _0x0BAE + dt
if _0x0BAE < 0.25 then
return
end
_0x0BAE = 0
local _0x28AC = _0xA048()
for _0x12C0, _0x96ED in ipairs(_0x430F:GetPlayers()) do
if _0x96ED ~= _0x28AC then
local _0xF581 = _0x96ED.Character
local _0x3B3E = _0xF581 and _0xF581:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x040F = _0xF581 and _0xF581:FindFirstChild(string.char(67,104,97,109,115,77,97,114,107))
if _0xF581 and _0x3B3E and _0x3B3E.Health > 0 then
if not _0x040F then
_0x040F = Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0x040F.Name =string.char(67,104,97,109,115,77,97,114,107)_0x040F.FillColor = _0xD615.Color.Accent
_0x040F.OutlineColor = _0xD615.Color.Text
_0x040F.FillTransparency = 0.65
_0x040F.OutlineTransparency = 0.15
_0x040F.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x040F.Parent = _0xF581
end
elseif _0x040F then
_0x040F:Destroy()
end
end
end
end)
end
_0x2A08.visual = function(_0xF773, _0x532F)
_0x6E8B.section(_0xF773,string.char(67,104,97,109,115),string.char(80,108,97,121,101,114,115,32,116,104,114,111,117,103,104,32,119,97,108,108,115,44,32,97,110,121,32,100,105,115,116,97,110,99,101),string.char(103,114,105,100))
_0x6E8B.toggle(_0xF773, {
Name =string.char(67,104,97,109,115),
Description =string.char(84,104,101,109,101,45,99,111,108,111,114,32,104,105,103,104,108,105,103,104,116,32,111,110,32,101,118,101,114,121,32,112,108,97,121,101,114,44,32,118,105,115,105,98,108,101,32,116,104,114,111,117,103,104,32,101,118,101,114,121,116,104,105,110,103),
Flag =string.char(67,104,97,109,115,79,110),
Default = false,
Callback = function(_0xD352)
_0xE97A.set(_0x532F, _0xD352)
end,
})
_0x532F.jan:Add(function()
_0xE97A.set(_0x532F, false)
end)
_0x6E8B.section(_0xF773,string.char(69,102,102,101,99,116,115),string.char(83,104,111,116,32,102,101,101,100,98,97,99,107,32,111,110,32,116,104,105,115,32,99,108,105,101,110,116),string.char(115,108,105,100,101,114,115))
_0x6E8B.toggle(_0xF773, {
Name =string.char(65,110,116,105,45,114,101,99,111,105,108),
Description =string.char(79,110,32,114,101,109,111,118,101,115,32,99,97,109,101,114,97,32,115,104,97,107,101,32,97,110,100,32,119,101,97,112,111,110,32,114,101,99,111,105,108),
Flag =string.char(69,102,102,101,99,116,115,79,110),
Default = _0xBD3D.IsOff(),
Callback = function(_0xD352)
_0xBD3D.Off(_0xD352, _0x532F)
end,
})
_0x6E8B.button(_0xF773, {
Name =string.char(79,112,116,105,109,105,122,97,116,105,111,110),
Description =string.char(80,111,115,116,32,101,102,102,101,99,116,115,44,32,108,105,103,104,116,32,115,104,97,100,111,119,115,44,32,112,97,114,116,105,99,108,101,115,32,97,110,100,32,119,105,110,100,111,119,32,109,111,116,105,111,110,44,32,103,111,110,101,32,102,111,114,32,103,111,111,100),
Icon =string.char(115,108,105,100,101,114,115),
Callback = function()
Optimize.Run(_0x532F)
_0x6E8B.notify(_0x532F, {
Title =string.char(67,108,101,97,110,117,112,32,97,112,112,108,105,101,100),
Text =string.char(80,111,115,116,32,101,102,102,101,99,116,115,44,32,115,104,97,100,111,119,115,32,97,110,100,32,112,97,114,116,105,99,108,101,115,32,97,114,101,32,111,102,102),
Type =string.char(105,110,102,111),
})
end,
})
end
_0x2A08.settings = function(_0xF773, _0x532F)
_0x6E8B.section(_0xF773,string.char(67,108,105,101,110,116),string.char(87,105,110,100,111,119,32,98,101,104,97,118,105,111,117,114,32,111,110,32,116,104,105,115,32,109,97,99,104,105,110,101),string.char(103,101,97,114))
_0x6E8B.toggle(_0xF773, {
Name =string.char(67,117,115,116,111,109,32,99,117,114,115,111,114),
Description =string.char(68,114,97,119,115,32,97,32,99,117,114,115,111,114,32,97,98,111,118,101,32,116,104,101,32,104,117,98,44,32,115,111,32,105,116,32,115,116,97,121,115,32,118,105,115,105,98,108,101),
Flag =string.char(67,117,114,115,111,114,79,110),
Default = _0x532F.cursorOn ~= false,
Callback = function(_0xD352)
_0x6E8B.setCursor(_0x532F, _0xD352)
end,
})
_0x6E8B.slider(_0xF773, {
Name =string.char(67,117,114,115,111,114,32,115,112,105,110),
Description =string.char(67,114,111,115,115,104,97,105,114,32,116,117,114,110,32,115,112,101,101,100,44,32,48,32,115,116,111,112,115,32,105,116),
Min = 0,
Max = 360,
Step = 15,
Suffix =string.char(32,194,176,47,115),
Default = _0xAB88.Normal,
Flag =string.char(67,117,114,115,111,114,83,112,105,110),
Alias = _0xAB88,
Callback = function(_0xD352)
_0x6E8B.setCursorSpin(_0x532F, _0xD352)
end,
})
_0x6E8B.toggle(_0xF773, {
Name =string.char(82,101,100,117,99,101,32,109,111,116,105,111,110),
Description =string.char(83,107,105,112,115,32,116,104,101,32,97,112,112,101,97,114,32,97,110,105,109,97,116,105,111,110,32,111,110,32,112,97,103,101,32,99,104,97,110,103,101,115),
Flag =string.char(82,101,100,117,99,101,77,111,116,105,111,110),
Default = _0x532F.reducedMotion == true,
Callback = function(_0xD352)
_0x532F.reducedMotion = _0xD352
end,
})
_0x6E8B.section(_0xF773,string.char(67,111,110,102,105,103,115),string.char(69,110,99,114,121,112,116,101,100,32,102,105,108,101,115,44,32,114,101,97,100,97,98,108,101,32,111,110,108,121,32,98,121,32,116,104,105,115,32,99,108,105,101,110,116),string.char(108,97,121,101,114,115))
_0x6E8B.configManager(_0xF773, _0x532F)
_0x6E8B.button(_0xF773, {
Name =string.char(67,111,110,102,105,103,32,108,105,115,116),
Description =string.char(83,99,114,111,108,108,32,115,97,118,101,100,32,102,105,108,101,115,44,32,110,97,109,101,32,97,32,110,101,119,32,111,110,101,44,32,108,111,97,100,32,98,121,32,110,97,109,101),
Icon =string.char(108,97,121,101,114,115),
Callback = function()
_0x6E8B.configBrowser(_0x532F)
end,
})
end
local _0xB112 = { _0xBDDF = nil, pickAt = 0 }
local _0x345F = nil
local function _0x1C7C()
local _0x28AC = _0xA048()
local _0xF581 = _0x28AC and _0x28AC.Character
return _0xF581, _0xF581 and _0xF581:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
local function _0x3789(_0x532F, _0x68B9)
local _0x3DAA = _0x532F.flags[_0x68B9]
return _0x3DAA ~= nil and _0x3DAA.value == true
end
local function _0x7676(_0x532F)
local _0x3DAA = _0x532F.flags.WalkSpeed
local _0xD352 = _0x3DAA and tonumber(_0x3DAA.value) or nil
if _0xD352 and _0xD352 ~= 16 then
return _0xD352
end
return nil
end
local function _0x0BB3(_0x532F)
if _0x3789(_0x532F,string.char(70,108,121)) or _0x3789(_0x532F,string.char(73,110,102,105,110,105,116,101,83,116,97,109,105,110,97)) or _0x3789(_0x532F,string.char(66,108,111,99,107,83,112,101,101,100))
or _0x3789(_0x532F,string.char(65,117,116,111,84,117,114,110)) or _0x3789(_0x532F,string.char(65,117,116,111,80,105,99,107,117,112)) then
return false
end
if _0x7676(_0x532F) then
return false
end
return true
end
local function _0x99FB()
if _0x345F == false then return nil end
if _0x345F == nil then
_0x345F = false
local _0xC6EE, _0x4B1D = pcall(function()
local _0x28AC = _0xA048()
local _0xB17D = _0x28AC and _0x28AC:FindFirstChild(string.char(80,108,97,121,101,114,83,99,114,105,112,116,115))
local _0x5828 = _0xB17D and _0xB17D:FindFirstChild(string.char(75,97,122,97,110,67,108,105,101,110,116))
local _0x7B09 = _0x5828 and _0x5828:FindFirstChild(string.char(83,116,97,116,101))
if _0x7B09 and _0x7B09:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) then
return require(_0x7B09)
end
return nil
end)
if not _0xC6EE then
elseif type(_0x4B1D) ==string.char(116,97,98,108,101)then
_0x345F = _0x4B1D
end
end
return type(_0x345F) ==string.char(116,97,98,108,101)and _0x345F or nil
end
local function _0xA703(_0x532F)
if _0xB112.conn then return end
_0xB112.conn = _0x3D38.Heartbeat:Connect(function()
if not _0x532F.root or not _0x532F.root.Parent or _0x0BB3(_0x532F) then
if _0xB112.conn then
_0xB112.conn:Disconnect()
_0xB112.conn = nil
end
return
end
local _0xF581, _0x3B3E = _0x1C7C()
if not (_0xF581 and _0x3B3E) then return end
local _0x6379 = _0xF581:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x89B0 = _0x7676(_0x532F)
if _0x89B0 and _0x3B3E.WalkSpeed ~= _0x89B0 then
_0x3B3E.WalkSpeed = _0x89B0
end
if _0x3789(_0x532F,string.char(66,108,111,99,107,83,112,101,101,100)) then
local _0xF0E3 = _0x89B0 or 16
if _0x3B3E.WalkSpeed ~= _0xF0E3 then
_0x3B3E.WalkSpeed = _0xF0E3
end
end
if _0x3789(_0x532F,string.char(73,110,102,105,110,105,116,101,83,116,97,109,105,110,97)) then
local _0x484A = _0x99FB()
if _0x484A then
_0x484A.Stamina = 100
end
end
if _0x3789(_0x532F,string.char(65,117,116,111,84,117,114,110)) then
local _0x984E = _0x2C62.selectTarget(_0x532F)
if _0x984E and _0x6379 then
local _0x0F8B = Vector3.new(_0x984E.part.Position.X, _0x6379.Position.Y, _0x984E.part.Position.Z)
if (_0x0F8B - _0x6379.Position).Magnitude > 0.1 then
_0x6379.CFrame = CFrame.lookAt(_0x6379.Position, _0x0F8B)
end
end
end
if _0x3789(_0x532F,string.char(65,117,116,111,80,105,99,107,117,112)) and _0x6379 then
local _0x95BF = os.clock()
if _0x95BF - _0xB112.pickAt > 0.5 then
_0xB112.pickAt = _0x95BF
for _0x12C0, _0x0F44 in ipairs(workspace:GetDescendants()) do
if _0x0F44:IsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116)) then
local _0xD5D3 = _0x0F44:GetPivot().Position
if (_0xD5D3 - _0x6379.Position).Magnitude < 12 then
local _0xC6EE, _0xE94D = pcall(function()
_0x0F44:Trigger()
end)
end
end
end
end
end
if _0x3789(_0x532F,string.char(70,108,121)) then
local _0xCAE4 = _0x532F.flags.FlySpeed
local _0xF232 = _0xCAE4 and tonumber(_0xCAE4.value) or 60
local _0x04C1 = _0x3B3E.SeatPart
if _0x04C1 then
local _0xBA49 = _0x04C1.Parent
local _0xE5F6 = (_0xBA49 and _0xBA49.PrimaryPart) or _0x04C1
local _0x9110 = _0xE5F6.AssemblyLinearVelocity
local _0x526D = 0
if _0x4908:IsKeyDown(Enum.KeyCode.Space) then
_0x526D = _0xF232
elseif _0x4908:IsKeyDown(Enum.KeyCode.LeftControl) then
_0x526D = -_0xF232
end
_0xE5F6.AssemblyLinearVelocity = Vector3.new(_0x9110.X, _0x526D, _0x9110.Z)
elseif _0x6379 then
local _0xBC1D = workspace.CurrentCamera
local _0x50D5 = Vector3.zero
if _0xBC1D then
if _0x4908:IsKeyDown(Enum.KeyCode.W) then
_0x50D5 = _0x50D5 + _0xBC1D.CFrame.LookVector
end
if _0x4908:IsKeyDown(Enum.KeyCode.S) then
_0x50D5 = _0x50D5 - _0xBC1D.CFrame.LookVector
end
if _0x4908:IsKeyDown(Enum.KeyCode.A) then
_0x50D5 = _0x50D5 - _0xBC1D.CFrame.RightVector
end
if _0x4908:IsKeyDown(Enum.KeyCode.D) then
_0x50D5 = _0x50D5 + _0xBC1D.CFrame.RightVector
end
end
if _0x4908:IsKeyDown(Enum.KeyCode.Space) then
_0x50D5 = _0x50D5 + Vector3.yAxis
end
if _0x4908:IsKeyDown(Enum.KeyCode.LeftControl) then
_0x50D5 = _0x50D5 - Vector3.yAxis
end
if _0x50D5.Magnitude > 0 then
_0x6379.AssemblyLinearVelocity = _0x50D5.Unit * _0xF232
else
_0x6379.AssemblyLinearVelocity = Vector3.zero
end
end
end
end)
end
_0x2A08.movement = function(_0xF773, _0x532F)
_0x6E8B.section(_0xF773,string.char(76,111,99,111,109,111,116,105,111,110),string.char(87,97,108,107,105,110,103,44,32,106,117,109,112,105,110,103,44,32,115,116,97,109,105,110,97),string.char(114,117,110))
_0x6E8B.slider(_0xF773, {
Name =string.char(87,97,108,107,32,83,112,101,101,100),
Description =string.char(72,117,109,97,110,111,105,100,32,119,97,108,107,32,115,112,101,101,100),
Min = 16,
Max = 200,
Step = 1,
Default = 16,
Flag =string.char(87,97,108,107,83,112,101,101,100),
Callback = function(_0xD352)
local _0x12C0, _0x3B3E = _0x1C7C()
if _0x3B3E then
_0x3B3E.WalkSpeed = _0xD352
end
_0xA703(_0x532F)
end,
})
_0x6E8B.slider(_0xF773, {
Name =string.char(74,117,109,112,32,67,111,110,116,114,111,108),
Description =string.char(74,117,109,112,32,112,111,119,101,114,32,111,102,32,121,111,117,114,32,99,104,97,114,97,99,116,101,114),
Min = 0,
Max = 150,
Step = 5,
Default = 50,
Flag =string.char(74,117,109,112,80,111,119,101,114),
Callback = function(_0xD352)
local _0x12C0, _0x3B3E = _0x1C7C()
if _0x3B3E then
_0x3B3E.UseJumpPower = true
_0x3B3E.JumpPower = _0xD352
end
end,
})
_0x6E8B.toggle(_0xF773, {
Name =string.char(70,108,121),
Description =string.char(77,111,118,101,109,101,110,116,32,107,101,121,115,32,99,97,114,114,121,32,121,111,117,59,32,105,110,32,97,32,118,101,104,105,99,108,101,32,116,104,101,121,32,108,105,102,116,32,105,116),
Flag =string.char(70,108,121),
Default = false,
Callback = function()
_0xA703(_0x532F)
end,
})
_0x6E8B.slider(_0xF773, {
Name =string.char(70,108,121,32,83,112,101,101,100),
Description =string.char(70,108,105,103,104,116,32,97,110,100,32,118,101,104,105,99,108,101,32,108,105,102,116,32,115,112,101,101,100),
Min = 20,
Max = 200,
Step = 5,
Default = 60,
Flag =string.char(70,108,121,83,112,101,101,100),
})
_0x6E8B.keybind(_0xF773, {
Name =string.char(70,108,105,103,104,116,32,107,101,121),
Description =string.char(84,111,103,103,108,101,115,32,102,108,105,103,104,116,32,111,110,32,102,111,111,116,32,97,110,100,32,105,110,115,105,100,101,32,97,32,118,101,104,105,99,108,101),
Flag =string.char(70,108,121,75,101,121),
Default =string.char(70),
})
_0x6E8B.toggle(_0xF773, {
Name =string.char(73,110,102,105,110,105,116,101,32,83,116,97,109,105,110,97),
Description =string.char(75,101,101,112,115,32,115,116,97,109,105,110,97,32,102,117,108,108),
Flag =string.char(73,110,102,105,110,105,116,101,83,116,97,109,105,110,97),
Default = false,
Callback = function()
_0xA703(_0x532F)
end,
})
_0x6E8B.toggle(_0xF773, {
Name =string.char(66,108,111,99,107,32,83,112,101,101,100),
Description =string.char(75,101,101,112,115,32,119,97,108,107,32,115,112,101,101,100,32,119,104,105,108,101,32,98,108,111,99,107,105,110,103),
Flag =string.char(66,108,111,99,107,83,112,101,101,100),
Default = false,
Callback = function()
_0xA703(_0x532F)
end,
})
_0x6E8B.toggle(_0xF773, {
Name =string.char(65,117,116,111,32,84,117,114,110),
Description =string.char(70,97,99,101,115,32,116,104,101,32,110,101,97,114,101,115,116,32,118,105,115,105,98,108,101,32,112,108,97,121,101,114),
Flag =string.char(65,117,116,111,84,117,114,110),
Default = false,
Callback = function()
_0xA703(_0x532F)
end,
})
_0x6E8B.toggle(_0xF773, {
Name =string.char(65,117,116,111,32,80,105,99,107,117,112),
Description =string.char(84,114,105,103,103,101,114,115,32,112,114,111,109,112,116,115,32,99,108,111,115,101,32,116,111,32,121,111,117),
Flag =string.char(65,117,116,111,80,105,99,107,117,112),
Default = false,
Callback = function()
_0xA703(_0x532F)
end,
})
_0x532F.jan:Add(_0x4908.InputBegan:Connect(function(input, processed)
if processed or _0x532F.capturingKey then return end
local _0x76B2 = _0x532F.flags.Fly
if not _0x76B2 then return end
local _0xC86B = _0x532F.flags.FlyKey
local _0xCC5D = tostring((_0xC86B and _0xC86B.value) orstring.char(70))
if _0x9A61(input) == _0xCC5D then
_0x6E8B.commit(_0x532F, _0x76B2, not _0x76B2.value, false)
_0xA703(_0x532F)
end
end))
end
_0x2A08.install = function(_0x532F)
local _0x28AC = _0x938B()
if _0x28AC then
_0x28AC.CameraMode = Enum.CameraMode.Classic
_0x532F.jan:Add(_0x28AC.CharacterAdded:Connect(function()
_0x28AC.CameraMode = Enum.CameraMode.Classic
end))
end
local _0xB315 = _0x6E8B.addTab(_0x532F, {
Name =string.char(72,111,109,101),
Icon =string.char(104,111,109,101),
SubTabs = {
{ Name =string.char(68,101,116,97,105,108,115,32,65,110,100,32,73,110,102,111)},
{ Name =string.char(83,99,114,105,112,116,32,67,104,97,110,103,101,108,111,103)},
},
})
_0x2A08.home(_0xB315, _0x532F)
local _0xEBBB = _0x6E8B.addTab(_0x532F, { Name =string.char(67,111,109,98,97,116), Icon =string.char(115,119,111,114,100)})
_0x2A08.combat(_0xEBBB, _0x532F)
local _0x795B = _0x6E8B.addTab(_0x532F, { Name =string.char(86,105,115,117,97,108), Icon =string.char(115,108,105,100,101,114,115)})
_0x2A08.visual(_0x795B, _0x532F)
local _0xEB1E = _0x6E8B.addTab(_0x532F, { Name =string.char(77,111,118,101,109,101,110,116), Icon =string.char(114,117,110)})
_0x2A08.movement(_0xEB1E, _0x532F)
_0x532F.tabBarVisible = true
local _0x410C = _0x6E8B.addTab(_0x532F, { Name =string.char(83,101,116,116,105,110,103,115), Icon =string.char(103,101,97,114)})
_0x532F.pinnedTab = _0x410C
_0x2A08.settings(_0x410C, _0x532F)
_0x6E8B.selectTab(_0x532F, _0xB315)
return _0xB315
end
_0xD115 = {}
local _0x6DC3 =string.char(84,111,116,116,97,108,121,83,116,117,100,105,111)local _0xF0CC = _0x6DC3 ..string.char(47,67,111,110,102,105,103,115)local _0x7BA1 = _0x6DC3 ..string.char(47,114,117,110,116,105,109,101,46,106,115,111,110)local _0x2D2E = {}
local _0xE4F7 = nil
local function _0xF2C7()
return type(writefile) ==string.char(102,117,110,99,116,105,111,110)and type(readfile) ==string.char(102,117,110,99,116,105,111,110)and type(isfolder) ==string.char(102,117,110,99,116,105,111,110)and type(makefolder) ==string.char(102,117,110,99,116,105,111,110)end
function _0xD115.Path()
return _0xF0CC
end
function _0xD115.Ensure()
if not _0xF2C7() then return false end
local _0xC6EE = pcall(function()
if not isfolder(_0x6DC3) then makefolder(_0x6DC3) end
if not isfolder(_0xF0CC) then makefolder(_0xF0CC) end
end)
return _0xC6EE
end
local _0x37AB = _0x526B({88, 214, 61, 172, 39, 200, 143, 77, 5, 231, 118, 90, 166, 42, 13, 249, 64, 121, 187, 33, 96, 210, 71, 158}, 66)
local function _0x5F3C(_0xDC71, salt)
local _0x511F = 2166136261
local _0xAC3C = tostring(_0xDC71) ..string.char(124).. tostring(salt or"")
for _0x8936 = 1, #_0xAC3C do
_0x511F = _0xAF81(_0x511F, string.byte(_0xAC3C, _0x8936))
_0x511F = (_0x511F * 16777619) % 4294967296
end
return _0x511F
end
local function _0xD9D6(_0x511F)
return string.format(string.char(37,48,56,120), _0x511F)
end
local function _0x79BD(_0x3BEE, length)
local _0x3D0C = {}
local _0x532F = _0x3BEE % 4294967296
for _0x8936 = 1, length do
_0x532F = (_0x532F * 1103515245 + 12345) % 2147483648
local _0xB4FE = _0xAF81(math.floor(_0x532F / 65536) % 256, math.floor(_0x532F / 16777216) % 256)
_0x3D0C[_0x8936] = string.char(_0xB4FE)
end
return table.concat(_0x3D0C)
end
local function _0xEAEF(_0xD186)
return _0x5F3C(_0x37AB ..string.char(124).. tostring(_0xD186 or 0))
end
local function _0x376C(_0xFAA1, _0xD186)
local _0x3BEE = _0xEAEF(_0xD186)
local _0xB375 = _0x79BD(_0x3BEE, #_0xFAA1)
local _0x3404 = {}
for _0x8936 = 1, #_0xFAA1 do
_0x3404[_0x8936] = string.format(string.char(37,48,50,120), _0xAF81(string.byte(_0xFAA1, _0x8936), string.byte(_0xB375, _0x8936)))
end
return table.concat(_0x3404), _0xD9D6(_0x5F3C(_0xFAA1, _0x37AB))
end
local function _0x43A0(_0x8F4E, _0x5FC1, _0xD186)
if type(_0x8F4E) ~=string.char(115,116,114,105,110,103)or #_0x8F4E % 2 ~= 0 then return nil,string.char(112,97,121,108,111,97,100)end
local _0x3BEE = _0xEAEF(_0xD186)
local _0xB375 = _0x79BD(_0x3BEE, #_0x8F4E / 2)
local _0x3404 = {}
for _0x8936 = 1, #_0x8F4E / 2 do
local _0x767C = tonumber(string.sub(_0x8F4E, _0x8936 * 2 - 1, _0x8936 * 2), 16)
if not _0x767C then return nil,string.char(112,97,121,108,111,97,100)end
_0x3404[_0x8936] = string.char(_0xAF81(_0x767C, string.byte(_0xB375, _0x8936)))
end
local _0xFAA1 = table.concat(_0x3404)
if type(_0x5FC1) ==string.char(115,116,114,105,110,103)and _0x5FC1 ~= _0xD9D6(_0x5F3C(_0xFAA1, _0x37AB)) then
return nil,string.char(116,97,103)end
return _0xFAA1
end
function _0xD115.Seal(_0xDC71)
local _0x96ED = _0x938B()
return _0x376C(_0xDC71, _0x96ED and _0x96ED.UserId or 0)
end
function _0xD115.Open(_0x8F4E, _0x5FC1)
local _0x96ED = _0x938B()
return _0x43A0(_0x8F4E, _0x5FC1, _0x96ED and _0x96ED.UserId or 0)
end
local function _0x8558(_0x68B9)
local _0x47DF = string.gsub(tostring(_0x68B9 or""),string.char(91,94,37,119,37,45,95,32,93),"")
_0x47DF = string.gsub(_0x47DF,string.char(94,37,115,43),"")
_0x47DF = string.gsub(_0x47DF,string.char(37,115,43,36),"")
if #_0x47DF == 0 then return nil end
return string.sub(_0x47DF, 1, 40)
end
local function _0xE048(_0xD352)
local _0xBEFB = typeof(_0xD352)
if _0xBEFB ==string.char(67,111,108,111,114,51)then
return { __type =string.char(67,111,108,111,114,51), r = _0xD352.R, g = _0xD352.G, _0x52EC = _0xD352.B }
end
if _0xBEFB ==string.char(69,110,117,109,73,116,101,109)then
return { __type =string.char(69,110,117,109,73,116,101,109), _0x68B9 = tostring(_0xD352) }
end
if type(_0xD352) ==string.char(116,97,98,108,101)then
local _0xE785 = {}
for _0xBCB1, _0x0F44 in pairs(_0xD352) do
_0xE785[_0xBCB1] = _0xE048(_0x0F44)
end
return _0xE785
end
return _0xD352
end
local function _0xF4BC(_0xD352)
if type(_0xD352) ==string.char(116,97,98,108,101)then
if _0xD352.__type ==string.char(67,111,108,111,114,51)then
return Color3.new(_0xD352.r or 0, _0xD352.g or 0, _0xD352.b or 0)
end
local _0xE785 = {}
for _0xBCB1, _0x0F44 in pairs(_0xD352) do
if _0xBCB1 ~=string.char(95,95,116,121,112,101)then _0xE785[_0xBCB1] = _0xF4BC(_0x0F44) end
end
return _0xE785
end
return _0xD352
end
local function _0x3E3D(_0x27CF, _0xB1B6)
if not _0xF2C7() then
_0x2D2E[_0x27CF] = _0xB1B6
return true
end
local _0xC6EE = pcall(function() writefile(_0x27CF, _0xB1B6) end)
if not _0xC6EE then
_0x2D2E[_0x27CF] = _0xB1B6
return false
end
return true
end
local function _0xC0BA(_0x27CF)
if _0xF2C7() then
local _0xC6EE, _0xB1B6 = pcall(function() return readfile(_0x27CF) end)
if _0xC6EE and type(_0xB1B6) ==string.char(115,116,114,105,110,103)then return _0xB1B6 end
end
return _0x2D2E[_0x27CF]
end
local function _0xD636(_0x27CF)
if _0xF2C7() then
local _0xC6EE, _0xD352 = pcall(function() return isfile(_0x27CF) end)
if _0xC6EE and _0xD352 then return true end
end
return _0x2D2E[_0x27CF] ~= nil
end
local function _0x9A17(_0x68B9)
local _0x2C6B = _0x8558(_0x68B9)
if not _0x2C6B then return nil end
return _0xF0CC ..string.char(47).. _0x2C6B ..string.char(46,106,115,111,110)end
function _0xD115.Encode(_0x532F)
local _0x0F2E = {}
for _0x68B9, _0xF773 in pairs(_0x532F.flags) do
_0x0F2E[_0x68B9] = _0xE048(_0xF773.value)
end
local _0xA151 = {}
for _0x12C0, tab in ipairs(_0x532F.tabs or {}) do
table.insert(_0xA151, tab.name)
end
return {
schema = 1,
app = _0x9021.Codename,
version = _0x9021.Version,
_0x68B9 = _0x532F.configName orstring.char(100,101,102,97,117,108,116),
savedAt = os.time(),
window = { _0x2976 = _0x532F.width, _0xAB26 = _0x532F.height, _0xF8CF = _0xD615.Accent },
_0xA151 = _0xA151,
_0x0F2E = _0x0F2E,
}
end
function _0xD115.Save(_0x532F, _0x68B9)
local _0x27CF = _0x9A17(_0x68B9)
if not _0x27CF then return false,string.char(67,111,110,102,105,103,32,110,97,109,101,32,105,115,32,101,109,112,116,121,32,111,114,32,104,97,115,32,110,111,32,118,97,108,105,100,32,99,104,97,114,97,99,116,101,114,115,46)end
_0x532F.configName = _0x8558(_0x68B9)
_0xD115.Ensure()
local _0x8F4E = _0xD115.Encode(_0x532F)
local _0xD9B4, _0x46BA = pcall(function() return _0x6C0E:JSONEncode(_0x8F4E) end)
if not _0xD9B4 then return false,string.char(67,111,117,108,100,32,110,111,116,32,101,110,99,111,100,101,32,99,111,110,102,105,103,46)end
local _0xA6BF, _0x5FC1 = _0xD115.Seal(_0x46BA)
local _0x4249 = {
app = _0x9021.Codename,
schema = 2,
algo =string.char(120,49),
savedAt = os.time(),
_0x68B9 = _0x8F4E.name,
_0xA151 = #_0x8F4E.tabs,
_0x8F4E = _0xA6BF,
_0x5FC1 = _0x5FC1,
}
local _0xC6EE, _0xCF07 = pcall(function() return _0x6C0E:JSONEncode(_0x4249) end)
if not _0xC6EE then return false,string.char(67,111,117,108,100,32,110,111,116,32,101,110,99,111,100,101,32,99,111,110,102,105,103,46)end
local _0x5F20 = _0x3E3D(_0x27CF, _0xCF07)
_0x532F.lastSavedName = _0x8558(_0x68B9)
if not _0x5F20 then
return false,string.char(70,105,108,101,32,115,121,115,116,101,109,32,105,115,32,117,110,97,118,97,105,108,97,98,108,101,44,32,99,111,110,102,105,103,32,107,101,112,116,32,105,110,32,109,101,109,111,114,121,46)end
return true
end
function _0xD115.Load(_0x532F, _0x68B9, silent)
local _0x27CF = _0x9A17(_0x68B9)
if not _0x27CF then return false,string.char(67,111,110,102,105,103,32,110,97,109,101,32,105,115,32,105,110,118,97,108,105,100,46)end
local _0xB1B6 = _0xC0BA(_0x27CF)
if not _0xB1B6 then return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,110,111,116,32,102,111,117,110,100,46)end
local _0xC6EE, _0x4249 = pcall(function() return _0x6C0E:JSONDecode(_0xB1B6) end)
if not _0xC6EE or type(_0x4249) ~=string.char(116,97,98,108,101)then
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,105,115,32,99,111,114,114,117,112,116,101,100,46)end
local _0x8F4E = _0x4249
if _0x4249.schema == 2 then
local _0xFAA1, _0x4F92 = _0xD115.Open(_0x4249.payload, _0x4249.tag)
if not _0xFAA1 then
if _0x4F92 ==string.char(116,97,103)then
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,119,97,115,32,109,111,100,105,102,105,101,100,32,98,121,32,97,110,111,116,104,101,114,32,99,108,105,101,110,116,46)end
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,99,97,110,110,111,116,32,98,101,32,100,101,99,114,121,112,116,101,100,46)end
local _0x12D8, _0xA852 = pcall(function() return _0x6C0E:JSONDecode(_0xFAA1) end)
if not _0x12D8 or type(_0xA852) ~=string.char(116,97,98,108,101)then
return false,string.char(67,111,110,102,105,103,32,99,111,110,116,101,110,116,32,105,115,32,99,111,114,114,117,112,116,101,100,46)end
_0x8F4E = _0xA852
end
if type(_0x8F4E.flags) ~=string.char(116,97,98,108,101)then
if type(_0x8F4E.tabs) ==string.char(116,97,98,108,101)then
_0x8F4E.flags = {}
else
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,105,115,32,99,111,114,114,117,112,116,101,100,46)end
end
_0x532F.suppressSave = true
for flagName, rawValue in pairs(_0x8F4E.flags) do
local _0xF773 = _0x532F.flags[flagName]
if _0xF773 then
_0x6E8B.commit(_0x532F, _0xF773, _0xF4BC(rawValue), false)
end
end
if _0x8F4E.window and _0x8F4E.window.accent then
_0xD615.SetAccent(_0x8F4E.window.accent)
end
task.delay(0.1, function()
_0x532F.suppressSave = false
end)
_0x532F.configName = _0x8558(_0x68B9)
if not silent then
_0x532F.lastSavedName = _0x8558(_0x68B9)
end
return true
end
function _0xD115.List(_0x532F)
local _0xBF38 = {}
local _0xC844 = {}
if _0xF2C7() then
local _0xC6EE, _0xBC20 = pcall(function() return listfiles(_0xF0CC) end)
if _0xC6EE and type(_0xBC20) ==string.char(116,97,98,108,101)then
for _0x12C0, _0x27CF in ipairs(_0xBC20) do
local _0xBF12 = string.match(_0x27CF,string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0xBF12 and not _0xC844[_0xBF12] then
_0xC844[_0xBF12] = true
table.insert(_0xBF38, _0xBF12)
end
end
end
end
local _0x3A3C = _0xF0CC ..string.char(47)for _0x27CF in pairs(_0x2D2E) do
if string.sub(_0x27CF, 1, #_0x3A3C) == _0x3A3C then
local _0xBF12 = string.match(_0x27CF,string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0xBF12 and not _0xC844[_0xBF12] then
_0xC844[_0xBF12] = true
table.insert(_0xBF38, _0xBF12)
end
end
end
table.sort(_0xBF38)
return _0xBF38
end
function _0xD115.Delete(_0x532F, _0x68B9)
local _0x27CF = _0x9A17(_0x68B9)
if not _0x27CF then return false end
_0x2D2E[_0x27CF] = nil
if _0xF2C7() and type(delfile) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() delfile(_0x27CF) end)
end
return true
end
function _0xD115.Rename(_0x532F, oldName, newName)
local _0xAC3C = _0x9A17(oldName)
local _0x984E = _0x9A17(newName)
if not _0xAC3C or not _0x984E then return false,string.char(73,110,118,97,108,105,100,32,110,97,109,101,46)end
local _0xB1B6 = _0xC0BA(_0xAC3C)
if not _0xB1B6 then return false,string.char(83,111,117,114,99,101,32,99,111,110,102,105,103,32,110,111,116,32,102,111,117,110,100,46)end
_0x3E3D(_0x984E, _0xB1B6)
_0xD115.Delete(_0x532F, oldName)
return true
end
function _0xD115.Exists(_0x68B9)
local _0x27CF = _0x9A17(_0x68B9)
if not _0x27CF then return false end
return _0xD636(_0x27CF)
end
function _0xD115.Queue(_0x532F)
if _0x532F.suppressSave then return end
if not _0x532F.autoSave then return end
if _0x532F.saveToken then
_0x532F.saveToken = _0x532F.saveToken + 1
else
_0x532F.saveToken = 1
end
local _0x1373 = _0x532F.saveToken
task.delay(_0x532F.autoSaveDelay or 1.5, function()
if _0x532F.destroyed then return end
if _0x532F.saveToken ~= _0x1373 then return end
if not _0x532F.autoSave then return end
_0xD115.Save(_0x532F, _0x532F.configName orstring.char(100,101,102,97,117,108,116))
end)
end
function _0xD115.SetAutoSave(_0x532F, _0xB935)
_0x532F.autoSave = _0xB935 == true
if _0x532F.autoSave then _0xD115.Queue(_0x532F) end
end
function _0xD115.Reset(_0x532F)
_0x532F.suppressSave = true
for _0x12C0, _0xF773 in pairs(_0x532F.flags) do
if _0xF773.default ~= nil then
_0x6E8B.commit(_0x532F, _0xF773, _0xF773.default, false)
end
end
_0xD615.SetAccent(string.char(105,110,100,105,103,111))
if _0x532F.scale then
_0x8E32.tween(_0x532F.scale, { Scale = _0x6E8B.size() }, _0xD615.Motion.base, _0xD615.Motion.easeSoft)
end
task.delay(0.1, function()
_0x532F.suppressSave = false
end)
end
function _0xD115.Runs()
if _0xE4F7 then return _0xE4F7 end
local _0xB1B6 = _0xC0BA(_0x7BA1)
local _0xDA3E = 1
if _0xB1B6 then
local _0xC6EE, _0x8F4E = pcall(function() return _0x6C0E:JSONDecode(_0xB1B6) end)
if _0xC6EE and type(_0x8F4E) ==string.char(116,97,98,108,101)and type(_0x8F4E.runs) ==string.char(110,117,109,98,101,114)then
_0xDA3E = math.floor(_0x8F4E.runs) + 1
end
end
_0xE4F7 = _0xDA3E
if _0xF2C7() then
_0xD115.Ensure()
pcall(function()
writefile(_0x7BA1, _0x6C0E:JSONEncode({ _0xDA3E = _0xDA3E, seenAt = os.time() }))
end)
end
return _0xDA3E
end
_0x5C22 = {}
local _0xA344 = (function()
local _0xC6EE, _0xD352 = pcall(function() return getgenv() end)
if _0xC6EE and type(_0xD352) ==string.char(116,97,98,108,101)then return _0xD352 end
return _G
end)()
local _0x6F98 = {
function(_0x7EAA)
if type(syn) ==string.char(116,97,98,108,101)and type(syn.protect_gui) ==string.char(102,117,110,99,116,105,111,110)then
syn.protect_gui(_0x7EAA)
return true
end
return false
end,
function(_0x7EAA)
if type(protectgui) ==string.char(102,117,110,99,116,105,111,110)then
protectgui(_0x7EAA)
return true
end
return false
end,
function(_0x7EAA)
if type(fluxus) ==string.char(116,97,98,108,101)and type(fluxus.protect_gui) ==string.char(102,117,110,99,116,105,111,110)then
fluxus.protect_gui(_0x7EAA)
return true
end
return false
end,
function(_0x7EAA)
if type(secure) ==string.char(116,97,98,108,101)and type(secure.protect_gui) ==string.char(102,117,110,99,116,105,111,110)then
secure.protect_gui(_0x7EAA)
return true
end
return false
end,
}
function _0x5C22.protectGui(_0x7EAA)
if not _0x7EAA then return false end
for _0x12C0, attempt in ipairs(_0x6F98) do
local _0xC6EE, _0xD73D = pcall(attempt, _0x7EAA)
if _0xC6EE and _0xD73D == true then return true end
end
return false
end
local function _0x2D41(_0x532F)
local _0xDED5 = 0
for _0x8936 = 1, #_0x532F.token do
_0xDED5 = (_0xDED5 + string.byte(_0x532F.token, _0x8936) * _0x8936) % 65536
end
return string.format(string.char(37,100,46,37,100,46,37,100), _0xDED5, _0x532F.width, _0x532F.height)
end
local function _0x6371(version)
local _0xF2C6 = {}
for piece in string.gmatch(tostring(version),string.char(37,100,43)) do
table.insert(_0xF2C6, tonumber(piece))
end
return _0xF2C6
end
function _0x5C22.compare(_0x1E60, right)
local _0x1186, _0x52EC = _0x6371(_0x1E60), _0x6371(right)
for _0x8936 = 1, math.max(#_0x1186, #_0x52EC) do
local _0x6D3A, _0xA20F = _0x1186[_0x8936] or 0, _0x52EC[_0x8936] or 0
if _0x6D3A ~= _0xA20F then
return _0x6D3A < _0xA20F and -1 or 1
end
end
return 0
end
function _0x5C22.claim(_0x532F)
local _0x7BCD = _0xA344[_0x42F7]
if type(_0x7BCD) ==string.char(116,97,98,108,101)and type(_0x7BCD.version) ==string.char(115,116,114,105,110,103)then
local _0x60BD = _0x5C22.compare(_0x7BCD.version, _0x9021.Version)
if _0x60BD > 0 then
_0x532F.lockReason =string.char(66,108,111,99,107,101,100,32,98,121,32,118).. _0x7BCD.version
returnstring.char(98,108,111,99,107,101,100), _0x7BCD.version
end
if type(_0x7BCD.retire) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x7BCD.retire)
end
end
local _0xE136 = {
version = _0x9021.Version,
_0x1373 = _0x532F.token,
startedAt = os.time(),
retire = function()
_0x5C22.retire(_0x532F)
end,
}
_0xA344[_0x42F7] = _0xE136
_0x532F.entry = _0xE136
returnstring.char(112,114,105,109,97,114,121)end
function _0x5C22.retire(_0x532F)
if _0x532F.retired then return end
_0x532F.retired = true
_0x532F.locked = true
_0x532F.lockReason = _0x532F.lockReason orstring.char(82,101,116,105,114,101,100,32,98,121,32,97,32,110,101,119,101,114,32,105,110,115,116,97,110,99,101)pcall(function() _0x6E8B.destroy(_0x532F) end)
_0x532F.flags = {}
_0x532F.index = {}
_0x532F.tabs = {}
if _0xA344[_0x42F7] and _0xA344[_0x42F7].token == _0x532F.token then
_0xA344[_0x42F7] = nil
end
end
local function _0xCB2F()
return _0xA125()
end
function _0x5C22.sweepClones(_0x532F)
if not _0x532F.root or not _0x532F.root.Parent then return end
for _0x12C0, _0xA5C6 in ipairs(_0xCB2F()) do
local _0xC6EE, _0x5CC1 = pcall(function() return _0xA5C6:GetChildren() end)
if _0xC6EE and type(_0x5CC1) ==string.char(116,97,98,108,101)then
for _0x12C0, _0xE98D in ipairs(_0x5CC1) do
if _0xE98D ~= _0x532F.root and _0xE98D:IsA(string.char(83,99,114,101,101,110,71,117,105)) and _0xE98D:GetAttribute(_0x4753) then
local _0xF59A
for _0x12C0, grandChild in ipairs(_0xE98D:GetChildren()) do
if grandChild.Name == _0xE4F9 and grandChild:IsA(string.char(79,98,106,101,99,116,86,97,108,117,101)) then
_0xF59A = grandChild
break
end
end
local _0xEA8B = true
if _0xF59A and _0xF59A.Value == _0xE98D then
_0xEA8B = false
end
if _0xEA8B then
local _0x2820 = pcall(function() _0xE98D:Destroy() end)
if _0x2820 and _0x532F.onCloneDetected then
_0x532F.onCloneDetected(_0xE98D)
end
end
end
end
end
end
end
function _0x5C22.verify(_0x532F)
if _0x532F.destroyed or _0x532F.retired then return false end
local _0xE136 = _0xA344[_0x42F7]
if _0xE136 == nil or _0xE136.token ~= _0x532F.token then
_0x5C22.retire(_0x532F)
return false
end
local _0x6379 = _0x532F.root
if not _0x6379 or not _0x6379.Parent then
_0x5C22.retire(_0x532F)
return false
end
if _0x6379:GetAttribute(_0x4753) ~= _0x532F.token or _0x6379:GetAttribute(_0xF880) ~= _0x532F.integrity then
_0x5C22.retire(_0x532F)
return false
end
return true
end
function _0x5C22.startLoops(_0x532F)
task.spawn(function()
while not _0x532F.destroyed and not _0x532F.retired do
task.wait(2)
if _0x532F.destroyed or _0x532F.retired then return end
pcall(_0x5C22.sweepClones, _0x532F)
end
end)
task.spawn(function()
while not _0x532F.destroyed and not _0x532F.retired do
task.wait(3)
if _0x532F.destroyed or _0x532F.retired then return end
pcall(_0x5C22.verify, _0x532F)
end
end)
end
local function _0x2617(_0x68B9)
local _0x037B = {}
return setmetatable(_0x037B, {
__index = function(_0x12C0, _0xBCB1)
if _0xBCB1 ==string.char(73,115,76,111,99,107,101,100)then
return function() return true end
end
if _0xBCB1 ==string.char(76,111,99,107,82,101,97,115,111,110)then
return function()
if #_0x9021.LockReason > 0 then return _0x9021.LockReason end
returnstring.char(65,32,110,101,119,101,114,32,105,110,115,116,97,110,99,101,32,105,115,32,97,99,116,105,118,101)end
end
return function() return nil end
end,
__newindex = function() end,
__metatable = false,
__tostring = function() return _0x68B9 ..string.char(32,40,108,111,99,107,101,100,41)end,
})
end
local function _0x741C(_0x532F, _0xA1E2, _0x6B18)
local _0xB4BC = {}
return setmetatable(_0xB4BC, {
__index = function(_0x12C0, _0xBCB1)
local _0x5368 = _0xA1E2[_0xBCB1]
if _0x5368 == nil then return nil end
return function(_0x12C0, ...)
if _0x532F.locked or _0x532F.destroyed then
if _0xBCB1 ==string.char(73,115,76,111,99,107,101,100)then return true end
return nil
end
return _0x5368(_0x532F, ...)
end
end,
__newindex = function() end,
__metatable = false,
__tostring = function() return _0x6B18 end,
})
end
local function _0xEE47(_0xF773)
local _0xA1E2 = {}
_0xA1E2.AddSection = function(_0x12C0, _0x2393, subtitle, _0x40D8, _0x2B02) return _0x6E8B.section(_0xF773, _0x2393, subtitle, _0x40D8, _0x2B02) end
_0xA1E2.AddParagraph = function(_0x12C0, _0xDC71, _0x2B02) return _0x6E8B.paragraph(_0xF773, _0xDC71, _0x2B02) end
_0xA1E2.AddDivider = function(_0x12C0, _0x2B02) return _0x6E8B.divider(_0xF773, _0x2B02) end
_0xA1E2.AddButton = function(_0x12C0, _0xF6A6) return _0x6E8B.button(_0xF773, _0xF6A6) end
_0xA1E2.AddToggle = function(_0x12C0, _0xF6A6) return _0x6E8B.toggle(_0xF773, _0xF6A6) end
_0xA1E2.AddSlider = function(_0x12C0, _0xF6A6) return _0x6E8B.slider(_0xF773, _0xF6A6) end
_0xA1E2.AddDropdown = function(_0x12C0, _0xF6A6) return _0x6E8B.dropdown(_0xF773, _0xF6A6) end
_0xA1E2.AddInput = function(_0x12C0, _0xF6A6) return _0x6E8B.input(_0xF773, _0xF6A6) end
_0xA1E2.AddKeybind = function(_0x12C0, _0xF6A6) return _0x6E8B.keybind(_0xF773, _0xF6A6) end
_0xA1E2.AddSliderInput = function(_0x12C0, _0xF6A6) return _0x6E8B.sliderInput(_0xF773, _0xF6A6) end
_0xA1E2.AddNumberField = function(_0x12C0, _0xF6A6) return _0x6E8B.numberField(_0xF773, _0xF6A6) end
_0xA1E2.AddSegmented = function(_0x12C0, _0xF6A6) return _0x6E8B.segmented(_0xF773, _0xF6A6) end
_0xA1E2.AddChips = function(_0x12C0, _0xF6A6) return _0x6E8B.chips(_0xF773, _0xF6A6) end
_0xA1E2.AddNote = function(_0x12C0, _0xF6A6) return _0x6E8B.note(_0xF773, _0xF6A6) end
_0xA1E2.AddConfigManager = function(_0x12C0, _0xF6A6) return _0x6E8B.configManager(_0xF773, _0xF773.state) end
_0xA1E2.AddInfoGrid = function(_0x12C0, _0xF6A6) return _0x6E8B.infoGrid(_0xF773, _0xF6A6) end
_0xA1E2.AddEmptyState = function(_0x12C0, _0xF6A6) return _0x6E8B.emptyState(_0xF773, _0xF6A6) end
_0xA1E2.Select = function() _0x6E8B.selectTab(_0xF773.state, _0xF773) end
_0xA1E2.Name = function() return _0xF773.name end
_0xA1E2.IsLocked = function() return _0xF773.state.locked == true end
return _0x741C(_0xF773.state, _0xA1E2,string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,84,97,98))
end
local function _0x972D(_0x532F)
local _0xA1E2 = {}
_0xA1E2.CreateTab = function(_0x12C0, _0xF6A6)
local _0xF773 = _0x6E8B.addTab(_0x532F, _0xF6A6)
return _0xEE47(_0xF773)
end
_0xA1E2.Notify = function(_0x12C0, _0xF6A6) return _0x6E8B.notify(_0x532F, _0xF6A6) end
_0xA1E2.SelectTab = function(_0x12C0, _0x68B9) _0x6E8B.selectTab(_0x532F, _0x68B9) end
_0xA1E2.SetVisible = function(_0x12C0, _0x98BD) _0x6E8B.setVisible(_0x532F, _0x98BD == true) end
_0xA1E2.Toggle = function() _0x6E8B.setVisible(_0x532F, not _0x532F.visible) end
_0xA1E2.GetFlag = function(_0x12C0, _0x68B9)
local _0xF773 = _0x532F.flags[_0x68B9]
if not _0xF773 then return nil end
return _0xF773.value
end
_0xA1E2.SetFlag = function(_0x12C0, _0x68B9, _0xD352)
local _0xF773 = _0x532F.flags[_0x68B9]
if _0xF773 then _0x6E8B.commit(_0x532F, _0xF773, _0xD352, false) end
end
_0xA1E2.GetFlags = function()
local _0xE785 = {}
for _0x68B9, _0xF773 in pairs(_0x532F.flags) do
_0xE785[_0x68B9] = _0xF773.value
end
return _0xE785
end
_0xA1E2.SaveConfig = function(_0x12C0, _0x68B9) return _0xD115.Save(_0x532F, _0x68B9 or _0x532F.configName orstring.char(100,101,102,97,117,108,116)) end
_0xA1E2.LoadConfig = function(_0x12C0, _0x68B9) return _0xD115.Load(_0x532F, _0x68B9 or _0x532F.configName orstring.char(100,101,102,97,117,108,116)) end
_0xA1E2.ListConfigs = function() return _0xD115.List(_0x532F) end
_0xA1E2.DeleteConfig = function(_0x12C0, _0x68B9) return _0xD115.Delete(_0x532F, _0x68B9) end
_0xA1E2.RenameConfig = function(_0x12C0, oldName, newName) return _0xD115.Rename(_0x532F, oldName, newName) end
_0xA1E2.SetAutoSave = function(_0x12C0, _0xB935) _0xD115.SetAutoSave(_0x532F, _0xB935) end
_0xA1E2.Flush = function() return _0xD115.Save(_0x532F, _0x532F.configName orstring.char(100,101,102,97,117,108,116)) end
_0xA1E2.GetBounds = function() return _0x532F.width or 736, _0x532F.height or 552 end
_0xA1E2.SetAccent = function(_0x12C0, _0x68B9) return _0xD615.SetAccent(_0x68B9) end
_0xA1E2.Destroy = function() _0x6E8B.destroy(_0x532F) end
_0xA1E2.IsLocked = function() return _0x532F.locked == true or _0x532F.destroyed == true end
_0xA1E2.LockReason = function() return _0x532F.lockReason end
_0xA1E2.Tag = function() return _0x532F.token end
return _0x741C(_0x532F, _0xA1E2,string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
_0x7F8E = {}
local function _0xBBE6(_0xF932)
local _0xCA29 =string.char(91).. _0x9021.Name ..string.char(93,32).. tostring(_0xF932)
local _0xC6EE = pcall(function() warn(_0xCA29) end)
if not _0xC6EE then pcall(function() print(_0xCA29) end) end
end
local _0x8FDE = {}
local _0xCA3F = nil
function _0x8FDE.Detect()
if _0xCA3F then return _0xCA3F end
local _0x0691, _0xAA09, _0xBBD9, _0xE795 = false, false, false, false
pcall(function() _0x0691 = _0x4908.KeyboardEnabled == true end)
pcall(function() _0xAA09 = _0x4908.TouchEnabled == true end)
pcall(function() _0xBBD9 = _0x4908.MouseEnabled == true end)
pcall(function() _0xE795 = _0x4908.GamepadEnabled == true end)
local _0xBEFB =string.char(117,110,107,110,111,119,110)local _0x4F92 =string.char(208,154,208,187,208,176,208,178,208,184,208,176,209,130,209,131,209,128,208,176,32,208,189,208,181,32,208,189,208,176,208,185,208,180,208,181,208,189,208,176,32,226,128,148,32,209,141,209,130,208,190,32,208,189,208,181,32,208,159,208,154)if _0x0691 then
_0xBEFB =string.char(112,99)_0x4F92 =""elseif _0xAA09 then
_0xBEFB =string.char(109,111,98,105,108,101)_0x4F92 =string.char(208,156,208,190,208,177,208,184,208,187,209,140,208,189,208,190,208,181,32,209,131,209,129,209,130,209,128,208,190,208,185,209,129,209,130,208,178,208,190,58,32,208,176,208,180,208,176,208,191,209,130,208,176,209,134,208,184,208,184,32,208,189,208,181,209,130,44,32,209,133,208,176,208,177,32,209,129,208,190,208,177,209,128,208,176,208,189,32,208,191,208,190,208,180,32,208,186,208,187,208,176,208,178,208,184,208,176,209,130,209,131,209,128,209,131,32,208,184,32,208,188,209,139,209,136,209,140)elseif _0xE795 then
_0xBEFB =string.char(99,111,110,115,111,108,101)_0x4F92 =string.char(208,147,208,181,208,185,208,188,208,191,208,176,208,180,58,32,208,176,208,180,208,176,208,191,209,130,208,176,209,134,208,184,208,184,32,208,189,208,181,209,130,44,32,209,133,208,176,208,177,32,209,129,208,190,208,177,209,128,208,176,208,189,32,208,191,208,190,208,180,32,208,186,208,187,208,176,208,178,208,184,208,176,209,130,209,131,209,128,209,131,32,208,184,32,208,188,209,139,209,136,209,140)end
_0xCA3F = {
_0xBEFB = _0xBEFB,
allowed = _0xBEFB ==string.char(112,99),
_0x4F92 = _0x4F92,
_0x0691 = _0x0691,
_0xAA09 = _0xAA09,
_0xBBD9 = _0xBBD9,
_0xE795 = _0xE795,
}
return _0xCA3F
end
function _0x8FDE.Reset()
_0xCA3F = nil
return _0x8FDE.Detect()
end
local function _0x1A94(_0x2434)
pcall(function()
local _0x5CAB = _0xCFBE()
if not _0x5CAB then return end
local _0x7EAA = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x7EAA.Name =string.char(84,83,68,101,118,105,99,101,78,111,116,105,99,101)_0x7EAA.ResetOnSpawn = false
_0x7EAA.IgnoreGuiInset = true
_0x7EAA.DisplayOrder = 20000
_0x7EAA.Parent = _0x5CAB
local _0x0C17 = _0x8E32.frame(_0x7EAA, {
Name =string.char(67,97,114,100),
Color = _0xD615.Color.Surface,
Size = UDim2.fromOffset(400, 120),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -18, 0, 18),
Radius = _0xD615.Radius.lg,
ZIndex = 5,
})
_0x8E32.stroke(_0x0C17, _0xD615.Color.Danger, 1, 0.25)
_0x8E32.text(_0x0C17, {
Text = _0x9021.Name ..string.char(32,226,128,148,32,209,130,208,190,208,187,209,140,208,186,208,190,32,208,159,208,154),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -28, 0, 18),
Position = UDim2.fromOffset(14, 12),
ZIndex = 6,
})
_0x8E32.text(_0x0C17, {
Text = tostring(_0x2434.reason orstring.char(208,163,209,129,209,130,209,128,208,190,208,185,209,129,209,130,208,178,208,190,32,208,189,208,181,32,208,191,208,190,208,180,208,180,208,181,209,128,208,182,208,184,208,178,208,176,208,181,209,130,209,129,209,143)),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, -28, 0, 70),
Position = UDim2.fromOffset(14, 34),
ZIndex = 6,
})
task.delay(12, function()
pcall(function() _0x7EAA:Destroy() end)
end)
end)
end
local function _0xD1E4(_0xF932)
pcall(function()
local _0x5CAB = _0xCFBE()
if not _0x5CAB then return end
local _0x7EAA = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x7EAA.Name =string.char(84,83,83,116,97,114,116,117,112,69,114,114,111,114)_0x7EAA.ResetOnSpawn = false
_0x7EAA.IgnoreGuiInset = true
_0x7EAA.DisplayOrder = 20000
_0x7EAA.Parent = _0x5CAB
local _0x0C17 = _0x8E32.frame(_0x7EAA, {
Name =string.char(67,97,114,100),
Color = _0xD615.Color.Surface,
Size = UDim2.fromOffset(380, 112),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -18, 0, 18),
Radius = _0xD615.Radius.lg,
ZIndex = 5,
})
_0x8E32.stroke(_0x0C17, _0xD615.Color.Danger, 1, 0.25)
_0x8E32.text(_0x0C17, {
Text = _0x9021.Name ..string.char(32,100,105,100,32,110,111,116,32,115,116,97,114,116),
Font = _0xD615.Font.bold,
TextSize = _0xD615.Text.body,
Color = _0xD615.Color.Text,
UiSize = UDim2.new(1, -28, 0, 18),
Position = UDim2.fromOffset(14, 12),
ZIndex = 6,
})
_0x8E32.text(_0x0C17, {
Text = tostring(_0xF932),
Font = _0xD615.Font.regular,
TextSize = _0xD615.Text.caption,
Color = _0xD615.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, -28, 0, 62),
Position = UDim2.fromOffset(14, 34),
ZIndex = 6,
})
end)
end
_0x7F8E.Name = _0x9021.Name
_0x7F8E.Codename = _0x9021.Codename
_0x7F8E.Version = _0x9021.Version
_0x7F8E.Build = _0x9021.Build
_0x7F8E.Locked = false
_0x7F8E.LockReason =""_0x7F8E.Theme = _0xD615
_0x7F8E.Loading = {
Add = function(_0x1186, _0x52EC) return Boot.add(_0x1186, _0x52EC) end,
AddHttp = function(_0x1186, _0x52EC) return Boot.addHttp(_0x1186, _0x52EC) end,
Clear = function()
Boot.reset()
return true
end,
Skip = function()
if _0x7F8E.ActiveState then Boot.skip(_0x7F8E.ActiveState) end
return true
end,
SetEnabled = function(_0x1186, _0x52EC)
local _0xD352 = _0x52EC
if _0xD352 == nil then _0xD352 = _0x1186 end
Boot.enabled = _0xD352 ~= false
return Boot.enabled
end,
SetMinDuration = function(_0x1186, _0x52EC)
local _0xD352 = tonumber(_0x52EC or _0x1186)
if _0xD352 then Boot.minDuration = math.max(0, _0xD352) end
return Boot.minDuration
end,
SetTimeout = function(_0x1186, _0x52EC)
local _0xD352 = tonumber(_0x52EC or _0x1186)
if _0xD352 then Boot.defaultTimeout = math.max(0, _0xD352) end
return Boot.defaultTimeout
end,
IsRunning = function()
return _0x7F8E.ActiveState ~= nil and _0x7F8E.ActiveState.bootPending == true
end,
Tasks = function()
local _0x3404 = {}
for _0x8936, _0xD9D8 in ipairs(Boot.tasks) do
_0x3404[_0x8936] = _0xD9D8.Name or (string.char(116,97,115,107,32).. _0x8936)
end
return _0x3404
end,
}
function _0x7F8E:CreateWindow(_0xF6A6)
local _0x8BF9 = _0xF6A6 or {}
local _0x2434 = _0x8FDE.Detect()
_0x7F8E.DeviceInfo = _0x2434
if not _0x2434.allowed then
if not _0x7F8E.DeviceRefused then
_0x7F8E.DeviceRefused = true
_0x7F8E.DeviceReason = _0x2434.reason
_0x1A94(_0x2434)
_0xBBE6(string.char(114,101,102,117,115,101,100,58,32).. tostring(_0x2434.reason))
end
_0x7F8E.Locked = true
_0x7F8E.LockReason = _0x2434.reason
return _0x2617(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
if _0x7F8E.Locked then
return _0x2617(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
if _0x7F8E.ActiveState and not _0x7F8E.ActiveState.destroyed then
pcall(function() _0x6E8B.destroy(_0x7F8E.ActiveState) end)
end
local _0x532F: { [string]: any } = {
_0xF6A6 = _0x8BF9,
_0x1373 = _0x8E32.guid(),
_0x2976 = _0x8BF9.Width or 736,
_0xAB26 = _0x8BF9.Height or 552,
_0xA151 = {},
_0x8936 = {},
_0x0F2E = {},
toasts = {},
jan = _0x6FF0.new(),
autoSave = _0x8BF9.AutoSave ~= false,
autoSaveDelay = 1.5,
configName = _0x8BF9.ConfigName orstring.char(100,101,102,97,117,108,116),
_0x98BD = true,
destroyed = false,
locked = false,
restX = 0.5,
restY = 0.5,
}
_0x532F.integrity = _0x2D41(_0x532F)
local _0x4826, _0x4F92 = _0x5C22.claim(_0x532F)
if _0x4826 ~=string.char(112,114,105,109,97,114,121)then
_0x7F8E.Locked = true
_0x7F8E.LockReason = _0x4F92
_0x9021.Locked = true
_0x9021.LockReason = _0x4F92
_0x532F.jan:Clean()
return _0x2617(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
_0x532F.onFlagChanged = function()
_0xD115.Queue(_0x532F)
end
_0x532F.onCloneDetected = function()
_0x6E8B.notify(_0x532F, {
Title =string.char(67,108,111,110,101,32,114,101,109,111,118,101,100),
Text =string.char(65,32,100,117,112,108,105,99,97,116,101,100,32,105,110,116,101,114,102,97,99,101,32,119,97,115,32,102,111,117,110,100,32,97,110,100,32,100,101,115,116,114,111,121,101,100,46),
Type =string.char(119,97,114,110,105,110,103),
Duration = 3,
})
end
_0x6E8B.buildWindow(_0x532F)
if _0x532F.attachFailed or not _0x532F.root or not _0x532F.shell then
_0xBBE6(string.char(110,111,32,71,85,73,32,99,111,110,116,97,105,110,101,114,32,97,99,99,101,112,116,101,100,32,116,104,101,32,105,110,116,101,114,102,97,99,101,44,32,112,97,115,115,32,103,101,116,104,117,105,32,111,114,32,67,111,114,101,71,117,105))
_0x532F.jan:Clean()
_0x7F8E.Locked = true
_0x7F8E.LockReason =string.char(78,111,32,71,85,73,32,99,111,110,116,97,105,110,101,114)_0x9021.Locked = true
_0x9021.LockReason = _0x7F8E.LockReason
_0xA344[_0x42F7] = nil
return _0x2617(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
_0x532F.toastHolder = _0x8E32.frame(_0x532F.shell, {
Name =string.char(84,111,97,115,116,115),
Color = _0xD615.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(288, 0),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 58),
ZIndex = 40,
})
_0x532F.toastHolder.AutomaticSize = Enum.AutomaticSize.Y
_0x8E32.list(_0x532F.toastHolder, Enum.FillDirection.Vertical, 8, Enum.HorizontalAlignment.Right)
_0x6E8B.setCursor(_0x532F, _0x7F8E.CursorEnabled ~= false)
_0x6E8B.setupToggleKey(_0x532F)
_0x2A08.install(_0x532F)
_0xD115.Runs()
if _0xD115.Exists(_0x532F.configName) then
pcall(function() _0xD115.Load(_0x532F, _0x532F.configName, true) end)
end
_0x5C22.startLoops(_0x532F)
_0x7F8E.ActiveState = _0x532F
_0x7F8E.ActiveWindow = _0x972D(_0x532F)
return _0x7F8E.ActiveWindow
end
function _0x7F8E:Notify(_0xF6A6)
if _0x7F8E.ActiveState then
return _0x6E8B.notify(_0x7F8E.ActiveState, _0xF6A6)
end
return nil
end
function _0x7F8E:Unload()
local _0x532F = _0x7F8E.ActiveState
if _0x532F then
_0x5C22.retire(_0x532F)
end
pcall(function() _0xBD3D.Restore(_0x532F) end)
pcall(function() _0x6E8B.destroy(_0x532F) end)
if _0xA344[_0x42F7] then
_0xA344[_0x42F7] = nil
end
_0x7F8E.ActiveState = nil
_0x7F8E.ActiveWindow = nil
_0x7F8E.Locked = true
return true
end_0x7F8E.Cursor = {
Hide = function(_0x68B9)
if type(_0x68B9) ~=string.char(115,116,114,105,110,103)or _0x68B9 ==""then return false end
_0xAB31[string.lower(_0x68B9)] = true
local _0x532F = _0x7F8E.ActiveState
if _0x532F then
_0x6E8B.scanGameCrosshair(_0x532F)
_0x6E8B.muteGameCrosshair(_0x532F)
end
return true
end,
Names = function()
local _0x3404 = {}
for _0x68B9 in pairs(_0xAB31) do table.insert(_0x3404, _0x68B9) end
table.sort(_0x3404)
return _0x3404
end,
HidePath = function(_0x27CF)
if not _0xC1EF(_0x27CF) then return false end
local _0x532F = _0x7F8E.ActiveState
if _0x532F then
_0x6E8B.scanGameCrosshair(_0x532F)
_0x6E8B.muteGameCrosshair(_0x532F)
end
return true
end,
Paths = function()
local _0x3404 = {}
for _0x12C0, _0x27CF in ipairs(_0xC20E) do table.insert(_0x3404, _0x27CF) end
table.sort(_0x3404)
return _0x3404
end,
Hidden = function()
local _0x532F = _0x7F8E.ActiveState
local _0x3404 = {}
if not _0x532F then return _0x3404 end
for _0x12C0, _0x0F44 in ipairs(_0x532F.crosshairList or {}) do
local _0xC6EE, _0x27CF = pcall(function() return _0x0F44:GetFullName() end)
if not _0xC6EE or type(_0x27CF) ~=string.char(115,116,114,105,110,103)then
_0xC6EE, _0x27CF = pcall(function() return _0x0F44.Name end)
end
if _0xC6EE and type(_0x27CF) ==string.char(115,116,114,105,110,103)then table.insert(_0x3404, _0x27CF) end
end
table.sort(_0x3404)
return _0x3404
end,
Forget = function()
local _0x532F = _0x7F8E.ActiveState
if not _0x532F then return false end
_0x6E8B.restoreGameCrosshair(_0x532F)
return true
end,
}
_0x7F8E.Device = {
Kind = function()
return _0x8FDE.Detect().kind
end,
Allowed = function()
return _0x8FDE.Detect().allowed
end,
Reason = function()
return _0x8FDE.Detect().reason
end,
Info = function()
local _0x2434 = _0x8FDE.Detect()
return {
_0xBEFB = _0x2434.kind,
allowed = _0x2434.allowed,
_0x4F92 = _0x2434.reason,
_0x0691 = _0x2434.keyboard,
_0xAA09 = _0x2434.touch,
_0xBBD9 = _0x2434.mouse,
_0xE795 = _0x2434.gamepad,
}
end,
Refresh = function()
return _0x8FDE.Reset()
end,
}
_0x7F8E.Optimize = {
Run = function()
return Optimize.Run(_0x7F8E.ActiveState)
end,
Restore = function()
return Optimize.Restore(_0x7F8E.ActiveState)
end,
State = function()
return Optimize.State()
end,
}
_0x7F8E.Shake = {
Off = function(_0xB935)
local _0x532F = _0x7F8E.ActiveState
return _0xBD3D.Off(_0xB935 ~= false, _0x532F)
end,
IsOff = function()
return _0xBD3D.IsOff()
end,
Restore = function()
return _0xBD3D.Restore(_0x7F8E.ActiveState)
end,
State = function()
return _0xBD3D.State()
end,
}
_0x7F8E.Config = {
Save = function(_0x68B9)
if not _0x7F8E.ActiveState then return false,string.char(78,111,32,119,105,110,100,111,119,46)end
return _0xD115.Save(_0x7F8E.ActiveState, _0x68B9)
end,
Load = function(_0x68B9)
if not _0x7F8E.ActiveState then return false,string.char(78,111,32,119,105,110,100,111,119,46)end
return _0xD115.Load(_0x7F8E.ActiveState, _0x68B9)
end,
List = function()
if not _0x7F8E.ActiveState then return {} end
return _0xD115.List(_0x7F8E.ActiveState)
end,
Delete = function(_0x68B9)
if not _0x7F8E.ActiveState then return false end
return _0xD115.Delete(_0x7F8E.ActiveState, _0x68B9)
end,
Rename = function(oldName, newName)
if not _0x7F8E.ActiveState then return false,string.char(78,111,32,119,105,110,100,111,119,46)end
return _0xD115.Rename(_0x7F8E.ActiveState, oldName, newName)
end,
SetAutoSave = function(_0xB935)
if not _0x7F8E.ActiveState then return end
_0xD115.SetAutoSave(_0x7F8E.ActiveState, _0xB935)
end,
Reset = function()
if not _0x7F8E.ActiveState then return end
_0xD115.Reset(_0x7F8E.ActiveState)
end,
Path = function() return _0xD115.Path() end,
Exists = function(_0x68B9) return _0xD115.Exists(_0x68B9) end,
}
function _0x7F8E.Showcase(_0xF6A6)
local _0x8BF9 = _0xF6A6 or {}
_0x8BF9.Title = _0x8BF9.Title or _0x9021.Name
_0x8BF9.Subtitle = _0x8BF9.Subtitle orstring.char(67,111,109,112,108,101,116,101,32,83,104,111,119,99,97,115,101)_0x8BF9.ConfigName = _0x8BF9.ConfigName orstring.char(100,101,102,97,117,108,116)return _0x7F8E:CreateWindow(_0x8BF9)
end
local function _0x6E82()
local _0xC6EE, _0xD352 = pcall(function() return _0xA344.ui_autostart end)
return _0xC6EE and _0xD352 == false
end
if not _0x6E82() then
task.defer(function()
local _0xC6EE, _0xE94D = pcall(_0x7F8E.Showcase)
if _0xC6EE then return end
_0x7F8E.Locked = true
_0x7F8E.LockReason = tostring(_0xE94D)
_0x9021.Locked = true
_0x9021.LockReason = _0x7F8E.LockReason
_0xA344[_0x42F7] = nil
_0xBBE6(string.char(115,116,97,114,116,117,112,32,102,97,105,108,101,100,58,32).. tostring(_0xE94D))
_0xD1E4(_0xE94D)
end)
endreturn _0x7F8E