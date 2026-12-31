--!strict
--[[
	KosanMpClient (LocalScript)
	Entry point sistem multiplayer client KOSAN 3B.

	Revisi NPC (AI + dialog):
	  1. UI Dialog: panel bawah (nama, peran, typewriter, pilihan jawaban, tombol tutup).
		 - Server mengirim snapshot lewat KosanRemotes.DialogueSync (kind: open/page/node/choices/close).
		 - Pemain memakai E / Spasi / Klik untuk lanjut, angka 1-5 atau klik untuk memilih, X atau tombol Tutup untuk keluar.
	  2. AI NPC (visual, berjalan di tiap client - semua part tetap Anchored):
		 - Kepala menoleh ke pemain terdekat (atau ke pemain yang sedang mengobrol), dengan batas sudut.
		 - Saat tidak ada pemain: kepala menoleh-noleh pelan (idle scan) + napas halus.
		 - Satpam: seluruh badan berputar mengikuti pemain terdekat, melambai saat pemain pertama kali mendekat,
		   dan mengangkat tangan kecil saat mengobrol.
		 - Emote dipicu server lewat atribut NPC ChatEmote + ChatEmoteSeq (nod / wave / think / shake).
		 - NPC yang sudah dipindah keluar Workspace (fase Horor) otomatis berhenti dianimasikan.
		 - Aktivitas harian per NPC (Config.NPCs[name].Activities): pose menulis/membaca/mengetik/makan/
		   lihat HP/berpikir yang berganti otomatis, ditampilkan di ActivityLabel pada nametag.
		   Pose meredup saat pemain dekat / diajak bicara agar head-tracking & emote tetap jelas.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ContextActionService = game:GetService("ContextActionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local remotes = ReplicatedStorage:WaitForChild("KosanRemotes")
local dialogueSync = remotes:WaitForChild("DialogueSync") :: RemoteEvent
local dialogueAction = remotes:WaitForChild("DialogueAction") :: RemoteEvent
local sharedFolder = ReplicatedStorage:WaitForChild("KosanShared")
local Config = require(sharedFolder:WaitForChild("Config"))

local DIALOGUE_CFG = Config.Dialogue or {}
local CHARS_PER_SEC = DIALOGUE_CFG.CharsPerSecond or 40
local GREET_COOLDOWN = DIALOGUE_CFG.GreetCooldown or 10

--------------------------------------------------------------------
-- 1. UI DIALOG
--------------------------------------------------------------------

local COLORS = {
	panel = Color3.fromRGB(18, 14, 12),
	panelEdge = Color3.fromRGB(255, 205, 120),
	text = Color3.fromRGB(245, 240, 230),
	muted = Color3.fromRGB(186, 176, 160),
	button = Color3.fromRGB(38, 30, 24),
	buttonHover = Color3.fromRGB(72, 56, 38),
	buttonText = Color3.fromRGB(250, 242, 228),
	hint = Color3.fromRGB(170, 158, 140),
}

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KosanDialogueGui"
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 20
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local dock = Instance.new("Frame")
dock.Name = "Dock"
dock.AnchorPoint = Vector2.new(0.5, 1)
dock.Position = UDim2.new(0.5, 0, 1, -14)
dock.Size = UDim2.fromOffset(720, 10)
dock.BackgroundTransparency = 1
dock.Visible = false
dock.Parent = screenGui

local uiScale = Instance.new("UIScale")
uiScale.Parent = dock

local function updateScale()
	local cam = workspace.CurrentCamera
	local vx = 1280
	if cam then vx = cam.ViewportSize.X end
	local s = math.clamp(vx / 1060, 0.55, 1)
	uiScale.Scale = s
end
updateScale()

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.AnchorPoint = Vector2.new(0.5, 1)
panel.Position = UDim2.new(0.5, 0, 0, 0)
panel.Size = UDim2.fromOffset(720, 206)
panel.BackgroundColor3 = COLORS.panel
panel.BackgroundTransparency = 0.06
panel.BorderSizePixel = 0
panel.Parent = dock

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 14)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = COLORS.panelEdge
panelStroke.Thickness = 1.5
panelStroke.Transparency = 0.3
panelStroke.Parent = panel

local advanceButton = Instance.new("TextButton")
advanceButton.Name = "AdvanceArea"
advanceButton.Size = UDim2.fromScale(1, 1)
advanceButton.BackgroundTransparency = 1
advanceButton.Text = ""
advanceButton.AutoButtonColor = false
advanceButton.ZIndex = 1
advanceButton.Parent = panel

local accentBar = Instance.new("Frame")
accentBar.Name = "AccentBar"
accentBar.Position = UDim2.fromOffset(0, 16)
accentBar.Size = UDim2.fromOffset(5, 174)
accentBar.BackgroundColor3 = COLORS.panelEdge
accentBar.BorderSizePixel = 0
accentBar.ZIndex = 2
accentBar.Parent = panel
local accentBarCorner = Instance.new("UICorner")
accentBarCorner.CornerRadius = UDim.new(1, 0)
accentBarCorner.Parent = accentBar

local badge = Instance.new("Frame")
badge.Name = "Badge"
badge.Position = UDim2.fromOffset(26, 18)
badge.Size = UDim2.fromOffset(46, 46)
badge.BackgroundColor3 = COLORS.panelEdge
badge.BackgroundTransparency = 0.12
badge.BorderSizePixel = 0
badge.ZIndex = 2
badge.Parent = panel
local badgeCorner = Instance.new("UICorner")
badgeCorner.CornerRadius = UDim.new(1, 0)
badgeCorner.Parent = badge

local badgeLabel = Instance.new("TextLabel")
badgeLabel.Name = "Initial"
badgeLabel.Size = UDim2.fromScale(1, 1)
badgeLabel.BackgroundTransparency = 1
badgeLabel.Font = Enum.Font.GothamBlack
badgeLabel.Text = "?"
badgeLabel.TextSize = 24
badgeLabel.TextColor3 = Color3.fromRGB(24, 18, 12)
badgeLabel.ZIndex = 3
badgeLabel.Parent = badge

local nameLabel = Instance.new("TextLabel")
nameLabel.Name = "SpeakerName"
nameLabel.Position = UDim2.fromOffset(84, 14)
nameLabel.Size = UDim2.fromOffset(500, 28)
nameLabel.BackgroundTransparency = 1
nameLabel.Font = Enum.Font.GothamBold
nameLabel.TextSize = 22
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.TextColor3 = COLORS.panelEdge
nameLabel.Text = ""
nameLabel.ZIndex = 2
nameLabel.Parent = panel

local roleLabel = Instance.new("TextLabel")
roleLabel.Name = "SpeakerRole"
roleLabel.Position = UDim2.fromOffset(84, 42)
roleLabel.Size = UDim2.fromOffset(500, 20)
roleLabel.BackgroundTransparency = 1
roleLabel.Font = Enum.Font.Gotham
roleLabel.TextSize = 14
roleLabel.TextXAlignment = Enum.TextXAlignment.Left
roleLabel.TextColor3 = COLORS.muted
roleLabel.Text = ""
roleLabel.ZIndex = 2
roleLabel.Parent = panel

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.AnchorPoint = Vector2.new(1, 0)
closeButton.Position = UDim2.new(1, -16, 0, 16)
closeButton.Size = UDim2.fromOffset(92, 28)
closeButton.BackgroundColor3 = COLORS.button
closeButton.BackgroundTransparency = 0.15
closeButton.AutoButtonColor = false
closeButton.Font = Enum.Font.GothamMedium
closeButton.Text = "Tutup (X)"
closeButton.TextSize = 13
closeButton.TextColor3 = COLORS.muted
closeButton.ZIndex = 4
closeButton.Parent = panel
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

local divider = Instance.new("Frame")
divider.Name = "Divider"
divider.Position = UDim2.fromOffset(84, 68)
divider.Size = UDim2.fromOffset(612, 1)
divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
divider.BackgroundTransparency = 0.86
divider.BorderSizePixel = 0
divider.ZIndex = 2
divider.Parent = panel

local bodyLabel = Instance.new("TextLabel")
bodyLabel.Name = "BodyText"
bodyLabel.Position = UDim2.fromOffset(26, 80)
bodyLabel.Size = UDim2.fromOffset(668, 86)
bodyLabel.BackgroundTransparency = 1
bodyLabel.Font = Enum.Font.Gotham
bodyLabel.TextSize = 19
bodyLabel.TextWrapped = true
bodyLabel.TextXAlignment = Enum.TextXAlignment.Left
bodyLabel.TextYAlignment = Enum.TextYAlignment.Top
bodyLabel.TextColor3 = COLORS.text
bodyLabel.Text = ""
bodyLabel.ZIndex = 2
bodyLabel.Parent = panel

local hintLabel = Instance.new("TextLabel")
hintLabel.Name = "Hint"
hintLabel.Position = UDim2.fromOffset(26, 174)
hintLabel.Size = UDim2.fromOffset(668, 20)
hintLabel.BackgroundTransparency = 1
hintLabel.Font = Enum.Font.GothamMedium
hintLabel.TextSize = 13
hintLabel.TextXAlignment = Enum.TextXAlignment.Right
hintLabel.TextColor3 = COLORS.hint
hintLabel.Text = ""
hintLabel.ZIndex = 2
hintLabel.Parent = panel

local choicesFrame = Instance.new("Frame")
choicesFrame.Name = "Choices"
choicesFrame.AnchorPoint = Vector2.new(0.5, 1)
choicesFrame.Position = UDim2.new(0.5, 0, 0, -236)
choicesFrame.Size = UDim2.fromOffset(720, 0)
choicesFrame.AutomaticSize = Enum.AutomaticSize.Y
choicesFrame.BackgroundTransparency = 1
choicesFrame.Visible = false
choicesFrame.Parent = dock

local choicesLayout = Instance.new("UIListLayout")
choicesLayout.FillDirection = Enum.FillDirection.Vertical
choicesLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
choicesLayout.SortOrder = Enum.SortOrder.LayoutOrder
choicesLayout.Padding = UDim.new(0, 8)
choicesLayout.Parent = choicesFrame

type DlgState = {
	isOpen: boolean,
	mode: string,
	text: string,
	typeStart: number,
	pageIndex: number,
	pageCount: number,
	choices: { string },
	openedAt: number,
	choiceButtons: { TextButton },
}

local dlg: DlgState = {
	isOpen = false,
	mode = "idle",
	text = "",
	typeStart = 0,
	pageIndex = 1,
	pageCount = 1,
	choices = {},
	openedAt = 0,
	choiceButtons = {},
}

local ACTION_NAME = "KosanDialogueKeys"
local KEYCODES: { Enum.KeyCode } = {
	Enum.KeyCode.E,
	Enum.KeyCode.Return,
	Enum.KeyCode.Space,
	Enum.KeyCode.X,
	Enum.KeyCode.One,
	Enum.KeyCode.Two,
	Enum.KeyCode.Three,
	Enum.KeyCode.Four,
	Enum.KeyCode.Five,
	Enum.KeyCode.ButtonA,
	Enum.KeyCode.ButtonB,
}
local NUMBER_KEYS: { [any]: number } = {
	[Enum.KeyCode.One] = 1,
	[Enum.KeyCode.Two] = 2,
	[Enum.KeyCode.Three] = 3,
	[Enum.KeyCode.Four] = 4,
	[Enum.KeyCode.Five] = 5,
}

local function applyAccent(color: Color3)
	panelStroke.Color = color
	accentBar.BackgroundColor3 = color
	badge.BackgroundColor3 = color
	nameLabel.TextColor3 = color
end

local function clearChoices()
	for _, b in ipairs(dlg.choiceButtons) do
		b:Destroy()
	end
	table.clear(dlg.choiceButtons)
	choicesFrame.Visible = false
end

local function finishTyping()
	bodyLabel.MaxVisibleGraphemes = -1
	if dlg.mode == "typing" then
		dlg.mode = "reading"
	end
end

local function updateHint()
	if dlg.mode == "choices" then
		local n = #dlg.choices
		hintLabel.Text = "Tekan 1-" .. tostring(n) .. " atau klik pilihan   |   X untuk menutup"
	else
		local counter = ""
		if dlg.pageCount > 1 then
			counter = "   (" .. tostring(dlg.pageIndex) .. "/" .. tostring(dlg.pageCount) .. ")"
		end
		hintLabel.Text = "E / Spasi / Klik untuk lanjut" .. counter .. "   |   X untuk menutup"
	end
end

local chooseIndex: (number) -> ()

local function renderChoices()
	clearChoices()
	for i, label in ipairs(dlg.choices) do
		local b = Instance.new("TextButton")
		b.Name = "Choice" .. tostring(i)
		b.LayoutOrder = i
		b.Size = UDim2.fromOffset(720, 40)
		b.BackgroundColor3 = COLORS.button
		b.BackgroundTransparency = 0.05
		b.BorderSizePixel = 0
		b.AutoButtonColor = false
		b.Font = Enum.Font.GothamMedium
		b.TextSize = 17
		b.TextXAlignment = Enum.TextXAlignment.Left
		b.TextColor3 = COLORS.buttonText
		b.Text = "   " .. tostring(i) .. ".   " .. label
		b.Parent = choicesFrame
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 10)
		corner.Parent = b
		local stroke = Instance.new("UIStroke")
		stroke.Color = panelStroke.Color
		stroke.Thickness = 1
		stroke.Transparency = 0.55
		stroke.Parent = b
		b.MouseEnter:Connect(function()
			b.BackgroundColor3 = COLORS.buttonHover
			stroke.Transparency = 0.2
		end)
		b.MouseLeave:Connect(function()
			b.BackgroundColor3 = COLORS.button
			stroke.Transparency = 0.55
		end)
		b.MouseButton1Click:Connect(function()
			chooseIndex(i)
		end)
		table.insert(dlg.choiceButtons, b)
	end
	choicesFrame.Visible = true
end

chooseIndex = function(i: number)
	if not dlg.isOpen or dlg.mode ~= "choices" then return end
	if i < 1 or i > #dlg.choices then return end
	dialogueAction:FireServer("choose", i)
end

local function hideUI()
	dlg.isOpen = false
	dlg.mode = "idle"
	dlg.choices = {}
	dock.Visible = false
	clearChoices()
	ContextActionService:UnbindAction(ACTION_NAME)
end

local function advanceDialogue()
	if not dlg.isOpen then return end
	if os.clock() - dlg.openedAt < 0.22 then return end
	if dlg.mode == "typing" then
		finishTyping()
	elseif dlg.mode == "reading" then
		dialogueAction:FireServer("advance")
	end
end

local function closeDialogue()
	if not dlg.isOpen then return end
	dialogueAction:FireServer("close")
	hideUI()
end

local function onDialogueAction(_actionName: string, inputState: Enum.UserInputState, inputObject: InputObject): Enum.ContextActionResult
	if inputState ~= Enum.UserInputState.Begin then
		return Enum.ContextActionResult.Pass
	end
	local key = inputObject.KeyCode
	if key == Enum.KeyCode.X or key == Enum.KeyCode.ButtonB then
		closeDialogue()
		return Enum.ContextActionResult.Sink
	elseif key == Enum.KeyCode.E or key == Enum.KeyCode.Return or key == Enum.KeyCode.Space or key == Enum.KeyCode.ButtonA then
		advanceDialogue()
		return Enum.ContextActionResult.Sink
	elseif dlg.mode == "choices" then
		local n = NUMBER_KEYS[key]
		if n and n >= 1 and n <= #dlg.choices then
			chooseIndex(n)
			return Enum.ContextActionResult.Sink
		end
	end
	return Enum.ContextActionResult.Pass
end

local function startPage(payload: any)
	clearChoices()
	dlg.text = tostring(payload.text or "")
	dlg.pageIndex = payload.pageIndex or 1
	dlg.pageCount = payload.pageCount or 1
	dlg.mode = "typing"
	dlg.typeStart = os.clock()
	bodyLabel.MaxVisibleGraphemes = 0
	bodyLabel.Text = dlg.text
	updateHint()
end

local function showChoices(payload: any)
	finishTyping()
	dlg.choices = {}
	for _, label in ipairs(payload.choices or {}) do
		table.insert(dlg.choices, tostring(label))
	end
	dlg.mode = "choices"
	renderChoices()
	updateHint()
end

local function openShell(payload: any)
	dlg.isOpen = true
	dlg.openedAt = os.clock()
	local accent = payload.accent
	if typeof(accent) ~= "Color3" then
		accent = COLORS.panelEdge
	end
	applyAccent(accent)
	nameLabel.Text = tostring(payload.speaker or "Penghuni")
	roleLabel.Text = tostring(payload.role or "")
	badgeLabel.Text = string.sub(tostring(payload.speaker or "?"), 1, 1)
	dock.Visible = true
	ContextActionService:BindAction(ACTION_NAME, onDialogueAction, false, table.unpack(KEYCODES))
	panel.Position = UDim2.new(0.5, 0, 0, 26)
	panel.BackgroundTransparency = 1
	TweenService:Create(panel, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, 0, 0, 0),
		BackgroundTransparency = 0.06,
	}):Play()
end

dialogueSync.OnClientEvent:Connect(function(payload: any)
	if typeof(payload) ~= "table" then return end
	local kind = payload.kind
	if kind == "close" then
		hideUI()
		return
	end
	if not dlg.isOpen then
		openShell(payload)
	else
		local accent = payload.accent
		if typeof(accent) == "Color3" then applyAccent(accent) end
		nameLabel.Text = tostring(payload.speaker or nameLabel.Text)
		roleLabel.Text = tostring(payload.role or roleLabel.Text)
		badgeLabel.Text = string.sub(tostring(payload.speaker or "?"), 1, 1)
	end
	if kind == "choices" then
		showChoices(payload)
	else
		startPage(payload)
	end
end)

advanceButton.MouseButton1Click:Connect(function()
	advanceDialogue()
end)
closeButton.MouseButton1Click:Connect(function()
	closeDialogue()
end)
closeButton.MouseEnter:Connect(function()
	closeButton.TextColor3 = COLORS.text
end)
closeButton.MouseLeave:Connect(function()
	closeButton.TextColor3 = COLORS.muted
end)

--------------------------------------------------------------------
-- 2. AI NPC (visual, client-side) + AKTIVITAS HARIAN
--------------------------------------------------------------------

type RestPart = { part: BasePart, rest: CFrame }

type ActivityDef = { kind: string, label: string, dur: number }

type ArmRig = {
	upper: RestPart?,
	upperAcc: { RestPart },
	lower: { RestPart },
	shoulder: Vector3?,
	elbow: Vector3?,
}

type Rig = {
	model: Model,
	rootPos: Vector3,
	restYaw: number,
	all: { RestPart },
	headParts: { RestPart },
	torso: RestPart?,
	armL: ArmRig,
	armR: ArmRig,
	hasArm: boolean,
	neckRest: Vector3,
	headRestPos: Vector3,
	radius: number,
	phase: number,
	bodyYaw: number,
	headYaw: number,
	headPitch: number,
	headRoll: number,
	armLift: number,
	waveT: number,
	waveDur: number,
	nodT: number,
	shakeT: number,
	thinkT: number,
	emoteSeq: number,
	lastTarget: boolean,
	nextGreetAt: number,
	activities: { ActivityDef },
	actIndex: number,
	actElapsed: number,
	actDur: number,
	actKind: string,
	actLabel: string,
	actBlend: number,
	attention: number,
	activityLabel: TextLabel?,
	lastLabel: string,
}

local rigs: { [Model]: Rig } = {}
local DEFAULT_ACTIVITIES: { ActivityDef } = {
	{ kind = "think", label = "bersantai", dur = 10 },
}

local function ensureActivityLabel(tag: BillboardGui): TextLabel?
	local existing = tag:FindFirstChild("ActivityLabel")
	if existing and existing:IsA("TextLabel") then return existing end
	local role = tag:FindFirstChild("RoleLabel", true)
	if not role or not role:IsA("TextLabel") then return nil end
	tag.Size = UDim2.fromOffset(230, 62)
	local nl = tag:FindFirstChild("NameLabel", true)
	if nl and nl:IsA("TextLabel") then
		nl.Position = UDim2.new(0, 0, 0.02, 0)
		nl.Size = UDim2.new(1, 0, 0.38, 0)
	end
	role.Position = UDim2.new(0, 0, 0.40, 0)
	role.Size = UDim2.new(1, 0, 0.28, 0)
	local a = role:Clone()
	a.Name = "ActivityLabel"
	a.Position = UDim2.new(0, 0, 0.69, 0)
	a.Size = UDim2.new(1, 0, 0.29, 0)
	a.Font = Enum.Font.GothamMedium
	a.TextColor3 = Color3.fromRGB(255, 214, 140)
	a.TextStrokeTransparency = 0.45
	a.BackgroundTransparency = 1
	a.Text = ""
	a.Parent = tag
	return a
end

local function partInList(list: { RestPart }, part: BasePart): boolean
	for _, rp in ipairs(list) do
		if rp.part == part then return true end
	end
	return false
end

local function registerRig(model: Model)
	if rigs[model] then return end
	local root = model:FindFirstChild("HumanoidRootPart")
	local head = model:FindFirstChild("Head")
	if not root or not root:IsA("BasePart") or not head or not head:IsA("BasePart") then return end

	local all: { RestPart } = {}
	local byPart: { [BasePart]: RestPart } = {}
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") then
			local rp: RestPart = { part = d, rest = d.CFrame }
			table.insert(all, rp)
			byPart[d] = rp
		end
	end

	local headParts: { RestPart } = {}
	local torso: RestPart? = nil
	for _, rp in ipairs(all) do
		if rp.part == head then table.insert(headParts, rp) end
		if rp.part.Name == "UpperTorso" or (torso == nil and rp.part.Name == "Torso") then torso = rp end
	end
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("Accessory") then
			local handle = d:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") and not partInList(headParts, handle) then
				local toHead = false
				for _, c in ipairs(handle:GetChildren()) do
					if c:IsA("Constraint") then
						local a1 = (c :: any).Attachment1
						if a1 and a1.Parent == head then toHead = true end
					elseif c:IsA("Weld") or c:IsA("WeldConstraint") or c:IsA("Motor6D") then
						local other = if c.Part0 == handle then c.Part1 else c.Part0
						if other == head then toHead = true end
					end
				end
				if not toHead and (handle.Position - head.Position).Magnitude <= 1.35 then toHead = true end
				if toHead and byPart[handle] then table.insert(headParts, byPart[handle]) end
			end
		end
	end

	local function buildArm(side: string): ArmRig
		local arm: ArmRig = { upper = nil, upperAcc = {}, lower = {}, shoulder = nil, elbow = nil }
		local upper: BasePart? = nil
		local lower: BasePart? = nil
		local handPart: BasePart? = nil
		local u15 = model:FindFirstChild(side .. "UpperArm")
		if u15 and u15:IsA("BasePart") then
			upper = u15
			local l15 = model:FindFirstChild(side .. "LowerArm")
			if l15 and l15:IsA("BasePart") then lower = l15 end
			local h15 = model:FindFirstChild(side .. "Hand")
			if h15 and h15:IsA("BasePart") then handPart = h15 end
		else
			local r6 = model:FindFirstChild(side .. " Arm")
			if r6 and r6:IsA("BasePart") then upper = r6 end
		end
		if not upper then return arm end
		arm.upper = byPart[upper]
		local shAtt = upper:FindFirstChild(side .. "ShoulderRigAttachment")
		if shAtt and shAtt:IsA("Attachment") then
			arm.shoulder = upper.CFrame:PointToWorldSpace(shAtt.Position)
		else
			arm.shoulder = upper.CFrame:PointToWorldSpace(Vector3.new(0, upper.Size.Y * 0.5, 0))
		end
		if lower then
			if byPart[lower] then table.insert(arm.lower, byPart[lower]) end
			if handPart and byPart[handPart] then table.insert(arm.lower, byPart[handPart]) end
			local elAtt = lower:FindFirstChild(side .. "ElbowRigAttachment")
			if elAtt and elAtt:IsA("Attachment") then
				arm.elbow = lower.CFrame:PointToWorldSpace(elAtt.Position)
			else
				arm.elbow = lower.CFrame:PointToWorldSpace(Vector3.new(0, lower.Size.Y * 0.5, 0))
			end
		end
		-- Aksesori yang menempel di lengan (mis. sleeve pada rig R6) ikut berputar bersama lengan.
		local otherSide = if side == "Left" then "Right" else "Left"
		local otherUpper = model:FindFirstChild(otherSide .. "UpperArm") or model:FindFirstChild(otherSide .. " Arm")
		for _, d in ipairs(model:GetChildren()) do
			if d:IsA("Accessory") then
				local handle = d:FindFirstChild("Handle")
				if handle and handle:IsA("BasePart") and byPart[handle] and not partInList(headParts, handle) then
					local dist = (handle.Position - upper.Position).Magnitude
					if dist <= 0.9 then
						local conflict = false
						if otherUpper and otherUpper:IsA("BasePart") then
							if (handle.Position - otherUpper.Position).Magnitude < dist then conflict = true end
						end
						if torso and not conflict then
							if (handle.Position - torso.part.Position).Magnitude < dist * 0.85 then conflict = true end
						end
						if not conflict and not partInList(arm.upperAcc, handle) then
							table.insert(arm.upperAcc, byPart[handle])
						end
					end
				end
			end
		end
		return arm
	end

	local armL = buildArm("Left")
	local armR = buildArm("Right")
	local isGuard = model:GetAttribute("NPCType") == "Satpam"
	local hasArm = isGuard and armR.upper ~= nil and #armR.lower >= 2

	local neckAtt = head:FindFirstChild("NeckRigAttachment")
	local neckWorld = if neckAtt and neckAtt:IsA("Attachment") then neckAtt.WorldPosition else head.Position + Vector3.new(0, -0.35, 0)
	local look = root.CFrame.LookVector
	local restYaw = math.atan2(-look.X, -look.Z)
	local phase = math.abs(math.sin(root.Position.X * 12.9898 + root.Position.Z * 78.233)) * 6.2831
	local seqAttr = model:GetAttribute("ChatEmoteSeq")

	local cfg = Config.NPCs[model.Name]
	local acts = if cfg and cfg.Activities and #cfg.Activities > 0 then cfg.Activities else DEFAULT_ACTIVITIES
	local firstDef = acts[1]
	local tag = head:FindFirstChild("NPCNameTag")
	local activityLabel: TextLabel? = nil
	if tag and tag:IsA("BillboardGui") then
		activityLabel = ensureActivityLabel(tag)
	end

	local rig: Rig = {
		model = model,
		rootPos = root.Position,
		restYaw = restYaw,
		all = all,
		headParts = headParts,
		torso = torso,
		armL = armL,
		armR = armR,
		hasArm = hasArm,
		neckRest = neckWorld,
		headRestPos = (head :: BasePart).Position,
		radius = if isGuard then 17 else 12,
		phase = phase,
		bodyYaw = restYaw,
		headYaw = 0,
		headPitch = 0,
		headRoll = 0,
		armLift = 0,
		waveT = 0,
		waveDur = 1.6,
		nodT = 0,
		shakeT = 0,
		thinkT = 0,
		emoteSeq = if typeof(seqAttr) == "number" then seqAttr else 0,
		lastTarget = false,
		nextGreetAt = 0,
		activities = acts,
		actIndex = 1,
		actElapsed = 0,
		actDur = firstDef.dur or 12,
		actKind = firstDef.kind or "think",
		actLabel = firstDef.label or "bersantai",
		actBlend = 0,
		attention = 0,
		activityLabel = activityLabel,
		lastLabel = "",
	}
	rigs[model] = rig
end

local function scanRigs()
	local ip = workspace:FindFirstChild("IllusionProps")
	local folder = ip and ip:FindFirstChild("NPC")
	if folder then
		for _, m in ipairs(folder:GetChildren()) do
			if m:IsA("Model") then registerRig(m) end
		end
	end
end
scanRigs()
task.spawn(function()
	while true do
		task.wait(2)
		scanRigs()
	end
end)

local function wrapAngle(a: number): number
	return (a + math.pi) % (2 * math.pi) - math.pi
end

local function focusPosOf(char: Model): Vector3?
	local h = char:FindFirstChild("Head")
	if h and h:IsA("BasePart") then return h.Position end
	local r = char:FindFirstChild("HumanoidRootPart")
	if r and r:IsA("BasePart") then return r.Position + Vector3.new(0, 0.9, 0) end
	return nil
end

local function getTargetForRig(rig: Rig): (Vector3?, boolean)
	local model = rig.model
	local chatUid = model:GetAttribute("ChatUserId")
	if typeof(chatUid) == "number" then
		local p = Players:GetPlayerByUserId(chatUid)
		if p and p.Character then
			local pos = focusPosOf(p.Character)
			if pos then
				local d = pos - rig.rootPos
				if math.abs(d.Y) < 7 and Vector3.new(d.X, 0, d.Z).Magnitude < 26 then
					return pos, true
				end
			end
		end
	end
	local best: Vector3? = nil
	local bestD = rig.radius * rig.radius
	for _, p in ipairs(Players:GetPlayers()) do
		local char = p.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local pos = focusPosOf(char)
				if pos then
					local d = pos - rig.rootPos
					if math.abs(d.Y) < 7 then
						local flat = d.X * d.X + d.Z * d.Z
						if flat < bestD then
							bestD = flat
							best = pos
						end
					end
				end
			end
		end
	end
	return best, false
end

local function startWave(rig: Rig, duration: number)
	rig.waveT = duration
	rig.waveDur = duration
end

-- Terapkan rotasi lengan dalam sumbu lokal model (ax = angkat ke depan, az = buka ke samping, eb = tekuk siku).
local function applyArm(arm: ArmRig, shoulder: Vector3?, elbow: Vector3?, baseRot: CFrame, ax: number, az: number, eb: number, baseFn: (RestPart) -> CFrame)
	if not shoulder or not arm.upper then return end
	local inv = baseRot:Inverse()
	local rot = baseRot * CFrame.Angles(ax, 0, az) * inv
	local U = CFrame.new(shoulder) * rot * CFrame.new(-shoulder)
	local up = arm.upper
	up.part.CFrame = U * baseFn(up)
	for _, ap in ipairs(arm.upperAcc) do
		ap.part.CFrame = U * baseFn(ap)
	end
	if #arm.lower > 0 then
		local EL: CFrame? = nil
		if elbow and math.abs(eb) > 0.0005 then
			local E2 = U * elbow
			EL = CFrame.new(E2) * (baseRot * CFrame.Angles(eb, 0, 0) * inv) * CFrame.new(-E2)
		end
		for _, lp in ipairs(arm.lower) do
			local cf2 = U * baseFn(lp)
			if EL then cf2 = EL * cf2 end
			lp.part.CFrame = cf2
		end
	end
end

-- Pose aktivitas harian penghuni (nilai kembali: axL, azL, ebL, axR, azR, ebR, pitch, yaw, roll).
local function activityPose(kind: string, now: number, t: number, dur: number, ph: number)
	local axL = 0.14 + math.sin(now * 1.1 + ph) * 0.025
	local azL = 0.06
	local ebL = 0.30
	local axR = 0.14 + math.sin(now * 1.1 + ph + 1.3) * 0.025
	local azR = -0.06
	local ebR = 0.30
	local pitch, yaw, roll = 0, 0, 0
	if kind == "write" then
		pitch = -0.42; yaw = 0.14; roll = -0.08
		local cyc = now % 8.0
		local lift = 0
		if cyc > 6.3 then lift = math.sin(math.clamp((cyc - 6.3) / 1.7, 0, 1) * math.pi) end
		axR = 0.60 + math.sin(now * 7.2) * 0.055 + math.sin(now * 3.3 + ph) * 0.035 - lift * 0.25
		azR = -0.14
		ebR = 0.55 + math.sin(now * 7.2 + 0.8) * 0.075 - lift * 0.20
		axL = 0.22; azL = 0.10; ebL = 0.42
		pitch += lift * 0.22; yaw -= lift * 0.14; roll += lift * 0.05
	elseif kind == "type" then
		pitch = -0.34; yaw = 0.04
		local cyc = now % 9.5
		local lift = 0
		if cyc > 7.8 then lift = math.sin(math.clamp((cyc - 7.8) / 1.7, 0, 1) * math.pi) end
		local tap = 1 - lift * 0.8
		axR = 0.46 + math.sin(now * 10.5) * 0.055 * tap
		azR = -0.10
		ebR = 0.35 + math.sin(now * 10.5 + 0.5) * 0.05 * tap
		axL = 0.46 + math.sin(now * 10.5 + math.pi) * 0.055 * tap
		azL = 0.10
		ebL = 0.35 + math.sin(now * 10.5 + 0.5 + math.pi) * 0.05 * tap
		pitch += lift * 0.28; yaw += lift * 0.16
	elseif kind == "read" then
		pitch = -0.40; yaw = -0.05; roll = 0.04
		local turn = math.max(0, math.sin(now * 0.9 + ph)) ^ 8
		local cyc = now % 10.0
		local lift = 0
		if cyc > 8.2 then lift = math.sin(math.clamp((cyc - 8.2) / 1.8, 0, 1) * math.pi) end
		axR = 0.34 + turn * 0.32 - lift * 0.16
		azR = -0.12
		ebR = 0.45 + turn * 0.30
		axL = 0.30; azL = 0.12; ebL = 0.50
		pitch += lift * 0.26; yaw += lift * 0.14
	elseif kind == "phone" then
		pitch = -0.32; yaw = 0.03
		local cyc = now % 7.0
		local lift = 0
		if cyc > 5.6 then lift = math.sin(math.clamp((cyc - 5.6) / 1.4, 0, 1) * math.pi) end
		axR = 0.95 + math.sin(now * 2.4) * 0.025 - lift * 0.35
		azR = -0.16
		ebR = 1.18 - lift * 0.35
		axL = 0.18; azL = 0.06; ebL = 0.32
		pitch += lift * 0.28; yaw += lift * 0.24
	elseif kind == "eat" then
		pitch = -0.22 + math.sin(now * 1.7 + ph) * 0.03
		local bite = math.max(0, math.sin(now * 1.35 + ph)) ^ 3
		axR = 0.32 + bite * 0.55
		azR = -0.20
		ebR = 0.42 + bite * 0.95
		axL = 0.24; azL = 0.10; ebL = 0.40
		pitch += bite * 0.12
	elseif kind == "think" then
		pitch = -0.10 + math.sin(now * 0.6 + ph) * 0.06
		yaw = math.sin(now * 0.42 + ph) * 0.28
		roll = math.sin(now * 0.5 + ph * 1.3) * 0.07
		local tap = math.max(0, math.sin(now * 1.8 + ph)) ^ 4
		axR = 0.62 + tap * 0.08; azR = -0.20; ebR = 1.30 + tap * 0.10
		axL = 0.22; azL = 0.14; ebL = 0.48
	end
	return axL, azL, ebL, axR, azR, ebR, pitch, yaw, roll
end

local function updateRigAI(dt: number, now: number)
	for model, rig in pairs(rigs) do
		if model:IsDescendantOf(workspace) then
			-- Emote dari server (atribut ChatEmote + ChatEmoteSeq)
			local seq = model:GetAttribute("ChatEmoteSeq")
			if typeof(seq) == "number" and seq ~= rig.emoteSeq then
				rig.emoteSeq = seq
				local emote = model:GetAttribute("ChatEmote")
				if emote == "wave" then
					if rig.hasArm then startWave(rig, 1.7) else rig.nodT = 0.9 end
				elseif emote == "shake" then
					rig.shakeT = 1.0
				elseif emote == "think" then
					rig.thinkT = 1.4
				else
					rig.nodT = 0.9
				end
			end

			-- Siklus aktivitas harian (deterministik per NPC)
			rig.actElapsed += dt
			if rig.actElapsed >= rig.actDur then
				rig.actIndex = (rig.actIndex % #rig.activities) + 1
				rig.actElapsed = 0
				local def = rig.activities[rig.actIndex]
				rig.actKind = def.kind or "think"
				rig.actLabel = def.label or "bersantai"
				rig.actDur = def.dur or 12
			end
			if rig.activityLabel and rig.lastLabel ~= rig.actLabel then
				rig.lastLabel = rig.actLabel
				rig.activityLabel.Text = "Lagi: " .. rig.actLabel
			end

			local targetPos, chatting = getTargetForRig(rig)
			if targetPos and not rig.lastTarget and not chatting and now >= rig.nextGreetAt then
				rig.nextGreetAt = now + GREET_COOLDOWN
				if rig.hasArm then startWave(rig, 1.5) else rig.nodT = 0.8 end
			end
			rig.lastTarget = targetPos ~= nil

			local attTarget = if (chatting or targetPos) then 1 else 0
			rig.attention += (attTarget - rig.attention) * (1 - math.exp(-dt * 4.5))
			local activeKind = rig.actKind ~= "patrol"
			local actTarget = if activeKind then 1 else 0
			rig.actBlend += (actTarget - rig.actBlend) * (1 - math.exp(-dt * 2.4))
			local actW = rig.actBlend * (1 - rig.attention * 0.88)
			local armW = rig.actBlend * (1 - rig.attention * 0.92)

			-- Badan (khusus Satpam)
			local desiredBodyYaw = rig.restYaw
			if rig.hasArm then
				if targetPos then
					local d = targetPos - rig.rootPos
					desiredBodyYaw = math.atan2(-d.X, -d.Z)
				else
					desiredBodyYaw = rig.restYaw + math.sin(now * 0.35 + rig.phase) * 0.22
				end
			end
			rig.bodyYaw = wrapAngle(rig.bodyYaw + wrapAngle(desiredBodyYaw - rig.bodyYaw) * (1 - math.exp(-dt * 3.2)))

			-- Pose aktivitas (khusus penghuni; Satpam memakai patroli)
			local aPitch, aYaw, aRoll = 0, 0, 0
			local axL, azL, ebL, axR, azR, ebR = 0, 0, 0, 0, 0, 0
			if not rig.hasArm then
				axL, azL, ebL, axR, azR, ebR, aPitch, aYaw, aRoll = activityPose(rig.actKind, now, rig.actElapsed, rig.actDur, rig.phase)
			end

			-- Target kepala
			local yawT, pitchT, rollT = 0, 0, 0
			if targetPos then
				local d = targetPos - rig.headRestPos
				local flat = math.sqrt(d.X * d.X + d.Z * d.Z)
				local wantYaw = math.atan2(-d.X, -d.Z)
				yawT = math.clamp(wrapAngle(wantYaw - rig.bodyYaw), -1.05, 1.05)
				pitchT = math.clamp(math.atan2(d.Y, math.max(flat, 0.01)), -0.32, 0.32)
			else
				yawT = math.sin(now * 0.42 + rig.phase) * 0.38
				pitchT = math.sin(now * 0.27 + rig.phase * 1.7) * 0.07
			end
			yawT += aYaw * actW
			pitchT += aPitch * actW
			rollT += aRoll * actW

			if rig.nodT > 0 then
				rig.nodT = math.max(0, rig.nodT - dt)
				local p = 1 - rig.nodT / 0.9
				pitchT = pitchT - math.sin(math.clamp(p, 0, 1) * math.pi * 2) * 0.13
			end
			if rig.shakeT > 0 then
				rig.shakeT = math.max(0, rig.shakeT - dt)
				local p = math.clamp(1 - rig.shakeT / 1.0, 0, 1)
				yawT = yawT + math.sin(p * math.pi * 3) * 0.28 * (1 - p)
			end
			if rig.thinkT > 0 then
				rig.thinkT = math.max(0, rig.thinkT - dt)
				local p = math.clamp(1 - rig.thinkT / 1.4, 0, 1)
				local env = math.sin(p * math.pi)
				rollT = rollT + env * 0.16
				pitchT = pitchT + env * 0.10
			end

			local headAlpha = 1 - math.exp(-dt * 6.5)
			rig.headYaw = rig.headYaw + (yawT - rig.headYaw) * headAlpha
			rig.headPitch = rig.headPitch + (pitchT - rig.headPitch) * headAlpha
			rig.headRoll = rig.headRoll + (rollT - rig.headRoll) * headAlpha

			-- Lengan kanan (Satpam): lambaian & gestur bicara
			if rig.hasArm then
				local liftT = 0
				if rig.waveT > 0 then
					rig.waveT = math.max(0, rig.waveT - dt)
					local p = math.clamp(1 - rig.waveT / rig.waveDur, 0, 1)
					liftT = 2.05 + math.sin(p * math.pi * 5) * 0.24
				elseif chatting then
					liftT = 0.55 + math.sin(now * 2.2 + rig.phase) * 0.12
				end
				rig.armLift = rig.armLift + (liftT - rig.armLift) * (1 - math.exp(-dt * 8))
			end

			-- Terapkan CFrame (semua part tetap Anchored; hanya posisi/rotasi visual di client)
			local breath = math.sin(now * 1.35 + rig.phase) * (if rig.hasArm then 0.018 else 0.012)
			local bodyDelta = rig.bodyYaw - rig.restYaw
			local yawRot = CFrame.new(rig.rootPos) * CFrame.Angles(0, bodyDelta, 0) * CFrame.new(-rig.rootPos)
			local neckAfter = yawRot * rig.neckRest
			local headBase = CFrame.Angles(0, rig.bodyYaw, 0)
			local headWorldRot = headBase * CFrame.Angles(rig.headPitch, rig.headYaw, rig.headRoll) * headBase:Inverse()
			local headDelta = CFrame.new(neckAfter) * headWorldRot * CFrame.new(-neckAfter)
			local breathCF = CFrame.new(0, breath, 0)

			if rig.hasArm then
				for _, rp in ipairs(rig.all) do
					rp.part.CFrame = breathCF * (yawRot * rp.rest)
				end
				for _, rp in ipairs(rig.headParts) do
					rp.part.CFrame = headDelta * (breathCF * (yawRot * rp.rest))
				end
				local sR = rig.armR.shoulder
				if sR then
					local effRot = CFrame.Angles(0, rig.bodyYaw, 0)
					local liftFrac = math.clamp(rig.armLift / 2.05, 0, 1)
					local S2 = (yawRot * sR) + Vector3.new(0, breath, 0)
					local E2 = if rig.armR.elbow then (yawRot * rig.armR.elbow) + Vector3.new(0, breath, 0) else nil
					local baseFn = function(rp: RestPart): CFrame
						return breathCF * (yawRot * rp.rest)
					end
					applyArm(rig.armR, S2, E2, effRot, rig.armLift, 0.22 * liftFrac, 0.38 * liftFrac, baseFn)
				end
			else
				for _, rp in ipairs(rig.headParts) do
					rp.part.CFrame = headDelta * (breathCF * rp.rest)
				end
				if rig.torso then
					rig.torso.part.CFrame = breathCF * rig.torso.rest
				end
				local armBase = function(rp: RestPart): CFrame
					return breathCF * rp.rest
				end
				local armRot = CFrame.Angles(0, rig.bodyYaw, 0)
				applyArm(rig.armL, rig.armL.shoulder, rig.armL.elbow, armRot, axL * armW, -azL * armW, ebL * armW, armBase)
				applyArm(rig.armR, rig.armR.shoulder, rig.armR.elbow, armRot, axR * armW, -azR * armW, ebR * armW, armBase)
			end
		end
	end
end

--------------------------------------------------------------------
-- 3. LOOP UTAMA (typewriter + AI)
--------------------------------------------------------------------

RunService.RenderStepped:Connect(function(dt: number)
	if dlg.isOpen and dlg.mode == "typing" then
		local n = math.floor((os.clock() - dlg.typeStart) * CHARS_PER_SEC)
		if n >= #dlg.text then
			finishTyping()
		else
			bodyLabel.MaxVisibleGraphemes = n
		end
	end
	updateRigAI(math.min(dt, 0.1), os.clock())
end)

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	updateScale()
	local cam = workspace.CurrentCamera
	if cam then
		cam:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
	end
end)
local camNow = workspace.CurrentCamera
if camNow then
	camNow:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end



