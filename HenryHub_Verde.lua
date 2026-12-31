--[[
	HENRY HUB  -  source completo
	Anti lag, visual, skins, extras, MODO ULTRA e skins da Medusa (dino, tubarao, foguete, caveira).
	Como usar: abra este arquivo, copie TUDO e execute no executor (ou salve na pasta workspace e use loadstring(readfile("HenryHub.lua"))()).
]]

local ok_, err_ = pcall(function()

-- ===== MENU DE KEY (VALIDAÇÃO LOCAL / DEMONSTRAÇÃO) =====
-- IMPORTANTE: sem um servidor externo, não é possível garantir bloqueio real
-- por dispositivo. O prazo de 24h fica salvo localmente e pode ser contornado
-- se os arquivos do executor forem apagados ou copiados.
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer

local KEY_INFO = {
	["8K4P-91XZ-73MQ-5R2A"] = {tipo = "perma"},
	["Q7N2-6V8C-41YT-9H3W"] = {tipo = "perma"},
	["5D9L-2X7P-84KA-1M6R"] = {tipo = "perma"},
	["Z3F8-72JW-9C4N-6P1T"] = {tipo = "perma"},
	["4R6Q-8M2V-15HX-93KD"] = {tipo = "perma"},
	["N9T5-3K7A-62PW-8X4C"] = {tipo = "perma"},
	["7H2M-94QZ-1V6R-83KF"] = {tipo = "perma"},
	["C5X1-8P9N-37DL-4W2J"] = {tipo = "perma"},
	["2V8K-6R4T-91MF-7Q3X"] = {tipo = "perma"},
	["M4J7-25CZ-8N1P-69HW"] = {tipo = "perma"},
	["6P2X-84KN-3R9W-1T7A"] = {tipo = "24h"},
	["Y8M4-1Q6V-93KD-5H2P"] = {tipo = "24h"},
	["3N7C-52RX-8J4W-9P1L"] = {tipo = "24h"},
	["T5K9-27HF-6M3Q-81VX"] = {tipo = "24h"},
	["9W1R-4D8P-72CJ-5N6K"] = {tipo = "24h"},
	["F2V6-83MT-1X9Q-4K7H"] = {tipo = "24h"},
	["4C8J-19NW-6P3R-72XZ"] = {tipo = "24h"},
	["R7H3-5K1M-94QX-2V8D"] = {tipo = "24h"},
	["1X6P-7N4C-28JW-9M5T"] = {tipo = "24h"},
	["K9Q2-63VF-8H1R-5D7W"] = {tipo = "24h"},
	["HENRY2027"] = {tipo = "perma"},
	["VICTORARROGANTE"] = {tipo = "perma"},
	["HENRYONTOP"] = {tipo = "perma"},
	["ARROGANTE"] = {tipo = "perma"},
	["LC"] = {tipo = "perma"},
	["VOID67"] = {tipo = "perma"},
	["TYCT-AK43-9W8R-7KK4"] = {tipo = "perma"},
	["KV78-PEM8-TENG-TBN2"] = {tipo = "perma"},
	["EWHX-G7PL-W4D8-ZHEQ"] = {tipo = "perma"},
	["AHPJ-AQAQ-8MAM-GRFR"] = {tipo = "perma"},
	["3UT8-M6TK-8WJQ-BM8F"] = {tipo = "perma"},
	["B5D6-UKV2-TWPT-S2JF"] = {tipo = "24h"},
	["6LU3-XYCW-VNXS-6XRK"] = {tipo = "24h"},
	["WS3A-JHZS-EUEH-4UAU"] = {tipo = "24h"},
	["ZZNE-3DDE-KLUX-S2DT"] = {tipo = "24h"},
	["5AE4-GG2G-CD8A-K6Y6"] = {tipo = "24h"},
}

local STATE_FILE = "henryhub_key_state.json"
local state = {}
if isfile and readfile then
	pcall(function()
		state = HttpService:JSONDecode(readfile(STATE_FILE))
	end)
end
if type(state) ~= "table" then state = {} end

local function salvarEstado()
	if writefile then
		pcall(function()
			writefile(STATE_FILE, HttpService:JSONEncode(state))
		end)
	end
end

local gui = Instance.new("ScreenGui")
gui.Name = "HenryHubKeyMenu"
gui.ResetOnSpawn = false
pcall(function() gui.Parent = (gethui and gethui()) or player:WaitForChild("PlayerGui") end)
if not gui.Parent then gui.Parent = player:WaitForChild("PlayerGui") end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 205)
frame.Position = UDim2.new(0.5, -160, 0.5, -102)
frame.BackgroundColor3 = Color3.fromRGB(20, 21, 29)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 35)
title.Position = UDim2.fromOffset(10, 8)
title.BackgroundTransparency = 1
title.Text = "HENRY HUB • KEY SYSTEM"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = frame

local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -30, 0, 40)
input.Position = UDim2.fromOffset(15, 58)
input.BackgroundColor3 = Color3.fromRGB(42, 44, 57)
input.TextColor3 = Color3.new(1, 1, 1)
input.PlaceholderText = "Digite sua key..."
input.PlaceholderColor3 = Color3.fromRGB(170, 170, 180)
input.Font = Enum.Font.Gotham
input.TextSize = 14
input.ClearTextOnFocus = false
input.Text = ""
input.Parent = frame
Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

local button = Instance.new("TextButton")
button.Size = UDim2.new(1, -30, 0, 38)
button.Position = UDim2.fromOffset(15, 108)
button.BackgroundColor3 = Color3.fromRGB(0, 160, 105)
button.Text = "ATIVAR"
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.GothamBold
button.TextSize = 14
button.Parent = frame
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 42)
status.Position = UDim2.fromOffset(12, 153)
status.BackgroundTransparency = 1
status.Text = "A key de 24h começa a contar na primeira ativação."
status.TextColor3 = Color3.fromRGB(190, 195, 210)
status.TextWrapped = true
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.Parent = frame

-- visual do menu de key
do
	local rgb = Color3.fromRGB
	frame.Size = UDim2.fromOffset(340, 236)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.BackgroundColor3 = rgb(9, 28, 15)
	frame.Active = true
	local borda = Instance.new("UIStroke", frame)
	borda.Color, borda.Thickness = rgb(20, 160, 75), 1.5
	title.Text = "HENRY HUB"
	title.Font, title.TextSize = Enum.Font.GothamBlack, 22
	title.Position = UDim2.fromOffset(10, 14)
	local sub = status:Clone()
	sub.Text = "A C E S S O   P O R   K E Y"
	sub.Size = UDim2.new(1, -20, 0, 16)
	sub.Position = UDim2.fromOffset(10, 48)
	sub.TextColor3 = rgb(110, 230, 150)
	sub.Parent = frame
	input.Position = UDim2.fromOffset(20, 78)
	input.Size = UDim2.new(1, -40, 0, 42)
	input.BackgroundColor3 = rgb(16, 48, 27)
	button.Position = UDim2.fromOffset(20, 132)
	button.Size = UDim2.new(1, -40, 0, 42)
	button.BackgroundColor3 = rgb(20, 160, 75)
	status.Position = UDim2.fromOffset(12, 184)
end

local liberado = false
local function validar()
	local key = string.upper((input.Text or ""):gsub("%s+", ""))
	local info = KEY_INFO[key]
	if not info then
		status.Text = "Key inválida."
		status.TextColor3 = Color3.fromRGB(255, 100, 100)
		return
	end

	-- key só de um nick: use {tipo = "perma", nick = "NomeDeUsuario"}
	if info.nick and string.lower(info.nick) ~= string.lower(player.Name) then
		status.Text = "Essa key é de outro nick."
		status.TextColor3 = Color3.fromRGB(255, 100, 100)
		return
	end

	if info.tipo == "24h" then
		local registro = state[key]
		if not registro then
			state[key] = {inicio = os.time()}
			salvarEstado()
			registro = state[key]
		end
		if os.time() - (tonumber(registro.inicio) or 0) >= 86400 then
			status.Text = "Essa key de 24h expirou."
			status.TextColor3 = Color3.fromRGB(255, 100, 100)
			return
		end
	end

	state.ativa = key
	salvarEstado()
	liberado = true
	gui:Destroy()
end

button.MouseButton1Click:Connect(validar)
input.FocusLost:Connect(function(enterPressed)
	if enterPressed then validar() end
end)

-- entra sozinho com a key salva
if not liberado and type(state.ativa) == "string" and KEY_INFO[state.ativa] then
	input.Text = state.ativa
	validar()
end

repeat task.wait() until liberado
-- ===== FIM DO MENU DE KEY =====

warn("[Henry Hub] iniciando...")

if getgenv then
	if getgenv().HubAntiLagFechar then pcall(getgenv().HubAntiLagFechar) end
end

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local AssetService = game:GetService("AssetService")
local InsertService = game:GetService("InsertService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local jogador = Players.LocalPlayer

local CINZA, VERDE = Color3.fromRGB(28, 62, 36), Color3.fromRGB(20, 160, 75)
local FUNDO = Color3.fromRGB(9, 28, 15)
local GELO = Color3.fromRGB(130, 205, 255)
local LARGURA, ALTURA = 300, 522
local CW = LARGURA - 28 -- largura útil dos botões
local ARQUIVO = "anti_lag_hub.json"
local META_FPS = 240
local FPS_AUTO = 35 -- abaixo disso por 3 segundos, o anti lag automático liga tudo
local DURACAO_CONGELA = 5 -- duração inicial configurável na aba Extras (1 a 60 segundos)
local FOV_ALVO = 100 -- campo de visão da opção "Campo de visão largo"
local ULTRA_SO_EU = false -- true = só o seu personagem fica branco no ULTRA; false = todos os jogadores
local TAMANHO_DETALHE = 1.5 -- peças menores que isso (em studs) são "detalhes pequenos"
local JOKER_IMAGEM = 0 -- opcional: ID de uma imagem sua para a intro. Com 0, usa o palhaço desenhado.

-- ===== KEYS (troque ou adicione as suas; maiúscula/minúscula tanto faz) =====
local KEYS = {"key-henrique00", "key-2027", "key-henry01", "key-coringa", "key-brainrot", "henry2027", "victorarrogante", "henryontop"}
local LEMBRAR_KEY = false -- true = salva a key válida e não pede de novo nas próximas vezes
local ARQ_KEY = "henry_hub_key.txt"
local LINK_KEY = "" -- opcional: link para a pessoa pegar a key (aparece um botão "Copiar link")

-- teclas do teclado (PC). Troque por outra Enum.KeyCode se quiser
local TECLAS = {
	esconder = Enum.KeyCode.RightShift, -- mostra/esconde o hub
	animacoes = Enum.KeyCode.K, -- executa as animações
	tudo = Enum.KeyCode.J, -- liga/desliga todo o anti lag
	ultra = Enum.KeyCode.U, -- liga/desliga o MODO ULTRA
}

local sombrasOriginais = Lighting.GlobalShadows
local neblinaOriginal = Lighting.FogEnd
local capAtual -- limite de FPS liberado pelo booster

local conexoes = {}
local function ligarSinal(sinal, fn)
	local c = sinal:Connect(fn)
	table.insert(conexoes, c)
	return c
end

-- ===== AJUDANTES =====
local function criar(classe, pai, props)
	local o = Instance.new(classe)
	for k, v in props do o[k] = v end
	o.Parent = pai
	return o
end

local function arredondar(o, r)
	criar("UICorner", o, {CornerRadius = UDim.new(0, r)})
end

local function texto(classe, pai, t, pos, tam)
	return criar(classe, pai, {Text = t, Position = pos, Size = tam, BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
		TextXAlignment = Enum.TextXAlignment.Left})
end

local function botao(pai, t, x, y, cor)
	local b = texto("TextButton", pai, t, UDim2.fromOffset(x, y), UDim2.fromOffset(CW, 34))
	b.BackgroundColor3, b.BackgroundTransparency = cor, 0
	if cor == VERDE then b:SetAttribute("HubAccent", true) end
	b.TextXAlignment = Enum.TextXAlignment.Center
	b.Font = Enum.Font.GothamBold
	arredondar(b, 9)
	criar("UIStroke", b, {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = Color3.fromRGB(70, 190, 115),
		Transparency = 0.6})
	local toque = criar("UIScale", b, {})
	b.MouseButton1Down:Connect(function() toque.Scale = 0.96 end)
	b.MouseButton1Up:Connect(function() toque.Scale = 1 end)
	b.MouseLeave:Connect(function() toque.Scale = 1 end)
	return b
end


local function fx(obj)
	obj:SetAttribute("HubFx", true)
	return obj
end

-- ===== SKINS (avatar / bundle / outfits) =====
local descOriginal, descAtual, outfitAtual
local pecas = {}
local popular = 1

local function humanoide()
	local c = jogador.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end

local OUTFITS = {
	{nome = "ALIEN", ids = {135296002070804, 97875527870836, 16072291686, 135610651695612}},
	{nome = "OUTFIT 1", ids = {15592661894, 5550364408, 6312623103, 117643913811336}},
	{nome = "OUTFIT 2", ids = {138754481686105, 83972993348410, 75902648004142, 346678359}},
	{nome = "OUTFIT 6 (Headless)", ids = {84919411340444, 18852198255, 9843097284, 123913269946783, 72864103625783}},
	{nome = "NEW SKIN", ids = {104705732583473, 1145116885, 9843097284, 15046427166, 128823533211252}},
}
local MODOS = {"Usuário", "Bundle", "Camisa", "Calça", "Chapéu", "Populares", "Outfits", "Taco", "Medusa"}
local DICAS = {"Nome de usuário", "ID do bundle", "ID da camisa", "ID da calça", "ID do chapéu", "", "", "", ""}
local POPULARES = {
	{nome = "Korblox Deathspeaker", id = 192},
	{nome = "Headless Horseman", id = 201},
	{nome = "Esqueleto", id = 51},
	{nome = "Zumbi", id = 41},
	{nome = "City Life Woman", id = 337},
	{nome = "Conta Roblox", usuario = "Roblox"},
	{nome = "Builderman", usuario = "builderman"},
	{nome = "Shedletsky", usuario = "Shedletsky"},
}

local aplicarOutfit, aplicarDescricao, obterDescricao

do
	local function objetos(id)
		local ok, o = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
		if ok and o and #o > 0 then return o end
		local ok2, m = pcall(function() return InsertService:LoadAsset(id) end)
		if ok2 and m then return {m} end
	end

	local function achar(char, nome)
		for _, o in char:GetDescendants() do
			if o:IsA("Attachment") and o.Name == nome and not o:FindFirstAncestorWhichIsA("Accessory") then
				return o
			end
		end
	end

	local function prender(acc, char, raiz)
		local handle = acc:FindFirstChild("Handle") or acc:FindFirstChildWhichIsA("BasePart", true)
		if not handle then return end
		for _, o in acc:GetDescendants() do
			if o:IsA("BasePart") then
				o.Anchored, o.CanCollide, o.CanTouch, o.CanQuery, o.Massless = false, false, false, false, true
			end
		end
		acc.Parent = char
		local alvo
		for _, c in handle:GetChildren() do
			if c:IsA("Attachment") then
				local t = achar(char, c.Name)
				if t and t.Parent:IsA("BasePart") then
					alvo = t.Parent
					handle.CFrame = t.WorldCFrame * c.CFrame:Inverse()
					break
				end
			end
		end
		if not alvo then
			alvo = char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso") or raiz
			handle.CFrame = raiz.CFrame
		end
		local w = Instance.new("WeldConstraint")
		w.Part0, w.Part1, w.Parent = alvo, handle, handle
		table.insert(pecas, acc)
	end

	local function removerOutfit()
		for _, p in pecas do pcall(p.Destroy, p) end
		table.clear(pecas)
	end

	function aplicarOutfit(char, idx)
		local hum = char:FindFirstChildOfClass("Humanoid")
		local raiz = char:FindFirstChild("HumanoidRootPart")
		if not (hum and raiz) then return false end
		if not descOriginal then descOriginal = hum:GetAppliedDescription() end
		removerOutfit()
		descAtual, outfitAtual = nil, idx
		for _, c in char:GetChildren() do
			if c:IsA("Accessory") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") then c:Destroy() end
		end
		local carregou = 0
		for _, id in OUTFITS[idx].ids do
			for _, obj in objetos(id) or {} do
				for _, d in obj:GetDescendants() do
					if d:IsA("Accessory") then
						prender(d, char, raiz)
						carregou += 1
					elseif d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic") then
						for _, e in char:GetChildren() do
							if e.ClassName == d.ClassName then e:Destroy() end
						end
						d.Parent = char
						table.insert(pecas, d)
						carregou += 1
					end
				end
				if obj:IsA("Accessory") then
					prender(obj, char, raiz)
					carregou += 1
				else
					obj:Destroy()
				end
			end
		end
		return carregou > 0
	end

	local function descDoBundle(n)
		if not n then return nil, "ID inválido" end
		local ok, info = pcall(function() return AssetService:GetBundleDetailsAsync(n) end)
		if not ok then return nil, "Bundle não encontrado" end
		for _, item in info.Items do
			if item.Type == "UserOutfit" then
				local ok2, desc = pcall(Players.GetHumanoidDescriptionFromOutfitId, Players, item.Id)
				if ok2 then return desc end
			end
		end
		return nil, "Esse bundle não tem avatar completo"
	end

	local function descDoUsuario(nome)
		local ok, id = pcall(Players.GetUserIdFromNameAsync, Players, nome)
		if not ok then return nil, "Usuário não encontrado" end
		local ok2, desc = pcall(Players.GetHumanoidDescriptionFromUserId, Players, id)
		if not ok2 then return nil, "Não consegui carregar o avatar" end
		return desc
	end

	function obterDescricao(modo, txt)
		local hum = humanoide()
		if not hum then return nil, "Sem personagem" end
		if modo == 6 then
			local p = POPULARES[popular]
			if p.usuario then return descDoUsuario(p.usuario) end
			return descDoBundle(p.id)
		end
		txt = txt:match("^%s*(.-)%s*$")
		if txt == "" then return nil, "Digite algo primeiro" end

		if modo == 1 then
			return descDoUsuario(txt)
		elseif modo == 2 then
			return descDoBundle(tonumber(txt))
		else
			local n = tonumber(txt)
			if not n then return nil, "ID inválido" end
			local desc = hum:GetAppliedDescription()
			if modo == 3 then desc.Shirt = n
			elseif modo == 4 then desc.Pants = n
			else desc.HatAccessory = (desc.HatAccessory ~= "" and desc.HatAccessory .. "," or "") .. n end
			return desc
		end
	end

	function aplicarDescricao(desc)
		local hum = humanoide()
		if not hum then return false, "Sem personagem" end
		if not descOriginal then descOriginal = hum:GetAppliedDescription() end
		removerOutfit()
		outfitAtual = nil
		local ok, erro = pcall(function() hum:ApplyDescription(desc) end)
		if ok then descAtual = desc end
		return ok, erro
	end
end

-- ===== SKINS DE ARMA (taco e medusa) =====
local escolhaArma = {taco = "padrao", medusa = "padrao"}
local invArma = {taco = false, medusa = false}
local aplicarTodas, observar, previaSkin

do
	-- nomes que o item pode ter no jogo (maiúscula ou minúscula tanto faz)
	local NOMES = {
		taco = {"bat", "taco", "basebol", "baseball"},
		medusa = {"medusa"},
	}
	local escondidos = setmetatable({}, {__mode = "k"})

	local function tipoArma(tool)
		local marcado = tool:GetAttribute("HubTipo")
		if marcado then return marcado end
		local n = tool.Name:lower()
		for tipo, lista in NOMES do
			for _, nome in lista do
				if n:find("%f[%a]" .. nome .. "%f[%A]") then return tipo end
			end
		end
	end

	local function limparArma(tool)
		local pasta = tool:FindFirstChild("HubSkinFolder")
		if pasta then pasta:Destroy() end
		local salvo = escondidos[tool]
		if salvo then
			for obj, v in salvo do
				if obj.Parent then obj.Transparency = v end
			end
			escondidos[tool] = nil
		end
		tool:SetAttribute("HubSkinSig", nil)
	end

	local function novaParte(pasta, handle, tam, cf, cor, material, bola)
		local p = Instance.new("Part")
		if bola then p.Shape = Enum.PartType.Ball end
		p.Size = tam
		p.Color = cor
		p.Material = material or Enum.Material.SmoothPlastic
		p.CanCollide, p.CanTouch, p.CanQuery, p.Massless = false, false, false, true
		p.CastShadow = false
		p:SetAttribute("HubSkin", true)
		local w = Instance.new("Weld")
		w.Part0, w.Part1, w.C0 = handle, p, cf
		w.Parent = p
		p.Parent = pasta
		return p
	end

	local function brilho(pai, cor, taxa)
		local pe = fx(Instance.new("ParticleEmitter"))
		pe.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		pe.Color = ColorSequence.new(cor)
		pe.LightEmission = 1
		pe.Rate = taxa
		pe.Lifetime = NumberRange.new(0.5, 1)
		pe.Speed = NumberRange.new(0.3, 1.5)
		pe.SpreadAngle = Vector2.new(180, 180)
		pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0)})
		pe.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1)})
		pe.Parent = pai
		local luz = fx(Instance.new("PointLight"))
		luz.Color, luz.Range, luz.Brightness = cor, 9, 2
		luz.Parent = pai
	end

	local function montarKatana(pasta, handle, tipo, inv)
		local s = handle.Size
		local L = math.clamp(math.max(s.X, s.Y, s.Z), 3.2, 6)
		local eixo, rot
		if s.X >= s.Y and s.X >= s.Z then
			eixo, rot = Vector3.xAxis, CFrame.Angles(0, 0, math.pi / 2)
		elseif s.Z >= s.Y then
			eixo, rot = Vector3.zAxis, CFrame.Angles(math.pi / 2, 0, 0)
		else
			eixo, rot = Vector3.yAxis, CFrame.new()
		end
		local sinal = inv and -1 or 1
		local function em(a) return CFrame.new(eixo * (a * L * sinal)) * rot end

		local escuro, ouro = Color3.fromRGB(22, 22, 28), Color3.fromRGB(212, 175, 55)
		novaParte(pasta, handle, Vector3.new(0.36, 0.22, 0.36), em(-0.5), ouro, Enum.Material.Metal)
		novaParte(pasta, handle, Vector3.new(0.28, 0.36 * L, 0.28), em(-0.32), escuro)
		novaParte(pasta, handle, Vector3.new(0.95, 0.12, 0.95), em(-0.14), ouro, Enum.Material.Metal)

		local fogo = tipo == "fogo"
		local cor = fogo and Color3.fromRGB(255, 95, 25) or Color3.fromRGB(150, 220, 255)
		local lamina = novaParte(pasta, handle, Vector3.new(0.1, 0.78 * L, 0.38), em(0.26), cor,
			fogo and Enum.Material.Neon or Enum.Material.Ice)

		if fogo then
			local f = fx(Instance.new("Fire"))
			f.Heat, f.Size = 9, 5
			f.Color, f.SecondaryColor = Color3.fromRGB(255, 140, 30), Color3.fromRGB(255, 40, 0)
			f.Parent = lamina
			local luz = fx(Instance.new("PointLight"))
			luz.Color, luz.Range, luz.Brightness = cor, 9, 2
			luz.Parent = lamina
		else
			lamina.Reflectance = 0.2
			brilho(lamina, Color3.fromRGB(190, 235, 255), 30)
		end
	end

	local function montarTaco(pasta, handle, estilo, inv)
		local s = handle.Size
		local L = math.clamp(math.max(s.X, s.Y, s.Z), 3, 5.5)
		local eixo, rot
		if s.X >= s.Y and s.X >= s.Z then
			eixo, rot = Vector3.xAxis, CFrame.Angles(0, 0, math.pi / 2)
		elseif s.Z >= s.Y then
			eixo, rot = Vector3.zAxis, CFrame.Angles(math.pi / 2, 0, 0)
		else
			eixo, rot = Vector3.yAxis, CFrame.new()
		end
		local sinal = inv and -1 or 1
		local function em(a) return CFrame.new(eixo * (a * L * sinal)) * rot end

		local E = {
			t_raio = {cor = Color3.fromRGB(255, 235, 90), mat = Enum.Material.Neon, fx = Color3.fromRGB(140, 210, 255)},
			t_ouro = {cor = Color3.fromRGB(235, 190, 50), mat = Enum.Material.Metal, fx = Color3.fromRGB(255, 225, 120), refl = 0.35},
			t_veneno = {cor = Color3.fromRGB(80, 255, 90), mat = Enum.Material.Neon, fx = Color3.fromRGB(150, 255, 120)},
			t_arco = {cor = Color3.fromRGB(255, 80, 80), mat = Enum.Material.Neon, fx = Color3.fromRGB(255, 255, 255)},
			t_lava = {cor = Color3.fromRGB(45, 30, 28), mat = Enum.Material.Basalt, fx = Color3.fromRGB(255, 120, 30)},
			t_cristal = {cor = Color3.fromRGB(125, 225, 255), mat = Enum.Material.Glass, fx = Color3.fromRGB(205, 245, 255), refl = 0.18},
			t_sombra = {cor = Color3.fromRGB(48, 35, 75), mat = Enum.Material.Neon, fx = Color3.fromRGB(170, 90, 255)},
			t_plasma = {cor = Color3.fromRGB(255, 70, 205), mat = Enum.Material.Neon, fx = Color3.fromRGB(80, 220, 255)},
			t_diamante = {cor = Color3.fromRGB(185, 245, 255), mat = Enum.Material.Glass, fx = Color3.fromRGB(255, 255, 255), refl = 0.3},
			t_galaxia = {cor = Color3.fromRGB(105, 55, 190), mat = Enum.Material.Neon, fx = Color3.fromRGB(255, 90, 220)},
			t_menta = {cor = Color3.fromRGB(80, 255, 190), mat = Enum.Material.Neon, fx = Color3.fromRGB(160, 255, 220)},
			t_rubi = {cor = Color3.fromRGB(190, 20, 55), mat = Enum.Material.Neon, fx = Color3.fromRGB(255, 90, 120)},
			t_obsidiana = {cor = Color3.fromRGB(35, 28, 55), mat = Enum.Material.Slate, fx = Color3.fromRGB(165, 100, 255)},
		}
		local e = E[estilo]
		if not e then return end

		local escuro = Color3.fromRGB(25, 22, 22)
		novaParte(pasta, handle, Vector3.new(0.3, 0.34 * L, 0.3), em(-0.33), escuro)
		novaParte(pasta, handle, Vector3.new(0.45, 0.45, 0.45), em(-0.52), escuro, Enum.Material.SmoothPlastic, true)
		novaParte(pasta, handle, Vector3.new(0.42, 0.2 * L, 0.42), em(-0.1), e.cor, e.mat)
		local corpo = novaParte(pasta, handle, Vector3.new(0.64, 0.55 * L, 0.64), em(0.2), e.cor, e.mat)
		novaParte(pasta, handle, Vector3.new(0.56, 0.56, 0.56), em(0.5), e.cor, e.mat, true)
		if e.refl then corpo.Reflectance = e.refl end

		local luz
		if estilo == "t_lava" then
			local f = fx(Instance.new("Fire"))
			f.Size, f.Heat = 4, 6
			f.Color, f.SecondaryColor = Color3.fromRGB(255, 140, 30), Color3.fromRGB(255, 40, 0)
			f.Parent = corpo
			luz = fx(Instance.new("PointLight"))
			luz.Color, luz.Range, luz.Brightness = e.fx, 8, 2
			luz.Parent = corpo
		else
			brilho(corpo, e.fx, 28)
			luz = corpo:FindFirstChildOfClass("PointLight")
		end

		-- animação das cores (raio pisca, arco-íris gira)
		if estilo == "t_raio" or estilo == "t_arco" then
			task.defer(function()
				local t = 0
				while pasta.Parent and corpo.Parent do
					t += 0.08
					local c
					if estilo == "t_arco" then
						c = Color3.fromHSV(t % 1, 1, 1)
					else
						c = math.random() < 0.5 and Color3.fromRGB(255, 235, 90) or Color3.fromRGB(140, 210, 255)
					end
					corpo.Color = c
					if luz then
						luz.Color = c
						if estilo == "t_raio" then luz.Brightness = 1.5 + math.random() * 2 end
					end
					task.wait(0.08)
				end
			end)
		end
	end

	-- ----- skins extras do taco -----
	-- modelos originais do catálogo do Roblox (se não carregar, usa a versão feita de peças)
	local MODELOS = {x_faca = 121946387, x_foice = 95951330, x_rubi = 409745306}
	local carregados = {}
	local function modeloOriginal(id)
		if carregados[id] == nil then
			local ok, peca = pcall(function()
				local raiz = game:GetObjects("rbxassetid://" .. id)[1]
				return raiz and raiz:FindFirstChild("Handle", true)
			end)
			carregados[id] = ok and peca or false
		end
		return carregados[id] and carregados[id]:Clone()
	end

	local function montarExtra(pasta, handle, estilo, inv)
		local s = handle.Size
		local L = math.clamp(math.max(s.X, s.Y, s.Z), 3.2, 5.5)
		local eixo, rot = Vector3.yAxis, CFrame.new()
		if s.X >= s.Y and s.X >= s.Z then
			eixo, rot = Vector3.xAxis, CFrame.Angles(0, 0, math.pi / 2)
		elseif s.Z > s.Y then
			eixo, rot = Vector3.zAxis, CFrame.Angles(math.pi / 2, 0, 0)
		end
		local sinal = inv and -1 or 1
		local original = MODELOS[estilo] and modeloOriginal(MODELOS[estilo])
		if original and original:IsA("BasePart") then
			for _, d in original:GetDescendants() do
				if not (d:IsA("SpecialMesh") or d:IsA("SurfaceAppearance") or d:IsA("Decal")) then d:Destroy() end
			end
			original.Anchored, original.CanCollide, original.Massless = false, false, true
			original:SetAttribute("HubSkin", true)
			local cf = inv and rot * CFrame.Angles(math.pi, 0, 0) or rot
			original.CFrame = handle.CFrame * cf
			local solda = Instance.new("Weld")
			solda.Part0, solda.Part1, solda.C0 = handle, original, cf
			solda.Parent = original
			original.Parent = pasta
			return
		end
		local function peca(a, x, tx, ty, tz, cor, mat, ang, bola)
			local cf = CFrame.new(eixo * (a * L * sinal)) * rot * CFrame.new(x, 0, 0) * CFrame.Angles(0, 0, ang or 0)
			return novaParte(pasta, handle, Vector3.new(tx, ty, tz), cf, cor, mat, bola)
		end
		local rgb = Color3.fromRGB
		local preto, metal, neon = rgb(20, 18, 20), Enum.Material.Metal, Enum.Material.Neon
		if estilo == "x_faca" then
			peca(-0.3, 0, 0.3, 0.3 * L, 0.24, preto)
			peca(-0.13, 0, 0.6, 0.12, 0.3, rgb(90, 90, 95), metal)
			peca(0.14, 0, 0.42, 0.46 * L, 0.1, rgb(75, 80, 85), metal)
			peca(0.38, -0.07, 0.3, 0.3, 0.1, rgb(75, 80, 85), metal, math.pi / 4)
		elseif estilo == "x_foice" then
			local osso, fogo = rgb(215, 195, 160), rgb(255, 90, 20)
			peca(0, 0, 0.22, L, 0.22, rgb(95, 65, 40), Enum.Material.Wood)
			for i = 0, 5 do peca(-0.4 + i * 0.13, 0, 0.34, 0.1, 0.34, osso) end
			local cranio = peca(0.47, 0, 0.7, 0.7, 0.7, osso, nil, 0, true)
			for i = 1, 5 do
				peca(0.47 - i * i * 0.008, i * 0.34, 0.42, 0.4 - i * 0.05, 0.1, fogo, neon, -i * 0.16)
			end
			brilho(cranio, fogo, 18)
		elseif estilo == "x_pixel" then
			local roxo, claro = rgb(120, 60, 210), rgb(185, 130, 255)
			peca(-0.4, 0, 0.24, 0.24 * L, 0.24, rgb(100, 65, 35))
			for i = -3, 3 do peca(-0.24 + math.abs(i) * 0.015, i * 0.22, 0.22, 0.22, 0.26, roxo) end
			for i = 0, 7 do
				peca(-0.15 + i * 0.08, 0, 0.44, 0.085 * L, 0.18, roxo)
				peca(-0.15 + i * 0.08, 0, 0.16, 0.085 * L, 0.2, claro, neon)
			end
			peca(0.49, 0, 0.22, 0.22, 0.18, claro, neon)
		elseif estilo == "x_machado" then
			peca(-0.05, 0, 0.22, 0.9 * L, 0.22, rgb(95, 60, 35), Enum.Material.Wood)
			for _, lado in {-1, 1} do
				peca(0.32, lado * 0.32, 0.45, 0.6, 0.14, rgb(150, 155, 165), metal)
				peca(0.32, lado * 0.58, 0.12, 0.95, 0.12, rgb(120, 255, 170), neon)
			end
		elseif estilo == "x_martelo" then
			peca(-0.08, 0, 0.24, 0.85 * L, 0.24, preto)
			local cabeca = peca(0.38, 0, 1.5, 0.75, 0.75, rgb(100, 105, 120), metal)
			for _, lado in {-1, 1} do peca(0.38, lado * 0.78, 0.12, 0.85, 0.85, rgb(90, 200, 255), neon) end
			brilho(cabeca, rgb(90, 200, 255), 12)
		elseif estilo == "x_tridente" then
			local ouro = rgb(230, 185, 60)
			peca(-0.12, 0, 0.2, 0.76 * L, 0.2, ouro, metal)
			peca(0.27, 0, 1.2, 0.16, 0.2, ouro, metal)
			for _, x in {-0.52, 0, 0.52} do
				peca(0.39, x, 0.15, 0.24 * L, 0.15, ouro, metal)
				peca(0.52, x, 0.24, 0.24, 0.12, rgb(120, 230, 255), neon, math.pi / 4)
			end
		elseif estilo == "x_neon" then
			local verde = rgb(60, 255, 130)
			peca(-0.37, 0, 0.26, 0.25 * L, 0.26, preto, metal)
			peca(-0.23, 0, 0.75, 0.14, 0.34, rgb(70, 75, 80), metal)
			local lamina = peca(0.15, 0, 0.24, 0.7 * L, 0.24, verde, neon)
			brilho(lamina, verde, 16)
		elseif estilo == "x_cristal" then
			local azul = rgb(90, 220, 255)
			local miolo = peca(0, 0, 0.8, 0.8, 0.8, azul, neon, math.pi / 4)
			for _, p in {{-0.55, 0.5}, {0.55, -0.5}, {0.5, 0.6}, {-0.5, -0.45}} do
				peca(p[2] * 0.15, p[1], 0.28, 0.8, 0.28, azul, Enum.Material.Glass, p[1])
			end
			brilho(miolo, azul, 14)
		elseif estilo == "x_abobora" then
			local laranja = rgb(245, 125, 20)
			peca(0, 0, 1.3, 1.3, 1.3, laranja, nil, 0, true)
			peca(0.19, 0, 0.22, 0.4, 0.22, rgb(60, 120, 40), Enum.Material.Wood, 0.2)
			for _, x in {-0.25, 0.25} do
				novaParte(pasta, handle, Vector3.new(0.24, 0.2, 0.1), CFrame.new(x, 0.15, -0.66), rgb(255, 235, 90), neon)
			end
			novaParte(pasta, handle, Vector3.new(0.65, 0.14, 0.1), CFrame.new(0, -0.25, -0.65), rgb(255, 235, 90), neon)
		elseif estilo == "x_planeta" then
			peca(0, 0, 1.1, 1.1, 1.1, rgb(130, 90, 220), nil, 0, true)
			for i = 0, 15 do
				local a = i * math.pi / 8
				novaParte(pasta, handle, Vector3.new(0.34, 0.07, 0.16),
					CFrame.Angles(0.35, 0, 0) * CFrame.Angles(0, a, 0) * CFrame.new(0, 0, -0.9), rgb(255, 210, 120), neon)
			end
		elseif estilo == "x_rubi" then
			local rubi, escuro = rgb(200, 15, 30), rgb(80, 5, 15)
			peca(-0.38, 0, 0.24, 0.26 * L, 0.24, preto)
			peca(-0.52, 0, 0.4, 0.4, 0.4, rubi, neon, 0, true)
			for _, lado in {-1, 1} do
				peca(-0.21, lado * 0.38, 0.7, 0.16, 0.24, escuro, metal, lado * 0.5)
				for i = 0, 2 do
					peca(-0.04 + i * 0.16, lado * 0.27, 0.3, 0.14, 0.12, rubi, Enum.Material.Glass, lado * 0.7)
				end
			end
			local lamina = peca(0.13, 0, 0.38, 0.6 * L, 0.14, rubi, Enum.Material.Glass)
			peca(0.13, 0, 0.08, 0.6 * L, 0.18, rgb(255, 60, 60), neon)
			peca(0.43, 0, 0.27, 0.27, 0.14, rubi, neon, math.pi / 4)
			brilho(lamina, rubi, 14)
		end
	end

	-- ----- skins da MEDUSA -----
	local function tamanhoMedusa(handle)
		local s = handle.Size
		return math.clamp(math.max(s.X, s.Y, s.Z), 1.5, 3.0)
	end

	local function montarBomba(pasta, handle)
		local S = tamanhoMedusa(handle)
		local corpo = novaParte(pasta, handle, Vector3.new(S, S, S), CFrame.new(),
			Color3.fromRGB(28, 28, 32), Enum.Material.Metal, true)
		corpo.Reflectance = 0.1
		novaParte(pasta, handle, Vector3.new(S * 0.3, S * 0.2, S * 0.3), CFrame.new(0, S * 0.52, 0),
			Color3.fromRGB(110, 110, 120), Enum.Material.Metal)
		novaParte(pasta, handle, Vector3.new(S * 0.1, S * 0.38, S * 0.1),
			CFrame.new(0, S * 0.78, 0) * CFrame.Angles(0, 0, math.rad(12)), Color3.fromRGB(160, 115, 60))
		local fa = novaParte(pasta, handle, Vector3.new(S * 0.2, S * 0.2, S * 0.2), CFrame.new(-S * 0.04, S * 1.0, 0),
			Color3.fromRGB(255, 170, 40), Enum.Material.Neon, true)
		brilho(fa, Color3.fromRGB(255, 170, 40), 45)
	end

	local function montarArma(pasta, handle, inv)
		local f = inv and -1 or 1
		local metal, preto = Color3.fromRGB(55, 55, 62), Color3.fromRGB(18, 18, 20)
		novaParte(pasta, handle, Vector3.new(0.34, 0.42, 1.7), CFrame.new(0, 0.2, -0.2 * f), metal, Enum.Material.Metal)
		novaParte(pasta, handle, Vector3.new(0.2, 0.2, 0.5), CFrame.new(0, 0.22, -1.2 * f), preto, Enum.Material.Metal)
		novaParte(pasta, handle, Vector3.new(0.3, 0.9, 0.42),
			CFrame.new(0, -0.5, 0.4 * f) * CFrame.Angles(math.rad(-12) * f, 0, 0), preto)
		novaParte(pasta, handle, Vector3.new(0.08, 0.3, 0.12), CFrame.new(0, -0.1, 0.05 * f), preto)
		novaParte(pasta, handle, Vector3.new(0.08, 0.12, 0.08), CFrame.new(0, 0.46, -0.95 * f),
			Color3.fromRGB(255, 60, 60), Enum.Material.Neon)
	end

	local function montarDino(pasta, handle, inv)
		local S = tamanhoMedusa(handle)
		local f = inv and -1 or 1
		local verde, claro = Color3.fromRGB(70, 185, 80), Color3.fromRGB(190, 232, 140)
		local laranja, branco, preto = Color3.fromRGB(255, 140, 40), Color3.fromRGB(250, 250, 250), Color3.fromRGB(20, 20, 24)

		-- corpo e barriga
		novaParte(pasta, handle, Vector3.new(S, S, S), CFrame.new(), verde, nil, true)
		novaParte(pasta, handle, Vector3.new(S * 0.7, S * 0.7, S * 0.7), CFrame.new(0, -S * 0.12, -S * 0.28 * f), claro, nil, true)
		-- cabeça e focinho
		novaParte(pasta, handle, Vector3.new(S * 0.62, S * 0.5, S * 0.6), CFrame.new(0, S * 0.55, -S * 0.3 * f), verde)
		novaParte(pasta, handle, Vector3.new(S * 0.42, S * 0.28, S * 0.5), CFrame.new(0, S * 0.5, -S * 0.72 * f), verde)
		for _, x in {-1, 1} do
			novaParte(pasta, handle, Vector3.new(S * 0.05, S * 0.05, S * 0.05), CFrame.new(x * S * 0.1, S * 0.58, -S * 0.97 * f), preto)
			-- olhos
			novaParte(pasta, handle, Vector3.new(S * 0.18, S * 0.18, S * 0.18), CFrame.new(x * S * 0.2, S * 0.72, -S * 0.5 * f), branco, nil, true)
			novaParte(pasta, handle, Vector3.new(S * 0.09, S * 0.09, S * 0.09), CFrame.new(x * S * 0.2, S * 0.72, -S * 0.58 * f), preto, nil, true)
		end
		-- dentes
		for i = -1, 1 do
			novaParte(pasta, handle, Vector3.new(S * 0.06, S * 0.1, S * 0.06), CFrame.new(i * S * 0.13, S * 0.34, -S * 0.9 * f), branco)
		end
		-- espinhos laranja nas costas
		for i = 0, 3 do
			novaParte(pasta, handle, Vector3.new(S * 0.12, S * 0.2, S * 0.12),
				CFrame.new(0, S * (0.5 - i * 0.12), S * (0.1 + i * 0.2) * f) * CFrame.Angles(math.rad(45), 0, 0), laranja)
		end
		-- rabo e bracinhos
		novaParte(pasta, handle, Vector3.new(S * 0.28, S * 0.28, S * 0.7), CFrame.new(0, -S * 0.05, S * 0.75 * f), verde)
		novaParte(pasta, handle, Vector3.new(S * 0.16, S * 0.16, S * 0.34), CFrame.new(0, -S * 0.1, S * 1.15 * f), verde)
		for _, x in {-1, 1} do
			novaParte(pasta, handle, Vector3.new(S * 0.12, S * 0.12, S * 0.3), CFrame.new(x * S * 0.48, -S * 0.05, -S * 0.35 * f), verde)
		end
	end

	local function montarTubarao(pasta, handle, inv)
		local S = tamanhoMedusa(handle)
		local f = inv and -1 or 1
		local cinza, branco, preto = Color3.fromRGB(105, 122, 145), Color3.fromRGB(240, 244, 250), Color3.fromRGB(18, 18, 22)

		novaParte(pasta, handle, Vector3.new(S, S, S), CFrame.new(), cinza, nil, true)
		novaParte(pasta, handle, Vector3.new(S * 0.85, S * 0.85, S * 0.85), CFrame.new(0, -S * 0.22, -S * 0.1 * f), branco, nil, true)
		-- nadadeira das costas e cauda
		novaParte(pasta, handle, Vector3.new(S * 0.1, S * 0.5, S * 0.4),
			CFrame.new(0, S * 0.55, S * 0.05 * f) * CFrame.Angles(math.rad(-20) * f, 0, 0), cinza)
		novaParte(pasta, handle, Vector3.new(S * 0.1, S * 0.6, S * 0.3),
			CFrame.new(0, S * 0.15, S * 0.62 * f) * CFrame.Angles(math.rad(30) * f, 0, 0), cinza)
		for _, x in {-1, 1} do
			novaParte(pasta, handle, Vector3.new(S * 0.4, S * 0.08, S * 0.25),
				CFrame.new(x * S * 0.5, -S * 0.1, -S * 0.05 * f) * CFrame.Angles(0, 0, math.rad(x * 25)), cinza)
			-- olhos
			novaParte(pasta, handle, Vector3.new(S * 0.11, S * 0.11, S * 0.11), CFrame.new(x * S * 0.32, S * 0.12, -S * 0.4 * f), preto, nil, true)
		end
		-- boca com dentes
		novaParte(pasta, handle, Vector3.new(S * 0.62, S * 0.07, S * 0.14), CFrame.new(0, -S * 0.1, -S * 0.46 * f), preto)
		for i = -2, 2 do
			novaParte(pasta, handle, Vector3.new(S * 0.05, S * 0.09, S * 0.05), CFrame.new(i * S * 0.12, -S * 0.05, -S * 0.5 * f), branco)
		end
	end

	local function montarFoguete(pasta, handle, inv)
		local S = tamanhoMedusa(handle)
		local f = inv and -1 or 1
		local branco, vermelho = Color3.fromRGB(245, 245, 250), Color3.fromRGB(225, 45, 50)

		novaParte(pasta, handle, Vector3.new(S * 0.5, S * 1.2, S * 0.5), CFrame.new(), branco, Enum.Material.Metal)
		novaParte(pasta, handle, Vector3.new(S * 0.52, S * 0.14, S * 0.52), CFrame.new(0, -S * 0.25, 0), vermelho)
		novaParte(pasta, handle, Vector3.new(S * 0.5, S * 0.5, S * 0.5), CFrame.new(0, S * 0.7, 0), vermelho, nil, true)
		-- janela
		novaParte(pasta, handle, Vector3.new(S * 0.22, S * 0.22, S * 0.22), CFrame.new(0, S * 0.2, -S * 0.22 * f),
			Color3.fromRGB(120, 200, 255), Enum.Material.Neon, true)
		-- aletas
		for _, x in {-1, 1} do
			novaParte(pasta, handle, Vector3.new(S * 0.06, S * 0.4, S * 0.3), CFrame.new(x * S * 0.34, -S * 0.5, 0), vermelho)
			novaParte(pasta, handle, Vector3.new(S * 0.3, S * 0.4, S * 0.06), CFrame.new(0, -S * 0.5, x * S * 0.34), vermelho)
		end
		-- chama
		local chama = novaParte(pasta, handle, Vector3.new(S * 0.35, S * 0.35, S * 0.35), CFrame.new(0, -S * 0.8, 0),
			Color3.fromRGB(255, 150, 40), Enum.Material.Neon, true)
		local fogo = fx(Instance.new("Fire"))
		fogo.Size, fogo.Heat = 6, 10
		fogo.Color, fogo.SecondaryColor = Color3.fromRGB(255, 170, 40), Color3.fromRGB(255, 60, 20)
		fogo.Parent = chama
	end

	local function montarCaveira(pasta, handle, inv)
		local S = tamanhoMedusa(handle)
		local f = inv and -1 or 1
		local osso, preto = Color3.fromRGB(236, 231, 214), Color3.fromRGB(14, 14, 18)

		novaParte(pasta, handle, Vector3.new(S, S, S), CFrame.new(0, S * 0.05, 0), osso, nil, true)
		-- mandíbula e dentes
		novaParte(pasta, handle, Vector3.new(S * 0.5, S * 0.26, S * 0.46), CFrame.new(0, -S * 0.42, -S * 0.1 * f), osso)
		for i = -2, 2 do
			novaParte(pasta, handle, Vector3.new(S * 0.03, S * 0.2, S * 0.03), CFrame.new(i * S * 0.1, -S * 0.42, -S * 0.34 * f), preto)
		end
		-- olhos (com brilho vermelho) e nariz
		for _, x in {-1, 1} do
			novaParte(pasta, handle, Vector3.new(S * 0.28, S * 0.28, S * 0.28), CFrame.new(x * S * 0.22, S * 0.1, -S * 0.4 * f), preto, nil, true)
			local brasa = novaParte(pasta, handle, Vector3.new(S * 0.1, S * 0.1, S * 0.1),
				CFrame.new(x * S * 0.22, S * 0.1, -S * 0.5 * f), Color3.fromRGB(255, 40, 40), Enum.Material.Neon, true)
			if x == 1 then brilho(brasa, Color3.fromRGB(255, 60, 60), 10) end
		end
		novaParte(pasta, handle, Vector3.new(S * 0.1, S * 0.14, S * 0.06), CFrame.new(0, -S * 0.1, -S * 0.5 * f), preto)
	end

	function previaSkin(tipo, valor, pasta, handle)
		if valor == "padrao" then return end
		if valor == "fogo" or valor == "gelo" then montarKatana(pasta, handle, valor, false)
		elseif valor:sub(1, 2) == "x_" then montarExtra(pasta, handle, valor, false)
		elseif valor:sub(1, 2) == "t_" then montarTaco(pasta, handle, valor, false)
		else
			local f = ({dino = montarDino, dragao = montarDino, alien = montarDino, tubarao = montarTubarao,
				megalodon = montarTubarao, foguete = montarFoguete, magma = montarFoguete,
				caveira = montarCaveira, fantasma = montarCaveira, bomba = montarBomba, arma = montarArma})[valor]
			if f then f(pasta, handle, false) end
		end
		-- no ViewportFrame as soldas não se movem sozinhas
		for _, w in pasta:GetDescendants() do
			if w:IsA("Weld") and w.Part0 and w.Part1 then w.Part1.CFrame = w.Part0.CFrame * w.C0 * w.C1:Inverse() end
		end
	end

	local function aplicarArma(tool)
		local tipo = tipoArma(tool)
		if not tipo then return false end
		local escolha = escolhaArma[tipo]
		local assinatura = tipo .. ":" .. escolha .. ":" .. tostring(invArma[tipo])
		if escolha ~= "padrao" and tool:GetAttribute("HubSkinSig") == assinatura and tool:FindFirstChild("HubSkinFolder") then
			return true
		end
		limparArma(tool)
		if escolha == "padrao" then return true end

		local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart", true)
		if not handle then return true end

		-- esconde o visual original (só na sua tela)
		local salvo = {}
		for _, d in tool:GetDescendants() do
			if (d:IsA("BasePart") and not d:GetAttribute("HubSkin")) or d:IsA("Decal") or d:IsA("Texture") then
				salvo[d] = d.Transparency
				d.Transparency = 1
			end
		end
		escondidos[tool] = salvo

		local pasta = Instance.new("Folder")
		pasta.Name = "HubSkinFolder"
		local inv = invArma[tipo]
		if escolha == "fogo" or escolha == "gelo" then
			montarKatana(pasta, handle, escolha, inv)
		elseif escolha:sub(1, 2) == "x_" then
			montarExtra(pasta, handle, escolha, inv)
		elseif escolha:sub(1, 2) == "t_" then
			montarTaco(pasta, handle, escolha, inv)
		elseif escolha == "bomba" then
			montarBomba(pasta, handle)
		elseif escolha == "arma" then
			montarArma(pasta, handle, inv)
		elseif escolha == "dino" then
			montarDino(pasta, handle, inv)
		elseif escolha == "tubarao" then
			montarTubarao(pasta, handle, inv)
		elseif escolha == "foguete" then
			montarFoguete(pasta, handle, inv)
		elseif escolha == "caveira" then
			montarCaveira(pasta, handle, inv)
		elseif escolha == "dragao" then
			montarDino(pasta, handle, inv)
		elseif escolha == "megalodon" then
			montarTubarao(pasta, handle, inv)
		elseif escolha == "alien" then
			montarDino(pasta, handle, inv)
		elseif escolha == "fantasma" then
			montarCaveira(pasta, handle, inv)
		elseif escolha == "magma" then
			montarFoguete(pasta, handle, inv)
		end

		-- acabamento extra das skins da Medusa: detalhes metálicos, olhos luminosos
		-- e partículas leves para deixar os modelos mais definidos.
		if tipo == "medusa" and escolha ~= "padrao" then
			local S = tamanhoMedusa(handle)
			local acento = ({
				dino = Color3.fromRGB(255, 145, 45), tubarao = Color3.fromRGB(95, 205, 255),
				foguete = Color3.fromRGB(255, 95, 65), caveira = Color3.fromRGB(255, 55, 75),
				bomba = Color3.fromRGB(255, 185, 55), arma = Color3.fromRGB(255, 70, 70),
				dragao = Color3.fromRGB(255, 95, 35), megalodon = Color3.fromRGB(70, 180, 255),
				alien = Color3.fromRGB(90, 255, 125), fantasma = Color3.fromRGB(180, 225, 255),
				magma = Color3.fromRGB(255, 90, 25),
			})[escolha] or Color3.fromRGB(120, 220, 255)
			for lado = -1, 1, 2 do
				novaParte(pasta, handle, Vector3.new(S * 0.16, S * 0.16, S * 0.16),
					CFrame.new(lado * S * 0.43, S * 0.28, -S * 0.38), acento, Enum.Material.Neon, true)
			end
			local detalhe = novaParte(pasta, handle, Vector3.new(S * 0.12, S * 0.12, S * 0.12),
				CFrame.new(0, S * 0.62, 0), acento, Enum.Material.Neon, true)
			brilho(detalhe, acento, 8)
		end
		pasta.Parent = tool
		tool:SetAttribute("HubSkinSig", assinatura)
		return true
	end

	-- aplica em tudo que estiver na mochila ou na mão; devolve quantos itens do tipo achou
	function aplicarTodas(tipo)
		local achou = 0
		local locais = {}
		local mochila = jogador:FindFirstChild("Backpack")
		if mochila then table.insert(locais, mochila) end
		if jogador.Character then table.insert(locais, jogador.Character) end
		for _, c in locais do
			for _, t in c:GetChildren() do
				if t:IsA("Tool") then
					aplicarArma(t)
					if tipo and tipoArma(t) == tipo then achou += 1 end
				end
			end
		end
		return achou
	end

	function observar(c)
		if not c then return end
		ligarSinal(c.ChildAdded, function(t)
			if t:IsA("Tool") then
				task.spawn(function()
					t:WaitForChild("Handle", 2)
					aplicarArma(t)
				end)
			end
		end)
	end
end
observar(jogador:FindFirstChild("Backpack"))
observar(jogador.Character)

-- ===== RASTRO AMARELO =====
local ligadoRastro = false

local function rastro(ligar)
	local char = jogador.Character
	local raiz = char and char:FindFirstChild("HumanoidRootPart")
	if not raiz then return end
	for _, nome in {"RastroHub", "RastroHubBrilho", "RastroTopo", "RastroBase"} do
		local antigo = raiz:FindFirstChild(nome)
		if antigo then antigo:Destroy() end
	end
	if not ligar then return end

	local a0 = Instance.new("Attachment")
	a0.Name, a0.Position, a0.Parent = "RastroTopo", Vector3.new(0, 1, 0), raiz
	local a1 = Instance.new("Attachment")
	a1.Name, a1.Position, a1.Parent = "RastroBase", Vector3.new(0, -1, 0), raiz

	local t = Instance.new("Trail")
	t.Name = "RastroHub"
	t.Attachment0, t.Attachment1 = a0, a1
	t.Color = ColorSequence.new(Color3.fromRGB(255, 221, 0))
	t.Transparency = NumberSequence.new(0.1, 1)
	t.Lifetime = 0.7
	t.LightEmission = 1
	t.FaceCamera = true
	t.Parent = raiz

	local p = Instance.new("ParticleEmitter")
	p.Name = "RastroHubBrilho"
	p.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	p.Color = ColorSequence.new(Color3.fromRGB(255, 221, 0))
	p.LightEmission = 1
	p.Rate = 35
	p.Lifetime = NumberRange.new(0.6, 1)
	p.Speed = NumberRange.new(0.5, 1.5)
	p.SpreadAngle = Vector2.new(180, 180)
	p.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0)})
	p.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1)})
	p.Parent = raiz
	p:Emit(40) -- explosão amarela ao entrar
end

-- ===== HITBOX VISUAL =====
-- Só desenha caixas na SUA tela. Não muda a hitbox real e não aparece através de paredes.
local ligadoHitbox = false
local hitboxTodos

do
	local hitboxes = setmetatable({}, {__mode = "k"})

	local function hitboxChar(char, ligar)
		for _, nome in {"HumanoidRootPart", "Head"} do
			local p = char:FindFirstChild(nome)
			if p then
				local a = hitboxes[p]
				if ligar and not a then
					a = Instance.new("BoxHandleAdornment")
					a.Name = "HubHitbox"
					a.Adornee = p
					a.Size = p.Size
					a.Color3 = (char == jogador.Character) and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(255, 70, 70)
					a.Transparency = 0.6
					a.AlwaysOnTop = false
					a.ZIndex = 1
					a.Parent = p
					hitboxes[p] = a
				elseif not ligar and a then
					a:Destroy()
					hitboxes[p] = nil
				end
			end
		end
	end

	function hitboxTodos(ligar)
		for _, pl in Players:GetPlayers() do
			if pl.Character then hitboxChar(pl.Character, ligar) end
		end
	end

	local function vigiar(pl)
		ligarSinal(pl.CharacterAdded, function(c)
			task.wait(0.5)
			if ligadoHitbox then hitboxChar(c, true) end
		end)
	end
	for _, pl in Players:GetPlayers() do vigiar(pl) end
	ligarSinal(Players.PlayerAdded, vigiar)
end

-- ===== GRÁFICOS (massinha, terreno, blocos, filtros e mínimos) =====
local massinha, terreno, blocosLuz, visual, graficosMinimos

do
	local luzOrig, massinhaFx, terrenoOrig

	function massinha(ligar)
		if ligar then
			if not luzOrig then
				luzOrig = {
					Brightness = Lighting.Brightness,
					Ambient = Lighting.Ambient,
					OutdoorAmbient = Lighting.OutdoorAmbient,
					EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
					EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
				}
			end
			Lighting.Brightness = 2.2
			Lighting.Ambient = Color3.fromRGB(165, 150, 140)
			Lighting.OutdoorAmbient = Color3.fromRGB(165, 150, 140)
			pcall(function()
				Lighting.EnvironmentSpecularScale = 0
				Lighting.EnvironmentDiffuseScale = 0.6
			end)
			if not massinhaFx then
				massinhaFx = Instance.new("ColorCorrectionEffect")
				massinhaFx.Name = "HubMassinha"
				massinhaFx:SetAttribute("HubFx", true)
				massinhaFx.Saturation = 0.3
				massinhaFx.Contrast = 0.08
				massinhaFx.Brightness = 0.02
				massinhaFx.TintColor = Color3.fromRGB(255, 244, 232)
				massinhaFx.Parent = Lighting
			end
		else
			if luzOrig then
				for k, v in luzOrig do pcall(function() Lighting[k] = v end) end
				luzOrig = nil
			end
			if massinhaFx then massinhaFx:Destroy() massinhaFx = nil end
		end
	end

	function terreno(ligar)
		local t = workspace.Terrain
		if ligar then
			if not terrenoOrig then
				terrenoOrig = {}
				for _, k in {"WaterWaveSize", "WaterWaveSpeed", "WaterReflectance", "WaterTransparency", "Decoration"} do
					local ok, v = pcall(function() return t[k] end)
					if ok then terrenoOrig[k] = v end
				end
			end
			pcall(function()
				t.WaterWaveSize = 0
				t.WaterWaveSpeed = 0
				t.WaterReflectance = 0
				t.WaterTransparency = 0.9
			end)
			pcall(function() t.Decoration = false end)
		elseif terrenoOrig then
			for k, v in terrenoOrig do pcall(function() t[k] = v end) end
			terrenoOrig = nil
		end
	end

	-- gráfico blocos (cores chapadas, luz fria)
	local blocosOrig, blocosFx

	function blocosLuz(ligar)
		if ligar then
			if not blocosOrig then
				blocosOrig = {
					Brightness = Lighting.Brightness,
					Ambient = Lighting.Ambient,
					OutdoorAmbient = Lighting.OutdoorAmbient,
					ColorShift_Top = Lighting.ColorShift_Top,
					ColorShift_Bottom = Lighting.ColorShift_Bottom,
					EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
					EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
				}
			end
			Lighting.Brightness = 1.6
			Lighting.Ambient = Color3.fromRGB(105, 112, 128)
			Lighting.OutdoorAmbient = Color3.fromRGB(105, 112, 128)
			Lighting.ColorShift_Top = Color3.new(0, 0, 0)
			Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
			pcall(function()
				Lighting.EnvironmentSpecularScale = 0
				Lighting.EnvironmentDiffuseScale = 0
			end)
			if not blocosFx then
				blocosFx = Instance.new("ColorCorrectionEffect")
				blocosFx.Name = "HubBlocos"
				blocosFx:SetAttribute("HubFx", true)
				blocosFx.Saturation = -0.08
				blocosFx.Contrast = 0.12
				blocosFx.Brightness = -0.03
				blocosFx.TintColor = Color3.fromRGB(222, 232, 248)
				blocosFx.Parent = Lighting
			end
		else
			if blocosOrig then
				for k, v in blocosOrig do
					pcall(function() Lighting[k] = v end)
				end
				blocosOrig = nil
			end
			if blocosFx then blocosFx:Destroy() blocosFx = nil end
		end
	end

	-- filtros de cor e câmera
	local visuais = {}
	local fovOrig, fovConn

	local ESTILOS = {
		["Gráfico anime"] = {0.04, 0.2, 0.55, Color3.fromRGB(255, 250, 245), 0.5},
		["Gráfico cinema"] = {-0.03, 0.25, -0.15, Color3.fromRGB(255, 235, 215), 0.3},
		["Gráfico pôr do sol"] = {0, 0.12, 0.2, Color3.fromRGB(255, 190, 140), 0.6},
		["Gráfico inverno"] = {0.03, 0.1, -0.25, Color3.fromRGB(200, 225, 255), 0.35},
		["Gráfico cyberpunk"] = {-0.04, 0.3, 0.4, Color3.fromRGB(220, 170, 255), 1.0},
		["Gráfico retrô"] = {0, 0.1, -0.55, Color3.fromRGB(255, 220, 170), 0},
		["Gráfico sonho"] = {0.06, -0.05, 0.15, Color3.fromRGB(255, 220, 245), 1.2},
		["Gráfico HDR"] = {0, 0.35, 0.25, Color3.fromRGB(255, 255, 255), 0.45},
		["Gráfico terror"] = {-0.15, 0.35, -0.6, Color3.fromRGB(215, 230, 215), 0},
	}

	function visual(tipo, ligar)
		if tipo == "fov" then
			local cam = workspace.CurrentCamera
			if ligar then
				if cam then fovOrig = fovOrig or cam.FieldOfView end
				if fovConn then fovConn:Disconnect() end
				fovConn = RunService.RenderStepped:Connect(function()
					local c = workspace.CurrentCamera
					if c then c.FieldOfView = FOV_ALVO end
				end)
			else
				if fovConn then fovConn:Disconnect() fovConn = nil end
				if fovOrig and cam then cam.FieldOfView = fovOrig end
				fovOrig = nil
			end
			return
		end

		for _, o in visuais[tipo] or {} do pcall(o.Destroy, o) end
		visuais[tipo] = nil
		if not ligar then return end

		local lista = {}
		local function novo(classe, props)
			local o = fx(Instance.new(classe))
			for k, v in props do o[k] = v end
			o.Parent = Lighting
			table.insert(lista, o)
		end
		local e = ESTILOS[tipo]
		if e then
			novo("ColorCorrectionEffect", {Name = "HubEstilo", Brightness = e[1], Contrast = e[2],
				Saturation = e[3], TintColor = e[4]})
			if e[5] > 0 then
				novo("BloomEffect", {Name = "HubEstiloBloom", Intensity = e[5], Size = 24, Threshold = 0.95})
			end
		elseif tipo == "vivas" then
			novo("ColorCorrectionEffect", {Name = "HubVivas", Saturation = 0.45, Contrast = 0.1})
		elseif tipo == "noturno" then
			novo("ColorCorrectionEffect", {Name = "HubNoturno", Brightness = -0.12, Contrast = 0.1,
				Saturation = -0.1, TintColor = Color3.fromRGB(165, 185, 255)})
		elseif tipo == "pb" then
			novo("ColorCorrectionEffect", {Name = "HubPB", Saturation = -1, Contrast = 0.08})
		elseif tipo == "bloom" then
			novo("BloomEffect", {Name = "HubBloom", Intensity = 0.6, Size = 24, Threshold = 0.9})
			novo("SunRaysEffect", {Name = "HubRaios", Intensity = 0.12, Spread = 0.8})
		end
		visuais[tipo] = lista
	end

	-- gráficos mínimos
	local baixoOrig

	function graficosMinimos(ligar)
		local okR, r = pcall(function() return settings().Rendering end)
		local nuvens = workspace.Terrain:FindFirstChildOfClass("Clouds")

		if ligar then
			if not baixoOrig then
				baixoOrig = {}
				if okR then
					baixoOrig.qualidade = r.QualityLevel
					pcall(function() baixoOrig.malha = r.MeshPartDetailLevel end)
				end
				pcall(function()
					baixoOrig.sombraSuave = Lighting.ShadowSoftness
					baixoOrig.espec = Lighting.EnvironmentSpecularScale
					baixoOrig.difusa = Lighting.EnvironmentDiffuseScale
				end)
				if nuvens then baixoOrig.nuvens = nuvens.Enabled end
			end
			if okR then
				pcall(function() r.QualityLevel = Enum.QualityLevel.Level01 end)
				pcall(function() r.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level04 end)
			end
			pcall(function()
				Lighting.ShadowSoftness = 0
				Lighting.EnvironmentSpecularScale = 0
				Lighting.EnvironmentDiffuseScale = 0
			end)
			if nuvens then nuvens.Enabled = false end
		elseif baixoOrig then
			local o = baixoOrig
			baixoOrig = nil
			if okR then
				if o.qualidade then pcall(function() r.QualityLevel = o.qualidade end) end
				if o.malha then pcall(function() r.MeshPartDetailLevel = o.malha end) end
			end
			pcall(function()
				if o.sombraSuave then Lighting.ShadowSoftness = o.sombraSuave end
				if o.espec then Lighting.EnvironmentSpecularScale = o.espec end
				if o.difusa then Lighting.EnvironmentDiffuseScale = o.difusa end
			end)
			if nuvens and o.nuvens ~= nil then nuvens.Enabled = o.nuvens end
		end
	end
end

-- ===== MODO ULTRA (skin branca, sem texturas PBR e sem céu) =====
local ultraSalvos, ultraOn = {}, false
local ultraExtra

do
	local BRANCO = Color3.new(1, 1, 1)
	local brancoSalvos = setmetatable({}, {__mode = "k"})
	local brancoId = 0
	local ultraId = 0

	local function mudarB(obj, prop, valor)
		local s = brancoSalvos[obj]
		if not s then
			s = {}
			brancoSalvos[obj] = s
		end
		if s[prop] == nil then
			local ok, atual = pcall(function() return obj[prop] end)
			if not ok then return end
			s[prop] = atual
		end
		pcall(function() obj[prop] = valor end)
	end

	local function branquear(char)
		for _, d in char:GetDescendants() do
			if d:IsA("BasePart") then
				if not d:GetAttribute("HubSkin") and not d:FindFirstAncestorWhichIsA("Accessory") then
					mudarB(d, "Color", BRANCO)
				end
			elseif d:IsA("Shirt") then
				mudarB(d, "ShirtTemplate", "")
			elseif d:IsA("Pants") then
				mudarB(d, "PantsTemplate", "")
			elseif d:IsA("ShirtGraphic") then
				mudarB(d, "Graphic", "")
			elseif d:IsA("Decal") and d.Parent and d.Parent.Name == "Head" then
				mudarB(d, "Transparency", 1) -- esconde o rosto
			elseif d:IsA("BodyColors") then
				for _, p in {"HeadColor3", "TorsoColor3", "LeftArmColor3", "RightArmColor3", "LeftLegColor3", "RightLegColor3"} do
					mudarB(d, p, BRANCO)
				end
			end
		end
	end

	local function ultraBranco(ligar)
		brancoId += 1
		local id = brancoId
		if not ligar then
			for obj, s in brancoSalvos do
				if obj.Parent then
					for prop, v in s do pcall(function() obj[prop] = v end) end
				end
			end
			table.clear(brancoSalvos)
			return
		end
		task.spawn(function()
			while id == brancoId do
				for _, pl in Players:GetPlayers() do
					if pl.Character and (pl == jogador or (not ULTRA_SO_EU and not jogador:GetAttribute("HubESP"))) then
						pcall(branquear, pl.Character)
					end
				end
				task.wait(2) -- reaplica a cada 2 s, caso o jogo troque a roupa
			end
		end)
	end

	local leves = setmetatable({}, {__mode = "k"})
	local function mudarU(obj, prop, valor)
		pcall(function()
			local atual = obj[prop]
			if atual == valor then return end
			leves[obj] = leves[obj] or {}
			if leves[obj][prop] == nil then leves[obj][prop] = atual end
			obj[prop] = valor
		end)
	end
	local function aliviar(v)
		if v:GetAttribute("HubSkin") or v:FindFirstAncestorWhichIsA("ViewportFrame") then return end
		if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke")
			or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("PostEffect") then
			mudarU(v, "Enabled", false)
		elseif v:IsA("Decal") then
			mudarU(v, "Transparency", 1)
		elseif v:IsA("BasePart") then
			mudarU(v, "CastShadow", false)
			if not v:IsA("Terrain") then
				mudarU(v, "Material", Enum.Material.SmoothPlastic)
				mudarU(v, "Reflectance", 0)
			end
		end
	end
	local function ultraLeve(ligar, id)
		if not ligar then
			for obj, props in leves do
				for prop, valor in props do pcall(function() obj[prop] = valor end) end
			end
			table.clear(leves)
			return
		end
		local terreno = workspace:FindFirstChildOfClass("Terrain")
		if terreno then
			mudarU(terreno, "WaterWaveSize", 0)
			mudarU(terreno, "WaterWaveSpeed", 0)
			mudarU(terreno, "WaterReflectance", 0)
		end
		mudarU(Lighting, "GlobalShadows", false)
		for _, v in Lighting:GetDescendants() do aliviar(v) end
		task.spawn(function()
			for n, v in workspace:GetDescendants() do
				if id ~= ultraId then return end
				aliviar(v)
				if n % 500 == 0 then task.wait() end
			end
		end)
	end
	ligarSinal(workspace.DescendantAdded, function(v)
		if ultraOn then task.defer(aliviar, v) end
	end)

	function ultraExtra(ligar)
		ultraOn = ligar
		ultraId += 1
		local id = ultraId
		ultraBranco(ligar)
		ultraLeve(ligar, id)
		if ligar then
			for _, v in Lighting:GetChildren() do
				if v:IsA("Sky") then
					ultraSalvos[v] = v.Parent
					v.Parent = nil
				end
			end
			task.spawn(function()
				local n = 0
				for _, v in workspace:GetDescendants() do
					if id ~= ultraId then return end
					if v:IsA("SurfaceAppearance") then
						ultraSalvos[v] = v.Parent
						pcall(function() v.Parent = nil end)
					end
					n += 1
					if n % 500 == 0 then task.wait() end
				end
			end)
		else
			for v, p in ultraSalvos do
				if p and p.Parent then pcall(function() v.Parent = p end) end
			end
			table.clear(ultraSalvos)
		end
	end
end

-- ===== PETS E BRAINROTS LEVES =====
local ligadoPets = false
local aplicarPet, petsLeves

do
	-- Acha pelo NOME de uma pasta ou modelo (ex.: "Pets", "Brainrot_Tung"). Se no seu jogo for outro nome, edite aqui.
	local NOMES_PET = {"pet", "pets", "mascote", "mascotes", "brainrot", "brainrots"}
	local PETS_ANIMADOS = true -- também trata como pet qualquer modelo animado que não seja jogador
	local petSalvos = setmetatable({}, {__mode = "k"})

	local function nomePet(n)
		n = n:lower()
		for _, p in NOMES_PET do
			if n:find("%f[%a]" .. p .. "%f[%A]") then return true end
		end
		return false
	end

	local function modeloPet(m)
		if nomePet(m.Name) then return true end
		return PETS_ANIMADOS and (m:FindFirstChildOfClass("Humanoid") ~= nil
			or m:FindFirstChildOfClass("AnimationController") ~= nil)
	end

	local function ehPet(v)
		local a = v
		while a and a ~= workspace do
			if a:IsA("Model") then
				if Players:GetPlayerFromCharacter(a) then return false end
				if modeloPet(a) then return true end
			elseif a:IsA("Folder") and nomePet(a.Name) then
				return true
			end
			a = a.Parent
		end
		return false
	end

	function aplicarPet(v)
		if not ligadoPets or petSalvos[v] then return false end
		if v:GetAttribute("HubSkin") or v:GetAttribute("HubFx") then return false end
		local simples = v:IsA("BasePart") and not v:IsA("Terrain")
			or v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke")
			or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("Light")
		if not simples or not ehPet(v) then return false end

		local s = {}
		local function mudar(prop, valor)
			local ok, atual = pcall(function() return v[prop] end)
			if ok then
				s[prop] = atual
				pcall(function() v[prop] = valor end)
			end
		end

		if v:IsA("BasePart") then
			mudar("CastShadow", false)
			mudar("Material", Enum.Material.SmoothPlastic)
			mudar("Reflectance", 0)
			mudar("CanTouch", false)
			if v:IsA("MeshPart") then mudar("RenderFidelity", Enum.RenderFidelity.Performance) end
		else
			mudar("Enabled", false)
		end
		petSalvos[v] = s
		return true
	end

	function petsLeves(ligar)
		if ligar then
			local n = 0
			for _, v in workspace:GetDescendants() do
				if aplicarPet(v) then n += 1 end
			end
			return n
		end
		for v, s in petSalvos do
			if v.Parent then
				for prop, valor in s do pcall(function() v[prop] = valor end) end
			end
		end
		table.clear(petSalvos)
		return 0
	end
end

-- ===== TRILHA DE RAIO (grande) =====
local ligadoRaio = false
local trilhaRaio

do
	local TAMANHO = 1.4 -- aumente para raios ainda maiores (ex.: 2) ou diminua se ficar pesado
	local raioConn, raioPasta

	local function seg(a, b, esp, cor, mat, transp)
		local d = (b - a).Magnitude
		if d < 0.05 then return nil end
		local p = Instance.new("Part")
		p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, false, false, false
		p.CastShadow = false
		p.Material = mat
		p.Color = cor
		p.Transparency = transp
		p.Size = Vector3.new(esp, esp, d)
		p.CFrame = CFrame.lookAt(a, b) * CFrame.new(0, 0, -d / 2)
		p:SetAttribute("HubSkin", true)
		p.Parent = raioPasta
		return p
	end

	local function sumir(p, tempo)
		if not p then return end
		TweenService:Create(p, TweenInfo.new(tempo), {Transparency = 1}):Play()
		task.delay(tempo + 0.05, function() p:Destroy() end)
	end

	-- linha em zigue-zague entre dois pontos
	local function caminho(topo, base, n, desvio)
		local pts = {topo}
		for i = 1, n - 1 do
			local pos = topo:Lerp(base, i / n)
			pos += Vector3.new((math.random() - 0.5) * 2 * desvio, 0, (math.random() - 0.5) * 2 * desvio)
			table.insert(pts, pos)
		end
		table.insert(pts, base)
		return pts
	end

	-- desenha o raio: brilho colorido por fora + núcleo branco por dentro
	local function desenhar(pts, esp, cor, tempo)
		for i = 1, #pts - 1 do
			sumir(seg(pts[i], pts[i + 1], esp * 2.6, cor, Enum.Material.Neon, 0.65), tempo)
			sumir(seg(pts[i], pts[i + 1], esp, Color3.new(1, 1, 1), Enum.Material.Neon, 0), tempo * 0.8)
		end
	end

	local function impacto(pos, cor)
		-- clarão de luz + faíscas
		local ponto = Instance.new("Part")
		ponto.Anchored, ponto.CanCollide, ponto.CanTouch, ponto.CanQuery = true, false, false, false
		ponto.Transparency = 1
		ponto.Size = Vector3.one
		ponto.Position = pos
		ponto:SetAttribute("HubSkin", true)
		ponto.Parent = raioPasta

		local luz = fx(Instance.new("PointLight"))
		luz.Color, luz.Range, luz.Brightness = cor, 26 * TAMANHO, 10
		luz.Parent = ponto
		TweenService:Create(luz, TweenInfo.new(0.4), {Brightness = 0}):Play()

		local pe = fx(Instance.new("ParticleEmitter"))
		pe.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		pe.Color = ColorSequence.new(cor)
		pe.LightEmission = 1
		pe.Rate = 0
		pe.Lifetime = NumberRange.new(0.4, 0.8)
		pe.Speed = NumberRange.new(14, 30)
		pe.Acceleration = Vector3.new(0, -55, 0)
		pe.SpreadAngle = Vector2.new(70, 70)
		pe.EmissionDirection = Enum.NormalId.Top
		pe.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0)})
		pe.Parent = ponto
		pe:Emit(28)

		-- onda de choque no chão
		local anel = Instance.new("Part")
		anel.Shape = Enum.PartType.Cylinder
		anel.Anchored, anel.CanCollide, anel.CanTouch, anel.CanQuery = true, false, false, false
		anel.CastShadow = false
		anel.Material = Enum.Material.Neon
		anel.Color = cor
		anel.Transparency = 0.3
		anel.Size = Vector3.new(0.2, 1, 1)
		anel.CFrame = CFrame.new(pos + Vector3.new(0, 0.2, 0)) * CFrame.Angles(0, 0, math.pi / 2)
		anel:SetAttribute("HubSkin", true)
		anel.Parent = raioPasta
		TweenService:Create(anel, TweenInfo.new(0.45), {Size = Vector3.new(0.2, 15 * TAMANHO, 15 * TAMANHO), Transparency = 1}):Play()

		task.delay(0.9, function() ponto:Destroy() anel:Destroy() end)
	end

	local function raioGrande(centro)
		local cor = math.random() < 0.5 and Color3.fromRGB(255, 240, 120) or Color3.fromRGB(120, 200, 255)
		local alvo = centro + Vector3.new((math.random() - 0.5) * 10, 0, (math.random() - 0.5) * 10)
		local topo = alvo + Vector3.new((math.random() - 0.5) * 8, 28 * TAMANHO, (math.random() - 0.5) * 8)
		local pts = caminho(topo, alvo, 9, 3.2 * TAMANHO)
		desenhar(pts, 0.3 * TAMANHO, cor, 0.5)

		-- ramificação saindo do meio do raio
		local k = math.random(3, 6)
		local fim = pts[k] + Vector3.new((math.random() - 0.5) * 16, -10, (math.random() - 0.5) * 16) * TAMANHO
		desenhar(caminho(pts[k], fim, 4, 2 * TAMANHO), 0.16 * TAMANHO, cor, 0.4)

		impacto(alvo, cor)
	end

	-- arcos elétricos curtos em volta do corpo
	local function arcoCorpo(pos)
		local function ponto()
			return pos + Vector3.new((math.random() - 0.5) * 3.6, (math.random() - 0.5) * 4, (math.random() - 0.5) * 3.6) * TAMANHO
		end
		local cor = math.random() < 0.5 and Color3.fromRGB(255, 240, 120) or Color3.fromRGB(140, 210, 255)
		desenhar(caminho(ponto(), ponto(), 4, 0.9 * TAMANHO), 0.1 * TAMANHO, cor, 0.22)
	end

	function trilhaRaio(ligar)
		if raioConn then raioConn:Disconnect() raioConn = nil end
		if raioPasta then raioPasta:Destroy() raioPasta = nil end
		local raiz = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		if raiz then
			for _, n in {"RaioTrilho", "RaioTrilho2", "RaioTopo", "RaioBase", "RaioAura"} do
				local o = raiz:FindFirstChild(n)
				if o then o:Destroy() end
			end
		end
		if not ligar or not raiz then return end

		-- rastro largo (azul e amarelo) + rastro fino branco por dentro
		local a0 = Instance.new("Attachment")
		a0.Name, a0.Position, a0.Parent = "RaioTopo", Vector3.new(0, 2.4 * TAMANHO, 0), raiz
		local a1 = Instance.new("Attachment")
		a1.Name, a1.Position, a1.Parent = "RaioBase", Vector3.new(0, -3 * TAMANHO, 0), raiz

		local t = fx(Instance.new("Trail"))
		t.Name = "RaioTrilho"
		t.Attachment0, t.Attachment1 = a0, a1
		t.Color = ColorSequence.new(Color3.fromRGB(255, 240, 120), Color3.fromRGB(100, 190, 255))
		t.Transparency = NumberSequence.new(0.1, 1)
		t.WidthScale = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.2)})
		t.Lifetime = 0.9
		t.LightEmission = 1
		t.FaceCamera = true
		t.Parent = raiz

		local t2 = fx(Instance.new("Trail"))
		t2.Name = "RaioTrilho2"
		t2.Attachment0, t2.Attachment1 = a0, a1
		t2.Color = ColorSequence.new(Color3.new(1, 1, 1))
		t2.Transparency = NumberSequence.new(0, 1)
		t2.WidthScale = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 0)})
		t2.Lifetime = 0.6
		t2.LightEmission = 1
		t2.FaceCamera = true
		t2.Parent = raiz

		-- aura de faíscas elétricas
		local aura = fx(Instance.new("ParticleEmitter"))
		aura.Name = "RaioAura"
		aura.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		aura.Color = ColorSequence.new(Color3.fromRGB(255, 240, 120), Color3.fromRGB(120, 200, 255))
		aura.LightEmission = 1
		aura.Rate = 45
		aura.Lifetime = NumberRange.new(0.3, 0.7)
		aura.Speed = NumberRange.new(2, 6)
		aura.SpreadAngle = Vector2.new(180, 180)
		aura.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3 * TAMANHO), NumberSequenceKeypoint.new(1, 0)})
		aura.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1)})
		aura.Parent = raiz

		raioPasta = Instance.new("Folder")
		raioPasta.Name = "HubRaios"
		raioPasta.Parent = workspace

		local ultimoG, ultimoA = 0, 0
		raioConn = RunService.Heartbeat:Connect(function()
			local c = jogador.Character
			local r = c and c:FindFirstChild("HumanoidRootPart")
			if not (r and raioPasta) then return end
			local agora = os.clock()
			local hum = c:FindFirstChildOfClass("Humanoid")
			local andando = hum and hum.MoveDirection.Magnitude > 0.1

			if agora - ultimoA > 0.12 then
				ultimoA = agora
				arcoCorpo(r.Position)
			end
			if agora - ultimoG > (andando and 0.45 or 1.4) then
				ultimoG = agora
				raioGrande(r.Position - Vector3.new(0, 3, 0) - r.CFrame.LookVector * 3)
			end
		end)
	end
end

-- ===== RESPAWN =====
ligarSinal(jogador.CharacterAdded, function(c)
	task.wait(1.5)
	descOriginal = nil
	table.clear(pecas)
	if outfitAtual then
		aplicarOutfit(c, outfitAtual)
	elseif descAtual then
		aplicarDescricao(descAtual)
	end
	if ligadoRastro then rastro(true) end
	if ligadoRaio then trilhaRaio(true) end
	observar(jogador:FindFirstChild("Backpack"))
	observar(c)
	aplicarTodas()
end)

-- ===== OPÇÕES (aba = onde aparece; secao = título do grupo) =====
local function eParte(v)
	return v:IsA("BasePart") and not v:IsA("Terrain") and not v:GetAttribute("HubSkin")
end

local opcoes = {
	-- OTIMIZAR
	{aba = "Otimizar", secao = "Mapa", nome = "Ocultar acessórios", anti = true, prop = "Transparency", valor = 1,
		filtro = function(v) return eParte(v) and v:FindFirstAncestorWhichIsA("Accessory") ~= nil end},
	{aba = "Otimizar", secao = "Mapa", nome = "Ocultar texturas", anti = true, prop = "Transparency", valor = 1,
		filtro = function(v) return v:IsA("Decal") and v.Name ~= "face" end},
	{aba = "Otimizar", secao = "Mapa", nome = "Plástico liso", anti = true, prop = "Material", valor = Enum.Material.SmoothPlastic, filtro = eParte},
	{aba = "Otimizar", secao = "Mapa", nome = "Sem reflexos", anti = true, prop = "Reflectance", valor = 0,
		filtro = function(v) return eParte(v) and v.Reflectance > 0 end},
	{aba = "Otimizar", secao = "Mapa", nome = "Remover neblina", anti = true, prop = "Density", valor = 0,
		filtro = function(v) return v:IsA("Atmosphere") end, neblina = true},
	{aba = "Otimizar", secao = "Efeitos", nome = "Desligar efeitos", anti = true, prop = "Enabled", valor = false,
		filtro = function(v)
			if v.Name:find("RastroHub") or v:GetAttribute("HubFx") then return false end
			return v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Beam") or v:IsA("Smoke")
				or v:IsA("Fire") or v:IsA("Sparkles") or v:IsA("PostEffect")
		end},
	{aba = "Otimizar", secao = "Efeitos", nome = "Desligar luzes", anti = true, prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("Light") and not v:GetAttribute("HubFx") end},
	{aba = "Otimizar", secao = "Efeitos", nome = "Desligar sombras", anti = true, prop = "CastShadow", valor = false, filtro = eParte, sombras = true},
	{aba = "Otimizar", secao = "Efeitos", nome = "Desligar interfaces 3D", prop = "Enabled", valor = false,
		filtro = function(v) return (v:IsA("BillboardGui") or v:IsA("SurfaceGui")) and not v:GetAttribute("HubFx") end},
	{aba = "Otimizar", secao = "Efeitos", nome = "Esconder detalhes pequenos", prop = "Transparency", valor = 1,
		filtro = function(v)
			return eParte(v) and v.Anchored and not v.CanCollide and v.Transparency < 1
				and math.max(v.Size.X, v.Size.Y, v.Size.Z) < TAMANHO_DETALHE
				and not v:FindFirstAncestorWhichIsA("Tool")
				and not v:FindFirstAncestorWhichIsA("Accessory")
				and not (v.Parent and v.Parent:FindFirstChildOfClass("Humanoid"))
		end},
	{aba = "Otimizar", secao = "Desempenho", nome = "Gráficos baixos", anti = true, qualidade = true,
		prop = "RenderFidelity", valor = Enum.RenderFidelity.Performance,
		filtro = function(v) return v:IsA("MeshPart") and not v:GetAttribute("HubSkin") end},
	{aba = "Otimizar", secao = "Desempenho", nome = "Pets leves", anti = true, petsLeves = true},
	{aba = "Otimizar", secao = "Desempenho", nome = "Booster FPS (240)", anti = true, booster = true,
		depende = {"Desligar sombras", "Desligar efeitos", "Desligar luzes", "Sem reflexos", "Gráficos baixos", "Pets leves"}},
	{aba = "Otimizar", secao = "Desempenho", nome = "Anti lag automático", automatico = true},
	{aba = "Otimizar", secao = "Desempenho", nome = "ANTI LAG EXTREMO", depende = {
		"Booster FPS (240)", "Ocultar acessórios", "Ocultar texturas", "Plástico liso",
		"Sem reflexos", "Remover neblina", "Desligar efeitos", "Desligar luzes",
		"Desligar sombras", "Desligar interfaces 3D", "Esconder detalhes pequenos",
		"Gráficos baixos", "Pets leves", "Silenciar sons do mapa", "Desativar Blur",
		"Desativar profundidade de campo", "Desativar raios solares",
		"Desativar correção de cor", "Desativar nuvens", "Água sem ondas",
		"Água sem reflexo", "Água transparente", "Desativar fumaça e fogo"}},
	-- 10 opções extras, independentes e reversíveis
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Silenciar sons do mapa", prop = "Volume", valor = 0,
		filtro = function(v) return v:IsA("Sound") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Desativar Blur", prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("BlurEffect") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Desativar profundidade de campo", prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("DepthOfFieldEffect") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Desativar raios solares", prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("SunRaysEffect") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Desativar correção de cor", prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("ColorCorrectionEffect") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Desativar nuvens", prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("Clouds") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Água sem ondas", prop = "WaterWaveSize", valor = 0,
		filtro = function(v) return v:IsA("Terrain") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Água sem reflexo", prop = "WaterReflectance", valor = 0,
		filtro = function(v) return v:IsA("Terrain") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Água transparente", prop = "WaterTransparency", valor = 1,
		filtro = function(v) return v:IsA("Terrain") end},
	{aba = "Otimizar", secao = "Extras de desempenho", nome = "Desativar fumaça e fogo", prop = "Enabled", valor = false,
		filtro = function(v) return v:IsA("Smoke") or v:IsA("Fire") or v:IsA("Sparkles") end},
	{aba = "Otimizar", secao = "Ultra", nome = "MODO ULTRA", ultra = true, prop = "TextureID", valor = "",
		depende = {"Ocultar acessórios", "Ocultar texturas", "Plástico liso", "Sem reflexos", "Remover neblina",
			"Desligar efeitos", "Desligar luzes", "Desligar sombras", "Desligar interfaces 3D",
			"Esconder detalhes pequenos", "Gráficos baixos", "Pets leves", "Booster FPS (240)"},
		filtro = function(v) return v:IsA("MeshPart") and not v:GetAttribute("HubSkin") end},
	-- VISUAL
	{aba = "Visual", secao = "Estilo", nome = "Gráfico blocos", blocos = true, prop = "TextureID", valor = "",
		depende = {"Plástico liso", "Ocultar texturas", "Desligar efeitos"},
		filtro = function(v) return v:IsA("MeshPart") and not v:GetAttribute("HubSkin") end},
	{aba = "Visual", secao = "Estilo", nome = "Gráfico massinha", massinha = true, depende = {"Plástico liso"}},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico anime", visual = "Gráfico anime", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico cinema", visual = "Gráfico cinema", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico pôr do sol", visual = "Gráfico pôr do sol", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico inverno", visual = "Gráfico inverno", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico cyberpunk", visual = "Gráfico cyberpunk", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico retrô", visual = "Gráfico retrô", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico sonho", visual = "Gráfico sonho", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico HDR", visual = "Gráfico HDR", estilo = true},
	{aba = "Visual", secao = "Estilos de gráfico", nome = "Gráfico terror", visual = "Gráfico terror", estilo = true},
	{aba = "Visual", secao = "Cores e luz", nome = "Cores vivas", visual = "vivas"},
	{aba = "Visual", secao = "Cores e luz", nome = "Modo noturno", visual = "noturno"},
	{aba = "Visual", secao = "Cores e luz", nome = "Preto e branco", visual = "pb"},
	{aba = "Visual", secao = "Cores e luz", nome = "Brilho (bloom)", visual = "bloom"},
	{aba = "Visual", secao = "Câmera", nome = "Campo de visão largo", visual = "fov"},
	{aba = "Visual", secao = "Efeitos do personagem", nome = "Trilha de raio", raioTrilha = true},
	{aba = "Visual", secao = "Efeitos do personagem", nome = "Rastro amarelo", rastro = true},
	{aba = "Visual", secao = "Ferramentas", nome = "Mostrar hitbox", hitbox = true},
	-- EXTRAS
	{aba = "Extras", secao = "Medusa", nome = "Contador de congelamento", congelaOp = true, padrao = true},
	{aba = "Extras", secao = "Intro", nome = "Intro do Coringa", introOp = true, padrao = true},
}

local porNome = {}
for _, op in opcoes do porNome[op.nome] = op end

-- ===== CONFIGURAÇÕES SALVAS =====
local carregandoConfig = false
local TEMAS = {
	{nome = "Verde", cor = Color3.fromRGB(20, 160, 75), escuro = Color3.fromRGB(8, 82, 36)},
    {nome = "Neon", cor = Color3.fromRGB(0, 235, 170), escuro = Color3.fromRGB(18, 34, 34)},
    {nome = "Roxo", cor = Color3.fromRGB(177, 105, 255), escuro = Color3.fromRGB(32, 23, 45)},
    {nome = "Vermelho", cor = Color3.fromRGB(255, 82, 105), escuro = Color3.fromRGB(43, 23, 30)},
    {nome = "Azul", cor = Color3.fromRGB(75, 165, 255), escuro = Color3.fromRGB(20, 30, 48)},
    {nome = "Dourado", cor = Color3.fromRGB(255, 196, 60), escuro = Color3.fromRGB(42, 34, 18)},
    {nome = "Rosa", cor = Color3.fromRGB(255, 110, 190), escuro = Color3.fromRGB(44, 22, 36)},
    {nome = "Gelo", cor = Color3.fromRGB(140, 220, 255), escuro = Color3.fromRGB(22, 34, 44)},
}
local indiceTema = 1
local temaAtual = TEMAS[indiceTema]

local function salvar()
	if carregandoConfig or not writefile then return end
	local t = {}
	for _, op in opcoes do
		if not op.rastro and not op.porAuto then t[op.nome] = op.ligado end
	end
	t._tema = temaAtual.nome
	t._duracaoMedusa = DURACAO_CONGELA
	pcall(function() writefile(ARQUIVO, HttpService:JSONEncode(t)) end)
end

-- ===== INTERFACE: JANELA =====
local gui = criar("ScreenGui", jogador:WaitForChild("PlayerGui"), {ResetOnSpawn = false, Name = "HubAntiLag"})
local janela = criar("Frame", gui, {Position = UDim2.new(0, 10, 0.1, 0), Size = UDim2.fromOffset(LARGURA, ALTURA),
	BackgroundColor3 = FUNDO, ClipsDescendants = true})
arredondar(janela, 14)
criar("UIScale", janela, {Scale = math.min(1, (workspace.CurrentCamera.ViewportSize.Y - 40) / (ALTURA * 1.12))})
criar("UIStroke", janela, {Color = VERDE, Thickness = 1.5, Transparency = 0.2})

local minimizar, fechar
local barraDestaque, temaBtn, reabrir

do
	-- cabeçalho (arraste a janela por aqui, com toque ou mouse)
	local header = criar("Frame", janela, {Size = UDim2.fromOffset(LARGURA, 46), BackgroundColor3 = Color3.fromRGB(8, 70, 20), BorderSizePixel = 0})
	criar("UIGradient", header, {Color = ColorSequence.new(Color3.fromRGB(34, 38, 52), Color3.fromRGB(8, 34, 15)), Rotation = 90})
	barraDestaque = criar("Frame", janela, {Position = UDim2.fromOffset(0, 46), Size = UDim2.fromOffset(LARGURA, 2), BackgroundColor3 = VERDE, BorderSizePixel = 0})

	local titulo = texto("TextLabel", header, "HENRY HUB", UDim2.fromOffset(14, 5), UDim2.fromOffset(170, 22))
	titulo.Font = Enum.Font.GothamBold
	titulo.TextSize = 16
	local subtitulo = texto("TextLabel", header, "Anti lag  •  Visual  •  Skins  •  Extras", UDim2.fromOffset(14, 26), UDim2.fromOffset(220, 16))
	subtitulo.TextSize = 11
	subtitulo.TextColor3 = Color3.fromRGB(150, 155, 175)

	temaBtn = texto("TextButton", header, "◈", UDim2.fromOffset(LARGURA - 112, 0), UDim2.fromOffset(34, 46))
	temaBtn.TextXAlignment = Enum.TextXAlignment.Center
	temaBtn.TextSize = 17
	temaBtn.Font = Enum.Font.GothamBold
	minimizar = texto("TextButton", header, "—", UDim2.fromOffset(LARGURA - 76, 0), UDim2.fromOffset(34, 46))
	minimizar.TextXAlignment = Enum.TextXAlignment.Center
	minimizar.TextSize = 16
	fechar = texto("TextButton", header, "✕", UDim2.fromOffset(LARGURA - 40, 0), UDim2.fromOffset(34, 46))
	fechar.TextXAlignment = Enum.TextXAlignment.Center
	fechar.TextSize = 15
	fechar.TextColor3 = Color3.fromRGB(255, 110, 110)

	local arrastando, inicioDrag, posInicio = false, nil, nil
	header.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			arrastando, inicioDrag, posInicio = true, i.Position, janela.Position
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End then arrastando = false end
			end)
		end
	end)
	ligarSinal(UserInputService.InputChanged, function(i)
		if arrastando and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - inicioDrag
			janela.Position = UDim2.new(posInicio.X.Scale, posInicio.X.Offset + d.X, posInicio.Y.Scale, posInicio.Y.Offset + d.Y)
		end
	end)
end

-- painel FPS / PING / MODO
local statsUI = {}
;(function()
	local f = criar("Frame", janela, {Position = UDim2.fromOffset(8, 54), Size = UDim2.fromOffset(LARGURA - 16, 46),
		BackgroundColor3 = Color3.fromRGB(18, 48, 26), BorderSizePixel = 0})
	arredondar(f, 10)
	criar("UIStroke", f, {Color = Color3.fromRGB(40, 120, 52)})
	for i, n in {"FPS", "PING", "MODO"} do
		local x = (i - 1) * (LARGURA - 16) / 3
		local a = texto("TextLabel", f, n, UDim2.fromOffset(x, 6), UDim2.fromOffset((LARGURA - 16) / 3, 12))
		local b = texto("TextLabel", f, "--", UDim2.fromOffset(x, 22), UDim2.fromOffset((LARGURA - 16) / 3, 18))
		a.TextSize, b.Font = 9, Enum.Font.GothamBold
		a.TextXAlignment, b.TextXAlignment = Enum.TextXAlignment.Center, Enum.TextXAlignment.Center
		statsUI[n] = b
	end
end)()

-- abas
local ABAS = {"Otimizar", "Visual", "Skins", "Extras", "FPS"}
local paginas, abaBtns = {}, {}
local larguraAba = (CW - 24) / 5

local function selecionarAba(nome)
	for _, n in ABAS do
		paginas[n].Visible = n == nome
		local b = abaBtns[n]
		b.BackgroundColor3 = n == nome and temaAtual.cor or CINZA
		b.TextColor3 = n == nome and Color3.new(1, 1, 1) or Color3.new(1, 1, 1)
	end
end

for i, n in ABAS do
	local b = texto("TextButton", janela, n, UDim2.fromOffset(14 + (i - 1) * (larguraAba + 6), 108), UDim2.fromOffset(larguraAba, 28))
	b.BackgroundColor3, b.BackgroundTransparency = CINZA, 0
	b.TextXAlignment = Enum.TextXAlignment.Center
	b.TextSize = 10
	b.Font = Enum.Font.GothamBold
	arredondar(b, 8)
	b.Activated:Connect(function() selecionarAba(n) end)
	abaBtns[n] = b
	if n == "Skins" then
		paginas[n] = criar("Frame", janela, {Position = UDim2.fromOffset(0, 144), Size = UDim2.fromOffset(LARGURA, ALTURA - 144),
			BackgroundTransparency = 1, Visible = false})
	else
		paginas[n] = criar("ScrollingFrame", janela, {Position = UDim2.fromOffset(0, 144), Size = UDim2.fromOffset(LARGURA, ALTURA - 144),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(), Visible = false})
	end
end

-- medidor de desempenho (canto da tela)
local medidor = texto("TextLabel", gui, "", UDim2.new(1, -262, 0, 8), UDim2.fromOffset(252, 28))
medidor.BackgroundColor3, medidor.BackgroundTransparency = FUNDO, 0.15
medidor.TextXAlignment = Enum.TextXAlignment.Center
medidor.TextSize = 13
medidor.Font = Enum.Font.GothamBold
arredondar(medidor, 8)
local strokeMedidor = criar("UIStroke", medidor, {Color = VERDE, Thickness = 1, Transparency = 0.5})
local strokeJanela = janela:FindFirstChildOfClass("UIStroke")
local headerUI = janela:FindFirstChildWhichIsA("Frame")
local function aplicarTema()
    temaAtual = TEMAS[indiceTema]
    VERDE = temaAtual.cor
    if strokeJanela then strokeJanela.Color = temaAtual.cor end
    if strokeMedidor then strokeMedidor.Color = temaAtual.cor end
    if barraDestaque then barraDestaque.BackgroundColor3 = temaAtual.cor end
    if headerUI then
        local grad = headerUI:FindFirstChildOfClass("UIGradient")
        if grad then grad.Color = ColorSequence.new(temaAtual.escuro, Color3.fromRGB(8, 34, 15)) end
    end
    if temaBtn then temaBtn.TextColor3 = temaAtual.cor; temaBtn.Text = "◈ " .. temaAtual.nome end
    if reabrir then reabrir.BackgroundColor3 = temaAtual.cor end
    for _, b in abaBtns do
        if b then
            local selecionada = b.Text == (paginas.Otimizar.Visible and "Otimizar" or paginas.Visual.Visible and "Visual" or paginas.Skins.Visible and "Skins" or "Extras")
            if selecionada then b.BackgroundColor3 = temaAtual.cor end
        end
    end
    if gui then
        for _, obj in gui:GetDescendants() do
            if obj:IsA("TextButton") and obj:GetAttribute("HubAccent") then obj.BackgroundColor3 = temaAtual.cor end
        end
    end
end
temaBtn.Activated:Connect(function()
    indiceTema = indiceTema % #TEMAS + 1
    aplicarTema()
    salvar()
end)

aplicarTema()

-- aviso rápido na tela
local aviso
do
	local avisoLbl = texto("TextLabel", gui, "", UDim2.new(0.5, -160, 0, 44), UDim2.fromOffset(320, 32))
	avisoLbl.BackgroundColor3, avisoLbl.BackgroundTransparency = FUNDO, 0.1
	avisoLbl.TextXAlignment = Enum.TextXAlignment.Center
	avisoLbl.TextSize = 13
	avisoLbl.Visible = false
	arredondar(avisoLbl, 8)
	criar("UIStroke", avisoLbl, {Color = VERDE, Thickness = 1, Transparency = 0.4})
	local avisoId = 0
	function aviso(msg)
		avisoId += 1
		local id = avisoId
		avisoLbl.Text = msg
		avisoLbl.Visible = true
		task.delay(3.5, function()
			if id == avisoId then avisoLbl.Visible = false end
		end)
	end
end

-- ===== CONTADOR DA MEDUSA: SOBRE O JOGADOR + CANTO DA TELA =====
-- Detecta estados de congelamento replicados pelo jogo. A duração é configurável na aba Extras.
local contador

do
	local painel = criar("Frame", gui, {Position = UDim2.new(1, -238, 0, 46), Size = UDim2.fromOffset(226, 92),
		BackgroundColor3 = FUNDO, BackgroundTransparency = 0.08, Visible = false, ZIndex = 8})
	arredondar(painel, 10)
	local painelStroke = criar("UIStroke", painel, {Color = Color3.fromRGB(255, 205, 75), Thickness = 1.5})
	local painelTitulo = texto("TextLabel", painel, "MEDUSA • CONGELADOS", UDim2.fromOffset(10, 5), UDim2.fromOffset(206, 20))
	painelTitulo.Font = Enum.Font.GothamBold
	painelTitulo.TextSize = 11
	painelTitulo.TextColor3 = Color3.fromRGB(255, 220, 130)
	local painelLista = texto("TextLabel", painel, "Ninguém congelado", UDim2.fromOffset(10, 27), UDim2.fromOffset(206, 58))
	painelLista.TextSize = 12
	painelLista.TextYAlignment = Enum.TextYAlignment.Top
	painelLista.TextWrapped = true
	painelLista.ZIndex = 9

	local rastreados = {}
	local congConn

	local function charCongelado(plr)
		local c = plr.Character
		local hum = c and c:FindFirstChildOfClass("Humanoid")
		local raiz = c and c:FindFirstChild("HumanoidRootPart")
		if not c or not hum or hum.Health <= 0 then return false end
		if raiz and raiz.Anchored then return true end
		for _, nome in {"Frozen", "Congelado", "Freeze", "IsFrozen"} do
			if c:GetAttribute(nome) == true or plr:GetAttribute(nome) == true then return true end
		end
		local pulo = hum.UseJumpPower and hum.JumpPower or hum.JumpHeight
		return hum.WalkSpeed <= 0.1 and pulo <= 0.1
	end

	local function criarMarcador(plr, dados)
		local c = plr.Character
		local alvo = c and (c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart"))
		if not alvo then return end
		local bb = Instance.new("BillboardGui")
		bb.Name = "HenryMedusaTimer"
		bb.Adornee = alvo
		bb.Size = UDim2.fromOffset(190, 48)
		bb.StudsOffset = Vector3.new(0, 3.2, 0)
		bb.AlwaysOnTop = true
		bb.MaxDistance = 180
		bb.Parent = jogador:WaitForChild("PlayerGui")
		local fundo = Instance.new("Frame")
		fundo.Size = UDim2.fromScale(1, 1)
		fundo.BackgroundColor3 = Color3.fromRGB(16, 35, 27)
		fundo.BackgroundTransparency = 0.12
		fundo.Parent = bb
		Instance.new("UICorner", fundo).CornerRadius = UDim.new(0, 8)
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(255, 205, 75)
		stroke.Thickness = 1.2
		stroke.Parent = fundo
		local nome = Instance.new("TextLabel")
		nome.BackgroundTransparency = 1
		nome.Position = UDim2.fromOffset(6, 2)
		nome.Size = UDim2.new(1, -12, 0, 22)
		nome.Font = Enum.Font.GothamBold
		nome.TextSize = 12
		nome.TextColor3 = Color3.fromRGB(255, 245, 220)
		nome.Text = "❄ " .. plr.DisplayName .. " • 5.0s"
		nome.Parent = fundo
		local barra = Instance.new("Frame")
		barra.Position = UDim2.fromOffset(7, 29)
		barra.Size = UDim2.new(1, -14, 0, 8)
		barra.BackgroundColor3 = Color3.fromRGB(65, 75, 70)
		barra.Parent = fundo
		Instance.new("UICorner", barra).CornerRadius = UDim.new(0, 4)
		local fill = Instance.new("Frame")
		fill.Size = UDim2.fromScale(1, 1)
		fill.BackgroundColor3 = Color3.fromRGB(80, 210, 145)
		fill.Parent = barra
		Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 4)
		dados.billboard, dados.nome, dados.fill = bb, nome, fill
		dados.char = c
	end

	local function limpar(plr)
		local d = rastreados[plr]
		if d and d.billboard then d.billboard:Destroy() end
		rastreados[plr] = nil
	end

	function contador(ligar)
		if congConn then congConn:Disconnect() congConn = nil end
		for plr in pairs(rastreados) do limpar(plr) end
		painel.Visible = false
		if not ligar then return end

		local acum = 0
		congConn = RunService.Heartbeat:Connect(function(dt)
			acum += dt
			if acum < 0.1 then return end
			acum = 0
			local linhas, ativos = {}, 0
			for _, plr in Players:GetPlayers() do
				local congelado = charCongelado(plr)
				local dados = rastreados[plr]
				if congelado then
					if not dados then
						dados = {inicio = os.clock()}
					rastreados[plr] = dados
						criarMarcador(plr, dados)
					end
					local duracao = math.max(1, DURACAO_CONGELA)
					local decorrido = os.clock() - dados.inicio
					local resta = duracao - decorrido
					local nome = plr.DisplayName or plr.Name
					local textoTempo = resta >= 0 and string.format("%.1fs", resta) or ("+" .. string.format("%.1fs", -resta))
					if dados.nome then dados.nome.Text = "❄ " .. nome .. " • " .. textoTempo end
					if dados.fill then dados.fill.Size = UDim2.fromScale(math.clamp(resta / duracao, 0, 1), 1) end
					if dados.billboard and not dados.billboard.Parent then criarMarcador(plr, dados) end
					ativos += 1
					if #linhas < 4 then table.insert(linhas, nome .. "  " .. textoTempo) end
				else
					if dados then
						if plr == jogador then aviso("Você levantou!") else aviso((plr.DisplayName or plr.Name) .. " levantou!") end
						limpar(plr)
					end
				end
			end
			painel.Visible = ativos > 0
			painelLista.Text = ativos > 0 and table.concat(linhas, "\n") or "Ninguém congelado"
			painel.Size = UDim2.fromOffset(226, ativos > 2 and 112 or 92)
		end)
	end

	ligarSinal(Players.PlayerRemoving, function(plr) limpar(plr) end)
end

-- ===== INTRO (palhaço sinistro original) =====
local tocarIntro

do
	local introAtiva = false

	function tocarIntro()
		if introAtiva then return end
		introAtiva = true

		local ROXO, LIMA = Color3.fromRGB(150, 60, 220), Color3.fromRGB(110, 255, 90)
		local ig = criar("ScreenGui", jogador:WaitForChild("PlayerGui"),
			{Name = "HubIntro", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000})
		local raiz = criar("CanvasGroup", ig, {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0, GroupTransparency = 1})
		criar("UIGradient", raiz, {Rotation = 90, Color = ColorSequence.new(
			Color3.fromRGB(32, 10, 52), Color3.fromRGB(4, 3, 8))})

		local pulou = false
		local pular = criar("TextButton", ig, {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 50})
		pular.Activated:Connect(function() pulou = true end)

		local function animar(o, t, props, estilo)
			TweenService:Create(o, TweenInfo.new(t, estilo or Enum.EasingStyle.Quad), props):Play()
		end
		local function esperar(t)
			local fim = os.clock() + t
			while os.clock() < fim and not pulou do task.wait(0.03) end
		end
		local function rotulo(t, y, altura, tam, cor, fonte)
			return criar("TextLabel", raiz, {Text = t, AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, y), Size = UDim2.fromOffset(340, altura),
				BackgroundTransparency = 1, TextSize = tam, TextColor3 = cor, Font = fonte})
		end

		-- cartas caindo, girando e virando, até o fim da intro
		local naipes = {"♠", "♥", "♦", "♣"}
		local valores = {"A", "K", "Q", "J", "10", "7"}
		local function soltarCarta()
			local k = math.random(4)
			local x, larg = math.random(), math.random(30, 52)
			local alt = math.floor(larg * 1.45)
			local c = criar("Frame", raiz, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(x, 0, -0.12, 0),
				Size = UDim2.fromOffset(larg, alt), BackgroundColor3 = Color3.fromRGB(245, 242, 232),
				BorderSizePixel = 0, Rotation = math.random(-60, 60)})
			arredondar(c, 5)
			criar("TextLabel", c, {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
				Text = valores[math.random(#valores)] .. "\n" .. naipes[k], TextSize = math.floor(larg * 0.42),
				Font = Enum.Font.GothamBlack,
				TextColor3 = (k == 2 or k == 3) and Color3.fromRGB(200, 25, 45) or Color3.fromRGB(20, 18, 24)})
			local dur = 2.2 + math.random() * 1.8
			animar(c, dur, {Position = UDim2.new(x + (math.random() - 0.5) * 0.25, 0, 1.15, 0),
				Rotation = c.Rotation + math.random(-260, 260)}, Enum.EasingStyle.Sine)
			TweenService:Create(c, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
				{Size = UDim2.fromOffset(6, alt)}):Play()
			task.delay(dur, function() c:Destroy() end)
		end
		task.spawn(function()
			while raiz.Parent and not pulou do
				soltarCarta()
				task.wait(0.14)
			end
		end)

		-- emblema: bola com anel girando
		local bola = criar("Frame", raiz, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, -80),
			Size = UDim2.fromOffset(120, 120), BackgroundColor3 = Color3.fromRGB(16, 10, 26)})
		arredondar(bola, 60)
		local anel = criar("UIStroke", bola, {Thickness = 5, Color = Color3.new(1, 1, 1)})
		local giro = criar("UIGradient", anel, {Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, LIMA), ColorSequenceKeypoint.new(0.5, ROXO), ColorSequenceKeypoint.new(1, LIMA)})})
		if JOKER_IMAGEM and JOKER_IMAGEM > 0 then
			criar("ImageLabel", bola, {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
				Image = "rbxassetid://" .. JOKER_IMAGEM, ScaleType = Enum.ScaleType.Fit})
		else
			-- curinga do baralho, desenhado: chapéu de três pontas, rosto e sorriso
			local function forma(x, y, w, h, cor, rot, raio)
				local f = criar("Frame", bola, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y),
					Size = UDim2.fromOffset(w, h), BackgroundColor3 = cor, BorderSizePixel = 0, Rotation = rot or 0})
				arredondar(f, raio or math.floor(math.min(w, h) / 2))
				return f
			end
			local branco, preto = Color3.fromRGB(245, 240, 230), Color3.fromRGB(20, 12, 28)
			local verm = Color3.fromRGB(220, 30, 60)
			forma(36, 36, 16, 44, ROXO, -50, 7)
			forma(60, 26, 16, 44, LIMA, 0, 7)
			forma(84, 36, 16, 44, ROXO, 50, 7)
			for _, p in {{19, 22}, {60, 6}, {101, 22}} do forma(p[1], p[2], 11, 11, Color3.fromRGB(255, 205, 60)) end
			forma(60, 71, 58, 58, branco)
			forma(60, 46, 56, 12, verm)
			forma(49, 66, 11, 11, preto, 45, 2)
			forma(71, 66, 11, 11, preto, 45, 2)
			forma(60, 77, 9, 9, verm)
			for n = -4, 4 do forma(60 + n * 5, 91 - (n * n) // 2, 7, 6, verm) end
			for n = -2, 2 do forma(60 + n * 17, 104 - math.abs(n) * 3, 18, 18, n % 2 == 0 and ROXO or LIMA, 45, 3) end
		end
		local esc = criar("UIScale", bola, {Scale = 0})
		local conn = RunService.RenderStepped:Connect(function(dt) giro.Rotation = (giro.Rotation + dt * 220) % 360 end)

		local titulo = rotulo("HENRY HUB", 20, 50, 42, Color3.new(1, 1, 1), Enum.Font.GothamBlack)
		titulo.MaxVisibleGraphemes = 0
		criar("UIStroke", titulo, {Color = ROXO, Thickness = 2})
		local nome = rotulo("Bem-vindo, " .. jogador.DisplayName, 58, 22, 15, LIMA, Enum.Font.GothamMedium)
		nome.TextTransparency = 1
		local etapa = rotulo("", 108, 18, 12, Color3.fromRGB(170, 160, 190), Enum.Font.Gotham)
		local barra = criar("Frame", raiz, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 90),
			Size = UDim2.fromOffset(240, 8), BackgroundColor3 = Color3.fromRGB(40, 30, 58), BorderSizePixel = 0})
		arredondar(barra, 4)
		local cheio = criar("Frame", barra, {Size = UDim2.fromScale(0, 1), BackgroundColor3 = LIMA, BorderSizePixel = 0})
		arredondar(cheio, 4)
		rotulo("toque ou clique para pular", 170, 18, 11, Color3.fromRGB(130, 120, 150), Enum.Font.Gotham)

		animar(raiz, 0.35, {GroupTransparency = 0})
		animar(esc, 0.6, {Scale = 1}, Enum.EasingStyle.Back)
		bola.Rotation = -360
		animar(bola, 0.8, {Rotation = 0}, Enum.EasingStyle.Back)
		esperar(0.5)
		for i = 1, 9 do
			if pulou then break end
			titulo.MaxVisibleGraphemes = i
			esperar(0.07)
		end
		animar(nome, 0.4, {TextTransparency = 0})
		for i, t in {"Carregando gráficos...", "Preparando skins...", "Ligando extras...", "Tudo pronto!"} do
			if pulou then break end
			etapa.Text = t
			animar(cheio, 0.45, {Size = UDim2.fromScale(i / 4, 1)})
			esperar(0.55)
		end

		if not pulou then animar(esc, 0.35, {Scale = 1.25}, Enum.EasingStyle.Back) end
		esperar(0.35)
		animar(raiz, 0.4, {GroupTransparency = 1})
		task.wait(0.42)
		conn:Disconnect()
		ig:Destroy()
		introAtiva = false
	end
end

-- ===== LIGA/DESLIGA AS OPÇÕES =====
-- aplica a otimização em um objeto (com proteção contra erros)
local function aplicar(op, v)
	if not (op.ligado and op.filtro) or op.salvos[v] ~= nil then return end
	local ok, bom = pcall(op.filtro, v)
	if not (ok and bom) then return end
	local ok2, antigo = pcall(function() return v[op.prop] end)
	if not ok2 then return end
	op.salvos[v] = antigo
	pcall(function() v[op.prop] = op.valor end)
end

-- varre o mapa em lotes, sem travar o jogo ao ligar
local function varrer(op)
	task.spawn(function()
		local n = 0
		for _, v in workspace:GetDescendants() do
			if not op.ligado then return end
			aplicar(op, v)
			n += 1
			if n % 500 == 0 then task.wait() end
		end
		for _, v in Lighting:GetDescendants() do
			if not op.ligado then return end
			aplicar(op, v)
		end
	end)
end

local atualizarTudo = function() end
local autoDisparado, baixos = false, 0

local function definir(op, ligado, auto)
	if op.ligado == ligado then return end
	op.ligado = ligado
	op.porAuto = auto and ligado or false
	if ligado and op.estilo then
		for _, outro in opcoes do
			if outro ~= op and outro.estilo and outro.ligado then definir(outro, false) end
		end
	end
	TweenService:Create(op.interruptor, TweenInfo.new(0.2), {BackgroundColor3 = ligado and VERDE or CINZA}):Play()
	TweenService:Create(op.bola, TweenInfo.new(0.2), {Position = UDim2.fromOffset(ligado and 22 or 2, 2)}):Play()

	if op.rastro then
		ligadoRastro = ligado
		rastro(ligado)
		atualizarTudo()
		return
	end

	-- opções que ligam outras junto (e desligam só o que elas mesmas ligaram)
	if op.depende then
		if ligado then
			op.auto = {}
			for _, nome in op.depende do
				local sub = porNome[nome]
				if sub and not sub.ligado then
					definir(sub, true, true)
					table.insert(op.auto, sub)
				end
			end
		else
			for _, sub in op.auto or {} do
				if sub.porAuto then definir(sub, false, true) end
			end
			op.auto = {}
		end
	end

	if op.introOp then
		atualizarTudo()
		salvar()
		return
	end

	if op.visual then
		visual(op.visual, ligado)
		atualizarTudo()
		salvar()
		return
	end

	if op.congelaOp then
		contador(ligado)
		atualizarTudo()
		salvar()
		return
	end

	if op.automatico then
		autoDisparado, baixos = false, 0
		if ligado then aviso("Liga o anti lag sozinho se o FPS cair de " .. FPS_AUTO) end
		atualizarTudo()
		salvar()
		return
	end

	if op.raioTrilha then
		ligadoRaio = ligado
		trilhaRaio(ligado)
		atualizarTudo()
		salvar()
		return
	end

	if op.hitbox then
		ligadoHitbox = ligado
		hitboxTodos(ligado)
		aviso(ligado and "Hitbox ligada (só na sua tela)" or "Hitbox desligada")
		atualizarTudo()
		salvar()
		return
	end

	if op.blocos then blocosLuz(ligado) end

	if op.massinha then
		massinha(ligado)
	end

	if op.ultra then
		ultraExtra(ligado)
		if ligado and not auto then aviso("ULTRA: gráficos removidos e skin branca (volta ao desligar)") end
	end

	if op.petsLeves then
		ligadoPets = ligado
		local n = petsLeves(ligado)
		if ligado and not auto then
			aviso(n > 0 and ("Pets simplificados: " .. n .. " peças")
				or "Não achei pets (edite NOMES_PET com o nome do seu jogo)")
		end
	end

	if op.booster then
		terreno(ligado)
		if ligado then
			if setfpscap then
				local ok = pcall(setfpscap, META_FPS)
				if ok then
					capAtual = META_FPS
					if not auto then aviso("Limite de FPS configurado: " .. META_FPS) end
				else
					aviso("Não consegui liberar o limite de FPS")
				end
			else
				aviso("Seu executor não tem setfpscap: o FPS fica limitado")
			end
		elseif setfpscap and capAtual then
			pcall(setfpscap, 60)
			capAtual = nil
		end
	end

	if op.qualidade then graficosMinimos(ligado) end

	if op.sombras then Lighting.GlobalShadows = not ligado and sombrasOriginais end
	if op.neblina then Lighting.FogEnd = ligado and 1e6 or neblinaOriginal end

	if op.filtro then
		if ligado then
			varrer(op)
		else
			for v, antigo in op.salvos do
				if v.Parent then pcall(function() v[op.prop] = antigo end) end
			end
			table.clear(op.salvos)
		end
	end

	-- o rastro liga e desliga junto com o anti lag (ignora o que foi ligado automaticamente)
	local algum = false
	for _, o in opcoes do
		if o.anti and o.ligado and not o.porAuto then algum = true end
	end
	for _, o in opcoes do
		if o.rastro then definir(o, algum, true) end
	end

	atualizarTudo()
	salvar()
end

-- monta as linhas de cada aba
local yAba, secaoAba = {}, {}
for _, n in ABAS do yAba[n] = 8 end
yAba["Otimizar"] = 54 -- espaço do botão "Ativar tudo"

for _, op in opcoes do
	op.ligado = false
	op.salvos = setmetatable({}, {__mode = "k"})
	local pag = paginas[op.aba]

	if op.secao and secaoAba[op.aba] ~= op.secao then
		secaoAba[op.aba] = op.secao
		local h = texto("TextLabel", pag, string.upper(op.secao), UDim2.fromOffset(14, yAba[op.aba]), UDim2.fromOffset(CW, 18))
		h.TextSize = 11
		h.Font = Enum.Font.GothamBold
		h.TextColor3 = VERDE
		yAba[op.aba] += 22
	end

	local y = yAba[op.aba]
	local cartao = criar("Frame", pag, {Position = UDim2.fromOffset(8, y - 4), Size = UDim2.fromOffset(LARGURA - 16, 38),
		BackgroundColor3 = Color3.fromRGB(18, 48, 26), BorderSizePixel = 0})
	arredondar(cartao, 9)
	criar("UIStroke", cartao, {Color = Color3.fromRGB(40, 120, 52), Thickness = 1})
	local rotulo = texto("TextLabel", pag, op.nome, UDim2.fromOffset(14, y), UDim2.fromOffset(200, 30))
	if op.ultra then
		rotulo.Font = Enum.Font.GothamBold
		rotulo.TextColor3 = Color3.fromRGB(255, 120, 90)
	end
	op.interruptor = criar("TextButton", pag, {Text = "", Position = UDim2.fromOffset(LARGURA - 58, y + 3),
		Size = UDim2.fromOffset(44, 24), BackgroundColor3 = CINZA})
	arredondar(op.interruptor, 12)
	op.bola = criar("Frame", op.interruptor, {Position = UDim2.fromOffset(2, 2), Size = UDim2.fromOffset(20, 20),
		BackgroundColor3 = Color3.new(1, 1, 1)})
	arredondar(op.bola, 10)
	op.interruptor.Activated:Connect(function() definir(op, not op.ligado) end)
	yAba[op.aba] += 44
end

-- botão para desligar todos os gráficos e filtros de uma vez
do
	local normal = botao(paginas["Visual"], "↺ Voltar ao gráfico normal", 14, yAba["Visual"] + 6, CINZA)
	yAba["Visual"] += 46
	normal.Activated:Connect(function()
		for _, op in opcoes do
			if op.estilo or op.visual or op.blocos or op.massinha then definir(op, false) end
		end
	end)
end

-- botão "Ativar tudo" (aba Otimizar)
local tudo = botao(paginas["Otimizar"], "Ativar tudo", 14, 8, VERDE)
tudo.TextColor3 = Color3.new(1, 1, 1)
atualizarTudo = function()
	local todos = true
	for _, op in opcoes do
		if op.anti and not op.ligado then todos = false end
	end
	tudo.Text = todos and "Desativar tudo" or "Ativar tudo"
end

local function alternarTudo()
	local ligar = tudo.Text == "Ativar tudo"
	carregandoConfig = true
	for _, op in opcoes do
		if op.anti then definir(op, ligar) end
	end
	carregandoConfig = false
	salvar()
	atualizarTudo()
end
tudo.Activated:Connect(alternarTudo)

-- ===== ABA EXTRAS (animações, intro e teclas) =====
local executarAnimacoes
local campoDuracaoMedusa

do
	local animBtn

	-- Não baixa nem executa código remoto. Isso evita que um arquivo de terceiros
	-- tenha acesso ao executor e aos dados/sessão do jogador.
	function executarAnimacoes()
		aviso("Os emotes estão disponíveis nos botões da lista abaixo.")
		if animBtn then
			animBtn.Text = "🎭 Emotes na lista abaixo"
			task.delay(3, function()
				if animBtn and animBtn.Parent then animBtn.Text = "🕺 Henry animações  [K]" end
			end)
		end
	end

	local pag = paginas["Extras"]
	local h = texto("TextLabel", pag, "EMOTES E INTRO", UDim2.fromOffset(14, yAba["Extras"] + 6), UDim2.fromOffset(CW, 18))
	h.TextSize = 11
	h.Font = Enum.Font.GothamBold
	h.TextColor3 = VERDE
	yAba["Extras"] += 28

	animBtn = botao(pag, "🕺 Henry animações  [K]", 14, yAba["Extras"], Color3.fromRGB(185, 34, 34))
	yAba["Extras"] += 42
	animBtn.Activated:Connect(executarAnimacoes)


	-- ===== FREECAM: câmera livre, sem mover o personagem =====
	local freecamAtiva = false
	local freecamBtn
	local freecamConn
	local cameraSalva
	local raizPresa, presaAntes
	local teclasFreecam = {}
	local toqueFreecam = {}
	local yaw, pitch = 0, 0
	local velocidadeFreecam = 55
	local painelFreecam
	local function encerrarFreecam()
		freecamAtiva = false
		if freecamConn then freecamConn:Disconnect(); freecamConn = nil end
		table.clear(teclasFreecam)
		table.clear(toqueFreecam)
		if painelFreecam then painelFreecam.Visible = false end
		if raizPresa and raizPresa.Parent then raizPresa.Anchored = presaAntes end
		raizPresa = nil
		local cam = workspace.CurrentCamera
		if cam and cameraSalva then
			cam.CameraType = cameraSalva.tipo
			cam.CameraSubject = cameraSalva.subject
			cam.CFrame = cameraSalva.cframe
			cam.FieldOfView = cameraSalva.fov
			cameraSalva = nil
		end
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		if freecamBtn then freecamBtn.Text = "🎥 Freecam: DESATIVADA"; freecamBtn.BackgroundColor3 = CINZA end
	end
	local function iniciarFreecam()
		local cam = workspace.CurrentCamera
		if not cam then return end
		cameraSalva = {tipo = cam.CameraType, subject = cam.CameraSubject, cframe = cam.CFrame, fov = cam.FieldOfView}
		yaw, pitch = select(2, cam.CFrame:ToOrientation()), select(1, cam.CFrame:ToOrientation())
		freecamAtiva = true
		raizPresa = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		if raizPresa then presaAntes = raizPresa.Anchored; raizPresa.Anchored = true end
		cam.CameraType = Enum.CameraType.Scriptable
		if painelFreecam then painelFreecam.Visible = true end
		if freecamBtn then freecamBtn.Text = "✓ Freecam: ATIVADA"; freecamBtn.BackgroundColor3 = VERDE end
		local ultimaPos = UserInputService:GetMouseLocation()
		freecamConn = RunService.RenderStepped:Connect(function(dt)
			local c = workspace.CurrentCamera
			if not freecamAtiva or not c then return end
			local move = Vector3.zero
			if teclasFreecam.W or teclasFreecam.Up then move += Vector3.new(0,0,-1) end
			if teclasFreecam.S or teclasFreecam.Down then move += Vector3.new(0,0,1) end
			if teclasFreecam.A or teclasFreecam.Left then move += Vector3.new(-1,0,0) end
			if teclasFreecam.D or teclasFreecam.Right then move += Vector3.new(1,0,0) end
			if teclasFreecam.Space or teclasFreecam.Upward then move += Vector3.new(0,1,0) end
			if teclasFreecam.LeftControl or teclasFreecam.Downward then move += Vector3.new(0,-1,0) end
			local cf = CFrame.new(c.CFrame.Position) * CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
			if move.Magnitude > 0 then c.CFrame = cf + cf:VectorToWorldSpace(move.Unit) * velocidadeFreecam * dt else c.CFrame = cf end
		end)
	end
	local function alternarFreecam()
		if freecamAtiva then encerrarFreecam() else iniciarFreecam() end
	end
	freecamBtn = botao(pag, "🎥 Freecam: DESATIVADA", 14, yAba["Extras"], CINZA)
	yAba["Extras"] += 42
	freecamBtn.Activated:Connect(alternarFreecam)
	-- Teclas WASD/Space/Ctrl no PC; arraste na tela para olhar no celular.
	ligarSinal(UserInputService.InputBegan, function(inputObj, processado)
		if not freecamAtiva or UserInputService:GetFocusedTextBox() then return end
		local n = inputObj.KeyCode.Name
		if n == "W" or n == "A" or n == "S" or n == "D" or n == "Space" or n == "LeftControl" or n == "Up" or n == "Down" or n == "Left" or n == "Right" then teclasFreecam[n] = true end
	end)
	ligarSinal(UserInputService.InputEnded, function(inputObj)
		local n = inputObj.KeyCode.Name
		teclasFreecam[n] = nil
	end)
	ligarSinal(UserInputService.InputChanged, function(inputObj, processado)
		if not freecamAtiva then return end
		if inputObj.UserInputType == Enum.UserInputType.MouseMovement then
			if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
				UserInputService.MouseBehavior = Enum.MouseBehavior.Default
				return
			end
			UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
			yaw -= inputObj.Delta.X * 0.0025
			pitch = math.clamp(pitch - inputObj.Delta.Y * 0.0025, -1.45, 1.45)
		elseif inputObj.UserInputType == Enum.UserInputType.Touch and not processado then
			yaw -= inputObj.Delta.X * 0.004
			pitch = math.clamp(pitch - inputObj.Delta.Y * 0.004, -1.45, 1.45)
		end
	end)
	-- D-pad na tela: mantenha pressionado para mover em dispositivos móveis.
	painelFreecam = criar("Frame", gui, {Name = "HenryFreecamControls", AnchorPoint = Vector2.new(1,1), Position = UDim2.new(1,-18,1,-24), Size = UDim2.fromOffset(174,132), BackgroundColor3 = FUNDO, BackgroundTransparency = 0.15, Visible = false})
	arredondar(painelFreecam, 10)
	local function botaoMov(txt, x, y, chave)
		local b = criar("TextButton", painelFreecam, {Position = UDim2.fromOffset(x,y), Size = UDim2.fromOffset(48,38), BackgroundColor3 = CINZA, Text = txt, TextColor3 = Color3.new(1,1,1), Font = Enum.Font.GothamBold, TextSize = 16})
		arredondar(b, 8)
		b.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then teclasFreecam[chave] = true end end)
		b.InputEnded:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then teclasFreecam[chave] = nil end end)
	end
	botaoMov("↑", 62, 4, "W")
	botaoMov("←", 10, 46, "A")
	botaoMov("↓", 62, 46, "S")
	botaoMov("→", 114, 46, "D")
	botaoMov("+", 10, 88, "Space")
	botaoMov("−", 114, 88, "LeftControl")
	-- guarda referência para mostrar/esconder os controles
	local fecharFreecam = encerrarFreecam
	gui.Destroying:Connect(fecharFreecam)
	ligarSinal(jogador.CharacterAdded, function() if freecamAtiva then fecharFreecam() end end)

	-- ===== ANIMAÇÕES AVULSAS (animações padrão do Roblox) =====
	do
		-- nome, id R15, id R6, repete
		local LISTA = {
			{"👋 Acenar", 507770239, 128777973, false},
			{"👉 Apontar", 507770453, 128853357, false},
			{"😂 Rir", 507770818, 129423131, false},
			{"🎉 Comemorar", 507770677, 129423030, false},
			{"💃 Dança 1", 507771019, 182435998, true},
			{"🕺 Dança 2", 507776043, 182436842, true},
			{"🪩 Dança 3", 507777268, 182436935, true},
			{"🙌 Eba!", 507770677, 129423030, false},
			{"😆 Gargalhar", 507770818, 129423131, false},
			{"👉 Mostrar", 507770453, 128853357, false},
			{"👋 Aceno longo", 507770239, 128777973, true},
		}
		local faixa

		local function parar()
			if faixa then pcall(function() faixa:Stop() faixa:Destroy() end) faixa = nil end
		end

		local function tocar(item)
			parar()
			local hum = humanoide()
			if not hum then aviso("Sem personagem") return end
			local anim = Instance.new("Animation")
			anim.AnimationId = "rbxassetid://" .. (hum.RigType == Enum.HumanoidRigType.R15 and item[2] or item[3])
			local animator = hum:FindFirstChildOfClass("Animator") or hum
			local ok, t = pcall(function() return animator:LoadAnimation(anim) end)
			if not ok then aviso("Não consegui carregar a animação") return end
			faixa = t
			faixa.Priority = Enum.AnimationPriority.Action
			faixa.Looped = item[4]
			faixa:Play()
		end

		local titulo = texto("TextLabel", pag, "ANIMAÇÕES AVULSAS", UDim2.fromOffset(14, yAba["Extras"] + 3), UDim2.fromOffset(CW, 18))
		titulo.TextSize = 11
		titulo.Font = Enum.Font.GothamBold
		titulo.TextColor3 = VERDE
		yAba["Extras"] += 25

		for _, item in LISTA do
			local b = botao(pag, item[1], 14, yAba["Extras"], CINZA)
			b.Activated:Connect(function() tocar(item) end)
			yAba["Extras"] += 40
		end
		local bParar = botao(pag, "⏹ Parar animação", 14, yAba["Extras"], Color3.fromRGB(185, 34, 34))
		bParar.Activated:Connect(parar)
		yAba["Extras"] += 46

		-- andar ou renascer interrompe a animação
		ligarSinal(RunService.Heartbeat, function()
			local hum = faixa and humanoide()
			if hum and hum.MoveDirection.Magnitude > 0 then parar() end
		end)
		ligarSinal(jogador.CharacterAdded, parar)
		gui.Destroying:Connect(parar)
	end

	local verIntro = botao(pag, "▶ Ver intro", 14, yAba["Extras"], Color3.fromRGB(110, 40, 160))
	yAba["Extras"] += 42
	verIntro.Activated:Connect(tocarIntro)

	local medusaLabel = texto("TextLabel", pag, "TEMPO DA MEDUSA (segundos)", UDim2.fromOffset(14, yAba["Extras"] + 3), UDim2.fromOffset(CW, 18))
	medusaLabel.TextSize = 11
	medusaLabel.Font = Enum.Font.GothamBold
	medusaLabel.TextColor3 = VERDE
	yAba["Extras"] += 25
	local duracaoBox = criar("TextBox", pag, {Position = UDim2.fromOffset(14, yAba["Extras"]), Size = UDim2.fromOffset(CW, 32),
		BackgroundColor3 = Color3.fromRGB(18, 48, 26), TextColor3 = Color3.new(1, 1, 1),
		PlaceholderText = "Duração em segundos (1 a 60)", Text = tostring(DURACAO_CONGELA),
		ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 13})
	arredondar(duracaoBox, 8)
	campoDuracaoMedusa = duracaoBox
	duracaoBox.FocusLost:Connect(function()
		local n = tonumber(duracaoBox.Text)
		if n then
			DURACAO_CONGELA = math.clamp(n, 1, 60)
			duracaoBox.Text = tostring(DURACAO_CONGELA)
			salvar()
			aviso("Tempo da Medusa: " .. DURACAO_CONGELA .. "s")
		else
			duracaoBox.Text = tostring(DURACAO_CONGELA)
			aviso("Digite um número entre 1 e 60")
		end
	end)
	yAba["Extras"] += 40

	local h2 = texto("TextLabel", pag, "TECLAS DO PC", UDim2.fromOffset(14, yAba["Extras"] + 4), UDim2.fromOffset(CW, 18))
	h2.TextSize = 11
	h2.Font = Enum.Font.GothamBold
	h2.TextColor3 = VERDE
	yAba["Extras"] += 26
	local info = texto("TextLabel", pag,
		"RightShift: esconde/mostra o hub\nK: animações | J: anti lag\nU: MODO ULTRA\nFreecam: WASD + mouse (PC) ou D-pad/toque (celular)",
		UDim2.fromOffset(14, yAba["Extras"]), UDim2.fromOffset(CW, 82))
	info.TextSize = 12
	info.TextYAlignment = Enum.TextYAlignment.Top
	info.TextColor3 = Color3.fromRGB(170, 175, 195)
	yAba["Extras"] += 88
end

-- ===== SILENCIAR SONS E RELÓGIO =====
local restaurarSons
;(function()
	local pag = paginas["Extras"]
	local mudo, volumes = false, {}
	local function calar(v)
		if v:IsA("Sound") and volumes[v] == nil then
			volumes[v] = v.Volume
			v.Volume = 0
		end
	end
	local bSom = botao(pag, "Silenciar sons: OFF", 14, yAba["Extras"] + 6, CINZA)
	function restaurarSons()
		mudo = false
		for som, volume in volumes do
			pcall(function() som.Volume = volume end)
		end
		table.clear(volumes)
		bSom.Text = "Silenciar sons: OFF"
	end
	bSom.Activated:Connect(function()
		if mudo then restaurarSons() return end
		mudo = true
		bSom.Text = "Silenciar sons: ON"
		for _, raiz in {workspace, game:GetService("SoundService"), jogador:FindFirstChild("PlayerGui")} do
			for _, v in raiz:GetDescendants() do calar(v) end
		end
	end)
	for _, raiz in {workspace, game:GetService("SoundService"), jogador:FindFirstChild("PlayerGui")} do
		ligarSinal(raiz.DescendantAdded, function(v)
			if mudo then calar(v) end
		end)
	end

	local relogio = texto("TextLabel", gui, "", UDim2.new(1, -262, 0, 42), UDim2.fromOffset(252, 24))
	relogio.BackgroundColor3, relogio.BackgroundTransparency = FUNDO, 0.15
	relogio.TextXAlignment = Enum.TextXAlignment.Center
	relogio.TextSize = 12
	relogio.Visible = false
	arredondar(relogio, 8)
	local bRel = botao(pag, "Relógio e tempo de jogo: OFF", 14, yAba["Extras"] + 46, CINZA)
	local inicio = os.clock()
	bRel.Activated:Connect(function()
		relogio.Visible = not relogio.Visible
		bRel.Text = "Relógio e tempo de jogo: " .. (relogio.Visible and "ON" or "OFF")
		task.spawn(function()
			while relogio.Visible and relogio.Parent do
				local t = math.floor(os.clock() - inicio)
				relogio.Text = os.date("%H:%M") .. "  •  sessão "
					.. string.format("%02d:%02d:%02d", t // 3600, t // 60 % 60, t % 60)
				task.wait(1)
			end
		end)
	end)
	yAba["Extras"] += 86
end)()

-- ===== ESP (só pinta os personagens; não atravessa parede) =====
local restaurarCores
;(function()
	local ligado, salvos = false, {}
	local b = botao(paginas["Extras"], "ESP (colorir pessoas): OFF", 14, yAba["Extras"] + 6, CINZA)
	local function devolver()
		for p, cor in salvos do
			pcall(function() p.Color = cor end)
		end
		table.clear(salvos)
	end
	function restaurarCores()
		ligado = false
		jogador:SetAttribute("HubESP", nil)
		devolver()
		b.Text = "ESP (colorir pessoas): OFF"
	end
	b.Activated:Connect(function()
		if ligado then restaurarCores() return end
		ligado = true
		jogador:SetAttribute("HubESP", true)
		b.Text = "ESP (colorir pessoas): ON"
		task.spawn(function()
			while ligado and gui.Parent do
				for i, pl in game:GetService("Players"):GetPlayers() do
					if pl ~= jogador and pl.Character then
						local cor = Color3.fromHSV((i * 0.17) % 1, 0.85, 1)
						for _, p in pl.Character:GetDescendants() do
							if p:IsA("BasePart") then
								if salvos[p] == nil then salvos[p] = p.Color end
								p.Color = cor
							end
						end
					end
				end
				task.wait(1)
			end
		end)
	end)
	yAba["Extras"] += 46
end)()

-- ===== MIRA =====
;(function()
	local pag = paginas["Extras"]
	local bMira = botao(pag, "Mira no centro: OFF", 14, yAba["Extras"] + 6, CINZA)
	local mira = criar("Frame", gui, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(6, 6), BackgroundColor3 = Color3.fromRGB(60, 255, 130), BorderSizePixel = 0, Visible = false})
	arredondar(mira, 3)
	local function definirMira(v)
		mira.Visible = v
		bMira.Text = "Mira no centro: " .. (v and "ON" or "OFF")
	end
	if isfile and readfile and isfile("HenryHub_mira.txt") then
		pcall(function() definirMira(readfile("HenryHub_mira.txt") == "1") end)
	end
	bMira.Activated:Connect(function()
		definirMira(not mira.Visible)
		if writefile then pcall(writefile, "HenryHub_mira.txt", mira.Visible and "1" or "0") end
	end)
	yAba["Extras"] += 46
end)()

-- ===== 5 FUNÇÕES EXTRAS =====
local restaurarMais
;(function()
	local pag = paginas["Extras"]
	local function novo(t)
		local b = botao(pag, t, 14, yAba["Extras"] + 6, CINZA)
		yAba["Extras"] += 40
		return b
	end

	-- 1. modo foto
	local escondidas = {}
	local bFoto = novo("Modo foto (esconder telas)")
	local voltar = criar("TextButton", gui, {Position = UDim2.new(1, -70, 0, 70), Size = UDim2.fromOffset(60, 30),
		Text = "Voltar", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1),
		BackgroundColor3 = VERDE, BackgroundTransparency = 0.3, BorderSizePixel = 0, Visible = false})
	arredondar(voltar, 8)
	local janelaAntes = true
	local function sairFoto()
		if not voltar.Visible then return end
		for tela in escondidas do pcall(function() tela.Enabled = true end) end
		table.clear(escondidas)
		pcall(function() game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, true) end)
		janela.Visible = janelaAntes
		voltar.Visible = false
	end
	bFoto.Activated:Connect(function()
		for _, tela in jogador.PlayerGui:GetChildren() do
			if tela:IsA("ScreenGui") and tela ~= gui and tela.Name ~= "TouchGui" and tela.Enabled then
				escondidas[tela] = true
				tela.Enabled = false
			end
		end
		pcall(function() game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false) end)
		janelaAntes = janela.Visible
		janela.Visible = false
		voltar.Visible = true
	end)
	voltar.Activated:Connect(sairFoto)

	-- 2. sempre de dia
	local bDia = novo("Sempre de dia: OFF")
	local dia, horaAntes = false, nil
	local function desligarDia()
		if dia then Lighting.ClockTime = horaAntes end
		dia = false
		bDia.Text = "Sempre de dia: OFF"
	end
	bDia.Activated:Connect(function()
		if dia then desligarDia() return end
		dia, horaAntes = true, Lighting.ClockTime
		bDia.Text = "Sempre de dia: ON"
	end)
	ligarSinal(game:GetService("RunService").Heartbeat, function()
		if dia then Lighting.ClockTime = 14 end
	end)

	-- 3. cronômetro
	local bCrono = novo("Cronômetro: iniciar")
	local desde
	bCrono.Activated:Connect(function()
		if desde then
			bCrono.Text = string.format("Tempo: %.1f s (tocar reinicia)", os.clock() - desde)
			desde = nil
		else
			desde = os.clock()
		end
	end)
	ligarSinal(game:GetService("RunService").Heartbeat, function()
		if desde then bCrono.Text = string.format("Parar: %.1f s", os.clock() - desde) end
	end)

	-- 4. entrar de novo no mesmo servidor
	local bVoltar = novo("Reentrar no servidor")
	local confirmar = 0
	bVoltar.Activated:Connect(function()
		if os.clock() - confirmar > 3 then
			confirmar = os.clock()
			bVoltar.Text = "Toque de novo para confirmar"
			task.delay(3, function() bVoltar.Text = "Reentrar no servidor" end)
			return
		end
		pcall(function()
			game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, jogador)
		end)
	end)

	-- 5. copiar o ID do servidor
	local bCopiar = novo("Copiar ID do servidor")
	bCopiar.Activated:Connect(function()
		if setclipboard then
			setclipboard(game.JobId)
			aviso("ID do servidor copiado")
		else
			aviso("Seu executor não permite copiar")
		end
	end)

	function restaurarMais()
		sairFoto()
		desligarDia()
		desde = nil
	end
end)()

-- ===== 5 OPÇÕES DE ANTI LAG =====
local restaurarLeves
;(function()
	local Players = game:GetService("Players")
	local opc, salvos = {}, {anim = {}, roupa = {}, nome = {}}

	local function outros(fn)
		for _, pl in Players:GetPlayers() do
			if pl ~= jogador and pl.Character then pcall(fn, pl.Character) end
		end
	end
	local function visivel(valor)
		outros(function(c)
			for _, d in c:GetDescendants() do
				if d:IsA("BasePart") then d.LocalTransparencyModifier = valor end
			end
		end)
	end
	local aplicar = {
		anim = function()
			outros(function(c)
				for _, d in c:GetDescendants() do
					if d:IsA("Animator") then
						for _, t in d:GetPlayingAnimationTracks() do
							if salvos.anim[t] == nil then salvos.anim[t] = t.Speed end
							t:AdjustSpeed(0)
						end
					end
				end
			end)
		end,
		sumir = function() visivel(1) end,
		roupa = function()
			outros(function(c)
				for _, d in c:GetDescendants() do
					local prop = d:IsA("Shirt") and "ShirtTemplate" or d:IsA("Pants") and "PantsTemplate"
						or d:IsA("ShirtGraphic") and "Graphic"
					if prop and d[prop] ~= "" then
						salvos.roupa[d] = {prop, d[prop]}
						d[prop] = ""
					end
				end
			end)
		end,
		nome = function()
			outros(function(c)
				local h = c:FindFirstChildOfClass("Humanoid")
				if h then
					if salvos.nome[h] == nil then salvos.nome[h] = h.DisplayDistanceType end
					h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				end
			end)
		end,
		bateria = function() if setfpscap then pcall(setfpscap, 30) end end,
	}
	local desfazer = {
		anim = function()
			for t, v in salvos.anim do pcall(function() t:AdjustSpeed(v) end) end
			table.clear(salvos.anim)
		end,
		sumir = function() visivel(0) end,
		roupa = function()
			for d, v in salvos.roupa do pcall(function() d[v[1]] = v[2] end) end
			table.clear(salvos.roupa)
		end,
		nome = function()
			for h, v in salvos.nome do pcall(function() h.DisplayDistanceType = v end) end
			table.clear(salvos.nome)
		end,
		bateria = function() if setfpscap then pcall(setfpscap, 60) end end,
	}
	local botoes = {}
	local function definir(chave, nome, v)
		opc[chave] = v
		botoes[chave].Text = nome .. (v and ": ON" or ": OFF")
		pcall(v and aplicar[chave] or desfazer[chave])
	end
	local lista = {{"anim", "Parar animações dos outros"}, {"sumir", "Esconder jogadores"},
		{"roupa", "Tirar roupas dos outros"}, {"nome", "Esconder nomes e vida"}, {"bateria", "Economia (30 FPS)"}}
	for _, item in lista do
		local chave, nome = item[1], item[2]
		botoes[chave] = botao(paginas["Extras"], nome .. ": OFF", 14, yAba["Extras"] + 6, CINZA)
		yAba["Extras"] += 40
		botoes[chave].Activated:Connect(function() definir(chave, nome, not opc[chave]) end)
	end
	task.spawn(function()
		while gui.Parent do
			for chave, v in opc do
				if v and chave ~= "bateria" then pcall(aplicar[chave]) end
			end
			task.wait(1)
		end
	end)
	function restaurarLeves()
		for _, item in lista do
			if opc[item[1]] then definir(item[1], item[2], false) end
		end
	end
end)()

-- ===== 10 FUNÇÕES =====
local restaurarDez
;(function()
	local RS = game:GetService("RunService")
	local ligados, lista, criados = {}, {}, {}
	local function opcao(nome, ligar, desligar)
		local b = botao(paginas["Extras"], nome .. ": OFF", 14, yAba["Extras"] + 6, CINZA)
		yAba["Extras"] += 40
		local i = #lista + 1
		local function definir(v)
			ligados[i] = v
			b.Text = nome .. (v and ": ON" or ": OFF")
			pcall(v and ligar or desligar)
		end
		lista[i] = definir
		b.Activated:Connect(function() definir(not ligados[i]) end)
	end

	-- filtros de cor (cada um cria e apaga o seu)
	local function filtro(nome, props)
		opcao(nome, function()
			local c = Instance.new("ColorCorrectionEffect")
			for k, v in props do c[k] = v end
			c.Parent = workspace.CurrentCamera
			criados[nome] = c
		end, function()
			if criados[nome] then criados[nome]:Destroy() end
		end)
	end
	filtro("Mais brilho", {Brightness = 0.1, Contrast = 0.05})
	filtro("Preto e branco", {Saturation = -1})
	filtro("Tela suave (noite)", {TintColor = Color3.fromRGB(255, 220, 180)})

	local horaAntes
	opcao("Sempre de noite", function()
		horaAntes = Lighting.ClockTime
		Lighting.ClockTime = 0
	end, function() Lighting.ClockTime = horaAntes end)

	local neblina
	opcao("Sem neblina", function()
		neblina = {Lighting.FogEnd, {}}
		Lighting.FogEnd = 1e6
		for _, a in Lighting:GetChildren() do
			if a:IsA("Atmosphere") then
				neblina[2][a] = a.Density
				a.Density = 0
			end
		end
	end, function()
		Lighting.FogEnd = neblina[1]
		for a, d in neblina[2] do a.Density = d end
	end)

	local barras = {}
	opcao("Barras de cinema", function()
		for _, y in {0, 1} do
			table.insert(barras, criar("Frame", gui, {AnchorPoint = Vector2.new(0, y), Position = UDim2.fromScale(0, y),
				Size = UDim2.fromScale(1, 0.1), BackgroundColor3 = Color3.new(), BorderSizePixel = 0, ZIndex = 0}))
		end
	end, function()
		for _, f in barras do f:Destroy() end
		table.clear(barras)
	end)

	-- informações na tela
	local hud = texto("TextLabel", gui, "", UDim2.new(0, 10, 1, -70), UDim2.fromOffset(250, 58))
	hud.BackgroundColor3, hud.BackgroundTransparency = FUNDO, 0.2
	hud.TextSize, hud.Visible = 12, false
	hud.TextXAlignment = Enum.TextXAlignment.Center
	arredondar(hud, 8)
	local info = {}
	for _, item in {{"pos", "Mostrar coordenadas"}, {"vel", "Mostrar velocidade"}, {"qtd", "Jogadores no servidor"}} do
		opcao(item[2], function() info[item[1]] = true end, function() info[item[1]] = nil end)
	end
	local passou = 0
	ligarSinal(RS.Heartbeat, function(dt)
		passou += dt
		if passou < 0.3 then return end
		passou = 0
		local raiz = jogador.Character and jogador.Character:FindFirstChild("HumanoidRootPart")
		local linhas = {}
		if info.pos and raiz then
			local p = raiz.Position
			table.insert(linhas, string.format("X %.0f  Y %.0f  Z %.0f", p.X, p.Y, p.Z))
		end
		if info.vel and raiz then
			table.insert(linhas, string.format("Velocidade: %.0f", raiz.AssemblyLinearVelocity.Magnitude))
		end
		if info.qtd then
			table.insert(linhas, "Jogadores: " .. #game:GetService("Players"):GetPlayers())
		end
		hud.Text = table.concat(linhas, "\n")
		hud.Visible = #linhas > 0
	end)

	local pausaId = 0
	opcao("Lembrete de pausa (30 min)", function()
		pausaId += 1
		local id = pausaId
		task.spawn(function()
			while id == pausaId and gui.Parent do
				task.wait(1800)
				if id == pausaId then aviso("Já faz 30 minutos. Beba água e descanse um pouco!") end
			end
		end)
	end, function() pausaId += 1 end)

	function restaurarDez()
		for i, definir in lista do
			if ligados[i] then definir(false) end
		end
	end
end)()

-- ===== PERFIL, 6 FUNÇÕES E BUSCA =====
;(function()
	local pag = paginas["Extras"]
	local function linha(classe, t)
		local y = yAba["Extras"] + 6
		yAba["Extras"] += 40
		if classe == "botao" then return botao(pag, t, 14, y, CINZA) end
		local c = criar("TextBox", pag, {Position = UDim2.fromOffset(14, y), Size = UDim2.fromOffset(CW, 34),
			BackgroundColor3 = Color3.fromRGB(16, 48, 27), BorderSizePixel = 0, Text = "", PlaceholderText = t,
			ClearTextOnFocus = false, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamMedium, TextSize = 12})
		arredondar(c, 9)
		return c
	end

	-- busca: leva a lista até o botão procurado
	local busca = linha("caixa", "🔎 Buscar função...")
	busca.FocusLost:Connect(function()
		local termo = busca.Text:lower()
		if termo == "" then return end
		for _, o in pag:GetChildren() do
			if o:IsA("TextButton") and o.Text:lower():find(termo, 1, true) then
				pag.CanvasPosition = Vector2.new(0, math.max(0, o.Position.Y.Offset - 10))
				return
			end
		end
		aviso("Não achei nenhum botão com esse nome")
	end)

	-- 1. cartão com a foto de perfil, aparece junto com o menu
	local cartao = criar("TextButton", gui, {Position = UDim2.new(1, -190, 0, 110), Size = UDim2.fromOffset(180, 56),
		Text = "", AutoButtonColor = false, BackgroundColor3 = FUNDO, BorderSizePixel = 0})
	arredondar(cartao, 12)
	criar("UIStroke", cartao, {ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = VERDE, Thickness = 1.5})
	local foto = criar("ImageLabel", cartao, {Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(44, 44),
		BackgroundColor3 = Color3.fromRGB(16, 48, 27), BorderSizePixel = 0})
	arredondar(foto, 22)
	local n1 = texto("TextLabel", cartao, jogador.DisplayName, UDim2.fromOffset(56, 8), UDim2.fromOffset(118, 16))
	local n2 = texto("TextLabel", cartao, "@" .. jogador.Name, UDim2.fromOffset(56, 24), UDim2.fromOffset(118, 12))
	local n3 = texto("TextLabel", cartao, "Conta: " .. jogador.AccountAge .. " dias", UDim2.fromOffset(56, 38), UDim2.fromOffset(118, 12))
	n1.Font, n2.TextSize, n3.TextSize = Enum.Font.GothamBold, 10, 10
	task.spawn(function()
		local ok, img = pcall(function()
			return game:GetService("Players"):GetUserThumbnailAsync(jogador.UserId,
				Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
		end)
		if ok then foto.Image = img end
	end)
	local mostrarPerfil = true
	local bPerfil = linha("botao", "Foto de perfil: ON")
	local function atualizarPerfil()
		cartao.Visible = mostrarPerfil and janela.Visible
		bPerfil.Text = "Foto de perfil: " .. (mostrarPerfil and "ON" or "OFF")
	end
	bPerfil.Activated:Connect(function() mostrarPerfil = not mostrarPerfil; atualizarPerfil() end)
	ligarSinal(janela:GetPropertyChangedSignal("Visible"), atualizarPerfil)
	atualizarPerfil()

	-- 2. tamanho do menu
	local tamanhos, atual = {{"Normal", 1}, {"Pequeno", 0.85}, {"Grande", 1.1}}, 1
	local bTam = linha("botao", "Tamanho do menu: Normal")
	local escala = janela:FindFirstChildOfClass("UIScale")
	local base = escala.Scale
	bTam.Activated:Connect(function()
		atual = atual % #tamanhos + 1
		janela:SetAttribute("Zoom", tamanhos[atual][2])
		escala.Scale = base * tamanhos[atual][2]
		bTam.Text = "Tamanho do menu: " .. tamanhos[atual][1]
	end)

	-- 3. menu transparente
	local bTransp = linha("botao", "Menu transparente: OFF")
	bTransp.Activated:Connect(function()
		local ligar = janela.BackgroundTransparency < 0.2
		janela.BackgroundTransparency = ligar and 0.35 or 0
		bTransp.Text = "Menu transparente: " .. (ligar and "ON" or "OFF")
	end)

	-- 4. dado
	local bDado = linha("botao", "🎲 Rolar dado")
	bDado.Activated:Connect(function() bDado.Text = "🎲 Saiu " .. math.random(6) .. " (rolar de novo)" end)

	-- 5. bloco de notas salvo
	local notas = linha("caixa", "📝 Anotação (fica salva)")
	if isfile and readfile and isfile("HenryHub_notas.txt") then
		pcall(function() notas.Text = readfile("HenryHub_notas.txt") end)
	end
	notas.FocusLost:Connect(function()
		if writefile then pcall(writefile, "HenryHub_notas.txt", notas.Text) end
	end)

	-- 6. copiar meu nick
	local bNick = linha("botao", "Copiar meu nick")
	bNick.Activated:Connect(function()
		if setclipboard then
			setclipboard(jogador.Name)
			aviso("Nick copiado")
		else
			aviso("Seu executor não permite copiar")
		end
	end)

	-- 7. medidor de FPS médio e mínimo (10 segundos)
	local bMed = linha("botao", "Testar FPS (10 s)")
	local medindo = false
	bMed.Activated:Connect(function()
		if medindo then return end
		medindo = true
		bMed.Text = "Medindo..."
		local quadros, total, pior = 0, 0, 0
		local c = game:GetService("RunService").RenderStepped:Connect(function(dt)
			quadros += 1
			total += dt
			pior = math.max(pior, dt)
		end)
		task.wait(10)
		c:Disconnect()
		medindo = false
		if total > 0 then
			bMed.Text = string.format("FPS médio %.0f | mínimo %.0f", quadros / total, 1 / pior)
		end
	end)
end)()

-- ===== MAIS 5 FUNÇÕES =====
;(function()
	local pag = paginas["Extras"]
	local function novo(t)
		local b = botao(pag, t, 14, yAba["Extras"] + 6, CINZA)
		yAba["Extras"] += 40
		return b
	end

	local moeda = novo("🪙 Cara ou coroa")
	moeda.Activated:Connect(function()
		moeda.Text = "🪙 Deu " .. (math.random(2) == 1 and "cara" or "coroa") .. " (jogar de novo)"
	end)

	local alarme = novo("⏰ Timer de 5 minutos")
	local alarmeId = 0
	alarme.Activated:Connect(function()
		alarmeId += 1
		local id, fim = alarmeId, os.clock() + 300
		task.spawn(function()
			while id == alarmeId and os.clock() < fim and alarme.Parent do
				local r = math.ceil(fim - os.clock())
				alarme.Text = string.format("⏰ %d:%02d (tocar reinicia)", r // 60, r % 60)
				task.wait(0.5)
			end
			if id == alarmeId and alarme.Parent then
				alarme.Text = "⏰ Timer de 5 minutos"
				aviso("Os 5 minutos acabaram!")
			end
		end)
	end)

	local conta = criar("TextBox", pag, {Position = UDim2.fromOffset(14, yAba["Extras"] + 6), Size = UDim2.fromOffset(CW, 34),
		BackgroundColor3 = Color3.fromRGB(16, 48, 27), BorderSizePixel = 0, Text = "", PlaceholderText = "🧮 Conta: 12*5",
		ClearTextOnFocus = true, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamMedium, TextSize = 12})
	arredondar(conta, 9)
	yAba["Extras"] += 40
	conta.FocusLost:Connect(function()
		local txt = conta.Text:gsub(",", "."):gsub("%s", "")
		local a, op, b = txt:match("^(%-?[%d%.]+)([%+%-%*/x])(%-?[%d%.]+)$")
		a, b = tonumber(a), tonumber(b)
		if not a or not b then
			if txt ~= "" then aviso("Use dois números, por exemplo 12*5") end
			return
		end
		if op == "/" and b == 0 then aviso("Não dá para dividir por zero") return end
		local r = op == "+" and a + b or op == "-" and a - b or op == "/" and a / b or a * b
		conta.Text = txt .. " = " .. tostring(r)
	end)

	local placar, total = novo("➕ Contador: 0"), 0
	placar.Activated:Connect(function()
		total += 1
		placar.Text = "➕ Contador: " .. total
	end)

	local data = novo("📅 Ver data de hoje")
	data.Activated:Connect(function() data.Text = "📅 " .. os.date("%d/%m/%Y  %H:%M") end)
end)()

-- ===== PRESETS DE QUALIDADE GRÁFICA =====
do
	local pag = paginas["Visual"]
	local tituloGraf = texto("TextLabel", pag, "QUALIDADE GRÁFICA", UDim2.fromOffset(14, yAba["Visual"] + 4), UDim2.fromOffset(CW, 20))
	tituloGraf.TextSize = 11
	tituloGraf.Font = Enum.Font.GothamBold
	tituloGraf.TextColor3 = VERDE
	yAba["Visual"] += 30

	local renderOriginal, sombrasOriginal, suavidadeOriginal
	pcall(function()
		local render = settings().Rendering
		renderOriginal = render.QualityLevel
	end)
	sombrasOriginal = Lighting.GlobalShadows
	suavidadeOriginal = Lighting.ShadowSoftness

	local function presetGrafico(nivel)
		local sucesso = pcall(function()
			settings().Rendering.QualityLevel = nivel
		end)
		if nivel <= 3 then
			Lighting.GlobalShadows = false
			Lighting.ShadowSoftness = 0
		elseif nivel >= 8 then
			Lighting.GlobalShadows = sombrasOriginal
			Lighting.ShadowSoftness = suavidadeOriginal
		end
		aviso(sucesso and ("Qualidade gráfica ajustada: nível " .. tostring(nivel)) or "Não foi possível alterar a qualidade neste executor")
	end

	local botoesGraf = {
		{nome = "⚡ Baixa", nivel = 1},
		{nome = "▰ Média", nivel = 5},
		{nome = "✨ Alta", nivel = 10},
	}
	local largura = (CW - 12) / 3
	for i, item in botoesGraf do
		local b = botao(pag, item.nome, 14 + (i - 1) * (largura + 6), yAba["Visual"], VERDE)
		b.Size = UDim2.fromOffset(largura, 30)
		b.TextSize = 11
		b.Activated:Connect(function() presetGrafico(item.nivel) end)
	end
	yAba["Visual"] += 38

	local restaurarGraf = botao(pag, "↩ Restaurar gráficos originais", 14, yAba["Visual"], CINZA)
	restaurarGraf.Size = UDim2.fromOffset(CW, 30)
	restaurarGraf.Activated:Connect(function()
		if renderOriginal then pcall(function() settings().Rendering.QualityLevel = renderOriginal end) end
		Lighting.GlobalShadows = sombrasOriginal
		Lighting.ShadowSoftness = suavidadeOriginal
		aviso("Configurações gráficas originais restauradas")
	end)
	yAba["Visual"] += 40
end

-- ===== ABA FPS: 5 FUNÇÕES DE FPS E GRÁFICOS =====
local restaurarFPS
;(function()
	local lista = {}
	local function opcao(nome, alvos, filtro, prop, valor)
		local b = botao(paginas["FPS"], nome .. ": OFF", 14, yAba["FPS"], CINZA)
		yAba["FPS"] += 40
		local ligado, salvos = false, {}
		local function aplicar(v)
			if ligado and filtro(v) and v[prop] ~= valor then
				if salvos[v] == nil then salvos[v] = v[prop] end
				v[prop] = valor
			end
		end
		local function definir(novoValor)
			ligado = novoValor
			b.Text = nome .. (ligado and ": ON" or ": OFF")
			if ligado then
				for _, raiz in alvos do
					for _, v in raiz:GetDescendants() do pcall(aplicar, v) end
				end
			else
				for v, antigo in salvos do pcall(function() v[prop] = antigo end) end
				table.clear(salvos)
			end
		end
		for _, raiz in alvos do
			ligarSinal(raiz.DescendantAdded, function(v) pcall(aplicar, v) end)
		end
		b.Activated:Connect(function() definir(not ligado) end)
		table.insert(lista, function() if ligado then definir(false) end end)
	end

	local function eLuz(v) return v:IsA("Light") end
	opcao("Desligar luzes do mapa", {workspace}, eLuz, "Enabled", false)
	opcao("Luzes sem sombra", {workspace}, eLuz, "Shadows", false)
	opcao("Sem efeitos de tela", {Lighting, workspace}, function(v)
		return v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("DepthOfFieldEffect")
	end, "Enabled", false)
	opcao("Sem sol, lua e estrelas", {Lighting}, function(v) return v:IsA("Sky") end, "CelestialBodiesShown", false)
	opcao("Sem explosões visuais", {workspace}, function(v) return v:IsA("Explosion") end, "Visible", false)

	function restaurarFPS()
		for _, desligar in lista do desligar() end
	end
end)()

for _, n in ABAS do
	if n ~= "Skins" then
		paginas[n].CanvasSize = UDim2.fromOffset(0, yAba[n] + 16)
	end
end

-- ===== ABA SKINS =====
do
	local p2 = paginas["Skins"]
	local modo = 1
	local ocupado = false

	local modoBtn = botao(p2, "", 14, 4, CINZA)

	local caixa = criar("TextBox", p2, {Position = UDim2.fromOffset(14, 46), Size = UDim2.fromOffset(CW, 34),
		BackgroundColor3 = Color3.fromRGB(18, 48, 26), Text = "", ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
		PlaceholderColor3 = Color3.fromRGB(140, 140, 155)})
	arredondar(caixa, 9)

	local aplicarBtn = botao(p2, "Aplicar skin", 14, 88, VERDE)
	aplicarBtn.TextColor3 = Color3.new(1, 1, 1)
	local voltarBtn = botao(p2, "Voltar ao original", 14, 130, CINZA)

	local status = texto("TextLabel", p2, "", UDim2.fromOffset(14, 174), UDim2.fromOffset(CW, 60))
	status.TextWrapped = true
	status.TextYAlignment = Enum.TextYAlignment.Top
	status.TextColor3 = Color3.fromRGB(190, 190, 205)

	local function lista()
		local f = criar("ScrollingFrame", p2, {Position = UDim2.fromOffset(14, 46), Size = UDim2.fromOffset(CW, 140),
			BackgroundColor3 = Color3.fromRGB(18, 48, 26), BorderSizePixel = 0, ScrollBarThickness = 4,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false})
		arredondar(f, 9)
		criar("UIListLayout", f, {Padding = UDim.new(0, 4)})
		criar("UIPadding", f, {PaddingTop = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4)})
		return f
	end
	local listaSkins, listaOutfits = lista(), lista()
	local listaTaco, listaMedusa = lista(), lista()

	local function itemLista(pai, nome, aoClicar)
		local b = criar("TextButton", pai, {Size = UDim2.fromOffset(CW - 18, 30), BackgroundColor3 = CINZA,
			Text = nome, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = Color3.new(1, 1, 1)})
		arredondar(b, 7)
		b.Activated:Connect(aoClicar)
		return b
	end

	local function executar()
		if ocupado then return end
		ocupado = true
		status.Text = "Carregando..."
		task.spawn(function()
			local desc, erro = obterDescricao(modo, caixa.Text)
			if desc then
				local ok, erro2 = aplicarDescricao(desc)
				status.Text = ok and "Skin aplicada!" or ("Falhou: " .. tostring(erro2))
			else
				status.Text = erro
			end
			ocupado = false
		end)
	end

	for i, p in POPULARES do
		itemLista(listaSkins, p.nome, function()
			popular = i
			executar()
		end)
	end

	for i, o in OUTFITS do
		itemLista(listaOutfits, o.nome, function()
			if ocupado then return end
			ocupado = true
			status.Text = "Carregando..."
			task.spawn(function()
				local ok = jogador.Character and aplicarOutfit(jogador.Character, i)
				status.Text = ok and "Outfit aplicado!" or "Falhou: não consegui carregar as peças"
				ocupado = false
			end)
		end)
	end

	-- lista de skins de arma
	local ITENS = {
		taco = {{"x_faca", "Faca"}, {"x_foice", "Foice esqueleto"}, {"x_pixel", "Espada pixel"}, {"x_rubi", "Lâmina rubi"}, {"fogo", "Katana de fogo"}, {"gelo", "Katana de gelo"}, {"t_raio", "Taco de raio"},
			{"t_ouro", "Taco de ouro"}, {"t_veneno", "Taco de veneno"}, {"t_arco", "Taco arco-íris"},
			{"t_lava", "Taco de lava"}, {"t_cristal", "Taco de cristal"},
			{"t_sombra", "Taco das sombras"}, {"t_plasma", "Taco de plasma"},
			{"t_diamante", "Taco diamante"}, {"t_galaxia", "Taco galáxia"},
			{"t_menta", "Taco menta"}, {"t_rubi", "Taco rubi"},
			{"t_obsidiana", "Taco obsidiana"}, {"padrao", "Padrão"}},
		medusa = {{"dino", "Dino HD"}, {"tubarao", "Tubarão HD"}, {"foguete", "Foguete HD"}, {"caveira", "Caveira HD"},
			{"bomba", "Bomba HD"}, {"arma", "Arma HD"}, {"dragao", "Dragão"}, {"megalodon", "Megalodon"},
			{"alien", "Alien"}, {"fantasma", "Fantasma"}, {"magma", "Magma"}, {"padrao", "Padrão"}},
	}
	local NOME_ITEM = {taco = "taco", medusa = "item da medusa"}
	local botoesArma = {taco = {}, medusa = {}}

	local function marcarArma(tipo)
		for _, it in ITENS[tipo] do
			botoesArma[tipo][it[1]].Text = it[2] .. (escolhaArma[tipo] == it[1] and "  ✓" or "")
		end
	end

	local function escolherArma(tipo, valor)
		escolhaArma[tipo] = valor
		marcarArma(tipo)
		local n = aplicarTodas(tipo)
		if n > 0 then
			status.Text = "Skin aplicada em " .. n .. " item(ns)."
		else
			status.Text = "Não achei o " .. NOME_ITEM[tipo] .. " na sua mochila. Pegue o item e toque de novo."
		end
	end

	for tipo, itens in ITENS do
		local pai = tipo == "taco" and listaTaco or listaMedusa
		for _, it in itens do
			botoesArma[tipo][it[1]] = itemLista(pai, it[2], function() escolherArma(tipo, it[1]) end)
		end
		itemLista(pai, "↔ Inverter direção", function()
			invArma[tipo] = not invArma[tipo]
			local n = aplicarTodas(tipo)
			status.Text = n > 0 and "Direção invertida." or "Escolha uma skin e pegue o item primeiro."
		end)
		marcarArma(tipo)
	end

	local function atualizarModo()
		local pronta = modo >= 6
		modoBtn.Text = "Modo: " .. MODOS[modo] .. "  ▶"
		caixa.PlaceholderText = DICAS[modo]
		caixa.Visible = not pronta
		aplicarBtn.Visible = not pronta
		listaSkins.Visible = modo == 6
		listaOutfits.Visible = modo == 7
		listaTaco.Visible = modo == 8
		listaMedusa.Visible = modo == 9
		voltarBtn.Position = UDim2.fromOffset(14, pronta and 194 or 130)
		status.Position = UDim2.fromOffset(14, pronta and 236 or 174)
	end
	atualizarModo()

	modoBtn.Activated:Connect(function()
		modo = modo % #MODOS + 1
		atualizarModo()
	end)
	aplicarBtn.Activated:Connect(executar)

	voltarBtn.Activated:Connect(function()
		if ocupado then return end
		if modo == 8 or modo == 9 then
			escolherArma(modo == 8 and "taco" or "medusa", "padrao")
			return
		end
		if not descOriginal then status.Text = "Você ainda não trocou a skin" return end
		ocupado = true
		task.spawn(function()
			local ok = aplicarDescricao(descOriginal)
			descAtual = nil
			status.Text = ok and "Visual original restaurado" or "Não consegui restaurar"
			ocupado = false
		end)
	end)
end

-- ===== JANELA DE CUSTOMIZAÇÃO =====
;(function()
	local rgb = Color3.fromRGB
	local ITENS = {
		taco = {{"padrao", "ORIGINAL"}, {"gelo", "KATANA"}, {"x_faca", "FACA BOMBO"}, {"x_foice", "SKELETON SCYTHE"},
			{"x_pixel", "ESPADA PIXEL"}, {"x_rubi", "EPICREDNESS"},
			{"x_machado", "MACHADO"}, {"x_martelo", "MARTELO"}, {"x_tridente", "TRIDENTE"}, {"x_neon", "ESPADA NEON"}},
		medusa = {{"padrao", "ORIGINAL"}, {"dino", "DINO"}, {"tubarao", "TUBARÃO"}, {"foguete", "FOGUETE"},
			{"caveira", "CAVEIRA"}, {"bomba", "BOMBA"}, {"arma", "ARMA"}, {"dragao", "DRAGÃO"},
			{"megalodon", "MEGALODON"}, {"alien", "ALIEN"}, {"fantasma", "FANTASMA"}, {"magma", "MAGMA"},
			{"x_cristal", "CRISTAL"}, {"x_abobora", "ABÓBORA"}, {"x_planeta", "PLANETA"}},
	}
	local tipo, indice, cartoes = "taco", 1, {}

	local function caixa(classe, pai, x, y, w, h, cor, extra)
		local o = criar(classe, pai, {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
			BackgroundColor3 = cor, BorderSizePixel = 0})
		for k, v in extra or {} do o[k] = v end
		arredondar(o, 12)
		return o
	end
	local function btn(pai, t, x, y, w, h, cor)
		return caixa("TextButton", pai, x, y, w, h, cor, {Text = t, Font = Enum.Font.GothamBold,
			TextSize = 12, TextColor3 = Color3.new(1, 1, 1)})
	end

	local win = caixa("Frame", gui, 0, 0, 560, 310, rgb(8, 52, 18), {AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), Visible = false, Active = true, ZIndex = 20})
	criar("UIStroke", win, {Color = rgb(45, 190, 60), Thickness = 1.5})
	local escala = criar("UIScale", win, {})

	local esq = caixa("Frame", win, 8, 8, 260, 294, rgb(10, 88, 24))
	do
		local toque, inicio, origem
		local UIS = game:GetService("UserInputService")
		esq.Active = true
		esq.InputBegan:Connect(function(i)
			if i.Position.Y - esq.AbsolutePosition.Y > 30 * escala.Scale then return end -- só pelo título
			if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
				toque, inicio, origem = i, i.Position, win.Position
			end
		end)
		ligarSinal(UIS.InputChanged, function(i)
			if toque and (i == toque or i.UserInputType == Enum.UserInputType.MouseMovement) then
				local d = i.Position - inicio
				win.Position = UDim2.new(origem.X.Scale, origem.X.Offset + d.X, origem.Y.Scale, origem.Y.Offset + d.Y)
			end
		end)
		ligarSinal(UIS.InputEnded, function(i)
			if i == toque or i.UserInputType == Enum.UserInputType.MouseButton1 then toque = nil end
		end)
	end
	local tit = texto("TextLabel", esq, "CUSTOMIZATION", UDim2.fromOffset(12, 8), UDim2.fromOffset(180, 20))
	tit.Font = Enum.Font.GothamBlack
	local vp = criar("ViewportFrame", esq, {Position = UDim2.fromOffset(10, 32), Size = UDim2.fromOffset(240, 200),
		BackgroundTransparency = 1, Ambient = rgb(180, 190, 180), LightColor = Color3.new(1, 1, 1)})
	local cam = criar("Camera", vp, {CFrame = CFrame.lookAt(Vector3.new(0, 0.5, -10), Vector3.new(0, 0, 0))})
	cam.FieldOfView = 40
	vp.CurrentCamera = cam
	local mundo = criar("WorldModel", vp, {})
	local nome = texto("TextLabel", esq, "", UDim2.fromOffset(46, 236), UDim2.fromOffset(168, 20))
	local conta = texto("TextLabel", esq, "", UDim2.fromOffset(46, 272), UDim2.fromOffset(168, 14))
	local sub = texto("TextLabel", esq, "", UDim2.fromOffset(46, 256), UDim2.fromOffset(168, 14))
	sub.TextXAlignment, sub.TextSize = Enum.TextXAlignment.Center, 9
	nome.TextXAlignment, conta.TextXAlignment = Enum.TextXAlignment.Center, Enum.TextXAlignment.Center
	nome.Font, conta.TextSize = Enum.Font.GothamBlack, 10
	local antes = btn(esq, "‹", 10, 246, 32, 32, rgb(6, 60, 16))
	local depois = btn(esq, "›", 218, 246, 32, 32, rgb(6, 60, 16))

	local abaT = btn(win, "TACO", 278, 8, 112, 30, VERDE)
	local abaM = btn(win, "MEDUSA", 394, 8, 112, 30, rgb(6, 40, 14))
	local menos = btn(esq, "−", 190, 6, 28, 28, rgb(8, 45, 22))
	local mais = btn(esq, "+", 224, 6, 28, 28, rgb(8, 45, 22))
	tit.Size = UDim2.fromOffset(172, 20)
	local sair = btn(win, "X", 518, 8, 32, 30, rgb(12, 90, 26))
	local grade = criar("ScrollingFrame", win, {Position = UDim2.fromOffset(278, 46), Size = UDim2.fromOffset(274, 214),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y})
	criar("UIGridLayout", grade, {CellSize = UDim2.fromOffset(86, 102), CellPadding = UDim2.fromOffset(5, 5),
		SortOrder = Enum.SortOrder.LayoutOrder})
	criar("UIPadding", grade, {PaddingLeft = UDim.new(0, 2), PaddingTop = UDim.new(0, 2)})
	local usar = btn(win, "EQUIPAR", 278, 268, 272, 34, rgb(20, 150, 36))

	local function modelo(pai, t, valor, cf)
		local handle = criar("Part", pai, {Size = Vector3.new(0.4, 4, 0.4), CFrame = cf, Anchored = true, Transparency = 1})
		local pasta = criar("Folder", pai, {})
		pcall(previaSkin, t, valor, pasta, handle)
	end

	local SKINS_ARQ = "HenryHub_skins.json"
	local Http = game:GetService("HttpService")
	if isfile and readfile and isfile(SKINS_ARQ) then
		local ok, salvo = pcall(function() return Http:JSONDecode(readfile(SKINS_ARQ)) end)
		if ok and type(salvo) == "table" then
			for t, lista in ITENS do
				for _, item in lista do
					if salvo[t] == item[1] then escolhaArma[t] = item[1] end
				end
			end
			task.defer(function() pcall(aplicarTodas) end)
		end
	end
	local angulo, arrastando, ultimoX = 0, false, 0
	local distancia = 10
	vp.Active = true
	vp.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			arrastando, ultimoX = true, i.Position.X
		end
	end)
	ligarSinal(game:GetService("UserInputService").InputChanged, function(i)
		if arrastando and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
			angulo -= (i.Position.X - ultimoX) * 0.012
			ultimoX = i.Position.X
		end
	end)
	ligarSinal(game:GetService("UserInputService").InputEnded, function(i)
		if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
			arrastando = false
		end
	end)
	ligarSinal(game:GetService("RunService").RenderStepped, function(dt)
		if not win.Visible then return end
		if not arrastando then angulo += dt * 0.5 end
		cam.CFrame = CFrame.lookAt(Vector3.new(math.sin(angulo) * distancia, 0.5, -math.cos(angulo) * distancia), Vector3.zero)
	end)

	local avatar, pedindoAvatar = nil, false

	menos.Activated:Connect(function() distancia = math.min(16, distancia + 1.5) end)
	mais.Activated:Connect(function() distancia = math.max(6, distancia - 1.5) end)

	local function mostrar()
		local item = ITENS[tipo][indice]
		mundo:ClearAllChildren()
		local char = avatar or jogador.Character
		local naMao = CFrame.new(1.5, 0, 0) -- posição reserva, caso não ache a mão
		if char then
			local antigo = char.Archivable
			char.Archivable = true
			local copia = char:Clone()
			char.Archivable = antigo
			if copia then
				for _, d in copia:GetDescendants() do
					if d:IsA("LuaSourceContainer") or d:IsA("Tool") then d:Destroy() end
				end
				copia:PivotTo(CFrame.new(0, 0, 0))
				copia.Parent = mundo
				local mao = copia:FindFirstChild("RightHand") or copia:FindFirstChild("Right Arm")
				if mao then
					local palma = mao.Position
					if mao.Name == "Right Arm" then palma -= Vector3.new(0, mao.Size.Y / 2 - 0.2, 0) end
					-- o taco é segurado pelo cabo; a medusa fica em cima da mão
					naMao = CFrame.new(palma + Vector3.new(0, tipo == "taco" and 1.4 or 0.2, -0.4))
				end
			end
		end
		modelo(mundo, tipo, item[1], naMao)
		nome.Text = item[2]
		sub.Text = item[1] == "padrao" and "Visual original do item" or ("Skin no " .. tipo)
		for i, c in cartoes do
			local estrela = c.Parent:FindFirstChild("Estrela")
			if estrela then estrela.Visible = i == indice end
		end
		conta.Text = "ITEM " .. indice .. " / " .. #ITENS[tipo]
		usar.Text = escolhaArma[tipo] == item[1] and "EM USO" or "EQUIPAR"
		for i, c in cartoes do
			c.Thickness = i == indice and 2.5 or 1
			c.Color = i == indice and Color3.new(1, 1, 1) or rgb(35, 130, 50)
		end
	end

	-- cada nível fica uma camada acima do fundo (vale para qualquer ZIndexBehavior)
	local function camada(obj, z)
		if obj:IsA("GuiObject") then obj.ZIndex = z end
		for _, filho in obj:GetChildren() do camada(filho, z + 1) end
	end

	local function montar()
		for _, f in grade:GetChildren() do
			if f:IsA("TextButton") then f:Destroy() end
		end
		cartoes = {}
		for i, item in ITENS[tipo] do
			local b = btn(grade, "", 0, 0, 86, 102, rgb(12, 100, 28))
			b.LayoutOrder = i
			cartoes[i] = criar("UIStroke", b, {ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
			local mini = criar("ViewportFrame", b, {Position = UDim2.fromOffset(3, 3), Size = UDim2.fromOffset(80, 76),
				BackgroundTransparency = 1, Ambient = rgb(190, 200, 190)})
			local c = criar("Camera", mini, {CFrame = CFrame.lookAt(Vector3.new(0, 0, -8), Vector3.zero)})
			c.FieldOfView = 36
			mini.CurrentCamera = c
			modelo(criar("WorldModel", mini, {}), tipo, item[1], CFrame.Angles(0, 0, -math.pi / 5))
			local t = texto("TextLabel", b, item[2], UDim2.fromOffset(2, 80), UDim2.fromOffset(82, 18))
			t.TextXAlignment, t.TextSize, t.Font = Enum.TextXAlignment.Center, 8, Enum.Font.GothamBold
			local estrela = texto("TextLabel", b, "★", UDim2.fromOffset(66, 3), UDim2.fromOffset(16, 16))
			estrela.Name, estrela.Visible = "Estrela", false
			b.Activated:Connect(function() indice = i; mostrar() end)
		end
		abaT.BackgroundColor3 = tipo == "taco" and VERDE or rgb(6, 40, 14)
		abaM.BackgroundColor3 = tipo == "medusa" and VERDE or rgb(6, 40, 14)
		mostrar()
		camada(win, 20)
	end

	-- busca a roupa que a pessoa usa no Roblox (uma vez); se falhar, usa o boneco do jogo
	local function buscarAvatar()
		if avatar or pedindoAvatar then return end
		pedindoAvatar = true
		task.spawn(function()
			local ok, m = pcall(function()
				return game:GetService("Players"):CreateHumanoidModelFromUserId(jogador.UserId)
			end)
			pedindoAvatar = false
			if ok and m then
				m.Archivable = true
				avatar = m
				if win.Visible then mostrar() end
			end
		end)
	end

	abaT.Activated:Connect(function() tipo, indice = "taco", 1; montar() end)
	abaM.Activated:Connect(function() tipo, indice = "medusa", 1; montar() end)
	antes.Activated:Connect(function() indice = (indice - 2) % #ITENS[tipo] + 1; mostrar() end)
	depois.Activated:Connect(function() indice = indice % #ITENS[tipo] + 1; mostrar() end)
	usar.Activated:Connect(function()
		escolhaArma[tipo] = ITENS[tipo][indice][1]
		local n = aplicarTodas(tipo)
		-- item com outro nome no jogo: usa o que está na mão
		local naMaoAgora = jogador.Character and jogador.Character:FindFirstChildOfClass("Tool")
		if n == 0 and naMaoAgora then
			local nomeItem = naMaoAgora.Name:lower()
			local doOutro = tipo == "taco" and nomeItem:find("medusa")
				or tipo == "medusa" and (nomeItem:find("bat") or nomeItem:find("taco"))
			if not doOutro then
				naMaoAgora:SetAttribute("HubTipo", tipo)
				n = aplicarTodas(tipo)
			end
		end
		if writefile then
			pcall(function() writefile(SKINS_ARQ, Http:JSONEncode(escolhaArma)) end)
		end
		mostrar()
		if n == 0 then aviso("Skin salva: pegue o item para ver") end
	end)
	sair.Activated:Connect(function() win.Visible = false end)

	local abrir = botao(paginas["Skins"], "Abrir Customization", 14, ALTURA - 144 - 42, VERDE)
	abrir.Activated:Connect(function()
		local v = workspace.CurrentCamera.ViewportSize
		escala.Scale = math.min(1, (v.X - 16) / 560, (v.Y - 60) / 310)
		win.Visible = true
		montar()
		buscarAvatar()
	end)
end)()

-- ===== MINIMIZAR E FECHAR =====
local aberto = true
reabrir = criar("TextButton", gui, {Name = "ReabrirHenryHub", Size = UDim2.fromOffset(64, 64),
    Position = UDim2.new(0, 12, 0.1, 54), BackgroundColor3 = temaAtual.cor, Text = "HENRY\nHUB",
    TextColor3 = Color3.fromRGB(12, 14, 18), Font = Enum.Font.GothamBlack, TextSize = 13, ZIndex = 10})
arredondar(reabrir, 32) -- metade do tamanho = bola
criar("UIStroke", reabrir, {Color = Color3.new(1, 1, 1), Thickness = 2,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border})

-- arrastar a bola (arrastar não abre/fecha o hub)
local arrastando, inicioToque, inicioPos, moveu
reabrir.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
        arrastando, inicioToque, inicioPos, moveu = i, i.Position, reabrir.Position, false
    end
end)
ligarSinal(UserInputService.InputChanged, function(i)
    if arrastando and (i == arrastando or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - inicioToque
        if d.Magnitude > 8 then moveu = true end
        if moveu then
            reabrir.Position = UDim2.new(inicioPos.X.Scale, inicioPos.X.Offset + d.X,
                inicioPos.Y.Scale, inicioPos.Y.Offset + d.Y)
        end
    end
end)
ligarSinal(UserInputService.InputEnded, function(i)
    if arrastando and (i == arrastando or i.UserInputType == Enum.UserInputType.MouseButton1) then arrastando = nil end
end)
local function alternarJanela()
    aberto = not aberto
    if aberto then
        janela.Visible = true
        TweenService:Create(janela, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {Size = UDim2.fromOffset(LARGURA, ALTURA)}):Play()
    else
        TweenService:Create(janela, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            {Size = UDim2.fromOffset(LARGURA, 48)}):Play()
        task.delay(0.19, function()
            if not aberto then janela.Visible = false; end
        end)
    end
end
minimizar.Activated:Connect(alternarJanela)
reabrir.Activated:Connect(function()
    if moveu then moveu = false return end
    if aberto and not janela.Visible then janela.Visible = true return end -- estava escondido pelo RightShift
    alternarJanela()
end)

local function fecharHub()
	carregandoConfig = true
	for _, op in opcoes do pcall(definir, op, false) end
	pcall(ultraExtra, false)
	pcall(contador, false)
	pcall(blocosLuz, false)
	pcall(rastro, false)
	pcall(trilhaRaio, false)
	pcall(hitboxTodos, false)
	pcall(function() Lighting.GlobalShadows = sombrasOriginais end)
	pcall(function() Lighting.FogEnd = neblinaOriginal end)
	if setfpscap and capAtual then pcall(setfpscap, 60); capAtual = nil end
	pcall(massinha, false)
	for _, t in {"vivas", "noturno", "pb", "bloom", "fov", "Gráfico anime", "Gráfico cinema", "Gráfico pôr do sol", "Gráfico inverno", "Gráfico cyberpunk", "Gráfico retrô", "Gráfico sonho", "Gráfico HDR", "Gráfico terror"} do pcall(visual, t, false) end
	escolhaArma.taco, escolhaArma.medusa = "padrao", "padrao"
	pcall(aplicarTodas)
	pcall(restaurarSons)
	pcall(restaurarCores)
	pcall(restaurarMais)
	pcall(restaurarLeves)
	pcall(restaurarDez)
	pcall(restaurarFPS)
	for _, c in conexoes do c:Disconnect() end
	gui:Destroy()
	if getgenv then getgenv().HubAntiLagFechar = nil end
end
fechar.Activated:Connect(fecharHub)
if getgenv then getgenv().HubAntiLagFechar = fecharHub end

-- teclas do teclado (PC)
ligarSinal(UserInputService.InputBegan, function(i, processado)
	if processado or UserInputService:GetFocusedTextBox() then return end
	if i.KeyCode == TECLAS.esconder then
		janela.Visible = not janela.Visible
	elseif i.KeyCode == TECLAS.animacoes then
		executarAnimacoes()
	elseif i.KeyCode == TECLAS.tudo then
		alternarTudo()
	elseif i.KeyCode == TECLAS.ultra then
		definir(porNome["MODO ULTRA"], not porNome["MODO ULTRA"].ligado)
	end
end)

-- Contador suavizado de FPS/ping/memória + anti lag automático
do
	local quadros, tempo = 0, 0
	local fpsSuave = 60
	ligarSinal(RunService.RenderStepped, function(dt)
		quadros, tempo = quadros + 1, tempo + dt
		if tempo >= 1 then
			local fpsMedido = math.round(quadros / math.max(tempo, 0.001))
			fpsSuave = math.round(fpsSuave * 0.35 + fpsMedido * 0.65)
			local fps = fpsSuave
			local okPing, ping = pcall(function()
				return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
			end)
			local okMem, mem = pcall(function() return Stats:GetTotalMemoryUsageMb() end)
			medidor.Text = fps .. " FPS  •  "
				.. (okPing and math.round(ping) or "--") .. " ms  •  "
				.. (okMem and math.round(mem) or "--") .. " MB"
			statsUI.FPS.Text = tostring(fps)
			statsUI.PING.Text = okPing and (math.round(ping) .. " ms") or "--"
			statsUI.MODO.Text = ultraOn and "Ultra" or "Normal"
			medidor.TextColor3 = fps >= 50 and Color3.fromRGB(120, 255, 160)
				or fps >= 30 and Color3.fromRGB(255, 221, 0)
				or Color3.fromRGB(255, 110, 110)

			local autoOp = porNome["Anti lag automático"]
			if autoOp and autoOp.ligado and not autoDisparado then
				baixos = fps < FPS_AUTO and baixos + 1 or 0
				if baixos >= 6 then -- 6 medições = 3 segundos seguidos
					autoDisparado, baixos = true, 0
					aviso("FPS baixo: anti lag ligado automaticamente")
					task.spawn(function()
						for _, op in opcoes do
							if op.anti and not op.ligado then definir(op, true) end
						end
					end)
				end
			end
			quadros, tempo = 0, 0
		end
	end)
end

-- objetos novos: só testa as otimizações que estão ligadas
ligarSinal(workspace.DescendantAdded, function(v)
	task.defer(function()
		for _, op in opcoes do
			if op.ligado and op.filtro then aplicar(op, v) end
		end
		aplicarPet(v)
		if ultraOn and v:IsA("SurfaceAppearance") then
			ultraSalvos[v] = v.Parent
			pcall(function() v.Parent = nil end)
		end
	end)
end)

task.delay(1, function() pcall(aviso, "Bem-vindo, " .. jogador.DisplayName .. "!") end)

-- ===== BOTÃO DE UM TOQUE: MAIS FPS =====
;(function()
	local ligadas = {}
	local b = botao(gui, "⚡ MAIS FPS: OFF", 0, 0, CINZA)
	b.Size = UDim2.fromOffset(140, 32)
	b.Position = UDim2.new(0.5, -70, 0, 6)
	b.Activated:Connect(function()
		if #ligadas > 0 then
			-- desliga só o que este botão ligou
			for _, op in ligadas do definir(op, false) end
			table.clear(ligadas)
		else
			for _, nome in {"Booster FPS (240)", "ANTI LAG EXTREMO", "MODO ULTRA"} do
				local op = porNome[nome]
				if op and not op.ligado then
					definir(op, true)
					table.insert(ligadas, op)
				end
			end
			if #ligadas == 0 then aviso("As opções de FPS já estão ligadas") end
		end
		b.Text = "⚡ MAIS FPS: " .. (#ligadas > 0 and "ON" or "OFF")
		atualizarTudo()
		salvar()
	end)
end)()

-- Restaura as opções da última vez (se o executor salvar arquivos) e liga as que são padrão
selecionarAba("Otimizar")
task.defer(function()
	local t = {}
	if isfile and readfile then
		local ok, r = pcall(function() return HttpService:JSONDecode(readfile(ARQUIVO)) end)
		if ok and type(r) == "table" then t = r end
	end
	if tonumber(t._duracaoMedusa) then DURACAO_CONGELA = math.clamp(tonumber(t._duracaoMedusa), 1, 60) end
	if campoDuracaoMedusa then campoDuracaoMedusa.Text = tostring(DURACAO_CONGELA) end
	if type(t._tema) == "string" then
		for i, tema in TEMAS do
			if tema.nome == t._tema then indiceTema = i; aplicarTema(); break end
		end
	end
	carregandoConfig = true
	for _, op in opcoes do
		if not op.rastro then
			if t[op.nome] == true or (op.padrao and t[op.nome] == nil) then definir(op, true) end
		end
	end
	carregandoConfig = false
	atualizarTudo()
	if porNome["Intro do Coringa"].ligado then task.spawn(tocarIntro) end
end)

warn("[Henry Hub] carregado!")

end)

-- se algo quebrar, mostra o erro numa caixa vermelha na tela
if not ok_ then
	local g = Instance.new("ScreenGui")
	g.ResetOnSpawn = false
	g.Parent = (gethui and gethui()) or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, -20, 0, 170)
	l.Position = UDim2.fromOffset(10, 60)
	l.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextWrapped = true
	l.TextSize = 14
	l.Text = "ERRO NO HUB:\n" .. tostring(err_)
	l.Parent = g
	warn("ERRO NO HUB:", err_)
end
