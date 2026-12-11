local _0xD23A = game:GetService(string.char(80,108,97,121,101,114,115))
local _0xFFA0 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0x21FC = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x3440 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0x616F = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x09AC = game:GetService(string.char(84,101,120,116,83,101,114,118,105,99,101))
local _0x1812 = game:GetService(string.char(76,111,99,97,108,105,122,97,116,105,111,110,83,101,114,118,105,99,101))
local _0xCE67 = game:GetService(string.char(76,105,103,104,116,105,110,103))
local _0x2C6B = _0xD23A.LocalPlayer
local function _0xE1A9()
if _0x2C6B and _0x2C6B.Parent then return _0x2C6B end
_0x2C6B = _0xD23A.LocalPlayer
return _0x2C6B
end
local function _0xA691()
local _0xFDF3 = _0xE1A9()
if not _0xFDF3 then return nil end
return _0xFDF3:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
end
local _0xEACC = {
Name =string.char(84,111,116,116,97,108,121,32,83,116,117,100,105,111),
Codename =string.char(84,111,116,97,108,108,121,103,117,105),
Version =string.char(51,46,56,46,55),
Build =string.char(50,48,50,54,46,49,50,46,49,48),
Locked = false,
LockReason ="",
}
local _0x94FA, _0xEBF2, _0x6A1A, _0xB5EC, _0x0B7F, _0xF3B6, _0x9CE8, _0xFD36
local _0x527A: any
local _0x1FD5 = rawget(_G,string.char(98,105,116,51,50))
local function _0xF464(_0x29DF, _0xD6DD)
if _0x1FD5 then return _0x1FD5.bxor(_0x29DF, _0xD6DD) end
local _0xA289, _0xB26F = 0, 1
while _0x29DF > 0 or _0xD6DD > 0 do
local _0xFBB9, _0x8CA0 = _0x29DF % 2, _0xD6DD % 2
if _0xFBB9 ~= _0x8CA0 then _0xA289 = _0xA289 + _0xB26F end
_0x29DF = math.floor(_0x29DF / 2)
_0xD6DD = math.floor(_0xD6DD / 2)
_0xB26F = _0xB26F * 2
end
return _0xA289
end
local function _0xFF7B(arr, _0xAFCE)
local _0xD0AC = {}
for i = 1, #arr do
_0xD0AC[i] = string.char(_0xF464(arr[i], (_0xAFCE + i * 37) % 256))
end
return table.concat(_0xD0AC)
end
local _0x7A4C = _0xFF7B({167,66,48,80,189,208,137,207,70,124,9,208,214,235,198}, 211)
local _0xE5F0 = _0xFF7B({18,170,156,209,60,83,8,76,197,241}, 84)
local _0xF270 = _0xFF7B({173,208,82,1,52,77,199,153,222,113,87}, 158)
local _0xD616 = _0xFF7B({37,85,211,134,225,158,16,26,91,233,215}, 29)
local _0x2259 = {}
function _0x2259.guid()
local _0x3553, _0xDF5E = pcall(function() return _0x616F:GenerateGUID(false) end)
if _0x3553 and type(_0xDF5E) ==string.char(115,116,114,105,110,103)then
return (string.gsub(_0xDF5E,string.char(37,45),""))
end
return string.format(string.char(37,48,56,120,37,48,56,120), math.random(0, 2 ^ 31 - 1), math.random(0, 2 ^ 31 - 1))
end
function _0x2259.clamp(_0xDF5E, lo, hi)
if hi < lo then return lo end
return math.clamp(_0xDF5E, lo, hi)
end
function _0x2259.decimals(_0xA6EC)
local _0x5C68, _0x4911 = 0, _0xA6EC or 1
while _0x5C68 < 6 and math.abs(_0x4911 - math.floor(_0x4911 + 0.5)) > 1e-9 do
_0x4911 = _0x4911 * 10
_0x5C68 = _0x5C68 + 1
end
return _0x5C68
end
function _0x2259.snap(_0xDF5E, _0xA6EC)
if not _0xA6EC or _0xA6EC <= 0 then return _0xDF5E end
local _0x5C68 = _0x2259.decimals(_0xA6EC)
local _0x5BCE = 10 ^ _0x5C68
return math.floor(_0xDF5E * _0x5BCE / (_0xA6EC * _0x5BCE) + 0.5) * _0xA6EC
end
function _0x2259.roundDisplay(_0xDF5E, _0xA6EC)
local _0x5C68 = _0x2259.decimals(_0xA6EC or 1)
if _0x5C68 == 0 then
return tostring(math.floor(_0xDF5E + 0.5))
end
return string.format(string.char(37,46).. _0x5C68 ..string.char(102), _0xDF5E)
end
function _0x2259.tween(inst, _0xDB08, _0x146F, style, _0xBDE3, onComplete)
local _0xFA41 = TweenInfo.new(
_0x146F or 0.22,
style or Enum.EasingStyle.Quint,
_0xBDE3 or Enum.EasingDirection.Out
)
local _0x5419 = _0xFFA0:Create(inst, _0xFA41, _0xDB08)
if onComplete then
_0x5419.Completed:Connect(function(_0xA3CE)
if _0xA3CE == Enum.PlaybackState.Completed then onComplete() end
end)
end
_0x5419:Play()
return _0x5419
end
function _0x2259.corner(_0x8BDF, _0xBCC5)
local _0x9E8F = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x9E8F.CornerRadius = UDim.new(0, _0xBCC5)
_0x9E8F.Parent = _0x8BDF
return _0x9E8F
end
function _0x2259.stroke(_0x8BDF, _0x015B, _0x85C6, transparency)
local _0x81CC = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x81CC.Color = _0x015B
_0x81CC.Thickness = _0x85C6 or 1
_0x81CC.Transparency = transparency or 0
_0x81CC.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x81CC.Parent = _0x8BDF
return _0x81CC
end
function _0x2259.pad(_0x8BDF, _0xDE8C, _0xB527, right, _0x5D9F)
local _0x6B29 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0x6B29.PaddingLeft = UDim.new(0, _0xDE8C or 0)
_0x6B29.PaddingTop = UDim.new(0, _0xB527 or 0)
_0x6B29.PaddingRight = UDim.new(0, right or _0xDE8C or 0)
_0x6B29.PaddingBottom = UDim.new(0, _0x5D9F or _0xB527 or 0)
_0x6B29.Parent = _0x8BDF
return _0x6B29
end
function _0x2259.list(_0x8BDF, _0xBDE3, _0x6B29, alignment)
local _0x6526 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x6526.FillDirection = _0xBDE3 or Enum.FillDirection.Vertical
_0x6526.Padding = UDim.new(0, _0x6B29 or 0)
_0x6526.SortOrder = Enum.SortOrder.LayoutOrder
_0x6526.HorizontalAlignment = alignment or Enum.HorizontalAlignment.Left
_0x6526.Parent = _0x8BDF
return _0x6526
end
function _0x2259.onClick(_0x68C8, _0xDE1E)
local _0xE3A8 = _0x68C8:IsA(string.char(71,117,105,66,117,116,116,111,110))
if _0xE3A8 then
return _0x68C8.MouseButton1Click:Connect(_0xDE1E)
end
local _0x4FF0
_0x4FF0 = _0x68C8.InputBegan:Connect(function(input)
local _0x5FB5 = input.UserInputType
if _0x5FB5 == Enum.UserInputType.MouseButton1 or _0x5FB5 == Enum.UserInputType.Touch then
_0xDE1E(input)
end
end)
return _0x4FF0
end
function _0x2259.frame(_0x8BDF, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x385F = Instance.new(string.char(70,114,97,109,101))
_0x385F.Name = _0xAF26.Name orstring.char(70,114,97,109,101)_0x385F.BackgroundColor3 = _0xAF26.Color or _0x94FA.Color.Surface
_0x385F.BackgroundTransparency = _0xAF26.Transparency or 0
_0x385F.BorderSizePixel = 0
_0x385F.Size = _0xAF26.Size or UDim2.new(1, 0, 0, 32)
_0x385F.Position = _0xAF26.Position or UDim2.new()
_0x385F.AnchorPoint = _0xAF26.Anchor or Vector2.new()
_0x385F.ZIndex = _0xAF26.ZIndex or 1
_0x385F.ClipsDescendants = _0xAF26.Clip or false
_0x385F.Visible = _0xAF26.Visible ~= false
_0x385F.Parent = _0x8BDF
if _0xAF26.Radius then _0x2259.corner(_0x385F, _0xAF26.Radius) end
if _0xAF26.Stroke then
_0x2259.stroke(_0x385F, _0xAF26.Stroke, _0xAF26.StrokeWidth or 1, _0xAF26.StrokeTransparency or 0)
end
return _0x385F
end
function _0x2259.text(_0x8BDF, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x38C5 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x38C5.Name = _0xAF26.Name orstring.char(76,97,98,101,108)_0x38C5.BackgroundTransparency = 1
_0x38C5.BorderSizePixel = 0
_0x38C5.Font = _0xAF26.Font or _0x94FA.Font.regular
_0x38C5.TextSize = _0xAF26.TextSize or _0x94FA.Text.body
_0x38C5.TextColor3 = _0xAF26.Color or _0x94FA.Color.Text
_0x38C5.TextXAlignment = _0xAF26.XAlign or Enum.TextXAlignment.Left
_0x38C5.TextYAlignment = _0xAF26.YAlign or Enum.TextYAlignment.Center
_0x38C5.TextWrapped = _0xAF26.Wrap or false
_0x38C5.TextTruncate = _0xAF26.Truncate or Enum.TextTruncate.AtEnd
_0x38C5.RichText = _0xAF26.Rich or false
_0x38C5.Size = _0xAF26.UiSize or UDim2.new(1, 0, 0, 18)
_0x38C5.Position = _0xAF26.Position or UDim2.new()
_0x38C5.AnchorPoint = _0xAF26.Anchor or Vector2.new()
_0x38C5.ZIndex = _0xAF26.ZIndex or 2
_0x38C5.Text = _0xAF26.Text or""_0x38C5.Parent = _0x8BDF
return _0x38C5
end
function _0x2259.image(_0x8BDF, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x11F8 = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x11F8.Name = _0xAF26.Name orstring.char(73,109,97,103,101)_0x11F8.BackgroundTransparency = 1
_0x11F8.BorderSizePixel = 0
_0x11F8.Image = _0xAF26.Image or""_0x11F8.ImageColor3 = _0xAF26.Color or _0x94FA.Color.Text
_0x11F8.ImageTransparency = _0xAF26.Transparency or 0
_0x11F8.ScaleType = _0xAF26.ScaleType or Enum.ScaleType.Fit
_0x11F8.Size = _0xAF26.UiSize or UDim2.fromOffset(16, 16)
_0x11F8.Position = _0xAF26.Position or UDim2.new()
_0x11F8.AnchorPoint = _0xAF26.Anchor or Vector2.new()
_0x11F8.ZIndex = _0xAF26.ZIndex or 2
_0x11F8.Parent = _0x8BDF
return _0x11F8
end
_0x94FA = {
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
Text = { caption = 12, small = 12, _0xD96A = 13, subtitle = 14, _0x4645 = 15, display = 19 },
Font = {
regular = Enum.Font.Gotham,
medium = Enum.Font.GothamMedium,
bold = Enum.Font.GothamBold,
black = Enum.Font.GothamBlack,
},
Motion = {
fast = 0.12,
_0x8ACA = 0.22,
slow = 0.34,
_0x60F4 = 0.26,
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
function _0x94FA.Bind(inst, prop)
local _0x5D5B: { [string]: any } = { inst = inst, prop = prop orstring.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51)}
table.insert(_0x94FA.Bindings, _0x5D5B)
return inst
end
function _0x94FA.SetAccent(_0x5ADB)
local _0x015B = _0x94FA.Accents[_0x5ADB]
if not _0x015B then return false end
_0x94FA.Accent = _0x5ADB
_0x94FA.Color.Accent = _0x015B
_0x94FA.Color.AccentHover = _0x015B:Lerp(_0x94FA.Color.White, 0.12)
local _0x47C1: { [number]: any } = {}
for _0x8CF3, binding in ipairs(_0x94FA.Bindings) do
if binding.inst and binding.inst.Parent then
table.insert(_0x47C1, binding)
_0x2259.tween(binding.inst, { [binding.prop] = _0x015B }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
end
end
_0x94FA.Bindings = _0x47C1
return true
end
_0xEBF2 = {}
local function _0x1A6B(_0xBC01, _0xFBB9, _0x8CA0, w, h, _0xBCC5, _0x015B, transparency)
local _0x385F = Instance.new(string.char(70,114,97,109,101))
_0x385F.BorderSizePixel = 0
_0x385F.BackgroundColor3 = _0x015B
_0x385F.BackgroundTransparency = transparency or 0
_0x385F.Position = UDim2.fromOffset(_0xFBB9, _0x8CA0)
_0x385F.Size = UDim2.fromOffset(w, h)
_0x385F.ZIndex = 3
_0x385F.Parent = _0xBC01
if _0xBCC5 and _0xBCC5 > 0 then _0x2259.corner(_0x385F, _0xBCC5) end
return _0x385F
end
local function _0xFF23(_0xBC01, _0xFBB9, _0x8CA0, size, _0x85C6, _0x015B, transparency)
local _0x385F = Instance.new(string.char(70,114,97,109,101))
_0x385F.BorderSizePixel = 0
_0x385F.BackgroundTransparency = 1
_0x385F.Position = UDim2.fromOffset(_0xFBB9, _0x8CA0)
_0x385F.Size = UDim2.fromOffset(size, size)
_0x385F.ZIndex = 3
_0x385F.Parent = _0xBC01
_0x2259.corner(_0x385F, size / 2)
local _0x81CC = _0x2259.stroke(_0x385F, _0x015B, _0x85C6, transparency or 0)
_0x81CC.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
return _0x385F
end
local function _0x2925(_0xBC01, _0xFBB9, _0x8CA0, length, _0x85C6, _0x6A7F, _0x015B, transparency)
local _0x385F = Instance.new(string.char(70,114,97,109,101))
_0x385F.BorderSizePixel = 0
_0x385F.BackgroundColor3 = _0x015B
_0x385F.BackgroundTransparency = transparency or 0
_0x385F.AnchorPoint = Vector2.new(0.5, 0.5)
_0x385F.Position = UDim2.fromOffset(_0xFBB9, _0x8CA0)
_0x385F.Size = UDim2.fromOffset(length, _0x85C6)
_0x385F.Rotation = _0x6A7F
_0x385F.ZIndex = 3
_0x385F.Parent = _0xBC01
_0x2259.corner(_0x385F, _0x85C6 / 2)
return _0x385F
end
local _0xE1CC = {}
local function _0x1CFB(v)
return math.floor(v + 0.5)
end
local function _0x15FF(v, _0x14E9)
local _0xDF5E = 2 * math.floor(v / 2)
if _0xDF5E < _0x14E9 then _0xDF5E = _0x14E9 end
if _0xDF5E % 2 == 1 then _0xDF5E = _0xDF5E + 1 end
return _0xDF5E
end
_0xE1CC.home = function(_0xBC01, s, c)
local _0x9143 = _0x15FF(s * 0.56, 6)
local _0xA580 = _0x15FF(s * 0.38, 6)
local _0x05E0 = math.max(1, s * 0.06)
local _0x4535 = _0x9143 + 2 * _0x05E0
local _0x81C6 = _0x4535 / 1.4142136
local _0x9D85 = _0x4535 / 2 + _0xA580
local _0x6F1B = (s - _0x9D85) / 2 + _0x4535 / 2
local _0xD96A = _0x1A6B(_0xBC01, (s - _0x9143) / 2, _0x6F1B, _0x9143, _0xA580, s * 0.06, c)
_0xD96A.Name =string.char(66,111,100,121)local _0x8968 = _0x1A6B(_0xBC01, 0, 0, _0x81C6, _0x81C6, s * 0.05, c)
_0x8968.Name =string.char(82,111,111,102)_0x8968.AnchorPoint = Vector2.new(0.5, 0.5)
_0x8968.Position = UDim2.fromOffset(s / 2, _0x6F1B)
_0x8968.Rotation = 45
local _0xD88B = _0x15FF(s * 0.16, 2)
local _0xFC83 = _0x15FF(s * 0.2, 2)
local _0xCE5E = _0x1A6B(_0xBC01, (s - _0xD88B) / 2, _0x6F1B + _0xA580 - _0xFC83, _0xD88B, _0xFC83, _0xD88B / 2, _0x94FA.Color.Canvas)
_0xCE5E.Name =string.char(68,111,111,114)end
_0xE1CC.sliders = function(_0xBC01, s, c)
local _0x73E5 = _0x15FF(s * 0.12, 2)
local _0x611B = _0x15FF(s * 0.72, 6)
local _0xDE8C = math.floor((s - _0x611B) / 2)
for i = 0, 2 do
local _0x8CA0 = _0x1CFB(s * 0.22 + i * (s - 2 * s * 0.22 - _0x73E5) / 2)
_0x1A6B(_0xBC01, _0xDE8C, _0x8CA0, _0x611B, _0x73E5, _0x73E5 / 2, c)
end
end
_0xE1CC.gear = function(_0xBC01, s, c)
_0xFF23(_0xBC01, s * 0.2, s * 0.2, s * 0.6, 2, c)
_0x1A6B(_0xBC01, s * 0.44, s * 0.44, s * 0.12, s * 0.12, s * 0.06, c)
for i = 0, 3 do
local _0x6A7F = i * 90 * math.pi / 180
local _0xA792 = s * 0.5 + math.cos(_0x6A7F) * s * 0.46 - s * 0.05
local _0x6D73 = s * 0.5 + math.sin(_0x6A7F) * s * 0.46 - s * 0.05
_0x1A6B(_0xBC01, _0xA792, _0x6D73, s * 0.1, s * 0.1, s * 0.05, c, 0.65)
end
end
_0xE1CC.grid = function(_0xBC01, s, c)
local _0x88A2 = s * 0.36
for _0x1B9B = 0, 1 do
for col = 0, 1 do
_0x1A6B(_0xBC01, s * 0.14 + col * (_0x88A2 + s * 0.14), s * 0.14 + _0x1B9B * (_0x88A2 + s * 0.14), _0x88A2, _0x88A2, s * 0.09, c, 0.18)
end
end
_0x1A6B(_0xBC01, s * 0.14, s * 0.14, _0x88A2, _0x88A2, s * 0.09, c)
end
_0xE1CC.layers = function(_0xBC01, s, c)
_0x1A6B(_0xBC01, s * 0.16, s * 0.18, s * 0.68, s * 0.14, s * 0.06, c)
_0x1A6B(_0xBC01, s * 0.16, s * 0.43, s * 0.68, s * 0.14, s * 0.06, c, 0.45)
_0x1A6B(_0xBC01, s * 0.16, s * 0.68, s * 0.68, s * 0.14, s * 0.06, c, 0.25)
end
_0xE1CC.shield = function(_0xBC01, s, c)
local _0x13C5 = _0x1A6B(_0xBC01, s * 0.2, s * 0.2, s * 0.6, s * 0.6, s * 0.14, c, 0.2)
_0x13C5.Rotation = 45
local _0xED81 = _0x1A6B(_0xBC01, s * 0.33, s * 0.33, s * 0.34, s * 0.34, s * 0.1, c)
_0xED81.Rotation = 45
end
_0xE1CC.sword = function(_0xBC01, s, c)
local _0xB60B = s / 2
local _0x3832 = math.max(2, _0x15FF(s * 0.15, 2))
local _0xEAB2 = (_0x3832 + 2) / 1.4142136
local _0x8E15 = _0xEAB2 * 0.7071068
local _0xA67F = math.max(1.5, _0x15FF(s * 0.1, 2))
local _0x8689 = _0x15FF(s * 0.54, 6)
local _0x36D2 = _0x15FF(s * 0.13, 2)
local _0x1E49 = math.max(2, _0x15FF(s * 0.11, 2))
local _0x4DC3 = _0x15FF(s * 0.56, 6)
local _0x9D85 = _0x8E15 + _0x4DC3 + _0xA67F + _0x36D2 + _0x1E49
local _0x40E0 = (s - _0x9D85) / 2 + _0x8E15
local _0xBFE1 = _0x1A6B(_0xBC01, 0, 0, _0xEAB2, _0xEAB2, _0xEAB2 * 0.2, c)
_0xBFE1.Name =string.char(84,105,112)_0xBFE1.AnchorPoint = Vector2.new(0.5, 0.5)
_0xBFE1.Position = UDim2.fromOffset(_0xB60B, _0x40E0)
_0xBFE1.Rotation = 45
local _0x75C7 = _0x1A6B(_0xBC01, _0xB60B - _0x3832 / 2, _0x40E0, _0x3832, _0x4DC3, _0x3832 / 2, c)
_0x75C7.Name =string.char(66,108,97,100,101)local _0x8572 = _0x40E0 + _0x4DC3
local _0xBD5C = _0x1A6B(_0xBC01, _0xB60B - _0x8689 / 2, _0x8572, _0x8689, _0xA67F, _0xA67F / 2, c)
_0xBD5C.Name =string.char(71,117,97,114,100)local _0xA11A = _0x1A6B(_0xBC01, _0xB60B - _0x3832 / 2 + 0.3, _0x8572 + _0xA67F, _0x3832 - 0.6, _0x36D2, 0.6, c, 0.5)
_0xA11A.Name =string.char(72,97,110,100,108,101)local _0xE563 = _0x1A6B(_0xBC01, _0xB60B - 2, _0x8572 + _0xA67F + _0x36D2, 4, _0x1E49, _0x1E49 / 2, c, 0.35)
_0xE563.Name =string.char(80,111,109,109,101,108)end
_0xE1CC.info = function(_0xBC01, s, c)
local _0x7790 = _0x15FF(s * 0.84, 8)
local _0x4368 = math.max(0, math.floor((s - _0x7790) / 2))
local _0x3048 = _0x94FA.Color.Canvas
_0x1A6B(_0xBC01, _0x4368, _0x4368, _0x7790, _0x7790, _0x7790 / 2, c)
local _0x611B = _0x15FF(s * 0.16, 2)
local _0x73E5 = _0x15FF(_0x7790 * 0.34, 2)
local _0xCB5E = math.max(1, _0x1CFB(s * 0.1))
local _0x9D85 = _0x73E5 + _0xCB5E + _0x611B
local _0x3D6E = _0x4368 + math.floor((_0x7790 - _0x611B) / 2)
local _0xB3AA = _0x4368 + math.floor((_0x7790 - _0x9D85) / 2)
_0x1A6B(_0xBC01, _0x3D6E, _0xB3AA, _0x611B, _0x73E5, _0x611B / 2, _0x3048)
_0x1A6B(_0xBC01, _0x3D6E, _0xB3AA + _0x73E5 + _0xCB5E, _0x611B, _0x611B, _0x611B / 2, _0x3048)
end
_0xE1CC.square = function(_0xBC01, s, c)
_0xFF23(_0xBC01, s * 0.16, s * 0.16, s * 0.68, 2, c)
end
_0xE1CC.run = function(_0xBC01, s, c)
local _0x7B11 = math.max(1, s * 0.11)
local _0xBD8B = _0x15FF(s * 0.3, 4)
_0xFF23(_0xBC01, (s - _0xBD8B) / 2, s * 0.03, _0xBD8B, _0x7B11, c)
_0x2925(_0xBC01, s * 0.5, s * 0.5, s * 0.34, _0x7B11, 90, c)
_0x2925(_0xBC01, s * 0.5, s * 0.68, s * 0.3, _0x7B11, 125, c)
_0x2925(_0xBC01, s * 0.5, s * 0.68, s * 0.3, _0x7B11, 55, c)
_0x2925(_0xBC01, s * 0.5, s * 0.38, s * 0.26, _0x7B11, 145, c)
_0x2925(_0xBC01, s * 0.5, s * 0.38, s * 0.26, _0x7B11, 35, c)
end
_0xE1CC.search = function(_0xBC01, s, c)
_0xFF23(_0xBC01, s * 0.14, s * 0.14, s * 0.5, 1.6, c)
_0x2925(_0xBC01, s * 0.74, s * 0.74, s * 0.26, s * 0.09, 45, c)
end
_0xE1CC.minimize = function(_0xBC01, s, c)
_0x1A6B(_0xBC01, s * 0.2, s * 0.46, s * 0.6, s * 0.09, s * 0.045, c)
end
_0xE1CC.close = function(_0xBC01, s, c)
_0x2925(_0xBC01, s * 0.5, s * 0.5, s * 0.66, s * 0.09, 45, c)
_0x2925(_0xBC01, s * 0.5, s * 0.5, s * 0.66, s * 0.09, -45, c)
end
_0xE1CC.send = function(_0xBC01, s, c)
_0x2925(_0xBC01, s * 0.52, s * 0.5, s * 0.6, s * 0.09, 0, c)
_0x2925(_0xBC01, s * 0.74, s * 0.42, s * 0.26, s * 0.09, 45, c)
_0x2925(_0xBC01, s * 0.74, s * 0.58, s * 0.26, s * 0.09, -45, c)
_0x1A6B(_0xBC01, s * 0.24, s * 0.32, s * 0.1, s * 0.36, s * 0.05, c, 0.6)
end
_0xE1CC.check = function(_0xBC01, s, c)
_0x2925(_0xBC01, s * 0.42, s * 0.54, s * 0.3, s * 0.09, 45, c)
_0x2925(_0xBC01, s * 0.6, s * 0.46, s * 0.44, s * 0.09, -45, c)
end
_0xE1CC.chevron = function(_0xBC01, s, c)
_0x2925(_0xBC01, s * 0.44, s * 0.42, s * 0.28, s * 0.08, 45, c)
_0x2925(_0xBC01, s * 0.44, s * 0.58, s * 0.28, s * 0.08, -45, c)
end
_0xE1CC.logo = function(_0xBC01, s, c)
local _0xDDAE = _0x1A6B(_0xBC01, s * 0.12, s * 0.12, s * 0.34, s * 0.34, s * 0.1, c)
_0xDDAE.Rotation = 45
local _0x7C76 = _0x1A6B(_0xBC01, s * 0.5, s * 0.28, s * 0.32, s * 0.32, s * 0.09, c, 0.35)
_0x7C76.Rotation = 45
local _0x0D46 = _0x1A6B(_0xBC01, s * 0.26, s * 0.54, s * 0.3, s * 0.3, s * 0.09, c, 0.6)
_0x0D46.Rotation = 45
end
function _0xEBF2.new(_0x8BDF, _0x5ADB, size, _0x015B, transparency)
local _0xBC01 = Instance.new(string.char(70,114,97,109,101))
_0xBC01.Name =string.char(73,99,111,110)_0xBC01.BackgroundTransparency = 1
_0xBC01.BorderSizePixel = 0
_0xBC01.Size = UDim2.fromOffset(size, size)
_0xBC01.ZIndex = 3
_0xBC01.Parent = _0x8BDF
local _0xFA33 = _0xE1CC[_0x5ADB] or _0xE1CC.square
_0xFA33(_0xBC01, size, _0x015B or _0x94FA.Color.Muted, transparency)
return _0xBC01
end
_0x6A1A = {}
local _0xD841 = {}
_0xD841.__index = _0xD841
function _0xD841.new()
return setmetatable({ _0x2B85 = {}, dead = false }, _0xD841)
end
function _0xD841:Add(_0x1349)
if self.dead then
if typeof(_0x1349) ==string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110)then
_0x1349:Disconnect()
elseif typeof(_0x1349) ==string.char(73,110,115,116,97,110,99,101)then
_0x1349:Destroy()
elseif type(_0x1349) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x1349)
end
return _0x1349
end
table.insert(self.items, _0x1349)
return _0x1349
end
function _0xD841:Clean()
if self.dead then return end
self.dead = true
for _0xC2DE = #self.items, 1, -1 do
local _0x1349 = self.items[_0xC2DE]
self.items[_0xC2DE] = nil
local _0x5FB5 = typeof(_0x1349)
if _0x5FB5 ==string.char(82,66,88,83,99,114,105,112,116,67,111,110,110,101,99,116,105,111,110)then
pcall(function() _0x1349:Disconnect() end)
elseif _0x5FB5 ==string.char(73,110,115,116,97,110,99,101)then
pcall(function() _0x1349:Destroy() end)
elseif type(_0x1349) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x1349)
elseif type(_0x1349) ==string.char(116,97,98,108,101)and type(_0x1349.Cancel) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0x1349:Cancel() end)
elseif type(_0x1349) ==string.char(116,97,98,108,101)and type(_0x1349.Destroy) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0x1349:Destroy() end)
end
end
self.items = {}
end
_0x6A1A.new = _0xD841.new
_0xB5EC = {}
local function _0xEE0C(_0xDF5E)
if _0x94FA.ReducedMotion then return 0.01 end
return _0xDF5E
end
local function _0x8872(inst)
return inst:IsA(string.char(70,114,97,109,101)) or inst:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) or inst:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) or inst:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110))
end
local function _0xC84B(inst)
local _0xDB08 = {}
if _0x8872(inst) then _0xDB08.BackgroundTransparency = inst.BackgroundTransparency end
if inst:IsA(string.char(84,101,120,116,76,97,98,101,108)) or inst:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) or inst:IsA(string.char(84,101,120,116,66,111,120)) then
_0xDB08.TextTransparency = inst.TextTransparency
_0xDB08.TextStrokeTransparency = inst.TextStrokeTransparency
end
if inst:IsA(string.char(73,109,97,103,101,76,97,98,101,108)) or inst:IsA(string.char(73,109,97,103,101,66,117,116,116,111,110)) then
_0xDB08.ImageTransparency = inst.ImageTransparency
end
if inst:IsA(string.char(85,73,83,116,114,111,107,101)) then _0xDB08.Transparency = inst.Transparency end
return _0xDB08
end
local function _0xF55B(inst, _0xDB08, _0xDF5E)
local _0xF305 = {}
for prop in pairs(_0xDB08) do
_0xF305[prop] = _0xDF5E
end
for prop, _0x68C8 in pairs(_0xF305) do
local _0x3553 = pcall(function() inst[prop] = _0x68C8 end)
if not _0x3553 then _0xF305[prop] = nil end
end
return _0xF305
end
function _0xB5EC.collect(_0xA654)
local _0xA059 = {}
local function _0xFACC(inst)
local _0xDB08 = _0xC84B(inst)
if next(_0xDB08) ~= nil then
table.insert(_0xA059, { inst = inst, _0xDB08 = _0xDB08 })
end
for _0x8CF3, _0x9DE3 in ipairs(inst:GetChildren()) do
_0xFACC(_0x9DE3)
end
end
_0xFACC(_0xA654)
return _0xA059
end
function _0xB5EC.appear(_0xA654, _0x53C8)
local _0xAF26 = _0x53C8 or {}
if _0xAF26.state and _0xAF26.state.reducedMotion then
for _0x8CF3, _0x5D5B in ipairs(_0xB5EC.collect(_0xA654)) do
_0xF55B(_0x5D5B.inst, _0x5D5B.props, 0)
end
return _0xA654
end
local _0x146F = _0xEE0C(_0xAF26.duration or _0x94FA.Motion.base)
local _0xA6EC = _0xAF26.step or 0
local _0x47D9 = _0xAF26.offsetY or 0
local _0xA059 = _0xB5EC.collect(_0xA654)
local _0xAE0E = {}
local _0x7C5B = _0xAF26.spread or 0.26
if _0xA6EC > 0 and #_0xA059 > 1 then
_0xA6EC = math.min(_0xA6EC, _0x7C5B / (#_0xA059 - 1))
end
for _0xC2DE, _0x5D5B in ipairs(_0xA059) do
_0xF55B(_0x5D5B.inst, _0x5D5B.props, 1)
if _0x47D9 ~= 0 and _0x5D5B.inst:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
local _0x703A = _0x5D5B.inst
_0xAE0E[_0x703A] = _0x703A.Position
_0x703A.Position = _0x703A.Position + UDim2.fromOffset(0, _0x47D9)
end
local _0x64C2 = _0xAF26.delay or 0
local _0xB6DC = _0x64C2 + (_0xC2DE - 1) * _0xA6EC
task.delay(_0xB6DC, function()
if not _0x5D5B.inst.Parent then return end
_0x2259.tween(_0x5D5B.inst, _0x5D5B.props, _0x146F, _0x94FA.Motion.easeSoft)
if _0xAE0E[_0x5D5B.inst] then
_0x2259.tween(_0x5D5B.inst, { Position = _0xAE0E[_0x5D5B.inst] }, _0x146F, _0x94FA.Motion.ease)
_0xAE0E[_0x5D5B.inst] = nil
end
end)
end
return _0xA654
end
function _0xB5EC.fadeTo(inst, _0xDF5E, _0x146F, _0xDB08)
local _0xC17A = _0xDB08 or _0xC84B(inst)
local _0xF305 = {}
for prop in pairs(_0xC17A) do
_0xF305[prop] = _0xDF5E
end
return _0x2259.tween(inst, _0xF305, _0xEE0C(_0x146F or _0x94FA.Motion.base), _0x94FA.Motion.easeSoft)
end
function _0xB5EC.fadeTree(_0xA654, _0xDF5E, _0x146F, _0xDB08)
local _0x82C0 = {}
for _0x8CF3, inst in ipairs(_0xA654:GetDescendants()) do
local _0xC17A = _0xDB08 or _0xC84B(inst)
if _0xC17A then
local _0x8ACA = {}
local _0x3D87 = false
for prop in pairs(_0xC17A) do
local _0x3553, _0xB799 = pcall(function() return inst[prop] end)
if _0x3553 and type(_0xB799) ==string.char(110,117,109,98,101,114)then
_0x8ACA[prop] = _0xB799
_0x3D87 = true
end
end
if _0x3D87 then table.insert(_0x82C0, { inst = inst, _0x8ACA = _0x8ACA }) end
end
if #_0x82C0 >= 600 then break end
end
local _0xF47E = _0xEE0C(_0x146F or _0x94FA.Motion.base)
local _0x5C5D = 0
local _0x4FF0
_0x4FF0 = _0x21FC.RenderStepped:Connect(function(_0x0118)
_0x5C5D = _0x5C5D + _0x0118
local _0xAEF0 = math.min(1, _0x5C5D / _0xF47E)
for _0x8CF3, _0x5D5B in ipairs(_0x82C0) do
if _0x5D5B.inst.Parent then
for prop, from in pairs(_0x5D5B.base) do
_0x5D5B.inst[prop] = from + (_0xDF5E - from) * _0xAEF0
end
end
end
if _0xAEF0 >= 1 and _0x4FF0 then
_0x4FF0:Disconnect()
end
end)
return _0x4FF0
end
function _0xB5EC.shimmer(_0x38C5, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x3C07 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x3C07.Color = ColorSequence.new(_0x94FA.Color.White, _0x94FA.Color.White)
_0x3C07.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, _0xAF26.dim or 0.42),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(1, _0xAF26.dim or 0.42),
})
_0x3C07.Parent = _0x38C5
local _0x5C5D = 0
local _0x8235 = _0xAF26.speed or 0.28
local _0x4FF0
_0x4FF0 = _0x21FC.RenderStepped:Connect(function(_0x0118)
if not _0x38C5.Parent then
_0x4FF0:Disconnect()
return
end
_0x5C5D = (_0x5C5D + _0x0118 * _0x8235) % 1
_0x3C07.Offset = Vector2.new(1 - _0x5C5D * 2, 0)
end)
return _0x4FF0
end
function _0xB5EC.press(_0xAF3D, depth)
if not _0xAF3D then return end
local _0x8ACA = 1
_0x2259.tween(_0xAF3D, { Scale = _0x8ACA - (depth or 0.03) }, 0.08, _0x94FA.Motion.easeSoft)
task.delay(0.09, function()
if _0xAF3D.Parent then
_0x2259.tween(_0xAF3D, { Scale = _0x8ACA }, 0.16, Enum.EasingStyle.Back)
end
end)
end
function _0xB5EC.pulse(_0x81CC, _0x015B)
if not _0x81CC then return end
_0x81CC.Color = _0x015B
_0x2259.tween(_0x81CC, { Transparency = 0 }, 0.12, _0x94FA.Motion.easeSoft)
task.delay(0.45, function()
if _0x81CC.Parent then
_0x2259.tween(_0x81CC, { Transparency = 1 }, 0.5, _0x94FA.Motion.easeSoft)
end
end)
end
function _0xB5EC.flash(_0xA34E, _0x81CC)
if not _0x81CC then return end
for _0xC2DE = 0, 1 do
task.delay(_0xC2DE * 0.34, function()
if not _0x81CC.Parent then return end
_0xB5EC.pulse(_0x81CC, _0x94FA.Color.Accent)
task.delay(0.16, function()
if _0xA34E.Parent then
_0x2259.tween(_0xA34E, { BackgroundTransparency = _0xA34E:GetAttribute(string.char(66,97,115,101,84,114,97,110,115,112,97,114,101,110,99,121)) or 0 }, 0.3, _0x94FA.Motion.easeSoft)
end
end)
end)
end
end
_0x0B7F = {}
_0x0B7F.PRIV = setmetatable({}, { __mode =string.char(107)})
local function _0x5949()
local _0xA059 = {}
local _0x3553, _0xDF5E = pcall(function() return gethui() end)
if _0x3553 and typeof(_0xDF5E) ==string.char(73,110,115,116,97,110,99,101)then table.insert(_0xA059, _0xDF5E) end
local _0xD4D1, _0x8BCE = pcall(function() return game:GetService(string.char(67,111,114,101,71,117,105)) end)
if _0xD4D1 and typeof(_0x8BCE) ==string.char(73,110,115,116,97,110,99,101)and not table.find(_0xA059, _0x8BCE) then table.insert(_0xA059, _0x8BCE) end
local _0x3F1A = _0xA691()
if _0x3F1A and not table.find(_0xA059, _0x3F1A) then table.insert(_0xA059, _0x3F1A) end
return _0xA059
end
local function _0x7055()
local _0xA059 = _0x5949()
return _0xA059[1]
end
local function _0xE332(_0x286E)
for _0x8CF3, _0x8BDF in ipairs(_0x5949()) do
local _0x3553 = pcall(function() _0x286E.Parent = _0x8BDF end)
if _0x3553 then return true end
end
return false
end
local function _0x788E()
local _0x45FA = workspace.CurrentCamera
if _0x45FA and _0x45FA.ViewportSize then return _0x45FA.ViewportSize end
return Vector2.new(1280, 720)
end
function _0x0B7F.size()
local _0x18D4 = _0x788E()
local _0x8ACA = math.min(_0x18D4.X / 1440, _0x18D4.Y / 900)
return _0x2259.clamp(_0x8ACA, 0.72, 1.18)
end
local function _0x758B(_0x8BDF, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xE3A8 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xE3A8.Name = _0xAF26.Name orstring.char(66,117,116,116,111,110)_0xE3A8.BackgroundColor3 = _0xAF26.Color or _0x94FA.Color.Surface2
_0xE3A8.BackgroundTransparency = _0xAF26.Transparency or 0
_0xE3A8.BorderSizePixel = 0
_0xE3A8.AutoButtonColor = false
_0xE3A8.Text =""_0xE3A8.Size = _0xAF26.Size or UDim2.fromOffset(26, 26)
_0xE3A8.Position = _0xAF26.Position or UDim2.new()
_0xE3A8.AnchorPoint = _0xAF26.Anchor or Vector2.new()
_0xE3A8.ZIndex = _0xAF26.ZIndex or 4
_0xE3A8.Parent = _0x8BDF
_0x2259.corner(_0xE3A8, _0xAF26.Radius or _0x94FA.Radius.sm)
return _0xE3A8
end
function _0x0B7F.controlButton(_0x8BDF, iconName, _0x38AA, onClick)
local _0xE3A8 = _0x758B(_0x8BDF, {
Name =string.char(67,111,110,116,114,111,108,95).. iconName,
Color = _0x94FA.Color.Surface2,
Transparency = 1,
Size = UDim2.fromOffset(28, 28),
ZIndex = 6,
})
_0xE3A8.LayoutOrder = _0x38AA
local _0xC96B = _0xEBF2.new(_0xE3A8, iconName, 14, _0x94FA.Color.Muted)
_0xC96B.AnchorPoint = Vector2.new(0.5, 0.5)
_0xC96B.Position = UDim2.fromScale(0.5, 0.5)
local _0xD966 = {}
for _0x8CF3, _0x9DE3 in ipairs(_0xC96B:GetChildren()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) then
table.insert(_0xD966, { inst = _0x9DE3, prop =string.char(67,111,108,111,114), _0xDF5E = _0x9DE3.BackgroundColor3 })
elseif _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then
table.insert(_0xD966, { inst = _0x9DE3, prop =string.char(83,116,114,111,107,101), _0xDF5E = _0x9DE3.Color })
end
end
local function _0xF28D(_0x015B)
for _0x8CF3, _0xBE6B in ipairs(_0xD966) do
if _0xBE6B.prop ==string.char(67,111,108,111,114)then
_0x2259.tween(_0xBE6B.inst, { BackgroundColor3 = _0x015B }, _0x94FA.Motion.fast)
else
_0x2259.tween(_0xBE6B.inst, { Color = _0x015B }, _0x94FA.Motion.fast)
end
end
end
local _0x558A = _0xE3A8.MouseEnter:Connect(function()
_0x2259.tween(_0xE3A8, { BackgroundTransparency = 0.55, BackgroundColor3 = _0x94FA.Color.Elevated }, _0x94FA.Motion.fast)
_0xF28D(_0x94FA.Color.Text)
end)
local _0x75C2 = _0xE3A8.MouseLeave:Connect(function()
_0x2259.tween(_0xE3A8, { BackgroundTransparency = 1 }, _0x94FA.Motion.slow)
for _0x8CF3, _0xBE6B in ipairs(_0xD966) do
if _0xBE6B.prop ==string.char(67,111,108,111,114)then
_0x2259.tween(_0xBE6B.inst, { BackgroundColor3 = _0xBE6B.value }, _0x94FA.Motion.slow)
else
_0x2259.tween(_0xBE6B.inst, { Color = _0xBE6B.value }, _0x94FA.Motion.slow)
end
end
end)
local _0x0DF5 = _0x2259.onClick(_0xE3A8, onClick)
return _0xE3A8, function()
_0x558A:Disconnect()
_0x75C2:Disconnect()
_0x0DF5:Disconnect()
end
end
function _0x0B7F.card(_0x8BDF, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A = _0x2259.frame(_0x8BDF, {
Name = _0xAF26.Name orstring.char(67,97,114,100),
Color = _0xAF26.Color or _0x94FA.Color.Surface,
Size = _0xAF26.Size or UDim2.new(1, 0, 0, 40),
Radius = _0xAF26.Radius or _0x94FA.Radius.lg,
ZIndex = _0xAF26.ZIndex or 2,
Clip = _0xAF26.Clip,
})
local _0x81CC = _0x2259.stroke(_0xD84A, _0xAF26.StrokeColor or _0x94FA.Color.Border, 1, _0xAF26.StrokeTransparency or 0.42)
_0xD84A:SetAttribute(string.char(66,97,115,101,84,114,97,110,115,112,97,114,101,110,99,121), _0xD84A.BackgroundTransparency)
return _0xD84A, _0x81CC
end
function _0x0B7F.buildWindow(_0xA3CE)
local _0x53C8 = _0xA3CE.opts
local _0x286E = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x286E.Name =string.char(84,83).. _0xA3CE.token:sub(1, 8):upper()
_0x286E.ResetOnSpawn = false
_0x286E.IgnoreGuiInset = true
_0x286E.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0x286E.DisplayOrder = 12000
_0x286E:SetAttribute(_0xE5F0, _0xA3CE.token)
_0x286E:SetAttribute(_0xD616, _0xA3CE.integrity)
local _0x8FC4 = _0xE332(_0x286E)
if not _0x8FC4 then
_0xA3CE.attachFailed = true
return
end
_0xA3CE.protectedGui = _0xFD36.protectGui(_0x286E)
local _0x4E93 = Instance.new(string.char(79,98,106,101,99,116,86,97,108,117,101))
_0x4E93.Name = _0xF270
_0x4E93.Value = _0x286E
_0x4E93.Parent = _0x286E
Boot.mount(_0xA3CE, _0x286E)
_0xA3CE.root = _0x286E
local _0x2501 = _0x2259.frame(_0x286E, {
Name =string.char(83,104,101,108,108),
Color = _0x94FA.Color.Canvas,
Size = UDim2.fromOffset(_0xA3CE.width, _0xA3CE.height),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0x94FA.Radius.xl,
Clip = true,
ZIndex = 5,
})
_0x2259.stroke(_0x2501, _0x94FA.Color.Border, 1, 0.05)
if Boot.enabled ~= false and _0xA3CE.splash ~= nil then
_0x2501.Visible = false
end
local _0xAF3D = Instance.new(string.char(85,73,83,99,97,108,101))
_0xAF3D.Scale = 1
_0xAF3D.Parent = _0x2501
local _0x4645 = _0x2259.frame(_0x2501, {
Name =string.char(84,105,116,108,101,66,97,114),
Color = _0x94FA.Color.Canvas,
Size = UDim2.new(1, 0, 0, 48),
Radius = _0x94FA.Radius.xl,
ZIndex = 7,
})
local _0x8F44 = _0x2259.frame(_0x4645, {
Name =string.char(76,111,103,111),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(28, 28),
Position = UDim2.fromOffset(14, 10),
Radius = _0x94FA.Radius.sm,
ZIndex = 8,
})
_0x2259.stroke(_0x8F44, _0x94FA.Color.Border, 1, 0.3)
local _0xF7DE = _0xEBF2.new(_0x8F44,string.char(108,111,103,111), 20, _0x94FA.Color.Text)
_0xF7DE.Position = UDim2.fromOffset(4, 4)
local _0x4BC2 = _0x2259.text(_0x4645, {
Name =string.char(84,105,116,108,101),
Text = _0x53C8.Title or _0xEACC.Name,
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.subtitle,
Color = _0x94FA.Color.Text,
UiSize = UDim2.fromOffset(_0xA3CE.width - 220, 20),
Position = UDim2.fromOffset(52, 14),
ZIndex = 8,
})
_0xB5EC.shimmer(_0x4BC2, { dim = 0.28, _0x8235 = 0.16 })
local _0xB4AF = _0x2259.frame(_0x4645, {
Name =string.char(67,111,110,116,114,111,108,115),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(3 * 30 + 6, 28),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -12, 0, 10),
ZIndex = 7,
})
_0x2259.list(_0xB4AF, Enum.FillDirection.Horizontal, 2)
_0x0B7F.controlButton(_0xB4AF,string.char(115,101,97,114,99,104), 1, function() _0x0B7F.openSearch(_0xA3CE) end)
_0x0B7F.controlButton(_0xB4AF,string.char(109,105,110,105,109,105,122,101), 2, function() _0x0B7F.minimize(_0xA3CE) end)
_0x0B7F.controlButton(_0xB4AF,string.char(99,108,111,115,101), 3, function() _0x0B7F.requestClose(_0xA3CE) end)
local _0x67A3 = _0x2259.frame(_0x2501, {
Name =string.char(84,105,116,108,101,68,105,118,105,100,101,114),
Color = _0x94FA.Color.BorderSoft,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.fromOffset(0, 48),
ZIndex = 7,
})
local _0x8CFA = _0x2259.frame(_0x2501, {
Name =string.char(83,105,100,101,98,97,114),
Color = _0x94FA.Color.Canvas,
Size = UDim2.new(0, 176, 1, -49),
Position = UDim2.fromOffset(0, 49),
Radius = _0x94FA.Radius.xl,
ZIndex = 6,
})
_0x2259.frame(_0x8CFA, {
Name =string.char(69,100,103,101),
Color = _0x94FA.Color.BorderSoft,
Size = UDim2.new(0, 1, 1, -24),
Position = UDim2.new(1, -1, 0, 12),
ZIndex = 6,
})
_0xA3CE.navWidth = 160
_0xA3CE.navRowHeight = 34
_0xA3CE.navRowGap = 4
local _0xB662 = _0x2259.frame(_0x8CFA, {
Name =string.char(78,97,118),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -16, 0, 0),
Position = UDim2.fromOffset(8, 12),
ZIndex = 7,
})
_0xB662.AutomaticSize = Enum.AutomaticSize.Y
_0x2259.list(_0xB662, Enum.FillDirection.Vertical, _0xA3CE.navRowGap)
local _0x943E = _0x2259.frame(_0x8CFA, {
Name =string.char(78,97,118,73,110,100,105,99,97,116,111,114),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(158, 32),
Position = UDim2.fromOffset(9, 13),
Radius = _0x94FA.Radius.sm,
ZIndex = 6,
Transparency = 0.08,
})
local _0x57E4 = _0x2259.stroke(_0x943E, _0x94FA.Color.Border, 1, 0.5)
local _0x91BF = _0x2259.frame(_0x2501, {
Name =string.char(67,111,110,116,101,110,116),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -177, 1, -49),
Position = UDim2.fromOffset(177, 49),
Clip = true,
ZIndex = 6,
})
local _0x67F0 = _0x2259.frame(_0x91BF, {
Name =string.char(84,97,98,66,97,114),
Color = _0x94FA.Color.Surface,
Size = UDim2.new(1, -28, 0, 36),
Position = UDim2.fromOffset(14, 12),
Radius = _0x94FA.Radius.md,
ZIndex = 7,
})
_0x2259.stroke(_0x67F0, _0x94FA.Color.BorderSoft, 1, 0.4)
local _0x9451 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x9451.Name =string.char(84,97,98,82,111,119)_0x9451.BackgroundTransparency = 1
_0x9451.BorderSizePixel = 0
_0x9451.Size = UDim2.new(1, -4, 1, -4)
_0x9451.Position = UDim2.fromOffset(2, 2)
_0x9451.CanvasSize = UDim2.new()
_0x9451.AutomaticCanvasSize = Enum.AutomaticSize.X
_0x9451.ScrollingDirection = Enum.ScrollingDirection.X
_0x9451.ScrollBarThickness = 2
_0x9451.ScrollBarImageColor3 = _0x94FA.Color.Border
_0x9451.ScrollBarImageTransparency = 0.45
_0x9451.ElasticBehavior = Enum.ElasticBehavior.Never
_0x9451.ZIndex = 8
_0x9451.Parent = _0x67F0
local _0x2109 = _0x2259.frame(_0x91BF, {
Name =string.char(80,97,103,101,115),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 1, -68),
Position = UDim2.fromOffset(14, 58),
Clip = true,
ZIndex = 6,
})
_0xA3CE.root = _0x286E
_0xA3CE.shell = _0x2501
_0xA3CE.scale = _0xAF3D
_0xA3CE.title = _0x4645
_0xA3CE.titleLabel = _0x4BC2
_0xA3CE.sidebar = _0x8CFA
_0xA3CE.navHolder = _0xB662
_0xA3CE.navIndicator = _0x943E
_0xA3CE.navIndicatorStroke = _0x57E4
_0xA3CE.content = _0x91BF
_0xA3CE.tabBar = _0x67F0
_0xA3CE.tabRow = _0x9451
_0xA3CE.pages = _0x2109
_0xA3CE.titleDivider = _0x67A3
_0x0B7F.setupDrag(_0xA3CE, _0x4645)
_0x0B7F.setupShortcuts(_0xA3CE)
_0x0B7F.setupResponsive(_0xA3CE)
if Boot.enabled == false then
_0xB5EC.appear(_0x2501, { _0x146F = _0x94FA.Motion.slow, _0xA6EC = 0.005 })
_0x0B7F.reveal(_0xA3CE, true, _0x94FA.Motion.slow)
else
Boot.start(_0xA3CE)
end
end
function _0x0B7F.setupDrag(_0xA3CE, _0xD682)
local _0xCBA5 = false
local _0x30BD, _0xB326, _0x94AD = nil, nil, nil
local _0x14C5 = _0xD682.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
_0xCBA5 = true
_0x30BD = input.Position
_0x0B7F.stopReveal(_0xA3CE)
_0xB326 = _0xA3CE.restX or 0.5
_0x94AD = _0xA3CE.restY or 0.5
if _0xA3CE.scale then _0xA3CE.scale.Scale = _0x0B7F.size() end
_0xA3CE.shell.Position = UDim2.fromScale(_0xB326, _0x94AD)
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
_0xCBA5 = false
end
end)
end)
local _0xE6DB = _0x3440.InputChanged:Connect(function(input)
if not _0xCBA5 then return end
if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x0118 = input.Position - _0x30BD
local _0x18D4 = _0x788E()
_0xA3CE.restX = _0xB326 + _0x0118.X / _0x18D4.X
_0xA3CE.restY = _0x94AD + _0x0118.Y / _0x18D4.Y
_0x0B7F.fitRect(_0xA3CE)
if _0xA3CE.shell then
_0xA3CE.shell.Position = UDim2.fromScale(_0xA3CE.restX, _0xA3CE.restY)
end
end)
_0xA3CE.jan:Add(_0x14C5)
_0xA3CE.jan:Add(_0xE6DB)
end
function _0x0B7F.setupResponsive(_0xA3CE)
local _0x45FA = workspace.CurrentCamera
if not _0x45FA then return end
local _0xC4D2 = _0x45FA.ViewportSize
local _0x4FF0 = _0x45FA:GetPropertyChangedSignal(string.char(86,105,101,119,112,111,114,116,83,105,122,101)):Connect(function()
if _0x45FA.ViewportSize == _0xC4D2 then return end
_0xC4D2 = _0x45FA.ViewportSize
_0x0B7F.keepOnScreen(_0xA3CE)
if _0xA3CE.scale and _0xA3CE.scale.Parent then
_0x2259.tween(_0xA3CE.scale, { Scale = _0x0B7F.size() }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
end
end)
_0xA3CE.jan:Add(_0x4FF0)
end
function _0x0B7F.setupShortcuts(_0xA3CE)
local _0x4FF0 = _0x3440.InputBegan:Connect(function(input, processed)
if processed then return end
if _0xA3CE.capturingKey then return end
if input.KeyCode == Enum.KeyCode.K and _0x3440:IsKeyDown(Enum.KeyCode.LeftControl) then
_0x0B7F.openSearch(_0xA3CE)
elseif input.KeyCode == Enum.KeyCode.Escape then
if _0xA3CE.configBrowser then
_0x0B7F.closeConfigBrowser(_0xA3CE)
elseif _0xA3CE.search then
_0x0B7F.closeSearch(_0xA3CE)
else
_0x0B7F.requestClose(_0xA3CE)
end
end
end)
_0xA3CE.jan:Add(_0x4FF0)
end
local function _0x152D(_0xA3CE)
local _0x60F4 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x60F4.Name =string.char(80,97,103,101)_0x60F4.BackgroundTransparency = 1
_0x60F4.BorderSizePixel = 0
_0x60F4.Size = UDim2.fromScale(1, 1)
_0x60F4.Position = UDim2.new()
_0x60F4.CanvasSize = UDim2.new()
_0x60F4.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x60F4.ScrollBarThickness = 3
_0x60F4.ScrollBarImageColor3 = _0x94FA.Color.Border
_0x60F4.ScrollBarImageTransparency = 0.35
_0x60F4.ScrollingDirection = Enum.ScrollingDirection.Y
_0x60F4.ElasticBehavior = Enum.ElasticBehavior.Never
_0x60F4.Visible = false
_0x60F4.ZIndex = 7
_0x60F4.Parent = _0xA3CE.pages
_0x2259.pad(_0x60F4, 3, 3, 10, 18)
_0x2259.list(_0x60F4, Enum.FillDirection.Vertical, _0x94FA.Space.sm + 2)
return _0x60F4
end
function _0x0B7F.addTab(_0xA3CE, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xCA56: { [string]: any } = {
_0x5ADB = _0xAF26.Name or (string.char(84,97,98,32).. (#_0xA3CE.tabs + 1)),
_0xC96B = _0xAF26.Icon orstring.char(115,113,117,97,114,101),
_0x975E = _0xAF26.Badge,
subs = {},
_0x13A6 = 1,
_0xA3CE = _0xA3CE,
}
local _0x703A = _0x2259.frame(_0xA3CE.navHolder, {
Name =string.char(78,97,118,95).. _0xCA56.name,
Color = _0x94FA.Color.Surface2,
Transparency = 1,
Size = UDim2.new(1, 0, 0, _0xA3CE.navRowHeight or 34),
Radius = _0x94FA.Radius.sm,
ZIndex = 8,
})
_0x703A.LayoutOrder = #_0xA3CE.tabs + 1
local _0xC96B = _0xEBF2.new(_0x703A, _0xCA56.icon, 16, _0x94FA.Color.Faint)
_0xC96B.Position = UDim2.fromOffset(12, 9)
local _0x38C5 = _0x2259.text(_0x703A, {
Name =string.char(76,97,98,101,108),
Text = _0xCA56.name,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.new(1, -56, 1, 0),
Position = UDim2.fromOffset(38, 0),
ZIndex = 9,
})
local _0xF3FE = _0xEBF2.new(_0x703A,string.char(99,104,101,118,114,111,110), 12, _0x94FA.Color.Faint, 0.4)
_0xF3FE.Position = UDim2.new(1, -22, 0, 11)
_0xF3FE.Visible = _0xAF26.Locked == true
_0x703A.MouseEnter:Connect(function()
_0xA3CE.hoveredTab = _0xCA56
if _0xA3CE.activeTab == _0xCA56 then return end
_0x2259.tween(_0x703A, { BackgroundTransparency = 0.88, BackgroundColor3 = _0x94FA.Color.Elevated }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0x38C5, { TextColor3 = _0x94FA.Color.Text }, _0x94FA.Motion.fast)
for _0x8CF3, _0x9DE3 in ipairs(_0xC96B:GetChildren()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) then _0x2259.tween(_0x9DE3, { BackgroundColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast) end
if _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x2259.tween(_0x9DE3, { Color = _0x94FA.Color.Muted }, _0x94FA.Motion.fast) end
end
end)
_0x703A.MouseLeave:Connect(function()
_0xA3CE.hoveredTab = nil
_0x2259.tween(_0x703A, { BackgroundTransparency = 1 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
if _0xA3CE.activeTab == _0xCA56 then return end
_0x2259.tween(_0x38C5, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.base)
for _0x8CF3, _0x9DE3 in ipairs(_0xC96B:GetChildren()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) then _0x2259.tween(_0x9DE3, { BackgroundColor3 = _0x94FA.Color.Faint }, _0x94FA.Motion.base) end
if _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x2259.tween(_0x9DE3, { Color = _0x94FA.Color.Faint }, _0x94FA.Motion.base) end
end
end)
_0x2259.onClick(_0x703A, function()
_0x0B7F.selectTab(_0xA3CE, _0xCA56)
end)
_0xCA56.holder = _0x703A
_0xCA56.label = _0x38C5
_0xCA56.icon = _0xC96B
local _0xBF20 = _0xAF26.SubTabs
if not _0xBF20 or #_0xBF20 == 0 then
_0xBF20 = { { Name = _0xAF26.Name or _0xCA56.name } }
end
for _0xC2DE, definition in ipairs(_0xBF20) do
local _0x5D5B: { [string]: any } = {
_0x5ADB = definition.Name or (string.char(86,105,101,119,32).. _0xC2DE),
_0x385F = _0x152D(_0xA3CE),
_0xC2DE = _0xC2DE,
}
table.insert(_0xCA56.subs, _0x5D5B)
end
local _0x2A35 = #_0xA3CE.tabs + 1
if _0xA3CE.pinnedTab then
for _0xC2DE, _0x1349 in ipairs(_0xA3CE.tabs) do
if _0x1349 == _0xA3CE.pinnedTab then
_0x2A35 = _0xC2DE
break
end
end
end
table.insert(_0xA3CE.tabs, _0x2A35, _0xCA56)
for _0xC2DE, _0x1349 in ipairs(_0xA3CE.tabs) do
if _0x1349.holder then _0x1349.holder.LayoutOrder = _0xC2DE end
end
return _0xCA56
end
function _0x0B7F.ensureSubLayout(_0xA3CE)
local _0x1B9B = _0xA3CE.tabRow
if not _0x1B9B then return end
local _0x7C31 = _0xA3CE.subLayout
if _0x7C31 and _0x7C31.Parent == _0x1B9B then return end
for _0x8CF3, _0x9DE3 in ipairs(_0x1B9B:GetChildren()) do
if _0x9DE3:IsA(string.char(85,73,76,105,115,116,76,97,121,111,117,116)) or _0x9DE3:IsA(string.char(85,73,80,97,100,100,105,110,103)) then _0x9DE3:Destroy() end
end
_0x2259.pad(_0x1B9B, 3, 2, 3, 2)
local _0x6526 = _0x2259.list(_0x1B9B, Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left)
_0x6526.VerticalAlignment = Enum.VerticalAlignment.Center
_0xA3CE.subLayout = _0x6526
end
function _0x0B7F.paintSub(_0xA3CE, _0xCA56, _0xC2DE)
for buttonIndex, _0x5D5B in pairs(_0xCA56.buttons or {}) do
local _0x13A6 = buttonIndex == _0xC2DE
_0x2259.tween(_0x5D5B.button, {
BackgroundTransparency = _0x13A6 and 0.08 or 1,
BackgroundColor3 = _0x94FA.Color.Surface2,
}, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
if _0x5D5B.stroke then
_0x2259.tween(_0x5D5B.stroke, { Transparency = _0x13A6 and 0.45 or 1 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
end
_0x2259.tween(_0x5D5B.label, { TextColor3 = _0x13A6 and _0x94FA.Color.Text or _0x94FA.Color.Muted }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
end
end
function _0x0B7F.buildSubTabs(_0xA3CE, _0xCA56)
for _0x8CF3, _0x9DE3 in ipairs(_0xA3CE.tabRow:GetChildren()) do
if _0x9DE3:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) then _0x9DE3:Destroy() end
end
_0x0B7F.ensureSubLayout(_0xA3CE)
_0xCA56.buttons = {}
for _0xC2DE, _0xD73D in ipairs(_0xCA56.subs) do
local _0xE3A8 = _0x758B(_0xA3CE.tabRow, {
Name =string.char(83,117,98,84,97,98,95).. _0xC2DE,
Color = _0x94FA.Color.Surface2,
Transparency = 1,
Size = UDim2.new(0, 0, 0, 28),
Radius = _0x94FA.Radius.sm,
ZIndex = 10,
})
_0xE3A8.AutomaticSize = Enum.AutomaticSize.X
_0xE3A8.LayoutOrder = _0xC2DE
_0x2259.pad(_0xE3A8, 14, 0, 14, 0)
local _0x81CC = _0x2259.stroke(_0xE3A8, _0x94FA.Color.Border, 1, 1)
_0x81CC.ZIndex = 10
local _0x38C5 = _0x2259.text(_0xE3A8, {
Text = _0xD73D.name,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.new(0, 0, 1, 0),
XAlign = Enum.TextXAlignment.Center,
Truncate = Enum.TextTruncate.None,
ZIndex = 11,
})
_0x38C5.AutomaticSize = Enum.AutomaticSize.X
_0xE3A8.MouseEnter:Connect(function()
if _0xCA56.active ~= _0xC2DE then
_0x2259.tween(_0x38C5, { TextColor3 = _0x94FA.Color.Text }, _0x94FA.Motion.fast)
end
end)
_0xE3A8.MouseLeave:Connect(function()
if _0xCA56.active ~= _0xC2DE then
_0x2259.tween(_0x38C5, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
end
end)
_0x2259.onClick(_0xE3A8, function()
_0x0B7F.selectSub(_0xA3CE, _0xCA56, _0xC2DE)
end)
_0xCA56.buttons[_0xC2DE] = { _0xE3A8 = _0xE3A8, _0x38C5 = _0x38C5, _0x81CC = _0x81CC }
end
_0x0B7F.paintSub(_0xA3CE, _0xCA56, _0xCA56.active or 1)
if _0xA3CE.tabRow then
_0xA3CE.tabRow.CanvasSize = UDim2.new()
end
_0x0B7F.syncTabScroll(_0xA3CE)
end
function _0x0B7F.syncTabScroll(_0xA3CE)
local _0x1B9B = _0xA3CE.tabRow
if not _0x1B9B or not _0x1B9B.Parent then return end
local _0x7740 = _0x1B9B.CanvasSize.X.Offset > _0x1B9B.AbsoluteSize.X
_0x1B9B.ScrollBarImageTransparency = _0x7740 and 0.45 or 1
end
function _0x0B7F.selectSub(_0xA3CE, _0xCA56, _0xC2DE)
if not _0xCA56 or not _0xCA56.subs[_0xC2DE] then return end
if _0xCA56.active == _0xC2DE and _0xCA56.subs[_0xC2DE].frame.Visible then
_0x0B7F.paintSub(_0xA3CE, _0xCA56, _0xC2DE)
return
end
local _0xB530 = _0xCA56.subs[_0xCA56.active]
local _0x177E = _0xCA56.active
_0xCA56.active = _0xC2DE
if _0xB530 and _0xB530.frame.Visible then
_0x2259.tween(_0xB530.frame, { Position = UDim2.fromOffset(-10, 0) }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft, nil, function()
if _0xCA56.active ~= _0x177E then _0xB530.frame.Visible = false end
_0xB530.frame.Position = UDim2.new()
end)
end
local _0xB799 = _0xCA56.subs[_0xC2DE]
_0xB799.frame.Position = UDim2.fromOffset(12, 0)
_0xB799.frame.Visible = true
_0x2259.tween(_0xB799.frame, { Position = UDim2.new() }, _0x94FA.Motion.page, _0x94FA.Motion.ease)
_0xB5EC.appear(_0xB799.frame, { _0x146F = _0x94FA.Motion.base, _0xA6EC = 0.015 })
_0x0B7F.paintSub(_0xA3CE, _0xCA56, _0xC2DE)
end
function _0x0B7F.resetNavItems(_0xA3CE, keep)
for _0x8CF3, _0x1349 in ipairs(_0xA3CE.tabs) do
if _0x1349 ~= keep then
_0x2259.tween(_0x1349.holder, { BackgroundTransparency = 1 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0x1349.label, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
for _0x8CF3, _0x9DE3 in ipairs(_0x1349.icon:GetChildren()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) then _0x2259.tween(_0x9DE3, { BackgroundColor3 = _0x94FA.Color.Faint }, _0x94FA.Motion.fast) end
if _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x2259.tween(_0x9DE3, { Color = _0x94FA.Color.Faint }, _0x94FA.Motion.fast) end
end
else
_0x2259.tween(_0x1349.holder, { BackgroundTransparency = 1 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
end
end
end
function _0x0B7F.selectTab(_0xA3CE, _0x68C8)
local _0xCA56 = _0x68C8
if type(_0x68C8) ==string.char(115,116,114,105,110,103)then
for _0x8CF3, _0x1349 in ipairs(_0xA3CE.tabs) do
if _0x1349.name == _0x68C8 then
_0xCA56 = _0x1349
break
end
end
elseif type(_0x68C8) ==string.char(110,117,109,98,101,114)then
_0xCA56 = _0xA3CE.tabs[_0x68C8]
end
if type(_0xCA56) ~=string.char(116,97,98,108,101)or not _0xCA56.subs then return end
if _0xA3CE.activeTab == _0xCA56 then
_0x0B7F.selectSub(_0xA3CE, _0xCA56, _0xCA56.active)
return
end
local _0x0313 = _0xA3CE.activeTab
_0xA3CE.activeTab = _0xCA56
if _0x0313 then
local _0xF918 = _0x0313.subs[_0x0313.active]
if _0xF918 and _0xF918.frame.Visible then
_0x2259.tween(_0xF918.frame, { Position = UDim2.fromOffset(-14, 0) }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft, nil, function()
if _0xA3CE.activeTab ~= _0x0313 then _0xF918.frame.Visible = false end
_0xF918.frame.Position = UDim2.new()
end)
end
_0x2259.tween(_0x0313.label, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
for _0x8CF3, _0x9DE3 in ipairs(_0x0313.icon:GetChildren()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) then _0x2259.tween(_0x9DE3, { BackgroundColor3 = _0x94FA.Color.Faint }, _0x94FA.Motion.fast) end
if _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x2259.tween(_0x9DE3, { Color = _0x94FA.Color.Faint }, _0x94FA.Motion.fast) end
end
end
_0x0B7F.resetNavItems(_0xA3CE, _0xCA56)
_0x0B7F.buildSubTabs(_0xA3CE, _0xCA56)
_0x0B7F.setTabBarVisible(_0xA3CE, #_0xCA56.subs > 1)
_0x2259.tween(_0xCA56.label, { TextColor3 = _0x94FA.Color.Text }, _0x94FA.Motion.base)
for _0x8CF3, _0x9DE3 in ipairs(_0xCA56.icon:GetChildren()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) then _0x2259.tween(_0x9DE3, { BackgroundColor3 = _0x94FA.Color.Accent }, _0x94FA.Motion.base) end
if _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then _0x2259.tween(_0x9DE3, { Color = _0x94FA.Color.Accent }, _0x94FA.Motion.base) end
end
local _0x8211 = _0xCA56.active or 1
_0x0B7F.selectSub(_0xA3CE, _0xCA56, _0x8211)local _0xC2DE = _0xCA56.holder.LayoutOrder or 1
local _0xA6EC = (_0xA3CE.navRowHeight or 34) + (_0xA3CE.navRowGap or 4)
local _0x00C0 = _0xA3CE.navHolder and _0xA3CE.navHolder.Position or UDim2.new()
_0x2259.tween(_0xA3CE.navIndicator, {
Position = UDim2.fromOffset(
_0x00C0.X.Offset + 1,
_0x00C0.Y.Offset + (_0xC2DE - 1) * _0xA6EC + 1
),
Size = UDim2.fromOffset((_0xA3CE.navWidth or 160) - 2, (_0xA3CE.navRowHeight or 34) - 2),
}, _0x94FA.Motion.slow, _0x94FA.Motion.ease)
end
function _0x0B7F.setTabBarVisible(_0xA3CE, _0x942D)
if _0xA3CE.tabBarVisible == _0x942D then return end
_0xA3CE.tabBarVisible = _0x942D
if _0x942D then
_0xA3CE.tabBar.Visible = true
_0x2259.tween(_0xA3CE.tabBar, { BackgroundTransparency = 0 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0xA3CE.pages, { Position = UDim2.fromOffset(14, 58), Size = UDim2.new(1, -28, 1, -68) }, _0x94FA.Motion.page, _0x94FA.Motion.ease)
else
_0x2259.tween(_0xA3CE.tabBar, { BackgroundTransparency = 1 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft, nil, function()
if not _0xA3CE.tabBarVisible then _0xA3CE.tabBar.Visible = false end
end)
_0x2259.tween(_0xA3CE.pages, { Position = UDim2.fromOffset(14, 12), Size = UDim2.new(1, -28, 1, -22) }, _0x94FA.Motion.page, _0x94FA.Motion.ease)
end
end
function _0x0B7F.minimize(_0xA3CE)
_0xA3CE.minimized = not _0xA3CE.minimized
local _0x68C8 = _0xA3CE.minimized
local _0x2501 = _0xA3CE.shell
if _0x68C8 then
_0xA3CE.restoreSize = _0x2501.Size
_0x2501.ClipsDescendants = true
_0xA3CE.content.Visible = false
_0xA3CE.sidebar.Visible = false
_0xA3CE.titleDivider.Visible = false
_0x2259.tween(_0x2501, { Size = UDim2.fromOffset(math.min(_0xA3CE.width, 360), 48) }, _0x94FA.Motion.slow, _0x94FA.Motion.ease, nil, function()
_0x0B7F.keepOnScreen(_0xA3CE)
end)
else
_0x2259.tween(_0x2501, { Size = _0xA3CE.restoreSize or UDim2.fromOffset(_0xA3CE.width, _0xA3CE.height) }, _0x94FA.Motion.slow, _0x94FA.Motion.ease, nil, function()
if not _0xA3CE.minimized then
_0xA3CE.content.Visible = true
_0xA3CE.sidebar.Visible = true
_0xA3CE.titleDivider.Visible = true
end
_0x0B7F.keepOnScreen(_0xA3CE)
end)
end
end
function _0x0B7F.setVisible(_0xA3CE, _0x942D)
_0xA3CE.visible = _0x942D
local _0xA654 = _0xA3CE.root
if not _0xA654 then return end
if _0x942D then
_0xA654.Enabled = true
_0xA3CE.shell.Visible = true
_0x2259.tween(_0xA3CE.shell, { BackgroundTransparency = 0 }, _0x94FA.Motion.base)
_0x0B7F.reveal(_0xA3CE, true, _0x94FA.Motion.slow)
else
_0x0B7F.reveal(_0xA3CE, false, _0x94FA.Motion.base)
_0x2259.tween(_0xA3CE.shell, { BackgroundTransparency = 1 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft, nil, function()
if not _0xA3CE.visible then
_0xA3CE.shell.Visible = false
end
end)
end
end
function _0x0B7F.requestClose(_0xA3CE)
if _0xA3CE.closing or _0xA3CE.destroyed then return end
_0xA3CE.closing = true
_0x0B7F.clearToasts(_0xA3CE)
if _0xA3CE.search then _0x0B7F.closeSearch(_0xA3CE) end
local function _0xB921()
local _0xD7D4 = _0x527A.ActiveState == _0xA3CE
_0xFD36.retire(_0xA3CE)
_0x0B7F.destroy(_0xA3CE)
_0xA3CE.shell = nil
_0xA3CE.closing = false
_0xA3CE.visible = false
if _0xD7D4 then
_0x527A.ActiveState = nil
_0x527A.ActiveWindow = nil
end
end
local _0x2501 = _0xA3CE.shell
if not _0x2501 or not _0x2501.Parent then
_0xB921()
return
end
_0x0B7F.reveal(_0xA3CE, false, _0x94FA.Motion.base)
_0xB5EC.fadeTree(_0x2501, 1, _0x94FA.Motion.base)
task.delay(_0x94FA.Motion.base + 0.04, _0xB921)
end
local _0xE1FB = {
_0xFA41 = _0x94FA.Color.Accent,
success = _0x94FA.Color.Success,
warning = _0x94FA.Color.Warning,
error = _0x94FA.Color.Danger,
}
function _0x0B7F.notify(_0xA3CE, _0x53C8)
local _0xAF26 = _0x53C8 or {}
if not _0xA3CE.root or not _0xA3CE.root.Parent then return end
if not _0xA3CE.toastHolder then return end
_0xA3CE.toasts = _0xA3CE.toasts or {}
while #_0xA3CE.toasts >= 3 do
local _0xD40E = table.remove(_0xA3CE.toasts, 1)
if _0xD40E and _0xD40E.dismiss then pcall(_0xD40E.dismiss) end
end
local _0x015B = _0xE1FB[_0xAF26.Type orstring.char(105,110,102,111)] or _0x94FA.Color.Accent
local _0xD84A = _0x0B7F.card(_0xA3CE.toastHolder, {
Name =string.char(84,111,97,115,116),
Color = _0x94FA.Color.Elevated,
Size = UDim2.new(1, 0, 0, 0),
ZIndex = 40,
StrokeColor = _0x94FA.Color.Border,
})
_0xD84A.AutomaticSize = Enum.AutomaticSize.Y
_0x2259.pad(_0xD84A, 12, 10, 10, 11)
_0x2259.list(_0xD84A, Enum.FillDirection.Vertical, 5)
local _0x1AF2 = _0x2259.frame(_0xD84A, {
Name =string.char(72,101,97,100),
Color = _0x94FA.Color.Elevated,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 16),
ZIndex = 41,
})
_0x1AF2.LayoutOrder = 1
_0x1AF2.AutomaticSize = Enum.AutomaticSize.Y
_0x2259.list(_0x1AF2, Enum.FillDirection.Horizontal, 7)
local _0xA138 = _0x2259.frame(_0x1AF2, {
Name =string.char(68,111,116),
Color = _0x015B,
Size = UDim2.fromOffset(6, 6),
Anchor = Vector2.new(0, 0.5),
Position = UDim2.new(0, 0, 0, 8),
Radius = _0x94FA.Radius.pill,
ZIndex = 42,
})
_0xA138.LayoutOrder = 1
local _0x4645 = _0x2259.text(_0x1AF2, {
Name =string.char(84,105,116,108,101),
Text = _0xAF26.Title orstring.char(78,111,116,105,99,101),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -18, 0, 16),
ZIndex = 42,
})
_0x4645.LayoutOrder = 2
local _0xD96A = _0x2259.text(_0xD84A, {
Name =string.char(84,101,120,116),
Text = _0xAF26.Text or"",
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, -14, 0, 0),
Position = UDim2.fromOffset(14, 0),
ZIndex = 41,
})
_0xD96A.LayoutOrder = 2
_0xD96A.AutomaticSize = Enum.AutomaticSize.Y
local _0xAF3D = Instance.new(string.char(85,73,83,99,97,108,101))
_0xAF3D.Scale = 0.96
_0xAF3D.Parent = _0xD84A
local _0x146F = _0xAF26.Duration or 3.6
local _0xAEF0 = _0x2259.frame(_0xD84A, {
Name =string.char(80,114,111,103,114,101,115,115),
Color = _0x015B,
Size = UDim2.new(1, 0, 0, 2),
Anchor = Vector2.new(0, 1),
Position = UDim2.new(0, 0, 1, 0),
Transparency = 0.45,
ZIndex = 41,
})
local _0x9E6E = false
local function _0xE156()
for _0xC2DE, _0x5D5B in ipairs(_0xA3CE.toasts or {}) do
if _0x5D5B.card == _0xD84A then
table.remove(_0xA3CE.toasts, _0xC2DE)
break
end
end
pcall(function() _0xD84A:Destroy() end)
end
local function _0x58B8()
if _0x9E6E then return end
_0x9E6E = true
_0x2259.tween(_0xAF3D, { Scale = 0.97 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0xD84A, { BackgroundTransparency = 0.35 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
for _0x8CF3, _0x9DE3 in ipairs(_0xD84A:GetDescendants()) do
if _0x9DE3:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0x2259.tween(_0x9DE3, { TextTransparency = 1 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
elseif _0x9DE3:IsA(string.char(70,114,97,109,101)) then
_0x2259.tween(_0x9DE3, { BackgroundTransparency = math.min(1, (_0x9DE3.BackgroundTransparency or 0) + 0.55) }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
elseif _0x9DE3:IsA(string.char(85,73,83,116,114,111,107,101)) then
_0x2259.tween(_0x9DE3, { Transparency = 1 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
end
end
task.delay(0.22, _0xE156)
end
table.insert(_0xA3CE.toasts, { _0xD84A = _0xD84A, _0x58B8 = _0x58B8 })
_0xB5EC.appear(_0xD84A, { _0x146F = _0x94FA.Motion.base, _0xA6EC = 0.01 })
_0x2259.tween(_0xAF3D, { Scale = 1 }, _0x94FA.Motion.slow, _0x94FA.Motion.ease)
_0x2259.tween(_0xAEF0, { Size = UDim2.new(0, 0, 0, 2) }, _0x146F, _0x94FA.Motion.linear)
_0xD84A.MouseEnter:Connect(function()
if not _0x9E6E then _0xAEF0.Visible = false end
end)
_0xD84A.MouseLeave:Connect(function()
if not _0x9E6E then _0xAEF0.Visible = true end
end)
_0x2259.onClick(_0xD84A, _0x58B8)
task.delay(_0x146F, _0x58B8)
return _0xD84A
end
function _0x0B7F.clearToasts(_0xA3CE)
for _0x8CF3, _0x5D5B in ipairs(_0xA3CE.toasts or {}) do
if _0x5D5B.dismiss then pcall(_0x5D5B.dismiss) end
end
_0xA3CE.toasts = {}
end
local _0xB4F7 = {string.char(83,101,97,114,99,104,32,99,111,109,112,111,110,101,110,116,115,46,46,46),string.char(84,114,121,58,32,102,112,115,44,32,117,112,116,105,109,101,44,32,108,111,97,100,111,117,116),string.char(67,116,114,108,43,75,32,99,108,111,115,101,115,32,97,110,100,32,111,112,101,110,115),string.char(69,118,101,114,121,32,115,101,99,116,105,111,110,32,105,115,32,105,110,100,101,120,101,100),
}
local function _0x458D(_0x38C5, messages, cps)
local _0x9EEF = false
task.spawn(function()
local _0xC2DE = 1
while not _0x9EEF do
local _0x4CD5 = messages[_0xC2DE]
local _0xB5D4 = {}
local _0x2A35 = 1
while _0x2A35 <= #_0x4CD5 do
local _0x2FB1 = utf8.offset(_0x4CD5, 2, _0x2A35) or (#_0x4CD5 + 1)
table.insert(_0xB5D4, string.sub(_0x4CD5, _0x2A35, _0x2FB1 - 1))
_0x2A35 = _0x2FB1
end
for _0xA6EC = 1, #_0xB5D4 do
if _0x9EEF or not _0x38C5.Parent then return end
_0x38C5.Text = table.concat(_0xB5D4,"", 1, _0xA6EC)
task.wait(1 / (cps or 26))
end
task.wait(1.6)
for _0xA6EC = #_0xB5D4, 0, -1 do
if _0x9EEF or not _0x38C5.Parent then return end
_0x38C5.Text = table.concat(_0xB5D4,"", 1, _0xA6EC)
task.wait(1 / 46)
end
_0xC2DE = _0xC2DE % #messages + 1
end
end)
return function()
_0x9EEF = true
end
end
local function _0x73F8(_0xA3CE, query)
local _0x9C47: { [number]: any } = {}
local _0x2744 = string.lower(query)
for _0x8CF3, _0x5D5B in ipairs(_0xA3CE.index) do
local _0x8209 = string.lower(_0x5D5B.name ..string.char(32).. _0x5D5B.section ..string.char(32).. _0x5D5B.tabName)
if _0x2744 ==""or string.find(_0x8209, _0x2744, 1, true) then
table.insert(_0x9C47, _0x5D5B)
end
end
table.sort(_0x9C47, function(_0x29DF, _0xD6DD)
return string.lower(_0x29DF.name) < string.lower(_0xD6DD.name)
end)
return _0x9C47
end
function _0x0B7F.focusElement(_0xA3CE, _0x5D5B)
if not _0x5D5B then return end
_0x0B7F.closeSearch(_0xA3CE)
_0x0B7F.selectTab(_0xA3CE, _0x5D5B.tab)
if _0x5D5B.sub then
_0x0B7F.selectSub(_0xA3CE, _0x5D5B.tab, _0x5D5B.sub)
end
task.delay(0.34, function()
local _0x60F4 = _0x5D5B.page
if not _0x60F4 or not _0x60F4.Parent or not _0x5D5B.target.Parent then return end
local _0x7259 = _0x5D5B.target.AbsolutePosition.Y - _0x60F4.AbsolutePosition.Y
local _0x68C8 = math.max(0, _0x60F4.CanvasPosition.Y + _0x7259 - 88)
_0x2259.tween(_0x60F4, { CanvasPosition = Vector2.new(0, _0x68C8) }, _0x94FA.Motion.slow, _0x94FA.Motion.ease)
if _0x5D5B.stroke then
_0xB5EC.flash(_0x5D5B.target, _0x5D5B.stroke)
end
end)
end
function _0x0B7F.closeSearch(_0xA3CE)
if not _0xA3CE.search then return end
local _0x2B23 = _0xA3CE.search.layer
_0xA3CE.search = nil
if _0xA3CE.searchCancel then
pcall(_0xA3CE.searchCancel)
_0xA3CE.searchCancel = nil
end
_0xB5EC.fadeTo(_0x2B23, 1, 0.16)
_0x2259.tween(_0x2B23, { BackgroundTransparency = 1 }, 0.16)
for _0x8CF3, _0x9DE3 in ipairs(_0x2B23:GetDescendants()) do
if _0x9DE3:IsA(string.char(70,114,97,109,101)) and _0x9DE3.Name ==string.char(80,97,110,101,108)then
_0x2259.tween(_0x9DE3, { BackgroundTransparency = 1 }, 0.16)
end
end
task.delay(0.18, function()
if _0x2B23 then _0x2B23:Destroy() end
end)
end
function _0x0B7F.openSearch(_0xA3CE)
if _0xA3CE.search or not _0xA3CE.root then return end
if _0xA3CE.visible == false then _0x0B7F.setVisible(_0xA3CE, true) end
local _0x2B23 = _0x2259.frame(_0xA3CE.root, {
Name =string.char(83,101,97,114,99,104,76,97,121,101,114),
Color = _0x94FA.Color.Overlay,
Size = UDim2.fromScale(1, 1),
Transparency = 1,
ZIndex = 50,
})
_0x2259.tween(_0x2B23, { BackgroundTransparency = 0.55 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
local _0xBB86 = _0x2259.frame(_0x2B23, {
Name =string.char(80,97,110,101,108),
Color = _0x94FA.Color.Surface,
Size = UDim2.fromOffset(486, 396),
Anchor = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 84),
Radius = _0x94FA.Radius.lg,
ZIndex = 51,
})
_0x2259.stroke(_0xBB86, _0x94FA.Color.Border, 1, 0.1)
_0xBB86.BackgroundTransparency = 1
_0x2259.tween(_0xBB86, { BackgroundTransparency = 0 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
local _0xEBD8 = Instance.new(string.char(85,73,83,99,97,108,101))
_0xEBD8.Scale = 0.97
_0xEBD8.Parent = _0xBB86
_0x2259.tween(_0xEBD8, { Scale = 1 }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
local _0x66C2 = _0xEBF2.new(_0xBB86,string.char(115,101,97,114,99,104), 16, _0x94FA.Color.Faint)
_0x66C2.Position = UDim2.fromOffset(16, 16)
local _0x7790 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x7790.Name =string.char(81,117,101,114,121)_0x7790.BackgroundTransparency = 1
_0x7790.BorderSizePixel = 0
_0x7790.ClearTextOnFocus = false
_0x7790.Font = _0x94FA.Font.medium
_0x7790.TextSize = _0x94FA.Text.subtitle
_0x7790.TextColor3 = _0x94FA.Color.Text
_0x7790.TextXAlignment = Enum.TextXAlignment.Left
_0x7790.PlaceholderText =""_0x7790.Text =""_0x7790.Position = UDim2.fromOffset(44, 0)
_0x7790.Size = UDim2.new(1, -96, 0, 48)
_0x7790.ZIndex = 52
_0x7790.Parent = _0xBB86
local _0x1DB8 = _0x2259.text(_0xBB86, {
Name =string.char(72,105,110,116),
Text ="",
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.subtitle,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -96, 0, 48),
Position = UDim2.fromOffset(44, 0),
ZIndex = 52,
})
local _0x45D9 = _0x758B(_0xBB86, {
Name =string.char(69,115,99,97,112,101),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(38, 22),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 13),
Radius = _0x94FA.Radius.xs,
ZIndex = 52,
})
_0x2259.stroke(_0x45D9, _0x94FA.Color.Border, 1, 0.25)
local _0xC886 = _0x2259.text(_0x45D9, {
Name =string.char(76,97,98,101,108),
Text =string.char(69,83,67),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 53,
})
_0x45D9.MouseEnter:Connect(function()
_0x2259.tween(_0x45D9, { BackgroundColor3 = _0x94FA.Color.Elevated }, _0x94FA.Motion.fast)
_0x2259.tween(_0xC886, { TextColor3 = _0x94FA.Color.Text }, _0x94FA.Motion.fast)
end)
_0x45D9.MouseLeave:Connect(function()
_0x2259.tween(_0x45D9, { BackgroundColor3 = _0x94FA.Color.Surface2 }, _0x94FA.Motion.fast)
_0x2259.tween(_0xC886, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
end)
_0x2259.onClick(_0x45D9, function() _0x0B7F.closeSearch(_0xA3CE) end)
_0x2259.frame(_0xBB86, {
Name =string.char(68,105,118,105,100,101,114),
Color = _0x94FA.Color.BorderSoft,
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.fromOffset(0, 48),
ZIndex = 52,
})
local _0xA059 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0xA059.Name =string.char(82,101,115,117,108,116,115)_0xA059.BackgroundTransparency = 1
_0xA059.BorderSizePixel = 0
_0xA059.Position = UDim2.fromOffset(0, 50)
_0xA059.Size = UDim2.new(1, 0, 1, -50)
_0xA059.CanvasSize = UDim2.new()
_0xA059.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0xA059.ScrollBarThickness = 2
_0xA059.ScrollBarImageColor3 = _0x94FA.Color.Border
_0xA059.ZIndex = 52
_0xA059.Parent = _0xBB86
_0x2259.pad(_0xA059, 8, 8, 8, 8)
_0x2259.list(_0xA059, Enum.FillDirection.Vertical, 2)
local _0x4D87 = _0x2259.text(_0xBB86, {
Name =string.char(69,109,112,116,121),
Text =string.char(78,111,32,99,111,109,112,111,110,101,110,116,115,32,109,97,116,99,104,32,116,104,105,115,32,113,117,101,114,121,46),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Faint,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -32, 0, 0),
Anchor = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 96),
Visible = false,
ZIndex = 53,
})
_0x4D87.AutomaticSize = Enum.AutomaticSize.Y
local _0x9E70 = {}
local _0x4ECB = 1
local function _0x0936()
for _0x8CF3, _0x1B9B in ipairs(_0x9E70) do _0x1B9B:Destroy() end
_0x9E70 = {}
local _0xAC27 = _0x73F8(_0xA3CE, _0x7790.Text)
_0x4D87.Visible = #_0xAC27 == 0
_0x4ECB = 1
for _0xC2DE, _0x5D5B in ipairs(_0xAC27) do
if _0xC2DE > 40 then break end
local _0x1B9B = _0x758B(_0xA059, {
Name =string.char(82,111,119).. _0xC2DE,
Color = _0x94FA.Color.Surface2,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 42),
Radius = _0x94FA.Radius.sm,
ZIndex = 53,
})
_0x1B9B.LayoutOrder = _0xC2DE
local _0xF3FE = _0xEBF2.new(_0x1B9B,string.char(99,104,101,118,114,111,110), 12, _0x94FA.Color.Faint, 0.5)
_0xF3FE.Position = UDim2.fromOffset(10, 15)
_0x2259.text(_0x1B9B, {
Text = _0x5D5B.name,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -60, 0, 16),
Position = UDim2.fromOffset(30, 6),
ZIndex = 54,
})
_0x2259.text(_0x1B9B, {
Text = _0x5D5B.tabName ..string.char(32,32,226,128,186,32,32).. _0x5D5B.section,
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -60, 0, 14),
Position = UDim2.fromOffset(30, 22),
ZIndex = 54,
})
_0x1B9B.MouseEnter:Connect(function()
_0x2259.tween(_0x1B9B, { BackgroundTransparency = 0.45 }, _0x94FA.Motion.fast)
end)
_0x1B9B.MouseLeave:Connect(function()
if _0x9E70[_0x4ECB] ~= _0x1B9B then
_0x2259.tween(_0x1B9B, { BackgroundTransparency = 1 }, _0x94FA.Motion.fast)
end
end)
_0x2259.onClick(_0x1B9B, function()
_0x0B7F.focusElement(_0xA3CE, _0x5D5B)
end)
table.insert(_0x9E70, _0x1B9B)
_0x1B9B:SetAttribute(string.char(69,110,116,114,121,73,110,100,101,120), _0xC2DE)
_0xB5EC.appear(_0x1B9B, { _0x146F = _0x94FA.Motion.fast, _0xA6EC = 0.008 })
end
if _0x9E70[_0x4ECB] then
_0x9E70[_0x4ECB].BackgroundTransparency = 0.45
end
_0xA3CE.searchEntries = _0xAC27
end
local function _0xD156(_0xBDE3)
if #_0x9E70 == 0 then return end
if _0x9E70[_0x4ECB] then _0x9E70[_0x4ECB].BackgroundTransparency = 1 end
_0x4ECB = _0x2259.clamp(_0x4ECB + _0xBDE3, 1, #_0x9E70)
local _0x1B9B = _0x9E70[_0x4ECB]
_0x1B9B.BackgroundTransparency = 0.45
local _0xB527 = (_0x4ECB - 1) * 44
local _0x5D9F = _0xB527 + 42
if _0xB527 < _0xA059.CanvasPosition.Y then
_0x2259.tween(_0xA059, { CanvasPosition = Vector2.new(0, _0xB527) }, 0.16)
elseif _0x5D9F > _0xA059.CanvasPosition.Y + _0xA059.AbsoluteWindowSize.Y then
_0x2259.tween(_0xA059, { CanvasPosition = Vector2.new(0, _0x5D9F - _0xA059.AbsoluteWindowSize.Y) }, 0.16)
end
end
_0xA3CE.search = { _0x2B23 = _0x2B23, _0xBB86 = _0xBB86, _0x7790 = _0x7790, _0xA059 = _0xA059 }
_0xA3CE.searchCancel = _0x458D(_0x1DB8, _0xB4F7, 30)
local _0x18D7 = _0x7790:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(function()
_0x1DB8.Visible = _0x7790.Text ==""if _0xA3CE.searchCancel then
_0xA3CE.searchCancel()
_0xA3CE.searchCancel = nil
end
_0x0936()
end)
local _0x7BD7 = _0x3440.InputBegan:Connect(function(input, processed)
if not _0xA3CE.search then return end
if processed then return end
if input.KeyCode == Enum.KeyCode.Down then
_0xD156(1)
elseif input.KeyCode == Enum.KeyCode.Up then
_0xD156(-1)
elseif input.KeyCode == Enum.KeyCode.Return then
local _0x5D5B = _0xA3CE.searchEntries and _0xA3CE.searchEntries[_0x4ECB]
if _0x5D5B then _0x0B7F.focusElement(_0xA3CE, _0x5D5B) end
elseif input.KeyCode == Enum.KeyCode.Escape then
_0x0B7F.closeSearch(_0xA3CE)
end
end)
local _0x2115 = _0x2B23.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 then
_0x0B7F.closeSearch(_0xA3CE)
end
end)
_0x2B23.Destroying:Connect(function()
_0x18D7:Disconnect()
_0x7BD7:Disconnect()
_0x2115:Disconnect()
end)
_0x0936()
task.defer(function()
if _0x7790.Parent then
_0x7790:CaptureFocus()
end
end)
end
function _0x0B7F.setupToggleKey(_0xA3CE)
local _0x178C = _0xA3CE.opts.ToggleKeyName orstring.char(82,105,103,104,116,83,104,105,102,116)local _0xB60F = Enum.KeyCode[_0x178C] or Enum.KeyCode.RightShift
_0xA3CE.toggleKeyName = tostring(_0xB60F.Name)
local _0x4FF0 = _0x3440.InputBegan:Connect(function(input, processed)
if processed then return end
if input.KeyCode == _0xB60F then
_0x0B7F.setVisible(_0xA3CE, not _0xA3CE.visible)
end
end)
_0xA3CE.jan:Add(_0x4FF0)
end
local _0x1E8C
function _0x0B7F.destroy(_0xA3CE)
_0xA3CE.destroyed = true
_0xA3CE.cursorOn = false
pcall(function() _0x1E8C.Restore(_0xA3CE) end)
_0x0B7F.stopReveal(_0xA3CE)
_0x0B7F.holdCursor(_0xA3CE, false)
if _0xA3CE.search then _0x0B7F.closeSearch(_0xA3CE) end
if _0xA3CE.jan then _0xA3CE.jan:Clean() end
if _0xA3CE.root then
pcall(function() _0xA3CE.root:Destroy() end)
end
_0xA3CE.root = nil
_0xA3CE.tabs = {}
_0xA3CE.index = {}
end
local function _0x0C71(_0xCA56, subName)
local _0xD73D: any
if subName then
for _0x8CF3, _0x5D5B in ipairs(_0xCA56.subs) do
if _0x5D5B.name == subName then
_0xD73D = _0x5D5B
break
end
end
end
_0xD73D = _0xD73D or _0xCA56.subs[_0xCA56.active or 1]
return _0xD73D, _0xD73D.frame
end
local function _0xFFD1(_0xCA56, subName, _0x38C5, _0x68C8, _0x81CC)
local _0xA3CE = _0xCA56.state
local _0xD73D: any = _0x0C71(_0xCA56, subName)
local _0x5D5B: { [string]: any } = {
_0x5ADB = _0x38C5,
section = _0xD73D.frame:GetAttribute(string.char(83,101,99,116,105,111,110,78,97,109,101)) orstring.char(79,118,101,114,118,105,101,119),
tabName = _0xCA56.name,
tab = _0xCA56,
_0xD73D = _0xD73D.index,
_0x60F4 = _0xD73D.frame,
_0x68C8 = _0x68C8,
_0x81CC = _0x81CC,
}
table.insert(_0xA3CE.index, _0x5D5B)
end
function _0x0B7F.flag(_0xA3CE, _0x5ADB, default, _0x1B11)
if not _0x5ADB then return nil end
local _0xCA56 = {
_0x5ADB = _0x5ADB,
_0xDF5E = default,
default = default,
_0x1B11 = _0x1B11,
_0x5FB5 = type(default),
}
_0xA3CE.flags[_0x5ADB] = _0xCA56
return _0xCA56
end
function _0x0B7F.commit(_0xA3CE, _0xCA56, _0xDF5E, silent)
if not _0xCA56 then return end
_0xCA56.value = _0xDF5E
if not silent and _0xCA56.apply then
pcall(_0xCA56.apply, _0xDF5E)
end
if not silent and _0xA3CE.onFlagChanged then
_0xA3CE.onFlagChanged(_0xCA56.name, _0xDF5E)
end
end
function _0x0B7F.section(_0xCA56, _0x4645, subtitle, iconName, subName)
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, subName)
_0x385F:SetAttribute(string.char(83,101,99,116,105,111,110,78,97,109,101), _0x4645 orstring.char(79,118,101,114,118,105,101,119))
local _0x703A = _0x2259.frame(_0x385F, {
Name =string.char(83,101,99,116,105,111,110,95).. (_0x4645 orstring.char(79,118,101,114,118,105,101,119)),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, subtitle and 42 or 28),
ZIndex = 8,
})
_0x703A.LayoutOrder = #_0x385F:GetChildren()
if iconName then
local _0xC96B = _0xEBF2.new(_0x703A, iconName, 14, _0x94FA.Color.Accent, 0)
_0xC96B.Position = UDim2.fromOffset(0, 4)
end
local _0x7259 = iconName and 22 or 0
_0x2259.text(_0x703A, {
Name =string.char(84,105,116,108,101),
Text = _0x4645 or"",
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -_0x7259, 0, 18),
Position = UDim2.fromOffset(_0x7259, 1),
ZIndex = 9,
})
if subtitle then
_0x2259.text(_0x703A, {
Name =string.char(83,117,98,116,105,116,108,101),
Text = subtitle,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.new(1, -_0x7259, 0, 16),
Position = UDim2.fromOffset(_0x7259, 19),
ZIndex = 9,
})
end
_0xFFD1(_0xCA56, subName, _0x4645 orstring.char(79,118,101,114,118,105,101,119), _0x703A, nil)
return _0x703A
end
function _0x0B7F.paragraph(_0xCA56, _0x8A85, subName)
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, subName)
local _0xD84A, _0x81CC = _0x0B7F.card(_0x385F, { Size = UDim2.new(1, 0, 0, 0), Color = _0x94FA.Color.Surface })
_0xD84A.AutomaticSize = Enum.AutomaticSize.Y
_0xD84A.LayoutOrder = #_0x385F:GetChildren()
_0x2259.pad(_0xD84A, 14, 12, 14, 12)
local _0x38C5 = _0x2259.text(_0xD84A, {
Text = _0x8A85,
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, 0, 0, 0),
ZIndex = 9,
})
_0x38C5.AutomaticSize = Enum.AutomaticSize.Y
_0xFFD1(_0xCA56, subName, _0x8A85:sub(1, 34), _0xD84A, _0x81CC)
return _0xD84A
end
function _0x0B7F.divider(_0xCA56, subName)
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, subName)
local _0x2925 = _0x2259.frame(_0x385F, {
Color = _0x94FA.Color.BorderSoft,
Size = UDim2.new(1, 0, 0, 1),
Transparency = 0.2,
ZIndex = 8,
})
_0x2925.LayoutOrder = #_0x385F:GetChildren()
return _0x2925
end
local function _0x7668(_0xCA56, subName, _0x38C5, _0x12D6, _0x12F3, rightInset)
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, subName)
local _0xD84A, _0x81CC = _0x0B7F.card(_0x385F, { Size = UDim2.new(1, 0, 0, _0x12F3 or (_0x12D6 and 58 or 46)) })
_0xD84A.LayoutOrder = #_0x385F:GetChildren()
local _0x4368 = rightInset or 42
local _0x4645 = _0x2259.text(_0xD84A, {
Name =string.char(82,111,119,84,105,116,108,101),
Text = _0x38C5,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -(14 + _0x4368), 0, _0x12D6 and 16 or 20),
Position = UDim2.fromOffset(14, _0x12D6 and 11 or 13),
ZIndex = 9,
})
_0x4645.TextTruncate = Enum.TextTruncate.AtEnd
if _0x12D6 then
local _0x4272 = _0x2259.text(_0xD84A, {
Name =string.char(82,111,119,68,101,115,99,114,105,112,116,105,111,110),
Text = _0x12D6,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.new(1, -(14 + _0x4368), 0, 16),
Position = UDim2.fromOffset(14, 29),
ZIndex = 9,
})
_0x4272.TextTruncate = Enum.TextTruncate.AtEnd
end
_0xFFD1(_0xCA56, subName, _0x38C5, _0xD84A, _0x81CC)
return _0xD84A, _0x81CC, _0x4645
end
local function _0x257F(_0xD84A, _0xAF3D, _0x81CC)
local _0x024F = _0xD84A.BackgroundColor3
local _0x6354 = _0xD84A.BackgroundTransparency
local _0x5CB7, _0x0E51
if _0x81CC then
_0x5CB7 = _0x81CC.Color
_0x0E51 = _0x81CC.Transparency
end
_0xD84A.MouseEnter:Connect(function()
if _0xD84A:GetAttribute(string.char(68,105,115,97,98,108,101,100)) then return end
_0x2259.tween(_0xD84A, { BackgroundColor3 = _0x94FA.Color.Surface2 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
if _0x81CC then
_0x2259.tween(_0x81CC, { Color = _0x94FA.Color.Accent, Transparency = 0.55 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
end
end)
_0xD84A.MouseLeave:Connect(function()
_0x2259.tween(_0xD84A, { BackgroundColor3 = _0x024F, BackgroundTransparency = _0x6354 }, _0x94FA.Motion.slow)
if _0xAF3D then _0x2259.tween(_0xAF3D, { Scale = 1 }, _0x94FA.Motion.fast) end
if _0x81CC then
_0x2259.tween(_0x81CC, { Color = _0x5CB7, Transparency = _0x0E51 }, _0x94FA.Motion.slow)
end
end)
end
function _0x0B7F.button(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A, _0x81CC, _0x4645 = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(65,99,116,105,111,110), _0xAF26.Description, 48)
_0x4645.TextColor3 = _0xAF26.Danger and _0x94FA.Color.Danger or _0x94FA.Color.Text
local _0xF3FE = _0xEBF2.new(_0xD84A,string.char(99,104,101,118,114,111,110), 13, _0xAF26.Danger and _0x94FA.Color.Danger or _0x94FA.Color.Faint, 0.25)
_0xF3FE.AnchorPoint = Vector2.new(1, 0.5)
_0xF3FE.Position = UDim2.new(1, -14, 0.5, 0)
local _0xAF3D = Instance.new(string.char(85,73,83,99,97,108,101))
_0xAF3D.Parent = _0xD84A
local _0x32B4 = _0xAF26.Disabled == true
if _0x32B4 then
_0xD84A:SetAttribute(string.char(68,105,115,97,98,108,101,100), true)
_0xD84A.BackgroundTransparency = 0.5
_0x4645.TextColor3 = _0x94FA.Color.Faint
_0xF3FE.Visible = false
end
local _0xD411 = _0xAF26.Variant ==string.char(97,99,99,101,110,116)if _0xD411 then
_0xD84A.BackgroundColor3 = _0x94FA.Color.Accent
_0x4645.TextColor3 = _0x94FA.Color.AccentText
_0xF3FE.Visible = false
_0x81CC.Color = _0x94FA.Color.AccentHover
_0x81CC.Transparency = 0.25
local _0x4272 = _0xD84A:FindFirstChild(string.char(82,111,119,68,101,115,99,114,105,112,116,105,111,110))
if _0x4272 then
_0x4272.TextColor3 = _0x94FA.Color.AccentText
_0x4272.TextTransparency = 0.25
end
end
if _0xAF26.Icon then
local _0xC96B = _0xEBF2.new(_0xD84A, _0xAF26.Icon, 14, _0xD411 and _0x94FA.Color.AccentText or _0x94FA.Color.Muted)
_0xC96B.Position = UDim2.fromOffset(14, 17)
_0x4645.Position = UDim2.fromOffset(38, _0xAF26.Description and 11 or 13)
_0x4645.Size = UDim2.new(1, -66, 0, _0xAF26.Description and 16 or 20)
local _0x4272 = _0xD84A:FindFirstChild(string.char(82,111,119,68,101,115,99,114,105,112,116,105,111,110))
if _0x4272 then _0x4272.Position = UDim2.fromOffset(38, 29) end
end
if _0xAF26.Badge then
local _0x975E = _0x2259.frame(_0xD84A, {
Name =string.char(66,97,100,103,101),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(24, 18),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -34, 0.5, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 9,
})
_0x2259.text(_0x975E, {
Text = tostring(_0xAF26.Badge),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 10,
})
end
local _0x448C = false
if _0xAF26.Variant ==string.char(108,111,97,100,105,110,103)and not _0x32B4 then
local _0x071C = {}
for _0xC2DE = 1, 3 do
local _0xA138 = _0x2259.frame(_0xD84A, {
Name =string.char(68,111,116).. _0xC2DE,
Color = _0x94FA.Color.Accent,
Size = UDim2.fromOffset(5, 5),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -18 - (3 - _0xC2DE) * 9, 0.5, 0),
Radius = _0x94FA.Radius.pill,
Transparency = 1,
ZIndex = 9,
})
_0x071C[_0xC2DE] = _0xA138
end
local _0x4FF0
_0x4FF0 = _0x21FC.Heartbeat:Connect(function()
if not _0xD84A.Parent then
_0x4FF0:Disconnect()
return
end
if not _0x448C then return end
for _0xC2DE, _0xA138 in ipairs(_0x071C) do
local _0x8AC9 = (os.clock() * 3 + _0xC2DE * 0.4) % 2
_0xA138.BackgroundTransparency = _0x8AC9 > 1 and 0.7 or 0.05
end
end)
_0xCA56.state.jan:Add(_0x4FF0)
end
if not _0x32B4 then
_0x257F(_0xD84A, _0xAF3D, _0x81CC)
_0xD84A.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xB5EC.press(_0xAF3D, 0.015)
end
end)
local _0x4FF0 = _0xD84A.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
if _0xAF26.Variant ==string.char(108,111,97,100,105,110,103)then
_0x448C = true
task.delay(1.4, function() _0x448C = false end)
end
if _0xAF26.Callback then
local _0x3553, _0x0024 = pcall(_0xAF26.Callback)
if not _0x3553 then
_0x0B7F.notify(_0xCA56.state, { Title =string.char(65,99,116,105,111,110,32,102,97,105,108,101,100), Text = tostring(_0x0024), Type =string.char(101,114,114,111,114)})
end
end
end)
_0xCA56.state.jan:Add(_0x4FF0)
end
return _0xD84A
end
function _0x0B7F.toggle(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(84,111,103,103,108,101), _0xAF26.Description, _0xAF26.Description and 56 or 46)
local _0xECE4 = _0x2259.frame(_0xD84A, {
Name =string.char(84,114,97,99,107),
Color = _0x94FA.Color.Border,
Size = UDim2.fromOffset(40, 22),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
_0x2259.stroke(_0xECE4, _0x94FA.Color.Border, 1, 0.55)
local _0xC594 = _0x2259.frame(_0xECE4, {
Name =string.char(75,110,111,98),
Color = _0x94FA.Color.Text,
Size = UDim2.fromOffset(16, 16),
Position = UDim2.fromOffset(3, 3),
Radius = _0x94FA.Radius.pill,
ZIndex = 11,
})
local _0xDF5E = _0xAF26.Default == true
local _0x32B4 = _0xAF26.Disabled == true
local _0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0xDF5E, function(_0x88C1)
_0xDF5E = _0x88C1
_0x2259.tween(_0xC594, { Position = UDim2.fromOffset(_0x88C1 and 21 or 3, 3) }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
_0x2259.tween(_0xECE4, { BackgroundColor3 = _0x88C1 and _0x94FA.Color.Accent or _0x94FA.Color.Border }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0x88C1) end
end)
_0xC594.Position = UDim2.fromOffset(_0xDF5E and 21 or 3, 3)
_0xECE4.BackgroundColor3 = _0xDF5E and _0x94FA.Color.Accent or _0x94FA.Color.Border
if _0x32B4 then
_0xD84A.BackgroundTransparency = 0.35
_0xECE4.BackgroundTransparency = 0.45
_0xC594.BackgroundTransparency = 0.45
else
_0x257F(_0xD84A, nil)
_0xD84A.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x88C1 = not _0xDF5E
if _0x6DB9 then _0x6DB9.value = _0x88C1 end
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, false)
if not _0x6DB9 then
_0xDF5E = _0x88C1
_0xECE4.BackgroundColor3 = _0x88C1 and _0x94FA.Color.Accent or _0x94FA.Color.Border
_0xC594.Position = UDim2.fromOffset(_0x88C1 and 21 or 3, 3)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0x88C1) end
end
end)
end
return {
Get = function() return _0xDF5E end,
Set = function(_0x88C1, silent) _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, silent) end,
}
end
function _0x0B7F.slider(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(83,108,105,100,101,114), _0xAF26.Description, _0xAF26.Description and 74 or 64)
local _0x14E9 = _0xAF26.Min or 0
local _0x23E8 = _0xAF26.Max or 100
local _0xA6EC = _0xAF26.Step or 1
local _0xE77B = _0xAF26.Suffix or""local _0xDF5E = _0x2259.clamp(_0xAF26.Default or _0x14E9, _0x14E9, _0x23E8)
local _0xB6CC = _0x2259.text(_0xD84A, {
Name =string.char(86,97,108,117,101),
Text = _0x2259.roundDisplay(_0xDF5E, _0xA6EC) .. _0xE77B,
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(80, 20),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 12),
ZIndex = 10,
})
local _0xECE4 = _0x2259.frame(_0xD84A, {
Name =string.char(84,114,97,99,107),
Color = _0x94FA.Color.Border,
Size = UDim2.new(1, -28, 0, 4),
Position = UDim2.new(0, 14, 1, -18),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
_0xECE4.Active = true
local _0xF8BA = _0x2259.frame(_0xECE4, {
Name =string.char(70,105,108,108),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromScale(0, 1),
Radius = _0x94FA.Radius.pill,
ZIndex = 11,
})
_0x94FA.Bind(_0xF8BA,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51))
local _0xC594 = _0x2259.frame(_0xECE4, {
Name =string.char(75,110,111,98),
Color = _0x94FA.Color.Text,
Size = UDim2.fromOffset(12, 12),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 12,
})
local _0xE5EA = _0x2259.frame(_0xC594, {
Name =string.char(82,105,110,103),
Color = _0x94FA.Color.Accent,
Transparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 11,
})
_0x2259.corner(_0xE5EA, _0x94FA.Radius.pill)
_0x2259.stroke(_0xE5EA, _0x94FA.Color.Accent, 1, 1)
local _0x640A = 6
local _0xA4FD = _0x2259.frame(_0xD84A, {
Name =string.char(71,114,97,98),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -16, 0, 22),
Position = UDim2.new(0, 8, 1, -27),
ZIndex = 14,
})
_0xA4FD.Active = true
local _0x32B4 = _0xAF26.Disabled == true
local function _0xF1D0(_0x4E94)
return UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 0.5, 0)
end
local function _0xF28D(_0x88C1, animate)
local _0x4E94 = (_0x23E8 - _0x14E9 == 0) and 0 or (_0x88C1 - _0x14E9) / (_0x23E8 - _0x14E9)
local _0x68C8 = _0xF1D0(_0x4E94)
if animate then
_0x2259.tween(_0xF8BA, { Size = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 1, 0) }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0xC594, { Position = _0x68C8 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
else
_0xF8BA.Size = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 1, 0)
_0xC594.Position = _0x68C8
end
_0xB6CC.Text = _0x2259.roundDisplay(_0x88C1, _0xA6EC) .. _0xE77B
end
local _0x6DB9
_0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0xDF5E, function(_0x88C1)
local _0xD7CC = tonumber(_0x88C1)
if _0xD7CC == nil and type(_0x88C1) ==string.char(115,116,114,105,110,103)and _0xAF26.Alias then _0xD7CC = tonumber(_0xAF26.Alias[_0x88C1]) end
if _0xD7CC == nil then _0xD7CC = tonumber(_0xAF26.Default) or _0x14E9 end
_0xDF5E = _0x2259.clamp(_0xD7CC, _0x14E9, _0x23E8)
if _0x6DB9 then _0x6DB9.value = _0xDF5E end
_0xF28D(_0xDF5E, true)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0xDF5E) end
end)
_0xF28D(_0xDF5E, false)
if _0x32B4 then
_0xD84A.BackgroundTransparency = 0.35
_0xECE4.BackgroundTransparency = 0.45
_0xC594.BackgroundTransparency = 0.45
else
_0x257F(_0xD84A, nil)
local _0xCBA5 = false
local function _0xA73D(inputX)
local _0x176F = math.max(_0xECE4.AbsoluteSize.X, 1)
local _0x064C = math.max(_0x176F - 2 * _0x640A, 1)
local _0x74C2 = (inputX - _0xECE4.AbsolutePosition.X - _0x640A) / _0x064C
local _0x88C1 = _0x2259.clamp(_0x2259.snap(_0x14E9 + _0x2259.clamp(_0x74C2, 0, 1) * (_0x23E8 - _0x14E9), _0xA6EC), _0x14E9, _0x23E8)
if _0x88C1 == _0xDF5E then return end
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, false)
if not _0x6DB9 then
_0xDF5E = _0x88C1
_0xF28D(_0xDF5E, false)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0xDF5E) end
end
end
local function _0xE584(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = true
_0xA73D(input.Position.X)
end
end
_0xA4FD.InputBegan:Connect(_0xE584)
_0xECE4.InputBegan:Connect(_0xE584)
_0xCA56.state.jan:Add(_0x3440.InputChanged:Connect(function(input)
if not _0xCBA5 then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xA73D(input.Position.X)
end
end))
_0xCA56.state.jan:Add(_0x3440.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = false
end
end))
_0xA4FD.MouseEnter:Connect(function()
_0x2259.tween(_0xE5EA, { BackgroundTransparency = 0.75 }, _0x94FA.Motion.fast)
end)
_0xA4FD.MouseLeave:Connect(function()
_0x2259.tween(_0xE5EA, { BackgroundTransparency = 1 }, _0x94FA.Motion.fast)
end)
end
return {
Get = function() return _0xDF5E end,
Set = function(_0x88C1, silent) _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, silent) end,
}
end
function _0x0B7F.segmented(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xDBF5 = _0xAF26.Options or {}
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(84,97,98,115), _0xAF26.Description, _0xAF26.Description and 82 or 72, 24)
local _0x2590 = _0x2259.frame(_0xD84A, {
Name =string.char(83,101,103,109,101,110,116,115),
Color = _0x94FA.Color.Sunken,
Size = UDim2.new(1, -28, 0, 30),
Position = UDim2.fromOffset(14, _0xAF26.Description and 48 or 38),
Radius = _0x94FA.Radius.sm,
ZIndex = 9,
})
_0x2259.stroke(_0x2590, _0x94FA.Color.BorderSoft, 1, 0.4)
local _0x6B29 = 3
local _0x943E = _0x2259.frame(_0x2590, {
Name =string.char(73,110,100,105,99,97,116,111,114),
Color = _0x94FA.Color.Surface2,
Size = UDim2.new(1 / math.max(1, #_0xDBF5), -_0x6B29 * 2, 1, -_0x6B29 * 2),
Position = UDim2.fromOffset(_0x6B29, _0x6B29),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
_0x2259.stroke(_0x943E, _0x94FA.Color.Border, 1, 0.35)
local _0x6508 = {}
local _0x82D4 = 1
for _0xC2DE, option in ipairs(_0xDBF5) do
local _0x38C5 = type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)
local _0xE3A8 = _0x758B(_0x2590, {
Name =string.char(83,101,103,109,101,110,116,95).. _0xC2DE,
Color = _0x94FA.Color.Sunken,
Transparency = 1,
Size = UDim2.new(1 / math.max(1, #_0xDBF5), 0, 1, 0),
Position = UDim2.fromScale((_0xC2DE - 1) / math.max(1, #_0xDBF5), 0),
Radius = _0x94FA.Radius.xs,
ZIndex = 11,
})
local _0x8A85 = _0x2259.text(_0xE3A8, {
Text = _0x38C5,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 12,
})
_0x8A85.TextTruncate = Enum.TextTruncate.AtEnd
_0xE3A8.MouseEnter:Connect(function()
if _0x82D4 ~= _0xC2DE then _0x2259.tween(_0x8A85, { TextColor3 = _0x94FA.Color.Text }, _0x94FA.Motion.fast) end
end)
_0xE3A8.MouseLeave:Connect(function()
if _0x82D4 ~= _0xC2DE then _0x2259.tween(_0x8A85, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast) end
end)
_0x6508[_0xC2DE] = { _0xE3A8 = _0xE3A8, _0x38C5 = _0x8A85, _0x5ADB = _0x38C5 }
end
local _0x6DB9 = nil
local function _0xF28D(_0xC2DE, animate)
_0x82D4 = _0xC2DE
for buttonIndex, _0x5D5B in ipairs(_0x6508) do
_0x2259.tween(_0x5D5B.label, { TextColor3 = buttonIndex == _0xC2DE and _0x94FA.Color.Text or _0x94FA.Color.Muted }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
end
local _0x68C8 = UDim2.new((_0xC2DE - 1) / math.max(1, #_0x6508), _0x6B29, 0, _0x6B29)
if animate then
_0x2259.tween(_0x943E, { Position = _0x68C8 }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
else
_0x943E.Position = _0x68C8
end
end
for _0xC2DE, _0x5D5B in ipairs(_0x6508) do
_0x2259.onClick(_0x5D5B.button, function()
if _0x82D4 == _0xC2DE then return end
_0xF28D(_0xC2DE, true)
if _0x6DB9 then _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x5D5B.name, false) end
end)
end
local _0xC687 = 1
for _0xC2DE, _0x5D5B in ipairs(_0x6508) do
if _0x5D5B.name == _0xAF26.Default then _0xC687 = _0xC2DE end
end
_0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0x6508[_0xC687] and _0x6508[_0xC687].name or nil, function(_0xDF5E)
for _0xC2DE, _0x5D5B in ipairs(_0x6508) do
if _0x5D5B.name == _0xDF5E then _0xF28D(_0xC2DE, true) end
end
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0xDF5E) end
end)
_0xF28D(_0xC687, false)
return {
Get = function() return _0x6508[_0x82D4] and _0x6508[_0x82D4].name end,
Set = function(_0xDF5E, silent)
for _0xC2DE, _0x5D5B in ipairs(_0x6508) do
if _0x5D5B.name == _0xDF5E then
_0xF28D(_0xC2DE, false)
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0xDF5E, silent)
return
end
end
end,
}
end
function _0x0B7F.chips(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xDBF5 = _0xAF26.Options or {}
local _0xB463 = math.max(1, math.min(_0xAF26.Columns or 3, 4))
local _0x9E70 = math.max(1, math.ceil(#_0xDBF5 / _0xB463))
local _0xCB5E = 6
local _0x62CB = 26
local _0x5D00 = _0x9E70 * _0x62CB + (_0x9E70 - 1) * _0xCB5E
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(79,112,116,105,111,110,115), _0xAF26.Description, (_0xAF26.Description and 48 or 38) + _0x5D00, 24)
local _0x703A = _0x2259.frame(_0xD84A, {
Name =string.char(67,104,105,112,115),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, _0x5D00),
Position = UDim2.fromOffset(14, _0xAF26.Description and 46 or 36),
ZIndex = 9,
})
local _0x6526 = Instance.new(string.char(85,73,71,114,105,100,76,97,121,111,117,116))
_0x6526.Name =string.char(67,104,105,112,115,76,97,121,111,117,116)_0x6526.CellSize = UDim2.new(1 / _0xB463, -(_0xCB5E * (_0xB463 - 1)) / _0xB463, 0, _0x62CB)
_0x6526.CellPadding = UDim2.fromOffset(_0xCB5E, _0xCB5E)
_0x6526.FillDirection = Enum.FillDirection.Horizontal
_0x6526.FillDirectionMaxCells = _0xB463
_0x6526.SortOrder = Enum.SortOrder.LayoutOrder
_0x6526.Parent = _0x703A
local _0x4ECB = {}
local _0x8F2C = {}
local _0x6DB9 = nil
local function _0x0936()
for _0x5ADB, chip in pairs(_0x8F2C) do
local _0xD89D = _0x4ECB[_0x5ADB] == true
_0x2259.tween(chip.button, { BackgroundColor3 = _0xD89D and _0x94FA.Color.Accent or _0x94FA.Color.Sunken }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
_0x2259.tween(chip.stroke, { Color = _0xD89D and _0x94FA.Color.Accent or _0x94FA.Color.Border, Transparency = _0xD89D and 0.4 or 0.5 }, _0x94FA.Motion.fast)
_0x2259.tween(chip.label, { TextColor3 = _0xD89D and _0x94FA.Color.AccentText or _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
end
end
for _0x8CF3, option in ipairs(_0xDBF5) do
local _0x5ADB = type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)
local _0xE3A8 = _0x758B(_0x703A, {
Name =string.char(67,104,105,112,95).. _0x5ADB,
Color = _0x94FA.Color.Sunken,
Size = UDim2.new(1 / _0xB463, -(_0xCB5E * (_0xB463 - 1)) / _0xB463, 0, _0x62CB),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
local _0x81CC = _0x2259.stroke(_0xE3A8, _0x94FA.Color.Border, 1, 0.5)
local _0x38C5 = _0x2259.text(_0xE3A8, {
Text = _0x5ADB,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -12, 1, 0),
Position = UDim2.fromOffset(6, 0),
ZIndex = 11,
})
_0xE3A8.LayoutOrder = #_0xDBF5
for _0x8CF3, option in ipairs(_0xDBF5) do
if (type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)) == _0x5ADB then
_0xE3A8.LayoutOrder = table.find(_0xDBF5, option) or 1
end
end
_0x8F2C[_0x5ADB] = { _0xE3A8 = _0xE3A8, _0x81CC = _0x81CC, _0x38C5 = _0x38C5 }
_0x2259.onClick(_0xE3A8, function()
_0x4ECB[_0x5ADB] = not _0x4ECB[_0x5ADB]
if _0x4ECB[_0x5ADB] then _0x4ECB[_0x5ADB] = true end
_0x0936()
if _0x6DB9 then _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x0B7F.chipsValue(_0x4ECB), false) end
end)
end
local _0xCF6A = _0xAF26.Default or {}
for _0x8CF3, _0x5ADB in ipairs(_0xCF6A) do _0x4ECB[_0x5ADB] = true end
_0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0x0B7F.chipsValue(_0x4ECB), function(_0xDF5E)
_0x4ECB = {}
if type(_0xDF5E) ==string.char(116,97,98,108,101)then
for _0x5ADB, _0xD89D in pairs(_0xDF5E) do
if _0xD89D == true then _0x4ECB[_0x5ADB] = true end
end
end
_0x0936()
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0x0B7F.chipsValue(_0x4ECB)) end
end)
_0x0936()
return {
Get = function() return _0x0B7F.chipsValue(_0x4ECB) end,
Set = function(_0xDF5E, silent)
_0x4ECB = {}
for _0x5ADB, _0xD89D in pairs(_0xDF5E or {}) do
if _0xD89D == true then _0x4ECB[_0x5ADB] = true end
end
_0x0936()
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x0B7F.chipsValue(_0x4ECB), silent)
end,
}
end
function _0x0B7F.chipsValue(_0x4ECB)
local _0xD0AC = {}
for _0x5ADB, _0xD89D in pairs(_0x4ECB) do
_0xD0AC[_0x5ADB] = _0xD89D == true
end
return _0xD0AC
end
function _0x0B7F.sliderInput(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(83,108,105,100,101,114), _0xAF26.Description, _0xAF26.Description and 78 or 68, 108)
local _0x14E9 = _0xAF26.Min or 0
local _0x23E8 = _0xAF26.Max or 100
local _0xA6EC = _0xAF26.Step or 1
local _0xDF5E = _0x2259.clamp(_0xAF26.Default or _0x14E9, _0x14E9, _0x23E8)
local _0x7790 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x7790.Name =string.char(86,97,108,117,101)_0x7790.BackgroundColor3 = _0x94FA.Color.Sunken
_0x7790.BorderSizePixel = 0
_0x7790.ClearTextOnFocus = false
_0x7790.Font = _0x94FA.Font.medium
_0x7790.TextSize = _0x94FA.Text.small
_0x7790.TextColor3 = _0x94FA.Color.Text
_0x7790.Text = _0x2259.roundDisplay(_0xDF5E, _0xA6EC)
_0x7790.TextXAlignment = Enum.TextXAlignment.Center
_0x7790.Size = UDim2.fromOffset(62, 28)
_0x7790.AnchorPoint = Vector2.new(1, 0)
_0x7790.Position = UDim2.new(1, -78, 0, _0xAF26.Description and 11 or 13)
_0x7790.ZIndex = 10
_0x7790.Parent = _0xD84A
_0x2259.corner(_0x7790, _0x94FA.Radius.xs)
local _0xE990 = _0x2259.stroke(_0x7790, _0x94FA.Color.Border, 1, 0.3)
local _0x1B11 = _0x758B(_0xD84A, {
Name =string.char(65,112,112,108,121),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(56, 28),
Position = UDim2.new(1, -70, 0, _0xAF26.Description and 11 or 13),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
_0x2259.stroke(_0x1B11, _0x94FA.Color.Border, 1, 0.4)
local _0x29BC = _0x2259.text(_0x1B11, {
Text =string.char(83,101,116),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0xECE4 = _0x2259.frame(_0xD84A, {
Name =string.char(84,114,97,99,107),
Color = _0x94FA.Color.Border,
Size = UDim2.new(1, -28, 0, 4),
Position = UDim2.new(0, 14, 1, -16),
Radius = _0x94FA.Radius.pill,
ZIndex = 9,
})
_0xECE4.Active = true
local _0xF8BA = _0x2259.frame(_0xECE4, {
Name =string.char(70,105,108,108),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromScale(0, 1),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
local _0x0DB8 = _0x2259.frame(_0xECE4, {
Name =string.char(84,104,117,109,98),
Color = _0x94FA.Color.Text,
Size = UDim2.fromOffset(12, 12),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 11,
})
local _0x640A = 6
local _0xA4FD = _0x2259.frame(_0xD84A, {
Name =string.char(71,114,97,98),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -16, 0, 22),
Position = UDim2.new(0, 8, 1, -25),
ZIndex = 14,
})
_0xA4FD.Active = true
local function _0xF28D(_0x88C1, animate)
local _0x4E94 = (_0x23E8 - _0x14E9 == 0) and 0 or (_0x88C1 - _0x14E9) / (_0x23E8 - _0x14E9)
local _0x68C8 = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 0.5, 0)
if animate then
_0x2259.tween(_0xF8BA, { Size = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 1, 0) }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0x0DB8, { Position = _0x68C8 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
else
_0xF8BA.Size = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 1, 0)
_0x0DB8.Position = _0x68C8
end
_0x7790.Text = _0x2259.roundDisplay(_0x88C1, _0xA6EC)
end
local _0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0xDF5E, function(_0x88C1)
_0xDF5E = _0x2259.clamp(tonumber(_0x88C1) or _0xDF5E, _0x14E9, _0x23E8)
_0xF28D(_0xDF5E, true)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0xDF5E) end
end)
_0xF28D(_0xDF5E, false)
local function _0xE11A()
local _0x88B0 = tonumber(_0x7790.Text)
if not _0x88B0 then
_0xF28D(_0xDF5E, true)
return
end
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x2259.clamp(_0x2259.snap(_0x88B0, _0xA6EC), _0x14E9, _0x23E8), false)
end
local _0xCBA5 = false
local function _0xA73D(inputX)
local _0x176F = math.max(_0xECE4.AbsoluteSize.X, 1)
local _0x064C = math.max(_0x176F - 2 * _0x640A, 1)
local _0x74C2 = (inputX - _0xECE4.AbsolutePosition.X - _0x640A) / _0x064C
local _0x88C1 = _0x2259.clamp(_0x2259.snap(_0x14E9 + _0x2259.clamp(_0x74C2, 0, 1) * (_0x23E8 - _0x14E9), _0xA6EC), _0x14E9, _0x23E8)
if _0x88C1 == _0xDF5E then return end
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, false)
end
local function _0xE584(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = true
_0xA73D(input.Position.X)
end
end
_0xA4FD.InputBegan:Connect(_0xE584)
_0xECE4.InputBegan:Connect(_0xE584)
_0xCA56.state.jan:Add(_0x3440.InputChanged:Connect(function(input)
if not _0xCBA5 then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xA73D(input.Position.X)
end
end))
_0xCA56.state.jan:Add(_0x3440.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = false
end
end))
_0x7790.Focused:Connect(function() _0x2259.tween(_0xE990, { Color = _0x94FA.Color.Accent, Transparency = 0 }, _0x94FA.Motion.fast) end)
_0x7790.FocusLost:Connect(function(enterPressed)
_0x2259.tween(_0xE990, { Color = _0x94FA.Color.Border, Transparency = 0.3 }, _0x94FA.Motion.fast)
if enterPressed then _0xE11A() end
end)
_0x2259.onClick(_0x1B11, _0xE11A)
_0x1B11.MouseEnter:Connect(function()
_0x2259.tween(_0x1B11, { BackgroundColor3 = _0x94FA.Color.Elevated }, _0x94FA.Motion.fast)
_0x2259.tween(_0x29BC, { TextColor3 = _0x94FA.Color.Text }, _0x94FA.Motion.fast)
end)
_0x1B11.MouseLeave:Connect(function()
_0x2259.tween(_0x1B11, { BackgroundColor3 = _0x94FA.Color.Surface2 }, _0x94FA.Motion.fast)
_0x2259.tween(_0x29BC, { TextColor3 = _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
end)
return {
Get = function() return _0xDF5E end,
Set = function(_0x88C1, silent) _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, silent) end,
}
end
function _0x0B7F.numberField(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(78,117,109,98,101,114), _0xAF26.Description, _0xAF26.Description and 104 or 94, 108)
local _0x14E9 = _0xAF26.Min or 0
local _0x23E8 = _0xAF26.Max or 9999
local _0xDF5E = _0x2259.clamp(_0xAF26.Default or _0x14E9, _0x14E9, _0x23E8)
local _0x7790 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x7790.Name =string.char(70,105,101,108,100)_0x7790.BackgroundColor3 = _0x94FA.Color.Sunken
_0x7790.BorderSizePixel = 0
_0x7790.ClearTextOnFocus = false
_0x7790.Font = _0x94FA.Font.medium
_0x7790.TextSize = _0x94FA.Text.small
_0x7790.TextColor3 = _0x94FA.Color.Text
_0x7790.Text = tostring(_0xDF5E)
_0x7790.TextXAlignment = Enum.TextXAlignment.Center
_0x7790.Size = UDim2.fromOffset(72, 28)
_0x7790.AnchorPoint = Vector2.new(1, 0)
_0x7790.Position = UDim2.new(1, -78, 0, _0xAF26.Description and 11 or 13)
_0x7790.ZIndex = 10
_0x7790.Parent = _0xD84A
_0x2259.corner(_0x7790, _0x94FA.Radius.xs)
local _0xE990 = _0x2259.stroke(_0x7790, _0x94FA.Color.Border, 1, 0.3)
local _0x1B11 = _0x758B(_0xD84A, {
Name =string.char(65,112,112,108,121),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromOffset(56, 28),
Position = UDim2.new(1, -70, 0, _0xAF26.Description and 11 or 13),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
local _0x29BC = _0x2259.text(_0x1B11, {
Text =string.char(65,112,112,108,121),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.AccentText,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0x545D = _0xAF26.Presets or {}
local _0x1B9B = _0x2259.frame(_0xD84A, {
Name =string.char(80,114,101,115,101,116,115),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 24),
Position = UDim2.fromOffset(14, _0xAF26.Description and 56 or 48),
ZIndex = 9,
})
_0x2259.list(_0x1B9B, Enum.FillDirection.Horizontal, 6)
local _0x6DB9 = nil
local function _0xF28D(_0x88C1)
_0xDF5E = _0x2259.clamp(_0x88C1, _0x14E9, _0x23E8)
_0x7790.Text = tostring(math.floor(_0xDF5E + 0.5))
end
for _0x8CF3, preset in ipairs(_0x545D) do
local _0xE3A8 = _0x758B(_0x1B9B, {
Name =string.char(80,114,101,115,101,116,95).. tostring(preset),
Color = _0x94FA.Color.Sunken,
Size = UDim2.fromOffset(48, 22),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
_0x2259.stroke(_0xE3A8, _0x94FA.Color.Border, 1, 0.5)
_0x2259.text(_0xE3A8, {
Text = tostring(preset),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
_0x2259.onClick(_0xE3A8, function()
if _0x6DB9 then _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x2259.clamp(preset, _0x14E9, _0x23E8), false) end
end)
end
_0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0xDF5E, function(_0x88C1)
local _0x0144 = tonumber(_0x88C1) or _0xDF5E
_0xF28D(_0x0144)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0x0144) end
end)
local function _0xE11A()
local _0x88B0 = tonumber(_0x7790.Text)
if not _0x88B0 then
_0xF28D(_0xDF5E)
return
end
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x2259.clamp(math.floor(_0x88B0 + 0.5), _0x14E9, _0x23E8), false)
end
_0x7790.Focused:Connect(function() _0x2259.tween(_0xE990, { Color = _0x94FA.Color.Accent, Transparency = 0 }, _0x94FA.Motion.fast) end)
_0x7790.FocusLost:Connect(function(enterPressed)
_0x2259.tween(_0xE990, { Color = _0x94FA.Color.Border, Transparency = 0.3 }, _0x94FA.Motion.fast)
if enterPressed then _0xE11A() end
end)
_0x2259.onClick(_0x1B11, _0xE11A)
_0x1B11.MouseEnter:Connect(function() _0x2259.tween(_0x1B11, { BackgroundColor3 = _0x94FA.Color.AccentHover }, _0x94FA.Motion.fast) end)
_0x1B11.MouseLeave:Connect(function() _0x2259.tween(_0x1B11, { BackgroundColor3 = _0x94FA.Color.Accent }, _0x94FA.Motion.fast) end)
if _0x29BC then _0x29BC.Visible = true end
return {
Get = function() return _0xDF5E end,
Set = function(_0x88C1, silent) _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, silent) end,
}
end
local _0xD910 = { Off = 0, Slow = 45, Normal = 120, Fast = 240 }
local _0x56E4 = 28
function _0x0B7F.settleCursor(_0xA3CE, instant)
local _0xCE63 = _0xA3CE.cursorSpinLayer
if not _0xCE63 or not _0xCE63.Parent then return end
if _0xA3CE.cursorSettleTween then
pcall(function() _0xA3CE.cursorSettleTween:Cancel() end)
_0xA3CE.cursorSettleTween = nil
end
local _0x6A7F = _0xA3CE.cursorBiased or _0xCE63.Rotation or 0
local _0x68C8 = math.floor(_0x6A7F / 90 + 0.5) * 90
_0xA3CE.cursorBiased = _0x68C8 % 360
if instant or _0x94FA.ReducedMotion then
_0xCE63.Rotation = _0x68C8
return _0x68C8
end
_0xA3CE.cursorSettleTween = _0x2259.tween(_0xCE63, { Rotation = _0x68C8 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft, nil, function()
_0xA3CE.cursorSettleTween = nil
if _0xCE63.Parent then _0xCE63.Rotation = _0x68C8 % 360 end
end)
return _0x68C8
end
function _0x0B7F.setCursorSpin(_0xA3CE, _0xDF5E)
local _0x8235 = _0xD910[_0xDF5E]
if type(_0xDF5E) ==string.char(110,117,109,98,101,114)then _0x8235 = _0xDF5E end
if _0x8235 == nil then
_0x8235 = _0xD910.Normal
_0xDF5E =string.char(78,111,114,109,97,108)end
_0xA3CE.cursorSpin = _0x8235
_0xA3CE.cursorSpinName = _0xDF5E
if _0x8235 <= 0 then
_0x0B7F.settleCursor(_0xA3CE)
else
if _0xA3CE.cursorSettleTween then
pcall(function() _0xA3CE.cursorSettleTween:Cancel() end)
_0xA3CE.cursorSettleTween = nil
end
local _0xCE63 = _0xA3CE.cursorSpinLayer
if _0xCE63 and _0xCE63.Parent then _0xA3CE.cursorBiased = _0xCE63.Rotation % 360 end
end
return _0x8235
end
local function _0xF3F3(_0xBC01, _0x5ADB, _0xFBB9, _0x8CA0, _0x176F, _0x12F3)
return _0x2259.frame(_0xBC01, {
Name = _0x5ADB,
Color = _0x94FA.Color.Text,
Transparency = 0.1,
Size = UDim2.fromOffset(_0x176F, _0x12F3),
Position = UDim2.fromOffset(_0xFBB9, _0x8CA0),
Radius = _0x94FA.Radius.xs,
ZIndex = 5001,
})
end
function _0x0B7F.cursorLayer(_0xA3CE)
if _0xA3CE.cursorLayer and _0xA3CE.cursorLayer.Parent then return _0xA3CE.cursorLayer end
if not _0xA3CE.root or not _0xA3CE.root.Parent then return nil end
local _0x2B23 = _0x2259.frame(_0xA3CE.root, {
Name =string.char(67,117,114,115,111,114),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(_0x56E4, _0x56E4),
Anchor = Vector2.new(0.5, 0.5),
ZIndex = 5000,
})
local _0xCE63 = _0x2259.frame(_0x2B23, {
Name =string.char(83,112,105,110),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.fromScale(1, 1),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
ZIndex = 5000,
})
local _0xCB5E = 10
local _0x85C6 = 2
local _0xF76D = math.floor((_0x56E4 - _0xCB5E) / 2)
local _0xB60B = math.floor((_0x56E4 - _0x85C6) / 2)
_0xF3F3(_0xCE63,string.char(65,114,109,84,111,112), _0xB60B, 0, _0x85C6, _0xF76D)
_0xF3F3(_0xCE63,string.char(65,114,109,66,111,116,116,111,109), _0xB60B, _0x56E4 - _0xF76D, _0x85C6, _0xF76D)
_0xF3F3(_0xCE63,string.char(65,114,109,76,101,102,116), 0, _0xB60B, _0xF76D, _0x85C6)
_0xF3F3(_0xCE63,string.char(65,114,109,82,105,103,104,116), _0x56E4 - _0xF76D, _0xB60B, _0xF76D, _0x85C6)
_0x2259.frame(_0xCE63, {
Name =string.char(68,111,116),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromOffset(4, 4),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0x94FA.Radius.pill,
ZIndex = 5002,
})
_0xA3CE.cursorLayer = _0x2B23
_0xA3CE.cursorSpinLayer = _0xCE63
_0xA3CE.cursorBiased = _0xA3CE.cursorBiased or 0
local _0x2A35 = _0x3440:GetMouseLocation()
_0x2B23.Position = UDim2.fromOffset(_0x2A35.X, _0x2A35.Y)
local _0x4FF0 = _0x21FC.Heartbeat:Connect(function(_0x0118)
if not _0x2B23.Parent then return end
local _0xB799 = _0x3440:GetMouseLocation()
_0x2B23.Position = UDim2.fromOffset(_0xB799.X, _0xB799.Y)
local _0x8235 = _0xA3CE.cursorSpin or 0
if _0x8235 <= 0 or not _0xCE63.Parent then return end
_0xA3CE.cursorBiased = ((_0xA3CE.cursorBiased or 0) + _0x8235 * (_0x0118 or 0.016)) % 360
_0xCE63.Rotation = _0xA3CE.cursorBiased
end)
if _0xA3CE.jan then _0xA3CE.jan:Add(_0x4FF0) end
_0xA3CE.cursorConnection = _0x4FF0
local _0x0A4A = _0xA3CE.cursorSpin
if _0x0A4A == nil then _0x0A4A = _0xA3CE.cursorSpinName end
_0x0B7F.setCursorSpin(_0xA3CE, _0x0A4A)
return _0x2B23
endlocal _0x7FEB = 120
local _0x9BA6 = 10
local function _0x9062(_0xA3CE, factory)
local _0x3553, _0x4FF0 = pcall(factory)
if not _0x3553 or not _0x4FF0 then return false end
_0xA3CE.cursorExtra = _0xA3CE.cursorExtra or {}
table.insert(_0xA3CE.cursorExtra, _0x4FF0)
if _0xA3CE.jan then _0xA3CE.jan:Add(_0x4FF0) end
return true
end
local function _0x996C(_0xA3CE)
local _0xA059 = _0xA3CE.cursorExtra
_0xA3CE.cursorExtra = nil
if not _0xA059 then return end
for _0x8CF3, _0x4FF0 in ipairs(_0xA059) do
pcall(function() _0x4FF0:Disconnect() end)
end
end
local function _0x6743(_0xA3CE)
local function _0x2ED3() _0x0B7F.pulseCursor(_0xA3CE) end
_0x9062(_0xA3CE, function()
return _0x3440:GetPropertyChangedSignal(string.char(77,111,117,115,101,66,101,104,97,118,105,111,114)):Connect(_0x2ED3)
end)
local _0xFDF3 = _0xE1A9()
if not _0xFDF3 then return end
_0x9062(_0xA3CE, function()
return _0xFDF3:GetPropertyChangedSignal(string.char(67,97,109,101,114,97,77,111,100,101)):Connect(_0x2ED3)
end)
local function _0xBD81(tool)
if not tool or tool.ClassName ~=string.char(84,111,111,108)then return end
_0x9062(_0xA3CE, function() return tool.Equipped:Connect(_0x2ED3) end)
_0x9062(_0xA3CE, function() return tool.Unequipped:Connect(_0x2ED3) end)
end
local function _0x883E(_0xCE00)
if not _0xCE00 then return end
_0x9062(_0xA3CE, function()
return _0xCE00.ChildAdded:Connect(function(_0x9DE3)
_0xBD81(_0x9DE3)
_0x2ED3()
end)
end)
_0x9062(_0xA3CE, function()
return _0xCE00.ChildRemoved:Connect(function(_0x9DE3)
if _0x9DE3 and _0x9DE3.ClassName ==string.char(84,111,111,108)then _0x2ED3() end
end)
end)
for _0x8CF3, _0x9DE3 in ipairs(_0xCE00:GetChildren()) do
_0xBD81(_0x9DE3)
end
end
_0x883E(_0xFDF3.Character)
_0x9062(_0xA3CE, function()
return _0xFDF3.CharacterAdded:Connect(function(_0xCE00)
_0x2ED3()
_0x883E(_0xCE00)
end)
end)
endlocal _0xDCF7 = {
crosshair = true,
cross = true,
reticle = true,
crosshairgui = true,
cursor = true,
_0xB0A5 = true,
aimdot = true,
sight = true,
}
local _0xC25C = {}
local _0x31B9 = {string.char(75,97,122,97,110,72,85,68,46,67,114,111,115,115,104,97,105,114),string.char(75,97,122,97,110,72,85,68,46,70,114,97,109,101),
}
local function _0x8AA5(_0xA9EF)
if type(_0xA9EF) ~=string.char(115,116,114,105,110,103)or _0xA9EF ==""then return false end
local _0x6487 = string.lower(_0xA9EF)
_0xC25C[_0x6487] = true
for _0x8CF3, _0x7C31 in ipairs(_0x31B9) do
if string.lower(_0x7C31) == _0x6487 then return true end
end
table.insert(_0x31B9, _0xA9EF)
return true
end
for _0x8CF3, _0xA9EF in ipairs(_0x31B9) do _0xC25C[string.lower(_0xA9EF)] = true end
local function _0x7428()
local _0xFDF3 = _0xE1A9()
if not _0xFDF3 then return nil end
local _0x3553, _0x286E = pcall(function() return _0xFDF3:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105)) end)
if _0x3553 and _0x286E then return _0x286E end
return nil
end
local function _0x67E9(_0xA654, _0x66A8, maxParts)
if not _0xA654 then return nil end
local _0x4AB8 = {}
local _0xADD6 = _0x66A8
for _0x8CF3 = 1, maxParts or 48 do
if not _0xADD6 then return nil end
if _0xADD6 == _0xA654 then
if #_0x4AB8 == 0 then return nil end
return table.concat(_0x4AB8,string.char(46))
end
local _0x1274, _0x5ADB = pcall(function() return _0xADD6.Name end)
if not _0x1274 or type(_0x5ADB) ~=string.char(115,116,114,105,110,103)then return nil end
table.insert(_0x4AB8, 1, _0x5ADB)
local _0x9E27, _0x8BDF = pcall(function() return _0xADD6.Parent end)
if not _0x9E27 then return nil end
_0xADD6 = _0x8BDF
end
return nil
end
local _0xFCF7 = 0
local function _0xB14A()
if _0xFCF7 > 0 then return _0xFCF7 end
for _0xA9EF in pairs(_0xC25C) do
local _0x8CF3, _0x071C = string.gsub(_0xA9EF,string.char(37,46),"")
if _0x071C + 1 > _0xFCF7 then _0xFCF7 = _0x071C + 1 end
end
if _0xFCF7 == 0 then _0xFCF7 = 1 end
return _0xFCF7
end
local function _0xBE56(_0x286E, _0x66A8)
if next(_0xC25C) == nil then return false end
local _0xC0E6 = _0x67E9(_0x286E, _0x66A8, _0xB14A() + 1)
if _0xC0E6 == nil then return false end
return _0xC25C[string.lower(_0xC0E6)] == true
end
local function _0x3F75(_0xA3CE, _0x66A8)
local _0xA654 = _0xA3CE.root
if not _0xA654 then return false end
local _0x016E, _0x19E1 = pcall(function() return _0x66A8:IsDescendantOf(_0xA654) end)
if _0x016E and type(_0x19E1) ==string.char(98,111,111,108,101,97,110)then return _0x19E1 end
local _0x8BDF = _0x66A8
for _0x8CF3 = 1, 32 do
if not _0x8BDF then return false end
if _0x8BDF == _0xA654 then return true end
local _0x3553, _0xB00C = pcall(function() return _0x8BDF.Parent end)
if not _0x3553 then return false end
_0x8BDF = _0xB00C
end
return false
end
local function _0x2EC3(_0x66A8)
local _0x3553, _0xDF5E = pcall(function()
if _0x66A8:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114)) then return _0x66A8.Enabled end
return _0x66A8.Visible
end)
if not _0x3553 then return false, true end
return true, _0xDF5E
end
local function _0xB824(_0x66A8)
local _0x3553, _0x579C = pcall(function() return _0x66A8:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114)) end)
if _0x3553 and _0x579C then returnstring.char(69,110,97,98,108,101,100)end
returnstring.char(86,105,115,105,98,108,101)end
local function _0xAB22(_0x66A8, _0xDF5E)
pcall(function()
if _0x66A8:IsA(string.char(76,97,121,101,114,67,111,108,108,101,99,116,111,114)) then
_0x66A8.Enabled = _0xDF5E
else
_0x66A8.Visible = _0xDF5E
end
end)
end
function _0x0B7F.scanGameCrosshair(_0xA3CE)
_0xA3CE.cursorScans = (_0xA3CE.cursorScans or 0) + 1
local _0x286E = _0x7428()
if not _0x286E then return 0 end
local _0xACB7, _0xDBFD = pcall(function() return _0x286E:GetDescendants() end)
if not _0xACB7 or type(_0xDBFD) ~=string.char(116,97,98,108,101)then return 0 end
local _0xA059 = _0xA3CE.crosshairList or {}
local _0xD422 = {}
for _0x8CF3, _0x1349 in ipairs(_0xA059) do _0xD422[_0x1349] = true end
local _0x750F = 0
for _0x8CF3, _0x1349 in ipairs(_0xDBFD) do
local _0x1274, _0x5ADB = pcall(function() return _0x1349.Name end)
local _0x12B2 = _0x1274 and type(_0x5ADB) ==string.char(115,116,114,105,110,103)and _0xDCF7[string.lower(_0x5ADB)] == true
local _0x167C = (not _0x12B2) and _0xBE56(_0x286E, _0x1349)
if (_0x12B2 or _0x167C) and not _0xD422[_0x1349] and not _0x3F75(_0xA3CE, _0x1349) then
table.insert(_0xA059, _0x1349)
_0xD422[_0x1349] = true
_0x750F = _0x750F + 1
local _0x3403, _0x18E1 = _0x2EC3(_0x1349)
_0xA3CE.crosshairPrev = _0xA3CE.crosshairPrev or {}
_0xA3CE.crosshairPrev[_0x1349] = (_0x3403 and _0x18E1) or true
end
end
_0xA3CE.crosshairList = _0xA059
return _0x750F
end
function _0x0B7F.muteGameCrosshair(_0xA3CE)
if _0xA3CE.cursorOn ~= true then return 0 end
local _0xA059 = _0xA3CE.crosshairList
if not _0xA059 then return 0 end
local _0x29C5 = 0
for _0xC2DE = #_0xA059, 1, -1 do
local _0x1349 = _0xA059[_0xC2DE]
local _0x9E27, _0x8BDF = pcall(function() return _0x1349.Parent end)
if not _0x9E27 or not _0x8BDF then
table.remove(_0xA059, _0xC2DE)
if _0xA3CE.crosshairGuards and _0xA3CE.crosshairGuards[_0x1349] then
pcall(function() _0xA3CE.crosshairGuards[_0x1349]:Disconnect() end)
_0xA3CE.crosshairGuards[_0x1349] = nil
end
else
local _0x3403, _0x18E1 = _0x2EC3(_0x1349)
if _0x3403 and _0x18E1 then
_0xAB22(_0x1349, false)
_0x29C5 = _0x29C5 + 1
end
_0x0B7F.guardCrosshair(_0xA3CE, _0x1349)
end
end
if _0x29C5 > 0 then _0xA3CE.crosshairFights = (_0xA3CE.crosshairFights or 0) + _0x29C5 end
return _0x29C5
end
function _0x0B7F.guardCrosshair(_0xA3CE, _0x1349)
if not _0x1349 then return false end
_0xA3CE.crosshairGuards = _0xA3CE.crosshairGuards or {}
if _0xA3CE.crosshairGuards[_0x1349] then return false end
local _0xAFCE = _0xB824(_0x1349)
local _0x3553, _0x4FF0 = pcall(function()
return _0x1349:GetPropertyChangedSignal(_0xAFCE):Connect(function()
if _0xA3CE.cursorOn ~= true then return end
local _0x3403, _0x18E1 = _0x2EC3(_0x1349)
if not _0x3403 or not _0x18E1 then return end
if _0x3F75(_0xA3CE, _0x1349) then return end
_0xAB22(_0x1349, false)
_0xA3CE.cursorFights = (_0xA3CE.cursorFights or 0) + 1
_0xA3CE.crosshairFights = (_0xA3CE.crosshairFights or 0) + 1
end)
end)
if not _0x3553 or not _0x4FF0 then return false end
_0xA3CE.crosshairGuards[_0x1349] = _0x4FF0
if _0xA3CE.jan then _0xA3CE.jan:Add(_0x4FF0) end
return true
end
function _0x0B7F.muteCursorPaths(_0xA3CE)
local _0x286E = _0x7428()
if not _0x286E then return 0 end
local _0xA059 = _0xA3CE.crosshairList or {}
_0xA3CE.crosshairList = _0xA059
local _0xD422 = {}
for _0x8CF3, _0x1349 in ipairs(_0xA059) do _0xD422[_0x1349] = true end
local _0x69B3 = 0
for _0x8CF3, _0xA9EF in ipairs(_0x31B9) do
local _0xADD6 = _0x286E
for _0x6327 in string.gmatch(_0xA9EF,string.char(91,94,37,46,93,43)) do
if not _0xADD6 then break end
local _0xE57B, _0x9DE3 = pcall(function() return _0xADD6:FindFirstChild(_0x6327) end)
_0xADD6 = (_0xE57B and _0x9DE3) or nil
end
if _0xADD6 and not _0x3F75(_0xA3CE, _0xADD6) then
if not _0xD422[_0xADD6] then
table.insert(_0xA059, _0xADD6)
_0xD422[_0xADD6] = true
local _0x412A, _0x7380 = _0x2EC3(_0xADD6)
_0xA3CE.crosshairPrev = _0xA3CE.crosshairPrev or {}
_0xA3CE.crosshairPrev[_0xADD6] = (_0x412A and _0x7380) or true
end
local _0x3403, _0x18E1 = _0x2EC3(_0xADD6)
if _0x3403 and _0x18E1 then
_0xAB22(_0xADD6, false)
_0x69B3 = _0x69B3 + 1
end
_0x0B7F.guardCrosshair(_0xA3CE, _0xADD6)
end
end
if _0x69B3 > 0 then _0xA3CE.cursorPathHits = (_0xA3CE.cursorPathHits or 0) + _0x69B3 end
return _0x69B3
end
function _0x0B7F.restoreGameCrosshair(_0xA3CE)
local _0xFE73 = _0xA3CE.crosshairGuards
_0xA3CE.crosshairGuards = nil
if _0xFE73 then
for _0x8CF3, _0x4FF0 in pairs(_0xFE73) do
pcall(function() _0x4FF0:Disconnect() end)
end
end
local _0x7897 = _0xA3CE.crosshairPrev
_0xA3CE.crosshairPrev = nil
_0xA3CE.crosshairList = nil
if not _0x7897 then return end
for _0x1349, _0x18E1 in pairs(_0x7897) do
local _0x9E27, _0x8BDF = pcall(function() return _0x1349.Parent end)
if _0x9E27 and _0x8BDF and _0x18E1 ~= nil then _0xAB22(_0x1349, _0x18E1) end
end
endfunction _0x0B7F.muteMouseIcon(_0xA3CE)
if _0xA3CE.cursorOn ~= true then return 0 end
local _0xD12B = 0
local _0xAACD, _0xC96B = pcall(function() return _0x3440.MouseIcon end)
if _0xAACD and type(_0xC96B) ==string.char(115,116,114,105,110,103)and _0xC96B ~=""then
if not _0xA3CE.cursorIconSaved then
_0xA3CE.cursorIconSaved = true
_0xA3CE.cursorIconPrev = _0xC96B
end
pcall(function() _0x3440.MouseIcon =""end)
_0xD12B = _0xD12B + 1
end
local _0xFDF3 = _0xE1A9()
if _0xFDF3 then
local _0xB8AE, _0x5F53 = pcall(function() return _0xFDF3:GetMouse() end)
if _0xB8AE and _0x5F53 and typeof(_0x5F53) ==string.char(73,110,115,116,97,110,99,101)then
local _0x3403, _0xC880 = pcall(function() return _0x5F53.Icon end)
if _0x3403 and type(_0xC880) ==string.char(115,116,114,105,110,103)and _0xC880 ~=""then
if not _0xA3CE.cursorLegacySaved then
_0xA3CE.cursorLegacySaved = true
_0xA3CE.cursorLegacyPrev = _0xC880
end
pcall(function() _0x5F53.Icon =""end)
_0xD12B = _0xD12B + 1
end
end
end
return _0xD12B
end
function _0x0B7F.restoreMouseIcon(_0xA3CE)
local _0xC96B = _0xA3CE.cursorIconPrev
local _0xC4A0 = _0xA3CE.cursorIconSaved
_0xA3CE.cursorIconPrev = nil
_0xA3CE.cursorIconSaved = nil
if _0xC4A0 and type(_0xC96B) ==string.char(115,116,114,105,110,103)and _0xC96B ~=""then
pcall(function() _0x3440.MouseIcon = _0xC96B end)
end
local _0xC880 = _0xA3CE.cursorLegacyPrev
local _0xD334 = _0xA3CE.cursorLegacySaved
_0xA3CE.cursorLegacyPrev = nil
_0xA3CE.cursorLegacySaved = nil
if _0xD334 and type(_0xC880) ==string.char(115,116,114,105,110,103)and _0xC880 ~=""then
local _0xFDF3 = _0xE1A9()
if _0xFDF3 then
local _0xB8AE, _0x5F53 = pcall(function() return _0xFDF3:GetMouse() end)
if _0xB8AE and _0x5F53 then pcall(function() _0x5F53.Icon = _0xC880 end) end
end
end
end
local function _0xCC6D()
pcall(function() _0x3440.MouseIconEnabled = false end)
end
function _0x0B7F.pulseCursor(_0xA3CE)
if _0xA3CE.cursorOn ~= true then return false end
local _0x3553 = pcall(function()
_0x3440.MouseIconEnabled = true
_0x3440.MouseIconEnabled = false
end)
_0xA3CE.cursorPulses = (_0xA3CE.cursorPulses or 0) + 1
return _0x3553
end
function _0x0B7F.holdCursor(_0xA3CE, _0xD89D)
_0x996C(_0xA3CE)
for _0x8CF3, _0xAFCE in ipairs({string.char(99,117,114,115,111,114,71,117,97,114,100),string.char(99,117,114,115,111,114,77,111,117,115,101,71,117,97,114,100),string.char(99,117,114,115,111,114,70,114,97,109,101),string.char(99,117,114,115,111,114,87,105,110,100,111,119)}) do
local _0xD682 = _0xA3CE[_0xAFCE]
if _0xD682 then
pcall(function() _0xD682:Disconnect() end)
_0xA3CE[_0xAFCE] = nil
end
end
if _0xD89D then
if _0xA3CE.cursorPrevIcon == nil then
local _0x79B1, _0xB530 = pcall(function() return _0x3440.MouseIconEnabled end)
if not _0x79B1 then _0xB530 = true end
_0xA3CE.cursorPrevIcon = _0xB530
end
_0xCC6D()
local _0x3553, _0x4FF0 = pcall(function()
return _0x3440:GetPropertyChangedSignal(string.char(77,111,117,115,101,73,99,111,110,69,110,97,98,108,101,100)):Connect(function()
if _0xA3CE.cursorOn ~= true then return end
_0xA3CE.cursorFights = (_0xA3CE.cursorFights or 0) + 1
_0xCC6D()
end)
end)
if _0x3553 and _0x4FF0 then
_0xA3CE.cursorGuard = _0x4FF0
if _0xA3CE.jan then _0xA3CE.jan:Add(_0x4FF0) end
end
local _0xB8AE, _0xF6DA = pcall(function()
return _0x3440:GetPropertyChangedSignal(string.char(77,111,117,115,101,69,110,97,98,108,101,100)):Connect(function()
if _0xA3CE.cursorOn ~= true then return end
_0xCC6D()
end)
end)
if _0xB8AE and _0xF6DA then
_0xA3CE.cursorMouseGuard = _0xF6DA
if _0xA3CE.jan then _0xA3CE.jan:Add(_0xF6DA) end
end
local _0x3866, _0xFDD6 = pcall(function()
return _0x21FC.RenderStepped:Connect(function()
if _0xA3CE.cursorOn ~= true then return end
local _0x3403, _0x18E1 = pcall(function() return _0x3440.MouseIconEnabled end)
if not _0x3403 or _0x18E1 then
_0xA3CE.cursorFights = (_0xA3CE.cursorFights or 0) + 1
_0xCC6D()
end
_0x0B7F.muteCursorPaths(_0xA3CE)
_0x0B7F.muteGameCrosshair(_0xA3CE)
_0x0B7F.muteMouseIcon(_0xA3CE)
_0xA3CE.cursorFrames = (_0xA3CE.cursorFrames or 0) + 1
local _0xC3E2 = _0xA3CE.cursorScanCooldown or 0
if _0xC3E2 > 0 then
_0xA3CE.cursorScanCooldown = _0xC3E2 - 1
elseif _0xA3CE.crosshairScanPending then
_0xA3CE.crosshairScanPending = false
_0xA3CE.cursorScanCooldown = _0x9BA6
_0x0B7F.scanGameCrosshair(_0xA3CE)
_0x0B7F.muteGameCrosshair(_0xA3CE)
end
if _0xA3CE.cursorFrames % _0x7FEB == 0 then
_0x0B7F.scanGameCrosshair(_0xA3CE)
_0x0B7F.muteGameCrosshair(_0xA3CE)
_0x0B7F.pulseCursor(_0xA3CE)
end
end)
end)
if _0x3866 and _0xFDD6 then
_0xA3CE.cursorFrame = _0xFDD6
if _0xA3CE.jan then _0xA3CE.jan:Add(_0xFDD6) end
end
local _0xB30A, _0xDD41 = pcall(function()
return _0x3440.WindowFocused:Connect(function()
_0x0B7F.pulseCursor(_0xA3CE)
end)
end)
if _0xB30A and _0xDD41 then
_0xA3CE.cursorWindow = _0xDD41
if _0xA3CE.jan then _0xA3CE.jan:Add(_0xDD41) end
end
_0x6743(_0xA3CE)
local _0x286E = _0x7428()
if _0x286E then
_0x9062(_0xA3CE, function()
return _0x286E.DescendantAdded:Connect(function()
if _0xA3CE.cursorOn ~= true then return end
_0xA3CE.crosshairScanPending = true
_0xA3CE.cursorDescendantHits = (_0xA3CE.cursorDescendantHits or 0) + 1
end)
end)
end
_0x0B7F.scanGameCrosshair(_0xA3CE)
_0x0B7F.muteCursorPaths(_0xA3CE)
_0x0B7F.muteGameCrosshair(_0xA3CE)
_0x0B7F.muteMouseIcon(_0xA3CE)
_0x0B7F.pulseCursor(_0xA3CE)
return true
end
_0xA3CE.crosshairScanPending = nil
_0xA3CE.cursorScanCooldown = nil
_0x0B7F.restoreGameCrosshair(_0xA3CE)
_0x0B7F.restoreMouseIcon(_0xA3CE)
local _0xB530 = _0xA3CE.cursorPrevIcon
_0xA3CE.cursorPrevIcon = nil
if _0xB530 == nil then _0xB530 = true end
pcall(function() _0x3440.MouseIconEnabled = _0xB530 end)
return false
end
_0x1E8C = {}
local _0x2577 = {
off = false,
_0x45FA = nil,
cameraPrev = nil,
patches = {},
connections = {},
scans = 0,
applied = 0,
}
local _0x28C1 = {string.char(114,101,99,111,105,108),string.char(103,117,110,82,101,99,111,105,108)}
local _0x7866 = {string.char(115,104,97,107,101),string.char(114,101,99,111,105,108),string.char(112,117,110,99,104,70,111,118)}
local _0xB9C6 = {string.char(98,111,98,83,112,101,101,100),string.char(98,114,101,97,116,104,105,110,103,68,105,115,116)}
local _0x288F =string.char(84,111,116,116,97,108,121,83,104,97,107,101,80,105,110)local function _0x7782()
local _0xFDF3 = _0xE1A9()
if not _0xFDF3 then return nil end
local _0xCEE3, _0xD3A2 = pcall(function() return _0xFDF3:FindFirstChild(string.char(80,108,97,121,101,114,83,99,114,105,112,116,115)) end)
local _0x92CD, _0xFFB2 = pcall(function() return _0xFDF3:FindFirstChild(string.char(66,97,99,107,112,97,99,107)) end)
local _0xADDF, _0xCE00 = pcall(function() return _0xFDF3.Character end)
return {
_0xD3A2 = (_0xCEE3 and _0xD3A2) or nil,
_0xFFB2 = (_0x92CD and _0xFFB2) or nil,
_0xCE00 = (_0xADDF and _0xCE00) or nil,
}
end
local function _0x41B7(_0xD3A2, wanted)
if not _0xD3A2 then return nil end
local _0xACB7, _0xA059 = pcall(function() return _0xD3A2:GetDescendants() end)
if not _0xACB7 or type(_0xA059) ~=string.char(116,97,98,108,101)then return nil end
for _0x8CF3, _0x1349 in ipairs(_0xA059) do
local _0x1274, _0x5ADB = pcall(function() return _0x1349.Name end)
if _0x1274 and _0x5ADB == wanted then
local _0x32AE, _0x4D72 = pcall(function() return _0x1349:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) end)
if _0x32AE and _0x4D72 then return _0x1349 end
end
end
return nil
end
function _0x1E8C.PatchCamera()
if _0x2577.camera then return true end
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0x74C3 = _0x7782()
local _0xCE1E = _0x41B7(_0x74C3 and _0x74C3.scripts,string.char(67,97,109,101,114,97,70,88))
if not _0xCE1E then return false end
local _0xEBB7, _0x39C2 = pcall(require, _0xCE1E)
if not _0xEBB7 or type(_0x39C2) ~=string.char(116,97,98,108,101)then return false end
local _0xB530 = {}
for _0x8CF3, _0x27C1 in ipairs(_0x7866) do
local _0x3403, _0x732C = pcall(function() return _0x39C2[_0x27C1] end)
if _0x3403 and type(_0x732C) ==string.char(102,117,110,99,116,105,111,110)then _0xB530[_0x27C1] = _0x732C end
end
if next(_0xB530) == nil then return false end
for _0x27C1 in pairs(_0xB530) do
local _0x82CB = pcall(function() _0x39C2[_0x27C1] = function() end end)
if not _0x82CB then
for _0x5ADB, _0x732C in pairs(_0xB530) do pcall(function() _0x39C2[_0x5ADB] = _0x732C end) end
return false
end
end
_0x2577.camera = _0x39C2
_0x2577.cameraPrev = _0xB530
return true
end
local function _0xD58B()
local _0x8081, _0xB20E = pcall(function() return game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)) end)
if not _0x8081 or not _0xB20E then return nil end
local _0x38C7, _0x3252 = pcall(function() return _0xB20E:FindFirstChild(string.char(83,80,72,95,65,115,115,101,116,115)) end)
local _0x703A = (_0x38C7 and _0x3252) or _0xB20E
local _0x629C, _0xCE1E = pcall(function() return _0x703A:FindFirstChild(string.char(71,97,109,101,67,111,110,102,105,103)) end)
if _0x629C and _0xCE1E then return _0xCE1E end
local _0xACB7, _0xA059 = pcall(function() return _0xB20E:GetDescendants() end)
if not _0xACB7 or type(_0xA059) ~=string.char(116,97,98,108,101)then return nil end
for _0x8CF3, _0x1349 in ipairs(_0xA059) do
local _0x1274, _0x5ADB = pcall(function() return _0x1349.Name end)
if _0x1274 and _0x5ADB ==string.char(71,97,109,101,67,111,110,102,105,103)then return _0x1349 end
end
return nil
end
function _0x1E8C.PatchConfig()
if _0x2577.config then return false end
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0xCE1E = _0xD58B()
if not _0xCE1E then return false end
local _0xEBB7, _0x39C2 = pcall(require, _0xCE1E)
if not _0xEBB7 or type(_0x39C2) ~=string.char(116,97,98,108,101)then return false end
local _0xB530 = {}
for _0x8CF3, _0xDA8D in ipairs(_0xB9C6) do
local _0x3403, _0xDF5E = pcall(function() return _0x39C2[_0xDA8D] end)
if _0x3403 and type(_0xDF5E) ==string.char(110,117,109,98,101,114)then
table.insert(_0xB530, { _0xF620 = _0x39C2, _0xAFCE = _0xDA8D, _0xDF5E = _0xDF5E })
pcall(function() _0x39C2[_0xDA8D] = 0 end)
end
end
if #_0xB530 == 0 then return false end
_0x2577.config = _0xB530
return true
end
function _0x1E8C.PatchSettings()
if _0x2577.settings then return false end
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0x74C3 = _0x7782()
local _0xCE1E = _0x41B7(_0x74C3 and _0x74C3.scripts,string.char(83,101,116,116,105,110,103,115))
if not _0xCE1E then return false end
local _0xEBB7, _0x39C2 = pcall(require, _0xCE1E)
if not _0xEBB7 or type(_0x39C2) ~=string.char(116,97,98,108,101)then return false end
if type(_0x39C2.get) ~=string.char(102,117,110,99,116,105,111,110)or type(_0x39C2.set) ~=string.char(102,117,110,99,116,105,111,110)then return false end
local _0x3403, _0x59A3 = pcall(function() return _0x39C2.get(string.char(67,97,109,101,114,97,66,111,98)) end)
if not _0x3403 then return false end
local _0xE7BA = pcall(function() _0x39C2.set(string.char(67,97,109,101,114,97,66,111,98), false) end)
if not _0xE7BA then return false end
_0x2577.settings = { _0x39C2 = _0x39C2, _0xB530 = _0x59A3 }
return true
end
function _0x1E8C.PinCamera()
if _0x2577.pinned then return true end
local _0x3553, _0x8353 = pcall(function()
_0x21FC:BindToRenderStep(_0x288F, Enum.RenderPriority.Camera.Value + 2, function()
if not _0x2577.off then return end
local _0xFDF3 = _0xE1A9()
local _0xCE00 = _0xFDF3 and _0xFDF3.Character
local _0x35AC = _0xCE00 and _0xCE00:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x35AC then return end
local _0x7259 = _0x35AC.CameraOffset
if _0x7259 and _0x7259.Magnitude and _0x7259.Magnitude < 0.5 then
pcall(function() _0x35AC.CameraOffset = Vector3.new(0, 0, 0) end)
_0x2577.pins = (_0x2577.pins or 0) + 1
end
end)
end)
_0x2577.pinned = _0x3553
if _0x3553 then
_0x2577.pinError = nil
else
_0x2577.pinError = tostring(_0x8353)
end
return _0x3553
end
function _0x1E8C.PatchTools()
if type(require) ~=string.char(102,117,110,99,116,105,111,110)then return 0 end
local _0x74C3 = _0x7782()
if not _0x74C3 then return 0 end
local _0xF946 = 0
for _0x8CF3, _0xA34E in ipairs({ _0x74C3.backpack, _0x74C3.character }) do
if _0xA34E then
local _0x0FB6, _0x43F0 = pcall(function() return _0xA34E:GetChildren() end)
if _0x0FB6 and type(_0x43F0) ==string.char(116,97,98,108,101)then
for _0x8CF3, tool in ipairs(_0x43F0) do
local _0xB74A, _0x1E0C = pcall(function() return tool:IsA(string.char(84,111,111,108)) end)
local _0xB31C = nil
if _0xB74A and _0x1E0C then
local _0xEDDE, _0x98A3 = pcall(function() return tool:FindFirstChild(string.char(83,80,72,95,87,101,97,112,111,110)) end)
if _0xEDDE and _0x98A3 then
local _0x47DE, _0xB724 = pcall(function() return _0x98A3:FindFirstChild(string.char(87,101,97,112,111,110,83,116,97,116,115)) end)
if _0x47DE then _0xB31C = _0xB724 end
end
end
if _0xB31C and not _0x2577.patches[_0xB31C] then
local _0xEBB7, _0x39C2 = pcall(require, _0xB31C)
if _0xEBB7 and type(_0x39C2) ==string.char(116,97,98,108,101)then
local _0xB530 = {}
for _0x8CF3, group in ipairs(_0x28C1) do
local _0x4D17, _0xF620 = pcall(function() return _0x39C2[group] end)
if _0x4D17 and type(_0xF620) ==string.char(116,97,98,108,101)then
for _0xAFCE, _0xDF5E in pairs(_0xF620) do
if type(_0xDF5E) ==string.char(110,117,109,98,101,114)then
table.insert(_0xB530, { _0xF620 = _0xF620, _0xAFCE = _0xAFCE, _0xDF5E = _0xDF5E })
_0xF620[_0xAFCE] = 0
end
end
end
end
_0x2577.patches[_0xB31C] = _0xB530
_0xF946 = _0xF946 + 1
end
end
end
end
end
end
return _0xF946
end
function _0x1E8C.Apply(live)
_0x2577.scans = (_0x2577.scans or 0) + 1
_0x2577.applied = _0x2577.applied + _0x1E8C.PatchTools()
_0x1E8C.PatchCamera()
_0x1E8C.PatchConfig()
_0x1E8C.PatchSettings()
_0x1E8C.PinCamera()
if live then
live.shakeOff = _0x2577.off
live.shakeStats = _0x2577.applied
live.shakeCamera = _0x2577.camera ~= nil
live.shakeBob = _0x2577.config ~= nil
live.shakeSettings = _0x2577.settings ~= nil
live.shakePins = _0x2577.pins or 0
live.shakeScans = _0x2577.scans
end
return _0x2577.applied
end
function _0x1E8C.Watch(live)
local _0x74C3 = _0x7782()
if not _0x74C3 then return false end
for _0x8CF3, _0xA34E in ipairs({ _0x74C3.backpack, _0x74C3.character, _0x74C3.scripts }) do
if _0xA34E then
local _0x3553, _0x4FF0 = pcall(function()
return _0xA34E.ChildAdded:Connect(function()
if not _0x2577.off then return end
_0x1E8C.Apply(live)
end)
end)
if _0x3553 and _0x4FF0 then table.insert(_0x2577.connections, _0x4FF0) end
end
end
return true
end
function _0x1E8C.Off(_0x992A, live)
_0x2577.off = _0x992A ~= false
if _0x2577.off then
_0x1E8C.Apply(live)
_0x1E8C.Watch(live)
return true
end
_0x1E8C.Restore(live)
return false
end
function _0x1E8C.IsOff()
return _0x2577.off == true
end
function _0x1E8C.Restore(live)
_0x2577.off = false
for _0x8CF3, _0x4FF0 in ipairs(_0x2577.connections) do
pcall(function() _0x4FF0:Disconnect() end)
end
_0x2577.connections = {}
if _0x2577.camera and _0x2577.cameraPrev then
local _0x39C2 = _0x2577.camera
for _0x5ADB, _0x732C in pairs(_0x2577.cameraPrev) do
pcall(function() _0x39C2[_0x5ADB] = _0x732C end)
end
end
_0x2577.camera = nil
_0x2577.cameraPrev = nil
if _0x2577.config then
for _0x8CF3, _0x5D5B in ipairs(_0x2577.config) do
pcall(function() _0x5D5B.fields[_0x5D5B.key] = _0x5D5B.value end)
end
end
_0x2577.config = nil
if _0x2577.settings then
local _0xCA56 = _0x2577.settings
pcall(function() _0xCA56.module.set(string.char(67,97,109,101,114,97,66,111,98), _0xCA56.previous) end)
end
_0x2577.settings = nil
if _0x2577.pinned then
pcall(function() _0x21FC:UnbindFromRenderStep(_0x288F) end)
end
_0x2577.pinned = false
for _0x8CF3, patch in pairs(_0x2577.patches) do
for _0x8CF3, _0x5D5B in ipairs(patch) do
pcall(function() _0x5D5B.fields[_0x5D5B.key] = _0x5D5B.value end)
end
end
_0x2577.patches = {}
_0x2577.applied = 0
if live then
live.shakeOff = false
live.shakeStats = 0
live.shakeCamera = false
live.shakeBob = false
live.shakeSettings = false
end
return true
end
function _0x1E8C.State()
local _0xE184 = 0
for _0x8CF3 in pairs(_0x2577.patches) do _0xE184 = _0xE184 + 1 end
return {
off = _0x2577.off == true,
_0x45FA = _0x2577.camera ~= nil,
_0xB31C = _0xE184,
bob = _0x2577.config ~= nil,
_0x5D7A = _0x2577.settings ~= nil,
pinned = _0x2577.pinned == true,
pinError = _0x2577.pinError,
pins = _0x2577.pins or 0,
scans = _0x2577.scans or 0,
}
end
Optimize = {}
local _0x9C3B = {
_0xE063 = false,
_0xFCD1 = 0,
_0x0935 = {},
motion = nil,
}
local _0x8E47 = {
BloomEffect = true,
BlurEffect = true,
DepthOfFieldEffect = true,
SunRaysEffect = true,
ColorCorrectionEffect = true,
Atmosphere = true,
}
local _0xB388 = {
ParticleEmitter = true,
Beam = true,
Trail = true,
Smoke = true,
Fire = true,
Sparkles = true,
Highlight = true,
Explosion = true,
}
local _0xF3DD = {
PointLight = true,
SpotLight = true,
SurfaceLight = true,
}
local _0xFF9F = 60000
local function _0xA947(_0x66A8)
local _0x3553, _0x5ADB = pcall(function() return _0x66A8.ClassName end)
if _0x3553 and type(_0x5ADB) ==string.char(115,116,114,105,110,103)then return _0x5ADB end
return nil
end
local function _0x2A98(_0x66A8, prop)
local _0x3553, _0xDF5E = pcall(function() return _0x66A8[prop] end)
if _0x3553 then return _0xDF5E, true end
return nil, false
end
local function _0x8AEC(_0x66A8, prop, _0xDF5E)
return (pcall(function() _0x66A8[prop] = _0xDF5E end))
end
local function _0xE6B0(_0x66A8, prop)
local _0xDF5E, _0x3553 = _0x2A98(_0x66A8, prop)
if not _0x3553 then return end
for _0x8CF3, _0x5D5B in ipairs(_0x9C3B.snapshot) do
if _0x5D5B.inst == _0x66A8 and _0x5D5B.prop == prop then return end
end
table.insert(_0x9C3B.snapshot, { inst = _0x66A8, prop = prop, _0xDF5E = _0xDF5E })
end
local function _0x4F22(_0x66A8)
local _0x4BB7 = _0xA947(_0x66A8)
if not _0x4BB7 then return false end
if _0x4BB7 ==string.char(69,120,112,108,111,115,105,111,110)then
return (pcall(function() _0x66A8:Destroy() end))
end
if _0x4BB7 ==string.char(65,116,109,111,115,112,104,101,114,101)then
local _0x7D90 = _0x2A98(_0x66A8,string.char(68,101,110,115,105,116,121))
local _0x47C5 = _0x2A98(_0x66A8,string.char(72,97,122,101))
if _0x7D90 == 0 and _0x47C5 == 0 then return false end
_0xE6B0(_0x66A8,string.char(68,101,110,115,105,116,121))
_0xE6B0(_0x66A8,string.char(72,97,122,101))
_0x8AEC(_0x66A8,string.char(68,101,110,115,105,116,121), 0)
return _0x8AEC(_0x66A8,string.char(72,97,122,101), 0)
end
local _0x992A, _0x3553 = _0x2A98(_0x66A8,string.char(69,110,97,98,108,101,100))
if not _0x3553 or _0x992A == false then return false end
_0xE6B0(_0x66A8,string.char(69,110,97,98,108,101,100))
return _0x8AEC(_0x66A8,string.char(69,110,97,98,108,101,100), false)
end
local function _0x332B(_0x66A8)
local _0x83A7, _0x3553 = _0x2A98(_0x66A8,string.char(83,104,97,100,111,119,115))
if not _0x3553 or _0x83A7 == false then return false end
_0xE6B0(_0x66A8,string.char(83,104,97,100,111,119,115))
return _0x8AEC(_0x66A8,string.char(83,104,97,100,111,119,115), false)
end
local function _0x959A(_0xA654, _0xFCD1)
if not _0xA654 then return _0xFCD1 end
local _0x3553, _0xA059 = pcall(function() return _0xA654:GetDescendants() end)
if not _0x3553 or type(_0xA059) ~=string.char(116,97,98,108,101)then return _0xFCD1 end
local _0xBD3B = 0
for _0x8CF3, _0x1349 in ipairs(_0xA059) do
_0xBD3B = _0xBD3B + 1
if _0xBD3B > _0xFF9F then break end
local _0x4BB7 = _0xA947(_0x1349)
if _0x4BB7 then
if _0x8E47[_0x4BB7] or _0xB388[_0x4BB7] then
if _0x4F22(_0x1349) then _0xFCD1 = _0xFCD1 + 1 end
elseif _0xF3DD[_0x4BB7] then
if _0x332B(_0x1349) then _0xFCD1 = _0xFCD1 + 1 end
end
end
end
return _0xFCD1
end
function Optimize.Run(live)
if _0x9C3B.motion == nil then
_0x9C3B.motion = _0x94FA.ReducedMotion
end
local _0xFCD1 = 0
local _0xC4D1, _0xADB9 = pcall(function() return game:GetService(string.char(76,105,103,104,116,105,110,103)) end)
if _0xC4D1 and _0xADB9 then
local _0x0FB6, _0x43F0 = pcall(function() return _0xADB9:GetChildren() end)
if _0x0FB6 and type(_0x43F0) ==string.char(116,97,98,108,101)then
for _0x8CF3, _0x9DE3 in ipairs(_0x43F0) do
local _0x4BB7 = _0xA947(_0x9DE3)
if _0x4BB7 and _0x8E47[_0x4BB7] then
if _0x4F22(_0x9DE3) then _0xFCD1 = _0xFCD1 + 1 end
end
end
end
_0xE6B0(_0xADB9,string.char(71,108,111,98,97,108,83,104,97,100,111,119,115))
_0x8AEC(_0xADB9,string.char(71,108,111,98,97,108,83,104,97,100,111,119,115), false)
_0xE6B0(_0xADB9,string.char(69,110,118,105,114,111,110,109,101,110,116,68,105,102,102,117,115,101,83,99,97,108,101))
_0x8AEC(_0xADB9,string.char(69,110,118,105,114,111,110,109,101,110,116,68,105,102,102,117,115,101,83,99,97,108,101), 0)
_0xE6B0(_0xADB9,string.char(69,110,118,105,114,111,110,109,101,110,116,83,112,101,99,117,108,97,114,83,99,97,108,101))
_0x8AEC(_0xADB9,string.char(69,110,118,105,114,111,110,109,101,110,116,83,112,101,99,117,108,97,114,83,99,97,108,101), 0)
end
local _0xB279, _0x0CC0 = pcall(function() return game:GetService(string.char(87,111,114,107,115,112,97,99,101)) end)
if _0xB279 and _0x0CC0 then
_0xFCD1 = _0x959A(_0x0CC0, _0xFCD1)
end
_0x94FA.ReducedMotion = true
if live then live.reducedMotion = true end
_0x9C3B.done = true
_0x9C3B.removed = _0xFCD1
if live then live.optimizeDone = true end
return _0xFCD1
end
function Optimize.Restore(live)
for _0xC2DE = #_0x9C3B.snapshot, 1, -1 do
local _0x5D5B = _0x9C3B.snapshot[_0xC2DE]
_0x8AEC(_0x5D5B.inst, _0x5D5B.prop, _0x5D5B.value)
end
_0x9C3B.snapshot = {}
if _0x9C3B.motion ~= nil then
_0x94FA.ReducedMotion = _0x9C3B.motion
_0x9C3B.motion = nil
end
_0x9C3B.done = false
_0x9C3B.removed = 0
if live then live.optimizeDone = false end
return true
end
function Optimize.State()
return {
_0xE063 = _0x9C3B.done,
_0xFCD1 = _0x9C3B.removed,
}
end
function _0x0B7F.setCursor(_0xA3CE, _0x992A)
_0xA3CE.cursorOn = _0x992A ~= false
if _0xA3CE.cursorOn then
_0x0B7F.cursorLayer(_0xA3CE)
_0x0B7F.holdCursor(_0xA3CE, true)
return true
end
if _0xA3CE.cursorConnection then
pcall(function() _0xA3CE.cursorConnection:Disconnect() end)
_0xA3CE.cursorConnection = nil
end
if _0xA3CE.cursorLayer then
pcall(function() _0xA3CE.cursorLayer:Destroy() end)
_0xA3CE.cursorLayer = nil
end
_0xA3CE.cursorLayer = nil
_0xA3CE.cursorSpinLayer = nil
_0x0B7F.holdCursor(_0xA3CE, false)
return false
end
local _0x5C6A = 12
local _0x1803 = 0.86
local _0xCA0B = 0.9
function _0x0B7F.fitRect(_0xA3CE)
local _0x2501 = _0xA3CE.shell
if not _0x2501 or not _0x2501.Parent then return nil end
local _0x18D4 = _0x788E()
if not _0x18D4 or _0x18D4.X <= 0 or _0x18D4.Y <= 0 then return nil end
local _0x5BCE = _0x0B7F.size()
local _0xD7B7 = _0x2501.Size.X.Offset
local _0x748D = _0x2501.Size.Y.Offset
if not _0xD7B7 or _0xD7B7 <= 0 then _0xD7B7 = _0xA3CE.width or 736 end
if not _0x748D or _0x748D <= 0 then _0x748D = _0xA3CE.height or 552 end
local _0x176F = _0xD7B7 * _0x5BCE
local _0x12F3 = _0x748D * _0x5BCE
local _0x6C68 = _0x5C6A
local _0xA792 = (_0xA3CE.restX or 0.5) * _0x18D4.X
local _0x6D73 = (_0xA3CE.restY or 0.5) * _0x18D4.Y
local _0x1874, _0x573C =string.char(99,101,110,116,101,114),string.char(99,101,110,116,101,114)local _0x945E, _0x568B = _0x6C68 + _0x176F / 2, _0x18D4.X - _0x6C68 - _0x176F / 2
if _0x945E > _0x568B then
_0xA792 = _0x18D4.X / 2
elseif _0xA792 <= _0x945E + 0.5 then
_0xA792 = _0x945E
_0x1874 =string.char(115,116,97,114,116)elseif _0xA792 >= _0x568B - 0.5 then
_0xA792 = _0x568B
_0x1874 =string.char(101,110,100)end
local _0xDE97, _0xCE7A = _0x6C68 + _0x12F3 / 2, _0x18D4.Y - _0x6C68 - _0x12F3 / 2
if _0xDE97 > _0xCE7A then
_0x6D73 = _0x18D4.Y / 2
elseif _0x6D73 <= _0xDE97 + 0.5 then
_0x6D73 = _0xDE97
_0x573C =string.char(115,116,97,114,116)elseif _0x6D73 >= _0xCE7A - 0.5 then
_0x6D73 = _0xCE7A
_0x573C =string.char(101,110,100)end
_0xA3CE.restX = _0xA792 / _0x18D4.X
_0xA3CE.restY = _0x6D73 / _0x18D4.Y
return {
_0x18D4 = _0x18D4,
_0x5BCE = _0x5BCE,
_0x176F = _0x176F,
_0x12F3 = _0x12F3,
_0xA792 = _0xA792,
_0x6D73 = _0x6D73,
_0x1874 = _0x1874,
_0x573C = _0x573C,
}
end
function _0x0B7F.pinnedCenter(_0x5812, k)
local _0x176F = _0x5812.width * k
local _0x12F3 = _0x5812.height * k
local _0xDE8C, _0xB527
if _0x5812.pinX ==string.char(115,116,97,114,116)then
_0xDE8C = _0x5812.cx - _0x5812.width / 2
elseif _0x5812.pinX ==string.char(101,110,100)then
_0xDE8C = _0x5812.cx + _0x5812.width / 2 - _0x176F
else
_0xDE8C = _0x5812.cx - _0x176F / 2
end
if _0x5812.pinY ==string.char(115,116,97,114,116)then
_0xB527 = _0x5812.cy - _0x5812.height / 2
elseif _0x5812.pinY ==string.char(101,110,100)then
_0xB527 = _0x5812.cy + _0x5812.height / 2 - _0x12F3
else
_0xB527 = _0x5812.cy - _0x12F3 / 2
end
return _0xDE8C + _0x176F / 2, _0xB527 + _0x12F3 / 2
end
function _0x0B7F.stopReveal(_0xA3CE)
local _0xA059 = _0xA3CE.revealTweens
_0xA3CE.revealTweens = nil
if not _0xA059 then return end
for _0x8CF3, _0x5419 in ipairs(_0xA059) do
pcall(function() _0x5419:Cancel() end)
end
end
function _0x0B7F.reveal(_0xA3CE, open, _0x146F, startScale)
local _0x2501 = _0xA3CE.shell
if not _0x2501 or not _0x2501.Parent then return nil end
_0x0B7F.stopReveal(_0xA3CE)
local _0x5812 = _0x0B7F.fitRect(_0xA3CE)
if not _0x5812 then return nil end
local _0x18D4 = _0x5812.viewport
local _0x42FD = open and (startScale or _0x1803) or 1
local _0x6853 = open and 1 or _0xCA0B
local _0x9A40, _0x3EB8 = _0x0B7F.pinnedCenter(_0x5812, _0x42FD)
local _0x62C8, _0x98BE = _0x0B7F.pinnedCenter(_0x5812, _0x6853)
_0x5812.from = { _0xFBB9 = _0x9A40, _0x8CA0 = _0x3EB8, k = _0x42FD }
_0x5812.to = { _0xFBB9 = _0x62C8, _0x8CA0 = _0x98BE, k = _0x6853 }
_0xA3CE.revealPlan = _0x5812
local _0x68C8 = UDim2.fromScale(_0x62C8 / _0x18D4.X, _0x98BE / _0x18D4.Y)
_0x2501.Position = UDim2.fromScale(_0x9A40 / _0x18D4.X, _0x3EB8 / _0x18D4.Y)
if _0xA3CE.scale then _0xA3CE.scale.Scale = _0x5812.factor * _0x42FD end
if _0x94FA.ReducedMotion then
_0x2501.Position = _0x68C8
if _0xA3CE.scale then _0xA3CE.scale.Scale = _0x5812.factor * _0x6853 end
return _0x5812
end
local _0xF47E = _0xEE0C(_0x146F or _0x94FA.Motion.slow)
local _0xA059 = { _0x2259.tween(_0x2501, { Position = _0x68C8 }, _0xF47E, _0x94FA.Motion.ease) }
if _0xA3CE.scale then
table.insert(_0xA059, _0x2259.tween(_0xA3CE.scale, { Scale = _0x5812.factor * _0x6853 }, _0xF47E, _0x94FA.Motion.ease))
end
_0xA3CE.revealTweens = _0xA059
return _0x5812
end
function _0x0B7F.keepOnScreen(_0xA3CE, instant)
local _0x2501 = _0xA3CE.shell
if not _0x2501 or not _0x2501.Parent then return end
_0x0B7F.stopReveal(_0xA3CE)
local _0x5812 = _0x0B7F.fitRect(_0xA3CE)
if not _0x5812 then return end
if _0xA3CE.scale then _0xA3CE.scale.Scale = _0x5812.factor end
local _0x68C8 = UDim2.fromScale(_0xA3CE.restX or 0.5, _0xA3CE.restY or 0.5)
if instant or _0x94FA.ReducedMotion then
_0x2501.Position = _0x68C8
return
end
_0x2259.tween(_0x2501, { Position = _0x68C8 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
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
function Boot.add(_0x29DF, _0xD6DD)
local _0xC05F = _0xD6DD or _0x29DF
if type(_0xC05F) ~=string.char(116,97,98,108,101)or type(_0xC05F.Run) ~=string.char(102,117,110,99,116,105,111,110)then return false end
table.insert(Boot.tasks, _0xC05F)
return true
end
function Boot.addHttp(_0x29DF, _0xD6DD)
local _0xC05F = _0xD6DD or _0x29DF
if type(_0xC05F) ~=string.char(116,97,98,108,101)or type(_0xC05F.Url) ~=string.char(115,116,114,105,110,103)then return false end
return Boot.add({
Name = _0xC05F.Name orstring.char(208,151,208,176,208,179,209,128,209,131,208,183,208,186,208,176,32,208,180,208,176,208,189,208,189,209,139,209,133),
Required = _0xC05F.Required == true,
Timeout = _0xC05F.Timeout,
Retry = _0xC05F.Retry,
Attempts = _0xC05F.Attempts,
Run = function(_0xE063, fail)
local _0x3553, _0xD96A = pcall(function() return _0x616F:GetAsync(_0xC05F.Url, true) end)
if not _0x3553 or type(_0xD96A) ~=string.char(115,116,114,105,110,103)then
fail(string.char(208,189,208,181,209,130,32,208,190,209,130,208,178,208,181,209,130,208,176))
return
end
if _0xC05F.OnDone then pcall(_0xC05F.OnDone, _0xD96A) end
_0xE063()
end,
})
end
function Boot.setStatus(_0xA3CE, _0x8A85)
_0xA3CE.bootStatus = tostring(_0x8A85)
local _0x38C5 = _0xA3CE.splashStatus
if _0x38C5 and _0x38C5.Parent then _0x38C5.Text = _0xA3CE.bootStatus end
end
function Boot.paint(_0xA3CE, percent)
local _0xDF5E = _0x2259.clamp(math.floor((tonumber(percent) or 0) + 0.5), 0, 100)
_0xA3CE.bootProgress = _0xDF5E
local _0xF8BA = _0xA3CE.splashBar
if _0xF8BA and _0xF8BA.Parent then
_0xF8BA.Size = UDim2.new(_0xDF5E / 100, 0, 1, 0)
end
Boot.setStatus(_0xA3CE,string.char(208,151,208,176,208,179,209,128,209,131,208,183,208,186,208,176,32,194,183,32).. _0xDF5E ..string.char(37))
return _0xDF5E
end
function Boot.percent(_0xA3CE)
local _0x9D85 = _0xA3CE.bootTotal or 0
if _0x9D85 <= 0 then
return (_0xA3CE.bootFinishing or _0xA3CE.bootSkipped) and 100 or 0
end
local _0xE063 = _0xA3CE.bootDone or 0
if _0xA3CE.bootFinishing or _0xA3CE.bootSkipped then _0xE063 = _0x9D85 end
return math.floor((_0xE063 / _0x9D85) * 100 + 0.5)
end
function Boot.refresh(_0xA3CE)
return Boot.paint(_0xA3CE, Boot.percent(_0xA3CE))
end
function Boot.setProgress(_0xA3CE, _0xDF5E)
_0xA3CE.bootRatio = _0x2259.clamp(tonumber(_0xDF5E) or 0, 0, 1)
return Boot.paint(_0xA3CE, _0xA3CE.bootRatio * 100)
end
function Boot.buildSplash(_0xA3CE, _0x8BDF)
local _0x5BD8 = _0x2259.frame(_0x8BDF or _0xA3CE.root, {
Name =string.char(83,112,108,97,115,104),
Color = _0x94FA.Color.Canvas,
Size = UDim2.fromOffset(Boot.width, Boot.height),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0x94FA.Radius.lg,
Clip = true,
ZIndex = 4500,
})
_0x2259.stroke(_0x5BD8, _0x94FA.Color.Border, 1, 0.05)
local _0xBE6B = _0x2259.frame(_0x5BD8, {
Name =string.char(77,97,114,107),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(34, 34),
Position = UDim2.fromOffset(14, 14),
Radius = _0x94FA.Radius.md,
ZIndex = 4502,
})
_0x2259.stroke(_0xBE6B, _0x94FA.Color.Border, 1, 0.3)
local _0x86CE = _0xEBF2.new(_0xBE6B,string.char(108,111,103,111), 18, _0x94FA.Color.Text)
_0x86CE.Position = UDim2.fromOffset(8, 8)
local _0x4645 = _0x2259.text(_0x5BD8, {
Name =string.char(84,105,116,108,101),
Text = _0xEACC.Name,
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.subtitle,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -70, 0, 18),
Position = UDim2.fromOffset(58, 16),
ZIndex = 4502,
})
local _0x2ACB = _0x2259.text(_0x5BD8, {
Name =string.char(83,116,97,116,117,115),
Text =string.char(208,151,208,176,208,179,209,128,209,131,208,183,208,186,208,176,32,194,183,32,48,37),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
Truncate = Enum.TextTruncate.AtEnd,
UiSize = UDim2.new(1, -70, 0, 15),
Position = UDim2.fromOffset(58, 36),
ZIndex = 4502,
})
local _0xECE4 = _0x2259.frame(_0x5BD8, {
Name =string.char(66,97,114),
Color = _0x94FA.Color.BorderSoft,
Size = UDim2.new(1, -28, 0, 3),
Position = UDim2.fromOffset(14, 62),
Radius = _0x94FA.Radius.pill,
ZIndex = 4502,
})
local _0xF8BA = _0x2259.frame(_0xECE4, {
Name =string.char(70,105,108,108),
Color = _0x94FA.Color.Accent,
Size = UDim2.new(0, 0, 1, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 4503,
})
_0xB5EC.appear(_0x5BD8, { _0x146F = _0x94FA.Motion.fast })
return { _0xA654 = _0x5BD8, _0xF8BA = _0xF8BA, _0x2ACB = _0x2ACB, _0x4645 = _0x4645 }
end
function Boot.mount(_0xA3CE, _0x8BDF)
if Boot.enabled == false or not _0x8BDF then return end
if _0xA3CE.splash and _0xA3CE.splash.Parent then return end
local _0xF82A = Boot.buildSplash(_0xA3CE, _0x8BDF)
_0xA3CE.splash = _0xF82A.root
_0xA3CE.splashBar = _0xF82A.fill
_0xA3CE.splashStatus = _0xF82A.status
Boot.refresh(_0xA3CE)
end
function Boot.start(_0xA3CE)
if not _0xA3CE or not _0xA3CE.root or not _0xA3CE.root.Parent then return end
if _0xA3CE.bootPending or _0xA3CE.bootFinishing then return end
local _0xA059 = Boot.tasks
Boot.tasks = {}
Boot.list = _0xA059
Boot.index = 0
Boot.attempts = 0
Boot.startedAt = os.clock()
_0xA3CE.bootPending = true
_0xA3CE.bootFault = nil
_0xA3CE.bootList = _0xA059
_0xA3CE.bootTotal = #_0xA059
_0xA3CE.bootDone = 0
local _0x2501 = _0xA3CE.shell
if _0x2501 then _0x2501.Visible = false end
Boot.mount(_0xA3CE, _0xA3CE.root)
Boot.nextTask(_0xA3CE)
end
function Boot.nextTask(_0xA3CE)
if _0xA3CE.destroyed or _0xA3CE.bootFinishing or _0xA3CE.bootSkipped then return end
if Boot.index >= #(Boot.list or {}) then
Boot.complete(_0xA3CE)
return
end
Boot.attempt(_0xA3CE, Boot.list[Boot.index + 1], 1)
end
function Boot.attempt(_0xA3CE, _0xC05F, attempt)
if _0xA3CE.destroyed or _0xA3CE.bootFinishing or _0xA3CE.bootSkipped then return end
Boot.attempts = Boot.attempts + 1
_0xA3CE.bootAttempts = Boot.attempts
local _0x0E50 = false
local function _0x8EF5()
Boot.index = Boot.index + 1
_0xA3CE.bootDone = Boot.index
Boot.refresh(_0xA3CE)
task.defer(Boot.nextTask, _0xA3CE)
end
local function _0x0B33()
if _0x0E50 then return end
_0x0E50 = true
_0x8EF5()
end
local function _0x74A8()
if _0x0E50 then return end
_0x0E50 = true
local _0xDA01 = _0xC05F.Attempts
if _0xDA01 == nil then _0xDA01 = _0xC05F.Required and math.huge or 2 end
if attempt < _0xDA01 then
Boot.refresh(_0xA3CE)
task.delay(_0xC05F.Retry or 3, function()
if not _0xA3CE.destroyed and not _0xA3CE.bootFinishing then
Boot.attempt(_0xA3CE, _0xC05F, attempt + 1)
end
end)
return
end
Boot.refresh(_0xA3CE)
if type(_0xC05F.OnSkip) ==string.char(102,117,110,99,116,105,111,110)then
local _0xCB7E = pcall(_0xC05F.OnSkip, _0xA3CE)
if _0xCB7E and (_0xA3CE.destroyed or _0xA3CE.bootFinishing) then return end
end
_0x8EF5()
end
local _0xE95A = _0xC05F.Timeout
if _0xE95A == nil then _0xE95A = Boot.defaultTimeout end
if _0xE95A > 0 then
task.delay(_0xE95A, function()
if _0x0E50 or _0xA3CE.destroyed then return end
_0x74A8()
end)
end
local _0x3553, _0x0024 = pcall(_0xC05F.Run, _0x0B33, _0x74A8)
if not _0x3553 then _0x74A8(tostring(_0x0024)) end
end
function Boot.complete(_0xA3CE)
if _0xA3CE.destroyed or _0xA3CE.bootFinishing or _0xA3CE.bootSkipped then return end
local _0x5C5D = os.clock() - (Boot.startedAt or 0)
local _0x2CA9 = Boot.minDuration - _0x5C5D
if _0x2CA9 > 0 then
task.delay(_0x2CA9, function()
Boot.finish(_0xA3CE)
end)
return
end
Boot.finish(_0xA3CE)
end
function Boot.finish(_0xA3CE)
if not _0xA3CE or _0xA3CE.bootFinishing or _0xA3CE.destroyed then return end
_0xA3CE.bootFinishing = true
_0xA3CE.bootPending = false
Boot.paint(_0xA3CE, 100)
local _0x5BD8 = _0xA3CE.splash
_0xA3CE.splash = nil
_0xA3CE.splashBar = nil
_0xA3CE.splashStatus = nil
if _0x5BD8 and _0x5BD8.Parent then
_0xB5EC.fadeTree(_0x5BD8, 1, _0x94FA.Motion.fast)
end
Boot.revealWindow(_0xA3CE)
task.delay(_0x94FA.Motion.fast + 0.02, function()
if _0x5BD8 and _0x5BD8.Parent then _0x5BD8:Destroy() end
end)
end
function Boot.startScale(_0xA3CE)
local _0x176F = _0xA3CE.width or 736
if _0x176F <= 0 then return 1 end
return math.clamp(Boot.width / _0x176F, 0.05, 1)
end
function Boot.revealWindow(_0xA3CE)
if not _0xA3CE or _0xA3CE.destroyed then return end
local _0x2501 = _0xA3CE.shell
if not _0x2501 or not _0x2501.Parent then return end
_0x2501.Visible = true
_0xB5EC.appear(_0x2501, { _0x146F = _0x94FA.Motion.slow, _0xA6EC = 0.005 })
_0x0B7F.reveal(_0xA3CE, true, _0x94FA.Motion.slow, Boot.startScale(_0xA3CE))
end
function Boot.skip(_0xA3CE)
if not _0xA3CE then return end
_0xA3CE.bootSkipped = true
Boot.finish(_0xA3CE)
end
function _0x0B7F.closeConfigBrowser(_0xA3CE)
if _0xA3CE.browserJan then
_0xA3CE.browserJan:Clean()
_0xA3CE.browserJan = nil
end
if not _0xA3CE.configBrowser then return end
local _0xBB86 = _0xA3CE.configBrowser
_0xA3CE.configBrowser = nil
_0xB5EC.fadeTree(_0xBB86, 0, _0x94FA.Motion.fast)
task.delay(_0x94FA.Motion.fast + 0.02, function()
if _0xBB86 and _0xBB86.Parent then _0xBB86:Destroy() end
end)
end
function _0x0B7F.configBrowser(_0xA3CE)
if _0xA3CE.configBrowser and _0xA3CE.configBrowser.Parent then return _0xA3CE.configBrowser end
local _0x5C5B = _0x2259.frame(_0xA3CE.shell, {
Name =string.char(67,111,110,102,105,103,66,114,111,119,115,101,114),
Color = _0x94FA.Color.Overlay,
Transparency = 0.45,
Size = UDim2.fromScale(1, 1),
ZIndex = 60,
})
_0xA3CE.configBrowser = _0x5C5B
local _0xBB86 = _0x2259.frame(_0x5C5B, {
Name =string.char(80,97,110,101,108),
Color = _0x94FA.Color.Surface,
Size = UDim2.fromOffset(380, 404),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Radius = _0x94FA.Radius.lg,
ZIndex = 61,
})
_0x2259.stroke(_0xBB86, _0x94FA.Color.Border, 1, 0.25)
_0x2259.text(_0xBB86, {
Name =string.char(66,114,111,119,115,101,114,84,105,116,108,101),
Text =string.char(67,111,110,102,105,103,115),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.subtitle,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -110, 0, 20),
Position = UDim2.fromOffset(18, 16),
ZIndex = 62,
})
local _0x4DE2 = _0x758B(_0xBB86, {
Name =string.char(66,114,111,119,115,101,114,67,108,111,115,101),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(28, 28),
Position = UDim2.new(1, -46, 0, 14),
Radius = _0x94FA.Radius.sm,
ZIndex = 62,
})
local _0x0300 = _0xEBF2.new(_0x4DE2,string.char(99,108,111,115,101), 12, _0x94FA.Color.Muted)
_0x0300.Position = UDim2.fromOffset(8, 8)
_0x2259.text(_0xBB86, {
Name =string.char(66,114,111,119,115,101,114,72,105,110,116),
Text =string.char(80,105,99,107,32,97,32,102,105,108,101,32,116,111,32,108,111,97,100,44,32,111,114,32,116,121,112,101,32,97,32,110,97,109,101,32,97,110,100,32,115,97,118,101),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.new(1, -36, 0, 16),
Position = UDim2.fromOffset(18, 40),
ZIndex = 62,
})
local _0xDA8D = Instance.new(string.char(84,101,120,116,66,111,120))
_0xDA8D.Name =string.char(66,114,111,119,115,101,114,78,97,109,101)_0xDA8D.BackgroundColor3 = _0x94FA.Color.Sunken
_0xDA8D.BorderSizePixel = 0
_0xDA8D.ClearTextOnFocus = false
_0xDA8D.Font = _0x94FA.Font.regular
_0xDA8D.TextSize = _0x94FA.Text.small
_0xDA8D.TextColor3 = _0x94FA.Color.Text
_0xDA8D.PlaceholderText =string.char(99,111,110,102,105,103,32,110,97,109,101)_0xDA8D.PlaceholderColor3 = _0x94FA.Color.Faint
_0xDA8D.TextXAlignment = Enum.TextXAlignment.Left
_0xDA8D.Text = _0xA3CE.configName orstring.char(100,101,102,97,117,108,116)_0xDA8D.Size = UDim2.new(1, -128, 0, 30)
_0xDA8D.Position = UDim2.fromOffset(18, 64)
_0xDA8D.ZIndex = 62
_0xDA8D.Parent = _0xBB86
_0x2259.corner(_0xDA8D, _0x94FA.Radius.xs)
local _0x629D = _0x2259.stroke(_0xDA8D, _0x94FA.Color.Border, 1, 0.25)
_0x2259.pad(_0xDA8D, 10, 0, 10, 0)
local _0x91AC = _0x758B(_0xBB86, {
Name =string.char(66,114,111,119,115,101,114,83,97,118,101),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromOffset(86, 30),
Position = UDim2.new(1, -104, 0, 64),
Radius = _0x94FA.Radius.xs,
ZIndex = 62,
})
_0x2259.text(_0x91AC, {
Text =string.char(83,97,118,101),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.AccentText,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 63,
})
local _0x2ACB = _0x2259.text(_0xBB86, {
Name =string.char(66,114,111,119,115,101,114,83,116,97,116,117,115),
Text =string.char(78,111,32,102,105,108,101,32,115,101,108,101,99,116,101,100),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.new(1, -36, 0, 16),
Position = UDim2.fromOffset(18, 100),
ZIndex = 62,
})
local _0xA059 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0xA059.Name =string.char(66,114,111,119,115,101,114,76,105,115,116)_0xA059.BackgroundColor3 = _0x94FA.Color.Canvas
_0xA059.BackgroundTransparency = 1
_0xA059.BorderSizePixel = 0
_0xA059.Size = UDim2.new(1, -36, 1, -142)
_0xA059.Position = UDim2.fromOffset(18, 122)
_0xA059.CanvasSize = UDim2.new()
_0xA059.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0xA059.ScrollBarThickness = 0
_0xA059.ScrollingEnabled = false
_0xA059.Active = false
_0xA059.ScrollingDirection = Enum.ScrollingDirection.Y
_0xA059.ElasticBehavior = Enum.ElasticBehavior.Never
_0xA059.ZIndex = 62
_0xA059.Parent = _0xBB86
_0x2259.pad(_0xA059, 2, 2, 2, 2)
_0x2259.list(_0xA059, Enum.FillDirection.Vertical, 6)
local _0x7D9A = 46
local _0xF39F = 6
local _0x37F0 = 122
local _0xDD34 = 142
local _0x5E33 = 404
local _0xAE74 = 0
local function _0xBAA0()
return _0x5E33 - _0xDD34
end
local function _0x5D1A(_0xE184)
if _0xE184 <= 0 then return 0 end
return _0xE184 * _0x7D9A + (_0xE184 - 1) * _0xF39F + 4
end
local function _0xCD6C()
return math.max(0, _0x5D1A(_0xAE74) - _0xBAA0())
end
local _0x2590 = _0x2259.frame(_0xBB86, {
Name =string.char(66,114,111,119,115,101,114,66,97,114),
Color = _0x94FA.Color.Border,
Transparency = 1,
Size = UDim2.fromOffset(3, _0xBAA0() - 2),
Position = UDim2.new(1, -22, 0, _0x37F0 + 1),
Radius = _0x94FA.Radius.pill,
ZIndex = 64,
})
local _0x0DB8 = _0x2259.frame(_0x2590, {
Name =string.char(66,114,111,119,115,101,114,84,104,117,109,98),
Color = _0x94FA.Color.Muted,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 24),
Position = UDim2.new(),
Radius = _0x94FA.Radius.pill,
ZIndex = 65,
})
local _0x1490 = 0
local function _0x56E7()
local _0xF47E = _0xCD6C()
local _0x942D = _0xBAA0()
local _0x91BF = _0x5D1A(_0xAE74)
local _0x12F3 = _0x942D
if _0x91BF > 0 and _0xF47E > 0 then
_0x12F3 = math.clamp(_0x942D * _0x942D / _0x91BF, 18, _0x942D - 2)
end
_0x0DB8.Size = UDim2.fromOffset(3, _0x12F3)
local _0x8CA0 = 0
if _0xF47E > 0 then
_0x8CA0 = (_0xA059.CanvasPosition.Y / _0xF47E) * (_0x942D - 2 - _0x12F3)
end
_0x0DB8.Position = UDim2.fromOffset(0, math.clamp(_0x8CA0, 0, math.max(0, _0x942D - 2 - _0x12F3)))
end
local function _0x166F()
_0x1490 = _0x1490 + 1
local _0x9CCB = _0x1490
task.delay(1.1, function()
if _0x9CCB ~= _0x1490 then return end
_0x2259.tween(_0x2590, { BackgroundTransparency = 1 }, _0x94FA.Motion.base)
_0x2259.tween(_0x0DB8, { BackgroundTransparency = 1 }, _0x94FA.Motion.base)
end)
end
local function _0xE6A0()
_0x56E7()
_0x2259.tween(_0x2590, { BackgroundTransparency = 0.6 }, _0x94FA.Motion.fast)
_0x2259.tween(_0x0DB8, { BackgroundTransparency = 0.25 }, _0x94FA.Motion.fast)
_0x166F()
end
local function _0x3449(_0x0118)
local _0xF47E = _0xCD6C()
if _0xF47E <= 0 then
_0xE6A0()
return
end
local _0xE500 = _0x2259.clamp(_0xA059.CanvasPosition.Y + _0x0118, 0, _0xF47E)
_0xA059.CanvasPosition = Vector2.new(0, _0xE500)
_0xE6A0()
end
local _0x0D7F = false
_0xA059.MouseEnter:Connect(function()
_0x0D7F = true
_0xE6A0()
end)
_0xA059.MouseLeave:Connect(function()
_0x0D7F = false
end)
local _0xCBA5 = false
local _0x869B, _0x14CC = 0, 0
_0x2590.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if _0xCD6C() <= 0 then
_0xE6A0()
return
end
_0xCBA5 = true
_0x869B = _0x3440:GetMouseLocation().Y
_0x14CC = _0xA059.CanvasPosition.Y
_0xE6A0()
end)
_0xA3CE.browserJan = _0x6A1A.new()
_0xA3CE.browserJan:Add(_0x3440.InputChanged:Connect(function(input)
if _0xCBA5 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local _0x53A2 = _0x3440:GetMouseLocation().Y - _0x869B
local _0xF47E = _0xCD6C()
local _0xAF3D = _0xF47E / math.max(1, _0xBAA0() - _0x0DB8.Size.Y.Offset)
_0xA059.CanvasPosition = Vector2.new(0, _0x2259.clamp(_0x14CC + _0x53A2 * _0xAF3D, 0, _0xF47E))
_0xE6A0()
return
end
if input.UserInputType ~= Enum.UserInputType.MouseWheel then return end
if not _0x5C5B.Parent then return end
if not _0x0D7F then return end
local _0xDB1B = 0
local _0x2A35 = input.Position
if _0x2A35 ~= nil and _0x2A35.Z ~= nil then
_0xDB1B = _0x2A35.Z
end
if _0xDB1B == 0 then return end
_0x3449(-_0xDB1B * 44)
end))
_0xA3CE.browserJan:Add(_0x3440.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = false
end
end))
_0xA059:GetPropertyChangedSignal(string.char(67,97,110,118,97,115,80,111,115,105,116,105,111,110)):Connect(function()
_0x56E7()
if _0xCD6C() > 0 then _0xE6A0() end
end)
local function _0xF8BA()
for _0x8CF3, _0x9DE3 in ipairs(_0xA059:GetChildren()) do
if _0x9DE3:IsA(string.char(71,117,105,79,98,106,101,99,116)) then _0x9DE3:Destroy() end
end
local _0x196C = _0x9CE8.List(_0xA3CE)
_0xAE74 = #_0x196C
_0x2ACB.Text = #_0x196C == 0 andstring.char(78,111,32,115,97,118,101,100,32,99,111,110,102,105,103,115,32,121,101,116)or (#_0x196C ..string.char(32,115,97,118,101,100))
if #_0x196C == 0 then
local _0x4D87 = _0x2259.text(_0xA059, {
Name =string.char(66,114,111,119,115,101,114,69,109,112,116,121),
Text =string.char(83,97,118,101,100,32,99,111,110,102,105,103,115,32,97,112,112,101,97,114,32,104,101,114,101,46),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, 0, 0, 40),
ZIndex = 63,
})
_0x4D87.LayoutOrder = 1
_0x56E7()
return
end
for _0xC2DE, _0x5ADB in ipairs(_0x196C) do
local _0x1B9B = _0x0B7F.card(_0xA059, { Size = UDim2.new(1, 0, 0, _0x7D9A) })
_0x1B9B.LayoutOrder = _0xC2DE
_0x1B9B.Name =string.char(66,114,111,119,115,101,114,82,111,119,95).. _0x5ADB
local _0x38C5 = _0x2259.text(_0x1B9B, {
Name =string.char(78,97,109,101),
Text = _0x5ADB,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -150, 0, 18),
Position = UDim2.fromOffset(14, 14),
ZIndex = 63,
})
_0x38C5.TextTruncate = Enum.TextTruncate.AtEnd
local _0x6210 = _0x758B(_0x1B9B, {
Name =string.char(66,114,111,119,115,101,114,76,111,97,100),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -134, 0, 10),
Radius = _0x94FA.Radius.xs,
ZIndex = 63,
})
_0x2259.stroke(_0x6210, _0x94FA.Color.Border, 1, 0.4)
_0x2259.text(_0x6210, {
Text =string.char(76,111,97,100),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 64,
})
local _0x6436 = _0x758B(_0x1B9B, {
Name =string.char(66,114,111,119,115,101,114,68,101,108,101,116,101),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -72, 0, 10),
Radius = _0x94FA.Radius.xs,
ZIndex = 63,
})
_0x2259.stroke(_0x6436, _0x94FA.Color.Danger, 1, 0.55)
_0x2259.text(_0x6436, {
Text =string.char(68,101,108,101,116,101),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Danger,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 64,
})
_0x2259.onClick(_0x6210, function()
local _0x3553, _0x0024 = _0x9CE8.Load(_0xA3CE, _0x5ADB)
if _0x3553 then
_0xDA8D.Text = _0x5ADB
_0xA3CE.configName = _0x5ADB
_0xF8BA()
_0x2ACB.Text =string.char(76,111,97,100,101,100,32).. _0x5ADB
else
_0x2ACB.Text = tostring(_0x0024)
end
end)
_0x2259.onClick(_0x6436, function()
_0x9CE8.Delete(_0xA3CE, _0x5ADB)
_0xF8BA()
_0x2ACB.Text =string.char(68,101,108,101,116,101,100,32).. _0x5ADB
end)
end
_0x56E7()
end
_0xDA8D.Focused:Connect(function() _0x2259.tween(_0x629D, { Color = _0x94FA.Color.Accent, Transparency = 0 }, _0x94FA.Motion.fast) end)
_0xDA8D.FocusLost:Connect(function()
_0x2259.tween(_0x629D, { Color = _0x94FA.Color.Border, Transparency = 0.25 }, _0x94FA.Motion.fast)
if #_0xDA8D.Text > 0 then _0xA3CE.configName = _0xDA8D.Text end
end)
_0x2259.onClick(_0x91AC, function()
local _0x64BB = _0xDA8D.Text
local _0x3553, _0x0024 = _0x9CE8.Save(_0xA3CE, _0x64BB)
if _0x3553 then
_0xA3CE.configName = _0x64BB
_0xF8BA()
_0x2ACB.Text =string.char(83,97,118,101,100,32).. _0x64BB
else
_0x2ACB.Text = tostring(_0x0024)
end
end)
_0x2259.onClick(_0x4DE2, function() _0x0B7F.closeConfigBrowser(_0xA3CE) end)
_0x2259.onClick(_0x5C5B, function() _0x0B7F.closeConfigBrowser(_0xA3CE) end)
_0xF8BA()
_0xB5EC.appear(_0xBB86, { _0x146F = _0x94FA.Motion.base, _0x47D9 = 6 })
return _0x5C5B
end
function _0x0B7F.configManager(_0xCA56, _0xA3CE)
local _0x8CF3, _0x385F = _0x0C71(_0xCA56)
local _0xD84A = _0x0B7F.card(_0x385F, { Size = UDim2.new(1, 0, 0, 104) })
_0xD84A.LayoutOrder = #_0x385F:GetChildren()
local _0x4645 = _0x2259.text(_0xD84A, {
Name =string.char(84,105,116,108,101),
Text =string.char(83,97,118,101,32,97,115),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -260, 0, 18),
Position = UDim2.fromOffset(14, 12),
ZIndex = 9,
})
_0x4645.TextTruncate = Enum.TextTruncate.AtEnd
local _0x93B7 = _0x2259.text(_0xD84A, {
Name =string.char(72,105,110,116),
Text =string.char(69,110,99,114,121,112,116,101,100,32,102,105,108,101,44,32,114,101,97,100,97,98,108,101,32,111,110,108,121,32,98,121,32,116,104,105,115,32,99,108,105,101,110,116),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -260, 0, 14),
Position = UDim2.fromOffset(14, 30),
ZIndex = 9,
})
_0x93B7.TextTruncate = Enum.TextTruncate.AtEnd
local _0xDA8D = Instance.new(string.char(84,101,120,116,66,111,120))
_0xDA8D.Name =string.char(67,111,110,102,105,103,78,97,109,101)_0xDA8D.BackgroundColor3 = _0x94FA.Color.Sunken
_0xDA8D.BorderSizePixel = 0
_0xDA8D.ClearTextOnFocus = false
_0xDA8D.Font = _0x94FA.Font.regular
_0xDA8D.TextSize = _0x94FA.Text.small
_0xDA8D.TextColor3 = _0x94FA.Color.Text
_0xDA8D.PlaceholderText =string.char(99,111,110,102,105,103,32,110,97,109,101)_0xDA8D.PlaceholderColor3 = _0x94FA.Color.Faint
_0xDA8D.TextXAlignment = Enum.TextXAlignment.Left
_0xDA8D.Text = _0xA3CE.configName orstring.char(100,101,102,97,117,108,116)_0xDA8D.Size = UDim2.fromOffset(170, 30)
_0xDA8D.AnchorPoint = Vector2.new(1, 0)
_0xDA8D.Position = UDim2.new(1, -96, 0, 12)
_0xDA8D.ZIndex = 10
_0xDA8D.Parent = _0xD84A
_0x2259.corner(_0xDA8D, _0x94FA.Radius.xs)
local _0x629D = _0x2259.stroke(_0xDA8D, _0x94FA.Color.Border, 1, 0.25)
_0x2259.pad(_0xDA8D, 10, 0, 10, 0)
local _0x91AC = _0x758B(_0xD84A, {
Name =string.char(83,97,118,101,67,111,110,102,105,103),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromOffset(74, 30),
Position = UDim2.new(1, -88, 0, 12),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
_0x2259.text(_0x91AC, {
Text =string.char(83,97,118,101),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.AccentText,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0x2ACB = _0x2259.text(_0xD84A, {
Name =string.char(83,116,97,116,117,115),
Text =string.char(78,111,32,102,105,108,101,32,115,101,108,101,99,116,101,100),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -28, 0, 14),
Position = UDim2.fromOffset(14, 56),
ZIndex = 9,
})
_0x2ACB.TextTruncate = Enum.TextTruncate.AtEnd
local _0x8736 = _0x2259.frame(_0xD84A, {
Name =string.char(65,117,116,111,82,111,119),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 26),
Position = UDim2.fromOffset(14, 74),
ZIndex = 9,
})
_0x2259.list(_0x8736, Enum.FillDirection.Horizontal, 8)
local _0xDD01 = _0x0B7F.toggleInline(_0x8736, {
Label =string.char(65,117,116,111,115,97,118,101),
Default = _0xA3CE.autoSave ~= false,
Callback = function(_0xDF5E)
_0xA3CE.autoSave = _0xDF5E
_0x9CE8.SetAutoSave(_0xA3CE, _0xDF5E)
end,
})
local _0xA6FD = _0x2259.frame(_0x385F, {
Name =string.char(67,111,110,102,105,103,76,105,115,116),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 0),
ZIndex = 8,
})
_0xA6FD.LayoutOrder = #_0x385F:GetChildren()
_0xA6FD.AutomaticSize = Enum.AutomaticSize.Y
_0x2259.list(_0xA6FD, Enum.FillDirection.Vertical, 6)
local function _0xA847(_0x5ADB)
_0xDA8D.Text = _0x5ADB
_0xA3CE.configName = _0x5ADB
local _0x6DB9 = _0xA3CE.flags[string.char(67,111,110,102,105,103,78,97,109,101)]
if _0x6DB9 then _0x0B7F.commit(_0xA3CE, _0x6DB9, _0x5ADB, true) end
end
local function _0x0936()
for _0x8CF3, _0x9DE3 in ipairs(_0xA6FD:GetChildren()) do
if _0x9DE3:IsA(string.char(71,117,105,79,98,106,101,99,116)) then _0x9DE3:Destroy() end
end
local _0x196C = _0x9CE8.List(_0xA3CE)
_0x2ACB.Text = #_0x196C == 0 andstring.char(78,111,32,115,97,118,101,100,32,99,111,110,102,105,103,115,32,121,101,116)or (#_0x196C ..string.char(32,115,97,118,101,100))
if #_0x196C == 0 then
local _0x4D87 = _0x2259.text(_0xA6FD, {
Name =string.char(69,109,112,116,121),
Text =string.char(83,97,118,101,100,32,99,111,110,102,105,103,115,32,97,112,112,101,97,114,32,104,101,114,101,46),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -8, 0, 26),
XAlign = Enum.TextXAlignment.Center,
ZIndex = 9,
})
_0x4D87.LayoutOrder = 1
return
end
for _0xC2DE, _0x5ADB in ipairs(_0x196C) do
local _0x1B9B = _0x0B7F.card(_0xA6FD, { Size = UDim2.new(1, 0, 0, 44) })
_0x1B9B.LayoutOrder = _0xC2DE
local _0x1A47 = _0x2259.text(_0x1B9B, {
Name =string.char(78,97,109,101),
Text = _0x5ADB,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -170, 0, 18),
Position = UDim2.fromOffset(14, 13),
ZIndex = 9,
})
_0x1A47.TextTruncate = Enum.TextTruncate.AtEnd
local _0x6210 = _0x758B(_0x1B9B, {
Name =string.char(76,111,97,100,95).. _0x5ADB,
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -134, 0, 9),
Radius = _0x94FA.Radius.xs,
ZIndex = 9,
})
_0x2259.stroke(_0x6210, _0x94FA.Color.Border, 1, 0.45)
_0x2259.text(_0x6210, {
Text =string.char(76,111,97,100),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 10,
})
local _0x6436 = _0x758B(_0x1B9B, {
Name =string.char(68,101,108,101,116,101,95).. _0x5ADB,
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -72, 0, 9),
Radius = _0x94FA.Radius.xs,
ZIndex = 9,
})
_0x2259.stroke(_0x6436, _0x94FA.Color.Danger, 1, 0.55)
_0x2259.text(_0x6436, {
Text =string.char(68,101,108,101,116,101),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Danger,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 10,
})
local function _0x02A9()
local _0x3553, _0x0024 = _0x9CE8.Load(_0xA3CE, _0x5ADB)
_0x2ACB.Text = _0x3553 and (string.char(76,111,97,100,101,100,32).. _0x5ADB) or tostring(_0x0024)
_0xA847(_0x5ADB)
if _0x3553 then _0x0936() end
end
_0x2259.onClick(_0x6210, _0x02A9)
_0x2259.onClick(_0x6436, function()
_0x9CE8.Delete(_0xA3CE, _0x5ADB)
_0x2ACB.Text =string.char(68,101,108,101,116,101,100,32).. _0x5ADB
_0x0936()
end)
_0x1B9B.MouseEnter:Connect(function() _0x2259.tween(_0x1B9B, { BackgroundColor3 = _0x94FA.Color.Surface2 }, _0x94FA.Motion.fast) end)
_0x1B9B.MouseLeave:Connect(function() _0x2259.tween(_0x1B9B, { BackgroundColor3 = _0x94FA.Color.Surface }, _0x94FA.Motion.fast) end)
end
end
_0xDA8D.Focused:Connect(function() _0x2259.tween(_0x629D, { Color = _0x94FA.Color.Accent, Transparency = 0 }, _0x94FA.Motion.fast) end)
_0xDA8D.FocusLost:Connect(function()
_0x2259.tween(_0x629D, { Color = _0x94FA.Color.Border, Transparency = 0.25 }, _0x94FA.Motion.fast)
if #_0xDA8D.Text > 0 then _0xA847(_0xDA8D.Text) end
end)
_0x2259.onClick(_0x91AC, function()
local _0x3553, _0x0024 = _0x9CE8.Save(_0xA3CE, _0xDA8D.Text)
_0x2ACB.Text = _0x3553 and (string.char(83,97,118,101,100,32).. _0xDA8D.Text) or tostring(_0x0024)
if _0x3553 then
_0xA847(_0xDA8D.Text)
_0x0936()
end
end)
_0x0B7F.flag(_0xA3CE,string.char(67,111,110,102,105,103,78,97,109,101), _0xA3CE.configName orstring.char(100,101,102,97,117,108,116), function(_0xDF5E)
_0xDA8D.Text = tostring(_0xDF5E)
_0xA3CE.configName = tostring(_0xDF5E)
end)
_0x0936()
_0xFFD1(_0xCA56, nil,string.char(67,111,110,102,105,103,115), _0xD84A, nil)
local _0x8CF3 = _0xDD01
return { Refresh = _0x0936 }
end
function _0x0B7F.toggleInline(_0x8BDF, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x703A = _0x2259.frame(_0x8BDF, {
Name =string.char(73,110,108,105,110,101,95).. tostring(_0xAF26.Label orstring.char(84,111,103,103,108,101)),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(140, 26),
ZIndex = 10,
})
_0x2259.list(_0x703A, Enum.FillDirection.Horizontal, 8)
local _0x38C5 = _0x2259.text(_0x703A, {
Text = _0xAF26.Label orstring.char(84,111,103,103,108,101),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
UiSize = UDim2.fromOffset(70, 26),
ZIndex = 10,
})
_0x38C5.TextTruncate = Enum.TextTruncate.AtEnd
local _0xECE4 = _0x2259.frame(_0x703A, {
Name =string.char(84,114,97,99,107),
Color = _0x94FA.Color.Border,
Size = UDim2.fromOffset(34, 18),
Position = UDim2.fromOffset(0, 4),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
_0x2259.stroke(_0xECE4, _0x94FA.Color.Border, 1, 0.55)
local _0xC594 = _0x2259.frame(_0xECE4, {
Name =string.char(75,110,111,98),
Color = _0x94FA.Color.Text,
Size = UDim2.fromOffset(14, 14),
Position = UDim2.fromOffset(2, 2),
Radius = _0x94FA.Radius.pill,
ZIndex = 11,
})
local _0xDF5E = _0xAF26.Default == true
local function _0xF28D(animate)
local _0x68C8 = UDim2.fromOffset(_0xDF5E and 18 or 2, 2)
if animate then
_0x2259.tween(_0xC594, { Position = _0x68C8 }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
_0x2259.tween(_0xECE4, { BackgroundColor3 = _0xDF5E and _0x94FA.Color.Accent or _0x94FA.Color.Border }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
else
_0xC594.Position = _0x68C8
_0xECE4.BackgroundColor3 = _0xDF5E and _0x94FA.Color.Accent or _0x94FA.Color.Border
end
end
_0xF28D(false)
_0x2259.onClick(_0x703A, function()
_0xDF5E = not _0xDF5E
_0xF28D(true)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0xDF5E) end
end)
return { Get = function() return _0xDF5E end }
end
function _0x0B7F.dropdown(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xDBF5 = _0xAF26.Options or {}
local _0x12D6 = _0xAF26.Description
local _0x1393 = _0x12D6 and 56 or 46
local _0xC05B = 34
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(83,101,108,101,99,116), _0x12D6, _0x1393)
_0xD84A.ClipsDescendants = true
local _0xA34E = _0xD84A
local _0xDF5E = _0xAF26.Default or (_0xDBF5[1] and (type(_0xDBF5[1]) ==string.char(116,97,98,108,101)and _0xDBF5[1].Name or _0xDBF5[1])) or""local _0xB6CC = _0x2259.text(_0xD84A, {
Name =string.char(67,117,114,114,101,110,116),
Text = tostring(_0xDF5E),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(150, 20),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -34, 0, _0x12D6 and 18 or 13),
ZIndex = 10,
})
local _0xF3FE = _0xEBF2.new(_0xD84A,string.char(99,104,101,118,114,111,110), 12, _0x94FA.Color.Faint)
_0xF3FE.AnchorPoint = Vector2.new(1, 0)
_0xF3FE.Position = UDim2.new(1, -14, 0, _0x12D6 and 22 or 17)
local _0xA6FD = _0x2259.frame(_0xD84A, {
Name =string.char(79,112,116,105,111,110,115),
Color = _0x94FA.Color.Surface,
Size = UDim2.new(1, 0, 0, 0),
Position = UDim2.fromOffset(0, _0x1393),
Clip = true,
ZIndex = 9,
})
_0x2259.pad(_0xA6FD, 10, 2, 10, 8)
_0x2259.list(_0xA6FD, Enum.FillDirection.Vertical, 2)
local _0x6508 = {}
local _0x6DB9
local _0xD82C = false
local _0xDAA6 = 0
local function _0xBEC4(_0x88C1, silent)
_0xDF5E = _0x88C1
_0xB6CC.Text = tostring(_0x88C1)
for _0xAFCE, _0x5D5B in pairs(_0x6508) do
local _0x13A6 = _0xAFCE == _0x88C1
_0x2259.tween(_0x5D5B.label, { TextColor3 = _0x13A6 and _0x94FA.Color.Text or _0x94FA.Color.Muted }, _0x94FA.Motion.fast)
_0x5D5B.mark.Visible = _0x13A6
end
if not silent and _0xAF26.Callback then pcall(_0xAF26.Callback, _0x88C1) end
end
for _0xC2DE, option in ipairs(_0xDBF5) do
local _0x088D = type(option) ==string.char(116,97,98,108,101)and option.Name or tostring(option)
local _0x9B6B = type(option) ==string.char(116,97,98,108,101)and option.Description or nil
local _0xE3A8 = _0x758B(_0xA6FD, {
Name =string.char(79,112,116,105,111,110).. _0xC2DE,
Color = _0x94FA.Color.Surface2,
Transparency = 1,
Size = UDim2.new(1, 0, 0, _0xC05B),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
_0xE3A8.LayoutOrder = _0xC2DE
local _0x38C5 = _0x2259.text(_0xE3A8, {
Text = _0x088D,
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.small,
Color = _0x088D == _0xDF5E and _0x94FA.Color.Text or _0x94FA.Color.Muted,
UiSize = UDim2.new(1, -30, 0, _0x9B6B and 14 or 34),
Position = UDim2.fromOffset(10, _0x9B6B and 4 or 0),
ZIndex = 11,
})
if _0x9B6B then
_0x2259.text(_0xE3A8, {
Text = _0x9B6B,
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -30, 0, 12),
Position = UDim2.fromOffset(10, 18),
ZIndex = 11,
})
end
local _0xBE6B = _0xEBF2.new(_0xE3A8,string.char(99,104,101,99,107), 12, _0x94FA.Color.Accent)
_0xBE6B.AnchorPoint = Vector2.new(1, 0.5)
_0xBE6B.Position = UDim2.new(1, -10, 0.5, 0)
_0xBE6B.Visible = _0x088D == _0xDF5E
_0xE3A8.MouseEnter:Connect(function()
_0x2259.tween(_0xE3A8, { BackgroundTransparency = 0.45 }, _0x94FA.Motion.fast)
end)
_0xE3A8.MouseLeave:Connect(function()
_0x2259.tween(_0xE3A8, { BackgroundTransparency = 1 }, _0x94FA.Motion.fast)
end)
_0x2259.onClick(_0xE3A8, function()
_0xDAA6 = os.clock() + 0.2
_0xBEC4(_0x088D, false)
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x088D, false)
_0xD82C = false
_0x2259.tween(_0xA34E, { Size = UDim2.new(1, 0, 0, _0x1393) }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
_0x2259.tween(_0xF3FE, { Rotation = 0 }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
end)
_0x6508[_0x088D] = { _0x38C5 = _0x38C5, _0xBE6B = _0xBE6B }
end
_0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0xDF5E, function(_0x88C1)
_0xBEC4(_0x88C1, true)
end)
_0xA34E.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
if os.clock() < _0xDAA6 then return end
_0xD82C = not _0xD82C
local _0xB535 = _0x1393 + (_0xD82C and (#_0xDBF5 * (_0xC05B + 2) + 10) or 0)
_0x2259.tween(_0xA34E, { Size = UDim2.new(1, 0, 0, _0xB535) }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
_0x2259.tween(_0xF3FE, { Rotation = _0xD82C and 180 or 0 }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
if _0xD82C then
_0xA6FD.Size = UDim2.new(1, 0, 0, #_0xDBF5 * (_0xC05B + 2) + 10)
_0xB5EC.appear(_0xA6FD, { _0x146F = _0x94FA.Motion.fast, _0xA6EC = 0.012 })
end
end)
return {
Get = function() return _0xDF5E end,
Set = function(_0x88C1, silent) _0xBEC4(_0x88C1, silent) end,
}
end
function _0x0B7F.input(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x10CE = _0xAF26.Width or 170
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(73,110,112,117,116), _0xAF26.Description, _0xAF26.Description and 56 or 46, _0x10CE + 28)
local _0x7790 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x7790.Name =string.char(70,105,101,108,100)_0x7790.BackgroundColor3 = _0x94FA.Color.Sunken
_0x7790.BorderSizePixel = 0
_0x7790.ClearTextOnFocus = false
_0x7790.Font = _0x94FA.Font.regular
_0x7790.TextSize = _0x94FA.Text.small
_0x7790.TextColor3 = _0x94FA.Color.Text
_0x7790.PlaceholderText = _0xAF26.Placeholder orstring.char(84,121,112,101,32,104,101,114,101,46,46,46)_0x7790.PlaceholderColor3 = _0x94FA.Color.Faint
_0x7790.TextXAlignment = Enum.TextXAlignment.Left
_0x7790.Text = _0xAF26.Default or""_0x7790.Size = UDim2.fromOffset(_0x10CE, 30)
_0x7790.AnchorPoint = Vector2.new(1, 0.5)
_0x7790.Position = UDim2.new(1, -14, 0.5, 0)
_0x7790.ZIndex = 10
_0x7790.Parent = _0xD84A
_0x2259.corner(_0x7790, _0x94FA.Radius.xs)
local _0x81CC = _0x2259.stroke(_0x7790, _0x94FA.Color.Border, 1, 0.2)
_0x2259.pad(_0x7790, 10, 0, 10, 0)
_0x7790.Focused:Connect(function()
_0x2259.tween(_0x81CC, { Color = _0x94FA.Color.Accent, Transparency = 0 }, _0x94FA.Motion.fast)
end)
_0x7790.FocusLost:Connect(function(enterPressed)
_0x2259.tween(_0x81CC, { Color = _0x94FA.Color.Border, Transparency = 0.2 }, _0x94FA.Motion.base)
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0x7790.Text, enterPressed) end
local _0x6DB9 = _0xCA56.state.flags[_0xAF26.Flag]
if _0x6DB9 then
_0x6DB9.value = _0x7790.Text
if _0xCA56.state.onFlagChanged then _0xCA56.state.onFlagChanged(_0xAF26.Flag, _0x7790.Text) end
end
end)
local _0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0x7790.Text, function(_0x88C1)
_0x7790.Text = tostring(_0x88C1)
end)
return {
Get = function() return _0x7790.Text end,
Set = function(_0x88C1, silent)
_0x7790.Text = tostring(_0x88C1)
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, silent)
end,
}
end
local function _0xD9B9(input)
local _0xF934 = input.UserInputType
if _0xF934 == Enum.UserInputType.Keyboard then
return input.KeyCode.Name
end
local _0x5ADB = _0xF934.Name
if _0x5ADB:sub(1, 11) ==string.char(77,111,117,115,101,66,117,116,116,111,110)then
return _0x5ADB
end
if _0x5ADB:sub(1, 7) ==string.char(71,97,109,101,112,97,100)then
return input.KeyCode.Name
end
if _0xF934 == Enum.UserInputType.MouseWheel then
returnstring.char(77,111,117,115,101,87,104,101,101,108)end
return nil
end
function _0x0B7F.keybind(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0xD84A = _0x7668(_0xCA56, _0xAF26.Sub, _0xAF26.Name orstring.char(75,101,121,98,105,110,100), _0xAF26.Description, _0xAF26.Description and 56 or 46)
local _0xE3A8 = _0x758B(_0xD84A, {
Name =string.char(75,101,121),
Color = _0x94FA.Color.Sunken,
Size = UDim2.fromOffset(108, 28),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0),
Radius = _0x94FA.Radius.xs,
ZIndex = 10,
})
_0x2259.stroke(_0xE3A8, _0x94FA.Color.Border, 1, 0.2)
local _0x5B18 = _0x2259.text(_0xE3A8, {
Text = _0xAF26.Default orstring.char(78,111,110,101),
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
local _0xDF5E = _0xAF26.Default orstring.char(78,111,110,101)local _0x8910 = false
local _0x6DB9 = _0x0B7F.flag(_0xCA56.state, _0xAF26.Flag, _0xDF5E, function(_0x88C1)
_0xDF5E = tostring(_0x88C1)
_0x5B18.Text = _0xDF5E
_0x5B18.TextColor3 = _0x94FA.Color.Text
_0x2259.tween(_0xE3A8, { BackgroundColor3 = _0x94FA.Color.Accent }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft, nil, function()
_0x2259.tween(_0xE3A8, { BackgroundColor3 = _0x94FA.Color.Sunken }, _0x94FA.Motion.slow)
end)
end)
_0x2259.onClick(_0xE3A8, function()
_0x8910 = true
_0xCA56.state.capturingKey = true
_0x5B18.Text =string.char(80,114,101,115,115,32,97,110,121,32,107,101,121)_0x5B18.TextColor3 = _0x94FA.Color.Accent
end)
_0xCA56.state.jan:Add(_0x3440.InputBegan:Connect(function(input, processed)
if not _0x8910 or processed then return end
local _0x178C = _0xD9B9(input)
if not _0x178C then return end
_0x8910 = false
_0xCA56.state.capturingKey = nil
if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.Escape then
_0x5B18.Text = _0xDF5E
_0x5B18.TextColor3 = _0x94FA.Color.Muted
return
end
_0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x178C, false)
if not _0x6DB9 then
_0xDF5E = _0x178C
_0x5B18.Text = _0x178C
_0x5B18.TextColor3 = _0x94FA.Color.Text
end
if _0xAF26.Callback then pcall(_0xAF26.Callback, _0x178C) end
end))
return {
Get = function() return _0xDF5E end,
Set = function(_0x88C1, silent) _0x0B7F.commit(_0xCA56.state, _0x6DB9, _0x88C1, silent) end,
}
end
function _0x0B7F.note(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, _0xAF26.Sub)
local _0xD84A = _0x0B7F.card(_0x385F, { Size = UDim2.new(1, 0, 0, 0), Color = _0x94FA.Color.Surface })
_0xD84A.LayoutOrder = #_0x385F:GetChildren()
_0xD84A.AutomaticSize = Enum.AutomaticSize.Y
_0x2259.pad(_0xD84A, 14, 12, 14, 12)
_0x2259.list(_0xD84A, Enum.FillDirection.Vertical, 6)
local _0x4645 = _0x2259.text(_0xD84A, {
Name =string.char(78,111,116,101,84,105,116,108,101),
Text = _0xAF26.Title or"",
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, 0, 0, 18),
ZIndex = 9,
})
_0x4645.TextTruncate = Enum.TextTruncate.AtEnd
local _0xD96A = _0x2259.text(_0xD84A, {
Name =string.char(78,111,116,101,84,101,120,116),
Text = _0xAF26.Text or"",
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, 0, 0, 0),
ZIndex = 9,
})
_0xD96A.AutomaticSize = Enum.AutomaticSize.Y
_0xFFD1(_0xCA56, _0xAF26.Sub, _0xAF26.Title orstring.char(78,111,116,101), _0xD84A, nil)
return _0xD84A
end
function _0x0B7F.emptyState(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, _0xAF26.Sub)
local _0xD84A = _0x0B7F.card(_0x385F, { Size = UDim2.new(1, 0, 0, 156), Color = _0x94FA.Color.Surface })
_0xD84A.LayoutOrder = #_0x385F:GetChildren()
local _0xDCD3 = _0x2259.frame(_0xD84A, {
Name =string.char(73,99,111,110),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(40, 40),
Anchor = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 24),
Radius = _0x94FA.Radius.md,
ZIndex = 9,
})
local _0xC96B = _0xEBF2.new(_0xDCD3, _0xAF26.Icon orstring.char(115,113,117,97,114,101), 20, _0x94FA.Color.Faint)
_0xC96B.Position = UDim2.fromOffset(10, 10)
_0x2259.text(_0xD84A, {
Name =string.char(84,105,116,108,101),
Text = _0xAF26.Title orstring.char(78,111,116,104,105,110,103,32,104,101,114,101,32,121,101,116),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -40, 0, 18),
Position = UDim2.fromOffset(20, 76),
ZIndex = 9,
})
local _0xD96A = _0x2259.text(_0xD84A, {
Name =string.char(84,101,120,116),
Text = _0xAF26.Text or"",
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
Wrap = true,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.new(1, -60, 0, 0),
Position = UDim2.fromOffset(30, 98),
ZIndex = 9,
})
_0xD96A.AutomaticSize = Enum.AutomaticSize.Y
_0xFFD1(_0xCA56, _0xAF26.Sub, _0xAF26.Title orstring.char(78,111,116,104,105,110,103,32,104,101,114,101,32,121,101,116), _0xD84A, nil)
return _0xD84A
end
function _0x0B7F.infoGrid(_0xCA56, _0x53C8)
local _0xAF26 = _0x53C8 or {}
local _0x2B85 = _0xAF26.Items or {}
local _0x8CF3, _0x385F = _0x0C71(_0xCA56, _0xAF26.Sub)
local _0xB463 = math.max(1, math.min(_0xAF26.Columns or 2, 4))
local _0x62CB = 58
local _0xCB5E = 8
local _0x9E70 = math.max(1, math.ceil(#_0x2B85 / _0xB463))
local _0xF848 = _0x2259.frame(_0x385F, {
Name =string.char(73,110,102,111,71,114,105,100),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, _0x9E70 * _0x62CB + (_0x9E70 - 1) * _0xCB5E),
ZIndex = 8,
})
_0xF848.LayoutOrder = #_0x385F:GetChildren()
local _0x6526 = Instance.new(string.char(85,73,71,114,105,100,76,97,121,111,117,116))
_0x6526.Name =string.char(71,114,105,100,76,97,121,111,117,116)_0x6526.CellSize = UDim2.new(1 / _0xB463, -(_0xCB5E * (_0xB463 - 1)) / _0xB463, 0, _0x62CB)
_0x6526.CellPadding = UDim2.fromOffset(_0xCB5E, _0xCB5E)
_0x6526.FillDirectionMaxCells = _0xB463
_0x6526.FillDirection = Enum.FillDirection.Horizontal
_0x6526.SortOrder = Enum.SortOrder.LayoutOrder
_0x6526.Parent = _0xF848
local _0xDA6C = {}
for _0xC2DE, _0x1349 in ipairs(_0x2B85) do
local _0x88A2, _0x81CC = _0x0B7F.card(_0xF848, {
Name =string.char(67,101,108,108,95).. (_0x1349.Label or _0xC2DE),
Color = _0x94FA.Color.Surface,
Size = UDim2.new(1 / _0xB463, -(_0xCB5E * (_0xB463 - 1)) / _0xB463, 0, _0x62CB),
ZIndex = 9,
})
_0x88A2.LayoutOrder = _0xC2DE
local _0x38C5 = _0x2259.text(_0x88A2, {
Text = string.upper(_0x1349.Label or""),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -28, 0, 14),
Position = UDim2.fromOffset(14, 12),
ZIndex = 10,
})
_0x38C5.TextTruncate = Enum.TextTruncate.AtEnd
local _0xDF5E = _0x2259.text(_0x88A2, {
Text = tostring(_0x1349.Value orstring.char(226,128,148)),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.subtitle,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -28, 0, 20),
Position = UDim2.fromOffset(14, 28),
ZIndex = 10,
})
_0xDF5E.TextTruncate = Enum.TextTruncate.AtEnd
_0xDA6C[_0x1349.Label or tostring(_0xC2DE)] = { _0x88A2 = _0x88A2, _0x38C5 = _0x38C5, _0xDF5E = _0xDF5E, _0x81CC = _0x81CC }
_0xFFD1(_0xCA56, _0xAF26.Sub, _0x1349.Label or (string.char(67,101,108,108,32).. _0xC2DE), _0x88A2, _0x81CC)
end
return {
Cells = _0xDA6C,
Set = function(_0x38C5, _0xDF5E, _0x015B)
local _0x5D5B = _0xDA6C[_0x38C5]
if not _0x5D5B then return end
if _0x5D5B.value.Text ~= tostring(_0xDF5E) then
_0x5D5B.value.Text = tostring(_0xDF5E)
if _0x015B then _0x5D5B.value.TextColor3 = _0x015B end
end
end,
}
end
_0xF3B6 = {}
local function _0x4F82()
local _0xD86E = tonumber(os.date(string.char(37,72))) or 12
if _0xD86E < 5 then returnstring.char(71,111,111,100,32,110,105,103,104,116)end
if _0xD86E < 12 then returnstring.char(71,111,111,100,32,109,111,114,110,105,110,103)end
if _0xD86E < 18 then returnstring.char(71,111,111,100,32,97,102,116,101,114,110,111,111,110)end
returnstring.char(71,111,111,100,32,101,118,101,110,105,110,103)end
local function _0xAF64()
local _0xB15B = _0xCE67.ClockTime
local _0xFDA3 = math.floor(_0xB15B) % 24
local _0x29FC = math.floor((_0xB15B - math.floor(_0xB15B)) * 60)
return string.format(string.char(37,48,50,100,58,37,48,50,100), _0xFDA3, _0x29FC)
end
local function _0xAB5E(_0xCA69)
local _0x9D85 = math.max(0, math.floor(tonumber(_0xCA69) or 0))
local _0xFDA3 = math.floor(_0x9D85 / 3600)
local _0x29FC = math.floor((_0x9D85 % 3600) / 60)
if _0xFDA3 > 0 then
return string.format(string.char(37,100,104,32,37,48,50,100,109), _0xFDA3, _0x29FC)
end
return string.format(string.char(37,100,109,32,37,48,50,100,115), _0x29FC, _0x9D85 % 60)
end
local function _0x340D()
local _0x3553, _0xDF5E = pcall(function() return identifyexecutor() end)
if _0x3553 and type(_0xDF5E) ==string.char(115,116,114,105,110,103)then return _0xDF5E end
returnstring.char(85,110,107,110,111,119,110)end
_0xF3B6.liveStats = function(_0xA3CE, _0xF848)
local _0x1748, _0x5C5D, _0x3DC4 = 0, 0, 60
_0xA3CE.jan:Add(_0x21FC.RenderStepped:Connect(function(_0x0118)
_0x1748 = _0x1748 + 1
_0x5C5D = _0x5C5D + _0x0118
if _0x5C5D >= 0.5 then
_0x3DC4 = math.floor(_0x1748 / _0x5C5D + 0.5)
_0x1748 = 0
_0x5C5D = 0
end
end))
local _0x6F80 =string.char(68,101,116,101,99,116,105,110,103)task.spawn(function()
local _0xFDF3 = _0xE1A9()
local _0x3553, _0xDF5E = pcall(function()
return _0x1812:GetCountryRegionForPlayerAsync(_0xFDF3)
end)
if _0x3553 and type(_0xDF5E) ==string.char(115,116,114,105,110,103)and #_0xDF5E > 0 then
_0x6F80 = _0xDF5E
else
_0x6F80 =string.char(72,105,100,100,101,110)end
end)
local _0xC293 = 0
task.spawn(function()
local _0x282B
pcall(function()
local _0xB31C = game:GetService(string.char(83,116,97,116,115))
_0x282B = _0xB31C.Network.ServerStatsItem[string.char(68,97,116,97,32,80,105,110,103)]
end)
while not _0xA3CE.destroyed do
if _0x282B then
local _0x3553, _0xDF5E = pcall(function() return _0x282B:GetValue() end)
if _0x3553 and type(_0xDF5E) ==string.char(110,117,109,98,101,114)then _0xC293 = math.floor(_0xDF5E + 0.5) end
end
_0xF848.Set(string.char(80,105,110,103), _0xC293 ..string.char(32,109,115))
task.wait(1)
end
end)
task.spawn(function()
local _0xCBC6 = (_0x9CE8 and _0x9CE8.Runs and _0x9CE8.Runs()) or 1
_0xF848.Set(string.char(69,120,101,99,117,116,111,114), _0x340D())
_0xF848.Set(string.char(69,120,101,99,117,116,105,111,110,115), tostring(_0xCBC6))
while not _0xA3CE.destroyed do
_0xF848.Set(string.char(70,80,83), tostring(_0x3DC4))
_0xF848.Set(string.char(83,101,114,118,101,114,32,82,101,103,105,111,110), _0x6F80)
_0xF848.Set(string.char(84,105,109,101,32,111,102,32,68,97,121), _0xAF64())
local _0x795E, _0xA059 = pcall(function() return _0xD23A:GetPlayers() end)
if _0x795E and type(_0xA059) ==string.char(116,97,98,108,101)then
_0xF848.Set(string.char(80,108,97,121,101,114,115), tostring(#_0xA059))
end
local _0x5670, _0x8C32 = pcall(function() return workspace.DistributedGameTime end)
if _0x5670 and type(_0x8C32) ==string.char(110,117,109,98,101,114)then
_0xF848.Set(string.char(83,101,114,118,101,114,32,85,112,116,105,109,101), _0xAB5E(_0x8C32))
else
_0xF848.Set(string.char(83,101,114,118,101,114,32,85,112,116,105,109,101), _0xAB5E(os.clock()))
end
task.wait(0.5)
end
end)
end
local function _0x6672(_0xCA56, _0xA3CE)
local _0x8CF3, _0x385F = _0x0C71(_0xCA56)
local _0xD84A, _0x81CC = _0x0B7F.card(_0x385F, { Size = UDim2.new(1, 0, 0, 88) })
_0xD84A.LayoutOrder = #_0x385F:GetChildren()
_0xFFD1(_0xCA56, nil,string.char(80,114,111,102,105,108,101,32,99,97,114,100), _0xD84A, _0x81CC)
local _0xFDF3 = _0xE1A9()
local _0xA25B = _0xFDF3 and _0xFDF3.Name orstring.char(80,108,97,121,101,114)local _0x9AB4 = _0xFDF3 and _0xFDF3.DisplayName or _0xA25B
local _0x7DB3 = _0xFDF3 and _0xFDF3.UserId or 0
local _0xD652 = _0x2259.frame(_0xD84A, {
Name =string.char(65,118,97,116,97,114),
Color = _0x94FA.Color.Surface2,
Size = UDim2.fromOffset(46, 46),
Position = UDim2.fromOffset(16, 21),
Radius = _0x94FA.Radius.md,
ZIndex = 10,
})
_0x2259.stroke(_0xD652, _0x94FA.Color.Border, 1, 0.2)
local _0xCF6A = _0x2259.text(_0xD652, {
Text = string.upper(string.sub(_0xA25B, 1, 1)),
Font = _0x94FA.Font.black,
TextSize = 18,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Center,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 11,
})
task.spawn(function()
local _0x3553, _0x11F8 = pcall(function()
return _0xD23A:GetUserThumbnailAsync(_0x7DB3, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
end)
if _0x3553 and _0x11F8 and _0xD652.Parent then
local _0x0F1A = _0x2259.image(_0xD652, {
Image = _0x11F8,
UiSize = UDim2.fromScale(1, 1),
ZIndex = 12,
})
_0x2259.corner(_0x0F1A, _0x94FA.Radius.md)
_0xCF6A.Visible = false
_0xB5EC.appear(_0x0F1A, { _0x146F = _0x94FA.Motion.slow })
end
end)
local _0x3150 = _0x2259.text(_0xD84A, {
Name =string.char(72,101,108,108,111),
Text =string.char(72,101,108,108,111,44,32).. _0x9AB4,
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.subtitle,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -292, 0, 20),
Position = UDim2.fromOffset(74, 23),
ZIndex = 10,
})
_0x3150.TextTruncate = Enum.TextTruncate.AtEnd
_0x2259.text(_0xD84A, {
Name =string.char(71,114,101,101,116,105,110,103),
Text = _0x4F82(),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -292, 0, 16),
Position = UDim2.fromOffset(74, 45),
ZIndex = 10,
})
local _0xD682 = _0x2259.text(_0xD84A, {
Name =string.char(72,97,110,100,108,101),
Text =string.char(64).. _0xA25B,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(190, 16),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -16, 0, 24),
ZIndex = 10,
})
_0xD682.TextTruncate = Enum.TextTruncate.AtEnd
local _0xE999 = _0x2259.text(_0xD84A, {
Name =string.char(83,101,115,115,105,111,110),
Text =string.char(115,101,115,115,105,111,110,32,48,58,48,48),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(190, 16),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -16, 0, 44),
ZIndex = 10,
})
local _0x68A7 = os.clock()
_0xA3CE.jan:Add(_0x21FC.Heartbeat:Connect(function()
if not _0xE999.Parent then return end
local _0xCA69 = math.floor(os.clock() - _0x68A7)
_0xE999.Text = string.format(string.char(115,101,115,115,105,111,110,32,37,100,58,37,48,50,100), math.floor(_0xCA69 / 60), _0xCA69 % 60)
end))
return _0xD84A
end
_0xF3B6.home = function(_0xCA56, _0xA3CE)
local _0xB834 =string.char(68,101,116,97,105,108,115,32,65,110,100,32,73,110,102,111)_0x6672(_0xCA56, _0xA3CE)
_0x0B7F.section(_0xCA56,string.char(83,121,115,116,101,109,32,73,110,102,111),string.char(76,105,118,101,32,99,108,105,101,110,116,44,32,115,101,115,115,105,111,110,32,97,110,100,32,115,101,114,118,101,114,32,105,110,102,111),string.char(103,114,105,100), _0xB834)
local _0xF848 = _0x0B7F.infoGrid(_0xCA56, {
Sub = _0xB834,
Items = {
{ Label =string.char(70,80,83), Value =string.char(54,48)},
{ Label =string.char(80,105,110,103), Value =string.char(48,32,109,115)},
{ Label =string.char(69,120,101,99,117,116,111,114), Value = _0x340D() },
{ Label =string.char(69,120,101,99,117,116,105,111,110,115), Value =string.char(49)},
{ Label =string.char(80,108,97,121,101,114,115), Value =string.char(45,45)},
{ Label =string.char(83,101,114,118,101,114,32,85,112,116,105,109,101), Value =string.char(45,45)},
{ Label =string.char(83,101,114,118,101,114,32,82,101,103,105,111,110), Value =string.char(68,101,116,101,99,116,105,110,103)},
{ Label =string.char(84,105,109,101,32,111,102,32,68,97,121), Value = _0xAF64() },
},
})
_0xF3B6.liveStats(_0xA3CE, _0xF848)
_0x0B7F.section(_0xCA56,string.char(65,99,99,111,117,110,116),string.char(87,104,111,32,105,115,32,98,101,104,105,110,100,32,116,104,105,115,32,99,108,105,101,110,116),string.char(105,110,102,111), _0xB834)
local _0xFDF3 = _0xE1A9()
local _0x726E = _0xFDF3 and _0xFDF3.AccountAge or 0
_0x0B7F.infoGrid(_0xCA56, {
Sub = _0xB834,
Items = {
{ Label =string.char(85,115,101,114,110,97,109,101), Value = _0xFDF3 and _0xFDF3.Name orstring.char(80,108,97,121,101,114)},
{ Label =string.char(85,115,101,114,32,73,68), Value = tostring(_0xFDF3 and _0xFDF3.UserId or 0) },
{ Label =string.char(65,99,99,111,117,110,116,32,65,103,101), Value = tostring(_0x726E) ..string.char(32,100)},
{ Label =string.char(80,108,97,99,101,32,73,68), Value = tostring(game.PlaceId or 0) },
},
})
local _0xCB53 =string.char(83,99,114,105,112,116,32,67,104,97,110,103,101,108,111,103)_0x0B7F.section(_0xCA56,string.char(82,101,108,101,97,115,101,32,110,111,116,101,115),string.char(87,104,97,116,32,105,115,32,105,110,115,105,100,101,32,116,104,105,115,32,98,117,105,108,100),string.char(108,97,121,101,114,115), _0xCB53)
local _0x36DD = {
{ Version =string.char(49), Date =string.char(51,49,46,49,49,46,50,54), Notes = {string.char(72,117,98,32,99,114,101,97,116,101,100,58,32,119,105,110,100,111,119,44,32,115,105,100,101,98,97,114,44,32,115,117,98,116,97,98,115,32,97,110,100,32,112,97,103,101,32,116,114,97,110,115,105,116,105,111,110,115),string.char(67,111,110,116,114,111,108,115,58,32,98,117,116,116,111,110,44,32,115,119,105,116,99,104,44,32,115,108,105,100,101,114,32,119,105,116,104,32,97,32,110,117,109,98,101,114,44,32,110,117,109,98,101,114,32,102,105,101,108,100,32,97,110,100,32,116,97,98,115),string.char(67,111,110,102,105,103,115,58,32,101,110,99,114,121,112,116,101,100,32,102,105,108,101,115,44,32,97,117,116,111,115,97,118,101,32,97,110,100,32,109,97,110,117,97,108,32,115,97,118,101,32,111,114,32,108,111,97,100),string.char(79,110,101,32,105,110,115,116,97,110,99,101,32,111,110,108,121,58,32,97,32,110,101,119,101,114,32,99,111,112,121,32,114,101,116,105,114,101,115,32,116,104,101,32,111,108,100,32,111,110,101,44,32,99,108,111,115,101,32,114,101,109,111,118,101,115,32,101,118,101,114,121,116,104,105,110,103),
} },
}
for _0x8CF3, release in ipairs(_0x36DD) do
local _0xD84A = _0x0B7F.card(_0xCA56.subs[2].frame, { Size = UDim2.new(1, 0, 0, 0) })
_0xD84A.AutomaticSize = Enum.AutomaticSize.Y
_0xD84A.LayoutOrder = #_0xCA56.subs[2].frame:GetChildren()
_0x2259.pad(_0xD84A, 16, 14, 16, 14)
_0x2259.list(_0xD84A, Enum.FillDirection.Vertical, 6)
local _0x1B9B = _0x2259.frame(_0xD84A, { Color = _0x94FA.Color.Canvas, Transparency = 1, Size = UDim2.new(1, 0, 0, 20) })
_0x1B9B.LayoutOrder = 1
local _0xC13E = _0x2259.text(_0x1B9B, {
Text =string.char(118).. release.Version,
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.fromOffset(60, 20),
ZIndex = 10,
})
_0xC13E.TextTruncate = Enum.TextTruncate.AtEnd
local _0xB9CA = _0x2259.text(_0x1B9B, {
Text = release.Date,
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Faint,
UiSize = UDim2.new(1, -70, 0, 20),
Position = UDim2.fromOffset(62, 0),
ZIndex = 10,
})
_0xB9CA.TextTruncate = Enum.TextTruncate.AtEnd
for noteIndex, note in ipairs(release.Notes) do
local _0x38C5 = _0x2259.text(_0xD84A, {
Text =string.char(226,128,162,32,32).. note,
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.small,
Color = _0x94FA.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, 0, 0, 0),
ZIndex = 10,
})
_0x38C5.LayoutOrder = 1 + noteIndex
_0x38C5.AutomaticSize = Enum.AutomaticSize.Y
end
end
end
local _0xBD19 = {}
_0xBD19.supported = false
_0xBD19.combat = nil
_0xBD19.reason = nil
_0xBD19.state = nil
_0xBD19.bulletPatched = false
_0xBD19.indicator = nil
_0xBD19.rotationConn = nil
_0xBD19.lastDiag = 0
function _0xBD19.isActive(_0xA3CE)
if not _0xBD19.supported or not _0xA3CE or _0xA3CE.destroyed then
return false
end
local _0xCA56 = _0xA3CE.flags and _0xA3CE.flags.HelpUse
return _0xCA56 ~= nil and _0xCA56.value == true
end
local function _0x1328(_0xA3CE, _0x5ADB)
local _0xCA56 = _0xA3CE and _0xA3CE.flags and _0xA3CE.flags[_0x5ADB]
return _0xCA56 and _0xCA56.value
end
function _0xBD19.number(_0xA3CE, _0x5ADB, fallback)
local _0xDF5E = tonumber(_0x1328(_0xA3CE, _0x5ADB))
if _0xDF5E then return _0xDF5E end
return fallback
end
function _0xBD19.text(_0xA3CE, _0x5ADB, fallback)
local _0xDF5E = _0x1328(_0xA3CE, _0x5ADB)
if type(_0xDF5E) ==string.char(115,116,114,105,110,103)then return _0xDF5E end
return fallback
end
function _0xBD19.bool(_0xA3CE, _0x5ADB, fallback)
local _0xDF5E = _0x1328(_0xA3CE, _0x5ADB)
if type(_0xDF5E) ==string.char(98,111,111,108,101,97,110)then return _0xDF5E end
return fallback
end
local function _0xB795()
return game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
end
local function _0x2566(raw)
local _0xAFC6 = {}
local _0xE184 = 0
for _0x5ADB in string.gmatch(raw or"",string.char(91,94,44,59,93,43)) do
_0x5ADB = string.match(_0x5ADB,string.char(94,37,115,42,40,46,45,41,37,115,42,36))
if _0x5ADB ~=""then
_0xAFC6[_0x5ADB] = true
_0xE184 = _0xE184 + 1
end
end
if _0xE184 == 0 then return nil end
return _0xAFC6
end
local function _0xD26E(_0x7E8E)
local _0xCFFF = RaycastParams.new()
_0xCFFF.FilterType = Enum.RaycastFilterType.Exclude
_0xCFFF.IgnoreWater = true
local _0xCE01 = {}
if _0x7E8E and _0x7E8E.Character then table.insert(_0xCE01, _0x7E8E.Character) end
local _0x45FA = workspace.CurrentCamera
if _0x45FA then table.insert(_0xCE01, _0x45FA) end
local _0x4BF4 = workspace:FindFirstChild(string.char(69,102,102,101,99,116,115))
if _0x4BF4 then table.insert(_0xCE01, _0x4BF4) end
local _0xF9B6 = workspace:FindFirstChild(string.char(80,105,99,107,117,112,115))
if _0xF9B6 then table.insert(_0xCE01, _0xF9B6) end
local _0x5E59 = workspace:FindFirstChild(string.char(83,80,72,95,87,111,114,107,115,112,97,99,101))
if _0x5E59 then table.insert(_0xCE01, _0x5E59) end
_0xCFFF.FilterDescendantsInstances = _0xCE01
return _0xCFFF
end
local function _0x6E4D(_0x6327)
local _0x3DEB = _0x6327:FindFirstAncestorOfClass(string.char(77,111,100,101,108))
while _0x3DEB do
if _0x3DEB:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100)) then
return _0x3DEB
end
_0x3DEB = _0x3DEB:FindFirstAncestorOfClass(string.char(77,111,100,101,108))
end
return nil
end
local function _0x241A(_0x00C0, _0x27E9, _0x1453)
local _0xCFFF = RaycastParams.new()
_0xCFFF.FilterType = Enum.RaycastFilterType.Exclude
_0xCFFF.IgnoreWater = true
local _0xCE01 = {}
if _0x1453 then table.insert(_0xCE01, _0x1453) end
local _0x45FA = workspace.CurrentCamera
if _0x45FA then table.insert(_0xCE01, _0x45FA) end
local _0x5E59 = workspace:FindFirstChild(string.char(83,80,72,95,87,111,114,107,115,112,97,99,101))
if _0x5E59 then table.insert(_0xCE01, _0x5E59) end
local _0x4BF4 = workspace:FindFirstChild(string.char(69,102,102,101,99,116,115))
if _0x4BF4 then table.insert(_0xCE01, _0x4BF4) end
local _0xF9B6 = workspace:FindFirstChild(string.char(80,105,99,107,117,112,115))
if _0xF9B6 then table.insert(_0xCE01, _0xF9B6) end
_0xCFFF.FilterDescendantsInstances = _0xCE01
for _0x8CF3 = 1, 6 do
local _0x4055 = workspace:Raycast(_0x00C0, _0x27E9 * 1500, _0xCFFF)
if not _0x4055 then
return nil, nil
end
local _0x66A8 = _0x4055.Instance
local _0x3DEB = _0x6E4D(_0x66A8)
if _0x3DEB and _0x66A8.Name ==string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)then
table.insert(_0xCE01, _0x66A8)
_0xCFFF.FilterDescendantsInstances = _0xCE01
elseif _0x3DEB then
if _0x3DEB ~= _0x1453 then
return _0x66A8, _0x4055.Position
end
return nil, nil
elseif _0x66A8.Transparency >= 0.9 then
table.insert(_0xCE01, _0x66A8)
_0xCFFF.FilterDescendantsInstances = _0xCE01
elseif not _0x66A8.CanCollide and _0x66A8.Transparency > 0.3 then
table.insert(_0xCE01, _0x66A8)
_0xCFFF.FilterDescendantsInstances = _0xCE01
else
return nil, nil
end
end
return nil, nil
end
function _0xBD19.selectTarget(_0xA3CE)
local _0x45FA = workspace.CurrentCamera
if not _0x45FA then return nil end
local _0x18D4 = _0x45FA.ViewportSize
local _0x264F = _0x3440:GetMouseLocation()
local _0xBE6D = Vector2.new(_0x264F.X, _0x264F.Y)
local _0xBCC5 = _0xBD19.number(_0xA3CE,string.char(72,101,108,112,85,115,101,70,79,86), 100)
local _0x0566 = _0xBD19.bool(_0xA3CE,string.char(72,101,108,112,85,115,101,79,119,110,84,101,97,109), true)
local _0x6FA1 = _0xBD19.bool(_0xA3CE,string.char(72,101,108,112,85,115,101,87,97,108,108,67,104,101,99,107), true)
local _0x3337 = _0x2566(_0xBD19.text(_0xA3CE,string.char(72,101,108,112,85,115,101,84,101,97,109,115),""))
local _0x7E8E = _0xB795()
local _0x023E = _0x7E8E and _0x7E8E.Team
local _0xCFFF = _0xD26E(_0x7E8E)
local _0xDFB0 = nil
local _0x48AF = nil
for _0x8CF3, _0xFDF3 in ipairs(_0xD23A:GetPlayers()) do
if _0xFDF3 ~= _0x7E8E then
local _0x1054 = _0xFDF3.Team
local _0x41F7 = false
if _0x0566 and _0x1054 ~= nil and _0x023E ~= nil and _0x1054 == _0x023E then
_0x41F7 = true
end
if not _0x41F7 and _0x3337 ~= nil and _0x1054 ~= nil and _0x3337[_0x1054.Name] then
_0x41F7 = true
end
if not _0x41F7 then
local _0xCE00 = _0xFDF3.Character
local _0x35AC = _0xCE00 and _0xCE00:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x1AF2 = _0xCE00 and _0xCE00:FindFirstChild(string.char(72,101,97,100))
if _0x35AC and _0x35AC.Health > 0 and _0x1AF2 then
local _0xF53C = { _0x1AF2 }
local _0x8AAB = _0xCE00:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x8AAB then
table.insert(_0xF53C, _0x8AAB)
end
local _0x9ED2 = _0xCE00:FindFirstChild(string.char(85,112,112,101,114,84,111,114,115,111)) or _0xCE00:FindFirstChild(string.char(84,111,114,115,111))
if _0x9ED2 then
table.insert(_0xF53C, _0x9ED2)
end
local _0x346E = nil
for _0x8CF3, _0x6327 in ipairs(_0xF53C) do
local _0x045D, _0x2065 = _0x45FA:WorldToViewportPoint(_0x6327.Position)
if _0x2065 and _0x045D.Z > 0 then
local _0xF9C0 = (Vector2.new(_0x045D.X, _0x045D.Y) - _0xBE6D).Magnitude
if _0x346E == nil or _0xF9C0 < _0x346E then
_0x346E = _0xF9C0
end
end
end
if _0x346E ~= nil and _0x346E <= _0xBCC5 then
local _0x00C0 = _0x45FA.CFrame.Position
local _0xB087 = _0x1AF2.Position - _0x00C0
local _0xF080 = true
if _0x6FA1 and _0xB087.Magnitude > 0.5 then
local _0x1F21 = workspace:Raycast(_0x00C0, _0xB087, _0xCFFF)
_0xF080 = _0x1F21 == nil or _0x1F21.Instance:IsDescendantOf(_0xCE00)
end
if _0xF080 and (_0x48AF == nil or _0x346E < _0x48AF or (_0x346E == _0x48AF and _0xFDF3.UserId < _0xDFB0.userId)) then
_0xDFB0 = { _0x7DB3 = _0xFDF3.UserId, _0x6327 = _0x1AF2 }
_0x48AF = _0x346E
end
end
end
end
end
end
return _0xDFB0
end
function _0xBD19.rewriteFireArgs(_0x5BDF, _0xBABC)
local _0xA3CE = _0xBD19.state
if not _0xBD19.isActive(_0xA3CE) then return end
local _0x00C0 = _0x5BDF[_0xBABC + 2]
if typeof(_0x00C0) ~=string.char(86,101,99,116,111,114,51)then return end
local _0x68C8 = _0xBD19.selectTarget(_0xA3CE)
if not _0x68C8 then return end
local _0xB0A5 = _0x68C8.part.Position
local _0xBDE3 = _0xB0A5 - _0x00C0
local _0x16D8 = _0xBDE3.Magnitude
if _0x16D8 < 0.5 or _0x16D8 ~= _0x16D8 then return end
local _0x27E9 = _0xBDE3.Unit
local _0x7E8E = _0xB795()
local _0x1453 = _0x7E8E and _0x7E8E.Character
local _0xA654 = _0x1453 and _0x1453:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xA654 then
local _0x3E2A = Vector3.new(_0xB0A5.X, _0xA654.Position.Y, _0xB0A5.Z)
if (_0x3E2A - _0xA654.Position).Magnitude > 0.1 then
local _0x35AC = _0x1453:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0x35AC then
_0x35AC.AutoRotate = false
task.delay(0.2, function()
if _0x35AC.Parent then
_0x35AC.AutoRotate = true
end
end)
end
_0xA654.CFrame = CFrame.lookAt(_0xA654.Position, _0x3E2A)
end
end
local _0xA339 = _0x00C0
local _0x6327, _0xCD19 = _0x241A(_0xA339, _0x27E9, _0x1453)
_0x5BDF[_0xBABC + 2] = _0xA339
_0x5BDF[_0xBABC + 3] = _0x27E9
_0x5BDF[_0xBABC + 4] = _0x6327
_0x5BDF[_0xBABC + 5] = _0xCD19
_0x5BDF.n = _0x6327 and (_0xBABC + 5) or (_0xBABC + 3)
end
function _0xBD19.rewriteBulletArgs(_0x5BDF)
local _0xA3CE = _0xBD19.state
if not _0xBD19.isActive(_0xA3CE) then return end
local _0xEC18 = _0x5BDF[2]
if typeof(_0xEC18) ~=string.char(86,101,99,116,111,114,51)then return end
local _0x68C8 = _0xBD19.selectTarget(_0xA3CE)
if not _0x68C8 then return end
local _0xB0A5 = _0x68C8.part.Position
local _0xBDE3 = _0xB0A5 - _0xEC18
local _0x16D8 = _0xBDE3.Magnitude
if _0x16D8 < 0.5 or _0x16D8 ~= _0x16D8 then return end
local _0x829E = _0x5BDF[4]
local _0x8235 = typeof(_0x829E) ==string.char(86,101,99,116,111,114,51)and _0x829E.Magnitude or 0
_0x5BDF[3] = _0xBDE3.Unit
if _0x8235 > 0 then _0x5BDF[4] = _0xBDE3.Unit * _0x8235 end
end
local function _0x9531()
local _0x92CC
local _0x3B17 = function(self, ...)
local _0x27C1 = getnamecallmethod()
if _0x27C1 ==string.char(70,105,114,101,83,101,114,118,101,114)and self == _0xBD19.combat then
local _0x5BDF = table.pack(...)
local _0x7ED0 = table.pack(...)
local _0xBABC = _0x5BDF[1] ==string.char(70,105,114,101)and 1 or (_0x5BDF[2] ==string.char(70,105,114,101)and 2 or nil)
if _0xBABC then
pcall(_0xBD19.rewriteFireArgs, _0x5BDF, _0xBABC)
end
local _0x9C47 = table.pack(pcall(function()
local _0x4BB3 = self[_0x27C1]
if type(_0x4BB3) ~=string.char(102,117,110,99,116,105,111,110)then
error(_0x27C1 ..string.char(32,105,115,32,110,111,116,32,97,32,102,117,110,99,116,105,111,110))
end
return _0x4BB3(self, table.unpack(_0x5BDF, 1, _0x5BDF.n))
end))
if _0x9C47[1] then
return table.unpack(_0x9C47, 2, _0x9C47.n)
end
_0x9C47 = table.pack(pcall(_0x92CC, self, table.unpack(_0x5BDF, 1, _0x5BDF.n)))
if _0x9C47[1] then
return table.unpack(_0x9C47, 2, _0x9C47.n)
end
_0x9C47 = table.pack(pcall(_0x92CC, self, table.unpack(_0x7ED0, 1, _0x7ED0.n)))
if _0x9C47[1] then
return table.unpack(_0x9C47, 2, _0x9C47.n)
end
error(_0x9C47[2])
end
local _0x9C47 = table.pack(pcall(_0x92CC, self, ...))
if _0x9C47[1] then
return table.unpack(_0x9C47, 2, _0x9C47.n)
end
error(_0x9C47[2])
end
return _0x3B17, function(_0xDF5E)
_0x92CC = _0xDF5E
end
end
function _0xBD19.installPacketHook(_0xAC05)
if type(getrawmetatable) ==string.char(102,117,110,99,116,105,111,110)and type(setreadonly) ==string.char(102,117,110,99,116,105,111,110)and type(getnamecallmethod) ==string.char(102,117,110,99,116,105,111,110)then
local _0x3553, _0x5CC9 = pcall(getrawmetatable, game)
if _0x3553 and type(_0x5CC9) ==string.char(116,97,98,108,101)and type(_0x5CC9.__namecall) ==string.char(102,117,110,99,116,105,111,110)then
local _0x3B17, _0x03B4 = _0x9531()
_0x03B4(_0x5CC9.__namecall)
local _0x157C = false
local _0xC860 = pcall(function()
setreadonly(_0x5CC9, false)
_0x5CC9.__namecall = _0x3B17
setreadonly(_0x5CC9, true)
_0x157C = _0x5CC9.__namecall == _0x3B17
end)
pcall(setreadonly, _0x5CC9, true)
if _0xC860 and _0x157C then return true end
end
end
if type(hookmetamethod) ==string.char(102,117,110,99,116,105,111,110)and type(getnamecallmethod) ==string.char(102,117,110,99,116,105,111,110)then
local _0x21F8 = function() end
local _0x85AC, _0xCD13 = pcall(function()
local _0x4911 = newproxy(true)
return hookmetamethod(_0x4911,string.char(95,95,110,97,109,101,99,97,108,108), _0x21F8)
end)
if _0x85AC and type(_0xCD13) ==string.char(102,117,110,99,116,105,111,110)and _0xCD13 ~= _0x21F8 then
local _0x3B17, _0x03B4 = _0x9531()
local _0xC860, _0xE4B9 = pcall(function()
return hookmetamethod(game,string.char(95,95,110,97,109,101,99,97,108,108), _0x3B17)
end)
if _0xC860 and type(_0xE4B9) ==string.char(102,117,110,99,116,105,111,110)and _0xE4B9 ~= _0x3B17 then
_0x03B4(_0xE4B9)
return true
end
end
end
return false
end
function _0xBD19.patchBulletHandler()
if _0xBD19.bulletPatched then return true end
local _0x3553, _0xDE1E = pcall(function()
local _0xB20E = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0x3252 = _0xB20E:FindFirstChild(string.char(83,80,72,95,65,115,115,101,116,115))
local _0xCC3D = _0x3252 and _0x3252:FindFirstChild(string.char(77,111,100,117,108,101,115))
local _0x4E69 = _0xCC3D and _0xCC3D:FindFirstChild(string.char(66,117,108,108,101,116,72,97,110,100,108,101,114))
if not _0x4E69 or not _0x4E69:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) then return nil end
return require(_0x4E69)
end)
if not _0x3553 or type(_0xDE1E) ~=string.char(116,97,98,108,101)or type(_0xDE1E.FireBullet) ~=string.char(102,117,110,99,116,105,111,110)then
_0xBD19.reason =string.char(66,117,108,108,101,116,72,97,110,100,108,101,114,32,117,110,97,118,97,105,108,97,98,108,101)return false
end
local _0x92CC = _0xDE1E.FireBullet
_0xDE1E.FireBullet = function(...)
local _0x0935 = table.pack(...)
local _0x5BDF = table.pack(...)
local _0xADD1 = false
if _0x5BDF[6] == _0xB795() and _0x5BDF[8] ~= true then
local _0x5457 = pcall(_0xBD19.rewriteBulletArgs, _0x5BDF)
if _0x5457 then
_0xADD1 = true
end
end
local _0x9C47 = table.pack(pcall(_0x92CC, table.unpack(_0x5BDF, 1, _0x5BDF.n)))
if _0x9C47[1] then
return table.unpack(_0x9C47, 2, _0x9C47.n)
end
if _0xADD1 then
_0x9C47 = table.pack(pcall(_0x92CC, table.unpack(_0x0935, 1, _0x0935.n)))
if _0x9C47[1] then
return table.unpack(_0x9C47, 2, _0x9C47.n)
end
end
error(_0x9C47[2])
end
_0xBD19.bulletPatched = true
return true
end
function _0xBD19.ensureIndicator(_0xA3CE)
local _0x7C31 = _0xBD19.indicator
if _0x7C31 and _0x7C31.Parent then return _0x7C31 end
local _0x385F = Instance.new(string.char(70,114,97,109,101))
_0x385F.Name =string.char(72,101,108,112,85,115,101,73,110,100,105,99,97,116,111,114)_0x385F.AnchorPoint = Vector2.new(0.5, 0)
_0x385F.Position = UDim2.new(0.5, 0, 0, 12)
_0x385F.Size = UDim2.fromOffset(110, 26)
_0x385F.BackgroundColor3 = _0x94FA.Color.Sunken
_0x385F.BackgroundTransparency = 0
_0x385F.BorderSizePixel = 0
_0x385F.ZIndex = 45
_0x385F.Visible = false
_0x385F.Parent = _0xA3CE.root
local _0x9E8F = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x9E8F.CornerRadius = UDim.new(0, 13)
_0x9E8F.Parent = _0x385F
local _0x38C5 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x38C5.BackgroundTransparency = 1
_0x38C5.Size = UDim2.new(1, 0, 1, 0)
_0x38C5.Font = _0x94FA.Font.medium
_0x38C5.TextSize = _0x94FA.Text.caption
_0x38C5.TextColor3 = _0x94FA.Color.Text
_0x38C5.Text =string.char(83,105,108,101,110,116,32,65,105,109)_0x38C5.ZIndex = 46
_0x38C5.Parent = _0x385F
_0xBD19.indicator = _0x385F
return _0x385F
end
function _0xBD19.ensureFOV(_0xA3CE)
local _0x7C31 = _0xBD19.fovRing
if _0x7C31 and _0x7C31.Parent then return _0x7C31 end
local _0xFF23 = Instance.new(string.char(70,114,97,109,101))
_0xFF23.Name =string.char(72,101,108,112,85,115,101,70,79,86,82,105,110,103)_0xFF23.AnchorPoint = Vector2.new(0.5, 0.5)
_0xFF23.Position = UDim2.fromScale(0.5, 0.5)
_0xFF23.Size = UDim2.fromOffset(200, 200)
_0xFF23.BackgroundColor3 = _0x94FA.Color.Sunken
_0xFF23.BackgroundTransparency = 1
_0xFF23.BorderSizePixel = 0
_0xFF23.ZIndex = 6
_0xFF23.Visible = false
_0xFF23.Parent = _0xA3CE.root
local _0x9E8F = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x9E8F.CornerRadius = UDim.new(0.5, 0)
_0x9E8F.Parent = _0xFF23
local _0x81CC = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x81CC.Color = _0x94FA.Color.Border
_0x81CC.Thickness = 1.5
_0x81CC.Transparency = 0.2
_0x81CC.Parent = _0xFF23
_0xBD19.fovRing = _0xFF23
return _0xFF23
end
function _0xBD19.showFOV(_0xA3CE)
local _0xFF23 = _0xBD19.ensureFOV(_0xA3CE)
local _0xBCC5 = _0xBD19.number(_0xA3CE,string.char(72,101,108,112,85,115,101,70,79,86), 100)
_0xFF23.Size = UDim2.fromOffset(_0xBCC5 * 2, _0xBCC5 * 2)
local _0x264F = _0x3440:GetMouseLocation()
_0xFF23.Position = UDim2.fromOffset(_0x264F.X, _0x264F.Y)
_0xFF23.Visible = true
_0x2259.tween(_0xFF23, { BackgroundTransparency = 0.93 }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
if _0xBD19.fovConn then _0xBD19.fovConn:Disconnect() end
_0xBD19.fovConn = _0x21FC.RenderStepped:Connect(function()
local _0xB799 = _0xBD19.number(_0xA3CE,string.char(72,101,108,112,85,115,101,70,79,86), 100)
local _0x2798 = UDim2.fromOffset(_0xB799 * 2, _0xB799 * 2)
if _0xFF23.Size ~= _0x2798 then _0xFF23.Size = _0x2798 end
local _0x3145 = _0x3440:GetMouseLocation()
local _0x930E = _0xFF23.Position
local _0x3748 = Vector2.new(_0x930E.X.Offset, _0x930E.Y.Offset):Lerp(Vector2.new(_0x3145.X, _0x3145.Y), 0.35)
_0xFF23.Position = UDim2.fromOffset(_0x3748.X, _0x3748.Y)
end)
end
function _0xBD19.hideFOV()
if _0xBD19.fovConn then
_0xBD19.fovConn:Disconnect()
_0xBD19.fovConn = nil
end
if _0xBD19.fovRing then
_0xBD19.fovRing.Visible = false
end
end
function _0xBD19.stopRotation()
local _0xBB92 = _0xBD19.rotationConn
_0xBD19.rotationConn = nil
if _0xBB92 then
_0xBB92:Disconnect()
end
local _0x7E8E = _0xB795()
local _0xCE00 = _0x7E8E and _0x7E8E.Character
local _0x35AC = _0xCE00 and _0xCE00:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0x35AC then
_0x35AC.AutoRotate = true
end
end
function _0xBD19.enable(_0xA3CE)
_0xBD19.state = _0xA3CE
local _0x943E = _0xBD19.ensureIndicator(_0xA3CE)
_0x943E.Visible = true
_0xBD19.showFOV(_0xA3CE)
if not _0xBD19.bulletPatched then
task.spawn(function()
if not _0xBD19.isActive(_0xBD19.state) then return end
local _0x5996 = workspace:WaitForChild(string.char(83,80,72,95,87,111,114,107,115,112,97,99,101), 10)
local _0x5E59 = _0x5996 and _0x5996:WaitForChild(string.char(80,114,111,106,101,99,116,105,108,101,115), 10)
local _0x725C = _0x5996 and _0x5996:WaitForChild(string.char(67,97,99,104,101), 10)
if not _0xBD19.isActive(_0xBD19.state) then return end
if not (_0x5996 and _0x5E59 and _0x725C) then
_0xBD19.reason =string.char(83,80,72,95,87,111,114,107,115,112,97,99,101,32,110,111,116,32,114,101,97,100,121)elseif _0xBD19.patchBulletHandler() then
_0xBD19.reason = nil
else
_0xBD19.reason = _0xBD19.reason orstring.char(66,117,108,108,101,116,72,97,110,100,108,101,114,32,112,97,116,99,104,32,102,97,105,108,101,100)end
if _0xBD19.reason then
_0x0B7F.notify(_0xA3CE, { Title =string.char(83,105,108,101,110,116,32,65,105,109), Text =string.char(208,161,209,128,208,181,208,180,208,176,32,208,189,208,181,32,208,191,208,190,208,180,208,180,208,181,209,128,208,182,208,184,208,178,208,176,208,181,209,130,209,129,209,143), Type =string.char(119,97,114,110,105,110,103), Duration = 2.5 })
_0x0B7F.commit(_0xA3CE, _0xA3CE.flags.HelpUse, false, false)
end
end)
end
end
function _0xBD19.disable(_0xA3CE)
_0xBD19.stopRotation()
_0xBD19.hideFOV()
if _0xBD19.indicator then
_0xBD19.indicator.Visible = false
end
end
function _0xBD19.apply(_0xA3CE, _0xDF5E)
local _0x3553, _0x4CD5 = pcall(function()
if _0xDF5E then
if not _0xBD19.supported then
_0xBD19.test(_0xA3CE)
end
if not _0xBD19.supported then
_0x0B7F.notify(_0xA3CE, { Title =string.char(83,105,108,101,110,116,32,65,105,109), Text =string.char(208,161,209,128,208,181,208,180,208,176,32,208,189,208,181,32,208,191,208,190,208,180,208,180,208,181,209,128,208,182,208,184,208,178,208,176,208,181,209,130,209,129,209,143), Type =string.char(119,97,114,110,105,110,103), Duration = 2.5 })
_0x0B7F.commit(_0xA3CE, _0xA3CE.flags.HelpUse, false, false)
return
end
_0xBD19.enable(_0xA3CE)
else
_0xBD19.disable(_0xA3CE)
end
end)
if not _0x3553 then
pcall(function() _0xBD19.disable(_0xA3CE) end)
if _0xDF5E and _0xA3CE.flags and _0xA3CE.flags.HelpUse and _0xA3CE.flags.HelpUse.value then
pcall(function() _0x0B7F.commit(_0xA3CE, _0xA3CE.flags.HelpUse, false, false) end)
end
end
end
function _0xBD19.test(_0xA3CE)
_0xBD19.supported = false
_0xBD19.reason = nil
local _0xB20E = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0x244A = _0xB20E:FindFirstChild(string.char(75,97,122,97,110))
local _0x29C2 = _0x244A and _0x244A:FindFirstChild(string.char(82,101,109,111,116,101,115))
local _0xAC05 = _0x29C2 and _0x29C2:FindFirstChild(string.char(67,111,109,98,97,116))
local _0x3252 = _0xB20E:FindFirstChild(string.char(83,80,72,95,65,115,115,101,116,115))
local _0xCC3D = _0x3252 and _0x3252:FindFirstChild(string.char(77,111,100,117,108,101,115))
local _0x4E69 = _0xCC3D and _0xCC3D:FindFirstChild(string.char(66,117,108,108,101,116,72,97,110,100,108,101,114))
_0xBD19.combat = _0xAC05
if not _0xAC05 or not _0xAC05:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) then
_0xBD19.reason =string.char(75,97,122,97,110,46,82,101,109,111,116,101,115,46,67,111,109,98,97,116,32,110,111,116,32,102,111,117,110,100)elseif not _0x4E69 or not _0x4E69:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) then
_0xBD19.reason =string.char(83,80,72,95,65,115,115,101,116,115,46,77,111,100,117,108,101,115,46,66,117,108,108,101,116,72,97,110,100,108,101,114,32,110,111,116,32,102,111,117,110,100)elseif not _0xBD19.installPacketHook(_0xAC05) then
_0xBD19.reason =string.char(110,97,109,101,99,97,108,108,32,104,111,111,107,32,65,80,73,32,117,110,97,118,97,105,108,97,98,108,101)end
if _0xBD19.reason then
return false
end
_0xBD19.supported = true
return true
end
function _0xBD19.start(_0xA3CE)
_0xBD19.state = _0xA3CE
_0xBD19.supported = false
_0xBD19.reason = nil
_0xBD19.test(_0xA3CE)
end
local function _0x7CC6(_0x8BDF, _0x8CA0, labelText, _0x6DB9, _0xA3CE)
local _0x1B9B = _0x2259.frame(_0x8BDF, {
Name =string.char(82,111,119),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 30),
Position = UDim2.fromOffset(14, _0x8CA0),
ZIndex = 9,
})
local _0x38C5 = _0x2259.text(_0x1B9B, {
Text = labelText,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -70, 1, 0),
ZIndex = 10,
})
local _0xECE4 = _0x2259.frame(_0x1B9B, {
Name =string.char(84,114,97,99,107),
Color = _0x94FA.Color.Border,
Size = UDim2.fromOffset(40, 22),
Anchor = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
_0x2259.stroke(_0xECE4, _0x94FA.Color.Border, 1, 0.55)
local _0xC594 = _0x2259.frame(_0xECE4, {
Name =string.char(75,110,111,98),
Color = _0x94FA.Color.Text,
Size = UDim2.fromOffset(16, 16),
Position = UDim2.fromOffset(3, 3),
Radius = _0x94FA.Radius.pill,
ZIndex = 11,
})
local _0xDF5E = _0x6DB9 ~= nil and _0x6DB9.value == true
local function _0xF28D(animate)
local _0x68C8 = UDim2.fromOffset(_0xDF5E and 21 or 3, 3)
local _0x015B = _0xDF5E and _0x94FA.Color.Accent or _0x94FA.Color.Border
if animate then
_0x2259.tween(_0xC594, { Position = _0x68C8 }, _0x94FA.Motion.base, _0x94FA.Motion.ease)
_0x2259.tween(_0xECE4, { BackgroundColor3 = _0x015B }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
else
_0xC594.Position = _0x68C8
_0xECE4.BackgroundColor3 = _0x015B
end
end
_0xF28D(false)
_0x2259.onClick(_0x1B9B, function()
_0xDF5E = not _0xDF5E
_0xF28D(true)
if _0x6DB9 then _0x0B7F.commit(_0xA3CE, _0x6DB9, _0xDF5E, false) end
end)
_0x1B9B.MouseEnter:Connect(function()
_0x2259.tween(_0x1B9B, { BackgroundColor3 = _0x94FA.Color.Surface2, BackgroundTransparency = 0.92 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
end)
_0x1B9B.MouseLeave:Connect(function()
_0x2259.tween(_0x1B9B, { BackgroundColor3 = _0x94FA.Color.Canvas, BackgroundTransparency = 1 }, _0x94FA.Motion.slow)
end)
return function(_0x88C1)
_0x88C1 = _0x88C1 == true
if _0x88C1 ~= _0xDF5E then
_0xDF5E = _0x88C1
_0xF28D(false)
end
end
end
local function _0x7CE6(_0x8BDF, _0x8CA0, labelText, _0x1DB8, _0x6DB9, _0xA3CE)
local _0x1B9B = _0x2259.frame(_0x8BDF, {
Name =string.char(82,111,119),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 34),
Position = UDim2.fromOffset(8, _0x8CA0),
ZIndex = 9,
})
_0x2259.text(_0x1B9B, {
Text = labelText,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -190, 1, 0),
ZIndex = 10,
})
local _0x7790 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x7790.Name =string.char(70,105,101,108,100)_0x7790.BackgroundColor3 = _0x94FA.Color.Sunken
_0x7790.BorderSizePixel = 0
_0x7790.ClearTextOnFocus = false
_0x7790.Font = _0x94FA.Font.regular
_0x7790.TextSize = _0x94FA.Text.small
_0x7790.PlaceholderText = _0x1DB8
_0x7790.PlaceholderColor3 = _0x94FA.Color.Faint
_0x7790.TextXAlignment = Enum.TextXAlignment.Left
_0x7790.Text = _0x6DB9 ~= nil and tostring(_0x6DB9.value or"") or""_0x7790.Size = UDim2.fromOffset(170, 30)
_0x7790.AnchorPoint = Vector2.new(1, 0.5)
_0x7790.Position = UDim2.new(1, -14, 0.5, 0)
_0x7790.ZIndex = 10
_0x7790.Parent = _0x1B9B
local _0x69D9 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0x69D9.PaddingLeft = UDim.new(0, 8)
_0x69D9.Parent = _0x7790
_0x2259.corner(_0x7790, _0x94FA.Radius.xs)
_0x2259.stroke(_0x7790, _0x94FA.Color.Border, 1, 0.3)
_0x7790.FocusLost:Connect(function()
if _0x6DB9 then _0x0B7F.commit(_0xA3CE, _0x6DB9, _0x7790.Text, false) end
end)
return function(_0x88C1)
_0x7790.Text = tostring(_0x88C1 or"")
end
end
local function _0x0CF9(_0x8BDF, _0x8CA0, labelText, _0x6DB9, _0xA3CE, _0x14E9, _0x23E8, _0xA6EC)
local _0x1B9B = _0x2259.frame(_0x8BDF, {
Name =string.char(82,111,119),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, -28, 0, 48),
Position = UDim2.fromOffset(14, _0x8CA0),
ZIndex = 9,
})
_0x2259.text(_0x1B9B, {
Text = labelText,
Font = _0x94FA.Font.medium,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -110, 0, 18),
ZIndex = 10,
})
local _0xDF5E = _0x2259.clamp(tonumber(_0x6DB9 and _0x6DB9.value) or _0x14E9, _0x14E9, _0x23E8)
local _0xB6CC = _0x2259.text(_0x1B9B, {
Name =string.char(86,97,108,117,101),
Text = _0x2259.roundDisplay(_0xDF5E, _0xA6EC),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
XAlign = Enum.TextXAlignment.Right,
UiSize = UDim2.fromOffset(80, 18),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, 0, 0, 0),
ZIndex = 10,
})
local _0xECE4 = _0x2259.frame(_0x1B9B, {
Name =string.char(84,114,97,99,107),
Color = _0x94FA.Color.Border,
Size = UDim2.new(1, 0, 0, 4),
Position = UDim2.new(0, 0, 1, -14),
Radius = _0x94FA.Radius.pill,
ZIndex = 10,
})
_0xECE4.Active = true
local _0xF8BA = _0x2259.frame(_0xECE4, {
Name =string.char(70,105,108,108),
Color = _0x94FA.Color.Accent,
Size = UDim2.fromScale(0, 1),
Radius = _0x94FA.Radius.pill,
ZIndex = 11,
})
_0x94FA.Bind(_0xF8BA,string.char(66,97,99,107,103,114,111,117,110,100,67,111,108,111,114,51))
local _0xC594 = _0x2259.frame(_0xECE4, {
Name =string.char(75,110,111,98),
Color = _0x94FA.Color.Text,
Size = UDim2.fromOffset(12, 12),
Anchor = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 6, 0.5, 0),
Radius = _0x94FA.Radius.pill,
ZIndex = 12,
})
local _0xE5EA = _0x2259.frame(_0xC594, {
Name =string.char(82,105,110,103),
Color = _0x94FA.Color.Accent,
Transparency = 1,
Size = UDim2.fromScale(1, 1),
ZIndex = 11,
})
_0x2259.corner(_0xE5EA, _0x94FA.Radius.pill)
_0x2259.stroke(_0xE5EA, _0x94FA.Color.Accent, 1, 1)
local _0x640A = 6
local _0xA4FD = _0x2259.frame(_0x1B9B, {
Name =string.char(71,114,97,98),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.new(1, 0, 0, 22),
Position = UDim2.new(0, 0, 1, -24),
ZIndex = 14,
})
_0xA4FD.Active = true
local function _0xF1D0(_0x4E94)
return UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 0.5, 0)
end
local function _0xF28D(_0x88C1, animate)
local _0x4E94 = (_0x23E8 - _0x14E9 == 0) and 0 or (_0x88C1 - _0x14E9) / (_0x23E8 - _0x14E9)
local _0x68C8 = _0xF1D0(_0x4E94)
if animate then
_0x2259.tween(_0xF8BA, { Size = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 1, 0) }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
_0x2259.tween(_0xC594, { Position = _0x68C8 }, _0x94FA.Motion.fast, _0x94FA.Motion.easeSoft)
else
_0xF8BA.Size = UDim2.new(_0x4E94, _0x640A - 2 * _0x640A * _0x4E94, 1, 0)
_0xC594.Position = _0x68C8
end
_0xB6CC.Text = _0x2259.roundDisplay(_0x88C1, _0xA6EC)
end
_0xF28D(_0xDF5E, false)
local _0xCBA5 = false
local function _0xA73D(inputX)
local _0x176F = math.max(_0xECE4.AbsoluteSize.X, 1)
local _0x064C = math.max(_0x176F - 2 * _0x640A, 1)
local _0x74C2 = (inputX - _0xECE4.AbsolutePosition.X - _0x640A) / _0x064C
local _0x88C1 = _0x2259.clamp(_0x2259.snap(_0x14E9 + _0x2259.clamp(_0x74C2, 0, 1) * (_0x23E8 - _0x14E9), _0xA6EC), _0x14E9, _0x23E8)
if _0x88C1 == _0xDF5E then return end
_0xDF5E = _0x88C1
_0xF28D(_0xDF5E, false)
if _0x6DB9 then _0x0B7F.commit(_0xA3CE, _0x6DB9, _0xDF5E, false) end
end
local function _0xE584(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = true
_0xA73D(input.Position.X)
end
end
_0xA4FD.InputBegan:Connect(_0xE584)
_0xECE4.InputBegan:Connect(_0xE584)
_0xA3CE.jan:Add(_0x3440.InputChanged:Connect(function(input)
if not _0xCBA5 then return end
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
_0xA73D(input.Position.X)
end
end))
_0xA3CE.jan:Add(_0x3440.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xCBA5 = false
end
end))
_0xA4FD.MouseEnter:Connect(function()
_0x2259.tween(_0xE5EA, { BackgroundTransparency = 0.75 }, _0x94FA.Motion.fast)
end)
_0xA4FD.MouseLeave:Connect(function()
_0x2259.tween(_0xE5EA, { BackgroundTransparency = 1 }, _0x94FA.Motion.fast)
end)
return function(_0x88C1)
local _0xD7CC = tonumber(_0x88C1)
if _0xD7CC == nil then return end
_0xDF5E = _0x2259.clamp(_0xD7CC, _0x14E9, _0x23E8)
_0xF28D(_0xDF5E, false)
end
end
_0xF3B6.combat = function(_0xCA56, _0xA3CE)
local _0x703A = _0x0B7F.section(_0xCA56,string.char(67,111,109,98,97,116),string.char(208,146,209,129,208,191,208,190,208,188,208,190,208,179,208,176,209,130,208,181,208,187,209,140,208,189,208,176,209,143,32,208,191,208,190,208,180,208,178,208,190,208,180,208,186,208,176,32,208,178,209,139,209,129,209,130,209,128,208,181,208,187,208,176),string.char(115,119,111,114,100))
local _0x60F4 = _0x703A.Parent
local _0xB6DD
local _0x0984 = _0x0B7F.flag(_0xA3CE,string.char(72,101,108,112,85,115,101), false, function(_0xDF5E)
if _0xB6DD then _0xB6DD(_0xDF5E) end
_0xBD19.apply(_0xA3CE, _0xDF5E)
end)
local _0xD4F1
local _0xB0A4 = _0x0B7F.flag(_0xA3CE,string.char(72,101,108,112,85,115,101,79,119,110,84,101,97,109), true, function(_0xDF5E)
if _0xD4F1 then _0xD4F1(_0xDF5E) end
end)
local _0xBD54
local _0xA43B = _0x0B7F.flag(_0xA3CE,string.char(72,101,108,112,85,115,101,84,101,97,109,115),"", function(_0xDF5E)
if _0xBD54 then _0xBD54(_0xDF5E) end
end)
local _0xA8F2
local _0xE3C5 = _0x0B7F.flag(_0xA3CE,string.char(72,101,108,112,85,115,101,70,79,86), 100, function(_0xDF5E)
if _0xA8F2 then _0xA8F2(_0xDF5E) end
end)
local _0xC4C4
local _0xA079 = _0x0B7F.flag(_0xA3CE,string.char(72,101,108,112,85,115,101,87,97,108,108,67,104,101,99,107), true, function(_0xDF5E)
if _0xC4C4 then _0xC4C4(_0xDF5E) end
end)
local _0xD84A = _0x0B7F.card(_0x60F4, { Name =string.char(83,105,108,101,110,116,65,105,109,67,97,114,100), Size = UDim2.new(1, 0, 0, 214) })
_0xD84A.LayoutOrder = #_0x60F4:GetChildren()
_0xB6DD = _0x7CC6(_0xD84A, 10,string.char(83,105,108,101,110,116,32,65,105,109), _0x0984, _0xA3CE)
_0xD4F1 = _0x7CC6(_0xD84A, 44,string.char(84,101,97,109,99,104,101,99,107), _0xB0A4, _0xA3CE)
_0xC4C4 = _0x7CC6(_0xD84A, 78,string.char(87,97,108,108,99,104,101,99,107), _0xA079, _0xA3CE)
_0xBD54 = _0x7CE6(_0xD84A, 112,string.char(208,154,208,190,208,188,208,176,208,189,208,180,209,139,44,32,208,186,208,190,209,130,208,190,209,128,209,139,208,181,32,208,189,208,181,32,208,176,209,130,208,176,208,186,208,190,208,178,208,176,209,130,209,140),string.char(208,156,208,184,208,187,208,184,209,134,208,184,209,143,44,32,208,158,208,156,208,158,208,157), _0xA43B, _0xA3CE)
_0xA8F2 = _0x0CF9(_0xD84A, 150,string.char(70,79,86), _0xE3C5, _0xA3CE, 0, 300, 5)
_0xBD19.start(_0xA3CE)
end
local _0x5FCC = { _0xBB92 = nil }
function _0x5FCC.clear()
for _0x8CF3, _0xFDF3 in ipairs(_0xD23A:GetPlayers()) do
local _0xCE00 = _0xFDF3.Character
local _0xBE6B = _0xCE00 and _0xCE00:FindFirstChild(string.char(67,104,97,109,115,77,97,114,107))
if _0xBE6B then
_0xBE6B:Destroy()
end
end
end
function _0x5FCC.set(_0xA3CE, _0x992A)
if _0x5FCC.conn then
_0x5FCC.conn:Disconnect()
_0x5FCC.conn = nil
end
_0x5FCC.clear()
if not _0x992A then
return
end
local _0xA0C5 = 0
_0x5FCC.conn = _0x21FC.Heartbeat:Connect(function(dt)
if not _0xA3CE.root or not _0xA3CE.root.Parent then
_0x5FCC.set(_0xA3CE, false)
return
end
_0xA0C5 = _0xA0C5 + dt
if _0xA0C5 < 0.25 then
return
end
_0xA0C5 = 0
local _0x7E8E = _0xB795()
for _0x8CF3, _0xFDF3 in ipairs(_0xD23A:GetPlayers()) do
if _0xFDF3 ~= _0x7E8E then
local _0xCE00 = _0xFDF3.Character
local _0x35AC = _0xCE00 and _0xCE00:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0xBE6B = _0xCE00 and _0xCE00:FindFirstChild(string.char(67,104,97,109,115,77,97,114,107))
if _0xCE00 and _0x35AC and _0x35AC.Health > 0 then
if not _0xBE6B then
_0xBE6B = Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0xBE6B.Name =string.char(67,104,97,109,115,77,97,114,107)_0xBE6B.FillColor = _0x94FA.Color.Accent
_0xBE6B.OutlineColor = _0x94FA.Color.Text
_0xBE6B.FillTransparency = 0.65
_0xBE6B.OutlineTransparency = 0.15
_0xBE6B.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0xBE6B.Parent = _0xCE00
end
elseif _0xBE6B then
_0xBE6B:Destroy()
end
end
end
end)
end
_0xF3B6.visual = function(_0xCA56, _0xA3CE)
_0x0B7F.section(_0xCA56,string.char(67,104,97,109,115),string.char(80,108,97,121,101,114,115,32,116,104,114,111,117,103,104,32,119,97,108,108,115,44,32,97,110,121,32,100,105,115,116,97,110,99,101),string.char(103,114,105,100))
_0x0B7F.toggle(_0xCA56, {
Name =string.char(67,104,97,109,115),
Description =string.char(84,104,101,109,101,45,99,111,108,111,114,32,104,105,103,104,108,105,103,104,116,32,111,110,32,101,118,101,114,121,32,112,108,97,121,101,114,44,32,118,105,115,105,98,108,101,32,116,104,114,111,117,103,104,32,101,118,101,114,121,116,104,105,110,103),
Flag =string.char(67,104,97,109,115,79,110),
Default = false,
Callback = function(_0xDF5E)
_0x5FCC.set(_0xA3CE, _0xDF5E)
end,
})
_0xA3CE.jan:Add(function()
_0x5FCC.set(_0xA3CE, false)
end)
_0x0B7F.section(_0xCA56,string.char(69,102,102,101,99,116,115),string.char(83,104,111,116,32,102,101,101,100,98,97,99,107,32,111,110,32,116,104,105,115,32,99,108,105,101,110,116),string.char(115,108,105,100,101,114,115))
_0x0B7F.toggle(_0xCA56, {
Name =string.char(65,110,116,105,45,114,101,99,111,105,108),
Description =string.char(79,110,32,114,101,109,111,118,101,115,32,99,97,109,101,114,97,32,115,104,97,107,101,32,97,110,100,32,119,101,97,112,111,110,32,114,101,99,111,105,108),
Flag =string.char(69,102,102,101,99,116,115,79,110),
Default = _0x1E8C.IsOff(),
Callback = function(_0xDF5E)
_0x1E8C.Off(_0xDF5E, _0xA3CE)
end,
})
_0x0B7F.button(_0xCA56, {
Name =string.char(79,112,116,105,109,105,122,97,116,105,111,110),
Description =string.char(80,111,115,116,32,101,102,102,101,99,116,115,44,32,108,105,103,104,116,32,115,104,97,100,111,119,115,44,32,112,97,114,116,105,99,108,101,115,32,97,110,100,32,119,105,110,100,111,119,32,109,111,116,105,111,110,44,32,103,111,110,101,32,102,111,114,32,103,111,111,100),
Icon =string.char(115,108,105,100,101,114,115),
Callback = function()
Optimize.Run(_0xA3CE)
_0x0B7F.notify(_0xA3CE, {
Title =string.char(67,108,101,97,110,117,112,32,97,112,112,108,105,101,100),
Text =string.char(80,111,115,116,32,101,102,102,101,99,116,115,44,32,115,104,97,100,111,119,115,32,97,110,100,32,112,97,114,116,105,99,108,101,115,32,97,114,101,32,111,102,102),
Type =string.char(105,110,102,111),
})
end,
})
end
_0xF3B6.settings = function(_0xCA56, _0xA3CE)
_0x0B7F.section(_0xCA56,string.char(67,108,105,101,110,116),string.char(87,105,110,100,111,119,32,98,101,104,97,118,105,111,117,114,32,111,110,32,116,104,105,115,32,109,97,99,104,105,110,101),string.char(103,101,97,114))
_0x0B7F.toggle(_0xCA56, {
Name =string.char(67,117,115,116,111,109,32,99,117,114,115,111,114),
Description =string.char(68,114,97,119,115,32,97,32,99,117,114,115,111,114,32,97,98,111,118,101,32,116,104,101,32,104,117,98,44,32,115,111,32,105,116,32,115,116,97,121,115,32,118,105,115,105,98,108,101),
Flag =string.char(67,117,114,115,111,114,79,110),
Default = _0xA3CE.cursorOn ~= false,
Callback = function(_0xDF5E)
_0x0B7F.setCursor(_0xA3CE, _0xDF5E)
end,
})
_0x0B7F.slider(_0xCA56, {
Name =string.char(67,117,114,115,111,114,32,115,112,105,110),
Description =string.char(67,114,111,115,115,104,97,105,114,32,116,117,114,110,32,115,112,101,101,100,44,32,48,32,115,116,111,112,115,32,105,116),
Min = 0,
Max = 360,
Step = 15,
Suffix =string.char(32,194,176,47,115),
Default = _0xD910.Normal,
Flag =string.char(67,117,114,115,111,114,83,112,105,110),
Alias = _0xD910,
Callback = function(_0xDF5E)
_0x0B7F.setCursorSpin(_0xA3CE, _0xDF5E)
end,
})
_0x0B7F.toggle(_0xCA56, {
Name =string.char(82,101,100,117,99,101,32,109,111,116,105,111,110),
Description =string.char(83,107,105,112,115,32,116,104,101,32,97,112,112,101,97,114,32,97,110,105,109,97,116,105,111,110,32,111,110,32,112,97,103,101,32,99,104,97,110,103,101,115),
Flag =string.char(82,101,100,117,99,101,77,111,116,105,111,110),
Default = _0xA3CE.reducedMotion == true,
Callback = function(_0xDF5E)
_0xA3CE.reducedMotion = _0xDF5E
end,
})
_0x0B7F.section(_0xCA56,string.char(67,111,110,102,105,103,115),string.char(69,110,99,114,121,112,116,101,100,32,102,105,108,101,115,44,32,114,101,97,100,97,98,108,101,32,111,110,108,121,32,98,121,32,116,104,105,115,32,99,108,105,101,110,116),string.char(108,97,121,101,114,115))
_0x0B7F.configManager(_0xCA56, _0xA3CE)
_0x0B7F.button(_0xCA56, {
Name =string.char(67,111,110,102,105,103,32,108,105,115,116),
Description =string.char(83,99,114,111,108,108,32,115,97,118,101,100,32,102,105,108,101,115,44,32,110,97,109,101,32,97,32,110,101,119,32,111,110,101,44,32,108,111,97,100,32,98,121,32,110,97,109,101),
Icon =string.char(108,97,121,101,114,115),
Callback = function()
_0x0B7F.configBrowser(_0xA3CE)
end,
})
end
local _0xAAB1 = { _0xBB92 = nil, pickAt = 0 }
local _0x28B1 = nil
local function _0x3D4B()
local _0x7E8E = _0xB795()
local _0xCE00 = _0x7E8E and _0x7E8E.Character
return _0xCE00, _0xCE00 and _0xCE00:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
local function _0xB8C1(_0xA3CE, _0x5ADB)
local _0x6DB9 = _0xA3CE.flags[_0x5ADB]
return _0x6DB9 ~= nil and _0x6DB9.value == true
end
local function _0xBCB0(_0xA3CE)
local _0x6DB9 = _0xA3CE.flags.WalkSpeed
local _0xDF5E = _0x6DB9 and tonumber(_0x6DB9.value) or nil
if _0xDF5E and _0xDF5E ~= 16 then
return _0xDF5E
end
return nil
end
local function _0xDD96(_0xA3CE)
if _0xB8C1(_0xA3CE,string.char(70,108,121)) or _0xB8C1(_0xA3CE,string.char(73,110,102,105,110,105,116,101,83,116,97,109,105,110,97)) or _0xB8C1(_0xA3CE,string.char(66,108,111,99,107,83,112,101,101,100))
or _0xB8C1(_0xA3CE,string.char(65,117,116,111,84,117,114,110)) or _0xB8C1(_0xA3CE,string.char(65,117,116,111,80,105,99,107,117,112)) then
return false
end
if _0xBCB0(_0xA3CE) then
return false
end
return true
end
local function _0x438E()
if _0x28B1 == false then return nil end
if _0x28B1 == nil then
_0x28B1 = false
local _0x3553, _0xA467 = pcall(function()
local _0x7E8E = _0xB795()
local _0xF478 = _0x7E8E and _0x7E8E:FindFirstChild(string.char(80,108,97,121,101,114,83,99,114,105,112,116,115))
local _0x5996 = _0xF478 and _0xF478:FindFirstChild(string.char(75,97,122,97,110,67,108,105,101,110,116))
local _0x1B8D = _0x5996 and _0x5996:FindFirstChild(string.char(83,116,97,116,101))
if _0x1B8D and _0x1B8D:IsA(string.char(77,111,100,117,108,101,83,99,114,105,112,116)) then
return require(_0x1B8D)
end
return nil
end)
if not _0x3553 then
elseif type(_0xA467) ==string.char(116,97,98,108,101)then
_0x28B1 = _0xA467
end
end
return type(_0x28B1) ==string.char(116,97,98,108,101)and _0x28B1 or nil
end
local function _0x5944(_0xA3CE)
if _0xAAB1.conn then return end
_0xAAB1.conn = _0x21FC.Heartbeat:Connect(function()
if not _0xA3CE.root or not _0xA3CE.root.Parent or _0xDD96(_0xA3CE) then
if _0xAAB1.conn then
_0xAAB1.conn:Disconnect()
_0xAAB1.conn = nil
end
return
end
local _0xCE00, _0x35AC = _0x3D4B()
if not (_0xCE00 and _0x35AC) then return end
local _0xA654 = _0xCE00:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x7ED7 = _0xBCB0(_0xA3CE)
if _0x7ED7 and _0x35AC.WalkSpeed ~= _0x7ED7 then
_0x35AC.WalkSpeed = _0x7ED7
end
if _0xB8C1(_0xA3CE,string.char(66,108,111,99,107,83,112,101,101,100)) then
local _0x657F = _0x7ED7 or 16
if _0x35AC.WalkSpeed ~= _0x657F then
_0x35AC.WalkSpeed = _0x657F
end
end
if _0xB8C1(_0xA3CE,string.char(73,110,102,105,110,105,116,101,83,116,97,109,105,110,97)) then
local _0x4BC7 = _0x438E()
if _0x4BC7 then
_0x4BC7.Stamina = 100
end
end
if _0xB8C1(_0xA3CE,string.char(65,117,116,111,84,117,114,110)) then
local _0x68C8 = _0xBD19.selectTarget(_0xA3CE)
if _0x68C8 and _0xA654 then
local _0xB0A5 = Vector3.new(_0x68C8.part.Position.X, _0xA654.Position.Y, _0x68C8.part.Position.Z)
if (_0xB0A5 - _0xA654.Position).Magnitude > 0.1 then
_0xA654.CFrame = CFrame.lookAt(_0xA654.Position, _0xB0A5)
end
end
end
if _0xB8C1(_0xA3CE,string.char(65,117,116,111,80,105,99,107,117,112)) and _0xA654 then
local _0xA4B3 = os.clock()
if _0xA4B3 - _0xAAB1.pickAt > 0.5 then
_0xAAB1.pickAt = _0xA4B3
for _0x8CF3, _0x1349 in ipairs(workspace:GetDescendants()) do
if _0x1349:IsA(string.char(80,114,111,120,105,109,105,116,121,80,114,111,109,112,116)) then
local _0x3145 = _0x1349:GetPivot().Position
if (_0x3145 - _0xA654.Position).Magnitude < 12 then
local _0x3553, _0x0024 = pcall(function()
_0x1349:Trigger()
end)
end
end
end
end
end
if _0xB8C1(_0xA3CE,string.char(70,108,121)) then
local _0x174C = _0xA3CE.flags.FlySpeed
local _0x72FF = _0x174C and tonumber(_0x174C.value) or 60
local _0x980C = _0x35AC.SeatPart
if _0x980C then
local _0x3DEB = _0x980C.Parent
local _0x6327 = (_0x3DEB and _0x3DEB.PrimaryPart) or _0x980C
local _0x829E = _0x6327.AssemblyLinearVelocity
local _0x86F8 = 0
if _0x3440:IsKeyDown(Enum.KeyCode.Space) then
_0x86F8 = _0x72FF
elseif _0x3440:IsKeyDown(Enum.KeyCode.LeftControl) then
_0x86F8 = -_0x72FF
end
_0x6327.AssemblyLinearVelocity = Vector3.new(_0x829E.X, _0x86F8, _0x829E.Z)
elseif _0xA654 then
local _0x45FA = workspace.CurrentCamera
local _0xA3D3 = Vector3.zero
if _0x45FA then
if _0x3440:IsKeyDown(Enum.KeyCode.W) then
_0xA3D3 = _0xA3D3 + _0x45FA.CFrame.LookVector
end
if _0x3440:IsKeyDown(Enum.KeyCode.S) then
_0xA3D3 = _0xA3D3 - _0x45FA.CFrame.LookVector
end
if _0x3440:IsKeyDown(Enum.KeyCode.A) then
_0xA3D3 = _0xA3D3 - _0x45FA.CFrame.RightVector
end
if _0x3440:IsKeyDown(Enum.KeyCode.D) then
_0xA3D3 = _0xA3D3 + _0x45FA.CFrame.RightVector
end
end
if _0x3440:IsKeyDown(Enum.KeyCode.Space) then
_0xA3D3 = _0xA3D3 + Vector3.yAxis
end
if _0x3440:IsKeyDown(Enum.KeyCode.LeftControl) then
_0xA3D3 = _0xA3D3 - Vector3.yAxis
end
if _0xA3D3.Magnitude > 0 then
_0xA654.AssemblyLinearVelocity = _0xA3D3.Unit * _0x72FF
else
_0xA654.AssemblyLinearVelocity = Vector3.zero
end
end
end
end)
end
_0xF3B6.movement = function(_0xCA56, _0xA3CE)
_0x0B7F.section(_0xCA56,string.char(76,111,99,111,109,111,116,105,111,110),string.char(87,97,108,107,105,110,103,44,32,106,117,109,112,105,110,103,44,32,115,116,97,109,105,110,97),string.char(114,117,110))
_0x0B7F.slider(_0xCA56, {
Name =string.char(87,97,108,107,32,83,112,101,101,100),
Description =string.char(72,117,109,97,110,111,105,100,32,119,97,108,107,32,115,112,101,101,100),
Min = 16,
Max = 200,
Step = 1,
Default = 16,
Flag =string.char(87,97,108,107,83,112,101,101,100),
Callback = function(_0xDF5E)
local _0x8CF3, _0x35AC = _0x3D4B()
if _0x35AC then
_0x35AC.WalkSpeed = _0xDF5E
end
_0x5944(_0xA3CE)
end,
})
_0x0B7F.slider(_0xCA56, {
Name =string.char(74,117,109,112,32,67,111,110,116,114,111,108),
Description =string.char(74,117,109,112,32,112,111,119,101,114,32,111,102,32,121,111,117,114,32,99,104,97,114,97,99,116,101,114),
Min = 0,
Max = 150,
Step = 5,
Default = 50,
Flag =string.char(74,117,109,112,80,111,119,101,114),
Callback = function(_0xDF5E)
local _0x8CF3, _0x35AC = _0x3D4B()
if _0x35AC then
_0x35AC.UseJumpPower = true
_0x35AC.JumpPower = _0xDF5E
end
end,
})
_0x0B7F.toggle(_0xCA56, {
Name =string.char(70,108,121),
Description =string.char(77,111,118,101,109,101,110,116,32,107,101,121,115,32,99,97,114,114,121,32,121,111,117,59,32,105,110,32,97,32,118,101,104,105,99,108,101,32,116,104,101,121,32,108,105,102,116,32,105,116),
Flag =string.char(70,108,121),
Default = false,
Callback = function()
_0x5944(_0xA3CE)
end,
})
_0x0B7F.slider(_0xCA56, {
Name =string.char(70,108,121,32,83,112,101,101,100),
Description =string.char(70,108,105,103,104,116,32,97,110,100,32,118,101,104,105,99,108,101,32,108,105,102,116,32,115,112,101,101,100),
Min = 20,
Max = 200,
Step = 5,
Default = 60,
Flag =string.char(70,108,121,83,112,101,101,100),
})
_0x0B7F.keybind(_0xCA56, {
Name =string.char(70,108,105,103,104,116,32,107,101,121),
Description =string.char(84,111,103,103,108,101,115,32,102,108,105,103,104,116,32,111,110,32,102,111,111,116,32,97,110,100,32,105,110,115,105,100,101,32,97,32,118,101,104,105,99,108,101),
Flag =string.char(70,108,121,75,101,121),
Default =string.char(70),
})
_0x0B7F.toggle(_0xCA56, {
Name =string.char(73,110,102,105,110,105,116,101,32,83,116,97,109,105,110,97),
Description =string.char(75,101,101,112,115,32,115,116,97,109,105,110,97,32,102,117,108,108),
Flag =string.char(73,110,102,105,110,105,116,101,83,116,97,109,105,110,97),
Default = false,
Callback = function()
_0x5944(_0xA3CE)
end,
})
_0x0B7F.toggle(_0xCA56, {
Name =string.char(66,108,111,99,107,32,83,112,101,101,100),
Description =string.char(75,101,101,112,115,32,119,97,108,107,32,115,112,101,101,100,32,119,104,105,108,101,32,98,108,111,99,107,105,110,103),
Flag =string.char(66,108,111,99,107,83,112,101,101,100),
Default = false,
Callback = function()
_0x5944(_0xA3CE)
end,
})
_0x0B7F.toggle(_0xCA56, {
Name =string.char(65,117,116,111,32,84,117,114,110),
Description =string.char(70,97,99,101,115,32,116,104,101,32,110,101,97,114,101,115,116,32,118,105,115,105,98,108,101,32,112,108,97,121,101,114),
Flag =string.char(65,117,116,111,84,117,114,110),
Default = false,
Callback = function()
_0x5944(_0xA3CE)
end,
})
_0x0B7F.toggle(_0xCA56, {
Name =string.char(65,117,116,111,32,80,105,99,107,117,112),
Description =string.char(84,114,105,103,103,101,114,115,32,112,114,111,109,112,116,115,32,99,108,111,115,101,32,116,111,32,121,111,117),
Flag =string.char(65,117,116,111,80,105,99,107,117,112),
Default = false,
Callback = function()
_0x5944(_0xA3CE)
end,
})
_0xA3CE.jan:Add(_0x3440.InputBegan:Connect(function(input, processed)
if processed or _0xA3CE.capturingKey then return end
local _0x5299 = _0xA3CE.flags.Fly
if not _0x5299 then return end
local _0x0D95 = _0xA3CE.flags.FlyKey
local _0x2798 = tostring((_0x0D95 and _0x0D95.value) orstring.char(70))
if _0xD9B9(input) == _0x2798 then
_0x0B7F.commit(_0xA3CE, _0x5299, not _0x5299.value, false)
_0x5944(_0xA3CE)
end
end))
end
_0xF3B6.install = function(_0xA3CE)
local _0x7E8E = _0xE1A9()
if _0x7E8E then
_0x7E8E.CameraMode = Enum.CameraMode.Classic
_0xA3CE.jan:Add(_0x7E8E.CharacterAdded:Connect(function()
_0x7E8E.CameraMode = Enum.CameraMode.Classic
end))
end
local _0x6D86 = _0x0B7F.addTab(_0xA3CE, {
Name =string.char(72,111,109,101),
Icon =string.char(104,111,109,101),
SubTabs = {
{ Name =string.char(68,101,116,97,105,108,115,32,65,110,100,32,73,110,102,111)},
{ Name =string.char(83,99,114,105,112,116,32,67,104,97,110,103,101,108,111,103)},
},
})
_0xF3B6.home(_0x6D86, _0xA3CE)
local _0xAC05 = _0x0B7F.addTab(_0xA3CE, { Name =string.char(67,111,109,98,97,116), Icon =string.char(115,119,111,114,100)})
_0xF3B6.combat(_0xAC05, _0xA3CE)
local _0xA1AD = _0x0B7F.addTab(_0xA3CE, { Name =string.char(86,105,115,117,97,108), Icon =string.char(115,108,105,100,101,114,115)})
_0xF3B6.visual(_0xA1AD, _0xA3CE)
local _0x94C7 = _0x0B7F.addTab(_0xA3CE, { Name =string.char(77,111,118,101,109,101,110,116), Icon =string.char(114,117,110)})
_0xF3B6.movement(_0x94C7, _0xA3CE)
_0xA3CE.tabBarVisible = true
local _0x5D7A = _0x0B7F.addTab(_0xA3CE, { Name =string.char(83,101,116,116,105,110,103,115), Icon =string.char(103,101,97,114)})
_0xA3CE.pinnedTab = _0x5D7A
_0xF3B6.settings(_0x5D7A, _0xA3CE)
_0x0B7F.selectTab(_0xA3CE, _0x6D86)
return _0x6D86
end
_0x9CE8 = {}
local _0xB8B0 =string.char(84,111,116,116,97,108,121,83,116,117,100,105,111)local _0x66EC = _0xB8B0 ..string.char(47,67,111,110,102,105,103,115)local _0x7E28 = _0xB8B0 ..string.char(47,114,117,110,116,105,109,101,46,106,115,111,110)local _0xC1E8 = {}
local _0x4A03 = nil
local function _0xBA27()
return type(writefile) ==string.char(102,117,110,99,116,105,111,110)and type(readfile) ==string.char(102,117,110,99,116,105,111,110)and type(isfolder) ==string.char(102,117,110,99,116,105,111,110)and type(makefolder) ==string.char(102,117,110,99,116,105,111,110)end
function _0x9CE8.Path()
return _0x66EC
end
function _0x9CE8.Ensure()
if not _0xBA27() then return false end
local _0x3553 = pcall(function()
if not isfolder(_0xB8B0) then makefolder(_0xB8B0) end
if not isfolder(_0x66EC) then makefolder(_0x66EC) end
end)
return _0x3553
end
local _0x49AA = _0xFF7B({88, 214, 61, 172, 39, 200, 143, 77, 5, 231, 118, 90, 166, 42, 13, 249, 64, 121, 187, 33, 96, 210, 71, 158}, 66)
local function _0xED07(_0x8A85, salt)
local _0x7C92 = 2166136261
local _0x18AF = tostring(_0x8A85) ..string.char(124).. tostring(salt or"")
for _0xC2DE = 1, #_0x18AF do
_0x7C92 = _0xF464(_0x7C92, string.byte(_0x18AF, _0xC2DE))
_0x7C92 = (_0x7C92 * 16777619) % 4294967296
end
return _0x7C92
end
local function _0x090C(_0x7C92)
return string.format(string.char(37,48,56,120), _0x7C92)
end
local function _0x9E66(_0x39BB, length)
local _0x0C7F = {}
local _0xA3CE = _0x39BB % 4294967296
for _0xC2DE = 1, length do
_0xA3CE = (_0xA3CE * 1103515245 + 12345) % 2147483648
local _0xC178 = _0xF464(math.floor(_0xA3CE / 65536) % 256, math.floor(_0xA3CE / 16777216) % 256)
_0x0C7F[_0xC2DE] = string.char(_0xC178)
end
return table.concat(_0x0C7F)
end
local function _0x4001(_0x7DB3)
return _0xED07(_0x49AA ..string.char(124).. tostring(_0x7DB3 or 0))
end
local function _0xF910(_0xF30F, _0x7DB3)
local _0x39BB = _0x4001(_0x7DB3)
local _0xDCC6 = _0x9E66(_0x39BB, #_0xF30F)
local _0xD0AC = {}
for _0xC2DE = 1, #_0xF30F do
_0xD0AC[_0xC2DE] = string.format(string.char(37,48,50,120), _0xF464(string.byte(_0xF30F, _0xC2DE), string.byte(_0xDCC6, _0xC2DE)))
end
return table.concat(_0xD0AC), _0x090C(_0xED07(_0xF30F, _0x49AA))
end
local function _0x8DFA(_0x949A, _0x6D0D, _0x7DB3)
if type(_0x949A) ~=string.char(115,116,114,105,110,103)or #_0x949A % 2 ~= 0 then return nil,string.char(112,97,121,108,111,97,100)end
local _0x39BB = _0x4001(_0x7DB3)
local _0xDCC6 = _0x9E66(_0x39BB, #_0x949A / 2)
local _0xD0AC = {}
for _0xC2DE = 1, #_0x949A / 2 do
local _0x249E = tonumber(string.sub(_0x949A, _0xC2DE * 2 - 1, _0xC2DE * 2), 16)
if not _0x249E then return nil,string.char(112,97,121,108,111,97,100)end
_0xD0AC[_0xC2DE] = string.char(_0xF464(_0x249E, string.byte(_0xDCC6, _0xC2DE)))
end
local _0xF30F = table.concat(_0xD0AC)
if type(_0x6D0D) ==string.char(115,116,114,105,110,103)and _0x6D0D ~= _0x090C(_0xED07(_0xF30F, _0x49AA)) then
return nil,string.char(116,97,103)end
return _0xF30F
end
function _0x9CE8.Seal(_0x8A85)
local _0xFDF3 = _0xE1A9()
return _0xF910(_0x8A85, _0xFDF3 and _0xFDF3.UserId or 0)
end
function _0x9CE8.Open(_0x949A, _0x6D0D)
local _0xFDF3 = _0xE1A9()
return _0x8DFA(_0x949A, _0x6D0D, _0xFDF3 and _0xFDF3.UserId or 0)
end
local function _0xDDCF(_0x5ADB)
local _0xD0E6 = string.gsub(tostring(_0x5ADB or""),string.char(91,94,37,119,37,45,95,32,93),"")
_0xD0E6 = string.gsub(_0xD0E6,string.char(94,37,115,43),"")
_0xD0E6 = string.gsub(_0xD0E6,string.char(37,115,43,36),"")
if #_0xD0E6 == 0 then return nil end
return string.sub(_0xD0E6, 1, 40)
end
local function _0xDDB3(_0xDF5E)
local _0x5FB5 = typeof(_0xDF5E)
if _0x5FB5 ==string.char(67,111,108,111,114,51)then
return { __type =string.char(67,111,108,111,114,51), r = _0xDF5E.R, g = _0xDF5E.G, _0xD6DD = _0xDF5E.B }
end
if _0x5FB5 ==string.char(69,110,117,109,73,116,101,109)then
return { __type =string.char(69,110,117,109,73,116,101,109), _0x5ADB = tostring(_0xDF5E) }
end
if type(_0xDF5E) ==string.char(116,97,98,108,101)then
local _0x79AB = {}
for _0xAFCE, _0x1349 in pairs(_0xDF5E) do
_0x79AB[_0xAFCE] = _0xDDB3(_0x1349)
end
return _0x79AB
end
return _0xDF5E
end
local function _0x4772(_0xDF5E)
if type(_0xDF5E) ==string.char(116,97,98,108,101)then
if _0xDF5E.__type ==string.char(67,111,108,111,114,51)then
return Color3.new(_0xDF5E.r or 0, _0xDF5E.g or 0, _0xDF5E.b or 0)
end
local _0x79AB = {}
for _0xAFCE, _0x1349 in pairs(_0xDF5E) do
if _0xAFCE ~=string.char(95,95,116,121,112,101)then _0x79AB[_0xAFCE] = _0x4772(_0x1349) end
end
return _0x79AB
end
return _0xDF5E
end
local function _0x4C30(_0xA9EF, _0x91BF)
if not _0xBA27() then
_0xC1E8[_0xA9EF] = _0x91BF
return true
end
local _0x3553 = pcall(function() writefile(_0xA9EF, _0x91BF) end)
if not _0x3553 then
_0xC1E8[_0xA9EF] = _0x91BF
return false
end
return true
end
local function _0xD906(_0xA9EF)
if _0xBA27() then
local _0x3553, _0x91BF = pcall(function() return readfile(_0xA9EF) end)
if _0x3553 and type(_0x91BF) ==string.char(115,116,114,105,110,103)then return _0x91BF end
end
return _0xC1E8[_0xA9EF]
end
local function _0xE413(_0xA9EF)
if _0xBA27() then
local _0x3553, _0xDF5E = pcall(function() return isfile(_0xA9EF) end)
if _0x3553 and _0xDF5E then return true end
end
return _0xC1E8[_0xA9EF] ~= nil
end
local function _0x879C(_0x5ADB)
local _0xBCD1 = _0xDDCF(_0x5ADB)
if not _0xBCD1 then return nil end
return _0x66EC ..string.char(47).. _0xBCD1 ..string.char(46,106,115,111,110)end
function _0x9CE8.Encode(_0xA3CE)
local _0x8E8E = {}
for _0x5ADB, _0xCA56 in pairs(_0xA3CE.flags) do
_0x8E8E[_0x5ADB] = _0xDDB3(_0xCA56.value)
end
local _0x3B72 = {}
for _0x8CF3, tab in ipairs(_0xA3CE.tabs or {}) do
table.insert(_0x3B72, tab.name)
end
return {
schema = 1,
app = _0xEACC.Codename,
version = _0xEACC.Version,
_0x5ADB = _0xA3CE.configName orstring.char(100,101,102,97,117,108,116),
savedAt = os.time(),
window = { _0x176F = _0xA3CE.width, _0x12F3 = _0xA3CE.height, _0xD411 = _0x94FA.Accent },
_0x3B72 = _0x3B72,
_0x8E8E = _0x8E8E,
}
end
function _0x9CE8.Save(_0xA3CE, _0x5ADB)
local _0xA9EF = _0x879C(_0x5ADB)
if not _0xA9EF then return false,string.char(67,111,110,102,105,103,32,110,97,109,101,32,105,115,32,101,109,112,116,121,32,111,114,32,104,97,115,32,110,111,32,118,97,108,105,100,32,99,104,97,114,97,99,116,101,114,115,46)end
_0xA3CE.configName = _0xDDCF(_0x5ADB)
_0x9CE8.Ensure()
local _0x949A = _0x9CE8.Encode(_0xA3CE)
local _0x2F87, _0x04C4 = pcall(function() return _0x616F:JSONEncode(_0x949A) end)
if not _0x2F87 then return false,string.char(67,111,117,108,100,32,110,111,116,32,101,110,99,111,100,101,32,99,111,110,102,105,103,46)end
local _0x3C69, _0x6D0D = _0x9CE8.Seal(_0x04C4)
local _0x9BBA = {
app = _0xEACC.Codename,
schema = 2,
algo =string.char(120,49),
savedAt = os.time(),
_0x5ADB = _0x949A.name,
_0x3B72 = #_0x949A.tabs,
_0x949A = _0x3C69,
_0x6D0D = _0x6D0D,
}
local _0x3553, _0x2D36 = pcall(function() return _0x616F:JSONEncode(_0x9BBA) end)
if not _0x3553 then return false,string.char(67,111,117,108,100,32,110,111,116,32,101,110,99,111,100,101,32,99,111,110,102,105,103,46)end
local _0x7F90 = _0x4C30(_0xA9EF, _0x2D36)
_0xA3CE.lastSavedName = _0xDDCF(_0x5ADB)
if not _0x7F90 then
return false,string.char(70,105,108,101,32,115,121,115,116,101,109,32,105,115,32,117,110,97,118,97,105,108,97,98,108,101,44,32,99,111,110,102,105,103,32,107,101,112,116,32,105,110,32,109,101,109,111,114,121,46)end
return true
end
function _0x9CE8.Load(_0xA3CE, _0x5ADB, silent)
local _0xA9EF = _0x879C(_0x5ADB)
if not _0xA9EF then return false,string.char(67,111,110,102,105,103,32,110,97,109,101,32,105,115,32,105,110,118,97,108,105,100,46)end
local _0x91BF = _0xD906(_0xA9EF)
if not _0x91BF then return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,110,111,116,32,102,111,117,110,100,46)end
local _0x3553, _0x9BBA = pcall(function() return _0x616F:JSONDecode(_0x91BF) end)
if not _0x3553 or type(_0x9BBA) ~=string.char(116,97,98,108,101)then
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,105,115,32,99,111,114,114,117,112,116,101,100,46)end
local _0x949A = _0x9BBA
if _0x9BBA.schema == 2 then
local _0xF30F, _0xD2AE = _0x9CE8.Open(_0x9BBA.payload, _0x9BBA.tag)
if not _0xF30F then
if _0xD2AE ==string.char(116,97,103)then
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,119,97,115,32,109,111,100,105,102,105,101,100,32,98,121,32,97,110,111,116,104,101,114,32,99,108,105,101,110,116,46)end
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,99,97,110,110,111,116,32,98,101,32,100,101,99,114,121,112,116,101,100,46)end
local _0x8AFF, _0xA96D = pcall(function() return _0x616F:JSONDecode(_0xF30F) end)
if not _0x8AFF or type(_0xA96D) ~=string.char(116,97,98,108,101)then
return false,string.char(67,111,110,102,105,103,32,99,111,110,116,101,110,116,32,105,115,32,99,111,114,114,117,112,116,101,100,46)end
_0x949A = _0xA96D
end
if type(_0x949A.flags) ~=string.char(116,97,98,108,101)then
if type(_0x949A.tabs) ==string.char(116,97,98,108,101)then
_0x949A.flags = {}
else
return false,string.char(67,111,110,102,105,103,32,102,105,108,101,32,105,115,32,99,111,114,114,117,112,116,101,100,46)end
end
_0xA3CE.suppressSave = true
for flagName, rawValue in pairs(_0x949A.flags) do
local _0xCA56 = _0xA3CE.flags[flagName]
if _0xCA56 then
_0x0B7F.commit(_0xA3CE, _0xCA56, _0x4772(rawValue), false)
end
end
if _0x949A.window and _0x949A.window.accent then
_0x94FA.SetAccent(_0x949A.window.accent)
end
task.delay(0.1, function()
_0xA3CE.suppressSave = false
end)
_0xA3CE.configName = _0xDDCF(_0x5ADB)
if not silent then
_0xA3CE.lastSavedName = _0xDDCF(_0x5ADB)
end
return true
end
function _0x9CE8.List(_0xA3CE)
local _0x196C = {}
local _0xBD3B = {}
if _0xBA27() then
local _0x3553, _0xECDC = pcall(function() return listfiles(_0x66EC) end)
if _0x3553 and type(_0xECDC) ==string.char(116,97,98,108,101)then
for _0x8CF3, _0xA9EF in ipairs(_0xECDC) do
local _0x8ACA = string.match(_0xA9EF,string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0x8ACA and not _0xBD3B[_0x8ACA] then
_0xBD3B[_0x8ACA] = true
table.insert(_0x196C, _0x8ACA)
end
end
end
end
local _0xBA23 = _0x66EC ..string.char(47)for _0xA9EF in pairs(_0xC1E8) do
if string.sub(_0xA9EF, 1, #_0xBA23) == _0xBA23 then
local _0x8ACA = string.match(_0xA9EF,string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0x8ACA and not _0xBD3B[_0x8ACA] then
_0xBD3B[_0x8ACA] = true
table.insert(_0x196C, _0x8ACA)
end
end
end
table.sort(_0x196C)
return _0x196C
end
function _0x9CE8.Delete(_0xA3CE, _0x5ADB)
local _0xA9EF = _0x879C(_0x5ADB)
if not _0xA9EF then return false end
_0xC1E8[_0xA9EF] = nil
if _0xBA27() and type(delfile) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() delfile(_0xA9EF) end)
end
return true
end
function _0x9CE8.Rename(_0xA3CE, oldName, newName)
local _0x18AF = _0x879C(oldName)
local _0x68C8 = _0x879C(newName)
if not _0x18AF or not _0x68C8 then return false,string.char(73,110,118,97,108,105,100,32,110,97,109,101,46)end
local _0x91BF = _0xD906(_0x18AF)
if not _0x91BF then return false,string.char(83,111,117,114,99,101,32,99,111,110,102,105,103,32,110,111,116,32,102,111,117,110,100,46)end
_0x4C30(_0x68C8, _0x91BF)
_0x9CE8.Delete(_0xA3CE, oldName)
return true
end
function _0x9CE8.Exists(_0x5ADB)
local _0xA9EF = _0x879C(_0x5ADB)
if not _0xA9EF then return false end
return _0xE413(_0xA9EF)
end
function _0x9CE8.Queue(_0xA3CE)
if _0xA3CE.suppressSave then return end
if not _0xA3CE.autoSave then return end
if _0xA3CE.saveToken then
_0xA3CE.saveToken = _0xA3CE.saveToken + 1
else
_0xA3CE.saveToken = 1
end
local _0x9CCB = _0xA3CE.saveToken
task.delay(_0xA3CE.autoSaveDelay or 1.5, function()
if _0xA3CE.destroyed then return end
if _0xA3CE.saveToken ~= _0x9CCB then return end
if not _0xA3CE.autoSave then return end
_0x9CE8.Save(_0xA3CE, _0xA3CE.configName orstring.char(100,101,102,97,117,108,116))
end)
end
function _0x9CE8.SetAutoSave(_0xA3CE, _0x992A)
_0xA3CE.autoSave = _0x992A == true
if _0xA3CE.autoSave then _0x9CE8.Queue(_0xA3CE) end
end
function _0x9CE8.Reset(_0xA3CE)
_0xA3CE.suppressSave = true
for _0x8CF3, _0xCA56 in pairs(_0xA3CE.flags) do
if _0xCA56.default ~= nil then
_0x0B7F.commit(_0xA3CE, _0xCA56, _0xCA56.default, false)
end
end
_0x94FA.SetAccent(string.char(105,110,100,105,103,111))
if _0xA3CE.scale then
_0x2259.tween(_0xA3CE.scale, { Scale = _0x0B7F.size() }, _0x94FA.Motion.base, _0x94FA.Motion.easeSoft)
end
task.delay(0.1, function()
_0xA3CE.suppressSave = false
end)
end
function _0x9CE8.Runs()
if _0x4A03 then return _0x4A03 end
local _0x91BF = _0xD906(_0x7E28)
local _0xCBC6 = 1
if _0x91BF then
local _0x3553, _0x949A = pcall(function() return _0x616F:JSONDecode(_0x91BF) end)
if _0x3553 and type(_0x949A) ==string.char(116,97,98,108,101)and type(_0x949A.runs) ==string.char(110,117,109,98,101,114)then
_0xCBC6 = math.floor(_0x949A.runs) + 1
end
end
_0x4A03 = _0xCBC6
if _0xBA27() then
_0x9CE8.Ensure()
pcall(function()
writefile(_0x7E28, _0x616F:JSONEncode({ _0xCBC6 = _0xCBC6, seenAt = os.time() }))
end)
end
return _0xCBC6
end
_0xFD36 = {}
local _0xBC4E = (function()
local _0x3553, _0xDF5E = pcall(function() return getgenv() end)
if _0x3553 and type(_0xDF5E) ==string.char(116,97,98,108,101)then return _0xDF5E end
return _G
end)()
local _0x7528 = {
function(_0x286E)
if type(syn) ==string.char(116,97,98,108,101)and type(syn.protect_gui) ==string.char(102,117,110,99,116,105,111,110)then
syn.protect_gui(_0x286E)
return true
end
return false
end,
function(_0x286E)
if type(protectgui) ==string.char(102,117,110,99,116,105,111,110)then
protectgui(_0x286E)
return true
end
return false
end,
function(_0x286E)
if type(fluxus) ==string.char(116,97,98,108,101)and type(fluxus.protect_gui) ==string.char(102,117,110,99,116,105,111,110)then
fluxus.protect_gui(_0x286E)
return true
end
return false
end,
function(_0x286E)
if type(secure) ==string.char(116,97,98,108,101)and type(secure.protect_gui) ==string.char(102,117,110,99,116,105,111,110)then
secure.protect_gui(_0x286E)
return true
end
return false
end,
}
function _0xFD36.protectGui(_0x286E)
if not _0x286E then return false end
for _0x8CF3, attempt in ipairs(_0x7528) do
local _0x3553, _0x50A4 = pcall(attempt, _0x286E)
if _0x3553 and _0x50A4 == true then return true end
end
return false
end
local function _0x1112(_0xA3CE)
local _0x9D85 = 0
for _0xC2DE = 1, #_0xA3CE.token do
_0x9D85 = (_0x9D85 + string.byte(_0xA3CE.token, _0xC2DE) * _0xC2DE) % 65536
end
return string.format(string.char(37,100,46,37,100,46,37,100), _0x9D85, _0xA3CE.width, _0xA3CE.height)
end
local function _0xF596(version)
local _0x4AB8 = {}
for piece in string.gmatch(tostring(version),string.char(37,100,43)) do
table.insert(_0x4AB8, tonumber(piece))
end
return _0x4AB8
end
function _0xFD36.compare(_0xDE8C, right)
local _0x29DF, _0xD6DD = _0xF596(_0xDE8C), _0xF596(right)
for _0xC2DE = 1, math.max(#_0x29DF, #_0xD6DD) do
local _0xFBB9, _0x8CA0 = _0x29DF[_0xC2DE] or 0, _0xD6DD[_0xC2DE] or 0
if _0xFBB9 ~= _0x8CA0 then
return _0xFBB9 < _0x8CA0 and -1 or 1
end
end
return 0
end
function _0xFD36.claim(_0xA3CE)
local _0x7C31 = _0xBC4E[_0x7A4C]
if type(_0x7C31) ==string.char(116,97,98,108,101)and type(_0x7C31.version) ==string.char(115,116,114,105,110,103)then
local _0x38AA = _0xFD36.compare(_0x7C31.version, _0xEACC.Version)
if _0x38AA > 0 then
_0xA3CE.lockReason =string.char(66,108,111,99,107,101,100,32,98,121,32,118).. _0x7C31.version
returnstring.char(98,108,111,99,107,101,100), _0x7C31.version
end
if type(_0x7C31.retire) ==string.char(102,117,110,99,116,105,111,110)then
pcall(_0x7C31.retire)
end
end
local _0x5D5B = {
version = _0xEACC.Version,
_0x9CCB = _0xA3CE.token,
startedAt = os.time(),
retire = function()
_0xFD36.retire(_0xA3CE)
end,
}
_0xBC4E[_0x7A4C] = _0x5D5B
_0xA3CE.entry = _0x5D5B
returnstring.char(112,114,105,109,97,114,121)end
function _0xFD36.retire(_0xA3CE)
if _0xA3CE.retired then return end
_0xA3CE.retired = true
_0xA3CE.locked = true
_0xA3CE.lockReason = _0xA3CE.lockReason orstring.char(82,101,116,105,114,101,100,32,98,121,32,97,32,110,101,119,101,114,32,105,110,115,116,97,110,99,101)pcall(function() _0x0B7F.destroy(_0xA3CE) end)
_0xA3CE.flags = {}
_0xA3CE.index = {}
_0xA3CE.tabs = {}
if _0xBC4E[_0x7A4C] and _0xBC4E[_0x7A4C].token == _0xA3CE.token then
_0xBC4E[_0x7A4C] = nil
end
end
local function _0x74C3()
return _0x5949()
end
function _0xFD36.sweepClones(_0xA3CE)
if not _0xA3CE.root or not _0xA3CE.root.Parent then return end
for _0x8CF3, _0xA34E in ipairs(_0x74C3()) do
local _0x3553, _0x43F0 = pcall(function() return _0xA34E:GetChildren() end)
if _0x3553 and type(_0x43F0) ==string.char(116,97,98,108,101)then
for _0x8CF3, _0x9DE3 in ipairs(_0x43F0) do
if _0x9DE3 ~= _0xA3CE.root and _0x9DE3:IsA(string.char(83,99,114,101,101,110,71,117,105)) and _0x9DE3:GetAttribute(_0xE5F0) then
local _0x4E93
for _0x8CF3, grandChild in ipairs(_0x9DE3:GetChildren()) do
if grandChild.Name == _0xF270 and grandChild:IsA(string.char(79,98,106,101,99,116,86,97,108,117,101)) then
_0x4E93 = grandChild
break
end
end
local _0xF2C9 = true
if _0x4E93 and _0x4E93.Value == _0x9DE3 then
_0xF2C9 = false
end
if _0xF2C9 then
local _0x4204 = pcall(function() _0x9DE3:Destroy() end)
if _0x4204 and _0xA3CE.onCloneDetected then
_0xA3CE.onCloneDetected(_0x9DE3)
end
end
end
end
end
end
end
function _0xFD36.verify(_0xA3CE)
if _0xA3CE.destroyed or _0xA3CE.retired then return false end
local _0x5D5B = _0xBC4E[_0x7A4C]
if _0x5D5B == nil or _0x5D5B.token ~= _0xA3CE.token then
_0xFD36.retire(_0xA3CE)
return false
end
local _0xA654 = _0xA3CE.root
if not _0xA654 or not _0xA654.Parent then
_0xFD36.retire(_0xA3CE)
return false
end
if _0xA654:GetAttribute(_0xE5F0) ~= _0xA3CE.token or _0xA654:GetAttribute(_0xD616) ~= _0xA3CE.integrity then
_0xFD36.retire(_0xA3CE)
return false
end
return true
end
function _0xFD36.startLoops(_0xA3CE)
task.spawn(function()
while not _0xA3CE.destroyed and not _0xA3CE.retired do
task.wait(2)
if _0xA3CE.destroyed or _0xA3CE.retired then return end
pcall(_0xFD36.sweepClones, _0xA3CE)
end
end)
task.spawn(function()
while not _0xA3CE.destroyed and not _0xA3CE.retired do
task.wait(3)
if _0xA3CE.destroyed or _0xA3CE.retired then return end
pcall(_0xFD36.verify, _0xA3CE)
end
end)
end
local function _0x7A76(_0x5ADB)
local _0x5368 = {}
return setmetatable(_0x5368, {
__index = function(_0x8CF3, _0xAFCE)
if _0xAFCE ==string.char(73,115,76,111,99,107,101,100)then
return function() return true end
end
if _0xAFCE ==string.char(76,111,99,107,82,101,97,115,111,110)then
return function()
if #_0xEACC.LockReason > 0 then return _0xEACC.LockReason end
returnstring.char(65,32,110,101,119,101,114,32,105,110,115,116,97,110,99,101,32,105,115,32,97,99,116,105,118,101)end
end
return function() return nil end
end,
__newindex = function() end,
__metatable = false,
__tostring = function() return _0x5ADB ..string.char(32,40,108,111,99,107,101,100,41)end,
})
end
local function _0x50D6(_0xA3CE, _0x8471, _0x38C5)
local _0xD112 = {}
return setmetatable(_0xD112, {
__index = function(_0x8CF3, _0xAFCE)
local _0x27C1 = _0x8471[_0xAFCE]
if _0x27C1 == nil then return nil end
return function(_0x8CF3, ...)
if _0xA3CE.locked or _0xA3CE.destroyed then
if _0xAFCE ==string.char(73,115,76,111,99,107,101,100)then return true end
return nil
end
return _0x27C1(_0xA3CE, ...)
end
end,
__newindex = function() end,
__metatable = false,
__tostring = function() return _0x38C5 end,
})
end
local function _0x253F(_0xCA56)
local _0x8471 = {}
_0x8471.AddSection = function(_0x8CF3, _0x4645, subtitle, _0xC96B, _0xD73D) return _0x0B7F.section(_0xCA56, _0x4645, subtitle, _0xC96B, _0xD73D) end
_0x8471.AddParagraph = function(_0x8CF3, _0x8A85, _0xD73D) return _0x0B7F.paragraph(_0xCA56, _0x8A85, _0xD73D) end
_0x8471.AddDivider = function(_0x8CF3, _0xD73D) return _0x0B7F.divider(_0xCA56, _0xD73D) end
_0x8471.AddButton = function(_0x8CF3, _0x53C8) return _0x0B7F.button(_0xCA56, _0x53C8) end
_0x8471.AddToggle = function(_0x8CF3, _0x53C8) return _0x0B7F.toggle(_0xCA56, _0x53C8) end
_0x8471.AddSlider = function(_0x8CF3, _0x53C8) return _0x0B7F.slider(_0xCA56, _0x53C8) end
_0x8471.AddDropdown = function(_0x8CF3, _0x53C8) return _0x0B7F.dropdown(_0xCA56, _0x53C8) end
_0x8471.AddInput = function(_0x8CF3, _0x53C8) return _0x0B7F.input(_0xCA56, _0x53C8) end
_0x8471.AddKeybind = function(_0x8CF3, _0x53C8) return _0x0B7F.keybind(_0xCA56, _0x53C8) end
_0x8471.AddSliderInput = function(_0x8CF3, _0x53C8) return _0x0B7F.sliderInput(_0xCA56, _0x53C8) end
_0x8471.AddNumberField = function(_0x8CF3, _0x53C8) return _0x0B7F.numberField(_0xCA56, _0x53C8) end
_0x8471.AddSegmented = function(_0x8CF3, _0x53C8) return _0x0B7F.segmented(_0xCA56, _0x53C8) end
_0x8471.AddChips = function(_0x8CF3, _0x53C8) return _0x0B7F.chips(_0xCA56, _0x53C8) end
_0x8471.AddNote = function(_0x8CF3, _0x53C8) return _0x0B7F.note(_0xCA56, _0x53C8) end
_0x8471.AddConfigManager = function(_0x8CF3, _0x53C8) return _0x0B7F.configManager(_0xCA56, _0xCA56.state) end
_0x8471.AddInfoGrid = function(_0x8CF3, _0x53C8) return _0x0B7F.infoGrid(_0xCA56, _0x53C8) end
_0x8471.AddEmptyState = function(_0x8CF3, _0x53C8) return _0x0B7F.emptyState(_0xCA56, _0x53C8) end
_0x8471.Select = function() _0x0B7F.selectTab(_0xCA56.state, _0xCA56) end
_0x8471.Name = function() return _0xCA56.name end
_0x8471.IsLocked = function() return _0xCA56.state.locked == true end
return _0x50D6(_0xCA56.state, _0x8471,string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,84,97,98))
end
local function _0xEBD5(_0xA3CE)
local _0x8471 = {}
_0x8471.CreateTab = function(_0x8CF3, _0x53C8)
local _0xCA56 = _0x0B7F.addTab(_0xA3CE, _0x53C8)
return _0x253F(_0xCA56)
end
_0x8471.Notify = function(_0x8CF3, _0x53C8) return _0x0B7F.notify(_0xA3CE, _0x53C8) end
_0x8471.SelectTab = function(_0x8CF3, _0x5ADB) _0x0B7F.selectTab(_0xA3CE, _0x5ADB) end
_0x8471.SetVisible = function(_0x8CF3, _0x942D) _0x0B7F.setVisible(_0xA3CE, _0x942D == true) end
_0x8471.Toggle = function() _0x0B7F.setVisible(_0xA3CE, not _0xA3CE.visible) end
_0x8471.GetFlag = function(_0x8CF3, _0x5ADB)
local _0xCA56 = _0xA3CE.flags[_0x5ADB]
if not _0xCA56 then return nil end
return _0xCA56.value
end
_0x8471.SetFlag = function(_0x8CF3, _0x5ADB, _0xDF5E)
local _0xCA56 = _0xA3CE.flags[_0x5ADB]
if _0xCA56 then _0x0B7F.commit(_0xA3CE, _0xCA56, _0xDF5E, false) end
end
_0x8471.GetFlags = function()
local _0x79AB = {}
for _0x5ADB, _0xCA56 in pairs(_0xA3CE.flags) do
_0x79AB[_0x5ADB] = _0xCA56.value
end
return _0x79AB
end
_0x8471.SaveConfig = function(_0x8CF3, _0x5ADB) return _0x9CE8.Save(_0xA3CE, _0x5ADB or _0xA3CE.configName orstring.char(100,101,102,97,117,108,116)) end
_0x8471.LoadConfig = function(_0x8CF3, _0x5ADB) return _0x9CE8.Load(_0xA3CE, _0x5ADB or _0xA3CE.configName orstring.char(100,101,102,97,117,108,116)) end
_0x8471.ListConfigs = function() return _0x9CE8.List(_0xA3CE) end
_0x8471.DeleteConfig = function(_0x8CF3, _0x5ADB) return _0x9CE8.Delete(_0xA3CE, _0x5ADB) end
_0x8471.RenameConfig = function(_0x8CF3, oldName, newName) return _0x9CE8.Rename(_0xA3CE, oldName, newName) end
_0x8471.SetAutoSave = function(_0x8CF3, _0x992A) _0x9CE8.SetAutoSave(_0xA3CE, _0x992A) end
_0x8471.Flush = function() return _0x9CE8.Save(_0xA3CE, _0xA3CE.configName orstring.char(100,101,102,97,117,108,116)) end
_0x8471.GetBounds = function() return _0xA3CE.width or 736, _0xA3CE.height or 552 end
_0x8471.SetAccent = function(_0x8CF3, _0x5ADB) return _0x94FA.SetAccent(_0x5ADB) end
_0x8471.Destroy = function() _0x0B7F.destroy(_0xA3CE) end
_0x8471.IsLocked = function() return _0xA3CE.locked == true or _0xA3CE.destroyed == true end
_0x8471.LockReason = function() return _0xA3CE.lockReason end
_0x8471.Tag = function() return _0xA3CE.token end
return _0x50D6(_0xA3CE, _0x8471,string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
_0x527A = {}
local function _0x51B7(_0x4CD5)
local _0x2925 =string.char(91).. _0xEACC.Name ..string.char(93,32).. tostring(_0x4CD5)
local _0x3553 = pcall(function() warn(_0x2925) end)
if not _0x3553 then pcall(function() print(_0x2925) end) end
end
local _0x9057 = {}
local _0xAF46 = nil
function _0x9057.Detect()
if _0xAF46 then return _0xAF46 end
local _0x7BD7, _0x28A2, _0x5F53, _0x92BF = false, false, false, false
pcall(function() _0x7BD7 = _0x3440.KeyboardEnabled == true end)
pcall(function() _0x28A2 = _0x3440.TouchEnabled == true end)
pcall(function() _0x5F53 = _0x3440.MouseEnabled == true end)
pcall(function() _0x92BF = _0x3440.GamepadEnabled == true end)
local _0x5FB5 =string.char(117,110,107,110,111,119,110)local _0xD2AE =string.char(208,154,208,187,208,176,208,178,208,184,208,176,209,130,209,131,209,128,208,176,32,208,189,208,181,32,208,189,208,176,208,185,208,180,208,181,208,189,208,176,32,226,128,148,32,209,141,209,130,208,190,32,208,189,208,181,32,208,159,208,154)if _0x7BD7 then
_0x5FB5 =string.char(112,99)_0xD2AE =""elseif _0x28A2 then
_0x5FB5 =string.char(109,111,98,105,108,101)_0xD2AE =string.char(208,156,208,190,208,177,208,184,208,187,209,140,208,189,208,190,208,181,32,209,131,209,129,209,130,209,128,208,190,208,185,209,129,209,130,208,178,208,190,58,32,208,176,208,180,208,176,208,191,209,130,208,176,209,134,208,184,208,184,32,208,189,208,181,209,130,44,32,209,133,208,176,208,177,32,209,129,208,190,208,177,209,128,208,176,208,189,32,208,191,208,190,208,180,32,208,186,208,187,208,176,208,178,208,184,208,176,209,130,209,131,209,128,209,131,32,208,184,32,208,188,209,139,209,136,209,140)elseif _0x92BF then
_0x5FB5 =string.char(99,111,110,115,111,108,101)_0xD2AE =string.char(208,147,208,181,208,185,208,188,208,191,208,176,208,180,58,32,208,176,208,180,208,176,208,191,209,130,208,176,209,134,208,184,208,184,32,208,189,208,181,209,130,44,32,209,133,208,176,208,177,32,209,129,208,190,208,177,209,128,208,176,208,189,32,208,191,208,190,208,180,32,208,186,208,187,208,176,208,178,208,184,208,176,209,130,209,131,209,128,209,131,32,208,184,32,208,188,209,139,209,136,209,140)end
_0xAF46 = {
_0x5FB5 = _0x5FB5,
allowed = _0x5FB5 ==string.char(112,99),
_0xD2AE = _0xD2AE,
_0x7BD7 = _0x7BD7,
_0x28A2 = _0x28A2,
_0x5F53 = _0x5F53,
_0x92BF = _0x92BF,
}
return _0xAF46
end
function _0x9057.Reset()
_0xAF46 = nil
return _0x9057.Detect()
end
local function _0xC0D1(_0x460B)
pcall(function()
local _0x8BDF = _0x7055()
if not _0x8BDF then return end
local _0x286E = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x286E.Name =string.char(84,83,68,101,118,105,99,101,78,111,116,105,99,101)_0x286E.ResetOnSpawn = false
_0x286E.IgnoreGuiInset = true
_0x286E.DisplayOrder = 20000
_0x286E.Parent = _0x8BDF
local _0xD84A = _0x2259.frame(_0x286E, {
Name =string.char(67,97,114,100),
Color = _0x94FA.Color.Surface,
Size = UDim2.fromOffset(400, 120),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -18, 0, 18),
Radius = _0x94FA.Radius.lg,
ZIndex = 5,
})
_0x2259.stroke(_0xD84A, _0x94FA.Color.Danger, 1, 0.25)
_0x2259.text(_0xD84A, {
Text = _0xEACC.Name ..string.char(32,226,128,148,32,209,130,208,190,208,187,209,140,208,186,208,190,32,208,159,208,154),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -28, 0, 18),
Position = UDim2.fromOffset(14, 12),
ZIndex = 6,
})
_0x2259.text(_0xD84A, {
Text = tostring(_0x460B.reason orstring.char(208,163,209,129,209,130,209,128,208,190,208,185,209,129,209,130,208,178,208,190,32,208,189,208,181,32,208,191,208,190,208,180,208,180,208,181,209,128,208,182,208,184,208,178,208,176,208,181,209,130,209,129,209,143)),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, -28, 0, 70),
Position = UDim2.fromOffset(14, 34),
ZIndex = 6,
})
task.delay(12, function()
pcall(function() _0x286E:Destroy() end)
end)
end)
end
local function _0x38B9(_0x4CD5)
pcall(function()
local _0x8BDF = _0x7055()
if not _0x8BDF then return end
local _0x286E = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x286E.Name =string.char(84,83,83,116,97,114,116,117,112,69,114,114,111,114)_0x286E.ResetOnSpawn = false
_0x286E.IgnoreGuiInset = true
_0x286E.DisplayOrder = 20000
_0x286E.Parent = _0x8BDF
local _0xD84A = _0x2259.frame(_0x286E, {
Name =string.char(67,97,114,100),
Color = _0x94FA.Color.Surface,
Size = UDim2.fromOffset(380, 112),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -18, 0, 18),
Radius = _0x94FA.Radius.lg,
ZIndex = 5,
})
_0x2259.stroke(_0xD84A, _0x94FA.Color.Danger, 1, 0.25)
_0x2259.text(_0xD84A, {
Text = _0xEACC.Name ..string.char(32,100,105,100,32,110,111,116,32,115,116,97,114,116),
Font = _0x94FA.Font.bold,
TextSize = _0x94FA.Text.body,
Color = _0x94FA.Color.Text,
UiSize = UDim2.new(1, -28, 0, 18),
Position = UDim2.fromOffset(14, 12),
ZIndex = 6,
})
_0x2259.text(_0xD84A, {
Text = tostring(_0x4CD5),
Font = _0x94FA.Font.regular,
TextSize = _0x94FA.Text.caption,
Color = _0x94FA.Color.Muted,
Wrap = true,
UiSize = UDim2.new(1, -28, 0, 62),
Position = UDim2.fromOffset(14, 34),
ZIndex = 6,
})
end)
end
_0x527A.Name = _0xEACC.Name
_0x527A.Codename = _0xEACC.Codename
_0x527A.Version = _0xEACC.Version
_0x527A.Build = _0xEACC.Build
_0x527A.Locked = false
_0x527A.LockReason =""_0x527A.Theme = _0x94FA
_0x527A.Loading = {
Add = function(_0x29DF, _0xD6DD) return Boot.add(_0x29DF, _0xD6DD) end,
AddHttp = function(_0x29DF, _0xD6DD) return Boot.addHttp(_0x29DF, _0xD6DD) end,
Clear = function()
Boot.reset()
return true
end,
Skip = function()
if _0x527A.ActiveState then Boot.skip(_0x527A.ActiveState) end
return true
end,
SetEnabled = function(_0x29DF, _0xD6DD)
local _0xDF5E = _0xD6DD
if _0xDF5E == nil then _0xDF5E = _0x29DF end
Boot.enabled = _0xDF5E ~= false
return Boot.enabled
end,
SetMinDuration = function(_0x29DF, _0xD6DD)
local _0xDF5E = tonumber(_0xD6DD or _0x29DF)
if _0xDF5E then Boot.minDuration = math.max(0, _0xDF5E) end
return Boot.minDuration
end,
SetTimeout = function(_0x29DF, _0xD6DD)
local _0xDF5E = tonumber(_0xD6DD or _0x29DF)
if _0xDF5E then Boot.defaultTimeout = math.max(0, _0xDF5E) end
return Boot.defaultTimeout
end,
IsRunning = function()
return _0x527A.ActiveState ~= nil and _0x527A.ActiveState.bootPending == true
end,
Tasks = function()
local _0xD0AC = {}
for _0xC2DE, _0xC05F in ipairs(Boot.tasks) do
_0xD0AC[_0xC2DE] = _0xC05F.Name or (string.char(116,97,115,107,32).. _0xC2DE)
end
return _0xD0AC
end,
}
function _0x527A:CreateWindow(_0x53C8)
local _0xDBF5 = _0x53C8 or {}
local _0x460B = _0x9057.Detect()
_0x527A.DeviceInfo = _0x460B
if not _0x460B.allowed then
if not _0x527A.DeviceRefused then
_0x527A.DeviceRefused = true
_0x527A.DeviceReason = _0x460B.reason
_0xC0D1(_0x460B)
_0x51B7(string.char(114,101,102,117,115,101,100,58,32).. tostring(_0x460B.reason))
end
_0x527A.Locked = true
_0x527A.LockReason = _0x460B.reason
return _0x7A76(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
if _0x527A.Locked then
return _0x7A76(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
if _0x527A.ActiveState and not _0x527A.ActiveState.destroyed then
pcall(function() _0x0B7F.destroy(_0x527A.ActiveState) end)
end
local _0xA3CE: { [string]: any } = {
_0x53C8 = _0xDBF5,
_0x9CCB = _0x2259.guid(),
_0x176F = _0xDBF5.Width or 736,
_0x12F3 = _0xDBF5.Height or 552,
_0x3B72 = {},
_0xC2DE = {},
_0x8E8E = {},
toasts = {},
jan = _0x6A1A.new(),
autoSave = _0xDBF5.AutoSave ~= false,
autoSaveDelay = 1.5,
configName = _0xDBF5.ConfigName orstring.char(100,101,102,97,117,108,116),
_0x942D = true,
destroyed = false,
locked = false,
restX = 0.5,
restY = 0.5,
}
_0xA3CE.integrity = _0x1112(_0xA3CE)
local _0x6572, _0xD2AE = _0xFD36.claim(_0xA3CE)
if _0x6572 ~=string.char(112,114,105,109,97,114,121)then
_0x527A.Locked = true
_0x527A.LockReason = _0xD2AE
_0xEACC.Locked = true
_0xEACC.LockReason = _0xD2AE
_0xA3CE.jan:Clean()
return _0x7A76(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
_0xA3CE.onFlagChanged = function()
_0x9CE8.Queue(_0xA3CE)
end
_0xA3CE.onCloneDetected = function()
_0x0B7F.notify(_0xA3CE, {
Title =string.char(67,108,111,110,101,32,114,101,109,111,118,101,100),
Text =string.char(65,32,100,117,112,108,105,99,97,116,101,100,32,105,110,116,101,114,102,97,99,101,32,119,97,115,32,102,111,117,110,100,32,97,110,100,32,100,101,115,116,114,111,121,101,100,46),
Type =string.char(119,97,114,110,105,110,103),
Duration = 3,
})
end
_0x0B7F.buildWindow(_0xA3CE)
if _0xA3CE.attachFailed or not _0xA3CE.root or not _0xA3CE.shell then
_0x51B7(string.char(110,111,32,71,85,73,32,99,111,110,116,97,105,110,101,114,32,97,99,99,101,112,116,101,100,32,116,104,101,32,105,110,116,101,114,102,97,99,101,44,32,112,97,115,115,32,103,101,116,104,117,105,32,111,114,32,67,111,114,101,71,117,105))
_0xA3CE.jan:Clean()
_0x527A.Locked = true
_0x527A.LockReason =string.char(78,111,32,71,85,73,32,99,111,110,116,97,105,110,101,114)_0xEACC.Locked = true
_0xEACC.LockReason = _0x527A.LockReason
_0xBC4E[_0x7A4C] = nil
return _0x7A76(string.char(84,111,116,116,97,108,121,83,116,117,100,105,111,46,87,105,110,100,111,119))
end
_0xA3CE.toastHolder = _0x2259.frame(_0xA3CE.shell, {
Name =string.char(84,111,97,115,116,115),
Color = _0x94FA.Color.Canvas,
Transparency = 1,
Size = UDim2.fromOffset(288, 0),
Anchor = Vector2.new(1, 0),
Position = UDim2.new(1, -14, 0, 58),
ZIndex = 40,
})
_0xA3CE.toastHolder.AutomaticSize = Enum.AutomaticSize.Y
_0x2259.list(_0xA3CE.toastHolder, Enum.FillDirection.Vertical, 8, Enum.HorizontalAlignment.Right)
_0x0B7F.setCursor(_0xA3CE, _0x527A.CursorEnabled ~= false)
_0x0B7F.setupToggleKey(_0xA3CE)
_0xF3B6.install(_0xA3CE)
_0x9CE8.Runs()
if _0x9CE8.Exists(_0xA3CE.configName) then
pcall(function() _0x9CE8.Load(_0xA3CE, _0xA3CE.configName, true) end)
end
_0xFD36.startLoops(_0xA3CE)
_0x527A.ActiveState = _0xA3CE
_0x527A.ActiveWindow = _0xEBD5(_0xA3CE)
return _0x527A.ActiveWindow
end
function _0x527A:Notify(_0x53C8)
if _0x527A.ActiveState then
return _0x0B7F.notify(_0x527A.ActiveState, _0x53C8)
end
return nil
end
function _0x527A:Unload()
local _0xA3CE = _0x527A.ActiveState
if _0xA3CE then
_0xFD36.retire(_0xA3CE)
end
pcall(function() _0x1E8C.Restore(_0xA3CE) end)
pcall(function() _0x0B7F.destroy(_0xA3CE) end)
if _0xBC4E[_0x7A4C] then
_0xBC4E[_0x7A4C] = nil
end
_0x527A.ActiveState = nil
_0x527A.ActiveWindow = nil
_0x527A.Locked = true
return true
end_0x527A.Cursor = {
Hide = function(_0x5ADB)
if type(_0x5ADB) ~=string.char(115,116,114,105,110,103)or _0x5ADB ==""then return false end
_0xDCF7[string.lower(_0x5ADB)] = true
local _0xA3CE = _0x527A.ActiveState
if _0xA3CE then
_0x0B7F.scanGameCrosshair(_0xA3CE)
_0x0B7F.muteGameCrosshair(_0xA3CE)
end
return true
end,
Names = function()
local _0xD0AC = {}
for _0x5ADB in pairs(_0xDCF7) do table.insert(_0xD0AC, _0x5ADB) end
table.sort(_0xD0AC)
return _0xD0AC
end,
HidePath = function(_0xA9EF)
if not _0x8AA5(_0xA9EF) then return false end
local _0xA3CE = _0x527A.ActiveState
if _0xA3CE then
_0x0B7F.scanGameCrosshair(_0xA3CE)
_0x0B7F.muteGameCrosshair(_0xA3CE)
end
return true
end,
Paths = function()
local _0xD0AC = {}
for _0x8CF3, _0xA9EF in ipairs(_0x31B9) do table.insert(_0xD0AC, _0xA9EF) end
table.sort(_0xD0AC)
return _0xD0AC
end,
Hidden = function()
local _0xA3CE = _0x527A.ActiveState
local _0xD0AC = {}
if not _0xA3CE then return _0xD0AC end
for _0x8CF3, _0x1349 in ipairs(_0xA3CE.crosshairList or {}) do
local _0x3553, _0xA9EF = pcall(function() return _0x1349:GetFullName() end)
if not _0x3553 or type(_0xA9EF) ~=string.char(115,116,114,105,110,103)then
_0x3553, _0xA9EF = pcall(function() return _0x1349.Name end)
end
if _0x3553 and type(_0xA9EF) ==string.char(115,116,114,105,110,103)then table.insert(_0xD0AC, _0xA9EF) end
end
table.sort(_0xD0AC)
return _0xD0AC
end,
Forget = function()
local _0xA3CE = _0x527A.ActiveState
if not _0xA3CE then return false end
_0x0B7F.restoreGameCrosshair(_0xA3CE)
return true
end,
}
_0x527A.Device = {
Kind = function()
return _0x9057.Detect().kind
end,
Allowed = function()
return _0x9057.Detect().allowed
end,
Reason = function()
return _0x9057.Detect().reason
end,
Info = function()
local _0x460B = _0x9057.Detect()
return {
_0x5FB5 = _0x460B.kind,
allowed = _0x460B.allowed,
_0xD2AE = _0x460B.reason,
_0x7BD7 = _0x460B.keyboard,
_0x28A2 = _0x460B.touch,
_0x5F53 = _0x460B.mouse,
_0x92BF = _0x460B.gamepad,
}
end,
Refresh = function()
return _0x9057.Reset()
end,
}
_0x527A.Optimize = {
Run = function()
return Optimize.Run(_0x527A.ActiveState)
end,
Restore = function()
return Optimize.Restore(_0x527A.ActiveState)
end,
State = function()
return Optimize.State()
end,
}
_0x527A.Shake = {
Off = function(_0x992A)
local _0xA3CE = _0x527A.ActiveState
return _0x1E8C.Off(_0x992A ~= false, _0xA3CE)
end,
IsOff = function()
return _0x1E8C.IsOff()
end,
Restore = function()
return _0x1E8C.Restore(_0x527A.ActiveState)
end,
State = function()
return _0x1E8C.State()
end,
}
_0x527A.Config = {
Save = function(_0x5ADB)
if not _0x527A.ActiveState then return false,string.char(78,111,32,119,105,110,100,111,119,46)end
return _0x9CE8.Save(_0x527A.ActiveState, _0x5ADB)
end,
Load = function(_0x5ADB)
if not _0x527A.ActiveState then return false,string.char(78,111,32,119,105,110,100,111,119,46)end
return _0x9CE8.Load(_0x527A.ActiveState, _0x5ADB)
end,
List = function()
if not _0x527A.ActiveState then return {} end
return _0x9CE8.List(_0x527A.ActiveState)
end,
Delete = function(_0x5ADB)
if not _0x527A.ActiveState then return false end
return _0x9CE8.Delete(_0x527A.ActiveState, _0x5ADB)
end,
Rename = function(oldName, newName)
if not _0x527A.ActiveState then return false,string.char(78,111,32,119,105,110,100,111,119,46)end
return _0x9CE8.Rename(_0x527A.ActiveState, oldName, newName)
end,
SetAutoSave = function(_0x992A)
if not _0x527A.ActiveState then return end
_0x9CE8.SetAutoSave(_0x527A.ActiveState, _0x992A)
end,
Reset = function()
if not _0x527A.ActiveState then return end
_0x9CE8.Reset(_0x527A.ActiveState)
end,
Path = function() return _0x9CE8.Path() end,
Exists = function(_0x5ADB) return _0x9CE8.Exists(_0x5ADB) end,
}
function _0x527A.Showcase(_0x53C8)
local _0xDBF5 = _0x53C8 or {}
_0xDBF5.Title = _0xDBF5.Title or _0xEACC.Name
_0xDBF5.Subtitle = _0xDBF5.Subtitle orstring.char(67,111,109,112,108,101,116,101,32,83,104,111,119,99,97,115,101)_0xDBF5.ConfigName = _0xDBF5.ConfigName orstring.char(100,101,102,97,117,108,116)return _0x527A:CreateWindow(_0xDBF5)
end
local function _0xFAA2()
local _0x3553, _0xDF5E = pcall(function() return _0xBC4E.ui_autostart end)
return _0x3553 and _0xDF5E == false
end
if not _0xFAA2() then
task.defer(function()
local _0x3553, _0x0024 = pcall(_0x527A.Showcase)
if _0x3553 then return end
_0x527A.Locked = true
_0x527A.LockReason = tostring(_0x0024)
_0xEACC.Locked = true
_0xEACC.LockReason = _0x527A.LockReason
_0xBC4E[_0x7A4C] = nil
_0x51B7(string.char(115,116,97,114,116,117,112,32,102,97,105,108,101,100,58,32).. tostring(_0x0024))
_0x38B9(_0x0024)
end)
endreturn _0x527A
