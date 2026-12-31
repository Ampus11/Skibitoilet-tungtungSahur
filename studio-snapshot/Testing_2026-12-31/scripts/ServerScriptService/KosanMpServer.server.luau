--!strict
--[[
	KosanMpServer (Script)
	Entry point sistem multiplayer server KOSAN 3B.
	Tahap 1: kerangka awal.
	Tahap 2 (revisi): pintu interaktif dasar via CollectionService tag "InteractDoor".
	 - Semua model Door_* (Lobby, Floor1, Floor2, Room3B) punya ProximityPrompt "Buka"/"Tutup".
	 - Server memutar seluruh daun pintu (Leaf + panel + knob) mengelilingi engsel dan mengubah atribut IsOpen.
	Revisi NPC: dialog interaktif per NPC (tag "TalkableNPC", prompt "NPCChatPrompt" di torso/head).
	  - Server memegang state percakapan per pemain (node, halaman, pilihan) dan memvalidasi jarak.
	  - Data dialog ada di ReplicatedStorage.KosanShared.Config.NPCs.
	  - Komunikasi lewat ReplicatedStorage.KosanRemotes (DialogueSync server->client, DialogueAction client->server).
	  - Atribut NPC saat diajak bicara: ChatUserId (UserId pengobrol), Chatting (bool), ChatEmote, ChatEmoteSeq
	    (dibaca KosanMpClient untuk animasi AI NPC).

	Diimplementasikan pada Tahap 5:
	  - State multiplayer 1-6 pemain & transisi Fase Ilusi (120 dtk) -> Horor
	  - CollectionService: InteractDoor (tween client + audio), LightSwitch, StoryClue
	  - Pemindahan IllusionProps, penguncian gerbang, AI Hantu BFS (Workspace.AINodes)
	  - Bad Ending & True Ending
]]

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage:WaitForChild("KosanShared"):WaitForChild("Config"))
local remotes = ReplicatedStorage:WaitForChild("KosanRemotes")
local dialogueSync = remotes:WaitForChild("DialogueSync") :: RemoteEvent
local dialogueAction = remotes:WaitForChild("DialogueAction") :: RemoteEvent

local DOOR_TAG = "InteractDoor"
local DOOR_OPEN_DEG = 90
local TOGGLE_COOLDOWN = 0.25
local NPC_TAG = "TalkableNPC"

--------------------------------------------------------------------
-- PINTU INTERAKTIF (InteractDoor)
--------------------------------------------------------------------

local doorStates: { [Instance]: any } = {}

local function updatePrompt(prompt: ProximityPrompt, isOpen: boolean)
	prompt.ActionText = if isOpen then "Tutup" else "Buka"
end

local function applyDoorState(door: Instance, state: any, isOpen: boolean)
	local angle = if isOpen then math.rad(DOOR_OPEN_DEG * -state.hingeSign) else 0
	local pivot = CFrame.new(state.hinge) * CFrame.Angles(0, angle, 0) * CFrame.new(-state.hinge)
	for i, part in ipairs(state.moving) do
		part.CFrame = pivot * state.baseCFrames[i]
	end
	state.isOpen = isOpen
	door:SetAttribute("IsOpen", isOpen)
	state.leaf:SetAttribute("IsOpen", isOpen)
	for _, prompt in ipairs(state.prompts) do
		updatePrompt(prompt, isOpen)
	end
end

local function toggleDoor(door: Instance)
	local state = doorStates[door]
	if not state or state.busy then return end
	state.busy = true
	applyDoorState(door, state, not state.isOpen)
	task.delay(TOGGLE_COOLDOWN, function()
		state.busy = false
	end)
end

local function registerDoor(door: Instance)
	if doorStates[door] then return end
	local leaf = door:FindFirstChild("Leaf")
	if not leaf or not leaf:IsA("BasePart") then return end
	-- Semua BasePart anak pintu yang bukan kusen (Frame*) ikut berputar: Leaf, panel, plat, knob.
	local moving: { BasePart } = {}
	local baseCFrames: { CFrame } = {}
	local knobs: { BasePart } = {}
	for _, child in ipairs(door:GetChildren()) do
		if child:IsA("BasePart") and child.Name:sub(1, 5) ~= "Frame" then
			table.insert(moving, child)
			table.insert(baseCFrames, child.CFrame)
			if child.Name:sub(1, 4) == "Knob" and child ~= leaf then
				table.insert(knobs, child)
			end
		end
	end
	if #moving == 0 then return end
	-- Hitung sisi engsel dari posisi gagang relatif terhadap daun (ruang lokal daun, aman untuk pintu yang dirotasi).
	local hingeSign = -1
	if #knobs > 0 then
		local knobLocal = leaf.CFrame:PointToObjectSpace(knobs[1].Position)
		hingeSign = if knobLocal.X >= 0 then -1 else 1
	end
	local hinge = leaf.CFrame:PointToWorldSpace(Vector3.new(hingeSign * leaf.Size.X * 0.5, 0, 0))
	local prompts: { ProximityPrompt } = {}
	for _, d in ipairs(door:GetDescendants()) do
		if d:IsA("ProximityPrompt") then table.insert(prompts, d) end
	end
	local state = {
		leaf = leaf,
		moving = moving,
		baseCFrames = baseCFrames,
		hinge = hinge,
		hingeSign = hingeSign,
		prompts = prompts,
		isOpen = leaf:GetAttribute("IsOpen") == true,
		busy = false,
	}
	doorStates[door] = state
	for _, prompt in ipairs(prompts) do
		updatePrompt(prompt, state.isOpen)
		if not prompt:GetAttribute("KosanBound") then
			prompt:SetAttribute("KosanBound", true)
			prompt.Triggered:Connect(function()
				toggleDoor(door)
			end)
		end
	end
	applyDoorState(door, state, state.isOpen)
end

for _, inst in ipairs(CollectionService:GetTagged(DOOR_TAG)) do
	if inst:IsA("Model") then registerDoor(inst) end
end
CollectionService:GetInstanceAddedSignal(DOOR_TAG):Connect(function(inst)
	if inst:IsA("Model") then registerDoor(inst) end
end)

--------------------------------------------------------------------
-- DIALOG NPC (TalkableNPC)
--------------------------------------------------------------------

type DialogueSession = {
	npc: Model,
	cfg: any,
	nodeId: string,
	node: any,
	page: number,
	showingChoices: boolean,
	lastActionAt: number,
}

local sessions: { [Player]: DialogueSession } = {}
local talkCounts: { [Player]: { [string]: number } } = {}
local lastPromptAt: { [Player]: number } = {}
local npcBusy: { [Model]: Player } = {}
local registeredNPCs: { [Model]: boolean } = {}

local function getCharacterRoot(player: Player): BasePart?
	local char = player.Character
	if not char then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then return nil end
	local root = char:FindFirstChild("HumanoidRootPart")
	if root and root:IsA("BasePart") then return root end
	return nil
end

local function getNPCCfg(npc: Model): any?
	return Config.NPCs[npc.Name]
end

local function choiceLabels(node: any): { string }
	local labels: { string } = {}
	if node.Choices then
		for _, ch in ipairs(node.Choices) do
			table.insert(labels, tostring(ch.label))
		end
	end
	return labels
end

local function applyNodeState(session: DialogueSession)
	local node = session.node
	local npc = session.npc
	if not npc.Parent then return end
	npc:SetAttribute("ChatEmote", node.Emote or "nod")
	local prev = npc:GetAttribute("ChatEmoteSeq")
	local seq = (if typeof(prev) == "number" then prev else 0) + 1
	npc:SetAttribute("ChatEmoteSeq", seq)
end

local function sendNode(player: Player, session: DialogueSession, kind: string)
	local node = session.node
	local cfg = session.cfg
	local payload = {
		kind = kind,
		npc = session.npc.Name,
		speaker = cfg.Name,
		role = cfg.Role,
		accent = cfg.Accent,
		text = node.Text[session.page],
		pageIndex = session.page,
		pageCount = #node.Text,
		choices = if kind == "choices" then choiceLabels(node) else {},
	}
	dialogueSync:FireClient(player, payload)
end

local function pickStartNode(player: Player, npcName: string, cfg: any): string?
	local variants = cfg.StartVariants
	if variants and #variants > 0 then
		local counts = talkCounts[player]
		if not counts then
			counts = {}
			talkCounts[player] = counts
		end
		local n = counts[npcName] or 0
		local id = variants[(n % #variants) + 1]
		counts[npcName] = n + 1
		return id
	end
	return cfg.Start
end

local function closeSession(player: Player, silent: boolean?)
	local session = sessions[player]
	if not session then return end
	sessions[player] = nil
	local npc = session.npc
	if npcBusy[npc] == player then
		npcBusy[npc] = nil
		if npc.Parent then
			npc:SetAttribute("ChatUserId", nil)
			npc:SetAttribute("Chatting", nil)
		end
	end
	if not silent then
		dialogueSync:FireClient(player, { kind = "close" })
	end
end

local function startDialogue(player: Player, npc: Model)
	if sessions[player] then return end
	local cfg = getNPCCfg(npc)
	if not cfg then return end
	local now = os.clock()
	local lastAt = lastPromptAt[player]
	if lastAt and now - lastAt < 0.45 then return end
	lastPromptAt[player] = now
	-- Satu NPC hanya bisa diajak bicara satu pemain dalam satu waktu.
	local busy = npcBusy[npc]
	if busy and busy ~= player and sessions[busy] then return end
	if not npc:IsDescendantOf(workspace) then return end
	local root = getCharacterRoot(player)
	if not root then return end
	local head = npc:FindFirstChild("Head")
	if not head or not head:IsA("BasePart") then return end
	local maxDist = (Config.Dialogue.MaxDistance or 22) + 6
	if (root.Position - head.Position).Magnitude > maxDist then return end
	local startId = pickStartNode(player, npc.Name, cfg)
	local node = if startId then cfg.Nodes[startId] else nil
	if not node then return end
	local session: DialogueSession = {
		npc = npc,
		cfg = cfg,
		nodeId = startId,
		node = node,
		page = 1,
		showingChoices = false,
		lastActionAt = 0,
	}
	sessions[player] = session
	npcBusy[npc] = player
	npc:SetAttribute("ChatUserId", player.UserId)
	npc:SetAttribute("Chatting", true)
	applyNodeState(session)
	sendNode(player, session, "open")
end

local function advanceDialogue(player: Player)
	local session = sessions[player]
	if not session or session.showingChoices then return end
	local node = session.node
	if session.page < #node.Text then
		session.page += 1
		sendNode(player, session, "page")
		return
	end
	local choices = node.Choices
	if choices and #choices > 0 then
		session.showingChoices = true
		sendNode(player, session, "choices")
	else
		closeSession(player)
	end
end

local function chooseDialogue(player: Player, index: any)
	local session = sessions[player]
	if not session or not session.showingChoices then return end
	if typeof(index) ~= "number" or index % 1 ~= 0 then return end
	local node = session.node
	local choices = node.Choices or {}
	local choice = choices[index]
	if not choice then return end
	local nextId = choice.next
	if nextId == nil or nextId == false then
		closeSession(player)
		return
	end
	local nextNode = session.cfg.Nodes[nextId]
	if not nextNode then
		closeSession(player)
		return
	end
	session.nodeId = nextId
	session.node = nextNode
	session.page = 1
	session.showingChoices = false
	applyNodeState(session)
	sendNode(player, session, "node")
end

dialogueAction.OnServerEvent:Connect(function(player: Player, action: any, value: any)
	local session = sessions[player]
	if not session then return end
	local now = os.clock()
	if now - session.lastActionAt < 0.05 then return end
	session.lastActionAt = now
	if action == "advance" then
		advanceDialogue(player)
	elseif action == "choose" then
		chooseDialogue(player, value)
	elseif action == "close" then
		closeSession(player)
	end
end)

local function registerNPC(npc: Instance)
	if not npc:IsA("Model") then return end
	if registeredNPCs[npc] then return end
	local cfg = getNPCCfg(npc)
	if not cfg then return end
	local prompt = npc:FindFirstChild("NPCChatPrompt", true)
	if not prompt or not prompt:IsA("ProximityPrompt") then return end
	registeredNPCs[npc] = true
	if not prompt:GetAttribute("KosanBound") then
		prompt:SetAttribute("KosanBound", true)
		prompt.Triggered:Connect(function(player: Player)
			startDialogue(player, npc)
		end)
	end
end

for _, inst in ipairs(CollectionService:GetTagged(NPC_TAG)) do
	registerNPC(inst)
end
CollectionService:GetInstanceAddedSignal(NPC_TAG):Connect(registerNPC)

-- Jaga-jaga bila tag tidak tersimpan di place: pindai folder NPC di IllusionProps.
local function scanNPCFolder()
	local ip = workspace:FindFirstChild("IllusionProps")
	local folder = ip and ip:FindFirstChild("NPC")
	if folder then
		for _, m in ipairs(folder:GetChildren()) do
			if m:IsA("Model") then registerNPC(m) end
		end
	end
end
scanNPCFolder()
workspace.DescendantAdded:Connect(function(d)
	if d:IsA("Model") and d.Name:sub(1, 4) == "NPC_" and d:FindFirstChild("NPCChatPrompt", true) then
		registerNPC(d)
	end
end)

-- Validasi sesi berkala: tutup dialog bila pemain pergi/jauh/mati atau NPC lenyap (fase Horor).
task.spawn(function()
	while true do
		task.wait(0.4)
		for player, session in pairs(sessions) do
			if not player.Parent then
				closeSession(player, true)
			else
				local npc = session.npc
				local root = getCharacterRoot(player)
				local head = npc:FindFirstChild("Head")
				local maxDist = Config.Dialogue.MaxDistance or 22
				if not root or not head or not head:IsA("BasePart") or not npc:IsDescendantOf(workspace) or (root.Position - head.Position).Magnitude > maxDist then
					closeSession(player)
				end
			end
		end
	end
end)

Players.PlayerRemoving:Connect(function(player: Player)
	closeSession(player, true)
	talkCounts[player] = nil
	lastPromptAt[player] = nil
end)

