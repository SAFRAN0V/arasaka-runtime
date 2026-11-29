-- Poder é Arasaka.
local function ArasakaBoot()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local player = Players.LocalPlayer
local Utils = { Name = "Utils", PerfMarks = {} }
local Core = {
	Name = "Core",
	Modules = {},
	States = {},
	Connections = {},
	Cleanups = {},
	Workers = {},
	WorkerGeneration = {},
	Config = {
		notifications = true, compactStatus = false,
		memPauseNotices = false, memPauseShop = false,
		memPauseDashboard = false, memPauseProcessPanel = false,
		memPauseHud = false,
	},
	MemAuditCounters = { noticesPoll = 0, shopQueries = 0, shopRebuilds = 0, watchedButtons = 0 },
	Version = "SEMANA 4 DE NOVEMBRO",
	StartedAt = os.clock(),
}
local UI = { Name = "UI" }
local ArasakaI18n = {
	Language = "pt", Active = false,
	Sources = setmetatable({}, {__mode = "k"}),
	Rendered = setmetatable({}, {__mode = "k"}),
	Connections = {},
}
local LANGUAGE_ORDER = {"pt", "en"}
local TRANSLATIONS = {
	en = {
		{"PULAR >", "SKIP >"},
		{"CHAT REMOTO TEMPORARIAMENTE DESATIVADO", "REMOTE CHAT TEMPORARILY DISABLED"},
		{"PREMIUM  /  PAINEL DE CONTROLE", "PREMIUM / CONTROL PANEL"},
		{"Nenhuma oferta disponível. Clique em ABRIR / ATUALIZAR LOJA MEDAL.", "No offers available. Click OPEN / REFRESH MEDAL SHOP."},
		{"AUTO COLETAR PASSE", "AUTO CLAIM PASS"},
		{"AUTO COMPRA", "AUTO BUY"},
		{"SEM IMAGEM", "NO IMAGE"},
		{"SELECIONADOS", "SELECTED"},
		{"SELECIONADO", "SELECTED"},
		{"LOJA", "SHOP"},
		{"PASSE", "PASS"},
		{"VENDA", "SELL"},
		{"EVOLUIR", "EVOLVE"},
		{"Pesquisar...", "Search..."},
		{"TODOS", "ALL"},
		{"aguardando ativação", "waiting for activation"},
		{"aguardando spawn dos bosses selecionados", "waiting for selected bosses to spawn"},
		{"procurando bosses do evento", "searching for event bosses"},
		{"retornando ao farm sem cair", "returning to farm safely"},
		{"detectado: transição segura", "detected: safe transition"},
		{"desligado manualmente", "disabled manually"},
		{"desligue Auto Boss e Auto Quest antes de ativar Halloween", "disable Auto Boss and Auto Quest before enabling Halloween"},
		{"Imagens atualizadas a partir dos pets disponíveis no inventário.", "Images updated from pets in your inventory."},
		{"Evolução detectada; intervalo reiniciado.", "Evolution detected; interval reset."},
		{"Nenhuma evolução confirmada. Próxima verificação", "No evolution confirmed. Next check"},
		{"Venda solicitada", "Sale requested"},
		{"Falha ao solicitar venda", "Failed to request sale"},
		{"Abertura x10 solicitada", "Opening x10 requested"},
		{"Abertura falhou", "Opening failed"},
		{"Clique num item para selecionar", "Click an item to select it"},
		{"NÃO CONFIRMADO", "UNCONFIRMED"},
		{"ARASAKA // PAINEL DO SISTEMA", "ARASAKA // SYSTEM PANEL"},
		{"NOTIFICAÇÕES", "NOTIFICATIONS"},
		{"DANO BOSS", "BOSS DAMAGE"},
		{"VERSÃO TEMPORÁRIA // SEM KEY", "TEMPORARY VERSION // NO KEY"},
		{"CRISTAIS", "CRYSTALS"},
		{"INVENTÁRIO", "INVENTORY"},
		{"ALTURA", "HEIGHT"},
		{"Ilha Principal", "Main Island"},
		{"Muscle King Academia", "Muscle King Gym"},
		{"Legends Academia", "Legends Gym"},
		{"Jungle Academia", "Jungle Gym"},
		{"Infernal Academia", "Infernal Gym"},
		{"Mythical Academia", "Mythical Gym"},
		{"Frost Academia", "Frost Gym"},
		{"Industrial Academia", "Industrial Gym"},
		{"TAMANHO DAS OPÇÕES", "OPTION SIZE"},
		{"EXTRA GRANDE", "EXTRA LARGE"},
		{"GRANDE", "LARGE"},
		{"NORMAL", "NORMAL"},
		{"REMOVE TEXTURAS E SOMBRAS. REENTRE NO JOGO PARA RECUPERAR AS TEXTURAS.", "REMOVES TEXTURES AND SHADOWS. REJOIN TO RESTORE TEXTURES."},
		{"AURAS MARCADAS. A SELECAO CONTINUA VALENDO PARA OS PROXIMOS RESTOCKS.", "AURAS SELECTED. SELECTION PERSISTS FOR FUTURE RESTOCKS."},
		{"CLIQUE EM UM BOSS PARA ENVIAR UM ALERTA REAL AO DISCORD PELO BACKEND.", "CLICK A BOSS TO SEND A REAL ALERT TO DISCORD."},
		{"AO TERMINAR AS QUESTS, RETORNA AO LOCAL/PESO DA ÚLTIMA FARM ATIVADA.", "WHEN QUESTS FINISH, RETURNS TO THE LAST ACTIVE FARM LOCATION/WEIGHT."},
		{"SELECAO REMOVIDA. NENHUM ITEM SERA COMPRADO ATE MARCAR NOVAMENTE.", "SELECTION CLEARED. NO ITEMS WILL BE PURCHASED UNTIL SELECTED AGAIN."},
		{"LUZ DE TARDE, RAIOS DE SOL E FOCO SUAVE. MANTEM OS MATERIAIS.", "AFTERNOON LIGHT, SUN RAYS AND SOFT FOCUS. KEEPS MATERIALS."},
		{"AJUSTA LUZ, SOMBRAS E EFEITOS PARA UMA CENA MAIS DETALHADA.", "ADJUSTS LIGHTS, SHADOWS AND EFFECTS FOR MORE DETAIL."},
		{"ESCOLHA UM ESTILO. CLIQUE NO ATIVO PARA VOLTAR AO ORIGINAL.", "CHOOSE A STYLE. CLICK THE ACTIVE STYLE TO RESTORE DEFAULT."},
		{"COBRE O JOGO COM FUNDO PRETO E MANTEM O PAINEL ACESSIVEL.", "COVERS GAME WITH BLACK BACKGROUND; PANEL STAYS ACCESSIBLE."},
		{"REALCA A ILUMINACAO COM BRILHO, RAIOS DE SOL E DESFOQUE.", "ENHANCES LIGHTING WITH GLOW, SUN RAYS AND BLUR."},
		{"SEM CONTATO COM O SERVIDOR DE CONTROLE POR TEMPO DEMAIS.", "CONTROL SERVER UNREACHABLE FOR TOO LONG."},
		{"APENAS SEU UID PODE ENVIAR. MAXIMO DE 400 CARACTERES.", "ONLY YOUR UID CAN SEND. MAXIMUM 400 CHARACTERS."},
		{"ESCREVA O AVISO QUE APARECERA NA TELA DOS USUARIOS...", "WRITE THE NOTICE DISPLAYED ON PLAYERS' SCREENS..."},
		{"ITENS VISIVEIS MARCADOS. ATIVE AUTO BUY PARA COMPRAR.", "VISIBLE ITEMS SELECTED. ENABLE AUTO BUY TO PURCHASE."},
		{"NOITE EM TONS ROXOS COM METEOROS ANIMADOS NO CENARIO.", "PURPLE-TONED NIGHT WITH ANIMATED METEORS."},
		{"3D / PARTÍCULAS / GUIS / EFEITOS REDUZIDOS AO MÁXIMO", "3D / PARTICLES / GUIS / EFFECTS MINIMIZED"},
		{"ACABAMENTO DE BRINQUEDO, TONS ROSA E BRILHO INTENSO.", "TOY-LIKE FINISH, PINK TONES AND INTENSE GLOW."},
		{"CLIQUE NO CARTAO PARA LIGAR OU DESLIGAR O EFEITO.", "CLICK THE CARD TO TOGGLE THE EFFECT."},
		{"NAO FOI POSSIVEL VALIDAR A SESSAO COM O SERVIDOR.", "COULD NOT VALIDATE SESSION WITH SERVER."},
		{"METAL OXIDADO, CONTRASTE FORTE E NEBLINA VERDE.", "RUSTED METAL, HIGH CONTRAST AND GREEN FOG."},
		{"DIGITE UMA MENSAGEM ENTRE 1 E 400 CARACTERES.", "ENTER A MESSAGE BETWEEN 1 AND 400 CHARACTERS."},
		{"RETORNA AO LOCAL/PESO DA ÚLTIMA FARM ATIVADA.", "RETURNS TO THE LAST ACTIVE FARM LOCATION/WEIGHT."},
		{"NÃO FOI POSSIVEL APLICAR. VISUAL RESTAURADO.", "COULD NOT APPLY. VISUALS RESTORED."},
		{"MARQUE QUAIS BOSSES O AUTO BOSS PODE FARMAR", "SELECT WHICH BOSSES AUTO BOSS CAN FARM"},
		{"AGUARDANDO A PRIMEIRA CONSULTA AO ESTOQUE.", "WAITING FOR FIRST STOCK CHECK."},
		{"SÓ CONTA ENQUANTO O STATUS ESTIVER SUBINDO", "ONLY COUNTS WHILE THE STAT INCREASES"},
		{"REDE ARASAKA // STATUS DO CLIENTE: ONLINE", "ARASAKA NETWORK // CLIENT: ONLINE"},
		{"COMPRA AUTOMATICA DO ESTOQUE SELECIONADO", "AUTO BUY SELECTED STOCK"},
		{"MARQUE APENAS OS PETS QUE DESEJA EXCLUIR", "SELECT ONLY PETS TO EXCLUDE"},
		{"PEDRA ESCURA, NOITE E ATMOSFERA SOMBRIA.", "DARK STONE, NIGHT AND GLOOMY ATMOSPHERE."},
		{"PAINEL PRONTO // VOCE ESTA NO CONTROLE", "PANEL READY // YOU ARE IN CONTROL"},
		{"STATUS // SELECIONE UM PLAYER PRIMEIRO", "STATUS // SELECT A PLAYER FIRST"},
		{"DIGITE A QUANTIDADE DE REPS POR CICLO", "ENTER REPS PER CYCLE"},
		{"INSERT  /  MOSTRAR OU OCULTAR PAINEL", "INSERT / SHOW OR HIDE PANEL"},
		{"NENHUM PET ENCONTRADO NO INVENTÁRIO!", "NO PETS FOUND IN INVENTORY!"},
		{"SISTEMA CARREGADO E PRONTO PARA USO.", "SYSTEM LOADED AND READY."},
		{"ARASAKA HUB - MODO TELA PRETA ATIVO", "ARASAKA HUB - BLACK SCREEN MODE ACTIVE"},
		{"SISTEMA // GERENCIADOR DE PROCESSOS", "SYSTEM // PROCESS MANAGER"},
		{"AREIA, POR DO SOL E CORES QUENTES.", "SAND, SUNSET AND WARM COLORS."},
		{"STATUS // NENHUM PLAYER DISPONÍVEL", "STATUS // NO PLAYERS AVAILABLE"},
		{"CONTROLE KILL // SISTEMA DE ALVOS", "KILL CONTROL // TARGET SYSTEM"},
		{"AGUARDANDO 1 MINUTO DE TREINO...", "WAITING FOR 1 MINUTE OF TRAINING..."},
		{"GELO, TONS FRIOS E NEBLINA AZUL.", "ICE, COLD TONES AND BLUE FOG."},
		{"INICIALIZANDO PAINEL DE CONTROLE", "INITIALIZING CONTROL PANEL"},
		{"INVENTÁRIO/COMPRA INDISPONÍVEL", "INVENTORY/PURCHASE UNAVAILABLE"},
		{"MANTENDO PLAYER NO LOCAL ATUAL", "KEEPING PLAYER AT CURRENT POSITION"},
		{"PROCESSOS // CONTROLE OFFLINE", "PROCESSES // CONTROL OFFLINE"},
		{"PROCURANDO MELHOR CONEXAO...", "SEARCHING FOR BETTER CONNECTION..."},
		{"SELECIONE O PET PARA EVOLUIR", "SELECT THE PET TO EVOLVE"},
		{"STATUS // NENHUM ALVO VÁLIDO", "STATUS // NO VALID TARGET"},
		{"SEM ESPAÇO/COMPRA BLOQUEADA", "NO SPACE/PURCHASE BLOCKED"},
		{"STATUS // ALVOS EM COOLDOWN", "STATUS // TARGETS ON COOLDOWN"},
		{"VERIFICANDO PROGRESSO ATUAL", "CHECKING CURRENT PROGRESS"},
		{"AVISO ENVIADO COM SUCESSO.", "NOTICE SENT SUCCESSFULLY."},
		{"CONFIRMANDO POR 2 SEGUNDOS", "CONFIRMING FOR 2 SECONDS"},
		{"NENHUM SERVIDOR ENCONTRADO", "NO SERVER FOUND"},
		{"SELECIONE O PET PARA TROCA", "SELECT A PET TO TRADE"},
		{"SEM JOGADORES DISPONÍVEIS!", "NO PLAYERS AVAILABLE!"},
		{"SERVIDOR COM MENOS PESSOAS", "SERVER WITH FEWER PLAYERS"},
		{"VISUAL ORIGINAL RESTAURADO", "ORIGINAL VISUALS RESTORED"},
		{"ENVIAR AVISO AOS USUARIOS", "SEND NOTICE TO USERS"},
		{"PROCESSOS // NENHUM ATIVO", "PROCESSES // NONE ACTIVE"},
		{"RESTAURAR VISUAL ORIGINAL", "RESTORE ORIGINAL VISUALS"},
		{"SEM JOGADORES DISPONÍVEIS", "NO PLAYERS AVAILABLE"},
		{"COMPRAR PET (AUTO HATCH)", "BUY PET (AUTO HATCH)"},
		{"FALHA // TENTE NOVAMENTE", "FAILED // TRY AGAIN"},
		{"FALHA AO TROCAR SERVIDOR", "FAILED TO SWITCH SERVER"},
		{"FARM ANTERIOR RESTAURADA", "PREVIOUS FARM RESTORED"},
		{"MODO FOTORREALISTA ULTRA", "ULTRA PHOTOREALISTIC MODE"},
		{"PARAR TODOS OS PROCESSOS", "STOP ALL PROCESSES"},
		{"ESCOLHER PET P/ EVOLUIR", "CHOOSE PET TO EVOLVE"},
		{"EXCLUSÕES // NÃO ATACAR", "EXCLUSIONS // DO NOT ATTACK"},
		{"KILL JOGADOR ESPECÍFICO", "KILL SPECIFIC PLAYER"},
		{"TESTE DE ALERTA DE BOSS", "BOSS ALERT TEST"},
		{"ERRO AO EXECUTAR QUEST", "QUEST EXECUTION ERROR"},
		{"NENHUM PET ENCONTRADO!", "NO PET FOUND!"},
		{"PROCURANDO SERVIDOR...", "SEARCHING FOR SERVER..."},
		{"PROGRESSO JÁ DETECTADO", "PROGRESS ALREADY DETECTED"},
		{"AUTO BOSS PRIORITÁRIO", "PRIORITY AUTO BOSS"},
		{"ESCOLHER PET P/ TROCA", "CHOOSE PET TO TRADE"},
		{"FALHA AO LER GETSTATE", "FAILED TO READ GETSTATE"},
		{"PACK REBIRTH", "OVERLORD REBIRTH PACK"},
		{"SALVAR & INICIAR FARM", "SAVE & START FARM"},
		{"SESSÃO NÃO DISPONÍVEL", "SESSION UNAVAILABLE"},
		{"VERIFICANDO SESSAO...", "VERIFYING SESSION..."},
		{"DESATIVAR TELA PRETA", "DISABLE BLACK SCREEN"},
		{"NOTIFICAÇÕES ARASAKA", "ARASAKA NOTIFICATIONS"},
		{"PROCURAR MELHOR PING", "FIND BETTER PING"},
		{"SEM QUEST DISPONÍVEL", "NO QUEST AVAILABLE"},
		{"STATUS // AGUARDANDO", "STATUS // WAITING"},
		{"USAR TODOS OS BOOSTS", "USE ALL BOOSTS"},
		{"AGUARDANDO ATIVAÇÃO", "WAITING TO START"},
		{"CUSTOM REBIRTH AUTO", "CUSTOM AUTO REBIRTH"},
		{"ESCOLHER PET / AURA", "CHOOSE PET / AURA"},
		{"ESTOQUE SELECIONADO", "SELECTED STOCK"},
		{"EVOLUÇÃO AUTOMÁTICA", "AUTO EVOLUTION"},
		{"FALHA NA REQUISICAO", "REQUEST FAILED"},
		{"ORIGINAL RESTAURADO", "ORIGINAL RESTORED"},
		{"PRONTO PARA TESTAR.", "READY TO TEST."},
		{"BEM-VINDO DE VOLTA", "WELCOME BACK"},
		{"COMPRAS CONCLUÍDAS", "PURCHASES COMPLETED"},
		{"CONFIGURAR REBIRTH", "CONFIGURE REBIRTH"},
		{"PAINEL DE CONTROLE", "CONTROL PANEL"},
		{"SELECIONAR JOGADOR", "SELECT PLAYER"},
		{"TROCAS AUTOMÁTICAS", "AUTO TRADING"},
		{"AGUARDANDO TREINO", "WAITING FOR TRAINING"},
		{"APOCALIPSE TOXICO", "TOXIC APOCALYPSE"},
		{"CICLO CONTROLADOR", "CYCLE CONTROLLER"},
		{"COMPRA AUTOMATICA", "AUTO BUY"},
		{"CONFIGURAR BOSSES", "CONFIGURE BOSSES"},
		{"ENVIANDO TESTE DE", "SENDING TEST FOR"},
		{"FUNÇÃO DESATIVADA", "FEATURE DISABLED"},
		{"KILL COM EXCLUSÃO", "KILL WITH EXCLUSIONS"},
		{"PAINEL DO SISTEMA", "SYSTEM PANEL"},
		{"PLAYER ESPECÍFICO", "SPECIFIC PLAYER"},
		{"RETENTANDO RÁPIDO", "RETRYING QUICKLY"},
		{"SELECIONAR PLAYER", "SELECT PLAYER"},
		{"SELEÇÃO DE BOSSES", "BOSS SELECTION"},
		{"SISTEMA CARREGADO", "SYSTEM LOADED"},
		{"BOSS PRIORITÁRIO", "PRIORITY BOSS"},
		{"EDITAR EXCLUSÕES", "EDIT EXCLUSIONS"},
		{"ESCOLHER JOGADOR", "CHOOSE PLAYER"},
		{"INVERNO RIGOROSO", "HARSH WINTER"},
		{"PET PARA EVOLUIR", "PET TO EVOLVE"},
		{"PROCURANDO QUEST", "SEARCHING FOR QUEST"},
		{"RETOMANDO RÁPIDO", "RESUMING QUICKLY"},
		{"SELECIONAR TODOS", "SELECT ALL"},
		{"TREINO DETECTADO", "TRAINING DETECTED"},
		{"VENDA AUTOMÁTICA", "AUTO SELL"},
		{"AGUARDANDO 0.5S", "WAITING 0.5S"},
		{"AGUARDANDO BOSS", "WAITING FOR BOSS"},
		{"COMPRA LIBERADA", "PURCHASE AVAILABLE"},
		{"CONSTRUTO ATIVO", "ACTIVE CONSTRUCT"},
		{"EFEITOS VISUAIS", "VISUAL EFFECTS"},
		{"ENVIO CONCLUÍDO", "SENT SUCCESSFULLY"},
		{"ESTILOS VISUAIS", "VISUAL STYLES"},
		{"FALHA NO REJOIN", "REJOIN FAILED"},
		{"FARMS RETOMADAS", "FARMS RESUMED"},
		{"LIGA OU DESLIGA", "TURNS ON OR OFF"},
		{"MODO CONTROLADO", "CONTROLLED MODE"},
		{"MODO TELA PRETA", "BLACK SCREEN MODE"},
		{"PROGRESSO PAROU", "PROGRESS STOPPED"},
		{"PROXIMO RESTOCK", "NEXT RESTOCK"},
		{"PRÓXIMO RESTOCK", "NEXT RESTOCK"},
		{"SELECIONAR ALVO", "SELECT TARGET"},
		{"SEM CONFIRMACAO", "NOT CONFIRMED"},
		{"STATUS COMPACTO", "COMPACT STATUS"},
		{"TEMPO DE SESSAO", "SESSION TIME"},
		{"TREINO ANTERIOR", "PREVIOUS TRAINING"},
		{"ALERTA ENVIADO", "ALERT SENT"},
		{"ENCHANTAMENTOS", "ENCHANTMENTS"},
		{"EXCLUIR AMIGOS", "EXCLUDE FRIENDS"},
		{"FALHA EM BRAWL", "BRAWL FAILED"},
		{"FARMS PAUSADAS", "FARMS PAUSED"},
		{"FUNÇÃO ATIVADA", "FEATURE ENABLED"},
		{"ITENS VISIVEIS", "VISIBLE ITEMS"},
		{"LIMPAR SELEÇÃO", "CLEAR SELECTION"},
		{"LOJA SEM ITENS", "STORE HAS NO ITEMS"},
		{"ORIGINAL ATIVO", "ORIGINAL ACTIVE"},
		{"PET PARA TROCA", "PET TO TRADE"},
		{"POUCAS PESSOAS", "FEW PLAYERS"},
		{"QUEST COMPLETA", "QUEST COMPLETE"},
		{"QUEST LIBERADA", "QUEST AVAILABLE"},
		{"REALISTA / PBR", "REALISTIC / PBR"},
		{"REPOSICIONANDO", "REPOSITIONING"},
		{"TEMPO RESTANTE", "TIME LEFT"},
		{"AGUARDANDO 4S", "WAITING 4S"},
		{"AVISO ENVIADO", "NOTICE SENT"},
		{"AVISO OFICIAL", "OFFICIAL NOTICE"},
		{"CARREGANDO...", "LOADING..."},
		{"CONFIGURAÇÕES", "SETTINGS"},
		{"DIGITE A META", "ENTER YOUR GOAL"},
		{"ENCANTAMENTOS", "ENCHANTMENTS"},
		{"ERRO NA QUEST", "QUEST ERROR"},
		{"FALHA DE REDE", "NETWORK ERROR"},
		{"FARM ANTERIOR", "PREVIOUS FARM"},
		{"FARM DE FORÇA", "STRENGTH FARM"},
		{"MENOS PESSOAS", "FEWER PLAYERS"},
		{"MODO ANTI-LAG", "ANTI-LAG MODE"},
		{"PAINEL PRONTO", "PANEL READY"},
		{"PULANDO FORTE", "HIGH JUMP"},
		{"PULANDO LENTO", "SLOW JUMP"},
		{"QUEST DE BOSS", "BOSS QUEST"},
		{"REENTRANDO...", "REJOINING..."},
		{"SEM PROGRESSO", "NO PROGRESS"},
		{"VIBE AMBIENTE", "AMBIENT VIBE"},
		{"AUTO EVOLUIR", "AUTO EVOLVE"},
		{"DESCONHECIDO", "UNKNOWN"},
		{"DURABILIDADE", "DURABILITY"},
		{"ESCOLHER PET", "CHOOSE PET"},
		{"FARM REBIRTH", "REBIRTH FARM"},
		{"GIRAR ROLETA", "SPIN WHEEL"},
		{"INDISPONÍVEL", "UNAVAILABLE"},
		{"POSICIONANDO", "POSITIONING"},
		{"REBIRTH META", "REBIRTH GOAL"},
		{"SESSÃO ATIVA", "ACTIVE SESSION"},
		{"TRAVAR LOCAL", "LOCK POSITION"},
		{"ATUALIZANDO", "UPDATING"},
		{"CALCULADORA", "CALCULATOR"},
		{"COMPRAR PET", "BUY PET"},
		{"EM EXECUCAO", "RUNNING"},
		{"ENVIANDO...", "SENDING..."},
		{"MODO TERROR", "HORROR MODE"},
		{"NENHUM ITEM", "NO ITEMS"},
		{"PERFORMANCE", "PERFORMANCE"},
		{"PRIORITÁRIO", "PRIORITY"},
		{"RESTAURANDO", "RESTORING"},
		{"SEM HANDLER", "NO HANDLER"},
		{"TEMPO ATIVO", "ACTIVE TIME"},
		{"TREINAMENTO", "TRAINING"},
		{"VELHO OESTE", "WILD WEST"},
		{"VERIFICANDO", "CHECKING"},
		{"AGUARDANDO", "WAITING"},
		{"AUTO ABRIR", "AUTO OPEN"},
		{"AUTO TROCA", "AUTO TRADE"},
		{"AVISO BOSS", "BOSS ALERT"},
		{"CARREGANDO", "LOADING"},
		{"CONECTANDO", "CONNECTING"},
		{"CONFIGURAR", "CONFIGURE"},
		{"DESATIVADO", "DISABLED"},
		{"DISPONÍVEL", "AVAILABLE"},
		{"EXECUTANDO", "RUNNING"},
		{"FARM FORCA", "STRENGTH FARM"},
		{"IGNORAR  ×", "IGNORE  ×"},
		{"KILL TODOS", "KILL ALL"},
		{"MAIN FORÇA", "MAIN STRENGTH"},
		{"NENHUM PET", "NO PET"},
		{"P/ EVOLUIR", "TO EVOLVE"},
		{"PROCURANDO", "SEARCHING"},
		{"RECOMPENSA", "REWARD"},
		{"REPETIÇÕES", "REPETITIONS"},
		{"RETORNANDO", "RETURNING"},
		{"SELECIONAR", "SELECT"},
		{"SEM ESPAÇO", "NO SPACE"},
		{"TELEPORTES", "TELEPORTS"},
		{"AGILIDADE", "AGILITY"},
		{"COLETANDO", "COLLECTING"},
		{"COMPRANDO", "BUYING"},
		{"CONECTADO", "CONNECTED"},
		{"DESLIGADO", "OFF"},
		{"DESMARCAR", "UNSELECT"},
		{"ELIMINADO", "DEFEATED"},
		{"FARM BOSS", "BOSS FARM"},
		{"INDO PARA", "MOVING TO"},
		{"INICIANDO", "STARTING"},
		{"JOGADORES", "PLAYERS"},
		{"NAVEGACAO", "NAVIGATION"},
		{"PROCESSOS", "PROCESSES"},
		{"PROGRESSO", "PROGRESS"},
		{"RESTAURAR", "RESTORE"},
		{"RETOMANDO", "RESUMING"},
		{"SELECIONE", "SELECT"},
		{"SEM QUEST", "NO QUEST"},
		{"ATACANDO", "ATTACKING"},
		{"ATIVO  ✓", "ACTIVE  ✓"},
		{"COMPRADO", "PURCHASED"},
		{"CONEXÕES", "CONNECTIONS"},
		{"ENVIANDO", "SENDING"},
		{"ESCOLHER", "CHOOSE"},
		{"ESGOTADO", "SOLD OUT"},
		{"EXPIRADO", "EXPIRED"},
		{"MARCADOS", "SELECTED"},
		{"MODO RTX", "RTX MODE"},
		{"P/ TROCA", "TO TRADE"},
		{"RECEBIDO", "RECEIVED"},
		{"SEGUNDOS", "SECONDS"},
		{"SO FORCA", "STRENGTH ONLY"},
		{"APLICAR", "APPLY"},
		{"ATIVADO", "ENABLED"},
		{"CLIENTE", "CLIENT"},
		{"COMPRAR", "BUY"},
		{"COMPRAS", "PURCHASES"},
		{"ESTOQUE", "STOCK"},
		{"JOGADOR", "PLAYER"},
		{"MAQUINA", "MACHINE"},
		{"MARCADO", "SELECTED"},
		{"MINUTOS", "MINUTES"},
		{"MÁQUINA", "MACHINE"},
		{"NENHUMA", "NONE"},
		{"PESSOAS", "PEOPLE"},
		{"PULANDO", "JUMPING"},
		{"RESTOCK", "RESTOCK"},
		{"SISTEMA", "SYSTEM"},
		{"ACESSO", "ACCESS"},
		{"ATIVO:", "ACTIVE: "},
		{"ATIVOS", "ACTIVE"},
		{"AVISOS", "NOTICES"},
		{"DIGITE", "ENTER"},
		{"ENVIAR", "SEND"},
		{"FUNCAO", "FEATURE"},
		{"FUNÇÃO", "FEATURE"},
		{"GRATIS", "FREE"},
		{"INICIO", "HOME"},
		{"LIGADO", "ON"},
		{"MARCAR", "SELECT"},
		{"MINUTO", "MINUTE"},
		{"MISSAO", "QUEST"},
		{"MISSÃO", "QUEST"},
		{"NENHUM", "NONE"},
		{"OPÇÕES", "OPTIONS"},
		{"OUTROS", "OTHERS"},
		{"REJOIN", "REJOIN"},
		{"SESSÃO", "SESSION"},
		{"STATUS", "STATUS"},
		{"TESTAR", "TEST"},
		{"TREINO", "TRAINING"},
		{"ULTIMA", "LAST"},
		{"ÚLTIMA", "LAST"},
		{"ATIVO", "ACTIVE"},
		{"DADOS", "DATA"},
		{"FALHA", "ERROR"},
		{"FORCA", "STRENGTH"},
		{"FORÇA", "STRENGTH"},
		{"TESTE", "TEST"},
		{"ALVO", "TARGET"},
		{"ERRO", "ERROR"},
		{"PESO", "WEIGHT"},
	},
}

-- Shared navigation and new feature labels.
do
	local additions = {
		{"DOAR","DONATE"},
		{"VISUAL","VISUALS"},
		{"AUTO SELL PETS","AUTO SELL PETS"},
		{"selecione quais pets vender","select which pets to sell"},
		{"DOAR ITENS","DONATE ITEMS"},
		{"DESTINATÁRIO","RECIPIENT"},
		{"ITENS DISPONÍVEIS","AVAILABLE ITEMS"},
		{"DISPONÍVEL PARA DOAR","AVAILABLE TO DONATE"},
		{"Buscar jogador...","Search player..."},
		{"Buscar item...","Search item..."},
		{"AUTO SPIN // PASSIVAS DOS PETS","AUTO SPIN // PET PASSIVES"},
		{"ABRIR INVENTÁRIO DE ENCANTAMENTO","OPEN ENCHANTMENT INVENTORY"},
		{"INVENTÁRIO DE ENCANTAMENTO","ENCHANTMENT INVENTORY"},
		{"Escolha o pet e marque as passivas e níveis aceitos.","Choose a pet and mark acceptable passives and tiers."},
		{"MARQUE PASSIVAS E NÍVEIS","SELECT PASSIVES AND TIERS"},
		{"Escolha o pet e as passivas no inventário.","Choose a pet and passives in the inventory."},
		{"ALVOS SELECIONADOS","SELECTED TARGETS"},
		{"NENHUM PET SELECIONADO","NO PET SELECTED"},
		{"GIROS RESTANTES","SPINS REMAINING"},
		{"PASSIVAS DOS PETS","PET PASSIVES"},
	}
	for index = #additions, 1, -1 do table.insert(TRANSLATIONS.en, 1, additions[index]) end
end

local function normalizedLanguage(value)
	local base = tostring(value or "en"):lower():match("^[a-z]+") or "en"
	for _, lang in ipairs(LANGUAGE_ORDER) do
		if lang == base then return base end
	end
	return "en" 
end
 
 
local FOLD_ACCENTS = {
	["Á"]="a", ["À"]="a", ["Â"]="a", ["Ã"]="a", ["Ä"]="a",
	["á"]="a", ["à"]="a", ["â"]="a", ["ã"]="a", ["ä"]="a",
	["É"]="e", ["È"]="e", ["Ê"]="e", ["Ë"]="e",
	["é"]="e", ["è"]="e", ["ê"]="e", ["ë"]="e",
	["Í"]="i", ["Ì"]="i", ["Î"]="i", ["Ï"]="i",
	["í"]="i", ["ì"]="i", ["î"]="i", ["ï"]="i",
	["Ó"]="o", ["Ò"]="o", ["Ô"]="o", ["Õ"]="o", ["Ö"]="o",
	["ó"]="o", ["ò"]="o", ["ô"]="o", ["õ"]="o", ["ö"]="o",
	["Ú"]="u", ["Ù"]="u", ["Û"]="u", ["Ü"]="u", ["Ç"]="c",
	["ú"]="u", ["ù"]="u", ["û"]="u", ["ü"]="u", ["ç"]="c",
}

-- New UI vocabulary, shared with the existing language engine.
do
	table.insert(TRANSLATIONS["en"],{"RANKING // COMUNIDADE ARASAKA","RANKING // ARASAKA COMMUNITY"})
	table.insert(TRANSLATIONS["en"],{"Recordes registrados • inativos saem após 72h","Recorded peaks • inactive entries expire after 72h"})
	table.insert(TRANSLATIONS["en"],{"Renascimentos","Rebirths"})
	table.insert(TRANSLATIONS["en"],{"Brawls","Brawls"})
	table.insert(TRANSLATIONS["en"],{"Kills","Kills"})
	table.insert(TRANSLATIONS["en"],{"Tempo de uso","Usage time"})
	table.insert(TRANSLATIONS["en"],{"Lendo valores da conta; tempo conta enquanto o Arasaka funciona.","Reading account stats; time counts while Arasaka is running."})
	table.insert(TRANSLATIONS["en"],{"Conectando ao ranking...","Connecting to rankings..."})
	table.insert(TRANSLATIONS["en"],{"Aguardando primeiro envio","Waiting for first report"})
	table.insert(TRANSLATIONS["en"],{"Aguardando próximo envio","Waiting for next report"})
	table.insert(TRANSLATIONS["en"],{"Dados enviados","Stats sent"})
	table.insert(TRANSLATIONS["en"],{"intervalo","interval"})
	table.insert(TRANSLATIONS["en"],{"Ranking atualizado às","Rankings updated at"})
	table.insert(TRANSLATIONS["en"],{"Primeira classificação em preparação","Preparing first rankings"})
	table.insert(TRANSLATIONS["en"],{"Nenhum registro nesta categoria ainda.","No entries in this category yet."})
	table.insert(TRANSLATIONS["en"],{"Aguardando a classificação...","Waiting for rankings..."})
	table.insert(TRANSLATIONS["en"],{"Carregando nome...","Loading name..."})
	table.insert(TRANSLATIONS["en"],{"Ranking temporariamente indisponível","Rankings temporarily unavailable"})
	table.insert(TRANSLATIONS["en"],{"Aguardando os status carregarem","Waiting for stats to load"})
	table.insert(TRANSLATIONS["en"],{"CRÉDITOS","CREDITS"})
	table.insert(TRANSLATIONS["en"],{"Obrigado por fazer parte da nossa comunidade.","Thank you for being part of our community."})
	table.insert(TRANSLATIONS["en"],{"COPIAR LINK DO DISCORD","COPY DISCORD LINK"})
	table.insert(TRANSLATIONS["en"],{"Entre no servidor para novidades e suporte.","Join the server for news and support."})
	table.insert(TRANSLATIONS["en"],{"Link copiado! Cole no Discord ou navegador.","Link copied! Paste it in Discord or your browser."})
	table.insert(TRANSLATIONS["en"],{"Cópia automática indisponível. Selecione o link acima para copiar.","Automatic copy unavailable. Select the link above to copy."})
	table.insert(TRANSLATIONS["en"],{"ARASAKA // CHAT GLOBAL","ARASAKA // GLOBAL CHAT"})
	table.insert(TRANSLATIONS["en"],{"CHAT","CHAT"})
	table.insert(TRANSLATIONS["en"],{"PETS","PETS"})
	table.insert(TRANSLATIONS["en"],{"KILL","KILL"})
	table.insert(TRANSLATIONS["en"],{"Escreva sua mensagem...","Write a message..."})
	table.insert(TRANSLATIONS["en"],{"Conectando ao chat; o servidor pode estar iniciando.","Connecting to chat; the server may be starting."})
	table.insert(TRANSLATIONS["en"],{"Conexão perdida; tentando reconectar.","Connection lost; reconnecting."})
	table.insert(TRANSLATIONS["en"],{"Aguarde a conexão antes de enviar.","Wait for the connection before sending."})
	table.insert(TRANSLATIONS["en"],{"conectado(s)","connected"})
	table.insert(TRANSLATIONS["en"],{"AUTO BOOSTS","AUTO BOOSTS"})
	table.insert(TRANSLATIONS["en"],{"Desativado","Disabled"})
	table.insert(TRANSLATIONS["en"],{"Aguardando personagem renascer.","Waiting for character to respawn."})
	table.insert(TRANSLATIONS["en"],{"Escolha pelo menos um boss nas configurações.","Select at least one boss in settings."})
	table.insert(TRANSLATIONS["en"],{"Aguardando um dos bosses selecionados aparecer.","Waiting for a selected boss to spawn."})
	table.insert(TRANSLATIONS["en"],{"Boss derrotado; aguardando o baú.","Boss defeated; waiting for the chest."})
	table.insert(TRANSLATIONS["en"],{"Coletando o baú antes de voltar à farm.","Collecting the chest before returning to farm."})
	table.insert(TRANSLATIONS["en"],{"Atacando o boss selecionado.","Attacking the selected boss."})
	table.insert(TRANSLATIONS["en"],{"Pausado para a prioridade do boss.","Paused for boss priority."})
	table.insert(TRANSLATIONS["en"],{"Farm desativada; ative uma função para começar.","Farm disabled; enable a function to start."})
	table.insert(TRANSLATIONS["en"],{"Treinando com o time Custom selecionado.","Training with the selected Custom team."})
	table.insert(TRANSLATIONS["en"],{"Escolha os pets do time Custom.","Select pets for the Custom team."})
	table.insert(TRANSLATIONS["en"],{"Pet do Custom não encontrado; selecione novamente.","Custom pet not found; select it again."})
	table.insert(TRANSLATIONS["en"],{"Rebirth automático ativo; acompanhando a meta.","Auto rebirth enabled; tracking the target."})
	table.insert(TRANSLATIONS["en"],{"Treino automático ativo.","Auto training enabled."})
	table.insert(TRANSLATIONS["en"],{"Escolha o jogador para a troca.","Select a player to trade with."})
	table.insert(TRANSLATIONS["en"],{"O jogador selecionado saiu do servidor.","The selected player left the server."})
	table.insert(TRANSLATIONS["en"],{"Escolha o tipo de pet para a troca.","Select a pet type to trade."})
	table.insert(TRANSLATIONS["en"],{"Sem cópias desse pet no inventário.","No copies of this pet in inventory."})
	table.insert(TRANSLATIONS["en"],{"Aguardando inventário...","Waiting for inventory..."})
	table.insert(TRANSLATIONS["en"],{"Solicitação enviada; aguardando o jogador aceitar.","Request sent; waiting for the player to accept."})
	table.insert(TRANSLATIONS["en"],{"Preparando solicitação de troca.","Preparing trade request."})
	table.insert(TRANSLATIONS["en"],{"Falha ao enviar solicitação de troca.","Failed to send trade request."})
	table.insert(TRANSLATIONS["en"],{"Evento de troca indisponível.","Trade event unavailable."})
	table.insert(TRANSLATIONS["en"],{"Retornando à farm anterior.","Returning to previous farm."})
	table.insert(TRANSLATIONS["en"],{"Status","Status"})
end
table.insert(TRANSLATIONS["en"],{"AUTO FARM BOSS + TIME DE DANO","AUTO FARM BOSS + DAMAGE TEAM"})
table.insert(TRANSLATIONS["en"],{"OCULTAR HUD DO TOPO","HIDE TOP HUD"})
table.insert(TRANSLATIONS["en"],{"OCULTAR CLASSIFICAÇÃO","HIDE PLAYER LIST"})
function ArasakaI18n:Normalize(text, positions)
	local parts, starts, finishes, words = {}, {}, {}, {}
	local byteIndex = 1
	for offset, codepoint in utf8.codes(text) do
		local char = utf8.char(codepoint)
		local folded = FOLD_ACCENTS[char] or char:lower()
		parts[#parts + 1] = folded
		if positions then
			local word = (codepoint < 128 and char:match("[%w_]") ~= nil)
				or (codepoint >= 192 and codepoint <= 687)
				or (codepoint >= 880 and codepoint <= 1327)
				or (codepoint >= 12352 and codepoint <= 40959)
			for _ = 1, #folded do
				starts[byteIndex], finishes[byteIndex], words[byteIndex] = offset, offset + #char - 1, word
				byteIndex = byteIndex + 1
			end
		end
	end
	return table.concat(parts), starts, finishes, words
end
function ArasakaI18n:BuildIndex()
	self.Index, self.Cache, self.CacheKeys, self.CacheNext = {}, {}, {}, 1
	for _, pair in ipairs(TRANSLATIONS[self.Language] or {}) do
		local source, _, _, words = self:Normalize(pair[1], true)
		local node = self.Index
		for i = 1, #source do
			local byte = source:sub(i, i)
			node[byte] = node[byte] or {}
			node = node[byte]
		end
		 
		if not node.Translation then
			node.Translation = pair[2]
			node.StartsWord, node.EndsWord = words[1], words[#source]
		end
	end
end
function ArasakaI18n:TranslatePlain(text)
	if #text == 0 then return text end
	local folded, starts, finishes, words = self:Normalize(text, true)
	local result, cursor, i = {}, 1, 1
	while i <= #folded do
		local node, j, bestEnd, bestText = self.Index, i, nil, nil
		 
		if i == 1 or starts[i] ~= starts[i-1] then
			while j <= #folded do
				node = node[folded:sub(j, j)]
				if not node then break end
				if node.Translation and (j == #folded or finishes[j] ~= finishes[j+1])
					and (not node.StartsWord or not words[i-1])
					and (not node.EndsWord or not words[j+1]) then
					bestEnd, bestText = j, node.Translation
				end
				j = j + 1
			end
		end
		if bestEnd then
			result[#result+1] = text:sub(cursor, starts[i]-1)
			result[#result+1] = bestText
			cursor, i = finishes[bestEnd]+1, bestEnd+1
		else
			i = i + 1
		end
	end
	result[#result+1] = text:sub(cursor)
	return table.concat(result)
end
function ArasakaI18n:Translate(text, richText)
	if not self.Active or type(text) ~= "string" or text == "" or #text > 4096 then return text end
	local key = (richText and "R:" or "P:") .. text
	local cached = self.Cache[key]
	if cached ~= nil then return cached end
	local translated
	if richText then
		local pieces, cursor = {}, 1
		 
		while cursor <= #text do
			local first, last = text:find("<[^>]+>", cursor)
			if not first then pieces[#pieces+1] = self:TranslatePlain(text:sub(cursor)); break end
			pieces[#pieces+1] = self:TranslatePlain(text:sub(cursor, first-1))
			pieces[#pieces+1] = text:sub(first, last)
			cursor = last+1
		end
		translated = table.concat(pieces)
	else
		translated = self:TranslatePlain(text)
	end
	 
	if #text <= 512 and not text:find("%d") then
		local slot = self.CacheNext
		local old = self.CacheKeys[slot]
		if old then self.Cache[old] = nil end
		self.CacheKeys[slot], self.Cache[key] = key, translated
		self.CacheNext = slot % 256 + 1
	end
	return translated
end
function ArasakaI18n:UpdateObject(obj, property)
	if not self.Active or not obj or not obj.Parent or obj.Name == "ArasakaLanguageButton" then return end
	local source = self.Sources[obj]
	if type(source) ~= "string" then return end
	local rendered = self:Translate(source, obj.RichText)
	self.Rendered[obj] = rendered
	if obj[property] ~= rendered then obj[property] = rendered end
end
function ArasakaI18n:Owned(obj)
	local cur = obj
	while cur and cur ~= self.PlayerGui do
		if cur:IsA("ScreenGui") then return cur.Name:sub(1,7) == "Arasaka" end
		cur = cur.Parent
	end
	return false
end
function ArasakaI18n:Queue(obj)
	self.Pending[obj] = true
	if self.FlushScheduled then return end
	self.FlushScheduled = true
	local generation = self.Generation
	task.defer(function()
		if not self.Active or self.Generation ~= generation then return end
		self.FlushScheduled = false
		local pending = self.Pending
		self.Pending = setmetatable({}, {__mode = "k"})
		for target in pairs(pending) do
			if self.Connections[target] and target.Parent then
				self:UpdateObject(target, target:IsA("TextBox") and "PlaceholderText" or "Text")
			end
		end
	end)
end
function ArasakaI18n:Bind(obj)
	if not self.Active or not self:Owned(obj) or self.Connections[obj]
		or obj.Name == "ArasakaLanguageButton" or obj:GetAttribute("ArasakaNoTranslate") then return end
	local property
	if obj:IsA("TextLabel") or obj:IsA("TextButton") then property = "Text"
	elseif obj:IsA("TextBox") then property = "PlaceholderText"
	else return end
	self.Sources[obj] = obj[property]
	self.Connections[obj] = obj:GetPropertyChangedSignal(property):Connect(function()
		if not self.Active or obj[property] == self.Rendered[obj] then return end
		self.Sources[obj] = obj[property]
		self:Queue(obj)
	end)
	self:Queue(obj)
end
function ArasakaI18n:Unbind(obj, restore)
	local connection = self.Connections[obj]
	if connection then connection:Disconnect(); self.Connections[obj] = nil end
	if restore and obj.Parent and self.Sources[obj] ~= nil then
		local property = obj:IsA("TextBox") and "PlaceholderText" or "Text"
		 
		if obj[property] == self.Rendered[obj] then obj[property] = self.Sources[obj] end
	end
	self.Pending[obj], self.Sources[obj], self.Rendered[obj] = nil, nil, nil
end
function ArasakaI18n:UnwatchRoot(root)
	local connections = self.RootConnections[root]
	if not connections then return end
	if connections then
		for _, connection in ipairs(connections) do connection:Disconnect() end
		self.RootConnections[root] = nil
	end
	if root then
		for _, obj in ipairs(root:GetDescendants()) do self:Unbind(obj, true) end
	end
end
function ArasakaI18n:WatchRoot(root)
	if not self.Active or not root:IsA("ScreenGui") or root.Name:sub(1,7) ~= "Arasaka"
		or self.RootConnections[root] then return end
	self.RootConnections[root] = {
		root.DescendantAdded:Connect(function(obj) self:Bind(obj) end),
		root.DescendantRemoving:Connect(function(obj) self:Unbind(obj, true) end),
	}
	for _, obj in ipairs(root:GetDescendants()) do self:Bind(obj) end
end
function ArasakaI18n:Deactivate()
	self.Active = false
	self.Generation = (self.Generation or 0)+1
	if self.RootAdded then self.RootAdded:Disconnect(); self.RootAdded = nil end
	if self.RootRemoving then self.RootRemoving:Disconnect(); self.RootRemoving = nil end
	for root in pairs(self.RootConnections or {}) do self:UnwatchRoot(root) end
	for obj in pairs(self.Connections) do self:Unbind(obj, true) end
	self.Index, self.Cache, self.CacheKeys = nil, nil, nil
	self.Pending = setmetatable({}, {__mode = "k"})
	self.FlushScheduled = false
end
function ArasakaI18n:Activate()
	if self.Active or self.Language == "pt" or not self.PlayerGui then return end
	self.Active = true
	self.Generation = (self.Generation or 0)+1
	self.Pending = setmetatable({}, {__mode = "k"})
	self.RootConnections = {}
	self:BuildIndex()
	self.RootAdded = self.PlayerGui.ChildAdded:Connect(function(root)
		 
		local generation = self.Generation
		task.defer(function()
			if self.Active and self.Generation == generation and root.Parent == self.PlayerGui then self:WatchRoot(root) end
		end)
	end)
	self.RootRemoving = self.PlayerGui.ChildRemoved:Connect(function(root) self:UnwatchRoot(root) end)
	for _, root in ipairs(self.PlayerGui:GetChildren()) do self:WatchRoot(root) end
end
function ArasakaI18n:SetLanguage(lang)
	local chosen = normalizedLanguage(lang)
	if chosen == self.Language and (chosen == "pt" or self.Active) then return end
	self.Language = chosen
	if chosen == "pt" then self:Deactivate(); return end
	if not self.Active then self:Activate(); return end
	self:BuildIndex()
	for obj in pairs(self.Connections) do self:Queue(obj) end
end
function ArasakaI18n:NextLanguage()
	for index, lang in ipairs(LANGUAGE_ORDER) do
		if lang == self.Language then
			self:SetLanguage(LANGUAGE_ORDER[index % #LANGUAGE_ORDER+1])
			return self.Language
		end
	end
	self:SetLanguage("pt")
	return self.Language
end
function ArasakaI18n:Start(playerGui)
	 
	if self.PlayerGui ~= playerGui then self:Deactivate() end
	self.PlayerGui = playerGui
	if self.Language ~= "pt" then self:Activate() end
end
function ArasakaI18n:Stop()
	self:Deactivate()
	self.PlayerGui = nil
end

local Farms = { Name = "Farms" }
local Visual = { Name = "Visual" }
local Chat = { Name = "Chat", Initialized = false, Loading = false }
local Teleports = { Name = "Teleports" }
local Pets = { Name = "Pets" }
local Calculator = { Name = "Calculator" }
local System = { Name = "System" }
local ProcessControlModule
local Bridge = rawget(_G, "ArasakaBridge")
if type(Bridge) ~= "table" then
	Bridge = { generation = 0 }
	rawset(_G, "ArasakaBridge", Bridge)
end
if type(Bridge.cleanup) == "function" then
	pcall(Bridge.cleanup)
end
Bridge.generation = (Bridge.generation or 0) + 1
local RUN_GENERATION = Bridge.generation
local Runtime = { Running = true }
if rawget(_G, "ArasakaScriptRunning") ~= nil then
	rawset(_G, "ArasakaScriptRunning", false)
end
if rawget(_G, "ArasakaKillWorkerToken") ~= nil then
	rawset(_G, "ArasakaKillWorkerToken", (rawget(_G, "ArasakaKillWorkerToken") or 0) + 1)
end
task.wait(0.01)
rawset(_G, "ArasakaScriptRunning", nil)
rawset(_G, "ArasakaKeyWatcherRunning", nil)
rawset(_G, "ArasakaKillState", nil)
rawset(_G, "ArasakaKillWorkerToken", nil)
rawset(_G, "ArasakaCore", nil)
rawset(_G, "ArasakaProcessControl", nil)
rawset(_G, "ArasakaPerf", nil)
rawset(_G, "ArasakaPerfBegin", nil)
rawset(_G, "ArasakaPerfEnd", nil)
function Core:IsAlive()
	return Runtime.Running == true and Bridge.generation == RUN_GENERATION
end
function Core:SetRunning(value)
	Runtime.Running = value == true
	if not Runtime.Running then
		self:StopAllWorkers()
	end
end
function Core:NextWorkerGeneration(name)
	local generation = (self.WorkerGeneration[name] or 0) + 1
	self.WorkerGeneration[name] = generation
	return generation
end
function Core:IsWorkerCurrent(name, generation)
	return self.WorkerGeneration[name] == generation
end
function Core:StartWorker(name, callback)
	local competing={['Farms.TargetRebirth']=true,['Farms.CustomRebirth']=true,['Farms.AutoReps']=true,
		['Farms.AutoUnified']=true,['Farms.TrainingWatchdog']=true,['Farms.Overlord']=true,
		['Farms.FarmOp']=true,['Farms.MainStrengthOp']=true}
	if (self.QuestAgilityTrainingPaused or self.QuestFarmPaused or self.BossFarmPaused)and competing[name]then
		return false,"Treino pausado temporariamente para quest/boss"
	end
	if not self:IsAlive() then
		return false, "Execucao invalidada"
	end
	if type(name) ~= "string" or type(callback) ~= "function" then
		return false, "Processo invalido"
	end
	local generation = self:NextWorkerGeneration(name)
	self.Workers[name] = { generation = generation, running = true, startedAt = os.clock() }
	task.spawn(function()
		if not self:IsAlive() or not self:IsWorkerCurrent(name,generation) then return end
		local queued=self.Workers[name]
		if not queued or not queued.running or queued.generation~=generation then return end
		local ok, err = pcall(function()
			callback(function()
				local worker = self.Workers[name]
				return self:IsAlive()
					and worker ~= nil
					and worker.running == true
					and self:IsWorkerCurrent(name, generation)
			end, generation)
		end)
		local worker = self.Workers[name]
		if worker and worker.generation == generation then
			worker.running = false
			self.Workers[name] = nil
		end
		if not ok then
			if name == "Farms.BossPosition" and self:IsWorkerCurrent(name, generation) then self:SetBossInverted("Normal", false) end
			warn("[ARASAKA][WORKER:" .. name .. "] Erro:", err)
		end
	end)
	return true, generation
end
function Core:StopWorker(name)
	if name == "Farms.BossPosition" then self:ResetBossAltitude("Normal"); self:SetBossInverted("Normal", false) end
	local worker = self.Workers[name]
	self:NextWorkerGeneration(name)
	if worker then worker.running = false end
	self.Workers[name] = nil
	return true
end
function Core:IsWorkerRunning(name)
	local worker = self.Workers[name]
	return worker ~= nil and worker.running == true
end
function Core:StopAllWorkers()
	local names = {}
	for name in pairs(self.Workers) do
		table.insert(names, name)
	end
	for _, name in ipairs(names) do
		self:StopWorker(name)
	end
end
function Core:RegisterModule(name, module)
	if type(name) ~= "string" or name == "" or type(module) ~= "table" then
		return false
	end
	self.Modules[name] = module
	if self.States[name] == nil then self.States[name] = false end
	return true
end
function Core:IsRunning(name)
	return self.States[name] == true
end
function Core:TrackConnection(owner, connection)
	if not connection then return connection end
	self.Connections[owner] = self.Connections[owner] or {}
	table.insert(self.Connections[owner], connection)
	return connection
end
function Core:PruneDisconnectedConnections()
	local removed = 0
	for owner, connections in pairs(self.Connections) do
		for i = #connections, 1, -1 do
			local conn = connections[i]
			local ok, connected = pcall(function()
				return conn ~= nil and conn.Connected
			end)
			if not ok or connected ~= true then
				table.remove(connections, i)
				removed += 1
			end
		end
		if #connections == 0 then
			self.Connections[owner] = nil
		end
	end
	return removed
end
function Core:MemoryHousekeeping()
	if not self:IsAlive() then return end
	local pruned = self:PruneDisconnectedConnections()
	local pgui = player and player:FindFirstChildOfClass("PlayerGui")
	local nGui = pgui and pgui:FindFirstChild("ArasakaNotificationGui")
	local holder = nGui and nGui:FindFirstChild("Holder")
	local expired = 0
	if holder then
		local now = os.clock()
		for _, child in ipairs(holder:GetChildren()) do
			if child.Name == "Notificacao" and child:IsA("Frame") then
				local expireAt = child:GetAttribute("ArasakaExpireAt")
				if type(expireAt) == "number" and now > expireAt then
					child:Destroy()
					expired += 1
				end
			end
		end
	end
	local stats = self.MemoryHousekeepingStats
	if not stats then
		stats = {}
		self.MemoryHousekeepingStats = stats
	end
	stats.ranAt = os.clock()
	stats.disconnectedRefs = pruned
	stats.expiredNotifications = expired
	stats.connectionCount = self:GetConnectionCount()
	local statsService = game:GetService("Stats")
	local function readRobloxMB(callback)
		local ok, value = pcall(callback)
		return ok and type(value) == "number" and value or nil
	end
	local totalMB = readRobloxMB(function() return statsService:GetTotalMemoryUsageMb() end)
	local heapMB = readRobloxMB(function()
		return statsService:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.LuaHeap)
	end)
	local instancesMB = readRobloxMB(function()
		return statsService:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.Instances)
	end)
	local signalsMB = readRobloxMB(function()
		return statsService:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.Signals)
	end)
	local countWorkers = 0
	for _, worker in pairs(self.Workers) do
		if worker.running then countWorkers += 1 end
	end
	stats.totalMB, stats.luaHeapMB = totalMB, heapMB
	stats.instancesMB, stats.signalsMB = instancesMB, signalsMB
	stats.workerCount = countWorkers
	stats.shopRebuilds = self.MemAuditCounters.shopRebuilds
	if totalMB and not stats.baselineMB then stats.baselineMB = totalMB end
	stats.deltaMB = totalMB and stats.baselineMB and (totalMB - stats.baselineMB) or nil

end
 
Core.BossAltitudeConfig = {
	DamageRise = 2.5, NoDamageSeconds = 2, NoDamageDrop = 1, MinimumOffset = 5,
	DamageQuietSeconds = 6, RespawnRise = 5,
	EventMinimums = {Frankenbrute = 70, ["Pumpkin Titan"] = 60, ["Grim Reaper"] = 60, ["Scarecrow Colossus"] = 60},
}
function Core:ResetBossAltitude(owner, preserveHeight)
	self.BossAltitudeMemory = self.BossAltitudeMemory or {}
	local state = self.BossAltitudeStates and self.BossAltitudeStates[owner]
	if state then
		if state.healthConnection then state.healthConnection:Disconnect(); state.healthConnection = nil end
		if preserveHeight then
			self.BossAltitudeMemory[owner] = {target = state.target, height = state.height,
				safeMinimum = state.safeMinimum, lastHitAt = state.lastHitAt}
		end
		self.BossAltitudeStates[owner] = nil
	end
	if not preserveHeight then self.BossAltitudeMemory[owner] = nil end
end
function Core:ReadBossDamageMetric(target)
	if not target then return nil end
	local model = target
	if target:IsA("BasePart") and target.Parent and target.Parent:IsA("Model") then model = target.Parent end
	local damageValues = model:FindFirstChild("damageValues")
	if damageValues then
		self.BossDamageKeys = self.BossDamageKeys or {tostring(player.UserId), player.Name, player.DisplayName}
		for _, key in ipairs(self.BossDamageKeys) do
			local counter = damageValues:FindFirstChild(key)
			if counter and (counter:IsA("NumberValue") or counter:IsA("IntValue")) then
				return tonumber(counter.Value), damageValues
			end
		end
		return 0, damageValues
	end
	local humanoid = model:FindFirstChildOfClass("Humanoid")
	if not humanoid and model:IsA("Model") then humanoid = model:FindFirstChildWhichIsA("Humanoid", true) end
	if humanoid then return -humanoid.Health, humanoid end
	local health = tonumber(model:GetAttribute("Health"))
	if health then return -health, model end
	return nil
end
function Core:ObserveBossHealth(owner, state, health)
	if not self.BossAltitudeStates or self.BossAltitudeStates[owner] ~= state then return end
	local previous = state.health
	state.health = health
	if health >= previous or state.dead then return end
	local now = os.clock()
	local rise = self.BossAltitudeConfig.DamageRise
	state.lastHitAt, state.lastDropAt = now, now
	state.height = state.height + rise
	if health <= 0 then
		state.dead = true
		state.height = state.height + self.BossAltitudeConfig.RespawnRise
	end
	 
	state.safeMinimum = math.max(state.safeMinimum, state.height)
	 
	if health > 0 and player.Character == state.humanoid.Parent then
		local root = state.humanoid.Parent:FindFirstChild("HumanoidRootPart")
		if root then
			root.CFrame = root.CFrame + Vector3.new(0, rise, 0)
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
	end
end
function Core:UpdateBossAltitude(owner, humanoid, target, initialHeight, minimumOverride)
	local now = os.clock()
	local config = self.BossAltitudeConfig
	local minimumHeight = minimumOverride or config.MinimumOffset
	self.BossAltitudeStates = self.BossAltitudeStates or {}
	local state = self.BossAltitudeStates[owner]
	if not state or state.target ~= target or state.humanoid ~= humanoid then
		self:ResetBossAltitude(owner, true)
		local saved = self.BossAltitudeMemory[owner]
		local sameBoss = saved and saved.target == target
		local height = math.max(initialHeight, minimumHeight, sameBoss and saved.height or minimumHeight)
		state = {height = height, target = target, humanoid = humanoid, health = humanoid.Health,
			safeMinimum = math.max(minimumHeight, sameBoss and saved.safeMinimum or minimumHeight),
			lastHitAt = sameBoss and saved.lastHitAt or -math.huge,
			lastDamageAt = now, lastDropAt = now, dead = false}
		self.BossAltitudeStates[owner] = state
		state.healthConnection = humanoid.HealthChanged:Connect(function(value)
			self:ObserveBossHealth(owner, state, value)
		end)
	end
	if state.dead or humanoid.Health <= 0 then return state.height end
	if state.nextMetricAt and now < state.nextMetricAt then return state.height end
	state.nextMetricAt = now + 0.1
	local metric, source = self:ReadBossDamageMetric(target)
	if source ~= state.metricSource then
		state.metricSource, state.metric = source, metric
		state.lastDamageAt, state.lastDropAt = now, now
	elseif metric ~= nil then
		if state.metric ~= nil and metric > state.metric then
			state.lastDamageAt, state.lastDropAt = now, now
		elseif now - state.lastHitAt >= config.DamageQuietSeconds
			and now - state.lastDamageAt >= config.NoDamageSeconds
			and now - state.lastDropAt >= config.NoDamageSeconds then
			state.height = math.max(minimumHeight, state.safeMinimum, state.height - config.NoDamageDrop)
			state.lastDropAt = now
		end
		state.metric = metric
	end
	return state.height
end

 
function Core:SetBossInverted(owner, active)
	if not active then self:ResetBossAltitude(owner, true) end
	self.BossInversion = self.BossInversion or {}
	local saved = self.BossInversion[owner]
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if saved and (not active or saved.root ~= root or not humanoid or humanoid.Health <= 0) then
		self.BossInversion[owner] = nil
		if saved.root.Parent then
			saved.root.CFrame = CFrame.new(saved.root.Position) * saved.rotation
			saved.root.AssemblyAngularVelocity = Vector3.zero
		end
		if saved.humanoid.Parent then
			saved.humanoid.AutoRotate = saved.autoRotate
			saved.humanoid.PlatformStand = saved.platformStand
			if saved.humanoid.Health > 0 and not saved.platformStand then
				saved.humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
			end
		end
		saved = nil
	end
	if not active or not root or not humanoid or humanoid.Health <= 0 then return end
	if not saved then
		saved = {root = root, humanoid = humanoid, rotation = root.CFrame.Rotation,
			autoRotate = humanoid.AutoRotate, platformStand = humanoid.PlatformStand}
		self.BossInversion[owner] = saved
	end
	humanoid.AutoRotate = false
	humanoid.PlatformStand = true
	root.CFrame = CFrame.new(root.Position) * saved.rotation * CFrame.Angles(0, 0, math.pi)
	root.AssemblyAngularVelocity = Vector3.zero
end

Core.RebirthTrainingConfig = {Rate = 200, MaxRate = 464, MaxBurst = 24, ToolInterval = 0.25, RebirthInterval = 6.25, RecoveryDelay = 5}
function Core:ObserveFarmProgress(targetPlayer)
	local character = targetPlayer.Character
	local stats = targetPlayer:FindFirstChild("leaderstats")
	local strengthObject = stats and (stats:FindFirstChild("Strength") or stats:FindFirstChild("Muscle"))
	if not strengthObject then strengthObject = targetPlayer:FindFirstChild("Strength") or targetPlayer:FindFirstChild("Muscle") end
	local rebirthObject = stats and (stats:FindFirstChild("Rebirths") or stats:FindFirstChild("Rebirth"))
	local strength = strengthObject and tonumber(strengthObject.Value)
	local rebirths = rebirthObject and tonumber(rebirthObject.Value)
	local now = os.clock()
	local state = self.FarmRecoveryState
	if not state or state.character ~= character then
		state = {character = character, strength = strength, rebirths = rebirths,
			lastProgressAt = now, lastAttemptAt = now}
		self.FarmRecoveryState = state
	elseif strength ~= state.strength or rebirths ~= state.rebirths then
		state.strength, state.rebirths = strength, rebirths
		state.lastProgressAt = now
	end
	return state
end
function Core:BeginFarmTraining(targetPlayer)
	self.FarmRecoveryState = nil
	self:ObserveFarmProgress(targetPlayer)
end
function Core:EnsureFarmTrainingTool(targetPlayer)
	if self.QuestAgilityTrainingPaused or self.QuestFarmPaused or self.BossFarmPaused then return nil, false end
	local state = self:ObserveFarmProgress(targetPlayer)
	local character = targetPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then return nil, false end
	local current = character:FindFirstChildWhichIsA("Tool")
	local now = os.clock()
	local delay = self.RebirthTrainingConfig.RecoveryDelay
	if state.strength == nil or now-state.lastProgressAt < delay or now-state.lastAttemptAt < delay then
		return current, current ~= nil
	end
	state.lastAttemptAt = now
	if current then
		local name = current.Name:lower()
		if name:find("weight", 1, true) or name:find("peso", 1, true) then return current, true end
	end
	local backpack = targetPlayer:FindFirstChild("Backpack")
	if backpack then
		for _, candidate in ipairs(backpack:GetChildren()) do
			if candidate:IsA("Tool") then
				local name = candidate.Name:lower()
				if name:find("weight", 1, true) or name:find("peso", 1, true) then
					local ok = pcall(function() humanoid:EquipTool(candidate) end)
					if ok and candidate.Parent == character then return candidate, true end
					return current, false
				end
			end
		end
	end
	return current, false
end
function Core:TrainRebirthStep(targetPlayer, requested)
	if self.QuestAgilityTrainingPaused or self.QuestFarmPaused or self.BossFarmPaused then return false end
	local character = targetPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then return false end
	local now = os.clock()
	local config = self.RebirthTrainingConfig
	local state = self.RebirthTrainingState
	if not state or state.character ~= character then
		state = {character = character, tokens = 0, lastAt = now, lastToolAt = -math.huge}
		self.RebirthTrainingState = state
	end
	local recovery = self:ObserveFarmProgress(targetPlayer)
	local current = character:FindFirstChildWhichIsA("Tool")
	if recovery.strength ~= nil and now-recovery.lastProgressAt >= config.RecoveryDelay
		and now-recovery.lastAttemptAt >= config.RecoveryDelay then
		current = self:EnsureFarmTrainingTool(targetPlayer)
	end
	if current and current.Name:lower() ~= "punch" and now-state.lastToolAt >= config.ToolInterval then
		state.lastToolAt = now
		pcall(function() current:Activate() end)
	end
	local ls=targetPlayer:FindFirstChild("leaderstats")
	local strengthValue=ls and(ls:FindFirstChild("Strength")or ls:FindFirstChild("Muscle"))
	local durabilityValue=targetPlayer:FindFirstChild("Durability")or(ls and ls:FindFirstChild("Durability"))
	local strength=strengthValue and tonumber(strengthValue.Value)or 0
	local durability=durabilityValue and tonumber(durabilityValue.Value)or 0
	if not state.rate then
		state.rate=math.min(config.Rate,config.MaxRate);state.controlAt=now
		state.lastStrength=strength;state.lastDurability=durability;state.stalls=0
	elseif now-state.controlAt>=.5 then
		if strength>state.lastStrength or durability>state.lastDurability then
			state.stalls=0;state.rate=math.min(config.MaxRate,state.rate*1.12)
		else state.stalls+=1 end
		if state.stalls>=2 then state.rate=math.max(math.min(config.Rate,config.MaxRate),state.rate*.65);state.tokens=0 end
		state.controlAt=now;state.lastStrength=strength;state.lastDurability=durability
	end
	-- One shared token budget for every caller; no stacking multiple farms.
	state.tokens=math.min(config.MaxBurst,state.tokens+math.clamp(now-state.lastAt,0,.05)*state.rate)
	state.lastAt = now
	local event = targetPlayer:FindFirstChild("muscleEvent")
	if not event or not event:IsA("RemoteEvent") then return false end
	local count=math.min(config.MaxBurst,math.floor(state.tokens))
	for _ = 1, count do
		if targetPlayer.Character ~= character or humanoid.Health <= 0 then break end
		local ok = pcall(function() event:FireServer("rep") end)
		state.tokens = math.max(0, state.tokens-1)
		if not ok then return false end
	end
	return true
end
function Core:RequestFarmRebirth(targetPlayer, remote, owner)
	local harvestOwns=owner=="Harvest" and self.HarvestActionBusy==true
	if not self:IsAlive() or self.QuestAgilityTrainingPaused or self.BossFarmPaused or self.BossReturnPending then return false end
	if self.QuestFarmPaused and not harvestOwns then return false end
	if not remote then return false end
	local character=targetPlayer.Character
	local humanoid=character and character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health<=0 then return false end
	local environment=getgenv and getgenv()or _G
	local gate=environment.ArasakaSharedRebirthGate
	if not gate then gate={busy=false,lastAt=-math.huge};environment.ArasakaSharedRebirthGate=gate end
	local now=os.clock()
	if gate.busy or now-gate.lastAt<6.25 then return false end
	gate.busy=true;gate.lastAt=now
	self.LastFarmRebirthAt=now;self.RebirthRequestBusy=true
	local ok,accepted=pcall(function()return remote:InvokeServer("rebirthRequest")end)
	gate.busy=false;self.RebirthRequestBusy=false
	return ok and accepted==true
end

function Core:AddCleanup(owner, callback)
	if type(callback) ~= "function" then return false end
	self.Cleanups[owner] = self.Cleanups[owner] or {}
	table.insert(self.Cleanups[owner], callback)
	return true
end
function Core:CleanupOwner(owner)
	local connections = self.Connections[owner]
	if connections then
		for _, connection in ipairs(connections) do
			pcall(function() connection:Disconnect() end)
		end
		self.Connections[owner] = nil
	end
	local cleanups = self.Cleanups[owner]
	if cleanups then
		for _, callback in ipairs(cleanups) do pcall(callback) end
		self.Cleanups[owner] = nil
	end
end
function Core:StartModule(name)
	if not self:IsAlive() then return false, "Execucao invalidada" end
	local module = self.Modules[name]
	if not module then return false, "Modulo nao registrado" end
	if self.States[name] then return true end
	local ok, err = pcall(function()
		if module.Init and not module.__initialized then
			module:Init()
			module.__initialized = true
		end
		if module.Start then module:Start() end
	end)
	if ok then self.States[name] = true end
	return ok, err
end
function Core:StopModule(name)
	local module = self.Modules[name]
	if not module then return false, "Modulo nao registrado" end
	local ok, err = pcall(function()
		if module.Stop then module:Stop() end
	end)
	self.States[name] = false
	self:CleanupOwner(name)
	return ok, err
end
function Core:StopAll()
	self:StopAllWorkers()
	for name in pairs(self.Modules) do
		if self.States[name] then self:StopModule(name) end
	end
end
function Core:ResetModules(names)
	for _, name in ipairs(names or {}) do
		local module = self.Modules[name]
		if module and self.States[name] and module.Stop then
			pcall(function() module:Stop() end)
		end
		self:CleanupOwner(name)
		self.States[name] = false
		if module then
			module.__initialized = nil
			if name == "Chat" then
				module.Initialized = false
				module.Loading = false
			end
		end
	end
end
function Core:GetWorkerSnapshot()
	local snapshot = {}
	for name, worker in pairs(self.Workers) do
		snapshot[name] = {
			running = worker.running == true,
			generation = worker.generation,
			uptime = os.clock() - (worker.startedAt or os.clock())
		}
	end
	return snapshot
end
function Core:GetRunningWorkerNames()
	local names = {}
	for name, worker in pairs(self.Workers) do
		if worker.running then table.insert(names, name) end
	end
	table.sort(names)
	return names
end
function Core:GetConnectionCount()
	local count = 0
	for _, connections in pairs(self.Connections) do count += #connections end
	return count
end
function Core:GetSystemSnapshot()
	local workerCount = 0
	for _, worker in pairs(self.Workers) do
		if worker.running then workerCount += 1 end
	end
	return {
		workers = workerCount,
		connections = self:GetConnectionCount(),
		modules = self.Modules,
		manifest = self.Manifest,
	}
end
function Core:SetConfig(key, value)
	self.Config[key] = value
end
function Core:GetConfig(key, fallback)
	local value = self.Config[key]
	if value == nil then return fallback end
	return value
end
function Core:Notify(title, message, duracao)
	if self:GetConfig("notifications", true) ~= true then return end
	pcall(function()
		local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
		local gui = playerGui:FindFirstChild("ArasakaNotificationGui")
		if not gui then
			gui = Instance.new("ScreenGui")
			gui.AutoLocalize = false
			gui.Name = "ArasakaNotificationGui"
			gui.ResetOnSpawn = false
			gui.DisplayOrder = 2500
			gui.IgnoreGuiInset = true
			gui.Parent = playerGui
			local holder = Instance.new("Frame")
			holder.Name = "Holder"
			holder.AnchorPoint = Vector2.new(1, 1)
			holder.Position = UDim2.new(1, -18, 1, -18)
			holder.Size = UDim2.new(0, 330, 0, 300)
			holder.BackgroundTransparency = 1
			holder.Parent = gui
			local layout = Instance.new("UIListLayout")
			layout.Parent = holder
			layout.FillDirection = Enum.FillDirection.Vertical
			layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
			layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
			layout.Padding = UDim.new(0, 8)
		end
		local holder = gui:FindFirstChild("Holder")
		if not holder then return end
		local notices = {}
		for _, item in ipairs(holder:GetChildren()) do
			if item:IsA("Frame") and item.Name == "Notificacao" then table.insert(notices, item) end
		end
		while #notices >= 3 do
			local old = table.remove(notices, 1)
			if old then old:Destroy() end
		end
		local card = Instance.new("Frame", holder)
		card.Name = "Notificacao"
		card:SetAttribute("ArasakaExpireAt", os.clock() + (tonumber(duracao) or 3.2) + 2)
		card.Size = UDim2.new(0, 320, 0, 72)
		card.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
		card.BorderSizePixel = 0
		card.ClipsDescendants = true
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 5)
		local stroke = Instance.new("UIStroke", card)
		stroke.Color = Color3.fromRGB(185, 25, 35)
		stroke.Thickness = 1
		local accent = Instance.new("Frame", card)
		accent.Size = UDim2.new(0, 4, 1, 0)
		accent.BackgroundColor3 = Color3.fromRGB(235, 35, 45)
		accent.BorderSizePixel = 0
		local titleLabel = Instance.new("TextLabel", card)
		titleLabel.BackgroundTransparency = 1
		titleLabel.Position = UDim2.new(0, 16, 0, 9)
		titleLabel.Size = UDim2.new(1, -28, 0, 20)
		titleLabel.Font = Enum.Font.GothamBold
		titleLabel.TextSize = 13
		titleLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.Text = tostring(title or "ARASAKA")
		local body = Instance.new("TextLabel", card)
		body.BackgroundTransparency = 1
		body.Position = UDim2.new(0, 16, 0, 31)
		body.Size = UDim2.new(1, -28, 0, 30)
		body.Font = Enum.Font.Gotham
		body.TextSize = 11
		body.TextWrapped = true
		body.TextColor3 = Color3.fromRGB(175, 175, 175)
		body.TextXAlignment = Enum.TextXAlignment.Left
		body.TextYAlignment = Enum.TextYAlignment.Top
		body.Text = tostring(message or "")
		card.Position = UDim2.new(1, 350, 0, 0)
		TweenService:Create(card, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
			Position = UDim2.new(0, 0, 0, 0)
		}):Play()
		task.delay(tonumber(duracao) or 3.2, function()
			if not card.Parent then return end
			local tween = TweenService:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
				BackgroundTransparency = 1
			})
			tween:Play()
			tween.Completed:Wait()
			if card then card:Destroy() end
		end)
	end)
end
function Core:NotificarToggle(nome, ativo)
	self:Notify(tostring(nome or "FUNÇÃO"), ativo and "Função ativada 🟢" or "Função desativada 🔴", 2)
end
Bridge.cleanup = function()
	Runtime.Running = false
	pcall(function() Core:StopAll() end)
	local owners = {}
	for owner in pairs(Core.Connections) do table.insert(owners, owner) end
	for owner in pairs(Core.Cleanups) do
		if not table.find(owners, owner) then table.insert(owners, owner) end
	end
	for _, owner in ipairs(owners) do
		pcall(function() Core:CleanupOwner(owner) end)
	end
	Bridge.memAudit = nil
end
Bridge.memAudit = {
	SetPaused = function(area, paused)
		local mapping = {
			notices = "memPauseNotices", shop = "memPauseShop",
			dashboard = "memPauseDashboard", process = "memPauseProcessPanel",
			hud = "memPauseHud",
		}
		local key = mapping[area]
		if not key or not Core:IsAlive() then return false end
		Core:SetConfig(key, paused == true)
		return true
	end,
	Snapshot = function()
		if not Core:IsAlive() then return nil end
		local owners = {}
		for name, connections in pairs(Core.Connections) do
			owners[name] = #connections
		end
		return {
			workers = Core:GetRunningWorkerNames(),
			owners = owners, counters = Core.MemAuditCounters,
			memory = Core.MemoryHousekeepingStats,
			pause = {
				notices = Core.Config.memPauseNotices,
				shop = Core.Config.memPauseShop,
				dashboard = Core.Config.memPauseDashboard,
				process = Core.Config.memPauseProcessPanel,
				hud = Core.Config.memPauseHud,
			},
		}
	end,
}
 
Core.Manifest = {
	Core = { ModuleManager = true, WorkerManager = true, ConnectionManager = true, ProcessControl = true },
	Modules = { UI = true, Farms = true, Pets = true, Visual = true, Chat = true, Utils = true, SecurityGuard = false }
}
function Utils.PerfBegin(name)
	Utils.PerfMarks[name] = os.clock()
end
function Utils.PerfEnd(name)
	local started = Utils.PerfMarks[name]
	if not started then return 0 end
	local elapsed = os.clock() - started
	Utils.PerfMarks[name] = nil
	 
	return elapsed
end
function Utils.FormatNumber(n, kDecimals)
	n = tonumber(n) or 0
	local absN = math.abs(n)
	if absN >= 1e24 then return string.format("%.2fSep", n / 1e24)
	elseif absN >= 1e21 then return string.format("%.2fSx", n / 1e21)
	elseif absN >= 1e18 then return string.format("%.2fQi", n / 1e18)
	elseif absN >= 1e15 then return string.format("%.2fQa", n / 1e15)
	elseif absN >= 1e12 then return string.format("%.2fT", n / 1e12)
	elseif absN >= 1e9 then return string.format("%.2fB", n / 1e9)
	elseif absN >= 1e6 then return string.format("%.2fM", n / 1e6)
	elseif absN >= 1e3 then
		return string.format(kDecimals == 2 and "%.2fK" or "%.1fK", n / 1e3)
	else
		return tostring(math.floor(n + 0.5))
	end
end
function Utils.ReadStat(targetPlayer, primary, secondary)
	local leader = targetPlayer and targetPlayer:FindFirstChild("leaderstats")
	local stats = targetPlayer and (targetPlayer:FindFirstChild("stats") or targetPlayer:FindFirstChild("privateStats"))
	local function read(parent, name)
		local value = parent and name and parent:FindFirstChild(name)
		return value and tonumber(value.Value) or nil
	end
	return read(leader, primary) or read(leader, secondary)
		or read(stats, primary) or read(stats, secondary)
		or read(targetPlayer, primary) or read(targetPlayer, secondary) or 0
end
function Utils.GetMuscleEvent(targetPlayer)
	return targetPlayer:FindFirstChild("muscleEvent") or targetPlayer:WaitForChild("muscleEvent", 5)
end
function Utils.GetRebirthRemote(storage)
	local events = storage:FindFirstChild("rEvents")
	return events and events:FindFirstChild("rebirthRemote")
end
function Utils.CreateTextButton(parent, properties)
	local button = Instance.new("TextButton")
	button.Parent = parent
	for key, value in pairs(properties or {}) do
		if key ~= "CornerRadius" then
			button[key] = value
		end
	end
	if properties and properties.CornerRadius then
		Instance.new("UICorner", button).CornerRadius = properties.CornerRadius
	end
	return button
end
Core:TrackConnection("Core", player.Idled:Connect(function()
	if not Core:IsAlive() then return end
	VirtualUser:CaptureController()
	VirtualUser:ClickButton2(Vector2.new())
end))
local targetGui = player:WaitForChild("PlayerGui")
ArasakaI18n:Start(targetGui)
local function ArasakaLoadingScreen()
	local function claimIntro()
		return false
	end
	local parent=player:WaitForChild("PlayerGui")
	for _,name in ipairs({"ArasakaSecureLoader","ArasakaLoadingScreen","ArasakaCinematic"}) do
		local old=parent:FindFirstChild(name)
		if old then old:Destroy() end
	end
	local loadingGui = Instance.new("ScreenGui")
	loadingGui.AutoLocalize = false
	loadingGui.Name = "ArasakaLoadingScreen"
	loadingGui.IgnoreGuiInset = true
	loadingGui.ResetOnSpawn = false
	loadingGui.DisplayOrder = 2147483646
	loadingGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	loadingGui.Parent = parent
	task.delay(3,function()
		if loadingGui.Parent then loadingGui:Destroy() end
	end)
	local loadingBg = Instance.new("Frame")
	loadingBg.Size = UDim2.fromScale(1, 1)
	loadingBg.BackgroundColor3 = Color3.fromRGB(4, 4, 4)
	loadingBg.BorderSizePixel = 0
	loadingBg.Parent = loadingGui
	local loadingPanel = Instance.new("Frame")
	loadingPanel.AnchorPoint = Vector2.new(.5, .5)
	loadingPanel.Position = UDim2.fromScale(.5, .5)
	loadingPanel.Size = UDim2.new(.8, 0, 0, 178)
	loadingPanel.BackgroundTransparency = 1
	loadingPanel.Parent = loadingBg
	local loadingConstraint = Instance.new("UISizeConstraint")
	loadingConstraint.MaxSize = Vector2.new(500, 200)
	loadingConstraint.Parent = loadingPanel
	local loadingLogo = Instance.new("ImageLabel")
	loadingLogo.Size = UDim2.fromOffset(58, 58)
	loadingLogo.AnchorPoint = Vector2.new(.5, 0)
	loadingLogo.Position = UDim2.fromScale(.5, 0)
	loadingLogo.BackgroundTransparency = 1
	loadingLogo.Image = "rbxassetid://132397224962668"
	loadingLogo.ScaleType = Enum.ScaleType.Fit
	loadingLogo.Parent = loadingPanel
	local loadingTitle = Instance.new("TextLabel")
	loadingTitle.Position = UDim2.fromOffset(0, 61)
	loadingTitle.Size = UDim2.new(1, 0, 0, 31)
	loadingTitle.BackgroundTransparency = 1
	loadingTitle.Text = "ARASAKA"
	loadingTitle.Font = Enum.Font.GothamBlack
	loadingTitle.TextSize = 27
	loadingTitle.TextColor3 = Color3.fromRGB(247, 247, 247)
	loadingTitle.Parent = loadingPanel
	local loadingSub = Instance.new("TextLabel")
	loadingSub.Position = UDim2.fromOffset(0, 95)
	loadingSub.Size = UDim2.new(1, 0, 0, 22)
	loadingSub.BackgroundTransparency = 1
	loadingSub.Text = "INICIALIZANDO PAINEL DE CONTROLE"
	loadingSub.Font = Enum.Font.GothamMedium
	loadingSub.TextSize = 12
	loadingSub.TextColor3 = Color3.fromRGB(186, 186, 186)
	loadingSub.Parent = loadingPanel
	local loadingTrack = Instance.new("Frame")
	loadingTrack.Size = UDim2.new(1, 0, 0, 3)
	loadingTrack.Position = UDim2.new(0, 0, 0, 132)
	loadingTrack.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
	loadingTrack.BorderSizePixel = 0
	loadingTrack.Parent = loadingPanel
	local loadingFill = Instance.new("Frame")
	loadingFill.Size = UDim2.fromScale(0, 1)
	loadingFill.BackgroundColor3 = Color3.fromRGB(221, 45, 55)
	loadingFill.BorderSizePixel = 0
	loadingFill.Parent = loadingTrack
	local loadingStatus = Instance.new("TextLabel")
	loadingStatus.Position = UDim2.fromOffset(0, 143)
	loadingStatus.Size = UDim2.new(1, 0, 0, 23)
	loadingStatus.BackgroundTransparency = 1
	loadingStatus.Text = "VERIFICANDO SESSAO..."
	loadingStatus.Font = Enum.Font.GothamMedium
	loadingStatus.TextSize = 12
	loadingStatus.TextColor3 = Color3.fromRGB(205, 205, 205)
	loadingStatus.Parent = loadingPanel
	TweenService:Create(loadingFill, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{Size = UDim2.fromScale(.62, 1)}):Play()
	local showCinematic = claimIntro()
	if not Core:IsAlive() then
		loadingGui:Destroy()
		return
	end
	if not showCinematic then
		loadingStatus.Text = "CARREGANDO ARASAKA..."
		local finishTween = TweenService:Create(loadingFill, TweenInfo.new(1.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{Size = UDim2.fromScale(1, 1)})
		finishTween:Play()
		task.delay(1.05,function()
			if loadingGui.Parent then loadingGui:Destroy() end
		end)
		return
	end
	loadingGui:Destroy()
	local function playIntro()
local CONFIG = {
	Duration = 26,
	Title = "ARASAKA",
	Subtitle = "VOCE ESTA NO CONTROLE",
	ParticleCount = 480, 
	OnComplete = function()
	end,
}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
assert(player, "Execute este arquivo no cliente.")
local parent = player:WaitForChild("PlayerGui")
local old = parent:FindFirstChild("ArasakaCinematic")
if old then old:Destroy() end
local function make(class, props, target)
	local item = Instance.new(class)
	for key, value in pairs(props) do item[key] = value end
	item.Parent = target
	return item
end
local red = Color3.fromRGB(255, 0, 57)
local white = Color3.fromRGB(245, 246, 255)
local gui = make("ScreenGui", {AutoLocalize=false,Name="ArasakaCinematic", IgnoreGuiInset=true, ResetOnSpawn=false, DisplayOrder=2147483647, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, parent)
local StarterGui=game:GetService("StarterGui")
local backpackState
local overlayRestored=false
local overlayConnection
local function restoreBackpack()
	if overlayRestored then return end
	overlayRestored=true
	if overlayConnection then overlayConnection:Disconnect() end
	if backpackState~=nil then
		local saved=backpackState
		pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack,saved) end)
	end
end
local function hideBackpack()
	pcall(function()
		if backpackState==nil then backpackState=StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack) end
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack,false)
	end)
end
hideBackpack()
local overlayTick=0
local overlayDestroy=gui.Destroying:Connect(restoreBackpack)
overlayConnection=RunService.Heartbeat:Connect(function(dt)
	overlayTick=overlayTick+dt
	if overlayTick>=.25 then overlayTick=0; hideBackpack() end
end)
task.delay(CONFIG.Duration+5,function()
	if gui.Parent then gui:Destroy() end
	restoreBackpack()
end)
local root = make("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=Color3.fromRGB(3,3,8), BorderSizePixel=0}, gui)
local blocker = make("TextButton", {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text="", AutoButtonColor=false, ZIndex=1, Modal=true}, root)
local center = make("Frame", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.46), Size=UDim2.fromOffset(600,600), BackgroundTransparency=1, ZIndex=3}, root)
local scale = make("UIScale", {Scale=1}, center)
local halo = make("Frame", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.5), Size=UDim2.fromOffset(270,270), BackgroundColor3=red, BackgroundTransparency=.96, BorderSizePixel=0}, center)
make("UICorner", {CornerRadius=UDim.new(1,0)}, halo)
local rings = {}
for i=1,5 do
	local diameter = 206 + i*9
	local frame = make("Frame", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.5), Size=UDim2.fromOffset(diameter,diameter), BackgroundTransparency=1}, center)
	make("UICorner", {CornerRadius=UDim.new(1,0)}, frame)
	local stroke = make("UIStroke", {Color=i==5 and red or white, Thickness=i==2 and 3 or 1, Transparency=i==2 and .05 or .65}, frame)
	rings[i] = {frame,stroke,diameter}
end
local particles = {}
local random = Random.new(37)
for i=1,CONFIG.ParticleCount do
	local size = random:NextNumber(1.5,7)
	local dot = make("Frame", {AnchorPoint=Vector2.new(.5,.5), Size=UDim2.fromOffset(size,size*.5), BorderSizePixel=0, BackgroundColor3=i%4==0 and white or red, ZIndex=6}, center)
	particles[i] = {dot=dot, angle=random:NextNumber(0,math.pi*2), radius=random:NextNumber(115,440), speed=random:NextNumber(.2,1.3), size=size, seed=random:NextNumber(0,10)}
end
local viewport = make("ViewportFrame", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.38), Size=UDim2.fromScale(1,.68), BackgroundTransparency=1, ImageColor3=Color3.fromRGB(255,225,231), ImageTransparency=1, Ambient=Color3.fromRGB(160,95,110), LightColor=Color3.fromRGB(255,220,225), LightDirection=Vector3.new(.4,-.6,1), ZIndex=4}, root)
local world = make("WorldModel", {}, viewport)
local camera = make("Camera", {FieldOfView=32}, viewport)
viewport.CurrentCamera=camera
local alive = true
local skin=Color3.fromRGB(198,166,132)
local suit=Color3.fromRGB(17,20,27)
local cyan=Color3.fromRGB(70,235,245)
local function part(target,name,size,color,cf,material)
	return make("Part",{Name=name,Size=size,Color=color,CFrame=cf or CFrame.new(),Material=material or Enum.Material.SmoothPlastic,Anchored=true,CanCollide=false,CanTouch=false,CanQuery=false,CastShadow=false,TopSurface=Enum.SurfaceType.Smooth,BottomSurface=Enum.SurfaceType.Smooth},target)
end
local avatar=make("Model",{Name="Saburo_Bacon_Engram"},world)
part(avatar,"Suit",Vector3.new(2.3,2.4,1),suit,CFrame.new(0,-.1,0))
part(avatar,"Shirt",Vector3.new(.78,1.7,.05),Color3.fromRGB(206,202,188),CFrame.new(0,.15,-.535))
part(avatar,"Tie",Vector3.new(.2,1.4,.055),red,CFrame.new(0,.07,-.58))
for _,side in ipairs({-1,1}) do
	part(avatar,"Lapel",Vector3.new(.55,1.9,.07),Color3.fromRGB(29,31,40),CFrame.new(side*.62,.15,-.57)*CFrame.Angles(0,0,side*-.2))
	part(avatar,"Collar",Vector3.new(.38,.42,.08),white,CFrame.new(side*.22,1,-.57)*CFrame.Angles(0,0,side*.35))
end
part(avatar,"Pin",Vector3.new(.15,.15,.07),red,CFrame.new(-.82,.75,-.64),Enum.Material.Neon)
part(avatar,"Neck",Vector3.new(.65,.45,.7),skin,CFrame.new(0,1.15,0))
local headRig=make("Model",{Name="AnimatedFace"},avatar)
headRig.WorldPivot=CFrame.new()
local head=part(headRig,"Head",Vector3.new(1.55,1.48,1.28),skin,CFrame.new())
make("SpecialMesh",{MeshType=Enum.MeshType.Head,Scale=Vector3.new(1,1,1)},head)
local mouth=part(headRig,"Mouth",Vector3.new(.46,.045,.025),Color3.fromRGB(70,41,37),CFrame.new(0,-.32,-.66))
local brows={}
for _,side in ipairs({-1,1}) do
	part(headRig,"EyeWhite",Vector3.new(.31,.12,.025),Color3.fromRGB(221,207,183),CFrame.new(side*.32,.11,-.665))
	part(headRig,"Pupil",Vector3.new(.065,.105,.03),Color3.fromRGB(26,16,15),CFrame.new(side*.31,.1,-.683))
	brows[#brows+1]=part(headRig,"Brow",Vector3.new(.39,.055,.035),Color3.fromRGB(72,42,23),CFrame.new(side*.32,.26,-.68)*CFrame.Angles(0,0,side*.12))
	for j=1,2 do
		part(headRig,"AgeLine",Vector3.new(.26,.015,.015),Color3.fromRGB(138,106,82),CFrame.new(side*.35,-.015-j*.05,-.665)*CFrame.Angles(0,0,side*.09))
	end
	part(headRig,"Ear",Vector3.new(.17,.4,.25),skin,CFrame.new(side*.8,-.03,0))
	part(headRig,"TempleImplant",Vector3.new(.09,.37,.05),Color3.fromRGB(77,83,92),CFrame.new(side*.64,.05,-.59))
	part(headRig,"ImplantLight",Vector3.new(.025,.2,.025),red,CFrame.new(side*.65,.05,-.63),Enum.Material.Neon)
end
part(headRig,"Nose",Vector3.new(.16,.29,.17),Color3.fromRGB(189,153,117),CFrame.new(0,-.045,-.71))
for j=1,3 do part(headRig,"ForeheadLine",Vector3.new(.63,.013,.017),Color3.fromRGB(149,115,87),CFrame.new(0,.35+j*.065,-.64)) end
for i=1,9 do
	local x=(i-5)*.174
	for j=1,5 do
		local z=-.5+(j-1)*.25
		local y=.69+math.sin((j-1)/4*math.pi)*.16+math.cos(i*1.7+j)*.04
		local hair=part(headRig,"BaconLock",Vector3.new(.23,.26,.4),i%3==0 and Color3.fromRGB(143,83,35) or Color3.fromRGB(94,47,22),CFrame.new(x+math.sin(j*1.1+i)*.045,y,z)*CFrame.Angles(.13*math.sin(j),0,.15*math.sin(i)))
		make("SpecialMesh",{MeshType=Enum.MeshType.Sphere},hair)
	end
	if i%2==0 then
		part(headRig,"Fringe",Vector3.new(.17,.36,.18),Color3.fromRGB(111,58,26),CFrame.new(x,.52,-.57)*CFrame.Angles(0,0,-.18))
	end
end
for _,side in ipairs({-1,1}) do
	part(headRig,"SilverTemple",Vector3.new(.12,.34,.5),Color3.fromRGB(142,137,126),CFrame.new(side*.73,.38,.05))
end
local lids={}
for _,side in ipairs({-1,1}) do
	lids[#lids+1]=part(headRig,"Eyelid",Vector3.new(.33,.13,.03),skin,CFrame.new(side*.32,.11,-.707))
end
local arms={}
for _,side in ipairs({-1,1}) do
	local arm=make("Model",{Name=side==1 and "RightGesture" or "LeftGesture"},avatar)
	arm.WorldPivot=CFrame.new()
	part(arm,"Sleeve",Vector3.new(.65,1.55,.7),suit,CFrame.new(0,-.72,0))
	part(arm,"Cuff",Vector3.new(.61,.14,.65),white,CFrame.new(0,-1.5,0))
	part(arm,"Hand",Vector3.new(.56,.52,.55),skin,CFrame.new(0,-1.83,0))
	for j=1,3 do part(arm,"FingerLine",Vector3.new(.015,.27,.018),Color3.fromRGB(144,108,80),CFrame.new(-.2+j*.1,-1.86,-.282)) end
	arms[#arms+1]={model=arm,side=side}
end
local scene=make("Model",{Name="CorporateStudio"},world)
part(scene,"Backdrop",Vector3.new(25,18,.2),Color3.fromRGB(6,10,16),CFrame.new(0,3,3))
for i=-6,6 do
	part(scene,"WallRib",Vector3.new(.035,12,.05),i%2==0 and red or Color3.fromRGB(24,50,60),CFrame.new(i*1.2,2,2.84),Enum.Material.Neon)
end
part(scene,"Desk",Vector3.new(6,.18,2.3),Color3.fromRGB(22,24,30),CFrame.new(0,-1.65,-.8))
part(scene,"DeskLight",Vector3.new(5.8,.025,.025),red,CFrame.new(0,-1.57,-1.96),Enum.Material.Neon)
local tv=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.41),Size=UDim2.fromScale(.84,.68),BackgroundColor3=Color3.fromRGB(16,21,29),BorderSizePixel=0,ZIndex=4,Visible=false},root)
make("UIStroke",{Color=Color3.fromRGB(83,104,118),Thickness=2,Transparency=.25},tv)
make("UICorner",{CornerRadius=UDim.new(0,8)},tv)
local screen=make("Frame",{Position=UDim2.fromScale(.012,.025),Size=UDim2.fromScale(.976,.94),BackgroundColor3=Color3.fromRGB(3,9,14),BorderSizePixel=0,ClipsDescendants=true},tv)
viewport.Parent=screen
viewport.AnchorPoint=Vector2.new(0,0)
viewport.Position=UDim2.fromScale(0,0)
viewport.Size=UDim2.fromScale(1,1)
viewport.ZIndex=1
viewport.Ambient=Color3.fromRGB(147,151,164)
viewport.LightColor=Color3.fromRGB(255,220,189)
viewport.ImageColor3=Color3.fromRGB(214,234,245)
local function label(target,text,x,y,w,h,color,font)
	return make("TextLabel",{Position=UDim2.fromScale(x,y),Size=UDim2.fromScale(w,h),BackgroundTransparency=1,Text=text,TextColor3=color or white,Font=font or Enum.Font.Code,TextScaled=true,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=7},target)
end
label(screen,"ARASAKA // NETWORK",.035,.04,.42,.035,white,Enum.Font.GothamBold)
local live=label(screen,"LIVE  /  TOKYO",.74,.04,.23,.035,red)
local lower=make("Frame",{Position=UDim2.fromScale(0,.76),Size=UDim2.fromScale(1,.24),BackgroundColor3=Color3.fromRGB(4,9,15),BackgroundTransparency=.16,BorderSizePixel=0,ZIndex=6},screen)
make("Frame",{Size=UDim2.fromScale(.008,1),BackgroundColor3=red,BorderSizePixel=0},lower)
label(lower,"SABURO ARASAKA",.035,.09,.6,.21,white,Enum.Font.GothamBold)
label(lower,"BACON ENGRAM  //  RELIC ARCHIVE",.035,.34,.9,.15,cyan)
local speech=label(lower,"",.035,.58,.93,.28,white)
local scanlines={}
for i=1,70 do
	scanlines[i]=make("Frame",{Position=UDim2.fromScale(0,i/71),Size=UDim2.new(1,0,0,1),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=.85,BorderSizePixel=0,ZIndex=4},screen)
end
local scan=make("Frame",{Size=UDim2.fromScale(1,.1),BackgroundColor3=cyan,BackgroundTransparency=.94,BorderSizePixel=0,ZIndex=5},screen)
make("UIGradient",{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.5,.25),NumberSequenceKeypoint.new(1,1)})},scan)
local glitches={}
for i=1,9 do
	glitches[i]=make("Frame",{Size=UDim2.fromScale(1,.004),BackgroundColor3=i%2==0 and cyan or red,BorderSizePixel=0,BackgroundTransparency=1,ZIndex=8},screen)
end
local diagnostic=label(root,"RELIC 2.0   /   NEURAL LINK",.08,.765,.65,.025,cyan)
diagnostic.Visible=false
local chipViewport=make("ViewportFrame",{Position=UDim2.fromScale(.81,.765),Size=UDim2.fromScale(.12,.12),BackgroundTransparency=1,Ambient=white,LightColor=white,LightDirection=Vector3.new(-1,-1,-1),ZIndex=10,Visible=false},root)
local chipWorld=make("WorldModel",{},chipViewport)
local chip=make("Model",{Name="RelicBiochip"},chipWorld)
chip.WorldPivot=CFrame.new()
part(chip,"Housing",Vector3.new(1.3,2,.15),Color3.fromRGB(25,32,40),CFrame.new())
part(chip,"Core",Vector3.new(.64,.85,.04),Color3.fromRGB(13,18,25),CFrame.new(0,.18,-.1))
for i=-2,2 do
	part(chip,"Contact",Vector3.new(.13,.38,.04),Color3.fromRGB(229,176,79),CFrame.new(i*.23,-.82,-.1),Enum.Material.Metal)
	part(chip,"Trace",Vector3.new(.018,1.1,.025),cyan,CFrame.new(i*.19,.12,-.12),Enum.Material.Neon)
end
part(chip,"RedCore",Vector3.new(.36,.36,.045),red,CFrame.new(0,.24,-.15),Enum.Material.Neon)
local chipCamera=make("Camera",{FieldOfView=35,CFrame=CFrame.lookAt(Vector3.new(0,0,-5),Vector3.new())},chipViewport)
chipViewport.CurrentCamera=chipCamera
local dialogue={
	{4.3,6.2,"A carne tem limites. A vontade, nao."},
	{6.4,8.5,"Um imperio nao termina com uma vida."},
	{8.7,10.9,"Minha memoria agora habita o Relic."},
	{11.1,13,"O futuro pertence a Arasaka."},
	{13.2,14.8,"Inicie a transferencia."},
}
local beams={}
for i=1,18 do
	local beam=make("Frame", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(i/19,.5), Size=UDim2.fromScale(.008+(i%3)*.007,1.4), BackgroundColor3=red, BackgroundTransparency=1, BorderSizePixel=0, Rotation=(i%2==0 and 8 or -8), ZIndex=2}, root)
	make("UIGradient", {Rotation=90, Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.45,.3),NumberSequenceKeypoint.new(.6,.1),NumberSequenceKeypoint.new(1,1)})}, beam)
	beams[i]=beam
end
local top=make("Frame", {Size=UDim2.fromScale(1,.065), BackgroundColor3=Color3.new(), BorderSizePixel=0, ZIndex=8},root)
local bottom=make("Frame", {Position=UDim2.fromScale(0,.935), Size=UDim2.fromScale(1,.065), BackgroundColor3=Color3.new(), BorderSizePixel=0, ZIndex=8},root)
local title=make("TextLabel", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.82), Size=UDim2.fromScale(.65,.055), BackgroundTransparency=1, Text=CONFIG.Title, TextColor3=white, TextSize=38, Font=Enum.Font.GothamBlack, TextTransparency=1, ZIndex=9},root)
make("UITextSizeConstraint", {MinTextSize=18, MaxTextSize=100},title)
title.TextScaled=true
local subtitle=make("TextLabel", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.865), Size=UDim2.fromScale(.65,.022), BackgroundTransparency=1, Text=CONFIG.Subtitle, TextScaled=true, TextColor3=red, TextSize=13, Font=Enum.Font.GothamMedium, TextTransparency=1, ZIndex=9},root)
local track=make("Frame", {AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.904), Size=UDim2.fromScale(.32,.003), BackgroundColor3=Color3.fromRGB(40,20,30), BorderSizePixel=0, ZIndex=9},root)
local fill=make("Frame", {Size=UDim2.fromScale(0,1), BackgroundColor3=red, BorderSizePixel=0, ZIndex=10},track)
local status=make("TextLabel", {AnchorPoint=Vector2.new(.5,0), Position=UDim2.fromScale(.5,.916), Size=UDim2.fromScale(.8,.025), BackgroundTransparency=1, Text="", TextColor3=Color3.fromRGB(170,150,160), TextSize=10, Font=Enum.Font.Code, ZIndex=9},root)
local flash=make("Frame", {Size=UDim2.fromScale(1,1), BackgroundColor3=white, BackgroundTransparency=1, BorderSizePixel=0, ZIndex=12},root)
local skip=make("TextButton", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-18,0,15), Size=UDim2.fromOffset(65,24), BackgroundTransparency=1, Text="PULAR >", TextColor3=Color3.fromRGB(150,130,140), TextSize=11, Font=Enum.Font.Code, ZIndex=15},root)
local trails={}
for i=1,80 do
	local line=make("Frame", {AnchorPoint=Vector2.new(1,.5), BackgroundColor3=i%4==0 and white or red, BorderSizePixel=0, BackgroundTransparency=1, ZIndex=6},center)
	make("UIGradient", {Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,.1)})},line)
	trails[i]=line
end
local waves={}
for i=1,4 do
	local frame=make("Frame", {AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BackgroundTransparency=1,ZIndex=5},center)
	make("UICorner",{CornerRadius=UDim.new(1,0)},frame)
	local stroke=make("UIStroke",{Thickness=2,Color=i%2==0 and white or red,Transparency=1},frame)
	waves[i]={frame,stroke}
end
local arcs={}
for i=1,72 do
	arcs[i]=make("Frame",{AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=i%3==0 and red or white,BorderSizePixel=0,BackgroundTransparency=1,ZIndex=7},center)
end
local vignette=make("Frame",{Position=UDim2.fromScale(0,.76),Size=UDim2.fromScale(1,.18),BackgroundColor3=Color3.fromRGB(3,3,8),BorderSizePixel=0,ZIndex=2},root)
make("UIGradient",{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.45,.15),NumberSequenceKeypoint.new(1,0)})},vignette)
local connection, skipConnection, destroyConnection
local finishing=false
local function cleanup(completed)
	if not alive then return end
	alive=false
	if connection then connection:Disconnect() end
	if skipConnection then skipConnection:Disconnect() end
	if destroyConnection then destroyConnection:Disconnect() end
	restoreBackpack()
	if overlayDestroy then overlayDestroy:Disconnect() end
	gui:Destroy()
	if completed then task.spawn(function()
		local ok, err=pcall(CONFIG.OnComplete)
		if not ok then warn("Arasaka OnComplete: "..tostring(err)) end
	end) end
end
skipConnection=skip.Activated:Connect(function() cleanup(true) end)
destroyConnection=gui.Destroying:Connect(function() cleanup(false) end)
local function finish()
	if not alive or finishing then return end
	finishing=true
	if connection then connection:Disconnect() end
	local info=TweenInfo.new(.8,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
	for _,item in ipairs(gui:GetDescendants()) do
		local goal={}
		if item:IsA("GuiObject") then goal.BackgroundTransparency=1 end
		if item:IsA("TextLabel") or item:IsA("TextButton") then goal.TextTransparency=1; goal.TextStrokeTransparency=1 end
		if item:IsA("ViewportFrame") then goal.ImageTransparency=1 end
		if item:IsA("UIStroke") then goal.Transparency=1 end
		if next(goal) then TweenService:Create(item,info,goal):Play() end
	end
	task.delay(.85,function() cleanup(true) end)
end
local start=os.clock()
local function clamp(n) return math.clamp(n,0,1) end
local function animateFrame()
	if not alive then return end
	local t=os.clock()-start
	local p=clamp(t/CONFIG.Duration)
	local s=p*16
	local size=root.AbsoluteSize
	scale.Scale=math.max(.25,math.min(size.X/880,size.Y/720))
	local transition=clamp((s-3.4)/1.1)
	center.Visible=true
	status.TextSize=math.clamp(size.Y*.013,10,30)
	halo.BackgroundTransparency=clamp(.96-.025*math.sin(t*3)+transition*.04)
	for i,ring in ipairs(rings) do
		local diameter=ring[3]*(1+.025*math.sin(t*4+i)+transition*1.7)
		ring[1].Size=UDim2.fromOffset(diameter,diameter)
		ring[2].Transparency=clamp((i==2 and .05 or .65)+transition)
	end
	for index,part in ipairs(particles) do
		local a=part.angle+t*part.speed*(1-transition*.65)
		local burst=math.sin(clamp((s-3.3)/2)*math.pi)*170
		local r=part.radius+math.sin(t*3+part.seed)*18+burst
		local x,y=math.cos(a)*r,math.sin(a)*r*.84
		if s>5 then
			x=math.cos(a)*(r+65)
			y=math.sin(a)*(r+65)*.84
		end
		part.dot.Position=UDim2.new(.5,x,.5,y)
		part.dot.Rotation=math.deg(a)+t*70
		part.dot.BackgroundTransparency=clamp(.08+.48*(1+math.sin(t*5+part.seed))/2)
		if index<=#trails then
			local trail=trails[index]
			trail.Position=part.dot.Position
			trail.Size=UDim2.fromOffset(10+part.size*3+burst*.12,math.max(1,part.size*.23))
			trail.Rotation=math.deg(a)+90
			trail.BackgroundTransparency=.5+part.dot.BackgroundTransparency*.4
		end
	end
	for i,wave in ipairs(waves) do
		local phase=(t*.36+i/4)%1
		local diameter=220+phase*780
		wave[1].Size=UDim2.fromOffset(diameter,diameter)
		wave[2].Transparency=clamp(.45+phase*.55)
	end
	for i,line in ipairs(arcs) do
		local group=math.floor((i-1)/24)
		local segment=(i-1)%24
		local base=t*(group%2==0 and .5 or -.4)+group*2.1
		local a=base+segment*.045
		local b=a+.045
		local radius=127+group*13+math.sin(t*18+segment*2.7+group)*5
		local nextRadius=127+group*13+math.sin(t*18+(segment+1)*2.7+group)*5
		local x1,y1=math.cos(a)*radius,math.sin(a)*radius
		local x2,y2=math.cos(b)*nextRadius,math.sin(b)*nextRadius
		line.Position=UDim2.new(.5,(x1+x2)/2,.5,(y1+y2)/2)
		line.Size=UDim2.fromOffset(math.sqrt((x2-x1)^2+(y2-y1)^2)+1,1.5)
		line.Rotation=math.deg(math.atan2(y2-y1,x2-x1))
		line.BackgroundTransparency=clamp(.1+transition)
	end
	local show=clamp((s-4.1)/1.1)
	viewport.ImageTransparency=1-show
	tv.Visible=s>3.3
	diagnostic.Visible=s>3.3
	chipViewport.Visible=s>3.3
	local tvReveal=clamp((s-3.3)/.55)
	tv.Size=UDim2.fromScale(.84,.68*math.max(.008,tvReveal))
	local sentence=""
	local talking=false
	for _,entry in ipairs(dialogue) do
		if s>=entry[1] and s<entry[2] then
			local count=math.floor((s-entry[1])*CONFIG.Duration/16*32)
			sentence=string.sub(entry[3],1,count)
			talking=true
			break
		end
	end
	speech.Text=sentence
	local nod=talking and math.sin(t*2.8)*.035 or math.sin(t*.8)*.018
	headRig:PivotTo(CFrame.new(0,1.88+math.sin(t*1.6)*.018,0)*CFrame.Angles(nod,math.sin(t*.55)*.09,math.sin(t*.6)*.015))
	local mouthOpen=talking and (.035+math.abs(math.sin(t*12))*math.abs(math.sin(t*5.7))*.115) or .035
	mouth.Size=Vector3.new(.46,mouthOpen,.025)
	local blink=t%4.3>4.13
	for _,lid in ipairs(lids) do lid.Transparency=blink and 0 or 1 end
	local gesture=math.sin(clamp((s-6.4)/2.4)*math.pi)
	local order=math.sin(clamp((s-13.1)/1.7)*math.pi)
	for _,arm in ipairs(arms) do
		local raise=arm.side==1 and gesture or order*.8
		arm.model:PivotTo(CFrame.new(arm.side*1.43,.75,0)*CFrame.Angles(-.23-raise*.9,0,arm.side*(.11+raise*.2)))
	end
	local aspect=math.max(.2,viewport.AbsoluteSize.X/math.max(1,viewport.AbsoluteSize.Y))
	local visibleHeight=math.max(5.1-clamp((s-5)/8)*.5,4.4/aspect)
	local distance=visibleHeight/(2*math.tan(math.rad(camera.FieldOfView/2)))
	local focus=Vector3.new(0,1.22,0)
	camera.CFrame=CFrame.lookAt(focus+Vector3.new(math.sin(t*.3)*.2,.04,-distance),focus)
	chip:PivotTo(CFrame.Angles(.13,math.sin(t*.6)*.65,t*.12))
	local interference=(s>3.3 and s<4.3) or (s>10.75 and s<11.15) or (s>14.2)
	local gate=interference and math.sin(t*47)>.15
	for i,line in ipairs(glitches) do
		line.BackgroundTransparency=gate and (.55+(i%3)*.12) or 1
		line.Position=UDim2.fromScale(math.sin(t*13+i)*.07,(i*.117+t*.3)%1)
		line.Size=UDim2.fromScale(.5+((i*7)%5)*.1,.002+(i%3)*.005)
	end
	viewport.Position=UDim2.fromScale(gate and math.sin(t*71)*.004 or 0,0)
	viewport.ImageColor3=gate and Color3.fromRGB(160,240,255) or Color3.fromRGB(223,234,244)
	scan.Position=UDim2.fromScale(0,(t*.18)%1-.1)
	live.Text=gate and "SIGNAL LOST" or "LIVE  /  TOKYO"
	diagnostic.Text=s<11 and "RELIC 2.0  //  ENGRAM DETECTED" or s<14.2 and "RELIC 2.0  //  TRANSFER IN PROGRESS" or "RELIC 2.0  //  PERSONALITY CONSTRUCT ONLINE"
	for i,beam in ipairs(beams) do
		beam.BackgroundTransparency=1-show*(.035+.075*(1+math.sin(t*2+i))/2)
		beam.Position=UDim2.fromScale(i/19+math.sin(t*.7+i)*.025,.5+math.sin(t+i)*.08)
	end
	root.BackgroundColor3=Color3.fromRGB(3+math.floor(show*22),3,8+math.floor(show*8))
	local pulse=math.exp(-((s-3.8)/.13)^2)*.85+math.exp(-((s-7.2)/.12)^2)*.32
	flash.BackgroundColor3=s<5 and white or red
	flash.BackgroundTransparency=1-clamp(pulse)
	local textFade=clamp((s-3.5)/1.2)
	title.TextTransparency=1-textFade
	subtitle.TextTransparency=1-textFade
	fill.Size=UDim2.fromScale(p,1)
	local message=s<4 and "LOCALIZANDO SINAL" or s<9 and "DECODIFICANDO ENGRAMA" or s<14 and "SINCRONIZANDO RELIC" or "CONSTRUTO ATIVO"
	status.Text=string.format("%s  //  %03d%%",message,math.floor(p*100))
	if t>=CONFIG.Duration-.85 then
		fill.Size=UDim2.fromScale(1,1)
		status.Text="CONSTRUTO ATIVO  //  100%"
		finish()
	end
end
connection=RunService.RenderStepped:Connect(function()
	local ok,err=pcall(animateFrame)
	if not ok then warn("[ARASAKA RELIC] Animacao interrompida: "..tostring(err)); cleanup(false) end
end)
		while alive and Core:IsAlive() do task.wait(.05) end
		if alive then cleanup(false) end
	end
	local ok,err=pcall(playIntro)
	if not ok then
		local broken=parent:FindFirstChild("ArasakaCinematic")
		if broken then broken:Destroy() end
		warn("[ARASAKA RELIC] Falha na intro: "..tostring(err))
	end
end
do
	local ok, err = pcall(ArasakaLoadingScreen)
	if not ok then warn("[ARASAKA][ABERTURA]", err) end
end
if not Core:IsAlive() then return end
local uiName = "ArasakaChat_Gui"
for _, oldGui in ipairs(targetGui:GetChildren()) do
	if oldGui.Name == uiName or oldGui.Name == "ArasakaLoading_Gui" or oldGui.Name == "ArasakaAntiLag_Gui" or oldGui.Name == "ArasakaDropdown_Gui" or oldGui.Name == "ArasakaConfigRebirth_Gui" or oldGui.Name == "ArasakaBlackScreen_Gui" then
		oldGui:Destroy()
	end
end
local ArasakaVerified=(function()
	local D={OwnerId=2391832464}
	D.IsOwner=player.UserId==D.OwnerId
	local verified={[4490224998]=true,[2391832464]=true,[2666151338]=true,[1482534029]=true}
	local registry=setmetatable({},{__mode="k"})
	local function escape(s)
		return tostring(s):gsub("&","&amp;"):gsub("<","&lt;"):gsub(">","&gt;"):gsub('"',"&quot;")
	end
	function D.Verified(id) return verified[tonumber(id)]==true end
	local TextService=game:GetService("TextService")
	local red=Color3.fromRGB(242,45,65)
	local white=Color3.fromRGB(245,245,248)
	local function make(kind,props,parent)
		local o=Instance.new(kind);o:SetAttribute("ArasakaNoTranslate",true)
		for k,v in pairs(props)do o[k]=v end;o.Parent=parent;return o
	end
	function D.Title(name,id,suffix)
		-- Space is reserved for a drawn badge, never an emoji/font glyph.
		return escape(name)..(D.Verified(id)and"     "or"")..escape(suffix or "")
	end
	function D.Frame(t)
		local cycle=t%3.5
		local base=t%7<3.5 and"Presas"or"Dev"
		local frame=math.floor(t*13)%3
		local names=base=="Dev"and{"D_v","D#v","Dev"}or{"Pr_sas","Pr#sas","Presas"}
		return cycle<.3 and names[frame+1]or base,base,cycle<.3
	end
	local function badge(parent,z)
		local root=make("Frame",{Name="ArasakaVerifiedBadge",Size=UDim2.fromOffset(14,14),AnchorPoint=Vector2.new(0,.5),BackgroundTransparency=1,ZIndex=z},parent)
		for _,angle in ipairs({0,45})do
			local shape=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(10,10),Rotation=angle,BackgroundColor3=Color3.fromRGB(29,155,240),BorderSizePixel=0,ZIndex=z},root)
			make("UICorner",{CornerRadius=UDim.new(0,2)},shape)
		end
		for _,part in ipairs({{5,8,2,4,-43},{8,6.6,2,7,39}})do
			local stroke=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromOffset(part[1],part[2]),Size=UDim2.fromOffset(part[3],part[4]),Rotation=part[5],BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=z+1},root)
			make("UICorner",{CornerRadius=UDim.new(0,1)},stroke)
		end
		return root
	end
	local function measure(label,text)
		return TextService:GetTextSize(text,label.TextSize,label.Font,Vector2.new(10000,1000)).X
	end
	local function update(entry,t)
		local label=entry.label
		local text,base,burst=entry.name,entry.name,false
		if entry.id==D.OwnerId then text,base,burst=D.Frame(t)end
		label.Text=D.Title(text,entry.id,entry.suffix)
		local total=measure(label,text.."     "..entry.suffix)
		local x=0
		if label.TextXAlignment==Enum.TextXAlignment.Center then x=math.max(0,(label.AbsoluteSize.X-total)/2)
		elseif label.TextXAlignment==Enum.TextXAlignment.Right then x=math.max(0,label.AbsoluteSize.X-total)end
		local height=math.max(label.TextSize*1.3,label.TextBounds.Y)
		local y=(label.AbsoluteSize.Y-height)/2
		if label.TextYAlignment==Enum.TextYAlignment.Top then y=0
		elseif label.TextYAlignment==Enum.TextYAlignment.Bottom then y=label.AbsoluteSize.Y-height end
		entry.badge.Position=UDim2.fromOffset(x+measure(label,text)+4,y+height/2)
		if entry.ghost then
			-- Same 13 Hz substitutions, 0.3 s burst, +2 px red ghost and
			-- +2/+1 px black shadow as prototype 06, at the existing text size.
			for _,o in ipairs({entry.ghost,entry.shadow,entry.main})do
				o.Text=base;o.Font=label.Font;o.TextSize=label.TextSize
				o.Size=UDim2.fromOffset(measure(label,base)+6,height)
			end
			entry.ghost.Position=UDim2.fromOffset(x+2,y);entry.ghost.Visible=burst
			entry.shadow.Position=UDim2.fromOffset(x+2,y+1)
			entry.main.Text=text;entry.main.TextColor3=burst and red or white
			entry.main.Position=UDim2.fromOffset(x,y)
		end
	end
	function D.Decorate(label,userId,name,suffix)
		local id=tonumber(userId)
		if not D.Verified(id)then return end
		label:SetAttribute("ArasakaNoTranslate",true);label.RichText=true
		name=id==D.OwnerId and"Presas"or tostring(name)
		local entry=registry[label]
		if not entry then
			local root=make("Frame",{Name="ArasakaIdentityOverlay",Size=UDim2.fromOffset(0,0),BackgroundTransparency=1,Active=false,ZIndex=label.ZIndex+1},label)
			entry={label=label,root=root,badge=badge(root,label.ZIndex+5)};registry[label]=entry
			if id==D.OwnerId then
				local function copy(name,color,alpha,z)
					return make("TextLabel",{Name=name,BackgroundTransparency=1,Text="",RichText=false,TextColor3=color,TextTransparency=alpha,Font=label.Font,TextSize=label.TextSize,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,ZIndex=z},root)
				end
				entry.shadow=copy("DigitalBlackShadow",Color3.fromRGB(0,0,0),0,label.ZIndex)
				entry.ghost=copy("DigitalRedGhost",red,.8,label.ZIndex+1)
				entry.main=copy("DigitalName",white,0,label.ZIndex+3)
				label.TextTransparency=1
			end
		end
		entry.id=id;entry.name=name;entry.suffix=suffix or""
		update(entry,0)
	end
	local elapsed,accumulator=0,0
	Core:TrackConnection("DevIdentity",RunService.Heartbeat:Connect(function(dt)
		elapsed+=dt;accumulator+=dt;if accumulator<1/30 then return end;accumulator=0
		for label,entry in pairs(registry)do
			if not label.Parent then registry[label]=nil
			else update(entry,elapsed)end
		end
	end))
	return D
end)()

function Chat:Build(tabChat, playClickSound)
	local Http = game:GetService("HttpService")
	local player = game:GetService("Players").LocalPlayer
	local endpoint = "wss://chatprivado-cwu3.onrender.com/chat"
	local edition = "Grátis"
	local alive, connected, socket, connecting = true, false, nil, false
	local epoch, retryAt, backoff, lastSend = 0, 0, 2, -math.huge
	local openTask,lastWireAt,lastPingAt=nil,0,0
	local diagnostic={attempts=0,retries=0,last="Nenhum erro registrado"}
	local allConnections, socketConnections, messages, seen, seenOrder = {}, {}, {}, {}, {}
	local Invite=(function()
local I={Prefix="ARASAKA // CONVITE DE SERVIDOR\n"}
local function validJob(job)
	return type(job)=="string"and #job==36
		and job:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$")~=nil
end
local function validPlace(place)
	return type(place)=="number"and place==place and place>0 and place<=9007199254740991 and place%1==0
end
function I.Encode(place,job)
	if not validPlace(place)or not validJob(job)then return nil end
	return I.Prefix.."https://www.roblox.com/games/start?placeId="..string.format("%.0f",place).."&gameInstanceId="..job
end
function I.Decode(text)
	if type(text)~="string"or #text>512 or text:sub(1,#I.Prefix)~=I.Prefix then return nil end
	local place,job=text:sub(#I.Prefix+1):match("^https://www%.roblox%.com/games/start%?placeId=(%d+)&gameInstanceId=([%x%-]+)$")
	place=tonumber(place)
	if not validPlace(place)or not validJob(job)then return nil end
	return{placeId=place,jobId=job}
end
function I.CanJoin(invite,place,job)
	if type(invite)~="table"or not validPlace(invite.placeId)or not validJob(invite.jobId)then return false,"Convite inválido."end
	if invite.placeId~=place then return false,"Este convite é de outro jogo/local."end
	if invite.jobId==job then return false,"Você já está nesse servidor."end
	return true
end
return I

	end)()
	local HISTORY_LIMIT = 75
	local cacheEnv = (getgenv and getgenv()) or _G
	cacheEnv.ArasakaChatHistoryV1 = cacheEnv.ArasakaChatHistoryV1 or {}
	local cacheKey = endpoint .. ":" .. tostring(player.UserId)
	local cacheFile = "Arasaka_Chat_Historico_" .. tostring(player.UserId) .. ".json"
	local history, historyById = {}, {}
	local function remember(data)
		if type(data) ~= "table" or type(data.id) ~= "string" or #data.id > 160
			or type(data.text) ~= "string" or #data.text > 3200 or historyById[data.id] then return false end
		local stamp = tonumber(data.at) or 0
		if stamp ~= stamp or math.abs(stamp) == math.huge then stamp = 0 end
		local entry = {id=data.id, text=data.text, at=stamp,
			userId=tostring(data.userId or ""):sub(1,32), name=tostring(data.name or "Jogador"):sub(1,64),
			displayName=tostring(data.displayName or data.name or "Jogador"):sub(1,200),
			edition=tostring(data.edition or "Grátis"):sub(1,32)}
		historyById[entry.id] = entry
		local index = #history + 1
		while index > 1 and history[index-1].at > stamp do index -= 1 end
		table.insert(history, index, entry)
		while #history > HISTORY_LIMIT do historyById[table.remove(history,1).id] = nil end
		return historyById[entry.id] ~= nil
	end
	local function restore(entries)
		if type(entries) ~= "table" then return end
		for _, entry in ipairs(entries) do remember(entry) end
	end
	pcall(function()
		if type(isfile)=="function" and type(readfile)=="function" and isfile(cacheFile) then
			local raw=readfile(cacheFile)
			if #raw <= 400000 then
				local saved=Http:JSONDecode(raw)
				if type(saved)=="table" and saved.endpoint==endpoint then restore(saved.messages) end
			end
		end
	end)
	restore(cacheEnv.ArasakaChatHistoryV1[cacheKey])
	cacheEnv.ArasakaChatHistoryV1[cacheKey] = history
	local function flushHistory()
		if type(writefile)=="function" then
			pcall(function() writefile(cacheFile,Http:JSONEncode({endpoint=endpoint,messages=history})) end)
		end
	end
	local savePending = false
	local function saveHistory()
		if savePending then return end
		savePending=true
		task.delay(0.4,function()
			savePending=false
			if alive then flushHistory() end
		end)
	end

	local function make(class, props, parent)
		local obj = Instance.new(class)
		for k,v in pairs(props) do obj[k]=v end
		if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
			obj.Font, obj.TextSize, obj.RichText = Enum.Font.GothamBold, 15, false
		end
		if props.Name=="ChatSender" or props.Name=="ChatMessageBody" then obj:SetAttribute("ArasakaNoTranslate",true) end
		obj.Parent=parent
		return obj
	end
	local holder=make("Frame",{Name="ArasakaSharedChat",Size=UDim2.new(1,-20,1,-20),Position=UDim2.fromOffset(10,10),BackgroundTransparency=1},tabChat)
	local function label(text,pos,size,color)
		return make("TextLabel",{Text=text,Position=pos,Size=size,BackgroundTransparency=1,
			TextColor3=color or Color3.fromRGB(245,245,245),TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true},holder)
	end
	label("ARASAKA // CHAT GLOBAL",UDim2.fromOffset(4,0),UDim2.new(1,-8,0,28))
	local status=label("Conectando...",UDim2.fromOffset(4,29),UDim2.new(1,-8,0,38),Color3.fromRGB(180,180,180))
	local list=make("ScrollingFrame",{Name="ChatMessages",Position=UDim2.fromOffset(0,70),Size=UDim2.new(1,0,1,-128),
		BackgroundColor3=Color3.fromRGB(10,10,10),BorderSizePixel=0,ScrollBarThickness=4,
		CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarImageColor3=Color3.fromRGB(180,30,30)},holder)
	make("UICorner",{CornerRadius=UDim.new(0,10)},list)
	list.Active=true;list.ScrollingEnabled=true;list.ScrollingDirection=Enum.ScrollingDirection.Y
	make("UIListLayout",{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder},list)
	list.ClipsDescendants=true
	local previousChatBottom=0
	table.insert(allConnections,list:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function()
		local follow=list.CanvasPosition.Y>=previousChatBottom-32
		previousChatBottom=math.max(0,list.AbsoluteCanvasSize.Y-list.AbsoluteWindowSize.Y)
		if follow then
			task.defer(function()
				if alive and list.Parent then
					list.CanvasPosition=Vector2.new(0,math.max(0,list.AbsoluteCanvasSize.Y-list.AbsoluteWindowSize.Y))
				end
			end)
		end
	end))

	make("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},list)
	local input=make("TextBox",{Name="ChatInput",Position=UDim2.new(0,0,1,-47),Size=UDim2.new(1,-152,0,43),
		Text="",PlaceholderText="Escreva sua mensagem...",ClearTextOnFocus=false,MultiLine=false,
		BackgroundColor3=Color3.fromRGB(20,20,20),TextColor3=Color3.fromRGB(245,245,245),BorderSizePixel=0},holder)
	local send=make("TextButton",{Name="ChatSend",Position=UDim2.new(1,-96,1,-47),Size=UDim2.fromOffset(96,43),
		Text="ENVIAR",BackgroundColor3=Color3.fromRGB(180,30,30),TextColor3=Color3.fromRGB(245,245,245),BorderSizePixel=0},holder)
	make("UICorner",{CornerRadius=UDim.new(0,5)},input);make("UICorner",{CornerRadius=UDim.new(0,5)},send)
	local function connect(signal,fn,bucket)
		local c=signal:Connect(fn);table.insert(bucket or allConnections,c);return c
	end
	local function setStatus(text)
		if alive and status.Parent then status.Text=text end
	end
	local inviteModal
	local joinBusy=false
	local joinAttempt=0
	local function closeInviteModal()
		local old=inviteModal;inviteModal=nil
		if old then old:Destroy()end
	end
	local function confirmInviteAction(question,confirmText,confirmed)
		if not alive then return end
		closeInviteModal()
		local screen=holder:FindFirstAncestorOfClass("ScreenGui")
		if not screen then setStatus("Não foi possível abrir a confirmação.");return end
		local modal=make("ScreenGui",{Name="ArasakaChatInviteConfirm",ResetOnSpawn=false,DisplayOrder=screen.DisplayOrder+100,IgnoreGuiInset=false},screen.Parent)
		inviteModal=modal
		local shade=make("TextButton",{Name="InviteShade",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=.35,Text="",AutoButtonColor=false},modal)
		local panel=make("Frame",{Name="InviteConfirmPanel",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(1,-24,0,238),BackgroundColor3=Color3.fromRGB(17,17,22),BorderSizePixel=0,Active=true},modal)
		make("UISizeConstraint",{MaxSize=Vector2.new(430,238)},panel)
		make("UICorner",{CornerRadius=UDim.new(0,12)},panel)
		make("TextLabel",{Position=UDim2.fromOffset(18,14),Size=UDim2.new(1,-36,0,30),BackgroundTransparency=1,Text="ARASAKA // CONFIRMAÇÃO",TextColor3=Color3.fromRGB(235,65,80),TextXAlignment=Enum.TextXAlignment.Left},panel)
		make("TextLabel",{Name="InviteQuestion",Position=UDim2.fromOffset(18,54),Size=UDim2.new(1,-36,0,108),BackgroundTransparency=1,Text=question,TextColor3=Color3.fromRGB(235,235,240),TextWrapped=true,TextYAlignment=Enum.TextYAlignment.Top},panel)
		local cancel=make("TextButton",{Name="InviteCancel",Position=UDim2.new(0,18,1,-62),Size=UDim2.new(.5,-24,0,44),Text="CANCELAR",BackgroundColor3=Color3.fromRGB(43,35,41),TextColor3=Color3.new(1,1,1),BorderSizePixel=0},panel)
		local yes=make("TextButton",{Name="InviteConfirm",Position=UDim2.new(.5,6,1,-62),Size=UDim2.new(.5,-24,0,44),Text="SIM (3)",Active=false,AutoButtonColor=false,BackgroundColor3=Color3.fromRGB(88,32,42),TextColor3=Color3.fromRGB(190,180,185),BorderSizePixel=0},panel)
		yes.TextSize=14;yes.TextWrapped=true
		make("UICorner",{CornerRadius=UDim.new(0,8)},cancel);make("UICorner",{CornerRadius=UDim.new(0,8)},yes)
		local localConnections={};local used=false;local readyAt=os.clock()+3
		local function bind(signal,fn)table.insert(localConnections,signal:Connect(fn))end
		local function close()
			if inviteModal==modal then inviteModal=nil end
			modal:Destroy()
		end
		bind(modal.Destroying,function()for _,c in ipairs(localConnections)do c:Disconnect()end end)
		bind(cancel.Activated,close);bind(shade.Activated,close)
		bind(yes.Activated,function()
			if used or not alive or inviteModal~=modal or os.clock()<readyAt then return end
			used=true;close()
			task.spawn(function()
				if not alive then return end
				local ok,err=pcall(confirmed)
				if not ok and alive then setStatus("Ação não concluída: "..tostring(err))end
			end)
		end)
		task.spawn(function()
			while alive and inviteModal==modal and modal.Parent and os.clock()<readyAt do
				yes.Text="SIM ("..math.ceil(readyAt-os.clock())..")";task.wait(.05)
			end
			if alive and inviteModal==modal and modal.Parent then
				yes.Text=confirmText;yes.Active=true;yes.AutoButtonColor=true
				yes.BackgroundColor3=Color3.fromRGB(180,30,45);yes.TextColor3=Color3.new(1,1,1)
			end
		end)
	end
	local function joinChatInvite(invite)
		local allowed,reason=Invite.CanJoin(invite,game.PlaceId,game.JobId)
		if not allowed then setStatus(reason);return end
		if joinBusy then setStatus("Uma entrada em servidor já está em andamento.");return end
		confirmInviteAction("Você está prestes a entrar em outro servidor e sair do servidor atual. Tem certeza?","SIM, ENTRAR",function()
			local can,why=Invite.CanJoin(invite,game.PlaceId,game.JobId)
			if not can then setStatus(why);return end
			if joinBusy then return end
			joinBusy=true;joinAttempt+=1;local attempt=joinAttempt;setStatus("Entrando no servidor convidado...")
			local ok,err=pcall(function()game:GetService("TeleportService"):TeleportToPlaceInstance(invite.placeId,invite.jobId,player)end)
			if not ok then joinBusy=false;setStatus("Não foi possível entrar: "..tostring(err));return end
			task.delay(20,function()if alive and joinBusy and joinAttempt==attempt then joinBusy=false;setStatus("Entrada não confirmada. O servidor pode estar cheio, fechado ou sem acesso.")end end)
		end)
	end
	connect(game:GetService("TeleportService").TeleportInitFailed,function(who,result,message)
		if alive and joinBusy and who==player then joinBusy=false;setStatus("Não foi possível entrar no servidor: "..tostring(message or result))end
	end)
	local share=make("TextButton",{Name="ChatShareServer",Position=UDim2.new(1,-146,1,-47),Size=UDim2.fromOffset(44,43),Text="↗",BackgroundColor3=Color3.fromRGB(96,25,38),TextColor3=Color3.fromRGB(250,230,235),BorderSizePixel=0},holder)
	share.TextSize=24
	-- Bounded multiline composer: the text scrolls inside its own clipped area.
	do
		local composer=make("ScrollingFrame",{Name="ChatComposerScroll",BackgroundColor3=Color3.fromRGB(20,20,20),BorderSizePixel=0,
			ClipsDescendants=true,ScrollBarThickness=3,ScrollBarImageColor3=Color3.fromRGB(180,30,45),
			ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),Active=true},holder)
		make("UICorner",{CornerRadius=UDim.new(0,6)},composer)
		input.Parent=composer;input.BackgroundTransparency=1;input.MultiLine=true;input.TextWrapped=true
		input.TextXAlignment=Enum.TextXAlignment.Left;input.TextYAlignment=Enum.TextYAlignment.Top
		input.TextSize=15;input.ClipsDescendants=true
		input:SetAttribute("ArasakaNoTranslate",true)
		local pad=make("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,11),PaddingBottom=UDim.new(0,10)},input)
		local measure=game:GetService("TextService")
		local updating=false
		local function layoutComposer(followCaret)
			if updating or not alive or not composer.Parent then return end
			updating=true
			local narrow=holder.AbsoluteSize.X<430
			local sendWidth=narrow and 70 or 96
			local reserved=sendWidth+56
			local width=math.max(50,holder.AbsoluteSize.X-reserved-24)
			local text=input.Text~=""and input.Text or input.PlaceholderText
			local bounds=measure:GetTextSize(text.." ",input.TextSize,input.Font,Vector2.new(width,100000))
			local height=math.max(43,bounds.Y+24)
			local maxHeight=math.clamp(math.floor(holder.AbsoluteSize.Y*.32),64,142)
			local visible=math.min(height,maxHeight)
			composer.Size=UDim2.new(1,-reserved,0,visible)
			composer.Position=UDim2.new(0,0,1,-visible-4)
			composer.CanvasSize=UDim2.fromOffset(0,height)
			input.Position=UDim2.new();input.Size=UDim2.new(1,-4,0,height)
			send.Size=UDim2.fromOffset(sendWidth,43);send.Position=UDim2.new(1,-sendWidth,1,-47)
			share.Position=UDim2.new(1,-sendWidth-50,1,-47)
			list.Size=UDim2.new(1,0,1,-(70+visible+12))
			local mentions=holder:FindFirstChild("ChatMentions")
			if mentions then mentions.Position=UDim2.new(0,0,1,-visible-12)end
			if followCaret and input.CursorPosition>0 then
				local prefix=input.Text:sub(1,input.CursorPosition-1)
				local caretY=measure:GetTextSize(prefix.." ",input.TextSize,input.Font,Vector2.new(width,100000)).Y+11
				local y=composer.CanvasPosition.Y
				if caretY>y+visible-8 then y=caretY-visible+8 elseif caretY-20<y then y=caretY-20 end
				composer.CanvasPosition=Vector2.new(0,math.clamp(y,0,math.max(0,height-visible)))
			end
			updating=false
		end
		connect(input:GetPropertyChangedSignal("Text"),function()layoutComposer(true)end)
		connect(input:GetPropertyChangedSignal("CursorPosition"),function()layoutComposer(true)end)
		connect(holder:GetPropertyChangedSignal("AbsoluteSize"),function()layoutComposer(false)end)
		task.defer(layoutComposer)
	end

	make("UICorner",{CornerRadius=UDim.new(0,5)},share)
	connect(share.Activated,function()
		if not connected or not socket then setStatus("Aguarde a conexão antes de compartilhar.");return end
		local place,job=game.PlaceId,game.JobId
		local payload=Invite.Encode(place,job)
		if not payload then setStatus("Este servidor não tem uma identificação válida para compartilhar.");return end
		confirmInviteAction("Você está prestes a compartilhar o link do seu servidor atual com todos no chat. Tem certeza?","SIM, COMPARTILHAR",function()
			if not connected or not socket then setStatus("Conexão perdida; tente compartilhar novamente.");return end
			if game.PlaceId~=place or game.JobId~=job then setStatus("O servidor mudou. Confirme um novo convite.");return end
			if os.clock()-lastSend<.5 then setStatus("Aguarde um instante para compartilhar.");return end
			lastSend=os.clock()
			local ok=pcall(function()socket:Send(Http:JSONEncode({type="MESSAGE",text=payload}))end)
			if ok then setStatus("Convite enviado ao chat.");playClickSound()else setStatus("Não foi possível enviar o convite. Verifique a conexão.")end
		end)
	end)

	local function chatEdition(data)
		local edition=tostring(data.edition or "Grátis"):lower()
		return edition=="premium"and "Premium"or "Grátis"
	end
	local function senderTitle(data)
		return ArasakaVerified.Title(tostring(data.displayName or data.name or "Jogador"),data.userId," // "..chatEdition(data))
	end
	local function brasiliaTime(stamp)
		local value=tonumber(stamp)
		if not value or value<=0 then return "--:--" end
		if value>100000000000 then value=value/1000 end
		return os.date("!%H:%M",math.floor(value)-10800)
	end
	-- Independent overlay: remains visible while the hub is minimized.
	local toastGui=make("ScreenGui",{AutoLocalize=false,Name="ArasakaChatNotifications",ResetOnSpawn=false,DisplayOrder=900,IgnoreGuiInset=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},tabChat:FindFirstAncestorOfClass("ScreenGui").Parent)
	local Tween=game:GetService("TweenService")
	local queue,showing={},false
	local function readingChat()
		local node=tabChat
		while node do
			if node:IsA("GuiObject") and not node.Visible then return false end
			if node:IsA("ScreenGui") then return node.Enabled end
			node=node.Parent
		end
		return false
	end
	local function notifyMessage(data)
		if tostring(data.userId)==tostring(player.UserId) or readingChat() then return end
		if #queue>=5 then table.remove(queue,1) end
		table.insert(queue,{userId=data.userId,displayName=data.displayName,username=data.name,suffix=" // "..chatEdition(data),name=senderTitle(data),text=data.text,time=brasiliaTime(data.at)})
		if showing then return end
		showing=true
		task.spawn(function()
			while alive and #queue>0 do
				local item=table.remove(queue,1)
				if not readingChat() then
					local bubble=make("TextButton",{Name="ChatNotification",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,-130),Size=UDim2.new(1,-24,0,82),Text="",AutoButtonColor=false,BackgroundColor3=Color3.fromRGB(24,30,32),BackgroundTransparency=.04,BorderSizePixel=0,ClipsDescendants=true},toastGui)
					make("UISizeConstraint",{MaxSize=Vector2.new(420,82)},bubble)
					make("UICorner",{CornerRadius=UDim.new(0,16)},bubble)
					make("UIStroke",{Color=Color3.fromRGB(68,80,78),Transparency=.35,Thickness=1,LineJoinMode=Enum.LineJoinMode.Round},bubble)
					make("ImageLabel",{Name="ArasakaLogo",Image="rbxassetid://132397224962668",BackgroundTransparency=1,Position=UDim2.fromOffset(14,23),Size=UDim2.fromOffset(36,36),ScaleType=Enum.ScaleType.Fit},bubble)
					local name=make("TextLabel",{Name="ChatSender",RichText=true,Text=item.name,Position=UDim2.fromOffset(64,10),Size=UDim2.new(1,-125,0,24),BackgroundTransparency=1,TextColor3=Color3.fromRGB(246,248,247),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},bubble)
					ArasakaVerified.Decorate(name,item.userId,item.displayName or item.username,item.suffix)
					local body=make("TextLabel",{Name="ChatMessageBody",Text=item.text,Position=UDim2.fromOffset(64,36),Size=UDim2.new(1,-80,0,34),BackgroundTransparency=1,TextColor3=Color3.fromRGB(198,210,205),TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,TextTruncate=Enum.TextTruncate.AtEnd},bubble)
					name.TextSize=16;body.TextSize=14;body.Font=Enum.Font.Gotham
					local time=make("TextLabel",{Name="ChatTimestamp",Text=item.time,Position=UDim2.new(1,-59,0,13),Size=UDim2.fromOffset(45,18),BackgroundTransparency=1,TextColor3=Color3.fromRGB(155,169,163),TextXAlignment=Enum.TextXAlignment.Right},bubble)
					time.TextSize=11;time.Font=Enum.Font.Gotham

					local dismissed=false
					local click=bubble.Activated:Connect(function()dismissed=true end)
					Tween:Create(bubble,TweenInfo.new(.38,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(.5,0,0,12)}):Play()
					local deadline=os.clock()+5
					repeat task.wait(.1) until not alive or dismissed or readingChat() or os.clock()>=deadline
					if alive then
						Tween:Create(bubble,TweenInfo.new(.28,Enum.EasingStyle.Quart,Enum.EasingDirection.In),{Position=UDim2.new(.5,0,0,-130)}):Play()
						task.wait(.3)
					end
					click:Disconnect();bubble:Destroy()
				end
			end
			showing=false
		end)
	end
	Core:AddCleanup("Chat",function()queue={};toastGui:Destroy()end)

	local sequence=0
	local cardsById = {}
	local Translation=(function()
		local T={Cache={},Order={},Busy=false,LastAt=-math.huge}
		local strings={
			en={"Translate","Show original","Translating…","Translation unavailable. Tap to retry.","Translated","Wait for the previous translation."},
			pt={"Traduzir","Ver original","Traduzindo…","Tradução indisponível. Toque para tentar novamente.","Traduzido","Aguarde a tradução anterior."},
			es={"Traducir","Ver original","Traduciendo…","Traducción no disponible. Toca para reintentar.","Traducido","Espera la traducción anterior."},
			fr={"Traduire","Voir l’original","Traduction…","Traduction indisponible. Réessayer.","Traduit","Attendez la traduction précédente."},
			de={"Übersetzen","Original anzeigen","Übersetzung…","Übersetzung nicht verfügbar. Erneut versuchen.","Übersetzt","Vorherige Übersetzung abwarten."},
			ru={"Перевести","Показать оригинал","Перевод…","Перевод недоступен. Повторите попытку.","Переведено","Дождитесь предыдущего перевода."},
			ja={"翻訳","原文を表示","翻訳中…","翻訳できません。再試行してください。","翻訳済み","前の翻訳をお待ちください。"},
			zh={"翻译","显示原文","翻译中…","暂时无法翻译，请重试。","已翻译","请等待上一次翻译完成。"},
			ko={"번역","원문 보기","번역 중…","번역할 수 없습니다. 다시 시도하세요.","번역됨","이전 번역이 끝날 때까지 기다려 주세요."},
		}
		function T.Locale()
			local function normalize(value)
				if type(value)~="string"then return nil end
				local locale=value:lower():gsub("_","-"):match("^%s*([a-z%-]+)%s*$")
				if not locale then return nil end
				local language=locale:match("^([a-z]+)")
				if not language or #language<2 or #language>3 or language=="und"then return nil end
				if language=="zh"then
					if locale:find("tw",1,true)or locale:find("hant",1,true)or locale:find("hk",1,true)then return"zh-TW"end
					return"zh-CN"
				end
				if language=="fil"then return"tl"end
				return language
			end
			-- Player.LocaleId is the account locale. Core UI can use another locale.
			local ok,account=pcall(function()return player.LocaleId end)
			local target=ok and normalize(account)
			return target or nil
		end
		function T.Decode(raw)
			if type(raw)~="string"or #raw>200000 then return nil end
			local ok,data=pcall(Http.JSONDecode,Http,raw)
			if not ok or type(data)~="table"or type(data[1])~="table"then return nil end
			local pieces={}
			for _,segment in ipairs(data[1])do
				if type(segment)=="table"and type(segment[1])=="string"then table.insert(pieces,segment[1])end
			end
			local result=table.concat(pieces)
			if result==""or #result>20000 then return nil end
			return result
		end
		function T.Fetch(text,target)
			T.Backoff=T.Backoff or {}
			local fn=request or http_request or(syn and syn.request)
			local function get(url,provider)
				if (T.Backoff[provider]or 0)>os.clock()then return nil,"rateLimited"end
				local ok,response=pcall(function()
					if type(fn)=="function"then return fn({Url=url,Method="GET",Timeout=15})end
					return {StatusCode=200,Body=game:HttpGet(url)}
				end)
				if not ok or type(response)~="table"then return nil,"unavailable"end
				local status=tonumber(response.StatusCode)
				if status==429 then T.Backoff[provider]=os.clock()+60;return nil,"rateLimited"end
				if status~=200 then return nil,"unavailable"end
				return response.Body
			end
			local raw,reason=get("https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&dt=t&tl="..Http:UrlEncode(target).."&q="..Http:UrlEncode(text),"Google")
			local value=raw and T.Decode(raw)
			if value then return value,nil,"Google"end
			-- Independent backup, with its own limits; no retries against a blocked provider.
			local chunks,chunk={},""
			for _,codepoint in utf8.codes(text)do
				local char=utf8.char(codepoint)
				if #chunk+#char>450 then table.insert(chunks,chunk);chunk=""end
				chunk..=char
			end
			if chunk~=""then table.insert(chunks,chunk)end
			local translated={}
			for _,part in ipairs(chunks)do
				local body,problem=get("https://api.mymemory.translated.net/get?q="..Http:UrlEncode(part).."&langpair="..Http:UrlEncode("autodetect|"..target),"MyMemory")
				if not body then return nil,problem or reason end
				local ok,data=pcall(Http.JSONDecode,Http,body)
				if not ok or type(data)~="table"then return nil,"unavailable"end
				if data.quotaFinished or tonumber(data.responseStatus)==429 then
					T.Backoff.MyMemory=os.clock()+60;return nil,"rateLimited"
				end
				local result=data.responseData and data.responseData.translatedText
				if tonumber(data.responseStatus)~=200 or type(result)~="string"or result==""then return nil,"unavailable"end
				result=result:gsub("&#(%d+);",function(n)local cp=tonumber(n);if cp and cp<=1114111 and not(cp>=55296 and cp<=57343)then return utf8.char(cp)end;return "&#"..n..";"end)
				for entity,char in pairs({["&quot;"]='"',["&#39;"]="'",["&lt;"]="<",["&gt;"]=">",["&amp;"]="&"})do result=result:gsub(entity,function()return char end)end
				table.insert(translated,result)
			end
			return table.concat(translated," "),nil,"MyMemory"
		end
		function T.Remember(key,value)
			if not T.Cache[key]then table.insert(T.Order,key)end
			T.Cache[key]=value
			while #T.Order>150 do local old=table.remove(T.Order,1);T.Cache[old]=nil end
		end
		function T.Attach(header,body,content,data)
			local original=data.text
			local target=T.Locale()
			local ui=strings[(target or "pt"):match("^([a-z]+)")]or strings.en
			local shown=false
			local translated=nil
			local busy=false
			local provider="Google"
			local key=(target or "unknown")..":"..tostring(data.id)..":"..original
			local button=make("TextButton",{Name="ChatTranslate",Text="文A",Position=UDim2.new(1,-34,0,0),Size=UDim2.fromOffset(32,28),BackgroundColor3=Color3.fromRGB(35,35,43),BorderSizePixel=0,TextColor3=Color3.fromRGB(210,215,225),AutoButtonColor=true},header)
			button.Font=Enum.Font.SourceSansBold;button.TextSize=17
			button:SetAttribute("ArasakaNoTranslate",true);button:SetAttribute("TranslationTarget",target)
			button:SetAttribute("ArasakaChatTranslationUI",true)
			button:SetAttribute("ActionLabel",ui[1]);button:SetAttribute("TranslationProvider","Google")
			make("UICorner",{CornerRadius=UDim.new(0,6)},button)
			local note=make("TextLabel",{Name="ChatTranslationNote",Text="",LayoutOrder=3,Visible=false,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,TextColor3=Color3.fromRGB(150,160,170),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left},content)
			note.Font=Enum.Font.Gotham;note.TextSize=11;note:SetAttribute("ArasakaNoTranslate",true)
			local function info(text)if note.Parent then note.Text=text;note.Visible=text~=""end end
			local function apply()
				if not alive or not body.Parent or not button.Parent then return end
				body.RichText=false
				body.Text=shown and translated or original
				button.Text=shown and"↶"or"文A"
				button.TextColor3=shown and Color3.fromRGB(105,210,170)or Color3.fromRGB(210,215,225)
				button:SetAttribute("ActionLabel",shown and ui[2]or ui[1])
				info(shown and(ui[5].." · "..target.." · "..provider.." · "..ui[2])or"")
			end
			local function toggle()
				if busy or not alive then return end
				if shown then shown=false;apply();return end
				target=T.Locale()
				if not target then
					button:SetAttribute("TranslationError","localeUnavailable")
					info("Idioma do Roblox indisponível. Entre novamente no jogo e tente outra vez.")
					return
				end
				ui=strings[(target or "pt"):match("^([a-z]+)")]or strings.en
				key=target..":"..tostring(data.id)..":"..original
				button:SetAttribute("TranslationTarget",target)
				translated=T.Cache[key]
				if translated then shown=true;apply();return end
				if T.Busy or os.clock()-T.LastAt<1 then info(ui[6]);return end
				busy=true;T.Busy=true;T.LastAt=os.clock()
				button.Text="…";info(ui[3])
				-- A slow request keeps its lock: another click never duplicates it.
				task.delay(16,function()if busy and alive and button.Parent then info(ui[3].." · Google")end end)
				task.spawn(function()
					local ok,value,reason,usedProvider=pcall(T.Fetch,original,target)
					T.Busy=false;busy=false
					if not alive or not button.Parent or not body.Parent then return end
					if ok and type(value)=="string"and value~=""then
						provider=usedProvider or "Google";T.Remember(key,value);translated=value;shown=true;apply()
					else button.Text="文A";body.Text=original;button:SetAttribute("TranslationError",reason or "unavailable");info(ui[4]..(reason=="rateLimited"and" · HTTP 429"or""))end
				end)
			end
			-- Owned by this message's GUI; destroying the card disconnects it.
			button.Activated:Connect(toggle)
			return{Button=button,Toggle=toggle,Note=note}
		end
		return T
	end)()

	-- Explicit heights avoid stale nested AutomaticSize results when opening history.
	local function bindChatCardLayout(card)
		local content=card:FindFirstChild("MessageContent")
		local header=content and content:FindFirstChild("ChatMessageHeader")
		local sender=header and header:FindFirstChild("ChatSender")
		if not sender then return end
		local body=content:FindFirstChild("ChatMessageBody")
		local note=content:FindFirstChild("ChatTranslationNote")
		local stamp=content:FindFirstChild("ChatTimestamp")
		local joinButton=content:FindFirstChild("ChatInviteJoin")
		local textService=game:GetService("TextService")
		local connections={}
		local queued=false
		local disposed=false
		card.ClipsDescendants=true
		card.AutomaticSize=Enum.AutomaticSize.None
		content.AutomaticSize=Enum.AutomaticSize.None
		header.AutomaticSize=Enum.AutomaticSize.None
		for _,label in ipairs({sender,body,note,stamp})do
			label.AutomaticSize=Enum.AutomaticSize.None
		end
		local function height(label,width,minimum)
			local text=label.Text
			if label.RichText then text=text:gsub("<[^>]->","")end
			local bounds=textService:GetTextSize(text,label.TextSize,label.Font,Vector2.new(math.max(1,width),100000))
			return math.max(minimum,math.ceil(bounds.Y)+2)
		end
		local function resize()
			queued=false
			if disposed or not card.Parent then return end
			local width=math.max(1,content.AbsoluteSize.X)
			local headHeight=height(sender,width-42,28)
			sender.Size=UDim2.new(1,-42,0,headHeight)
			header.Size=UDim2.new(1,0,0,headHeight)
			local bodyHeight=height(body,width,body.TextSize)
			body.Size=UDim2.new(1,0,0,bodyHeight)
			local noteHeight=note.Visible and height(note,width,note.TextSize)or 0
			note.Size=UDim2.new(1,0,0,noteHeight)
			local stampHeight=math.max(16,stamp.TextSize+2)
			stamp.Size=UDim2.new(1,0,0,stampHeight)
			local total=headHeight+bodyHeight+stampHeight+10
			if note.Visible then total+=noteHeight+5 end
			if joinButton and joinButton.Visible then total+=joinButton.Size.Y.Offset+5 end
			content.Size=UDim2.new(1,-54,0,math.max(42,total))
			card.Size=UDim2.new(1,-4,0,math.max(42,total)+16)
		end
		local function schedule()
			if disposed or queued then return end
			queued=true;task.defer(resize)
		end
		local function watch(object,property)
			table.insert(connections,object:GetPropertyChangedSignal(property):Connect(schedule))
		end
		watch(content,"AbsoluteSize")
		for _,label in ipairs({sender,body,note,stamp})do
			for _,property in ipairs({"Text","TextSize","Font","RichText","Visible"})do watch(label,property)end
		end
		table.insert(connections,card.Destroying:Connect(function()
			disposed=true
			for _,connection in ipairs(connections)do connection:Disconnect()end
		end))
		resize();schedule()
	end

	-- Suggestions use the authors of the last ten messages, without changing the server protocol.
	local mentionPopup=make("Frame",{Name="ChatMentions",AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-54),Size=UDim2.new(1,0,0,180),Visible=false,BackgroundColor3=Color3.fromRGB(23,23,28),BorderSizePixel=0,ZIndex=25,ClipsDescendants=true},holder)
	make("UICorner",{CornerRadius=UDim.new(0,9)},mentionPopup)
	local mentionTitle=make("TextLabel",{Text="MENCIONAR // ÚLTIMAS 10 MENSAGENS",Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,0,30),BackgroundTransparency=1,TextColor3=Color3.fromRGB(235,80,95),TextXAlignment=Enum.TextXAlignment.Left,ZIndex=26},mentionPopup)
	mentionTitle.TextSize=12
	local mentionList=make("ScrollingFrame",{Name="MentionChoices",Position=UDim2.fromOffset(6,32),Size=UDim2.new(1,-12,1,-38),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=5,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Active=true,ScrollingEnabled=true,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=26},mentionPopup)
	make("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder},mentionList)
	local suppressedMentionText
	local function recentMentions(query)
		local result,users={},{}
		query=(query or ""):lower()
		for i=#history,math.max(1,#history-9),-1 do
			local entry=history[i]
			local key=tostring(entry.userId or entry.name or "")
			if key==""then key=tostring(entry.name)end
			if not users[key]then
				users[key]=true
				local name=tostring(entry.displayName or entry.name or "Jogador"):gsub("[\r\n@]","")
				if query==""or name:lower():find(query,1,true)then table.insert(result,{id=tostring(entry.userId or ""),name=name})end
			end
		end
		return result
	end
	local function refreshMentions()
		local text=input.Text
		local start,query=text:match("()@([^@\r\n]*)$")
		if not start or suppressedMentionText==text then mentionPopup.Visible=false;return end
		local choices=recentMentions(query)
		for _,row in ipairs(mentionList:GetChildren())do if row:IsA("GuiObject")then row:Destroy()end end
		if #choices==0 then mentionPopup.Visible=false;return end
		mentionPopup.Size=UDim2.new(1,0,0,math.min(32+#choices*46,math.max(90,holder.AbsoluteSize.Y-88)))
		for i,entry in ipairs(choices)do
			local row=make("TextButton",{Name="MentionChoice",Text="",LayoutOrder=i,Size=UDim2.new(1,-6,0,42),BackgroundColor3=Color3.fromRGB(31,30,35),BorderSizePixel=0,ZIndex=27},mentionList)
			make("UICorner",{CornerRadius=UDim.new(0,6)},row)
			local image=make("ImageLabel",{Size=UDim2.fromOffset(30,30),Position=UDim2.fromOffset(6,6),BackgroundTransparency=1,Image=entry.id:match("^%d+$")and("rbxthumb://type=AvatarHeadShot&id="..entry.id.."&w=150&h=150")or"",ZIndex=28},row)
			make("UICorner",{CornerRadius=UDim.new(1,0)},image)
			local name=make("TextLabel",{Text="@"..entry.name,Position=UDim2.fromOffset(44,0),Size=UDim2.new(1,-50,1,0),BackgroundTransparency=1,TextColor3=Color3.fromRGB(240,240,245),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=28},row)
			name:SetAttribute("ArasakaNoTranslate",true);name.AutoLocalize=false
			row.Activated:Connect(function()
				local prefix=input.Text:match("^(.*)@[^@\r\n]*$")
				if not prefix then mentionPopup.Visible=false;return end
				local value=prefix.."@"..entry.name.." "
				suppressedMentionText=value;input.Text=value;mentionPopup.Visible=false
				input:CaptureFocus();input.CursorPosition=#input.Text+1
			end)
		end
		mentionList.CanvasPosition=Vector2.zero;mentionPopup.Visible=true
	end
	connect(input:GetPropertyChangedSignal("Text"),refreshMentions)
	connect(input.FocusLost,function()
		task.delay(.2,function()if alive and not input:IsFocused()then mentionPopup.Visible=false end end)
	end)

	local function addMessage(data, live)
		if not alive or type(data)~="table" or type(data.id)~="string" or seen[data.id] or type(data.text)~="string" then return end
		if not historyById[data.id] and not remember(data) then return end
		saveHistory()
		refreshMentions()
		local wasAtBottom = #messages == 0 or list.CanvasPosition.Y >= math.max(0,list.AbsoluteCanvasSize.Y-list.AbsoluteWindowSize.Y)-32
		seen[data.id]=true;table.insert(seenOrder,data.id)
		if #seenOrder>160 then seen[table.remove(seenOrder,1)]=nil end
		local invite=Invite.Decode(data.text)
		if live then
			local notification=data
			if invite then notification=table.clone(data);notification.text=tostring(data.displayName or data.name or "Jogador").." está convidando você para se juntar a ele!"end
			notifyMessage(notification)
		end
		sequence+=1
		local card=make("Frame",{Name="ChatMessage",LayoutOrder=sequence,Size=UDim2.new(1,-4,0,0),AutomaticSize=Enum.AutomaticSize.Y,
			BackgroundColor3=Color3.fromRGB(18,18,18),BorderSizePixel=0},list)
		make("UICorner",{CornerRadius=UDim.new(0,10)},card)
		make("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),PaddingLeft=UDim.new(0,9),PaddingRight=UDim.new(0,9)},card)
		local userId=tostring(data.userId or "")
		local avatar=make("ImageLabel",{Name="PlayerAvatar",Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(42,42),
			BackgroundColor3=Color3.fromRGB(32,32,32),BorderSizePixel=0,ScaleType=Enum.ScaleType.Crop,
			Image=userId:match("^%d+$") and ("rbxthumb://type=AvatarHeadShot&id="..userId.."&w=150&h=150") or ""},card)
		make("UICorner",{CornerRadius=UDim.new(1,0)},avatar)
		make("UIStroke",{Color=Color3.fromRGB(65,35,35),Thickness=1},avatar)
		local content=make("Frame",{Name="MessageContent",Position=UDim2.fromOffset(54,0),Size=UDim2.new(1,-54,0,42),
			AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},card)
		make("UIListLayout",{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder},content)
		local messageHeader=make("Frame",{Name="ChatMessageHeader",LayoutOrder=1,Size=UDim2.new(1,0,0,28),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},content)
		local sender=make("TextLabel",{Name="ChatSender",RichText=true,Text=senderTitle(data),
			LayoutOrder=1,Size=UDim2.new(1,-42,0,28),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,BackgroundTransparency=1,
			TextColor3=Color3.fromRGB(230,85,85),TextXAlignment=Enum.TextXAlignment.Left},messageHeader)
		ArasakaVerified.Decorate(sender,data.userId,tostring(data.displayName or data.name or "Jogador")," // "..chatEdition(data))
		local sentTime=make("TextLabel",{Name="ChatTimestamp",Text=brasiliaTime(data.at),LayoutOrder=4,Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,TextColor3=Color3.fromRGB(140,145,151),TextXAlignment=Enum.TextXAlignment.Right},content)
		sentTime.TextSize=11;sentTime.Font=Enum.Font.Gotham
		local messageBody=make("TextLabel",{Name="ChatMessageBody",Text=invite and(tostring(data.displayName or data.name or "Jogador").." está convidando você para se juntar a ele!")or data.text,LayoutOrder=2,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextWrapped=true,
			BackgroundTransparency=1,TextColor3=Color3.fromRGB(235,235,235),TextXAlignment=Enum.TextXAlignment.Left},content)
		if invite then
			card.Name="ChatServerInvite"
			card:SetAttribute("InvitePlaceId",invite.placeId);card:SetAttribute("InviteJobId",invite.jobId)
			local note=make("TextLabel",{Name="ChatTranslationNote",Text="",Visible=false,Size=UDim2.new(),BackgroundTransparency=1},content)
			local can,why=Invite.CanJoin(invite,game.PlaceId,game.JobId)
			local enter=make("TextButton",{Name="ChatInviteJoin",Text=can and"ENTRAR ↗"or(invite.placeId==game.PlaceId and"VOCÊ JÁ ESTÁ AQUI"or"OUTRO JOGO"),LayoutOrder=3,Size=UDim2.new(1,0,0,44),BackgroundColor3=can and Color3.fromRGB(180,30,45)or Color3.fromRGB(72,34,43),TextColor3=Color3.new(1,1,1),BorderSizePixel=0,AutoButtonColor=can},content)
			make("UICorner",{CornerRadius=UDim.new(0,8)},enter)
			enter.TextSize=14;enter.TextWrapped=true
			enter.Activated:Connect(function()if can then joinChatInvite(invite)else setStatus(why)end end)
		else Translation.Attach(messageHeader,messageBody,content,data)end
		card:SetAttribute("ChatMessageId",data.id)
		bindChatCardLayout(card)
		table.insert(messages,card)
		cardsById[data.id]=card
		for id, oldCard in pairs(cardsById) do
			if not historyById[id] then oldCard:Destroy();cardsById[id]=nil end
		end
		messages={}
		for order, entry in ipairs(history) do
			local existing=cardsById[entry.id]
			if existing then existing.LayoutOrder=order;table.insert(messages,existing) end
		end
		task.defer(function()
			if alive and list.Parent and wasAtBottom then list.CanvasPosition=Vector2.new(0,math.max(0,list.AbsoluteCanvasSize.Y-list.AbsoluteWindowSize.Y)) end
		end)
	end
	for _, entry in ipairs(history) do addMessage(entry) end
	local function closeSocket()
		for _,c in ipairs(socketConnections)do c:Disconnect()end
		socketConnections={}
		local old=socket;socket=nil;self.Socket=nil;connected=false
		if old then pcall(function()old:Close()end)end
	end
	local function reconnect(message)
		if not alive then return end
		diagnostic.retries+=1;diagnostic.last=message or "Conexão encerrada";diagnostic.phase="Aguardando nova tentativa"
		epoch+=1;closeSocket();connecting=false
		retryAt=os.clock()+backoff+math.random()
		backoff=math.min(30,backoff*2)
		setStatus(message or "Conexão perdida; tentando reconectar.")
	end
	local function attemptConnect()
		if not alive or connected or connecting then return end
		local open
		local function selectApi(api)
			if open or not api then return end
			pcall(function()if type(api.connect)=="function"then open=api.connect elseif type(api.Connect)=="function"then open=api.Connect end end)
		end
		pcall(function()selectApi(WebSocket)end)
		pcall(function()selectApi(websocket)end)
		pcall(function()selectApi(syn and syn.websocket)end)
		pcall(function()local env=getgenv();selectApi(env.WebSocket);selectApi(env.websocket)end)
		if not open then
			diagnostic.last="API WebSocket indisponível";diagnostic.phase="Executor sem WebSocket"
			retryAt=os.clock()+30;setStatus("Este executor não oferece WebSocket ao chat.");return
		end
		diagnostic.attempts+=1;diagnostic.phase="Abrindo conexão no executor"
		connecting=true;epoch+=1;local token=epoch;local opened=false
		setStatus("Abrindo conexão do chat…")
		-- Separate executor handshake from the server's JOIN acknowledgement.
		task.delay(45,function()
			if alive and token==epoch and not opened and not connected then
				local pending=openTask;openTask=nil
				reconnect("O executor não abriu a conexão em 45 s // tentando novamente…")
				if pending then pcall(task.cancel,pending)end
			end
		end)
		openTask=task.spawn(function()
			local ok,result=pcall(open,endpoint)
			if not alive or token~=epoch then if ok and result then pcall(function()result:Close()end)end;return end
			if not ok or not result then
				local detail=tostring(result or "sem resposta"):gsub("[\r\n]"," "):sub(1,160)
				warn("[ARASAKA CHAT] Falha ao abrir:",detail)
				reconnect("Falha ao abrir conexão: "..detail)
				return
			end
			opened=true;openTask=nil;diagnostic.phase="Aguardando confirmação do servidor"
			socket=result;self.Socket=result;lastWireAt=os.clock();lastPingAt=0
			local wired,err=pcall(function()
				connect(result.OnMessage,function(raw)
					if not alive or token~=epoch then return end
					if type(raw)~="string"then diagnostic.last="Executor entregou resposta em formato inesperado";return end
					local decoded,data=pcall(Http.JSONDecode,Http,raw)
					if not decoded or type(data)~="table"then diagnostic.last="Resposta do servidor não reconhecida";return end
					lastWireAt=os.clock()
					if data.type=="READY"then
						connected,connecting,backoff=true,false,2;diagnostic.phase="Conectado";diagnostic.last="Entrada confirmada pelo servidor"
						setStatus("ONLINE // "..tostring(data.clients or 1).." conectado(s) // Grátis + Premium")
						if type(data.history)=="table"then for _,m in ipairs(data.history)do addMessage(m)end end
					elseif data.type=="MESSAGE"then addMessage(data,true)
					elseif data.type=="PRESENCE"and connected then setStatus("ONLINE // "..tostring(data.clients or 1).." conectado(s) // Grátis + Premium")
					elseif data.type=="ERROR"then
						diagnostic.last=tostring(data.code or "ERROR")..": "..tostring(data.message or "Entrada recusada")
						setStatus(diagnostic.last)
						if not connected then reconnect(diagnostic.last)end
					end
				end,socketConnections)
				connect(result.OnClose,function(code,reason)
					if alive and token==epoch then
						local detail=reason or code
						reconnect(detail and("Conexão encerrada: "..tostring(detail):sub(1,100))or"Conexão encerrada pelo servidor/executor")
					end
				end,socketConnections)
				result:Send(Http:JSONEncode({type="JOIN",userId=tostring(player.UserId),name=player.Name,displayName=player.DisplayName,edition=edition}))
			end)
			if not wired then
				reconnect("Falha na API do chat: "..tostring(err):sub(1,160));return
			end
			task.delay(15,function()
				if alive and token==epoch and not connected then reconnect("Conexão aberta, mas o servidor não confirmou a entrada em 15 s // tentando novamente…")end
			end)
		end)
	end

	local retryButton=make("TextButton",{Name="ChatReconnect",Text="↻",Position=UDim2.new(1,-38,0,0),Size=UDim2.fromOffset(34,28),BackgroundColor3=Color3.fromRGB(76,27,40),TextColor3=Color3.new(1,1,1),BorderSizePixel=0},holder)
	make("UICorner",{CornerRadius=UDim.new(0,6)},retryButton)
	connect(retryButton.Activated,function()
		local pending=openTask;openTask=nil
		reconnect("Reconectando ao chat…");retryAt=0;backoff=2
		if pending then pcall(task.cancel,pending)end
		attemptConnect()
	end)
	do
		local button=make("TextButton",{Name="ChatDiagnostic",Text="?",Position=UDim2.new(1,-76,0,0),Size=UDim2.fromOffset(30,28),BackgroundColor3=Color3.fromRGB(40,30,35),TextColor3=Color3.new(1,1,1),BorderSizePixel=0},holder)
		make("UICorner",{CornerRadius=UDim.new(0,6)},button)
		local panel=make("TextButton",{Name="ChatDiagnosticPanel",Visible=false,Position=UDim2.fromOffset(0,30),Size=UDim2.new(1,0,0,154),Text="",BackgroundColor3=Color3.fromRGB(26,21,25),TextColor3=Color3.fromRGB(240,235,238),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,BorderSizePixel=0,ZIndex=40},holder)
		panel.TextSize=13;panel:SetAttribute("ArasakaNoTranslate",true)
		make("UICorner",{CornerRadius=UDim.new(0,8)},panel)
		make("UIPadding",{PaddingTop=UDim.new(0,10),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12)},panel)
		local function refresh()
			if not panel.Visible then return end
			local phase=diagnostic.phase or "Aguardando conexão"
			local age=lastWireAt>0 and(tostring(math.floor(os.clock()-lastWireAt)).." s")or "Nenhuma resposta ainda"
			panel.Text="DIAGNÓSTICO DO CHAT\nEstado: "..phase.."\nTentativas: "..diagnostic.attempts.." · Reconexões: "..diagnostic.retries.."\nÚltima resposta: "..age.."\nÚltimo aviso: "..diagnostic.last.."\nToque aqui para fechar. Use ↻ para reconectar."
		end
		connect(button.Activated,function()panel.Visible=not panel.Visible;refresh()end)
		connect(panel.Activated,function()panel.Visible=false end)
		Core:StartWorker("Chat.Diagnostic",function(isAlive)
			while alive and isAlive()do if panel.Visible then refresh()end;task.wait(1)end
		end)
	end

	local function sendMessage()
		if not alive then return end
		if not connected or not socket then setStatus("Conectando // sua mensagem continua no campo; toque em ↻ para tentar novamente.");if not connecting then retryAt=0;attemptConnect()end;return end
		local text=input.Text:gsub("^%s+",""):gsub("%s+$","")
		if text==""then return end
		local length=utf8.len(text)
		if not length or length==0 then return end
		if length>800 then setStatus("Limite de 800 caracteres por mensagem.");return end
		if os.clock()-lastSend<0.5 then setStatus("Aguarde um instante para enviar novamente.");return end
		lastSend=os.clock()
		local ok=pcall(function()socket:Send(Http:JSONEncode({type="MESSAGE",text=text}))end)
		if ok then input.Text="";input.PlaceholderText="Escreva sua mensagem...";playClickSound() else reconnect("Envio falhou // reconectando...") end
	end
	connect(send.Activated,sendMessage)
	connect(input.FocusLost,function(enter)if enter then sendMessage()end end)
	Core:AddCleanup("Chat",function()
		if not alive then return end
		closeInviteModal()
		flushHistory()
		alive=false;epoch+=1;closeSocket()
		local pending=openTask;openTask=nil;if pending then pcall(task.cancel,pending)end
		Core:StopWorker("Chat.ConnectionGuard");Core:StopWorker("Chat.Diagnostic")
		for _,c in ipairs(allConnections)do c:Disconnect()end
		if holder.Parent then holder:Destroy()end
	end)
	Core:StartWorker("Chat.ConnectionGuard",function(isAlive)
		while alive and isAlive() do
			if connected and socket then
				if os.clock()-lastWireAt>45 then reconnect("Conexão sem resposta // reconectando…")
				elseif os.clock()-lastPingAt>=15 then
					lastPingAt=os.clock()
					local pingOk=pcall(function()socket:Send(Http:JSONEncode({type="PING"}))end)
					if not pingOk then reconnect("Conexão interrompida // reconectando…")end
				end
			end
			if not connected and not connecting and os.clock()>=retryAt then attemptConnect()end
			task.wait(1)
		end
	end)
end

;(function()
 local Players=game:GetService("Players")
 local rs=game:GetService("ReplicatedStorage")
 local plr=Players.LocalPlayer
 local env=(getgenv and getgenv())or _G
 local session=env.ArasakaNativeLightPreferences
 if not session or session.UserId~=plr.UserId or session.JobId~=game.JobId then
  session={UserId=plr.UserId,JobId=game.JobId,Mine=false,Others=false,Popups=false}
  env.ArasakaNativeLightPreferences=session
 end
 local state={Alive=true,TrainingSound=true,PreferencesApplied=false}
 Core.LightMode=state
 local connections={}
 local sounds=setmetatable({},{__mode="k"})
 local function connect(signal,fn)
  local c=signal:Connect(fn);connections[#connections+1]=c;return c
 end
 local function isTrainingSound(obj)
  if not obj:IsA("Sound")then return false end
  local id=tostring(obj.SoundId):match("[?&]id=(%d+)")or tostring(obj.SoundId):match("(%d+)$")
  return obj.Name=="strengthGainSound"or id=="3925280738"
 end
 local function silence(obj)
  if not state.Alive or not state.TrainingSound or not obj.Parent or not isTrainingSound(obj)then return end
  local entry=sounds[obj]
  if not entry then entry={Volume=obj.Volume};sounds[obj]=entry end
  if obj.Volume>0 then entry.Volume=obj.Volume;obj.Volume=0 end
 end
 local function watch(obj)
  if not obj:IsA("Sound")or sounds[obj]then return end
  -- A cloned sound can be parented before its SoundId, name and volume are assigned.
  local entry={Volume=obj.Volume,Connections={}};sounds[obj]=entry
  local function listen(signal,fn)entry.Connections[#entry.Connections+1]=signal:Connect(fn)end
  listen(obj.Played,function()silence(obj)end)
  listen(obj:GetPropertyChangedSignal("SoundId"),function()silence(obj)end)
  listen(obj:GetPropertyChangedSignal("Name"),function()silence(obj)end)
  listen(obj.Destroying,function()
   for _,c in ipairs(entry.Connections)do c:Disconnect()end
   entry.Connections={};sounds[obj]=nil
  end)
  task.defer(function()silence(obj)end)
 end
 connect(game.DescendantAdded,watch)
 for _,obj in ipairs(game:GetDescendants())do if obj:IsA("Sound")then watch(obj)end end
 Core:AddCleanup("LightDefaults",function()
  state.Alive=false;Core:StopWorker("UI.LightDefaults")
  for _,c in ipairs(connections)do c:Disconnect()end
  for obj,entry in pairs(sounds)do
   for _,c in ipairs(entry.Connections or{})do c:Disconnect()end
   if obj.Parent and obj.Volume==0 and isTrainingSound(obj)then obj.Volume=entry.Volume end
  end
  if Core.LightMode==state then Core.LightMode=nil end
 end)
 Core:StartWorker("UI.LightDefaults",function(alive)
  local deadline=os.clock()+20
  while state.Alive and alive()and os.clock()<deadline do
   if session.Mine and session.Others and session.Popups then state.PreferencesApplied=true;return end
   local ok,ready=pcall(function()
	local client=rs:FindFirstChild("client")
	local controllers=client and client:FindFirstChild("controllers")
	local utils=client and client:FindFirstChild("utils")
	local packages=rs:FindFirstChild("packages")
	local prefModule=controllers and controllers:FindFirstChild("PlayerPreferenceController")
	local variantModule=utils and utils:FindFirstChild("UiVariant")
	local popupModule=utils and utils:FindFirstChild("PopupPreference")
	local dataModule=packages and packages:FindFirstChild("ReplicatorClient")
	local pg=plr:FindFirstChildOfClass("PlayerGui")
	local gui=pg and pg:FindFirstChild("gameGui")
	if not(prefModule and variantModule and popupModule and dataModule and gui)then return false end
	local prefs=require(prefModule)
	local variant=require(variantModule)
	local data=require(dataModule).get("Data")
	if not data then return false end
	local menu=gui:FindFirstChild(variant.UseNewMenus()and"settingsNewMenu"or"settingsMenu")
	local base
	if variant.UseNewMenus()then
	 local content=menu and menu:FindFirstChild("Content")
	 local layout=content and content:FindFirstChild("ListLayout")
	 base=layout and layout:FindFirstChild("ScrollingFrame")
	else base=menu and menu:FindFirstChild("settingsFrame")end
	if not base then return false end
	local other=base:FindFirstChild(variant.UseNewMenus()and"OtherPets"or"showOtherPetsSetting")
	local popupBase=base:FindFirstChild(variant.UseNewMenus()and"PopUps"or"showPopupsSetting")
	local events=rs:FindFirstChild("rEvents")
	local show=events and events:FindFirstChild("showPetsEvent")
	if not(other and popupBase and show)then return false end
	-- The native remote synchronizes the server's pet state; do not spoof PetsVisible.
	if not session.Mine then show:FireServer("hidePets");session.Mine=true end
	if not session.Others then
	 if prefs:AreOtherPetsShown()then prefs:TogglePetSetting(other)end
	 session.Others=true
	end
	if not session.Popups then
	 -- The persistent Data value is authoritative, even after an older local-only override.
	 if data:TryIndex({"showPopups"})~=false then prefs:TogglePopupSetting()end
	 session.Popups=true
	end
	prefs:UpdatePetSettings();prefs:UpdatePopupSettings();prefs:UpdatePetVisibility()
	state.PreferencesApplied=true
	return true
   end)
   if ok and ready then return end
   task.wait(.3)
  end
  if state.Alive and alive()then warn("[ARASAKA] Preferências iniciais: controles do jogo ainda indisponíveis; suas opções não serão forçadas.")end
 end)
end)()

local CustomPetIdentity={}
do
	local env=(getgenv and getgenv())or _G
	local state=env.ArasakaCustomPetIdentity
	if not state then
		state={session=tostring(os.time())..":"..tostring(math.random(1,1000000000)),serial=0,refs={},ids=setmetatable({},{__mode="k"})}
		env.ArasakaCustomPetIdentity=state
	end
	local function owned(pet,folder)
		return pet and pet:IsA("StringValue") and folder and pet:IsDescendantOf(folder)
	end
	local function stableId(pet)
		for _,key in ipairs({"PetId","PetID","UUID","UniqueId","UID"})do
			local value=pet:GetAttribute(key)
			if value~=nil then return key,tostring(value) end
		end
	end
	function CustomPetIdentity.record(pet)
		if not state.ids[pet]then state.serial+=1;state.ids[pet]=state.serial end
		local ref=state.session..":"..state.ids[pet];state.refs[ref]=pet
		local key,id=stableId(pet)
		return {name=pet.Name,rarity=pet.Parent.Name,ref=ref,number=state.ids[pet],key=key,id=id}
	end
	function CustomPetIdentity.resolve(value,folder,used)
		if type(value)~="table"then return nil end
		local pet=state.refs[value.ref]
		if owned(pet,folder)and not(used and used[pet])then return pet end
		if value.key and value.id and folder then
			local found
			for _,tier in ipairs(folder:GetChildren())do for _,candidate in ipairs(tier:GetChildren())do
				local id=candidate:GetAttribute(value.key)
				if owned(candidate,folder)and id~=nil and tostring(id)==value.id then
					if found then return nil end
					found=candidate
				end
			end end
			if found and not(used and used[found])then return found end
		end
		-- Never silently substitute a same-name copy if the exact instance disappeared.
		return nil
	end
	function CustomPetIdentity.label(value)
		if type(value)=="table"then return tostring(value.name).." #"..tostring(value.number or "?")end
		return value or "Nenhum"
	end
	function CustomPetIdentity.prepare(slots,folder,maxSlots)
		local used={}
		-- Reserve all exact selections before migrating old name-only configurations.
		for i=1,maxSlots do local pet=CustomPetIdentity.resolve(slots[i],folder);if pet then used[pet]=true end end
		for i=1,maxSlots do
			local value=slots[i]
			if type(value)=="string"and value~="Nenhum"and folder then
				local found
				for _,tier in ipairs(folder:GetChildren())do for _,pet in ipairs(tier:GetChildren())do
					if not found and owned(pet,folder)and pet.Name==value and not used[pet]then found=pet end
				end end
				if found then slots[i]=CustomPetIdentity.record(found);used[found]=true end
			end
		end
	end
	function CustomPetIdentity.options(slots,index,folder,maxSlots)
		CustomPetIdentity.prepare(slots,folder,maxSlots)
		local used={}
		for i=1,maxSlots do if i~=index then local pet=CustomPetIdentity.resolve(slots[i],folder);if pet then used[pet]=true end end end
		local options={{Text="Nenhum",Value="Nenhum"}}
		if folder then for _,tier in ipairs(folder:GetChildren())do for _,pet in ipairs(tier:GetChildren())do
			if owned(pet,folder)and not used[pet]then
				local value=CustomPetIdentity.record(pet)
				table.insert(options,{Text=pet.Name,Value=value,Pet=pet})
			end
		end end end
		table.sort(options,function(a,b)
			if a.Value=="Nenhum"then return b.Value~="Nenhum"end
			if b.Value=="Nenhum"then return false end
			if a.Text==b.Text then return a.Value.number<b.Value.number end
			return a.Text:lower()<b.Text:lower()
		end)
		return options
	end
end

local function ArasakaPetPicture(name)
	local owner=game:GetService("Players").LocalPlayer
	local folder=owner:FindFirstChild("petsFolder")
	if type(name)=="table"then
		local pet=CustomPetIdentity.resolve(name,folder)
		return pet and pet.Value or ""
	end
	if folder then
		for _,tier in ipairs(folder:GetChildren())do
			for _,pet in ipairs(tier:GetChildren())do
				if pet.Name==name and pet:IsA("StringValue")then return pet.Value end
			end
		end
	end
	return ""
end
local function AbrirMenuSelecao(titulo, listaOpcoes, callback)
	local petMode=titulo:lower():find("pet",1,true) or titulo:find("Time Treino",1,true) or titulo:find("Time Rebirth",1,true)
	local oldDrop = targetGui:FindFirstChild("ArasakaDropdown_Gui")
	if oldDrop then oldDrop:Destroy() end
	local dropGui = Instance.new("ScreenGui")
	dropGui.AutoLocalize = false
	-- The hub owns this language; experience localization must not rewrite it.
	if petMode then dropGui.AutoLocalize=false end
	dropGui.Name = "ArasakaDropdown_Gui"
	dropGui.Parent = targetGui
	dropGui.IgnoreGuiInset = true
	dropGui.ResetOnSpawn = false
	dropGui.DisplayOrder = 5000
	dropGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local bgOverlay = Instance.new("TextButton", dropGui)
	bgOverlay.Size = UDim2.new(1, 0, 1, 0)
	bgOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	bgOverlay.BackgroundTransparency = 0.30
	bgOverlay.BorderSizePixel = 0
	bgOverlay.Text = ""
	bgOverlay.AutoButtonColor = false
	local mainFrame = Instance.new("Frame", dropGui)
	mainFrame.Size = UDim2.new(0, 500, 0, 450)
	mainFrame.Position = UDim2.new(0.5, -250, 0.5, -225)
	mainFrame.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
	mainFrame.BorderSizePixel = 0
	local camera=workspace.CurrentCamera
	local view=camera and camera.ViewportSize or Vector2.new(800,600)
	local scale=Instance.new("UIScale",mainFrame);scale.Scale=1
	mainFrame.Size=UDim2.fromOffset(math.max(220,math.min(500,view.X-24)),math.max(220,math.min(450,view.Y-24)))
	local petColumns=mainFrame.Size.X.Offset<400 and 2 or 3
	mainFrame.AnchorPoint=Vector2.new(.5,.5);mainFrame.Position=UDim2.fromScale(.5,.5)
	mainFrame.Active = true
	mainFrame.Draggable = not UserInputService.TouchEnabled
	Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 4)
	local stroke = Instance.new("UIStroke", mainFrame)
	stroke.Color = Color3.fromRGB(150, 25, 25)
	stroke.Thickness = 1
	local topLine = Instance.new("Frame", mainFrame)
	topLine.Visible = false
	topLine.Size = UDim2.new(1, 0, 0, 3)
	topLine.BackgroundColor3 = Color3.fromRGB(215, 50, 50)
	topLine.BorderSizePixel = 0
	local header = Instance.new("Frame", mainFrame)
	header.Size = UDim2.new(1, 0, 0, 58)
	header.Position = UDim2.new(0, 0, 0, 3)
	header.BackgroundColor3 = Color3.fromRGB(9, 9, 9)
	header.BorderSizePixel = 0
	header.BackgroundTransparency = 1
	local logo = Instance.new("ImageLabel", header)
	logo.Size = UDim2.new(0, 30, 0, 30)
	logo.Position = UDim2.new(0, 14, 0.5, -15)
	logo.BackgroundTransparency = 1
	logo.Image = "rbxassetid://132397224962668"
	logo.ScaleType = Enum.ScaleType.Fit
	local titleLbl = Instance.new("TextLabel", header)
	titleLbl.Size = UDim2.new(1, -90, 0, 22)
	titleLbl.Position = UDim2.new(0, 52, 0, 9)
	titleLbl.BackgroundTransparency = 1
	titleLbl.Text = "ARASAKA // " .. string.upper(titulo)
	titleLbl.TextColor3 = Color3.fromRGB(235, 235, 235)
	titleLbl.Font = Enum.Font.GothamBlack
	titleLbl.TextSize = 13
	titleLbl.TextXAlignment = Enum.TextXAlignment.Left
	local subLbl = Instance.new("TextLabel", header)
	subLbl.Size = UDim2.new(1, -90, 0, 14)
	subLbl.Position = UDim2.new(0, 52, 0, 31)
	subLbl.BackgroundTransparency = 1
	subLbl.Text = "CORPORATION // SELECT MODULE"
	subLbl.TextColor3 = Color3.fromRGB(155, 35, 35)
	subLbl.Font = Enum.Font.Code
	subLbl.TextSize = 8
	subLbl.TextXAlignment = Enum.TextXAlignment.Left
	local closeBtn = Instance.new("TextButton", header)
	closeBtn.Size = UDim2.new(0, 28, 0, 28)
	closeBtn.Position = UDim2.new(1, -39, 0.5, -14)
	closeBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	closeBtn.BorderSizePixel = 0
	closeBtn.Text = "×"
	closeBtn.TextColor3 = Color3.fromRGB(215, 50, 50)
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 16
	Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 3)
	local closeStroke = Instance.new("UIStroke", closeBtn)
	closeStroke.Color = Color3.fromRGB(45, 45, 45)
	local separator = Instance.new("Frame", mainFrame)
	separator.Size = UDim2.new(1, -24, 0, 1)
	separator.Position = UDim2.new(0, 12, 0, 65)
	separator.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
	separator.BorderSizePixel = 0
	local petSearch=nil
	if petMode then
		petSearch=Instance.new("TextBox",mainFrame)
		petSearch.Name="PetNameSearch";petSearch.Position=UDim2.fromOffset(12,74)
		petSearch.Size=UDim2.new(1,-24,0,32);petSearch.BackgroundColor3=Color3.fromRGB(23,23,28)
		petSearch.BorderSizePixel=0;petSearch.Font=Enum.Font.Gotham;petSearch.TextSize=14
		petSearch.PlaceholderText="Buscar pet pelo nome...";petSearch.Text="";petSearch.ClearTextOnFocus=false
		petSearch.TextColor3=Color3.fromRGB(235,235,240)
		Instance.new("UICorner",petSearch).CornerRadius=UDim.new(0,7)
	end
	local scroll = Instance.new("ScrollingFrame", mainFrame)
	scroll.Size = UDim2.new(1, -24, 1, petMode and -127 or -91)
	scroll.Position = UDim2.new(0, 12, 0, petMode and 112 or 76)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = UserInputService.TouchEnabled and 7 or 3
	scroll.ScrollBarImageColor3 = Color3.fromRGB(110, 20, 20)
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.ScrollingEnabled = true
	scroll.ScrollingDirection = Enum.ScrollingDirection.Y
	scroll.ElasticBehavior = Enum.ElasticBehavior.Never
	scroll.Active = true
	local layout = Instance.new(petMode and "UIGridLayout" or "UIListLayout", scroll)
	if petMode then
		layout.CellSize=UDim2.new(1/petColumns,-8,0,132)
		layout.CellPadding=UDim2.fromOffset(8,8)
		layout.FillDirectionMaxCells=petColumns
	else layout.Padding=UDim.new(0,7) end
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	local padding = Instance.new("UIPadding", scroll)
	padding.PaddingBottom = UDim.new(0, 8)
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
	end)
	local dropConnections = {}
	if petSearch then table.insert(dropConnections,petSearch:GetPropertyChangedSignal("Text"):Connect(function()
		local query=petSearch.Text:lower()
		for _,card in ipairs(scroll:GetChildren())do
			local name=card:GetAttribute("PetSearchName")
			if name then card.Visible=query==""or name:find(query,1,true)~=nil end
		end
		scroll.CanvasPosition=Vector2.zero
	end))end

	local function fecharDropdown()
		for _, conn in ipairs(dropConnections) do conn:Disconnect() end
		dropConnections = {}
		if dropGui then dropGui:Destroy() end
	end
	table.insert(dropConnections, closeBtn.Activated:Connect(fecharDropdown))
	table.insert(dropConnections, bgOverlay.Activated:Connect(fecharDropdown))
	for index, itemData in ipairs(listaOpcoes) do
		local nameText = typeof(itemData) == "table" and itemData.Text or tostring(itemData)
		local valueData = typeof(itemData) == "table" and itemData.Value or itemData
		local itemBtn = Instance.new("TextButton", scroll)
		itemBtn:SetAttribute("PetSearchName",nameText:lower())
		itemBtn.LayoutOrder = index
		itemBtn.Size = UDim2.new(1, -6, 0, 64)
		itemBtn.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
		itemBtn.BorderSizePixel = 0
		itemBtn.Text = ""
		itemBtn.AutoButtonColor = false
		Instance.new("UICorner", itemBtn).CornerRadius = UDim.new(0, 8)
		local itemLine = Instance.new("Frame", itemBtn)
		itemLine.Visible = false
		itemLine.Size = UDim2.new(0, 2, 1, 0)
		itemLine.BackgroundColor3 = Color3.fromRGB(120, 22, 22)
		itemLine.BorderSizePixel = 0
		local indexLbl = Instance.new("TextLabel", itemBtn)
		indexLbl.Size = UDim2.new(0, 28, 1, 0)
		indexLbl.Position = UDim2.new(0, 7, 0, 0)
		indexLbl.BackgroundTransparency = 1
		indexLbl.Text = string.format("%02d", index)
		indexLbl.TextColor3 = Color3.fromRGB(75, 75, 75)
		indexLbl.Font = Enum.Font.Code
		indexLbl.TextSize = 12
		local itemLbl = Instance.new("TextLabel")
		if petMode then
			itemLbl.AutoLocalize=false
			itemLbl:SetAttribute("ArasakaNoTranslate",true)
		end
		itemLbl.Parent=itemBtn
		itemLbl.Size = UDim2.new(1, -45, 1, 0)
		itemLbl.Position = UDim2.new(0, 36, 0, 0)
		itemLbl.BackgroundTransparency = 1
		if petMode then
			itemLbl.AutoLocalize=false
			itemLbl:SetAttribute("ArasakaNoTranslate",true)
		end
		itemLbl.Text = nameText
		itemLbl.TextColor3 = Color3.fromRGB(210, 210, 210)
		itemLbl.Font = Enum.Font.GothamMedium
		itemLbl.TextSize = 12
		itemLbl.TextXAlignment = Enum.TextXAlignment.Left
		itemLbl.TextTruncate = Enum.TextTruncate.AtEnd
		local isPlayer=typeof(valueData)=="Instance" and valueData:IsA("Player")
		if petMode or isPlayer then
			indexLbl.Visible=false
			local photo=Instance.new("ImageLabel",itemBtn)
			photo.Name=petMode and "PetPicture" or "PlayerAvatar"
			photo.BackgroundTransparency=1;photo.BorderSizePixel=0
			photo.ScaleType=Enum.ScaleType.Fit
			if petMode then
				local exact=type(itemData)=="table"and itemData.Pet
				photo.Image=exact and exact.Value or ArasakaPetPicture(tostring(valueData))
				photo.Size=UDim2.fromOffset(68,68);photo.Position=UDim2.new(.5,-34,0,8)
				itemLbl.Position=UDim2.fromOffset(7,82);itemLbl.Size=UDim2.new(1,-14,0,42)
				itemLbl.TextWrapped=true;itemLbl.TextSize=14
				itemLbl.TextXAlignment=Enum.TextXAlignment.Center
				if exact then
					layout.CellSize=UDim2.new(1/petColumns,-8,0,184)
					photo.Size=UDim2.fromOffset(60,58);photo.Position=UDim2.new(.5,-30,0,7)
					itemLbl.Position=UDim2.fromOffset(6,70);itemLbl.Size=UDim2.new(1,-12,0,36);itemLbl.TextSize=13
					itemLbl.TextXAlignment=Enum.TextXAlignment.Left
					local function detail(text,x,y,w,color)
						local label=Instance.new("TextLabel",itemBtn);label.BackgroundTransparency=1
						label.Position=UDim2.new(x,6,0,y);label.Size=UDim2.new(w,-12,0,22)
						label.Font=Enum.Font.Gotham;label.TextSize=12;label.Text=text
						label.TextColor3=color or Color3.fromRGB(170,170,180)
						label.TextXAlignment=Enum.TextXAlignment.Left;label.TextWrapped=true
						return label
					end
					detail("#"..valueData.number,0,2,.5)
					local level=exact:FindFirstChild("level")
					local lv=detail("Nv. "..tostring(level and level.Value or 1),.5,2,.5)
					lv.TextXAlignment=Enum.TextXAlignment.Right
					local enchant=exact:GetAttribute("Enchant")
					local tier=tonumber(exact:GetAttribute("EnchantTier"))or 1
					local definitions={Might={"Força","Força",{10,25,50,100}},Fortitude={"Durabilidade","Durabilidade",{10,25,50,100}},Swiftness={"Agilidade","Agilidade",{10,25,50,100}},Ferocity={"Ferocidade","Dano",{10,25,50,100}},Juggernaut={"Colosso","Força + durabilidade",{6,15,30,60}},Frenzy={"Frenesi","Força + agilidade",{6,15,30,60}},Endurance={"Resistência","Durabilidade + agilidade",{6,15,30,60}}}
					local def=definitions[enchant]
					detail(def and(def[1].." · Nível "..tier)or"Sem passiva",0,110,1)
					if def then
						local effects=detail(def[2]..": +"..tostring(def[3][tier]or 0).."%",0,137,1,Color3.fromRGB(103,218,173))
						effects.Size=UDim2.new(1,-12,0,40);effects.TextYAlignment=Enum.TextYAlignment.Top
					end
				end

			else
				photo.Image="rbxthumb://type=AvatarHeadShot&id="..valueData.UserId.."&w=150&h=150"
				photo.Size=UDim2.fromOffset(44,44);photo.Position=UDim2.fromOffset(10,10)
				photo.ScaleType=Enum.ScaleType.Crop
				Instance.new("UICorner",photo).CornerRadius=UDim.new(1,0)
				itemLbl.Text=valueData.DisplayName
				itemLbl.Position=UDim2.fromOffset(66,8);itemLbl.Size=UDim2.new(1,-76,0,24);itemLbl.TextSize=15
				local username=Instance.new("TextLabel",itemBtn)
				username.BackgroundTransparency=1;username.Position=UDim2.fromOffset(66,34);username.Size=UDim2.new(1,-76,0,20)
				username.Text="@"..valueData.Name;username.TextColor3=Color3.fromRGB(145,145,155)
				username.Font=Enum.Font.Gotham;username.TextSize=12;username.TextXAlignment=Enum.TextXAlignment.Left
			end
		end

		table.insert(dropConnections, itemBtn.MouseEnter:Connect(function()
			itemBtn.BackgroundColor3 = Color3.fromRGB(34, 9, 9)
			itemLine.BackgroundColor3 = Color3.fromRGB(215, 50, 50)
			itemLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		end))
		table.insert(dropConnections, itemBtn.MouseLeave:Connect(function()
			itemBtn.BackgroundColor3 = Color3.fromRGB(13, 13, 13)
			itemLine.BackgroundColor3 = Color3.fromRGB(120, 22, 22)
			itemLbl.TextColor3 = Color3.fromRGB(210, 210, 210)
		end))
		table.insert(dropConnections, itemBtn.Activated:Connect(function()
			callback(valueData, nameText)
			fecharDropdown()
		end))
	end
end
function UI:Start()
	Core:AddCleanup("UI", function()
		Core:SetBossInverted("Normal", false)
	end)
	Core:AddCleanup("UI", function() ArasakaI18n:Stop() end)
	local startTime = os.time()
	local FormatNumber = Utils.FormatNumber
	local function getMuscleEvent() return Utils.GetMuscleEvent(player) end
	local function getRebirthRemote() return Utils.GetRebirthRemote(ReplicatedStorage) end
	for _, staleName in ipairs({uiName, "ArasakaGlobalNotices", "ArasakaNotificationGui", "ArasakaChatNotifications"}) do
		local old = targetGui:FindFirstChild(staleName)
		if old and old:IsA("ScreenGui") then old:Destroy() end
	end
	for _, oldSound in ipairs(SoundService:GetChildren()) do
		if oldSound:IsA("Sound") and oldSound.Name == "ArasakaUIClick" then
			oldSound:Destroy()
		end
	end
	local clickSound = Instance.new("Sound", SoundService)
	clickSound.Name = "ArasakaUIClick"
	clickSound.SoundId = "rbxassetid://4499400560"
	clickSound.Volume = 1
	Core:AddCleanup("UI", function()
		if clickSound then
			pcall(function() clickSound:Destroy() end)
			clickSound = nil
		end
	end)
	local function playClickSound()
		if clickSound then pcall(function() clickSound:Play() end) end
	end
	local screenGui = Instance.new("ScreenGui", targetGui)
	screenGui.AutoLocalize = false
	screenGui.Name = uiName
	screenGui.DisplayOrder = 1000
	screenGui.ResetOnSpawn = false
	self.ScreenGui = screenGui
	local frame = Instance.new("Frame", screenGui)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.new(0.5, 0, 0.5, 0)
	frame.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
	frame.BorderSizePixel = 0
	frame.Active = true
	frame.Draggable = false
	frame.ClipsDescendants = true
	local uiScale = Instance.new("UIScale")
	local camera = workspace.CurrentCamera
	local viewportX = camera and camera.ViewportSize.X or 1920
	local viewportY = camera and camera.ViewportSize.Y or 1080
	local isMobileUI = UserInputService.TouchEnabled
	local mobileFit = math.min(viewportX / 1100, viewportY / 700)
	local mobileMinimizedScale = math.clamp(mobileFit * 0.70, 0.36, 0.55)
	local mobileOpenScale = math.clamp(mobileFit * 0.92, 0.52, 0.78)
	if isMobileUI then
		frame.Size = UDim2.new(0, 720, 0, 520)
		uiScale.Scale = mobileOpenScale
	else
		frame.Size = UDim2.new(0, 820, 0, 520)
		uiScale.Scale = 1
	end
	uiScale.Parent = frame
	;(function()
		Core.PanelSizeMode=2
		Core.UpdatePanelSize=function()
			local view=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1920,1080)
			local base=isMobileUI and mobileOpenScale or 1
			local multiplier=({.85,1,1.15})[Core.PanelSizeMode or 2]
			local fit=math.min((view.X-20)/frame.Size.X.Offset,(view.Y-24)/frame.Size.Y.Offset)
			uiScale.Scale=math.max(.1,math.min(base*multiplier,fit))
		end
		if workspace.CurrentCamera then Core:TrackConnection("UI",workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(Core.UpdatePanelSize))end
		Core.UpdatePanelSize()
		Core:AddCleanup("UI",function()Core.UpdatePanelSize=nil end)
	end)()

	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
	local uiStrokeMain = Instance.new("UIStroke", frame)
	uiStrokeMain.Color = Color3.fromRGB(66, 36, 39)
	uiStrokeMain.Thickness = 1
	uiStrokeMain.LineJoinMode = Enum.LineJoinMode.Round
	local topRed = Instance.new("Frame", frame)
	topRed.Visible = false
	topRed.Size = UDim2.new(1, -24, 0, 3)
	topRed.Position = UDim2.fromOffset(12, 0)
	Instance.new("UICorner", topRed).CornerRadius = UDim.new(1, 0)
	topRed.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
	topRed.BorderSizePixel = 0
	topRed.ZIndex = 10
	local techLeft = Instance.new("Frame", frame)
	techLeft.Visible = false
	techLeft.Size = UDim2.new(0, 55, 0, 1)
	techLeft.Position = UDim2.new(0, 18, 0, 15)
	techLeft.BackgroundColor3 = Color3.fromRGB(100, 15, 15)
	techLeft.BorderSizePixel = 0
	local techRight = Instance.new("Frame", frame)
	techRight.Visible = false
	techRight.Size = UDim2.new(0, 55, 0, 1)
	techRight.Position = UDim2.new(1, -73, 0, 15)
	techRight.BackgroundColor3 = Color3.fromRGB(100, 15, 15)
	techRight.BorderSizePixel = 0
	local titleBar = Instance.new("Frame", frame)
	titleBar.Size = UDim2.new(1, 0, 0, 52)
	titleBar.Position = UDim2.new(0, 0, 0, 3)
	titleBar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	titleBar.BackgroundTransparency = 1
	titleBar.BorderSizePixel = 0
	 
	 
	titleBar.Active = true
	local dragActive = false
	local dragStart = nil
	local frameStart = nil
	local activeTouch = nil
	local function clampMainWindow()
		local cam = workspace.CurrentCamera
		if not cam then return end
		local viewport = cam.ViewportSize
		local absSize = frame.AbsoluteSize
		local halfX = math.max(24, absSize.X * 0.5)
		local halfY = math.max(24, absSize.Y * 0.5)
		local currentCenterX = frame.AbsolutePosition.X + absSize.X * 0.5
		local currentCenterY = frame.AbsolutePosition.Y + absSize.Y * 0.5
		local x = math.clamp(currentCenterX, halfX, math.max(halfX, viewport.X - halfX))
		local y = math.clamp(currentCenterY, halfY, math.max(halfY, viewport.Y - halfY))
		frame.Position = UDim2.fromOffset(x, y)
	end
	local function beginDrag(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch then return end
		dragActive = true
		activeTouch = input.UserInputType == Enum.UserInputType.Touch and input or nil
		dragStart = input.Position
		frameStart = frame.Position
	end
	local function updateDrag(input)
		if not dragActive or not Core:IsAlive() or not screenGui.Parent or not dragStart or not frameStart then return end
		if activeTouch and input ~= activeTouch then return end
		if not activeTouch and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			frameStart.X.Scale, frameStart.X.Offset + delta.X,
			frameStart.Y.Scale, frameStart.Y.Offset + delta.Y
		)
		clampMainWindow()
	end
	local function endDrag(input)
		if not dragActive then return end
		if activeTouch and input ~= activeTouch then return end
		dragActive, activeTouch, dragStart, frameStart = false, nil, nil, nil
	end
	Core:AddCleanup("UI", function()
		dragActive, activeTouch, dragStart, frameStart = false, nil, nil, nil
	end)
	titleBar.InputBegan:Connect(beginDrag)
	Core:TrackConnection("UI", UserInputService.InputChanged:Connect(updateDrag))
	Core:TrackConnection("UI", UserInputService.TouchMoved:Connect(updateDrag))
	Core:TrackConnection("UI", UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			endDrag(input)
		end
	end))
	local decalImage = Instance.new("ImageLabel", titleBar)
	decalImage.Size = UDim2.new(0, 30, 0, 30)
	decalImage.Position = UDim2.new(0, 17, 0.5, -15)
	decalImage.BackgroundTransparency = 1
	decalImage.Image = "rbxassetid://132397224962668"
	decalImage.ScaleType = Enum.ScaleType.Fit
	local titleText = Instance.new("TextLabel", titleBar)
	titleText.Size = UDim2.new(0, 300, 0, 23)
	titleText.Position = UDim2.new(0, 57, 0, 8)
	titleText.BackgroundTransparency = 1
	titleText.Text = "ARASAKA"
	titleText.TextColor3 = Color3.fromRGB(244, 247, 252)
	titleText.Font = Enum.Font.GothamBlack
	titleText.TextSize = 18
	titleText.TextXAlignment = Enum.TextXAlignment.Left
	local subtitleText = Instance.new("TextLabel", titleBar)
	subtitleText.Size = UDim2.new(0, 360, 0, 16)
	subtitleText.Position = UDim2.new(0, 58, 0, 30)
	subtitleText.BackgroundTransparency = 1
	subtitleText.Text = "GRATIS  /  PAINEL DE CONTROLE"
	subtitleText.TextColor3 = Color3.fromRGB(236, 64, 88)
	subtitleText.Font = Enum.Font.GothamMedium
	subtitleText.TextSize = 13
	subtitleText.TextXAlignment = Enum.TextXAlignment.Left
	local onlineText = Instance.new("TextLabel", titleBar)
	onlineText.Size = UDim2.new(0, 190, 0, 20)
	onlineText.Position = UDim2.new(1, -250, 0, 7)
	onlineText.BackgroundTransparency = 1
	onlineText.Text = "● ONLINE"
	onlineText.TextColor3 = Color3.fromRGB(236, 64, 88)
	onlineText.Font = Enum.Font.GothamBold
	onlineText.TextSize = 12
	onlineText.TextXAlignment = Enum.TextXAlignment.Right
	local btnMinimizar = Instance.new("TextButton", titleBar)
	btnMinimizar.Size = UDim2.new(0, 30, 0, 30)
	btnMinimizar.Position = UDim2.new(1, -38, 0.5, -15)
	btnMinimizar.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
	btnMinimizar.BorderSizePixel = 0
	btnMinimizar.Text = "—"
	btnMinimizar.TextColor3 = Color3.fromRGB(236, 64, 88)
	btnMinimizar.Font = Enum.Font.GothamBold
	btnMinimizar.TextSize = 16
	Instance.new("UICorner", btnMinimizar).CornerRadius = UDim.new(0, 3)
	local minStroke = Instance.new("UIStroke", btnMinimizar)
	minStroke.Color = Color3.fromRGB(55, 55, 55)
	minStroke.Thickness = 1
	local separator = Instance.new("Frame", frame)
	separator.Size = UDim2.new(1, -32, 0, 1)
	separator.Position = UDim2.new(0, 16, 0, 55)
	separator.BackgroundColor3 = Color3.fromRGB(48, 40, 40)
	separator.BorderSizePixel = 0
	local sidebar = Instance.new("ScrollingFrame", frame)
	sidebar.Size = UDim2.new(0, 155, 1, -57)
	sidebar.Position = UDim2.new(0, 0, 0, 57)
	sidebar.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
	sidebar.BorderSizePixel = 0
	Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 10)
	sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
	sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
	sidebar.ScrollBarThickness = 4
	sidebar.ScrollBarImageColor3 = Color3.fromRGB(115, 25, 25)
	sidebar.ScrollBarImageTransparency = 0.15
	sidebar.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
	sidebar.ScrollingEnabled = true
	sidebar.Active = true
	local sideAccent = Instance.new("Frame", sidebar)
	sideAccent.Visible = false
	sideAccent.Size = UDim2.new(0, 2, 1, 0)
	sideAccent.Position = UDim2.new(1, -2, 0, 0)
	sideAccent.BackgroundColor3 = Color3.fromRGB(70, 10, 10)
	sideAccent.BorderSizePixel = 0
	local sideHeader = Instance.new("TextLabel", sidebar)
	sideHeader.Size = UDim2.new(1, -24, 0, 28)
	sideHeader.Position = UDim2.new(0, 12, 0, 12)
	sideHeader.BackgroundTransparency = 1
	sideHeader.Text = "NAVEGACAO"
	sideHeader.Size = UDim2.new(1, -78, 0, 28)
	sideHeader.TextScaled = true
	local langButton = Instance.new("TextButton", sidebar)
	langButton.Name = "ArasakaLanguageButton"
	langButton.Size = UDim2.new(0, 56, 0, 25)
	langButton.Position = UDim2.new(1, -60, 0, 12)
	langButton.BackgroundColor3 = Color3.fromRGB(30, 10, 16)
	langButton.BorderSizePixel = 0
	langButton.TextColor3 = Color3.fromRGB(240, 96, 109)
	langButton.TextSize = 11
	langButton.Font = Enum.Font.GothamBold
	langButton.Text = "🌐 " .. string.upper(ArasakaI18n.Language)
	langButton.AutoButtonColor = true
	Instance.new("UICorner", langButton).CornerRadius = UDim.new(0, 6)
	langButton.Activated:Connect(function()
		local chosen = ArasakaI18n:NextLanguage()
		langButton.Text = "🌐 " .. string.upper(chosen)
		Core:Notify("ARASAKA", chosen == "pt" and "Português original; tradução desligada." or ("Idioma: " .. string.upper(chosen)), 2)
	end)
	sideHeader.TextColor3 = Color3.fromRGB(190, 190, 190)
	sideHeader.Font = Enum.Font.Code
	sideHeader.TextSize = 12
	sideHeader.TextXAlignment = Enum.TextXAlignment.Left
	local sideLine = Instance.new("Frame", sidebar)
	sideLine.Size = UDim2.new(1, -24, 0, 1)
	sideLine.Position = UDim2.new(0, 12, 0, 38)
	sideLine.BackgroundColor3 = Color3.fromRGB(48, 40, 40)
	sideLine.BorderSizePixel = 0
	local nextTabY = 48
	do
		local draggingSidebar = false
		local dragStartY = 0
		local canvasStartY = 0
		local dragInput = nil
		Core:TrackConnection("UI", sidebar.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				draggingSidebar = true
				dragStartY = input.Position.Y
				canvasStartY = sidebar.CanvasPosition.Y
				dragInput = input
			end
		end))
		Core:TrackConnection("UI", UserInputService.InputChanged:Connect(function(input)
			if not draggingSidebar then return end
			local validMouse = input.UserInputType == Enum.UserInputType.MouseMovement
			local validTouch = dragInput
				and dragInput.UserInputType == Enum.UserInputType.Touch
				and input == dragInput
			if not validMouse and not validTouch then return end
			local deltaY = input.Position.Y - dragStartY
			local maxCanvasY = math.max(0, sidebar.AbsoluteCanvasSize.Y - sidebar.AbsoluteWindowSize.Y)
			sidebar.CanvasPosition = Vector2.new(
				0,
				math.clamp(canvasStartY - deltaY, 0, maxCanvasY)
			)
		end))
		Core:TrackConnection("UI", UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				draggingSidebar = false
				dragInput = nil
			end
		end))
	end
	local contentArea = Instance.new("Frame", frame)
	contentArea.Size = UDim2.new(1, -155, 1, -57)
	contentArea.Position = UDim2.new(0, 155, 0, 57)
	contentArea.BackgroundColor3 = Color3.fromRGB(6, 6, 6)
	contentArea.BorderSizePixel = 0
	Instance.new("UICorner", contentArea).CornerRadius = UDim.new(0, 10)
	local contentGlow = Instance.new("Frame", contentArea)
	contentGlow.Visible = false
	contentGlow.Size = UDim2.new(1, 0, 0, 1)
	contentGlow.Position = UDim2.new(0, 0, 0, 0)
	contentGlow.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
	contentGlow.BackgroundTransparency = 0.35
	contentGlow.BorderSizePixel = 0

	local tabIcons = {
		["Início"] = "🏠", ["Farm Força"] = "💪", ["Farm Rebirth"] = "🔄",
		["Farm Boss"] = "👑", ["Halloween"] = "🎃", ["Teleportes"] = "📍",
		["Pets"] = "🐾", ["Doar"] = "🎁", ["Visual"] = "🎨", ["Configurações"] = "⚙️",
		["Chat"] = "💬", ["Calculadora"] = "🧮",
		["Avisos"] = "📢", ["Teste Boss"] = "🧪",
		["Medal"] = "🏅",
	}
	local abas = {}
	local orderedTabNames={}
	local function CriarAba(nome, textoExibido)
		local tabBtn = Instance.new("TextButton", sidebar)
		tabBtn.Size = UDim2.new(0, 133, 0, 34)
		tabBtn.AutoButtonColor = false
		tabBtn.Position = UDim2.new(0, 11, 0, nextTabY)
		nextTabY = nextTabY + 40
		sidebar.CanvasSize = UDim2.new(0, 0, 0, nextTabY + 12)
		tabBtn.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
		tabBtn.BorderSizePixel = 0
		tabBtn.Text = ""
		tabBtn.TextColor3 = Color3.fromRGB(212, 212, 212)
		tabBtn.Font = Enum.Font.GothamBold
		tabBtn.TextSize = 12
		tabBtn.TextXAlignment = Enum.TextXAlignment.Left
		Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 7)
		local iconLabel = Instance.new("TextLabel", tabBtn)
		iconLabel.Name = "ArasakaTabIcon"
		iconLabel.BackgroundTransparency = 1
		iconLabel.Position = UDim2.fromOffset(7, 0)
		iconLabel.Size = UDim2.new(0, 24, 1, 0)
		iconLabel.Font = Enum.Font.SourceSans
		iconLabel.Text = tabIcons[nome] or "✦"
		iconLabel.TextSize = 20
		iconLabel.TextColor3 = Color3.fromRGB(236, 64, 88)
		iconLabel.TextXAlignment = Enum.TextXAlignment.Center
		iconLabel.ZIndex = tabBtn.ZIndex + 1
		local titleLabel = Instance.new("TextLabel", tabBtn)
		titleLabel.Name = "ArasakaTabTitle"
		titleLabel.BackgroundTransparency = 1
		titleLabel.Position = UDim2.fromOffset(34, 0)
		titleLabel.Size = UDim2.new(1, -37, 1, 0)
		titleLabel.Text = textoExibido or string.upper(nome)
		titleLabel.TextColor3 = Color3.fromRGB(212, 212, 212)
		titleLabel.Font = Enum.Font.GothamBold
		titleLabel.TextSize = #titleLabel.Text >= 12 and 11 or 12
		titleLabel.TextXAlignment = Enum.TextXAlignment.Left
		titleLabel.TextTruncate = Enum.TextTruncate.None
		titleLabel.TextWrapped = true
		titleLabel.ZIndex = tabBtn.ZIndex + 1
		local tabLine = Instance.new("Frame", tabBtn)
		tabLine.Name = "ActiveLine"
		tabLine.Size = UDim2.new(0, 2, 0.65, 0)
		tabLine.Position = UDim2.new(0, 0, 0.175, 0)
		tabLine.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
		tabLine.BorderSizePixel = 0
		tabLine.Visible = false
		local tabContent = Instance.new("Frame", contentArea)
		tabContent.Size = UDim2.new(1, 0, 1, 0)
		tabContent.BackgroundTransparency = 1
		tabContent.Visible = false
		abas[nome] = {btn = tabBtn, container = tabContent, line = tabLine, title = titleLabel}
		table.insert(orderedTabNames,nome)
		-- Keep settings immediately before credits, even when later tabs are registered.
		for _,lastName in ipairs({"Configurações","Créditos"})do
			local index=table.find(orderedTabNames,lastName)
			if index then table.remove(orderedTabNames,index);table.insert(orderedTabNames,lastName)end
		end
		for index,tabName in ipairs(orderedTabNames)do
			abas[tabName].btn.Position=UDim2.new(0,11,0,48+(index-1)*40)
		end
		tabBtn.MouseEnter:Connect(function()
			if not tabContent.Visible then
				TweenService:Create(tabBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(29, 19, 21)}):Play()
			end
		end)
		tabBtn.MouseLeave:Connect(function()
			if not tabContent.Visible then
				TweenService:Create(tabBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(17, 17, 17)}):Play()
			end
		end)
		tabBtn.Activated:Connect(function()
			playClickSound()
			for _, tab in pairs(abas) do
				tab.container.Visible = false
				tab.btn.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
				tab.btn.TextColor3 = Color3.fromRGB(212, 212, 212)
				tab.title.TextColor3 = Color3.fromRGB(212, 212, 212)
				if tab.line then tab.line.Visible = false end
			end
			tabContent.Visible = true
			tabBtn.BackgroundColor3 = Color3.fromRGB(45, 15, 18)
			tabBtn.TextColor3 = Color3.fromRGB(245, 245, 245)
			titleLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
			tabLine.Visible = true
		end)
		return tabContent
	end
	local tabInicio = CriarAba("Início", "INICIO")
	local tabFarmForca = CriarAba("Farm Força", "FARM FORCA")
	local tabFarmRebirth = CriarAba("Farm Rebirth", "FARM REBIRTH")
	local tabFarmBoss = CriarAba("Farm Boss", "FARM BOSS")
	local tabTeleports = CriarAba("Teleportes", "TELEPORTES")
	local tabPets = CriarAba("Pets", "PETS")
	local tabDoar = CriarAba("Doar", "DOAR")
	;(function()
-- Integrated in the Premium window. No gifts are sent during initialization.
local DonationTransport = {}
function DonationTransport.canGift(item)
	if not item or not item:IsA("StringValue")then return false end
	-- Match the game's per-copy origin checks, not the BoolValue contents.
	-- Gifts and fortune-wheel copies remain blocked even with Value=false.
	return item:FindFirstChild("isFortune")==nil and item:FindFirstChild("isGift")==nil
end
function DonationTransport.countAll(folder,name)
	local total=0
	if folder then for _,item in ipairs(folder:GetChildren())do
		if item:IsA("StringValue")and item.Name==name then total+=1 end
	end end
	return total
end

function DonationTransport.count(folder, name)
	local count = 0
	if folder then
		for _, item in ipairs(folder:GetChildren()) do
			if item.Name == name and DonationTransport.canGift(item) then count += 1 end
		end
	end
	return count
end
function DonationTransport.find(folder, name)
	if folder then
		for _, item in ipairs(folder:GetChildren()) do
			if item.Name == name and DonationTransport.canGift(item) then return item end
		end
	end
end
function DonationTransport.validate(quantityText, intervalText, stock)
	local quantity, interval = tonumber(quantityText), tonumber(intervalText)
	local function finite(n) return n ~= nil and n == n and math.abs(n) < math.huge end
	if not finite(quantity) or quantity < 1 or quantity % 1 ~= 0 then
		return nil, "Informe uma quantidade inteira maior que zero."
	end
	if not finite(interval) or interval < 100 then
		return nil, "O intervalo mínimo é de 100 ms."
	end
	if quantity > stock then return nil, "Estoque insuficiente: " .. tostring(stock) .. " disponível(is)." end
	return {quantity = quantity, interval = interval / 1000}
end
function DonationTransport.transfer(context, target, name, isAlive)
	if context.pending then return false, "Aguarde a confirmação do envio anterior." end
	if not isAlive() or target.Parent ~= context.players then return false, "Destinatário indisponível." end
	local source = context.source()
	local destination = target:FindFirstChild("consumablesFolder")
	if not source or not destination then return false, "Inventário do destinatário indisponível." end
	local item = DonationTransport.find(source, name)
	if not item then return false, "O estoque deste item acabou." end
	local sourceBefore = DonationTransport.countAll(source, name)
	local targetBefore = DonationTransport.countAll(destination, name)
	local job = {finished = false, startedAt = context.clock()}
	context.pending = job
	context.spawn(function()
		job.ok, job.result = pcall(context.invoke, target, item)
		job.finishedAt = context.clock()
		job.finished = true
	end)
	local slowShown = false
	while isAlive() do
		local removed = item.Parent ~= source
			and DonationTransport.countAll(source, name) < sourceBefore
		local received = DonationTransport.countAll(destination, name) > targetBefore
		if job.finished then
			if removed and received then
				context.pending = nil
				return true, "Entrega confirmada nos dois inventários."
			end
			if not job.ok or job.result == false then
				context.pending = nil
				return false, "O jogo recusou o envio. Nenhum novo item foi enviado."
			end
			if context.clock() - job.finishedAt >= 8 then
				context.pending = nil
				return false, "Entrega sem confirmação completa. O lote foi interrompido."
			end
		elseif context.clock() - job.startedAt >= 8 and not slowShown then
			slowShown = true
			context.slow()
		end
		-- A pending invocation is never retried, even if slow or stopped.
		-- PARAR finishes this one operation and prevents the next gift.
		context.wait(0.05)
	end
	return false, "Envio interrompido. Verifique os inventários antes de iniciar outro lote."
end

local function MountDonationTab(parent, Core, Players, player, ReplicatedStorage, playClickSound)
	local C = {
		bg = Color3.fromRGB(9, 9, 11), panel = Color3.fromRGB(17, 17, 20),
		card = Color3.fromRGB(24, 23, 27), line = Color3.fromRGB(45, 36, 40),
		red = Color3.fromRGB(236, 64, 88), selected = Color3.fromRGB(49, 21, 28),
		white = Color3.fromRGB(244, 244, 248), gray = Color3.fromRGB(155, 150, 164),
		green = Color3.fromRGB(111, 219, 174), amber = Color3.fromRGB(237, 192, 112),
	}
	local ITEMS = {"Protein Egg", "Tropical Shake", "Spooky XP Elixir I", "Spooky XP Elixir II",
		"Spooky XP Elixir III", "Momentum Boost I", "Momentum Boost II", "Momentum Boost III"}
	local ICONS = {
		["Protein Egg"] = "rbxassetid://16842794611",
		["Tropical Shake"] = "rbxassetid://76488218649101",
		["Spooky XP Elixir I"] = "rbxassetid://91212119461951",
		["Spooky XP Elixir II"] = "rbxassetid://94214208347710",
		["Spooky XP Elixir III"] = "rbxassetid://92653164742542",
		["Momentum Boost I"] = "rbxassetid://95614756437428",
	}
	local mounted, busy, stopRequested = true, false, false
	local selectedPlayer, selectedItem = nil, nil
	local dirtyPlayers, dirtyItems = true, true
	local connections, playerRows, itemRows = {}, {}, {}
	local function new(class, props, owner)
		local object = Instance.new(class)
		object:SetAttribute("ArasakaDonationUI", true)
		for property, value in pairs(props or {}) do object[property] = value end
		-- Match the enchantment inventory heading in both panels.
		if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
			object.Font = Enum.Font.GothamBold
			object.TextSize = 15
		end
		object.Parent = owner
		return object
	end
	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end
	local function corner(object, radius) new("UICorner", {CornerRadius = UDim.new(0, radius or 5)}, object) end
	local function stroke(object, color) return new("UIStroke", {Color = color or C.line, Thickness = 1}, object) end
	local function label(owner, text, position, size, color, textSize)
		return new("TextLabel", {Position = position, Size = size, BackgroundTransparency = 1,
			Text = text, TextColor3 = color or C.white, TextSize = textSize or 11,
			Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd}, owner)
	end
	local function button(owner, text, position, size, color)
		local object = new("TextButton", {Position = position, Size = size, BackgroundColor3 = color or C.card,
			BorderSizePixel = 0, Text = text, TextColor3 = C.white, TextSize = 11,
			Font = Enum.Font.GothamBold, AutoButtonColor = true}, owner)
		corner(object)
		return object
	end
	local function inventory() return player:FindFirstChild("consumablesFolder") end
	local root = new("Frame", {Name = "ArasakaDonationRoot", Position = UDim2.fromOffset(12, 10),
		Size = UDim2.new(1, -24, 1, -38), BackgroundTransparency = 1}, parent)
	local columns = new("Frame", {Name = "GiftColumns", Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(1, 0, 1, -198), BackgroundTransparency = 1}, root)
	local recipients = new("Frame", {Name = "Recipients", Size = UDim2.new(0.34, -5, 1, 0),
		BackgroundColor3 = C.panel, BorderSizePixel = 0}, columns)
	local items = new("Frame", {Name = "Items", Position = UDim2.new(0.34, 5, 0, 0),
		Size = UDim2.new(0.66, -5, 1, 0), BackgroundColor3 = C.panel, BorderSizePixel = 0}, columns)
	corner(recipients); corner(items); stroke(recipients); stroke(items)
	local recipientCount = label(recipients, "01  DESTINATÁRIO", UDim2.fromOffset(10, 8), UDim2.new(1, -20, 0, 18), C.red, 10)
	label(items, "02  ITENS DISPONÍVEIS", UDim2.fromOffset(10, 8), UDim2.new(1, -20, 0, 18), C.red, 10)
	local function search(owner, placeholder)
		local box = new("TextBox", {Position = UDim2.fromOffset(10, 32), Size = UDim2.new(1, -20, 0, 28),
			BackgroundColor3 = C.bg, BorderSizePixel = 0, Text = "", PlaceholderText = placeholder,
			PlaceholderColor3 = C.gray, TextColor3 = C.white, Font = Enum.Font.Gotham,
			TextSize = 10, ClearTextOnFocus = false}, owner)
		corner(box)
		return box
	end
	local playerSearch, itemSearch = search(recipients, "Buscar jogador..."), search(items, "Buscar item...")
	local function list(owner)
		local scroll = new("ScrollingFrame", {Position = UDim2.fromOffset(8, 68), Size = UDim2.new(1, -16, 1, -76),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
			ScrollBarImageColor3 = C.red, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y}, owner)
		new("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, scroll)
		new("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 4),
			PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 5)}, scroll)
		return scroll
	end
	local playerList, itemList = list(recipients), list(items)
	local emptyPlayers = label(playerList, "Nenhum jogador encontrado.", UDim2.new(), UDim2.new(1, -8, 0, 38), C.gray, 10)
	emptyPlayers.TextWrapped = true
	emptyPlayers.TextTruncate = Enum.TextTruncate.None
	local emptyItems = label(itemList, "Nenhum item encontrado.", UDim2.new(), UDim2.new(1, -8, 0, 32), C.gray, 10)
	local footer = new("Frame", {Name = "GiftControls", Position = UDim2.new(0, 0, 1, -188),
		Size = UDim2.new(1, 0, 0, 188), BackgroundColor3 = C.panel, BorderSizePixel = 0}, root)
	corner(footer); stroke(footer)
	local selection = label(footer, "03  CONFIGURAR ENVIO", UDim2.fromOffset(12, 7), UDim2.new(1, -24, 0, 34), C.red, 10)
	selection.TextWrapped, selection.TextTruncate = true, Enum.TextTruncate.None
	local function field(title, x, default)
		label(footer, title, UDim2.fromOffset(x, 43), UDim2.fromOffset(94, 20), C.gray, 9)
		local input = new("TextBox", {Position = UDim2.fromOffset(x, 66), Size = UDim2.fromOffset(88, 30),
			BackgroundColor3 = C.bg, BorderSizePixel = 0, Text = tostring(default), TextColor3 = C.white,
			Font = Enum.Font.GothamBold, TextSize = 12, ClearTextOnFocus = false}, footer)
		corner(input)
		return input
	end
	local quantityBox, intervalBox = field("QUANTIDADE", 12, 1), field("PAUSA (ms)", 110, 100)
	local allButton = button(footer, "MÁX.", UDim2.fromOffset(206, 66), UDim2.fromOffset(48, 30))
	local sendButton = button(footer, "DOAR ITENS  →", UDim2.new(0.5, 0, 0, 58), UDim2.new(0.5, -88, 0, 38), C.red)
	local stopButton = button(footer, "PARAR", UDim2.new(1, -78, 0, 58), UDim2.fromOffset(66, 38), C.selected)
	local progress = label(footer, "0 / 0", UDim2.fromOffset(12, 105), UDim2.new(1, -24, 0, 16), C.gray, 10)
	local rail = new("Frame", {Position = UDim2.fromOffset(12, 126), Size = UDim2.new(1, -24, 0, 4),
		BackgroundColor3 = C.card, BorderSizePixel = 0}, footer)
	corner(rail, 2)
	local fill = new("Frame", {Name = "GiftProgress", Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = C.red, BorderSizePixel = 0}, rail)
	corner(fill, 2)
	local status = label(footer, "Selecione um destinatário e um item para começar.", UDim2.fromOffset(12, 136), UDim2.new(1, -24, 0, 42), C.gray, 10)
	status.TextWrapped, status.TextTruncate = true, Enum.TextTruncate.None
	local function setStatus(text, color)
		if mounted then status.Text = text; status.TextColor3 = color or C.gray end
	end
	local function setProgress(done, total)
		if not mounted then return end
		local ratio = total > 0 and math.clamp(done / total, 0, 1) or 0
		fill.Size = UDim2.new(ratio, 0, 1, 0)
		progress.Text = string.format("%d / %d ITENS ENTREGUES  //  %d%%", done, total, math.floor(ratio * 100))
	end
	local function paintSelection()
		selection.Text = string.format("03  %s  //  %s", selectedPlayer and ("@" .. selectedPlayer.Name) or "SEM DESTINATÁRIO", selectedItem or "SEM ITEM")
		for target, row in pairs(playerRows) do
			row.button.BackgroundColor3 = selectedPlayer == target and C.selected or C.card
			row.outline.Color = selectedPlayer == target and C.red or C.line
		end
		for name, row in pairs(itemRows) do
			row.button.BackgroundColor3 = selectedItem == name and C.selected or C.card
			row.outline.Color = selectedItem == name and C.red or C.line
		end
	end
	local function renderPlayers()
		local online = Players:GetPlayers()
		table.sort(online, function(a, b) return a.Name:lower() < b.Name:lower() end)
		local seen, visible = {}, 0
		local filter = playerSearch.Text:lower()
		for i, target in ipairs(online) do
			if target ~= player then
				seen[target] = true
				local row = playerRows[target]
				if not row then
					local control = button(playerList, "", UDim2.new(), UDim2.new(1, -2, 0, 60))
					control.Name = "GiftRecipient_" .. target.UserId
					local outline = stroke(control)
					local avatar = new("ImageLabel", {Position = UDim2.fromOffset(5, 7), Size = UDim2.fromOffset(38, 38),
						BackgroundColor3 = C.bg, Image = "rbxthumb://type=AvatarHeadShot&id=" .. target.UserId .. "&w=150&h=150"}, control)
					corner(avatar, 6)
					label(control, target.DisplayName, UDim2.fromOffset(49, 7), UDim2.new(1, -55, 0, 21), C.white, 10)
					label(control, "@" .. target.Name, UDim2.fromOffset(49, 32), UDim2.new(1, -55, 0, 21), C.gray, 9)
					local click = control.Activated:Connect(function()
						if busy then return end
						playClickSound(); selectedPlayer = target; paintSelection()
					end)
					row = {button = control, outline = outline, click = click}
					playerRows[target] = row
				end
				row.button.LayoutOrder = i
				local matches = target.Name:lower():find(filter, 1, true) ~= nil or target.DisplayName:lower():find(filter, 1, true) ~= nil
				row.button.Visible = matches
				if matches then visible += 1 end
			end
		end
		for target, row in pairs(playerRows) do
			if not seen[target] then row.click:Disconnect(); row.button:Destroy(); playerRows[target] = nil end
		end
		emptyPlayers.Visible = visible == 0
		recipientCount.Text = "01  DESTINATÁRIO / " .. tostring(math.max(0, #online - 1))
		paintSelection()
	end
	local function itemImage(name)
		local item = DonationTransport.find(inventory(), name)
		if item and type(item.Value) == "string" and item.Value:find("%d") then return item.Value end
		local backpack = player:FindFirstChild("Backpack")
		local tool = backpack and backpack:FindFirstChild(name)
		if tool and tool:IsA("Tool") and tool.TextureId ~= "" then return tool.TextureId end
		return ICONS[name] or ""
	end
	local function renderItems()
		local filter, visible = itemSearch.Text:lower(), 0
		for i, name in ipairs(ITEMS) do
			local row = itemRows[name]
			if not row then
				local control = button(itemList, "", UDim2.new(), UDim2.new(1, -2, 0, 79))
				control.Name = "GiftItem_" .. tostring(i)
				control.LayoutOrder = i
				local outline = stroke(control)
				local image = new("ImageLabel", {Position = UDim2.fromOffset(7, 7), Size = UDim2.fromOffset(52, 52),
					BackgroundColor3 = C.bg, ScaleType = Enum.ScaleType.Fit, Image = ""}, control)
				corner(image)
				local fallback = label(image, "✦", UDim2.new(), UDim2.fromScale(1, 1), C.red, 22)
				fallback.TextXAlignment = Enum.TextXAlignment.Center
				local title = label(control, name, UDim2.fromOffset(66, 7), UDim2.new(1, -124, 0, 38), C.white, 11)
				title.TextWrapped, title.TextTruncate = true, Enum.TextTruncate.None
				local count = label(control, "", UDim2.fromOffset(66, 52), UDim2.new(1, -76, 0, 20), C.gray, 9)
				local badge = label(control, "", UDim2.new(1, -60, 0, 11), UDim2.fromOffset(50, 22), C.gray, 10)
				badge.TextXAlignment = Enum.TextXAlignment.Right
				local click = control.Activated:Connect(function()
					if busy then return end
					playClickSound(); selectedItem = name; paintSelection()
				end)
				row = {button = control, outline = outline, image = image, fallback = fallback, count = count, badge = badge, click = click}
				itemRows[name] = row
			end
			local stock, image = DonationTransport.count(inventory(), name), itemImage(name)
			local blocked=DonationTransport.countAll(inventory(),name)-stock
			row.count.Text = stock > 0 and("DISPONÍVEL PARA DOAR"..(blocked>0 and(" // NÃO DOÁVEIS: "..blocked)or""))or(blocked>0 and "ITENS BLOQUEADOS // NÃO DOÁVEIS"or"SEM ESTOQUE")
			row.count.TextColor3 = stock > 0 and C.green or C.gray
			row.badge.Text = "×" .. tostring(stock)
			row.badge.TextColor3 = stock > 0 and C.white or C.gray
			if row.image.Image ~= image then row.image.Image = image end
			row.fallback.Visible = image == ""
			row.button.Visible = name:lower():find(filter, 1, true) ~= nil
			if row.button.Visible then visible += 1 end
		end
		emptyItems.Visible = visible == 0
		paintSelection()
	end
	local function setBusy(value)
		busy = value
		if not mounted then return end
		sendButton.Text = value and "ENVIANDO..." or "DOAR ITENS  →"
		sendButton.BackgroundColor3 = value and C.selected or C.red
		for _, input in ipairs({playerSearch, itemSearch, quantityBox, intervalBox}) do input.TextEditable = not value end
		allButton.Active = not value
		dirtyItems = true
	end
	local context = {
		players = Players, source = inventory, clock = os.clock, spawn = task.spawn, wait = task.wait,
		slow = function() setStatus("O jogo está demorando a responder. Aguardando o envio atual...", C.amber) end,
		invoke = function(target, item)
			local events = ReplicatedStorage:FindFirstChild("rEvents")
			local remote = events and events:FindFirstChild("giftRemote")
			if not remote or not remote:IsA("RemoteFunction") then error("giftRemote indisponível") end
			return remote:InvokeServer("giftRequest", target, item)
		end,
	}
	local function startDonation()
		if busy then return end
		if context.pending then
			if context.pending.finished then context.pending = nil
			else setStatus("Aguarde o jogo responder ao envio anterior.", C.amber); return end
		end
		local target, name = selectedPlayer, selectedItem
		if not target or target == player or target.Parent ~= Players then setStatus("Selecione um jogador online.", C.red); return end
		if not name then setStatus("Selecione o item que deseja doar.", C.red); return end
		local settings, reason = DonationTransport.validate(quantityBox.Text, intervalBox.Text, DonationTransport.count(inventory(), name))
		if not settings then setStatus(reason, C.red); return end
		stopRequested = false
		setBusy(true); setProgress(0, settings.quantity)
		local started = Core:StartWorker("UI.Donations.Send", function(isAlive)
			local done, failure = 0, nil
			local function alive() return mounted and Core:IsAlive() and isAlive() end
			local ok, err = pcall(function()
				for _ = 1, settings.quantity do
					if not alive() or stopRequested then break end
					if target.Parent ~= Players then failure = "O destinatário saiu da partida."; break end
					setStatus(string.format("Enviando %d/%d: %s para @%s", done + 1, settings.quantity, name, target.Name), C.amber)
					local delivered, message = DonationTransport.transfer(context, target, name, alive)
					dirtyItems = true
					if not delivered then failure = message; break end
					done += 1
					setProgress(done, settings.quantity)
					if done < settings.quantity then
						local deadline = os.clock() + settings.interval
						while alive() and not stopRequested and os.clock() < deadline do task.wait(0.05) end
					end
				end
			end)
			if not ok then failure = "Falha ao enviar o lote. Confira o inventário antes de continuar."; warn("[ARASAKA][DOAR]", err) end
			setBusy(false)
			if not mounted then return end
			if done == settings.quantity then setStatus(string.format("Concluído: %dx %s entregues para @%s.", done, name, target.Name), C.green)
			elseif stopRequested then setStatus(string.format("Lote parado: %d/%d entrega(s) confirmada(s).", done, settings.quantity), C.amber)
			else setStatus(failure or "Lote interrompido.", C.red) end
		end)
		if not started then setBusy(false); setStatus("O painel está encerrando. Reabra o script para doar.", C.red) end
	end
	connect(sendButton.Activated, function() playClickSound(); startDonation() end)
	connect(stopButton.Activated, function()
		playClickSound()
		if busy then stopRequested = true; setStatus("Parada solicitada. Finalizando apenas o envio atual...", C.amber)
		else setStatus("Nenhuma doação em andamento.") end
	end)
	connect(allButton.Activated, function()
		if not busy and selectedItem then quantityBox.Text = tostring(DonationTransport.count(inventory(), selectedItem)) end
	end)
	connect(playerSearch:GetPropertyChangedSignal("Text"), function() dirtyPlayers = true end)
	connect(itemSearch:GetPropertyChangedSignal("Text"), function() dirtyItems = true end)
	connect(Players.PlayerAdded, function() dirtyPlayers = true end)
	connect(Players.PlayerRemoving, function(target)
		if selectedPlayer == target then
			selectedPlayer = nil
			if busy then stopRequested = true end
			setStatus("O destinatário saiu da partida.", C.amber)
		end
		dirtyPlayers = true
	end)
	local boundInventory, inventoryConnections = nil, {}
	local itemConnections={}
	local function unwatchItem(item)
		local list=itemConnections[item]
		if list then for _,c in ipairs(list)do c:Disconnect()end;itemConnections[item]=nil end
	end
	local function clearItemWatches()
		for item in pairs(itemConnections)do unwatchItem(item)end
	end
	local function watchItem(item)
		if not item:IsA("StringValue")or itemConnections[item]then return end
		local function changed()dirtyItems=true end
		itemConnections[item]={
			item.ChildAdded:Connect(changed),item.ChildRemoved:Connect(changed),
			item:GetPropertyChangedSignal("Name"):Connect(changed),
		}
	end
	local function bindInventory()
		local folder = inventory()
		if folder == boundInventory then return end
		for _, connection in ipairs(inventoryConnections) do connection:Disconnect() end
		inventoryConnections = {};clearItemWatches()
		boundInventory = folder
		if folder then
			for _,item in ipairs(folder:GetChildren())do watchItem(item)end
			table.insert(inventoryConnections,folder.ChildAdded:Connect(function(item)watchItem(item);dirtyItems=true end))
			table.insert(inventoryConnections,folder.ChildRemoved:Connect(function(item)unwatchItem(item);dirtyItems=true end))
		end
		dirtyItems = true
	end
	local stopped = false
	local function cleanup()
		if stopped then return end
		stopped, mounted, stopRequested = true, false, true
		Core:StopWorker("UI.Donations.Refresh")
		Core:StopWorker("UI.Donations.Send")
		for _, connection in ipairs(connections) do connection:Disconnect() end
		for _, connection in ipairs(inventoryConnections) do connection:Disconnect() end
		clearItemWatches()
		for _, row in pairs(playerRows) do row.click:Disconnect() end
		for _, row in pairs(itemRows) do row.click:Disconnect() end
	end
	Core:AddCleanup("Donations", cleanup)
	connect(root.Destroying, cleanup)
	bindInventory(); renderPlayers(); renderItems(); setProgress(0, 0)
	dirtyPlayers, dirtyItems = false, false
	Core:StartWorker("UI.Donations.Refresh", function(isAlive)
		while mounted and isAlive() do
			bindInventory()
			if parent.Visible then
				if dirtyPlayers then dirtyPlayers = false; renderPlayers() end
				if dirtyItems then dirtyItems = false; renderItems() end
			end
			task.wait(0.15)
		end
	end)
	return {root = root, cleanup = cleanup}
end

		MountDonationTab(tabDoar, Core, Players, player, ReplicatedStorage, playClickSound)
	end)()
	local tabOutros = CriarAba("Configurações", "CONFIGURAÇÕES")
	local ArasakaOptionSizing = {
		Root = contentArea,
		Mode = UserInputService.TouchEnabled and 2 or 1,
		Originals = setmetatable({}, {__mode = "k"}),
		Connected = false,
	}
	function ArasakaOptionSizing:Apply(obj)
		if not obj or not obj.Parent or not obj:IsDescendantOf(self.Root) then return end
		if obj:FindFirstAncestor("ArasakaSharedChat")then return end
		if obj:GetAttribute("ArasakaDonationUI") == true then return end
		if not (obj:IsA("TextButton") or obj:IsA("TextLabel") or obj:IsA("TextBox")) then return end
		local original = self.Originals[obj]
		if not original then
			original = { textSize = obj.TextSize, size = obj.Size, wrapped = obj.TextWrapped }
			self.Originals[obj] = original
		end
		local mode = self.Mode
		if mode == 1 then
			if obj.TextSize ~= original.textSize then obj.TextSize = original.textSize end
			if obj.Size ~= original.size then obj.Size = original.size end
			if obj.TextWrapped ~= original.wrapped then obj.TextWrapped = original.wrapped end
			return
		end
		local factor = mode == 2 and 1.48 or 1.75
		local minFont = mode == 2 and 16 or 19
		local targetFont = math.max(original.textSize, math.clamp(math.floor(original.textSize * factor + 0.5), minFont, 28))
		local baseHeight = original.size.Y.Offset
		local parent = obj.Parent
		local inVerticalList = parent:IsA("ScrollingFrame")
			and parent:FindFirstChildOfClass("UIListLayout") ~= nil
			and original.size.Y.Scale == 0
			and baseHeight >= 24 and baseHeight <= 66
		if inVerticalList and (obj:IsA("TextButton") or obj:IsA("TextBox")) then
			local minHeight = mode == 2 and 52 or 62
			local height = math.min(98, math.max(minHeight, math.floor(baseHeight * factor + 0.5)))
			obj.Size = UDim2.new(original.size.X.Scale, original.size.X.Offset, 0, height)
			obj.TextWrapped = true
		else
			obj.Size = original.size
			obj.TextWrapped = original.wrapped
			if original.size.Y.Scale == 0 and baseHeight > 0 then
				targetFont = math.min(targetFont, math.max(original.textSize, baseHeight - 4))
			end
		end
		if obj.TextScaled then
			return
		end
		if obj.TextSize ~= targetFont then obj.TextSize = targetFont end
	end
	function ArasakaOptionSizing:SetMode(mode)
		self.Mode = math.clamp(tonumber(mode) or 1, 1, 3)
		for _, obj in ipairs(self.Root:GetDescendants()) do
			self:Apply(obj)
		end
	end
	function ArasakaOptionSizing:Start()
		if self.Connected then return end
		self.Connected = true
		Core:TrackConnection("UI", self.Root.DescendantAdded:Connect(function(obj)
			if obj:IsA("TextButton") or obj:IsA("TextLabel") or obj:IsA("TextBox") then
				task.defer(function()
					if obj.Parent and ArasakaOptionSizing.Connected then
						ArasakaOptionSizing:Apply(obj)
					end
				end)
			end
		end))
		self:SetMode(self.Mode)
	end
	local tabChat = CriarAba("Chat", "CHAT")
	CriarAba("Calculadora", "CALCULADORA")
	tabIcons["Créditos"]="❤️"
	;(function()
		local creditsTab=CriarAba("Créditos","CRÉDITOS")
		local tab=Instance.new("ScrollingFrame",creditsTab)
		tab.Name="CreditsScroll";tab.Position=UDim2.fromOffset(0,8);tab.Size=UDim2.new(1,0,1,-16)
		tab.BackgroundTransparency=1;tab.BorderSizePixel=0;tab.CanvasSize=UDim2.fromOffset(0,400)
		tab.ScrollBarThickness=4;tab.ScrollingDirection=Enum.ScrollingDirection.Y
		tab.Active=true;tab.ScrollingEnabled=true
		local function text(value,y,height,size)
			local label=Instance.new("TextLabel",tab)
			label.Position=UDim2.fromOffset(20,y);label.Size=UDim2.new(1,-40,0,height)
			label.BackgroundTransparency=1;label.Text=value;label.TextColor3=Color3.fromRGB(238,238,242)
			label.Font=Enum.Font.GothamBold;label.TextSize=size;label.TextWrapped=true
			return label
		end
		local logo=Instance.new("ImageLabel",tab);logo.Size=UDim2.fromOffset(70,70)
		logo.Position=UDim2.new(.5,-35,0,24);logo.BackgroundTransparency=1
		logo.Image="rbxassetid://132397224962668";logo.ScaleType=Enum.ScaleType.Fit
		text("ARASAKA",106,32,22)
		text("Obrigado por fazer parte da nossa comunidade.",148,44,16)
		local invite="https://discord.gg/ZQtQBT7HVc"
		local link=Instance.new("TextBox",tab);link.Position=UDim2.new(0,20,0,208)
		link.Size=UDim2.new(1,-40,0,44);link.Text=invite;link.ClearTextOnFocus=false
		link.TextEditable=false;link.Font=Enum.Font.Gotham;link.TextSize=15
		link.TextColor3=Color3.fromRGB(215,215,225);link.BackgroundColor3=Color3.fromRGB(23,23,28);link.BorderSizePixel=0
		Instance.new("UICorner",link).CornerRadius=UDim.new(0,10)
		local copy=Instance.new("TextButton",tab);copy.Position=UDim2.new(0,20,0,268)
		copy.Size=UDim2.new(1,-40,0,46);copy.Text="COPIAR LINK DO DISCORD"
		copy.Font=Enum.Font.GothamBold;copy.TextSize=15;copy.TextColor3=Color3.new(1,1,1)
		copy.BackgroundColor3=Color3.fromRGB(185,32,53);copy.BorderSizePixel=0
		Instance.new("UICorner",copy).CornerRadius=UDim.new(0,10)
		local status=text("Entre no servidor para novidades e suporte.",326,54,14)
		Core:TrackConnection("UI",copy.Activated:Connect(function()
			playClickSound()
			local clipboard=setclipboard or toclipboard
			local ok=type(clipboard)=="function" and pcall(clipboard,invite)
			status.Text=ok and "Link copiado! Cole no Discord ou navegador." or "Cópia automática indisponível. Selecione o link acima para copiar."
		end))
	end)()

	tabIcons["Ranking"] = "🏆"
	CriarAba("Ranking", "RANKING")
	;(function()
local function MountRanking(tab,Core,player,edition)
 local ENDPOINT="https://arasaka-ranking.maxnascimentosz01.workers.dev"
 local Http=game:GetService("HttpService")
 local Players=game:GetService("Players")
 local UserService=game:GetService("UserService")
 local touch=game:GetService("UserInputService").TouchEnabled
 local env=(getgenv and getgenv())or _G
 if env.ArasakaRanking then pcall(env.ArasakaRanking.Stop)end
 local alive=true;local controller={};env.ArasakaRanking=controller
 local session=env.ArasakaRankingSession
 if not session or session.userId~=player.UserId then session={userId=player.UserId,id=Http:GenerateGUID(false),seq=0};env.ArasakaRankingSession=session end
 local connections={};local function connect(signal,fn)local c=signal:Connect(fn);table.insert(connections,c);return c end
 local function make(kind,props,parent)local o=Instance.new(kind);for k,v in pairs(props)do o[k]=v end;o.Parent=parent;return o end
 local red=Color3.fromRGB(236,62,85)
 local function label(text,pos,size,font,parent)
  return make("TextLabel",{Text=text,Position=pos,Size=size,TextSize=font or 14,Font=Enum.Font.GothamBold,TextColor3=Color3.fromRGB(235,235,240),BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true,RichText=false},parent or tab)
 end
 label("RANKING // COMUNIDADE ARASAKA",UDim2.fromOffset(12,7),UDim2.new(1,-24,0,28),16).TextColor3=red
 label("Recordes registrados • inativos saem após 72h",UDim2.fromOffset(12,37),UDim2.new(1,-24,0,24),12)
 local status=label("Conectando ao ranking...",UDim2.fromOffset(12,66),UDim2.new(1,-24,0,35),12)
 local nav=make("ScrollingFrame",{Name="RankingCategories",Position=UDim2.fromOffset(12,108),Size=UDim2.new(1,-24,0,45),BackgroundTransparency=1,BorderSizePixel=0,ScrollingDirection=Enum.ScrollingDirection.X,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.Never,ScrollBarThickness=touch and 5 or 3,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),Active=true},tab)
 make("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},nav)
 local list=make("ScrollingFrame",{Name="RankingPlayers",Position=UDim2.fromOffset(12,161),Size=UDim2.new(1,-24,1,-199),BackgroundTransparency=1,BorderSizePixel=0,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=true,ElasticBehavior=Enum.ElasticBehavior.Never,ScrollBarThickness=touch and 7 or 4,ScrollBarImageColor3=red,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Active=true},tab)
 make("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},list)
 make("UIPadding",{PaddingBottom=UDim.new(0,12)},list)
 local footer=label("Lendo valores da conta; tempo conta enquanto o Arasaka funciona.",UDim2.new(0,12,1,-33),UDim2.new(1,-24,0,28),11)
 local selected="rebirths";local data;local buttons={};local reportText="Aguardando primeiro envio"
 local profiles,profileLabels={},{}
 local function displayName(entry)
  local id=tonumber(entry.userId)
  local online=id and Players:GetPlayerByUserId(id)
  if online then return online.DisplayName end
  local cached=profiles[id]
  return cached and cached.name or "Carregando nome..."
 end
 local function loadProfiles(entries)
  local ids,seenIds={},{}
  for _,entry in ipairs(entries)do
   local id=tonumber(entry.userId)
   if id and not seenIds[id] and not Players:GetPlayerByUserId(id)
	and(not profiles[id]or profiles[id].expires<=os.clock())then
	seenIds[id]=true;table.insert(ids,id);profiles[id]={name="Jogador",expires=os.clock()+60}
   end
  end
  if #ids==0 then return end
  task.spawn(function()
   local ok,infos=pcall(function()return UserService:GetUserInfosByUserIdsAsync(ids)end)
   if not alive then return end
   if ok and type(infos)=="table"then for _,info in ipairs(infos)do
	if type(info.DisplayName)=="string"and info.DisplayName~=""then
	 profiles[info.Id]={name=info.DisplayName,expires=os.clock()+900}
	 local nameLabel=profileLabels[info.Id]
	 if nameLabel and nameLabel.Parent then nameLabel.Text=info.DisplayName;ArasakaVerified.Decorate(nameLabel,info.Id,info.DisplayName)end
	end
   end end
   -- The cache covers at most the current five top-25 lists plus short-lived leftovers.
   local count=0;for id,cached in pairs(profiles)do
	if cached.expires<=os.clock()then profiles[id]=nil else count+=1 end
   end
   if count>256 then for id in pairs(profiles)do if not profileLabels[id]then profiles[id]=nil;count-=1;if count<=256 then break end end end end
  end)
 end
 local categories={{"rebirths","Renascimentos"},{"strength","Força"},{"brawls","Brawls"},{"kills","Kills"},{"usage","Tempo de uso"}}
 local function short(value)
  local s=tostring(value or"0"):gsub("^0+(%d)","%1")
  if #s<=3 then return s end
  local group=math.floor((#s-1)/3);local head=#s-group*3
  local suffix=({"K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"})[group]or("e"..group*3)
  return s:sub(1,head).."."..s:sub(head+1,head+2)..suffix
 end
 local function render()
  if not alive then return end
  local previousPosition=list.CanvasPosition
  profileLabels={}
  for key,b in pairs(buttons)do b.BackgroundColor3=key==selected and Color3.fromRGB(110,23,39)or Color3.fromRGB(26,26,32)end
  for _,o in ipairs(list:GetChildren())do if o:IsA("GuiObject")then o:Destroy()end end
  local entries={}
  for _,entry in ipairs(data and data.rankings and data.rankings[selected]or{})do
   if tostring(entry.userId)~="5781163322"then entries[#entries+1]=entry end
  end
  if #entries==0 then
   local empty=label(data and"Nenhum registro nesta categoria ainda."or"Aguardando a classificação...",UDim2.new(),UDim2.new(1,-8,0,80),14,list);empty.LayoutOrder=1
  end
  for i,entry in ipairs(entries)do
   local row=make("Frame",{Name="RankingPlayerRow",LayoutOrder=i,Size=UDim2.new(1,-8,0,60),BackgroundColor3=Color3.fromRGB(23,23,29),BorderSizePixel=0},list)
   make("UICorner",{CornerRadius=UDim.new(0,6)},row)
   local rank=label("#"..i,UDim2.fromOffset(9,12),UDim2.fromOffset(46,36),15,row)
   rank.Name="RankingPosition";rank.AutoLocalize=false;rank:SetAttribute("ArasakaNoTranslate",true)
   rank.TextWrapped=false;rank.TextScaled=true
   local rankLimit=make("UITextSizeConstraint",{MinTextSize=10,MaxTextSize=15},rank)
   row:SetAttribute("RankingPosition",i)
   rank.TextColor3=i<=3 and Color3.fromRGB(245,195,85)or Color3.fromRGB(165,165,180)
   local id=tonumber(entry.userId)
   local avatar=make("ImageLabel",{Name="PlayerAvatar",Image=id and("rbxthumb://type=AvatarHeadShot&id="..tostring(id).."&w=150&h=150")or"",Position=UDim2.fromOffset(60,9),Size=UDim2.fromOffset(42,42),BackgroundColor3=Color3.fromRGB(37,37,44),BorderSizePixel=0,ScaleType=Enum.ScaleType.Crop,Active=false},row)
   make("UICorner",{CornerRadius=UDim.new(1,0)},avatar)
   local name=label(displayName(entry),UDim2.fromOffset(113,8),UDim2.new(.70,-113,0,44),14,row)
   name.Name="PlayerDisplayName";name:SetAttribute("ArasakaNoTranslate",true);name.TextWrapped=false;name.TextTruncate=Enum.TextTruncate.AtEnd
   ArasakaVerified.Decorate(name,id,displayName(entry))
   if id then profileLabels[id]=name end
   if tostring(entry.userId)==tostring(player.UserId)then name.TextColor3=red end
   local value=selected=="usage"and string.format("%dh %02dm",math.floor((tonumber(entry.value)or 0)/3600),math.floor((tonumber(entry.value)or 0)%3600/60))or short(entry.value)
   local score=label(value,UDim2.new(.70,0,0,12),UDim2.new(.30,-12,0,36),14,row);score.TextXAlignment=Enum.TextXAlignment.Right
  end
  loadProfiles(entries)
  task.defer(function()if alive and list.Parent then list.CanvasPosition=previousPosition end end)
 end
 for i,cat in ipairs(categories)do
  local key=cat[1];local b=make("TextButton",{LayoutOrder=i,Size=UDim2.fromOffset(116,37),Text=cat[2],TextSize=13,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(26,26,32),BorderSizePixel=0},nav)
  make("UICorner",{CornerRadius=UDim.new(0,5)},b);buttons[key]=b
  connect(b.Activated,function()selected=key;list.CanvasPosition=Vector2.zero;render()end)
 end
 local paths={rebirths="Rebirths",strength="Strength",brawls="Brawls",kills="Kills"}
 local peaks={}
 local rankingData
 local function sample()
  if player.UserId==5781163322 then return false end
  if not rankingData then
   local ok,data=pcall(function()
	local rs=game:GetService("ReplicatedStorage")
	local packages=rs:FindFirstChild("packages")
	local module=packages and packages:FindFirstChild("ReplicatorClient")
	return module and require(module).get("Data")
   end)
   if ok then rankingData=data end
  end
  if not rankingData then return false end
  local found=false
  for key,path in pairs(paths)do
   -- Read the native replicated profile, never leaderstats, labels or GUI text.
   local ok,value=pcall(function()return rankingData:TryIndex({path})end)
   if ok and type(value)=="number"and value==value and value>=0 and value<math.huge then
	local digits=string.format("%.0f",math.floor(value))
	local previous=peaks[key]
	if not previous or #digits>#previous or(#digits==#previous and digits>previous)then peaks[key]=digits end
	found=true
   end
  end
  return found
 end
 local function sendRequest(path,body)
  local fn=request or http_request or(syn and syn.request)
  if type(fn)~="function"then return nil,"Executor sem suporte HTTP"end
  local ok,response=pcall(fn,{Url=ENDPOINT..path,Method=body and"POST"or"GET",Headers={['Content-Type']='application/json'},Body=body and Http:JSONEncode(body)or nil})
  if ok and response and response.StatusCode==403 then
   local valid,body=pcall(Http.JSONDecode,Http,response.Body or "")
   if valid and type(body)=="table"and body.blocked==true then controller.Blocked=true;return nil,"Conta impedida de participar do ranking."end
  end
  if not ok or not response or response.StatusCode~=200 or type(response.Body)~="string"or #response.Body>250000 then return nil,"Ranking temporariamente indisponível"end
  local decoded,result=pcall(Http.JSONDecode,Http,response.Body)
  if not decoded or type(result)~="table"or result.ok~=true then return nil,"Resposta indisponível"end
  return result
 end
 function controller.Stop()
  if not alive then return end;alive=false
  Core:StopWorker("Ranking.Report");Core:StopWorker("Ranking.View")
  for _,c in ipairs(connections)do c:Disconnect()end
  if env.ArasakaRanking==controller then env.ArasakaRanking=nil end
 end
 Core:AddCleanup("Ranking",controller.Stop)
 connect(tab.Destroying,controller.Stop)
 render()
 Core:StartWorker("Ranking.Report",function(isAlive)
  if player.UserId==5781163322 then reportText="Conta impedida de participar do ranking.";return end
  local nextSample,nextSend,failures=0,0,0;local pending
  while isAlive()and alive do
   local now=os.clock()
   if now>=nextSample then sample();nextSample=now+60 end
   if now>=nextSend then
	if not pending and next(peaks)then
	 session.seq+=1;local metrics={};for k,v in pairs(peaks)do metrics[k]=v end
	 pending={userId=tostring(player.UserId),username=player.Name,edition=edition,sessionId=session.id,sequence=session.seq,metrics=metrics}
	end
	if pending then
	 local result,err=sendRequest("/v1/report",pending)
	 if not alive then break end
	 if controller.Blocked then reportText=err;break end
	 if result then
	  failures=0;pending=nil
	  local seconds=math.clamp(tonumber(result.nextReportIn)or 300,1,3600)
	  nextSend=os.clock()+seconds
	  reportText=result.deferred and"Aguardando próximo envio"or("Dados enviados // intervalo "..math.ceil(seconds/60).." min")
	 else
	  failures=math.min(failures+1,4);nextSend=os.clock()+math.min(300,30*2^(failures-1));reportText=err
	 end
	else nextSend=os.clock()+10;reportText="Aguardando os status carregarem"end
   end
   task.wait(2)
  end
 end)
 Core:StartWorker("Ranking.View",function(isAlive)
  local nextRead=0
  while isAlive()and alive do
   if tab.Visible and os.clock()>=nextRead then
	nextRead=os.clock()+60
	local result,err=sendRequest("/v1/rankings")
	if not alive then break end
	if result then
	 local changed=not data or data.generatedAt~=result.generatedAt
	 data=result;if changed then render()end
	else status.Text=err end
   end
   if tab.Visible then
	local updated=data and tonumber(data.generatedAt)or 0
	status.Text=reportText.."\n"..(updated>0 and("Ranking atualizado às "..os.date("%H:%M",updated))or"Primeira classificação em preparação")
   end
   task.wait(2)
  end
 end)
 return controller
end

MountRanking(abas["Ranking"].container,Core,player,"Gratis")
end)()

	abas["Início"].container.Visible = true
	abas["Início"].btn.BackgroundColor3 = Color3.fromRGB(45, 15, 18)
	abas["Início"].btn.TextColor3 = Color3.fromRGB(245, 245, 245)
	abas["Início"].title.TextColor3 = Color3.fromRGB(245, 245, 245)
	abas["Início"].line.Visible = true
	-- Resolve touch from the global input event, even when it begins on a card/label.
	;(function()
		local scrollers=setmetatable({},{__mode="k"})
		local active,start,origin,drag,nativeEnabled
		local function owned(object)
			local gui=object:FindFirstAncestorOfClass("ScreenGui")
			return gui and gui.Name:sub(1,7)=="Arasaka"
		end
		local function shown(object)
			local p=object
			while p and p~=targetGui do
				if p:IsA("GuiObject")and not p.Visible then return false end
				if p:IsA("ScreenGui")and not p.Enabled then return false end
				p=p.Parent
			end
			return p==targetGui
		end
		local function overflow(object)
			local size,window=object.AbsoluteCanvasSize,object.AbsoluteWindowSize
			local direction=object.ScrollingDirection
			return ((direction==Enum.ScrollingDirection.Y or direction==Enum.ScrollingDirection.XY)and size.Y>window.Y+1)
				or((direction==Enum.ScrollingDirection.X or direction==Enum.ScrollingDirection.XY)and size.X>window.X+1)
		end
		local function nearest(object)
			while object and object~=targetGui do
				if scrollers[object]and object.ScrollingEnabled and shown(object)and overflow(object)then return object end
				object=object.Parent
			end
		end
		local function resolve(position)
			local ok,hits=pcall(function()return targetGui:GetGuiObjectsAtPosition(position.X,position.Y)end)
			if ok and type(hits)=="table"and #hits>0 then
				-- The front-most GUI also prevents dragging a list behind a modal.
				if not owned(hits[1])then return nil end
				return nearest(hits[1])
			end
			-- Geometry fallback for executors that cannot query GUI hit testing.
			local best,bestDepth,bestOrder=nil,-1,-math.huge
			for object in pairs(scrollers)do
				if object.Parent and object.ScrollingEnabled and shown(object)and overflow(object)then
					local p,size=object.AbsolutePosition,object.AbsoluteWindowSize
					if position.X>=p.X and position.X<=p.X+size.X and position.Y>=p.Y and position.Y<=p.Y+size.Y then
						local ancestor,depth,inside=object.Parent,0,true
						while ancestor and ancestor~=targetGui do
							depth+=1
							if ancestor:IsA("GuiObject")and ancestor.ClipsDescendants then
								local q,z=ancestor.AbsolutePosition,ancestor.AbsoluteSize
								if position.X<q.X or position.X>q.X+z.X or position.Y<q.Y or position.Y>q.Y+z.Y then inside=false;break end
							end
							ancestor=ancestor.Parent
						end
						local gui=object:FindFirstAncestorOfClass("ScreenGui");local order=gui and gui.DisplayOrder or 0
						if inside and(order>bestOrder or(order==bestOrder and depth>bestDepth))then best,bestDepth,bestOrder=object,depth,order end
					end
				end
			end
			return best
		end
		local function finish(input)
			if input and input~=drag then return end
			if active and active.Parent and nativeEnabled~=nil then active.ScrollingEnabled=nativeEnabled end
			active,start,origin,drag,nativeEnabled=nil,nil,nil,nil,nil
		end
		local function begin(input)
			if input.UserInputType~=Enum.UserInputType.Touch or drag then return end
			local object=resolve(input.Position)
			if not object then return end
			active,start,origin,drag=object,input.Position,object.CanvasPosition,input
		end
		local function move(input)
			if input~=drag or not active or not active.Parent then return end
			if not shown(active)then finish();return end
			local delta=input.Position-start
			if nativeEnabled==nil then
				if delta.Magnitude<6 then return end
				nativeEnabled=active.ScrollingEnabled;active.ScrollingEnabled=false
			end
			local direction=active.ScrollingDirection
			local horizontal=direction==Enum.ScrollingDirection.X or direction==Enum.ScrollingDirection.XY
			local vertical=direction==Enum.ScrollingDirection.Y or direction==Enum.ScrollingDirection.XY
			active.CanvasPosition=Vector2.new(
				horizontal and math.clamp(origin.X-delta.X,0,math.max(0,active.AbsoluteCanvasSize.X-active.AbsoluteWindowSize.X))or origin.X,
				vertical and math.clamp(origin.Y-delta.Y,0,math.max(0,active.AbsoluteCanvasSize.Y-active.AbsoluteWindowSize.Y))or origin.Y)
		end
		local function bind(object)
			if not object:IsA("ScrollingFrame")or scrollers[object]or not owned(object)then return end
			if object:GetAttribute("ArasakaNativeScroll") then return end
			scrollers[object]=true
			object.Active=true;object.ScrollingEnabled=true
			object.ElasticBehavior=Enum.ElasticBehavior.Never
			if UserInputService.TouchEnabled then object.ScrollBarThickness=math.max(6,object.ScrollBarThickness)end
		end
		for _,object in ipairs(targetGui:GetDescendants())do bind(object)end
		Core:TrackConnection("UI.Scroll",targetGui.DescendantAdded:Connect(function(object)
			if object:IsA("ScrollingFrame")then task.defer(function()if object.Parent then bind(object)end end)end
		end))
		Core:TrackConnection("UI.Scroll",UserInputService.InputBegan:Connect(begin))
		Core:TrackConnection("UI.Scroll",UserInputService.InputChanged:Connect(move))
		Core:TrackConnection("UI.Scroll",UserInputService.TouchMoved:Connect(move))
		Core:TrackConnection("UI.Scroll",UserInputService.InputEnded:Connect(finish))
		Core:TrackConnection("UI.Scroll",UserInputService.WindowFocusReleased:Connect(function()finish()end))
		Core.TouchScrollController={Begin=begin,Move=move,Finish=finish,Resolve=resolve}
		Core:AddCleanup("UI.Scroll",function()finish();Core.TouchScrollController=nil end)
	end)()


	Core:TrackConnection("UI", UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if not gameProcessed and input.KeyCode == Enum.KeyCode.F1 and screenGui.Parent then
			screenGui.Enabled = not screenGui.Enabled
		end
	end))
	function Calculator:Init()
		local tab = abas["Calculadora"] and abas["Calculadora"].container
		if not tab then return end
		local scroll = Instance.new("ScrollingFrame", tab)
		scroll.Name="CalculatorScroll"
		scroll.Active=true;scroll.ScrollingEnabled=true
		scroll.ScrollingDirection=Enum.ScrollingDirection.Y
		scroll.ElasticBehavior=Enum.ElasticBehavior.Never
		scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
		scroll.ClipsDescendants=true
		scroll.Size = UDim2.new(1, -20, 1, -10)
		scroll.Position = UDim2.new(0, 10, 0, 5)
		scroll.BackgroundTransparency = 1
		scroll.BorderSizePixel = 0
		scroll.ScrollBarThickness = UserInputService.TouchEnabled and 7 or 4
		scroll.ScrollBarImageColor3 = Color3.fromRGB(110, 20, 20)
		scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		local bottom=Instance.new("UIPadding",scroll)
		bottom.PaddingBottom=UDim.new(0,24)
		local layout = Instance.new("UIListLayout", scroll)
		layout.Padding = UDim.new(0, 7)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 24)
		end)
		local header = Instance.new("TextLabel", scroll)
		header.LayoutOrder = 1
		header.Size = UDim2.new(1, -6, 0, 42)
		header.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		header.BorderSizePixel = 0
		header.Text = "  📊 CALCULADORA // STATUS E GANHOS DO TREINO"
		header.TextColor3 = Color3.fromRGB(244, 247, 252)
		header.Font = Enum.Font.GothamBlack
		header.TextSize = 12
		header.TextXAlignment = Enum.TextXAlignment.Left
		Instance.new("UICorner", header).CornerRadius = UDim.new(0, 4)
		local hs = Instance.new("UIStroke", header)
		hs.Color = Color3.fromRGB(55, 55, 55)
		local info = Instance.new("TextLabel", scroll)
		info.LayoutOrder = 2
		info.Size = UDim2.new(1, -6, 0, 46)
		info.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
		info.BorderSizePixel = 0
		info.Text = "AGUARDANDO PRIMEIRO GANHO"
		info.TextColor3 = Color3.fromRGB(232, 232, 232)
		info.Font = Enum.Font.GothamMedium
		info.TextSize = 13
		info.TextXAlignment = Enum.TextXAlignment.Left
		info.TextWrapped = true
		local infoPadding = Instance.new("UIPadding", info)
		infoPadding.PaddingLeft = UDim.new(0, 12)
		infoPadding.PaddingRight = UDim.new(0, 10)
		Instance.new("UICorner", info).CornerRadius = UDim.new(0, 4)
		local function rawStat(a, b)
			return Utils.ReadStat(player, a, b)
		end
		local function nice(n)
			return Utils.FormatNumber(n, 2)
		end
		local function makeCard(title, order)
			local card = Instance.new("Frame", scroll)
			card.LayoutOrder = order
			card.Size = UDim2.new(1, -6, 0, 110)
			card.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
			card.BorderSizePixel = 0
			Instance.new("UICorner", card).CornerRadius = UDim.new(0, 4)
			local stroke = Instance.new("UIStroke", card)
			stroke.Color = Color3.fromRGB(42, 42, 42)
			stroke.Thickness = 1
			local line = Instance.new("Frame", card)
			line.Size = UDim2.new(0, 3, 1, 0)
			line.BackgroundColor3 = Color3.fromRGB(190, 30, 30)
			line.BorderSizePixel = 0
			local name = Instance.new("TextLabel", card)
			name.Size = UDim2.new(1, -24, 0, 25)
			name.Position = UDim2.new(0, 14, 0, 7)
			name.BackgroundTransparency = 1
			name.Text = title
			name.TextColor3 = Color3.fromRGB(244, 247, 252)
			name.Font = Enum.Font.GothamBold
			name.TextSize = 14
			name.TextXAlignment = Enum.TextXAlignment.Left
			local values = Instance.new("TextLabel", card)
			values.Size = UDim2.new(1, -28, 0, 72)
			values.Position = UDim2.new(0, 14, 0, 31)
			values.BackgroundTransparency = 1
			values.Text = "AGUARDANDO AMOSTRA DE TREINO..."
			values.TextColor3 = Color3.fromRGB(195, 204, 218)
			values.Font = Enum.Font.GothamBold
			values.TextSize = 13
			values.TextXAlignment = Enum.TextXAlignment.Left
			values.TextWrapped = true
			values.TextYAlignment = Enum.TextYAlignment.Top
			return values
		end
		local labels = {
			Forca = makeCard("💪 FORÇA", 3),
			Dura = makeCard("🛡️ DURABILIDADE", 4),
			Agil = makeCard("⚡ AGILIDADE", 5),
			Rebirths = makeCard("🔄 RENASCIMENTOS", 6)
		}
		-- Calculadora de treino: média dos ganhos positivos pelo tempo medido.
		local samplers = {
			{read = function() return rawStat("Muscle", "Strength") end, label = labels.Forca},
			{read = function() return rawStat("Durability") end, label = labels.Dura},
			{read = function() return rawStat("Agility", "Speed") end, label = labels.Agil},
			{read = function() return rawStat("Rebirths", "Rebirth") end, label = labels.Rebirths}
		}
		local state = {enabled = true, elapsed = 0, started = false, last = os.clock(), nextAverage = 10}
		local function control(text, order)
			local button = Instance.new("TextButton", scroll)
			button.LayoutOrder = order
			button.Size = UDim2.new(1, -6, 0, 44)
			button.BackgroundColor3 = Color3.fromRGB(85, 18, 24)
			button.TextColor3 = Color3.fromRGB(245, 245, 245)
			button.Font = Enum.Font.GothamBold
			button.TextSize = 13
			button.Text = text
			Instance.new("UICorner", button).CornerRadius = UDim.new(0, 4)
			return button
		end
		local pauseButton = control("PAUSAR MEDIÇÃO", 7)
		local resetButton = control("ZERAR CÁLCULOS", 8)
		local function render()
			for _, sample in ipairs(samplers) do
				local rate = sample.rate or 0
				sample.label.Text = string.format(
					"ATUAL %s  |  GANHO +%s\n%s/s  |  %s/min  |  %s/h\n%s/dia  |  %s/semana",
					nice(sample.current), nice(sample.gain), nice(rate), nice(rate * 60),
					nice(rate * 3600), nice(rate * 86400), nice(rate * 604800))
				if sample.rate == nil then
					sample.label.Text = string.format("ATUAL %s  |  GANHO +%s\nMÉDIA: AGUARDANDO AMOSTRA DE TREINO", nice(sample.current), nice(sample.gain))
				end
			end
			info.Text = (not state.enabled and "PAUSADO" or (state.started and "MEDINDO" or "AGUARDANDO PRIMEIRO GANHO"))
				.. string.format(" // TEMPO %02dh %02dm %02ds // MÉDIA DA SESSÃO", math.floor(state.elapsed / 3600), math.floor(state.elapsed / 60) % 60, math.floor(state.elapsed) % 60)
		end
		local function reset()
			state.elapsed, state.started, state.last, state.nextAverage = 0, false, os.clock(), 10
			for _, sample in ipairs(samplers) do
				sample.current = sample.read()
				sample.previous, sample.gain, sample.rate = sample.current, 0, nil
			end
			render()
		end
		local function poll()
			local now = os.clock()
			local dt = math.max(0, now - state.last)
			state.last = now
			for _, sample in ipairs(samplers) do
				local current = sample.read()
				local delta = current - sample.previous
				sample.previous, sample.current = current, current
				if state.enabled and delta > 0 then
					sample.gain += delta
					state.started = true
				end
			end
			if state.enabled and state.started then
				-- Inclui o intervalo da primeira amostra para evitar divisão por zero.
				state.elapsed += dt
			end
			if state.enabled and state.elapsed >= state.nextAverage then
				for _, sample in ipairs(samplers) do
					sample.rate = sample.gain / state.elapsed
				end
				state.nextAverage = state.elapsed + 10
			end
			if tab.Visible then render()end
		end
		reset()
		Core:TrackConnection("UI", pauseButton.Activated:Connect(function()
			poll()
			state.enabled = not state.enabled
			state.last = os.clock()
			pauseButton.Text = state.enabled and "PAUSAR MEDIÇÃO" or "CONTINUAR MEDIÇÃO"
			render()
		end))
		Core:TrackConnection("UI", resetButton.Activated:Connect(reset))
		Core:StartWorker("UI.Calculator", function(isAlive)
			while isAlive() and tab.Parent do
				local ok, err = pcall(poll)
				if not ok then info.Text = "DADOS INDISPONÍVEIS: " .. tostring(err) end
				task.wait(0.25)
			end
		end)
	end
	Core:RegisterModule("Calculator", Calculator)
	local calcOk, calcErr = Core:StartModule("Calculator")
	if not calcOk then warn("[ARASAKA][MODULE:Calculator] Falha:", calcErr) end
	Chat.Initialized = false
	Chat.Loading = false
	function Chat:Init()
		if self.Initialized or self.Loading then
			return
		end
		self.Loading = true
		Utils.PerfBegin("CHAT_LAZY_INIT")
		local ok, err = pcall(function()
			Chat:Build(tabChat, playClickSound)
		end)
		Utils.PerfEnd("CHAT_LAZY_INIT")
		self.Loading = false
		if ok then
			self.Initialized = true
			 
		else
			warn("[ARASAKA][MODULE:Chat] Falha:", err)
		end
	end
	if Core then
		Core:RegisterModule("Chat", Chat)
	end
	local function EnsureChatLoaded()
		if Chat.Initialized or Chat.Loading then
			return
		end
		if Core then
			local okChat, errChat = Core:StartModule("Chat")
			if not okChat then
				warn("[ARASAKA][MODULE:Chat] Falha ao iniciar:", errChat)
			end
		else
			Chat:Init()
		end
	end
	local chatVisibilityConnection
	chatVisibilityConnection = tabChat:GetPropertyChangedSignal("Visible"):Connect(function()
		if tabChat.Visible then
			EnsureChatLoaded()
			if chatVisibilityConnection then
				chatVisibilityConnection:Disconnect()
				chatVisibilityConnection = nil
			end
		end
	end)
	if Core then
		Core:TrackConnection("ChatLoader", chatVisibilityConnection)
	end
	function Chat:Stop()
		Core:StopWorker("Chat.ConnectionGuard")
		Core:CleanupOwner("ChatLoader")
		Core:CleanupOwner("Chat")
		if self.Socket then
			pcall(function()
				if self.Socket.Close then self.Socket:Close() end
			end)
			self.Socket = nil
		end
		self.Loading = false
		self.Initialized = false
	end
	task.defer(EnsureChatLoaded)
	local introTop = Instance.new("Frame", tabInicio)
	introTop.Size = UDim2.new(1, -20, 0, 70)
	introTop.Position = UDim2.new(0, 10, 0, 8)
	introTop.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	introTop.BorderSizePixel = 0
	Instance.new("UICorner", introTop).CornerRadius = UDim.new(0, 4)
	local introStroke = Instance.new("UIStroke", introTop)
	introStroke.Color = Color3.fromRGB(42, 42, 42)
	local introAccent = Instance.new("Frame", introTop)
	introAccent.Size = UDim2.new(0, 3, 1, 0)
	introAccent.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
	introAccent.BorderSizePixel = 0
	local introLabel = Instance.new("TextLabel", introTop)
	introLabel.Size = UDim2.new(1, -32, 0, 25)
	introLabel.Position = UDim2.new(0, 17, 0, 11)
	introLabel.BackgroundTransparency = 1
	introLabel.Text = "BEM-VINDO DE VOLTA // @" .. player.Name
	introLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
	introLabel.Font = Enum.Font.GothamBlack
	introLabel.TextSize = 15
	introLabel.TextXAlignment = Enum.TextXAlignment.Left
	local introSub = Instance.new("TextLabel", introTop)
	introSub.Size = UDim2.new(1, -32, 0, 16)
	introSub.Position = UDim2.new(0, 17, 0, 39)
	introSub.BackgroundTransparency = 1
	introSub.Text = "REDE ARASAKA // STATUS DO CLIENTE: ONLINE"
	introSub.TextColor3 = Color3.fromRGB(145, 35, 35)
	introSub.Font = Enum.Font.Code
	introSub.TextSize = 12
	introSub.TextXAlignment = Enum.TextXAlignment.Left
	local sessionBadge = Instance.new("TextLabel", introTop)
	sessionBadge.Size = UDim2.new(0, 190, 0, 28)
	sessionBadge.Position = UDim2.new(1, -205, 0.5, -14)
	sessionBadge.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
	sessionBadge.BorderSizePixel = 0
	sessionBadge.Text = "●  " .. Core.Version
	sessionBadge.TextColor3 = Color3.fromRGB(230, 170, 70)
	sessionBadge.Font = Enum.Font.Code
	sessionBadge.TextSize = 11
	sessionBadge.TextWrapped = true
	Instance.new("UICorner", sessionBadge).CornerRadius = UDim.new(0, 3)
	local statsGrid = Instance.new("Frame", tabInicio)
	statsGrid.Size = UDim2.new(1, -20, 0, 205)
	statsGrid.Position = UDim2.new(0, 10, 0, 88)
	statsGrid.BackgroundTransparency = 1
	local grid = Instance.new("UIGridLayout", statsGrid)
	grid.CellSize = UDim2.new(0.5, -6, 0, 96)
	grid.CellPadding = UDim2.new(0, 8, 0, 8)
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	local function CriarStatCard(titulo, icone, order)
		local card = Instance.new("Frame", statsGrid)
		card.LayoutOrder = order
		card.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		card.BorderSizePixel = 0
		Instance.new("UICorner", card).CornerRadius = UDim.new(0, 4)
		local stroke = Instance.new("UIStroke", card)
		stroke.Color = Color3.fromRGB(35, 35, 35)
		local accent = Instance.new("Frame", card)
		accent.Size = UDim2.new(0, 2, 0, 52)
		accent.Position = UDim2.new(0, 0, 0.5, -26)
		accent.BackgroundColor3 = Color3.fromRGB(150, 28, 28)
		accent.BorderSizePixel = 0
		local icon = Instance.new("TextLabel", card)
		icon.Size = UDim2.new(0, 30, 0, 30)
		icon.Position = UDim2.new(0, 12, 0, 13)
		icon.BackgroundColor3 = Color3.fromRGB(22, 10, 10)
		icon.BorderSizePixel = 0
		icon.Text = icone
		icon.TextSize = 15
		Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 3)
		local title = Instance.new("TextLabel", card)
		title.Size = UDim2.new(1, -56, 0, 16)
		title.Position = UDim2.new(0, 50, 0, 14)
		title.BackgroundTransparency = 1
		title.Text = string.upper(titulo)
		title.TextColor3 = Color3.fromRGB(105, 105, 105)
		title.Font = Enum.Font.Code
		title.TextSize = 12
		title.TextXAlignment = Enum.TextXAlignment.Left
		local value = Instance.new("TextLabel", card)
		value.Size = UDim2.new(1, -56, 0, 27)
		value.Position = UDim2.new(0, 50, 0, 32)
		value.BackgroundTransparency = 1
		value.Text = "CARREGANDO..."
		value.TextColor3 = Color3.fromRGB(244, 247, 252)
		value.Font = Enum.Font.GothamBold
		value.TextSize = 16
		value.TextXAlignment = Enum.TextXAlignment.Left
		value.RichText = true
		return value
	end
	local lblForca = CriarStatCard("Forca", "💪", 1)
	local lblDura = CriarStatCard("Durabilidade", "🛡", 2)
	local lblAgil = CriarStatCard("Agilidade", "⚡", 3)
	local lblRebirths = CriarStatCard("Rebirths", "🔄️", 4)
	local sessionPanel = Instance.new("Frame", tabInicio)
	sessionPanel.Size = UDim2.new(1, -20, 0, 67)
	sessionPanel.Position = UDim2.new(0, 10, 0, 304)
	sessionPanel.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
	sessionPanel.BorderSizePixel = 0
	Instance.new("UICorner", sessionPanel).CornerRadius = UDim.new(0, 4)
	local sessionStroke = Instance.new("UIStroke", sessionPanel)
	sessionStroke.Color = Color3.fromRGB(35, 35, 35)
	local playIcon = Instance.new("TextLabel", sessionPanel)
	playIcon.Size = UDim2.new(0, 35, 0, 35)
	playIcon.Position = UDim2.new(0, 12, 0.5, -17)
	playIcon.BackgroundColor3 = Color3.fromRGB(22, 10, 10)
	playIcon.BorderSizePixel = 0
	playIcon.Text = "◷"
	playIcon.TextColor3 = Color3.fromRGB(236, 64, 88)
	playIcon.TextSize = 17
	Instance.new("UICorner", playIcon).CornerRadius = UDim.new(0, 3)
	local playTitle = Instance.new("TextLabel", sessionPanel)
	playTitle.Size = UDim2.new(0.5, 0, 0, 15)
	playTitle.Position = UDim2.new(0, 58, 0, 12)
	playTitle.BackgroundTransparency = 1
	playTitle.Text = "TEMPO DE SESSAO"
	playTitle.TextColor3 = Color3.fromRGB(105, 105, 105)
	playTitle.Font = Enum.Font.Code
	playTitle.TextSize = 8
	playTitle.TextXAlignment = Enum.TextXAlignment.Left
	local lblPlaytime = Instance.new("TextLabel", sessionPanel)
	lblPlaytime.Size = UDim2.new(0.6, 0, 0, 24)
	lblPlaytime.Position = UDim2.new(0, 58, 0, 29)
	lblPlaytime.BackgroundTransparency = 1
	lblPlaytime.Text = "00h 00m 00s"
	lblPlaytime.TextColor3 = Color3.fromRGB(244, 247, 252)
	lblPlaytime.Font = Enum.Font.GothamBold
	lblPlaytime.TextSize = 13
	lblPlaytime.TextXAlignment = Enum.TextXAlignment.Left
	local sessionCode = Instance.new("TextLabel", sessionPanel)
	sessionCode.Size = UDim2.new(0, 190, 0, 18)
	sessionCode.Position = UDim2.new(1, -202, 0.5, -9)
	sessionCode.BackgroundTransparency = 1
	sessionCode.Text = "SYS://ARASAKA/CLIENTE\nID://" .. tostring(player.UserId)
	sessionCode.TextColor3 = Color3.fromRGB(70, 70, 70)
	sessionCode.Font = Enum.Font.Code
	sessionCode.TextSize = 7
	sessionCode.TextXAlignment = Enum.TextXAlignment.Right
	local initialStats = { Forca = nil, Dura = nil, Agil = nil, Rebirths = nil }
	local function getRawStat(nome1, nome2)
		return Utils.ReadStat(player, nome1, nome2)
	end
	initialStats.Forca = getRawStat("Muscle", "Strength")
	initialStats.Dura = getRawStat("Durability")
	initialStats.Agil = getRawStat("Agility", "Speed")
	initialStats.Rebirths = getRawStat("Rebirths", "Rebirth")
	Core:StartWorker("UI.DashboardStats", function(isAlive)
		while isAlive() do
			if abas["Início"] and abas["Início"].container.Visible then
				pcall(function()
					local curForca = getRawStat("Muscle", "Strength")
					local curDura = getRawStat("Durability")
					local curAgil = getRawStat("Agility", "Speed")
					local curRebirths = getRawStat("Rebirths", "Rebirth")
					local gainForca = curForca - (initialStats.Forca or curForca)
					local gainDura = curDura - (initialStats.Dura or curDura)
					local gainAgil = curAgil - (initialStats.Agil or curAgil)
					local gainRebirths = curRebirths - (initialStats.Rebirths or curRebirths)
					lblForca.Text = string.format("%s <font color='#50ff50'>(+%s)</font>", FormatNumber(curForca), FormatNumber(gainForca))
					lblDura.Text = string.format("%s <font color='#50ff50'>(+%s)</font>", FormatNumber(curDura), FormatNumber(gainDura))
					lblAgil.Text = string.format("%s <font color='#50ff50'>(+%s)</font>", FormatNumber(curAgil), FormatNumber(gainAgil))
					lblRebirths.Text = string.format("%s <font color='#50ff50'>(+%s)</font>", FormatNumber(curRebirths), FormatNumber(gainRebirths))
					local elapsed = os.time() - startTime
					local hours = math.floor(elapsed / 3600)
					local mins = math.floor((elapsed % 3600) / 60)
					local secs = elapsed % 60
					lblPlaytime.Text = string.format("%02dh %02dm %02ds", hours, mins, secs)
				end)
			end
			task.wait(1)
		end
	end)
	local FarmResumeContext = {
		Saved = false,
		FarmName = nil,
		CFrame = nil,
		ToolName = nil,
		Prompt = nil,
		SavedAt = 0,
	}
	local BossDamageHudState = {
		AutoBossEnabled = false,
		BossAlive = false,
	}
	local PauseFarmsForQuest = function() end
	local ResumeFarmsAfterQuest = function() end
	local RestoreFarmContext = function() return false end
	local CaptureBossReturnContext = function() return false end
	local FarmQuestPaused = false
	local BossPriorityNow = function() return false end
	local BossAutoEnabled = function() return false end
	function Farms:Init()
(function()
	local recent,previous={},{}
	local function stats(p)
		local ls=p:FindFirstChild("leaderstats");local result={}
		for _,key in ipairs({"Strength","Durability","Agility"})do
			local v=(ls and ls:FindFirstChild(key))or p:FindFirstChild(key)
			if key=="Strength"and not v then v=ls and ls:FindFirstChild("Muscle")end
			if v then result[key]=tonumber(v.Value)end
		end
		return result
	end
	Core:StartWorker("Farms.TrainingReturnObserve",function(alive)
		while alive()do
			local current=stats(player)
			for key,value in pairs(current)do if previous[key]and value>previous[key]then recent[key]=os.clock()end end
			previous=current;task.wait(.25)
		end
	end)
	local function mounted(c,h)
		return h.SeatPart~=nil or c:GetAttribute("MachineStandingMount")==true or c:GetAttribute("MachineScaleFrozen")==true
	end
	local function nearestSeat(position)
		local folder=workspace:FindFirstChild("machinesFolder");local best,distance=nil,30
		if folder then for _,m in ipairs(folder:GetChildren())do
			local seat=m:FindFirstChild("interactSeat",true)
			if seat and seat:IsA("Seat")then
				local d=(seat.Position-position).Magnitude
				local vertical=math.abs(seat.Position.Y-position.Y)
				if vertical<=100 then
					local horizontal=(Vector3.new(seat.Position.X,position.Y,seat.Position.Z)-position).Magnitude
					d=math.min(d,horizontal+vertical*.1)
				end
				if m:IsA("Model")then d=math.min(d,(m:GetPivot().Position-position).Magnitude)end
				if d<distance then best,distance=seat,d end
			end
		end end
		return best
	end
	function Core:CaptureTrainingReturn(p)
		Core:StopWorker("Farms.TrainingReturnVerify")
		local c=p.Character;local h=c and c:FindFirstChildOfClass("Humanoid");local r=c and c:FindFirstChild("HumanoidRootPart")
		if not r or not h or h.Health<=0 then return nil end
		local tool=c:FindFirstChildOfClass("Tool");local belt=p:FindFirstChild("treadmillInUse");local machine=p:FindFirstChild("machineInUse")
		local snapshot={Saved=true,CFrame=r.CFrame,Tool=tool,ToolName=tool and tool.Name or nil,Kind="Local",GainingKeys={},SavedAt=os.clock()}
		for key,at in pairs(recent)do if os.clock()-at<5 then snapshot.GainingKeys[key]=true end end
		if belt and belt.Value and belt.Value.Parent then snapshot.Kind="Esteira";snapshot.Belt=belt.Value
		elseif mounted(c,h)or(machine and machine.Value and machine.Value.Parent)then snapshot.Kind="Máquina";snapshot.Seat=(machine and machine.Value)or h.SeatPart or nearestSeat(r.Position)
		elseif tool and tool.Name:lower()~="punch"then snapshot.Kind="Ferramenta"end
		snapshot.Expected=next(snapshot.GainingKeys)~=nil
		return snapshot
	end
	function Core:RestoreTrainingReturn(p,saved,abort)
		if self.MasteryRunning and not self.MasteryReturning and not self.QuestFarmPaused and not self.QuestAgilityTrainingPaused
			and not self.BossFarmPaused and not self.HarvestActionBusy then return false end
		if not saved or not saved.Saved or not saved.CFrame then return false end
		local function cancelled()return abort and abort()end
		local function waitUntil(check,seconds)
			local finish=os.clock()+seconds
			repeat if cancelled()then return false end;if check()then return true end;task.wait(.1)until os.clock()>=finish
			return not cancelled()and check()
		end
		local c,h,r
		if not waitUntil(function()
			c=p.Character;h=c and c:FindFirstChildOfClass("Humanoid");r=c and c:FindFirstChild("HumanoidRootPart")
			return r and h and h.Health>0
		end,12)then return false end
		if cancelled()then return false end
		local activeBelt=p:FindFirstChild("treadmillInUse")
		if activeBelt and activeBelt.Value and not(saved.Kind=="Esteira"and activeBelt.Value==saved.Belt)then
			h.Sit=false;h.Jump=true;h:ChangeState(Enum.HumanoidStateType.Jumping)
			h:UnequipTools()
			r.Anchored=false;h.PlatformStand=false
			-- Leaving the contact area lets the game's treadmill controller release it.
			r.CFrame=r.CFrame+Vector3.new(10,12,0)
			r.AssemblyLinearVelocity=Vector3.zero;r.AssemblyAngularVelocity=Vector3.zero
			if not waitUntil(function()return not activeBelt.Parent or activeBelt.Value==nil end,3)then return false end
		end
		-- Leave a quest's machine before moving. Never teleport a mounted root.
		if mounted(c,h)and(r.Position-saved.CFrame.Position).Magnitude>12 then
			h.Jump=true;h.Sit=false;h:ChangeState(Enum.HumanoidStateType.Jumping)
			if not waitUntil(function()return not mounted(c,h)end,2)then return false end
		end
		r.Anchored=false;h.PlatformStand=false
		r.CFrame=saved.CFrame;r.AssemblyLinearVelocity=Vector3.zero;r.AssemblyAngularVelocity=Vector3.zero
		if saved.Kind=="Ferramenta"then
			local backpack=p:FindFirstChild("Backpack")
			local tool=saved.Tool
			if not tool or not tool.Parent then tool=c:FindFirstChild(saved.ToolName)or(backpack and backpack:FindFirstChild(saved.ToolName))end
			if not tool or not tool:IsA("Tool")then return false end
			if tool.Parent~=c then h:EquipTool(tool)end
			if saved.Expected then pcall(function()tool:Activate()end)end
			if tool.Parent~=c then return false end
		elseif saved.Kind=="Máquina"then
			local seat=saved.Seat
			if not seat or not seat.Parent then return false end
			if not mounted(c,h)then
				-- The client gates machine interaction after leaving/changing
				-- activities. Let that gate settle before issuing a new E.
				local canInteractAt=os.clock()+4
				if not waitUntil(function()return mounted(c,h)or os.clock()>=canInteractAt end,4.2)then return false end
				-- E is sent only while unmounted, at the exact saved machine.
				-- The game's client owns useMachine and its animation/state.
				local vim=game:GetService("VirtualInputManager")
				for _=1,2 do
					if cancelled()then return false end
					if mounted(c,h)then break end
					if(r.Position-saved.CFrame.Position).Magnitude>15 then return false end
					vim:SendKeyEvent(true,Enum.KeyCode.E,false,game);task.wait(.08)
					vim:SendKeyEvent(false,Enum.KeyCode.E,false,game)
					if waitUntil(function()return mounted(c,h)end,2.5)then break end
				end
			end
			if not mounted(c,h)then return false end
		elseif saved.Kind=="Esteira"then
			if not saved.Belt or not saved.Belt.Parent then return false end
			-- Belt contact handles this activity. E could mount a different machine.
			if not waitUntil(function()
				local belt=p:FindFirstChild("treadmillInUse");return belt and belt.Value==saved.Belt
			end,3)then return false end
		end
		self.LastTrainingReturn=saved
		return not cancelled()and(r.Position-saved.CFrame.Position).Magnitude<=15
	end
	function Core:VerifyTrainingReturn(p,abort,report)
		local saved=self.LastTrainingReturn;if not saved then return end
		self.LastTrainingReturn=nil
		if not saved.Expected and saved.Kind=="Local"then if report then report("Local anterior restaurado.")end;return end
		self:StartWorker("Farms.TrainingReturnVerify",function(alive)
			local before=stats(p);local gains=0;local finish=os.clock()+8
			while alive()and(not abort or not abort())and os.clock()<finish do
				task.wait(.3)
				local current=stats(p);local increased=false
				for key,value in pairs(current)do
					if(next(saved.GainingKeys)==nil or saved.GainingKeys[key])and before[key]and value>before[key]then increased=true end
				end
				if increased then gains+=1 end;before=current
				if gains>=2 then if report then report("Treino retomado // ganhos de status confirmados.")end;return end
			end
			if alive()and(not abort or not abort())and report then report("Local restaurado; ganhos de treino ainda não confirmados.")end
		end)
	end
end)()

		Utils.PerfBegin("FARMS_UI")
		local MAX_EQUIPPED_PETS = 13 
	local function CriarFarmScroll(parentTab)
		local scroll = Instance.new("ScrollingFrame", parentTab)
		scroll.Size = UDim2.new(1, -20, 1, -10)
		scroll.Position = UDim2.new(0, 10, 0, 5)
		scroll.BackgroundTransparency = 1
		scroll.BorderSizePixel = 0
		scroll.ScrollBarThickness = 4
		scroll.ScrollBarImageColor3 = Color3.fromRGB(110, 20, 20)
		scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
		local layout = Instance.new("UIListLayout", scroll)
		layout.Padding = UDim.new(0, 6)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
		end)
		return scroll
	end
	local farmForcaScroll = CriarFarmScroll(tabFarmForca)
	local farmRebirthScroll = CriarFarmScroll(tabFarmRebirth)
	local farmBossScroll = CriarFarmScroll(tabFarmBoss)
	local farmScrolls = {
		farmForcaScroll,
		farmRebirthScroll,
		farmBossScroll,
	}
	local function CriarBotaoFarmScroll(parent, texto, order)
		local btn = Utils.CreateTextButton(parent, {
			LayoutOrder = order,
			Size = UDim2.new(1, -6, 0, 32),
			BackgroundColor3 = Color3.fromRGB(14, 14, 14),
			BorderSizePixel = 0,
			Text = texto .. ": OFF 🔴",
			TextColor3 = Color3.fromRGB(205, 205, 205),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			CornerRadius = UDim.new(0, 2),
		})
		local stroke = Instance.new("UIStroke", btn)
		stroke.Color = Color3.fromRGB(42, 42, 42)
		stroke.Thickness = 1
		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(35, 10, 10)}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.12), {Color = Color3.fromRGB(215, 50, 50)}):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(14, 14, 14)}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.12), {Color = Color3.fromRGB(42, 42, 42)}):Play()
		end)
		return btn
	end
	local autoFarmActive, autoRepsActive, autoUnifiedFarmActive, travarLocalActive = false, false, false, false
	local bossEventMode = "Normal"
	local bossRuntimeEpoch = 0
	local function getActiveBossChestPrompt()
		local chest=workspace:FindFirstChild("BossChest")
		local prompt=chest and chest:FindFirstChildWhichIsA("ProximityPrompt",true)
		if prompt and prompt.Enabled then return prompt end
	end
	local BossSelection = {
		Boss1 = true, 
		Boss2 = true, 
		Boss3 = true, 
		Boss4 = true, 
		Boss5 = true, 
		Admin = true, 
	}
	local function isBossAllowedBySelection(bossName)
		if bossName == "Boss6" then
			return true 
		elseif bossName == "BossAdmin" or bossName == "BossRainbow" then
			return BossSelection.Admin == true
		end
		return BossSelection[bossName] == true
	end
	local overlordRebirthActive = false
	local farmOpActive = false
	local mainStrengthOpActive = false
	local farmOpControlledCycle = true
	local customRebirthActive = false
	local targetRebirthValue = 0
	local targetRebirthActive = false
	local targetRebirthButton
	local startTargetRebirthWorker
	local startCustomRebirthWorker
	local startAutoRepsWorker
	local startUnifiedFarmWorker
	local startOverlordWorker
	local startFarmOp
	local startMainStrengthOp
	local refreshTrainingWatchdog = function() end
	local function CriarSeparadorFarm(parent, texto, order)
		local sep = Instance.new("TextLabel", parent)
		sep.LayoutOrder = order
		sep.Size = UDim2.new(1, -6, 0, 24)
		sep.BackgroundTransparency = 1
		sep.Text = texto
		sep.TextColor3 = Color3.fromRGB(236, 64, 88)
		sep.Font = Enum.Font.GothamBold
		sep.TextSize = 12
		sep.TextXAlignment = Enum.TextXAlignment.Left
		return sep
	end
	local lockedCFrame, lockConnection, noclipConnection = nil, nil, nil
	local currentOffsetY = 45
	local customFarmingSlots = {}
	local customRebirthSlots = {}
	local saveFileName = "ArasakaHub_PetsConfig_" .. player.UserId .. ".json"
	local function SalvarConfiguracaoPets()
		if writefile then
			pcall(function()
				local data = {
					farming = customFarmingSlots,
					rebirth = customRebirthSlots
				}
				writefile(saveFileName, HttpService:JSONEncode(data))
			end)
		end
	end
	local function ArasakaVisualCatalog(onSelect)
		local plr = game:GetService("Players").LocalPlayer
		local pg = (gethui and gethui()) or plr:WaitForChild("PlayerGui")
		local previous = pg:FindFirstChild("ArasakaVisualCatalogPremium")
		if previous then previous:Destroy() end
		local screen = Instance.new("ScreenGui")
		screen.AutoLocalize = false
		screen.Name = "ArasakaVisualCatalogPremium"
		screen.ResetOnSpawn = false
		screen.Parent = pg
		local frame = Instance.new("Frame",screen)
		frame.Size = UDim2.fromOffset(430,410)
		frame.Position = UDim2.new(.5,-215,.5,-205)
		frame.BackgroundColor3 = Color3.fromRGB(13,14,22)
		frame.BorderSizePixel=0
		frame.Active=true
		frame.Draggable=true
		Instance.new("UICorner",frame).CornerRadius=UDim.new(0,9)
		local stroke=Instance.new("UIStroke",frame)
		stroke.Color=Color3.fromRGB(152,30,50)
		local function label(parent,text,pos,size,txtsize)
			local t=Instance.new("TextLabel",parent)
			t.Position=pos t.Size=size t.BackgroundTransparency=1
			t.Text=text t.Font=Enum.Font.GothamBold t.TextSize=txtsize
			t.TextColor3=Color3.new(1,1,1)
			t.TextWrapped=true
			return t
		end
		local function btn(text,x,y,w,h)
			local b=Instance.new("TextButton",frame)
			b.Position=UDim2.fromOffset(x,y) b.Size=UDim2.fromOffset(w,h)
			b.BackgroundColor3=Color3.fromRGB(44,39,54)
			b.TextColor3=Color3.new(1,1,1) b.Text=text
			b.Font=Enum.Font.GothamBold b.TextSize=11
			Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
			return b
		end
		label(frame,"ARASAKA | CATÁLOGO VISUAL",UDim2.fromOffset(14,7),UDim2.fromOffset(340,29),13)
		btn("X",390,7,28,26).Activated:Connect(function() screen:Destroy() end)
		local petTab=btn("PETS",12,43,90,28)
		local auraTab=btn("AURAS",109,43,90,28)
		local search=Instance.new("TextBox",frame)
		search.Size=UDim2.fromOffset(405,30) search.Position=UDim2.fromOffset(12,77)
		search.BackgroundColor3=Color3.fromRGB(28,30,42)
		search.PlaceholderText="Pesquisar..." search.Text=""
		search.TextColor3=Color3.new(1,1,1) search.Font=Enum.Font.Gotham
		search.TextSize=12
		Instance.new("UICorner",search).CornerRadius=UDim.new(0,5)
		local holder=Instance.new("ScrollingFrame",frame)
		holder.Size=UDim2.fromOffset(405,241) holder.Position=UDim2.fromOffset(12,112)
		holder.ScrollBarThickness=4 holder.BackgroundTransparency=1
		holder.BorderSizePixel=0
		local layout=Instance.new("UIGridLayout",holder)
		layout.CellSize=UDim2.fromOffset(121,112)
		layout.CellPadding=UDim2.fromOffset(9,9)
		layout.SortOrder=Enum.SortOrder.LayoutOrder
		local footer=label(frame,"",UDim2.fromOffset(16,360),UDim2.fromOffset(398,30),11)
		local ranks={Basic=1,Advanced=2,Rare=3,Epic=4,Legendary=5,Unique=6}
		local colors={Basic=Color3.fromRGB(100,110,127),Advanced=Color3.fromRGB(44,171,92),Rare=Color3.fromRGB(38,123,231),Epic=Color3.fromRGB(148,71,211),Legendary=Color3.fromRGB(255,170,0),Unique=Color3.fromRGB(230,166,16)}
		local function asset(s)
			if type(s)=="string" and s:match("^rbxassetid://%d+$") then return s end
			return ""
		end
		local all={Pets={},Auras={}}
		local function scan()
			all={Pets={},Auras={}}
			for _,kind in ipairs({"Pets","Auras"}) do
				local root=plr:FindFirstChild(kind=="Pets" and "petsFolder" or "powerUpsFolder")
				local cache={}
				if root then
					for _,folder in ipairs(root:GetChildren()) do
						if folder:IsA("Folder") then
							for _,obj in ipairs(folder:GetChildren()) do
								local name=obj.Name
								local rank=ranks[name:match("^(%a+)")] and name:match("^(%a+)") or folder.Name
								if not ranks[rank] then rank="Unique" end
								local key=rank.."|"..name
								if not cache[key] then
									local texture=""
									local tint=Color3.new(1,1,1)
									if kind=="Pets" then
										if obj:IsA("StringValue") then texture=asset(obj.Value) end
									else
										local img=obj:FindFirstChild("image")
										if img then
											if img:IsA("StringValue") then texture=asset(img.Value)
											elseif img:IsA("ParticleEmitter") then texture=asset(img.Texture) tint=img.Color.Keypoints[1].Value end
										end
										if texture=="" then
											for _,child in ipairs(obj:GetChildren()) do
												if child:IsA("ParticleEmitter") then texture=asset(child.Texture) tint=child.Color.Keypoints[1].Value break end
											end
										end
										if obj:IsA("ParticleEmitter") then texture=asset(obj.Texture) tint=obj.Color.Keypoints[1].Value end
									end
									cache[key]=true
									table.insert(all[kind],{name=name,rank=rank,image=texture,tint=tint})
								end
							end
						end
					end
				end
				table.sort(all[kind],function(a,b)
					if ranks[a.rank]~=ranks[b.rank] then return ranks[a.rank]<ranks[b.rank] end
					return a.name:lower()<b.name:lower()
				end)
			end
		end
		local current="Pets"
		local page=1
		local function render()
			for _,child in ipairs(holder:GetChildren()) do if child~=layout then child:Destroy() end end
			local matches={}
			local q=search.Text:lower()
			for _,item in ipairs(all[current]) do
				if q=="" or item.name:lower():find(q,1,true) then table.insert(matches,item) end
			end
			local pages=math.max(1,math.ceil(#matches/6))
			page=math.clamp(page,1,pages)
			for i=(page-1)*6+1,math.min(page*6,#matches) do
				local item=matches[i]
				local card=Instance.new("TextButton",holder)
				card.Text="" card.BackgroundColor3=colors[item.rank] or colors.Unique
				card.BorderSizePixel=0
				Instance.new("UICorner",card).CornerRadius=UDim.new(0,6)
				local picture=Instance.new("ImageLabel",card)
				picture.BackgroundTransparency=1 picture.Size=UDim2.fromOffset(75,73)
				picture.Position=UDim2.new(.5,-37,0,4)
				picture.Image=item.image picture.ImageColor3=item.tint
				picture.ScaleType=Enum.ScaleType.Fit
				label(card,item.name,UDim2.fromOffset(3,78),UDim2.new(1,-6,0,29),10)
				card.Activated:Connect(function()
					if onSelect then onSelect(item.name) screen:Destroy() end
				end)
			end
			holder.CanvasSize=UDim2.fromOffset(0,math.ceil(math.min(6,#matches)/3)*121+10)
			footer.Text=string.format("%s: %d tipos | Página %d/%d",current,#matches,page,pages)
		end
		local back=btn("<",286,362,54,31)
		local next=btn(">",350,362,54,31)
		back.Activated:Connect(function() page=page-1 render() end)
		next.Activated:Connect(function() page=page+1 render() end)
		petTab.Activated:Connect(function() current="Pets" page=1 render() end)
		auraTab.Activated:Connect(function() current="Auras" page=1 render() end)
		search:GetPropertyChangedSignal("Text"):Connect(function() page=1 render() end)
		scan() render()
	end
	(getgenv and getgenv() or _G).ArasakaVisualCatalog = ArasakaVisualCatalog
	local function CarregarConfiguracaoPets()
		if readfile and isfile and isfile(saveFileName) then
			pcall(function()
				local raw = readfile(saveFileName)
				local data = HttpService:JSONDecode(raw)
				if data then
					if data.farming then customFarmingSlots = data.farming end
					if data.rebirth then customRebirthSlots = data.rebirth end
				end
			end)
		end
	end
	CarregarConfiguracaoPets()
	Core:StartWorker("Farms.ConfigAutosave", function(isAlive)
		while isAlive() do
			task.wait(60)
			if isAlive() then SalvarConfiguracaoPets() end
		end
	end)
	local function GetUserPetsCounts()
		local petsFolder = player:FindFirstChild("petsFolder")
		local petCounts = {}
		if petsFolder then
			for _, folder in ipairs(petsFolder:GetChildren()) do
				if folder:IsA("Folder") then
					for _, pet in ipairs(folder:GetChildren()) do
						local pName = pet.Name
						petCounts[pName] = (petCounts[pName] or 0) + 1
					end
				end
			end
		end
		return petCounts
	end
	local function GetUserPetsList()
		local counts = GetUserPetsCounts()
		local petNames = {}
		for name, _ in pairs(counts) do
			table.insert(petNames, name)
		end
		table.sort(petNames)
		return petNames
	end
	local function unequipAllPetsGeneral()
		if targetRebirthActive then return end
		local petsFolder = player:FindFirstChild("petsFolder")
		if not petsFolder then return end
		for _, folder in pairs(petsFolder:GetChildren()) do
			if folder:IsA("Folder") then
				for _, pet in pairs(folder:GetChildren()) do
					pcall(function() ReplicatedStorage.rEvents.equipPetEvent:FireServer("unequipPet", pet) end)
				end
			end
		end
	end
	local function equipCustomSlotsTeam(slotsTable)
		if targetRebirthActive then return end
		local folder=player:FindFirstChild("petsFolder")
		if not folder then return end
		CustomPetIdentity.prepare(slotsTable,folder,MAX_EQUIPPED_PETS)
		unequipAllPetsGeneral()
		local used={}
		for i=1,MAX_EQUIPPED_PETS do
			local value=slotsTable[i]
			local pet=CustomPetIdentity.resolve(value,folder,used)
			if pet then
				used[pet]=true
				pcall(function()ReplicatedStorage.rEvents.equipPetEvent:FireServer("equipPet",pet)end)
			elseif value and value~="Nenhum"then
				warn("[ARASAKA CUSTOM] Selecione novamente o pet do slot "..i..": "..CustomPetIdentity.label(value))
			end
		end
	end
	CriarSeparadorFarm(farmRebirthScroll, "// REBIRTH PERSONALIZADO", 1)
	local rebirthTargetBox = Instance.new("TextBox", farmRebirthScroll)
	rebirthTargetBox.LayoutOrder = 2
	rebirthTargetBox.Size = UDim2.new(1, -6, 0, 32)
	rebirthTargetBox.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
	rebirthTargetBox.BorderSizePixel = 0
	rebirthTargetBox.PlaceholderText = "REBIRTH META — digite a meta"
	rebirthTargetBox.Text = ""
	rebirthTargetBox.TextColor3 = Color3.fromRGB(244, 247, 252)
	rebirthTargetBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 110)
	rebirthTargetBox.Font = Enum.Font.GothamBold
	rebirthTargetBox.TextSize = 12
	rebirthTargetBox.ClearTextOnFocus = false
	rebirthTargetBox.TextXAlignment = Enum.TextXAlignment.Left
	Instance.new("UICorner", rebirthTargetBox).CornerRadius = UDim.new(0, 2)
	local rebirthTargetStroke = Instance.new("UIStroke", rebirthTargetBox)
	rebirthTargetStroke.Color = Color3.fromRGB(42, 42, 42)
	rebirthTargetStroke.Thickness = 1
	rebirthTargetBox.FocusLost:Connect(function()
		local newValue = tonumber(rebirthTargetBox.Text)
		if newValue and newValue > 0 then
			targetRebirthValue = math.floor(newValue)
			rebirthTargetBox.Text = tostring(targetRebirthValue)
		else
			rebirthTargetBox.Text = ""
		end
	end)
	targetRebirthButton = CriarBotaoFarmScroll(farmRebirthScroll, "AUTO REBIRTH TARGET", 3)
	local btnUnifiedFarm = CriarBotaoFarmScroll(farmRebirthScroll, "FORÇA + REBIRTH 🏋️🔄", 4)
	local btnOverlordRebirth = CriarBotaoFarmScroll(farmRebirthScroll, "PACK REBIRTH 👑", 5)
	CriarSeparadorFarm(farmForcaScroll, "// FARM DE FORÇA", 1)
	local btnRepsOnly = CriarBotaoFarmScroll(farmForcaScroll, "MY FORÇA 🏋️", 2)
	local btnFarmOp = CriarBotaoFarmScroll(farmForcaScroll, "CICLO CONTROLADOR ⚙️", 3)
	local btnFarmOpControlled = CriarBotaoFarmScroll(farmForcaScroll, "MODO CONTROLADO", 5)
	btnFarmOpControlled.Text = "MODO CONTROLADO: ON 🟢"
	btnFarmOpControlled.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
	local btnMainStrengthOp = CriarBotaoFarmScroll(farmForcaScroll, "MAIN FORÇA 💪", 6)
	CriarSeparadorFarm(farmBossScroll, "// FARM BOSS", 1)
	local btnFarm = CriarBotaoFarmScroll(farmBossScroll, "AUTO FARM BOSS ⚔️", 2)
	local btnBossConfig = CriarBotaoFarmScroll(farmBossScroll, "CONFIGURAR BOSSES ⚙️", 3)
	btnBossConfig.Text = "CONFIGURAR BOSSES ⚙️ // TODOS"
	do
		local box = Instance.new("TextBox", farmForcaScroll)
		box.Name = "ArasakaFarmOpRepsBox"
		box.LayoutOrder = 4
		box.Size = UDim2.new(1, -6, 0, 32)
		box.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
		box.BorderSizePixel = 0
		box.PlaceholderText = "DIGITE A QUANTIDADE DE REPS POR CICLO"
		box.Text = ""
		box.TextColor3 = Color3.fromRGB(244, 247, 252)
		box.PlaceholderColor3 = Color3.fromRGB(110, 110, 110)
		box.Font = Enum.Font.GothamBold
		box.TextSize = 11
		box.ClearTextOnFocus = false
		box.TextXAlignment = Enum.TextXAlignment.Left
		box:SetAttribute("RepsPerCycle", 350)
		Instance.new("UICorner", box).CornerRadius = UDim.new(0, 2)
		local stroke = Instance.new("UIStroke", box)
		stroke.Color = Color3.fromRGB(42, 42, 42)
		stroke.Thickness = 1
		box.FocusLost:Connect(function()
			local value = tonumber(box.Text)
			if value and value >= 1 then
				value = math.clamp(math.floor(value), 1, 1000)
				box:SetAttribute("RepsPerCycle", value)
				box.Text = tostring(value)
			else
				box:SetAttribute("RepsPerCycle", 350)
				box.Text = ""
			end
		end)
	end
	local btnConfigRebirth = Instance.new("TextButton", farmRebirthScroll)
	btnConfigRebirth.LayoutOrder = 6
	btnConfigRebirth.Size = UDim2.new(1, -6, 0, 32)
	btnConfigRebirth.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
	btnConfigRebirth.Text = "CONFIGURAR REBIRTH ⚙️"
	btnConfigRebirth.TextColor3 = Color3.fromRGB(255, 255, 255)
	btnConfigRebirth.Font = Enum.Font.GothamBold
	btnConfigRebirth.TextSize = 11
	Instance.new("UICorner", btnConfigRebirth).CornerRadius = UDim.new(0, 6)
	local btnCustomRebirthToggle = CriarBotaoFarmScroll(farmRebirthScroll, "CUSTOM REBIRTH AUTO 🔄", 7)
	local btnTravarLocal = CriarBotaoFarmScroll(farmForcaScroll, "TRAVAR LOCAL 📍", 7)
	local function AbrirJanelaConfigRebirth()
		local oldGui = targetGui:FindFirstChild("ArasakaConfigRebirth_Gui")
		if oldGui then oldGui:Destroy() end
		local configGui = Instance.new("ScreenGui", targetGui)
		configGui.AutoLocalize = false
		configGui.Name = "ArasakaConfigRebirth_Gui"
		configGui.IgnoreGuiInset = false
		pcall(function()configGui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets end)
		configGui.ResetOnSpawn = false
		configGui.DisplayOrder = 5000
		configGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local bgOverlay = Instance.new("TextButton", configGui)
		bgOverlay.Size = UDim2.new(1, 0, 1, 0)
		bgOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		bgOverlay.BackgroundTransparency = 0.28
		bgOverlay.BorderSizePixel = 0
		bgOverlay.Text = ""
		bgOverlay.AutoButtonColor = false
		local mainFrame = Instance.new("Frame", configGui)
		mainFrame.Size = UDim2.new(0, 500, 0, 440)
		mainFrame.AnchorPoint=Vector2.new(.5,.5)
		mainFrame.Position=UDim2.fromScale(.5,.5)
		local fit=Instance.new("UIScale",mainFrame)
		local function fitConfig()
			local camera=workspace.CurrentCamera;local v=camera and camera.ViewportSize or Vector2.new(800,600)
			local top,bottom=game:GetService("GuiService"):GetGuiInset()
			local available=Vector2.new(v.X-top.X-bottom.X,v.Y-top.Y-bottom.Y)
			if bgOverlay.AbsoluteSize.X>0 and bgOverlay.AbsoluteSize.Y>0 then available=bgOverlay.AbsoluteSize end
			local width=math.max(100,math.min(500,available.X-24))
			local height=math.max(100,math.min(440,available.Y-24))
			fit.Scale=math.min(1,height/240,width/260)
			mainFrame.Size=UDim2.fromOffset(width/fit.Scale,height/fit.Scale)
			mainFrame.Position=UDim2.fromScale(.5,.5)
		end
		fitConfig()
		task.defer(fitConfig)
		local safeResize=bgOverlay:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitConfig)
		configGui.Destroying:Connect(function()safeResize:Disconnect()end)
		if workspace.CurrentCamera then
			local fitConnection=workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitConfig)
			configGui.Destroying:Connect(function()fitConnection:Disconnect()end)
		end
		mainFrame.BackgroundColor3 = Color3.fromRGB(12, 16, 24)
		mainFrame.BorderSizePixel = 0
		mainFrame.Active, mainFrame.Draggable = true, false
		Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 4)
		local stroke = Instance.new("UIStroke", mainFrame)
		stroke.Color = Color3.fromRGB(150, 25, 25)
		stroke.Thickness = 1
		local topLine = Instance.new("Frame", mainFrame)
		topLine.Size = UDim2.new(1, 0, 0, 3)
		topLine.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
		topLine.BorderSizePixel = 0
		local header = Instance.new("Frame", mainFrame)
		header.Size = UDim2.new(1, 0, 0, 58)
		header.Position = UDim2.new(0, 0, 0, 3)
		header.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
		header.BorderSizePixel = 0
		local logo = Instance.new("ImageLabel", header)
		logo.Size = UDim2.new(0, 30, 0, 30)
		logo.Position = UDim2.new(0, 14, 0.5, -15)
		logo.BackgroundTransparency = 1
		logo.Image = "rbxassetid://132397224962668"
		logo.ScaleType = Enum.ScaleType.Fit
		local titleLbl = Instance.new("TextLabel", header)
		titleLbl.Size = UDim2.new(1, -90, 0, 22)
		titleLbl.Position = UDim2.new(0, 52, 0, 8)
		titleLbl.BackgroundTransparency = 1
		titleLbl.Text = "ARASAKA // REBIRTH CONFIG"
		titleLbl.TextColor3 = Color3.fromRGB(244, 247, 252)
		titleLbl.Font = Enum.Font.GothamBlack
		titleLbl.TextSize = 13
		titleLbl.TextXAlignment = Enum.TextXAlignment.Left
		local subLbl = Instance.new("TextLabel", header)
		subLbl.Size = UDim2.new(1, -90, 0, 14)
		subLbl.Position = UDim2.new(0, 52, 0, 31)
		subLbl.BackgroundTransparency = 1
		subLbl.Text = "CORPORATION // PET LOADOUT MATRIX"
		subLbl.TextColor3 = Color3.fromRGB(155, 35, 35)
		subLbl.Font = Enum.Font.Code
		subLbl.TextSize = 8
		subLbl.TextXAlignment = Enum.TextXAlignment.Left
		local closeBtn = Instance.new("TextButton", mainFrame)
		closeBtn.Size = UDim2.new(0, 28, 0, 28)
		closeBtn.Position = UDim2.new(1, -46, 0, 12)
		closeBtn.Size=UDim2.fromOffset(36,36)
		closeBtn.BackgroundColor3 = Color3.fromRGB(23, 31, 43)
		closeBtn.BorderSizePixel = 0
		closeBtn.Text = "×"
		closeBtn.TextColor3 = Color3.fromRGB(236, 64, 88)
		closeBtn.Font = Enum.Font.GothamBold
		closeBtn.TextSize = 16
		Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
		closeBtn.Activated:Connect(function() configGui:Destroy() end)
		bgOverlay.Activated:Connect(function() configGui:Destroy() end)
		local separator = Instance.new("Frame", mainFrame)
		separator.Size = UDim2.new(1, -24, 0, 1)
		separator.Position = UDim2.new(0, 12, 0, 65)
		separator.BackgroundColor3 = Color3.fromRGB(48, 60, 76)
		separator.BorderSizePixel = 0
		local matrixLabel = Instance.new("TextLabel", mainFrame)
		matrixLabel.Size = UDim2.new(1, -24, 0, 18)
		matrixLabel.Position = UDim2.new(0, 12, 0, 72)
		matrixLabel.BackgroundTransparency = 1
		matrixLabel.Text = "// 13 SLOTS    TRAINING / REBIRTH"
		matrixLabel.TextColor3 = Color3.fromRGB(90, 90, 90)
		matrixLabel.Font = Enum.Font.Code
		matrixLabel.TextSize = 8
		matrixLabel.TextXAlignment = Enum.TextXAlignment.Left
		local scrollSlots = Instance.new("ScrollingFrame", mainFrame)
		scrollSlots.Size = UDim2.new(1, -24, 1, -178)
		scrollSlots.Position = UDim2.new(0, 12, 0, 94)
		scrollSlots.BackgroundTransparency = 1
		scrollSlots.ScrollBarThickness = UserInputService.TouchEnabled and 7 or 4
		scrollSlots.ScrollingEnabled = true
		scrollSlots.ScrollingDirection = Enum.ScrollingDirection.Y
		scrollSlots.ElasticBehavior = Enum.ElasticBehavior.Never
		scrollSlots.Active = true
		local layoutSlots = Instance.new("UIListLayout", scrollSlots)
		layoutSlots.Padding = UDim.new(0, 6)
		layoutSlots:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
			scrollSlots.CanvasSize = UDim2.new(0, 0, 0, layoutSlots.AbsoluteContentSize.Y + 10)
		end)
		local function GetAvailablePetsForSlot(slots,index)
			return CustomPetIdentity.options(slots,index,player:FindFirstChild("petsFolder"),MAX_EQUIPPED_PETS)
		end
		CustomPetIdentity.prepare(customFarmingSlots,player:FindFirstChild("petsFolder"),MAX_EQUIPPED_PETS)
		CustomPetIdentity.prepare(customRebirthSlots,player:FindFirstChild("petsFolder"),MAX_EQUIPPED_PETS)
		for i = 1, MAX_EQUIPPED_PETS do
			local slotFrame = Instance.new("Frame", scrollSlots)
			slotFrame.Size = UDim2.new(1, -6, 0, 64)
			slotFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
			slotFrame.BorderSizePixel = 0
			local slotStroke = Instance.new("UIStroke", slotFrame)
			slotStroke.Color = Color3.fromRGB(28, 28, 28)
			slotStroke.Thickness = 1
			Instance.new("UICorner", slotFrame).CornerRadius = UDim.new(0, 4)
			local btnSlotTrain = Instance.new("TextButton", slotFrame)
			btnSlotTrain.Size = UDim2.new(0.48, 0, 1, 0)
			btnSlotTrain.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			btnSlotTrain.BorderSizePixel = 0
			btnSlotTrain.Text = "Tr. S" .. i .. ": " .. CustomPetIdentity.label(customFarmingSlots[i])
			btnSlotTrain.TextColor3 = Color3.fromRGB(220, 220, 220)
			btnSlotTrain.Font = Enum.Font.GothamBold
			btnSlotTrain.TextSize = 12
			Instance.new("UICorner", btnSlotTrain).CornerRadius = UDim.new(0, 4)
			btnSlotTrain.TextWrapped=true;btnSlotTrain.TextXAlignment=Enum.TextXAlignment.Left
			local padding=Instance.new("UIPadding",btnSlotTrain);padding.PaddingLeft=UDim.new(0,54);padding.PaddingRight=UDim.new(0,5)
			local photo=Instance.new("ImageLabel",btnSlotTrain);photo.Name="CustomRebirthPetPicture"
			photo.BackgroundTransparency=1;photo.Size=UDim2.fromOffset(44,44);photo.Position=UDim2.fromOffset(5,10)
			photo.ScaleType=Enum.ScaleType.Fit;photo.Image=ArasakaPetPicture(customFarmingSlots[i])
			btnSlotTrain:GetPropertyChangedSignal("Text"):Connect(function()photo.Image=ArasakaPetPicture(customFarmingSlots[i])end)

			btnSlotTrain.MouseEnter:Connect(function()
				btnSlotTrain.BackgroundColor3 = Color3.fromRGB(34, 9, 9)
			end)
			btnSlotTrain.MouseLeave:Connect(function()
				btnSlotTrain.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			end)
			btnSlotTrain.Activated:Connect(function()
				playClickSound()
				local options = GetAvailablePetsForSlot(customFarmingSlots, i)
				AbrirMenuSelecao("Slot " .. i .. " - Time Treino", options, function(val)
					customFarmingSlots[i] = val
					btnSlotTrain.Text = "Tr. S" .. i .. ": " .. CustomPetIdentity.label(val)
				end)
			end)
			local btnSlotRebirth = Instance.new("TextButton", slotFrame)
			btnSlotRebirth.Size = UDim2.new(0.48, 0, 1, 0)
			btnSlotRebirth.Position = UDim2.new(0.52, 0, 0, 0)
			btnSlotRebirth.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			btnSlotRebirth.BorderSizePixel = 0
			btnSlotRebirth.Text = "Rb. S" .. i .. ": " .. CustomPetIdentity.label(customRebirthSlots[i])
			btnSlotRebirth.TextColor3 = Color3.fromRGB(220, 220, 220)
			btnSlotRebirth.Font = Enum.Font.GothamBold
			btnSlotRebirth.TextSize = 12
			Instance.new("UICorner", btnSlotRebirth).CornerRadius = UDim.new(0, 4)
			btnSlotRebirth.TextWrapped=true;btnSlotRebirth.TextXAlignment=Enum.TextXAlignment.Left
			local padding=Instance.new("UIPadding",btnSlotRebirth);padding.PaddingLeft=UDim.new(0,54);padding.PaddingRight=UDim.new(0,5)
			local photo=Instance.new("ImageLabel",btnSlotRebirth);photo.Name="CustomRebirthPetPicture"
			photo.BackgroundTransparency=1;photo.Size=UDim2.fromOffset(44,44);photo.Position=UDim2.fromOffset(5,10)
			photo.ScaleType=Enum.ScaleType.Fit;photo.Image=ArasakaPetPicture(customRebirthSlots[i])
			btnSlotRebirth:GetPropertyChangedSignal("Text"):Connect(function()photo.Image=ArasakaPetPicture(customRebirthSlots[i])end)

			btnSlotRebirth.MouseEnter:Connect(function()
				btnSlotRebirth.BackgroundColor3 = Color3.fromRGB(34, 9, 9)
			end)
			btnSlotRebirth.MouseLeave:Connect(function()
				btnSlotRebirth.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			end)
			btnSlotRebirth.Activated:Connect(function()
				playClickSound()
				local options = GetAvailablePetsForSlot(customRebirthSlots, i)
				AbrirMenuSelecao("Slot " .. i .. " - Time Rebirth", options, function(val)
					customRebirthSlots[i] = val
					btnSlotRebirth.Text = "Rb. S" .. i .. ": " .. CustomPetIdentity.label(val)
				end)
			end)
		end
		local btnSaveAndStart = Instance.new("TextButton", mainFrame)
		btnSaveAndStart.Name="RebirthConfirmButton"
		btnSaveAndStart.Size = UDim2.new(1, -24, 0, 52)
		btnSaveAndStart.Position = UDim2.new(0, 12, 1, -72)
		btnSaveAndStart.TextWrapped=true;btnSaveAndStart.Active=true
		btnSaveAndStart.BackgroundColor3 = Color3.fromRGB(150, 28, 28)
		btnSaveAndStart.BorderSizePixel = 0
		btnSaveAndStart.Text = "SALVAR & INICIAR FARM 💾"
		btnSaveAndStart.TextColor3 = Color3.fromRGB(255, 255, 255)
		btnSaveAndStart.Font = Enum.Font.GothamBold
		btnSaveAndStart.TextSize = 14
		Instance.new("UICorner", btnSaveAndStart).CornerRadius = UDim.new(0, 6)
		btnSaveAndStart.Activated:Connect(function()
			playClickSound()
			SalvarConfiguracaoPets()
			configGui:Destroy()
			customRebirthActive = true
			btnCustomRebirthToggle.Text = "CUSTOM REBIRTH AUTO: ON 🟢"
			btnCustomRebirthToggle.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
			if startCustomRebirthWorker then startCustomRebirthWorker() end
			refreshTrainingWatchdog()
		end)
	end
	startTargetRebirthWorker = function()
		if not targetRebirthActive or targetRebirthValue <= 0 then
			Core:StopWorker("Farms.TargetRebirth")
			return
		end
		Core:StartWorker("Farms.TargetRebirth", function(isAlive)
			Core:BeginFarmTraining(player)
			while isAlive() and targetRebirthActive and targetRebirthValue > 0 do
				local leaderstats = player:FindFirstChild("leaderstats")
				local rebirthsVal = leaderstats and leaderstats:FindFirstChild("Rebirths")
				if rebirthsVal then
					if rebirthsVal.Value >= targetRebirthValue then
						targetRebirthActive = false
						targetRebirthButton.Text = "AUTO REBIRTH TARGET: OFF 🔴"
						targetRebirthButton.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
						break
					end
					Core:TrainRebirthStep(player, 4)
					local rebirthRemote = getRebirthRemote()
					Core:RequestFarmRebirth(player, rebirthRemote)
				end
				RunService.Heartbeat:Wait()
			end
		end)
	end
	targetRebirthButton.Activated:Connect(function()
		playClickSound()
		if targetRebirthValue <= 0 then return end
		targetRebirthActive = not targetRebirthActive
		targetRebirthButton.Text = "AUTO REBIRTH TARGET: " .. (targetRebirthActive and "ON 🟢" or "OFF 🔴")
		targetRebirthButton.BackgroundColor3 = targetRebirthActive and Color3.fromRGB(40, 120, 40) or Color3.fromRGB(14, 14, 14)
		if targetRebirthActive then startTargetRebirthWorker() else Core:StopWorker("Farms.TargetRebirth") end
	end)
	btnConfigRebirth.Activated:Connect(function()
		playClickSound()
		AbrirJanelaConfigRebirth()
	end)
	startCustomRebirthWorker = function()
		if not customRebirthActive then
			Core:StopWorker("Farms.CustomRebirth")
			return
		end
		Core:StartWorker("Farms.CustomRebirth", function(isAlive)
			Core:BeginFarmTraining(player)
			local lastEquippedState = ""
			while isAlive() and customRebirthActive do
				local leaderstats = player:FindFirstChild("leaderstats")
				local rebirthsVal = leaderstats and leaderstats:FindFirstChild("Rebirths")
				local strengthVal = leaderstats and leaderstats:FindFirstChild("Strength")
				if rebirthsVal and strengthVal then
					local targetStr = 5000 + (rebirthsVal.Value * 2550)
					local repsBurst = player.MembershipType == Enum.MembershipType.Premium and 6 or 12
					if lastEquippedState ~= "train" then
						equipCustomSlotsTeam(customFarmingSlots)
						lastEquippedState = "train"
					end
					while isAlive() and customRebirthActive and strengthVal.Value < targetStr do
						Core:TrainRebirthStep(player, repsBurst)
						task.wait(0.01)
					end
					if isAlive() and customRebirthActive and strengthVal.Value >= targetStr then
						if lastEquippedState ~= "rebirth" then
							equipCustomSlotsTeam(customRebirthSlots)
							lastEquippedState = "rebirth"
						end
						local startR = rebirthsVal.Value
						local rebirthRemote = getRebirthRemote()
						repeat
							Core:RequestFarmRebirth(player, rebirthRemote)
							task.wait(0.1)
						until rebirthsVal.Value > startR or not customRebirthActive or not isAlive()
					end
				end
				RunService.Heartbeat:Wait()
			end
		end)
	end
	btnCustomRebirthToggle.Activated:Connect(function()
		playClickSound()
		customRebirthActive = not customRebirthActive
		btnCustomRebirthToggle.Text = "CUSTOM REBIRTH AUTO: " .. (customRebirthActive and "ON 🟢" or "OFF 🔴")
		btnCustomRebirthToggle.BackgroundColor3 = customRebirthActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if customRebirthActive then startCustomRebirthWorker() else Core:StopWorker("Farms.CustomRebirth") end
		refreshTrainingWatchdog()
	end)
	startAutoRepsWorker = function()
		if not autoRepsActive then
			Core:StopWorker("Farms.AutoReps")
			return
		end
		Core:StartWorker("Farms.AutoReps", function(isAlive)
			while isAlive() and autoRepsActive do
				local event = getMuscleEvent()
				if event then
					for _ = 1, 4 do pcall(function() event:FireServer("rep") end) end
					RunService.Heartbeat:Wait()
				else
					task.wait(0.05)
				end
			end
		end)
	end
	btnRepsOnly.Activated:Connect(function()
		playClickSound()
		autoRepsActive = not autoRepsActive
		btnRepsOnly.Text = "MY FORÇA: " .. (autoRepsActive and "ON 🟢" or "OFF 🔴")
		btnRepsOnly.BackgroundColor3 = autoRepsActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if autoRepsActive then startAutoRepsWorker() else Core:StopWorker("Farms.AutoReps") end
		refreshTrainingWatchdog()
	end)
	startUnifiedFarmWorker = function()
		if not autoUnifiedFarmActive then
			Core:StopWorker("Farms.AutoUnified")
			return
		end
		Core:StartWorker("Farms.AutoUnified", function(isAlive)
			Core:BeginFarmTraining(player)
			local lastRebirthTime = 0
			while isAlive() and autoUnifiedFarmActive do
				local event = getMuscleEvent()
				local rebirthRemote = getRebirthRemote()
				if event then
					Core:TrainRebirthStep(player, 4)
					if rebirthRemote and (tick() - lastRebirthTime >= 1) then
						Core:RequestFarmRebirth(player, rebirthRemote)
						lastRebirthTime = tick()
					end
					RunService.Heartbeat:Wait()
				else
					task.wait(0.05)
				end
			end
		end)
	end
	btnUnifiedFarm.Activated:Connect(function()
		playClickSound()
		autoUnifiedFarmActive = not autoUnifiedFarmActive
		btnUnifiedFarm.Text = "FORÇA + REBIRTH: " .. (autoUnifiedFarmActive and "ON 🟢" or "OFF 🔴")
		btnUnifiedFarm.BackgroundColor3 = autoUnifiedFarmActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if autoUnifiedFarmActive then startUnifiedFarmWorker() else Core:StopWorker("Farms.AutoUnified") end
		refreshTrainingWatchdog()
	end)
	;(function()
		local function getStrength()
			local ls = player:FindFirstChild("leaderstats")
			local v = ls and (ls:FindFirstChild("Strength") or ls:FindFirstChild("Muscle"))
			return v and tonumber(v.Value) or 0
		end
		local function equipWeightAndTrain()
			Core:EnsureFarmTrainingTool(player)
			Core:TrainRebirthStep(player, 8)
		end
		refreshTrainingWatchdog = function()
			local active = autoRepsActive or autoUnifiedFarmActive or customRebirthActive
			if not active then
				Core:StopWorker("Farms.TrainingWatchdog")
				return
			end
			if Core:IsWorkerRunning("Farms.TrainingWatchdog") then return end
			Core:StartWorker("Farms.TrainingWatchdog", function(isAlive)
				Core:ObserveFarmProgress(player)
				local previous = getStrength()
				while isAlive() and (autoRepsActive or autoUnifiedFarmActive or customRebirthActive) do
					local elapsed = 0
					while elapsed < 5 and isAlive() and (autoRepsActive or autoUnifiedFarmActive or customRebirthActive) do
						task.wait(0.25)
						elapsed += 0.25
					end
					if not isAlive() then break end
					local current = getStrength()
					if current <= previous then equipWeightAndTrain() end
					previous = getStrength()
				end
			end)
		end
	end)()
	local PackTeam=(function()
		local api={Phase="Desligado",Names={},Note=""}
		local status=Instance.new("TextLabel",farmRebirthScroll)
		status.Name="PackRebirthPetsStatus";status.Size=UDim2.new(1,-6,0,54)
		status.BackgroundTransparency=1;status.Font=Enum.Font.Gotham;status.TextSize=14
		status.TextWrapped=true;status.TextXAlignment=Enum.TextXAlignment.Left
		status.TextColor3=Color3.fromRGB(195,200,215)
		for _,o in ipairs(farmRebirthScroll:GetChildren())do if o~=status and o:IsA("GuiObject")and o.LayoutOrder>=6 then o.LayoutOrder+=1 end end
		status.LayoutOrder=6
		local globalFunctions
		pcall(function()globalFunctions=require(ReplicatedStorage.shared.modules.GlobalFunctions)end)
		local function equipped()
			local result,seen={},{};local folder=player:FindFirstChild("petsFolder")
			local slots=player:FindFirstChild("equippedPets")
			if slots and folder then for _,slot in ipairs(slots:GetChildren())do
				local reference=slot:FindFirstChild("petReference")
				local pet=reference and reference:IsA("ObjectValue")and reference.Value
				if pet and pet:IsDescendantOf(folder)and not seen[pet]then seen[pet]=true;table.insert(result,pet)end
			end end
			return result
		end
		local function contains(pet)
			for _,value in ipairs(equipped())do if value==pet then return true end end
			return false
		end
		local function paint()
			local list=equipped();local compatible=0
			for _,pet in ipairs(list)do if api.Names[pet.Name]then compatible+=1 end end
			local shown=overlordRebirthActive and compatible or #list
			status.Text=string.format("PACK // %s // pets confirmados: %d/%d\nTotal equipado: %d // %s",api.Phase,shown,MAX_EQUIPPED_PETS,#list,api.Note)
		end
		function api.SetActive(active)
			if not active then api.Phase="Desligado";api.Names={};api.Note=""end;paint()
		end
		function api.Equip(order,phase,alive)
			if targetRebirthActive then api.Note="Outra farm de rebirth está ativa.";paint();return false end
			local function cancelled()return not Core:IsAlive()or not overlordRebirthActive or(alive and not alive())end
			local function waitFor(check,seconds)
				local finish=os.clock()+seconds
				repeat if cancelled()then return false end;if check()then return true end;task.wait(.05)until os.clock()>=finish
				return not cancelled()and check()
			end
			local events=ReplicatedStorage:FindFirstChild("rEvents");local event=events and events:FindFirstChild("equipPetEvent")
			local folder=player:FindFirstChild("petsFolder")
			if not event or not folder or cancelled()then return false end
			api.Phase=phase;api.Names={};api.Note="Selecionando as cópias do Pack..."
			local byName={};for _,name in ipairs(order)do api.Names[name]=true;byName[name]={}end
			for _,tier in ipairs(folder:GetChildren())do for _,pet in ipairs(tier:GetChildren())do
				if pet:IsA("StringValue")and byName[pet.Name]then table.insert(byName[pet.Name],pet)end
			end end
			local desired={}
			for _,name in ipairs(order)do for _,pet in ipairs(byName[name])do if #desired<MAX_EQUIPPED_PETS then table.insert(desired,pet)end end end
			if #desired==0 then api.Note="Nenhum pet compatível com este time no inventário.";paint();return false end
			local wanted={};for _,pet in ipairs(desired)do wanted[pet]=true end
			-- Send the whole team in order, without yielding between pets.
			for _,pet in ipairs(equipped())do
				if cancelled()then return false end
				if not wanted[pet]then event:FireServer("unequipPet",pet)end
			end
			local current={};for _,pet in ipairs(equipped())do current[pet]=true end
			for _,pet in ipairs(desired)do
				if cancelled()then return false end
				if not current[pet]then event:FireServer("equipPet",pet)end
			end
			-- Check the final team together; never wait for each individual pet.
			local function teamConfirmed()
				local list=equipped();local actual={}
				for _,pet in ipairs(list)do if not wanted[pet]then return false end;actual[pet]=true end
				for _,pet in ipairs(desired)do if not actual[pet]then return false end end
				return true
			end
			if not waitFor(teamConfirmed,2)then
				api.Note="O jogo ainda não confirmou o time completo; tentando novamente.";paint();return false
			end
			api.Note=#desired<MAX_EQUIPPED_PETS and "Não há 13 pets compatíveis disponíveis."or"Time completo confirmado."
			paint();return true
		end
		Core:StartWorker("Farms.PackPetStatus",function(alive)
			while alive()do paint();task.wait(.3)end
		end)
		paint();return api
	end)()
	local function equipFarmingPetsOverlord(alive)
		return PackTeam.Equip({"Omega Overlord","Powercore Hound","Swift Samurai"},"TREINO",alive)
	end
	local function equipRebirthPetsOverlord(alive)
		return PackTeam.Equip({"Titanium Hydra","Tribal Overlord"},"REBIRTH",alive)
	end

	startOverlordWorker = function()
		if not overlordRebirthActive then
			Core:StopWorker("Farms.Overlord")
			return
		end
		Core:StartWorker("Farms.Overlord", function(isAlive)
			Core:BeginFarmTraining(player)
			while isAlive() and overlordRebirthActive do
				if not equipFarmingPetsOverlord(isAlive)then task.wait(.5);continue end
				local leaderstats = player:FindFirstChild("leaderstats")
				local rebirthsVal = leaderstats and leaderstats:FindFirstChild("Rebirths")
				local strengthVal = leaderstats and leaderstats:FindFirstChild("Strength")
				if rebirthsVal and strengthVal then
					local targetStr = 5000 + (rebirthsVal.Value * 2550)
					local repsBurst = player.MembershipType == Enum.MembershipType.Premium and 6 or 12
					while isAlive() and overlordRebirthActive and strengthVal.Value < targetStr do
						Core:TrainRebirthStep(player, repsBurst)
						task.wait(0.01)
					end
					if isAlive() and overlordRebirthActive and strengthVal.Value >= targetStr then
						if not equipRebirthPetsOverlord(isAlive)then task.wait(.5);continue end
						local startR = rebirthsVal.Value
						local rebirthRemote = getRebirthRemote()
						repeat
							Core:RequestFarmRebirth(player, rebirthRemote)
							task.wait(0.01)
						until rebirthsVal.Value > startR or not overlordRebirthActive or not isAlive()

					end
				end
				task.wait(0.01)
			end
		end)
	end
	btnOverlordRebirth.Activated:Connect(function()
		playClickSound()
		overlordRebirthActive = not overlordRebirthActive
		PackTeam.SetActive(overlordRebirthActive)
		btnOverlordRebirth.Text = "PACK REBIRTH: " .. (overlordRebirthActive and "ON 🟢" or "OFF 🔴")
		btnOverlordRebirth.BackgroundColor3 = overlordRebirthActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if overlordRebirthActive then startOverlordWorker() else Core:StopWorker("Farms.Overlord") end
	end)
	local SILENCE_FARM_PETS = {
		["Omega Overlord"] = {repSpeed = 20, strength = 0, durability = 0, rebirth = 0},
		["Swift Samurai"] = {repSpeed = 15, strength = 0, durability = 0, rebirth = 0},
		["Powercore Hound"] = {repSpeed = 0, strength = 25, durability = 15, rebirth = 0},
		["Titanium Hydra"] = {repSpeed = 0, strength = 0, durability = 0, rebirth = 2},
		["Tribal Overlord"] = {repSpeed = 0, strength = 0, durability = 0, rebirth = 2},
		["Inferno Unicorn"] = {repSpeed = 0, strength = 25, durability = 25, rebirth = 0},
		["Common Boss Pet"] = {repSpeed = 5, strength = 0, durability = 0, rebirth = 0},
		["Rare Boss Pet"] = {repSpeed = 7, strength = 0, durability = 0, rebirth = 0},
		["Epic Boss Pet"] = {repSpeed = 10, strength = 0, durability = 0, rebirth = 0},
		["Rainbow Boss Pet"] = {repSpeed = 10, strength = 7, durability = 0, rebirth = 0},
		["Legendary Boss Pet"] = {repSpeed = 10, strength = 10, durability = 0, rebirth = 0},
		["Mythic Boss Pet"] = {repSpeed = 10, strength = 20, durability = 0, rebirth = 0},
		["Inferno Drake"] = {repSpeed = 40, strength = 0, durability = 0, rebirth = 0},
	}
	local FARM_OP_MAX_PETS = MAX_EQUIPPED_PETS
	local FARM_OP_TARGET_REP_SPEED = 100
	local function getFarmOpEquipEvent()
		local rEvents = ReplicatedStorage:FindFirstChild("rEvents")
		return rEvents and rEvents:FindFirstChild("equipPetEvent")
	end
	local function unequipFarmOpConfiguredPets()
		local petsFolder = player:FindFirstChild("petsFolder")
		local equipEvent = getFarmOpEquipEvent()
		if not petsFolder or not equipEvent then return end
		for _, folder in ipairs(petsFolder:GetChildren()) do
			if folder:IsA("Folder") then
				for _, pet in ipairs(folder:GetChildren()) do
					if SILENCE_FARM_PETS[pet.Name] then
						pcall(function()
							equipEvent:FireServer("unequipPet", pet)
						end)
					end
				end
			end
		end
		task.wait(0.1)
	end
	local function getOwnedSilenceFarmPets()
		local result = {}
		local petsFolder = player:FindFirstChild("petsFolder")
		if not petsFolder then return result end
		for _, folder in ipairs(petsFolder:GetChildren()) do
			if folder:IsA("Folder") then
				for _, pet in ipairs(folder:GetChildren()) do
					local config = SILENCE_FARM_PETS[pet.Name]
					if config then
						table.insert(result, {
							instance = pet,
							name = pet.Name,
							repSpeed = config.repSpeed or 0,
							strength = config.strength or 0,
							durability = config.durability or 0,
							rebirth = config.rebirth or 0,
						})
					end
				end
			end
		end
		return result
	end
	local function equipBestSilenceFarmPets12()
		local equipEvent = getFarmOpEquipEvent()
		if not equipEvent then return 0, 0 end
		unequipFarmOpConfiguredPets()
		local pets = getOwnedSilenceFarmPets()
		local equipped = {}
		local equippedCount = 0
		local currentRepSpeed = 0
		table.sort(pets, function(a, b)
			return a.repSpeed > b.repSpeed
		end)
		for _, pet in ipairs(pets) do
			if equippedCount >= FARM_OP_MAX_PETS or currentRepSpeed >= FARM_OP_TARGET_REP_SPEED then
				break
			end
			if pet.repSpeed > 0 then
				pcall(function()
					equipEvent:FireServer("equipPet", pet.instance)
				end)
				equipped[pet.instance] = true
				equippedCount += 1
				currentRepSpeed += pet.repSpeed
				task.wait(0.02)
			end
		end
		local remaining = {}
		for _, pet in ipairs(pets) do
			if not equipped[pet.instance] then
				table.insert(remaining, pet)
			end
		end
		table.sort(remaining, function(a, b)
			return (a.strength + a.durability) > (b.strength + b.durability)
		end)
		for _, pet in ipairs(remaining) do
			if equippedCount >= FARM_OP_MAX_PETS then
				break
			end
			if pet.strength > 0 or pet.durability > 0 then
				pcall(function()
					equipEvent:FireServer("equipPet", pet.instance)
				end)
				equipped[pet.instance] = true
				equippedCount += 1
				task.wait(0.02)
			end
		end
		return currentRepSpeed, equippedCount
	end
	local function getCurrentPingMs()
		local ok, value = pcall(function()
			local stats = game:GetService("Stats")
			local item = stats.Network.ServerStatsItem["Data Ping"]
			return item:GetValue()
		end)
		return ok and tonumber(value) or 0
	end
	local function getSilenceControlledBatch(ping)
		if ping < 80 then
			return 500
		elseif ping < 150 then
			return 300
		elseif ping < 250 then
			return 100
		end
		return 50
	end
	local function stopFarmOp()
		farmOpActive = false
		Core:StopWorker("Farms.FarmOp")
	end
	startFarmOp = function()
		if Core:IsWorkerRunning("Farms.FarmOp") then return end
		Core:StartWorker("Farms.FarmOp", function(isAlive)
			while isAlive() and farmOpActive do
				local event = getMuscleEvent()
				if not event then
					RunService.Heartbeat:Wait()
					continue
				end
				local repsBox = farmForcaScroll:FindFirstChild("ArasakaFarmOpRepsBox")
				local configuredCycle = math.clamp(
					math.floor(tonumber(repsBox and repsBox:GetAttribute("RepsPerCycle")) or 350),
					1,
					1000
				)
				local ping = getCurrentPingMs()
				local repsThisCycle = configuredCycle
				local cycleDelay = 0
				if farmOpControlledCycle then
					repsThisCycle = math.min(configuredCycle, getSilenceControlledBatch(ping))
					cycleDelay = math.clamp(ping / 2500, 0.001, 0.1)
				end
				for i = 1, repsThisCycle do
					if not isAlive() or not farmOpActive then break end
					pcall(function()
						event:FireServer("rep")
					end)
					if i % 500 == 0 then
						task.wait()
					end
				end
				if cycleDelay > 0 then
					task.wait(cycleDelay)
				else
					RunService.Heartbeat:Wait()
				end
			end
		end)
	end
	btnFarmOpControlled.Activated:Connect(function()
		playClickSound()
		farmOpControlledCycle = not farmOpControlledCycle
		btnFarmOpControlled.Text = "MODO CONTROLADO: "
			.. (farmOpControlledCycle and "ON 🟢" or "OFF 🔴")
		btnFarmOpControlled.BackgroundColor3 = farmOpControlledCycle
			and Color3.fromRGB(40, 160, 40)
			or Color3.fromRGB(14, 14, 14)
	end)
	btnFarmOp.Activated:Connect(function()
		playClickSound()
		if farmOpActive then
			stopFarmOp()
			btnFarmOp.Text = "CICLO CONTROLADOR: OFF 🔴"
			btnFarmOp.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
		else
			if mainStrengthOpActive then
				mainStrengthOpActive = false
				Core:StopWorker("Farms.MainStrengthOp")
				btnMainStrengthOp.Text = "MAIN FORÇA: OFF 🔴"
				btnMainStrengthOp.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			end
			farmOpActive = true
			btnFarmOp.Text = "CICLO CONTROLADOR: ON 🟢"
			btnFarmOp.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
			startFarmOp()
		end
	end)
	local MainStrengthAdaptive=(function()
-- Adaptive Fast Rep behavior from the supplied Strength (Auto) implementation.
local A={}
function A.New(now)
	return{initialSendRate=300,maxSendRate=480,sendRate=300,maxBurst=24,Tokens=0,LastAt=now,
		pingLimit=350,resumePing=300,recoverySeconds=2,rampInterval=2,rampStep=25,
		minAdaptiveRate=450,fineRampStep=2,backoffStep=4,learnedLimit=false,
		lastPingSampleAt=now,lastPingSample=nil,lastPingRise=0,stableInterval=60,
		stableStep=2,stableSince=now,pingPaused=false,lastRampAt=now}
end
function A.Update(tab,now,ping)
	if type(ping)~="number"or ping~=ping or ping<0 or ping==math.huge then ping=nil end
	tab.lastPing=ping
	tab.sendRate=math.min(tab.sendRate,tab.maxSendRate)
	if ping and now-tab.lastPingSampleAt>=1 then
		tab.lastPingRise=tab.lastPingSample and ping-tab.lastPingSample or 0
		tab.lastPingSample=ping;tab.lastPingSampleAt=now
	end
	if not ping or ping>tab.pingLimit then
		if not tab.pingPaused then
			tab.sendRate=math.max(math.min(tab.minAdaptiveRate,tab.sendRate),tab.sendRate-tab.backoffStep)
			tab.learnedLimit=true
		end
		tab.pingPaused=true;tab.stableSince=now;tab.recoveryStartedAt=nil
	elseif tab.pingPaused then
		if ping<tab.resumePing then
			tab.recoveryStartedAt=tab.recoveryStartedAt or now
			if now-tab.recoveryStartedAt>=tab.recoverySeconds then
				tab.pingPaused=false;tab.recoveryStartedAt=nil;tab.lastRampAt=now
				tab.stableSince=now;tab.lastPingSample=ping;tab.lastPingRise=0
			end
		else tab.recoveryStartedAt=nil end
	elseif now-tab.lastRampAt>=tab.rampInterval then
		local pressure=ping>=tab.resumePing or(ping>=150 and tab.lastPingRise>=20)
		if pressure then
			tab.sendRate=math.max(math.min(tab.minAdaptiveRate,tab.sendRate),tab.sendRate-tab.fineRampStep)
			tab.learnedLimit=true;tab.stableSince=now
		elseif tab.sendRate<tab.minAdaptiveRate then
			tab.sendRate=math.min(tab.minAdaptiveRate,tab.sendRate+tab.rampStep);tab.stableSince=now
		elseif not tab.learnedLimit then
			tab.sendRate=math.min(tab.maxSendRate,tab.sendRate+tab.fineRampStep);tab.stableSince=now
		elseif now-tab.stableSince>=tab.stableInterval then
			tab.sendRate=math.min(tab.maxSendRate,tab.sendRate+tab.stableStep);tab.stableSince=now
		end
		tab.lastRampAt=now
	end
	if tab.pingPaused then tab.Tokens=0;tab.LastAt=now end
end
function A.Send(tab,now,canSend,send)
	local elapsed=math.clamp(now-(tab.LastAt or now),0,.1)
	tab.LastAt=now
	if tab.pingPaused or not canSend()then tab.Tokens=0;return 0 end
	tab.Tokens=math.min(tab.maxBurst,(tab.Tokens or 0)+tab.sendRate*elapsed)
	local sent=0
	while tab.Tokens>=1 and canSend()do
		send();tab.Tokens-=1;sent+=1
	end
	return sent
end
return A

	end)()
	local mainStrengthState=MainStrengthAdaptive.New(os.clock())
	local function resetMainStrengthController()
		mainStrengthState=MainStrengthAdaptive.New(os.clock())
	end
	local function readMainStrengthPing()
		local ok,value=pcall(function()return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()end)
		if ok and type(value)=="number"and value==value and value>=0 and value<math.huge then return value end
	end
	startMainStrengthOp=function()
		if Core:IsWorkerRunning("Farms.MainStrengthOp")then return end
		resetMainStrengthController()
		Core:StartWorker("Farms.MainStrengthOp",function(isAlive)
			local character
			local function canSend()
				local c=player.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
				return isAlive()and mainStrengthOpActive and h and h.Health>0
					and not(Core.QuestAgilityTrainingPaused or Core.QuestFarmPaused or Core.BossFarmPaused)
			end
			while isAlive()and mainStrengthOpActive do
				local now=os.clock()
				if character~=player.Character then
					character=player.Character;mainStrengthState.Tokens=0;mainStrengthState.LastAt=now
				end
				MainStrengthAdaptive.Update(mainStrengthState,now,readMainStrengthPing())
				local event=getMuscleEvent()
				if event then
					MainStrengthAdaptive.Send(mainStrengthState,os.clock(),canSend,function()event:FireServer("rep")end)
				else mainStrengthState.Tokens=0;mainStrengthState.LastAt=os.clock()end
				RunService.Heartbeat:Wait()
			end
			mainStrengthState.Tokens=0
		end)
	end
	btnMainStrengthOp.Activated:Connect(function()
		playClickSound()
		mainStrengthOpActive = not mainStrengthOpActive
		if mainStrengthOpActive then
			if farmOpActive then
				stopFarmOp()
				btnFarmOp.Text = "CICLO CONTROLADOR: OFF 🔴"
				btnFarmOp.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			end
			btnMainStrengthOp:SetAttribute("FastRepEngine","StrengthAutoPing")
			btnMainStrengthOp:SetAttribute("MaxRepsPerSecond",480)
			btnMainStrengthOp.Text = "MAIN FORÇA: ON 🟢"
			btnMainStrengthOp.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
			startMainStrengthOp()
		else
			Core:StopWorker("Farms.MainStrengthOp")
			btnMainStrengthOp.Text = "MAIN FORÇA: OFF 🔴"
			btnMainStrengthOp.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
		end
	end)
	local bossWeightPulseId = 0
	queueBossWeight = function(stillFighting)
		bossWeightPulseId += 1
		local pulseId = bossWeightPulseId
		local character = player.Character
		task.delay(0.025, function()
			if pulseId ~= bossWeightPulseId or player.Character ~= character
				or not Core:IsAlive() or not stillFighting() then return end
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local backpack = player:FindFirstChild("Backpack")
			if not humanoid or humanoid.Health <= 0 or not backpack then return end
			local tool = backpack:FindFirstChild("Weight")
			if not tool then
				for _, candidate in ipairs(backpack:GetChildren()) do
					local name = candidate.Name:lower()
					if candidate:IsA("Tool") and (name:find("weight", 1, true) or name:find("peso", 1, true)) then
						tool = candidate
						break
					end
				end
			end
			if tool and tool:IsA("Tool") then
				pcall(function() humanoid:EquipTool(tool) end)
			end
		end)
	end
	equipPunch = function()
		local character = player.Character
		if not character then return nil end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid and humanoid.Health > 0 then
			local currentTool = character:FindFirstChild("Punch")
			if not currentTool then
				local backpackPunch = player.Backpack:FindFirstChild("Punch")
				if backpackPunch then humanoid:EquipTool(backpackPunch); return backpackPunch end
			else return currentTool end
		end
		return nil
	end
	local function findBossChestPrompt()
		return getActiveBossChestPrompt()
	end
	local function getPromptPosition(prompt)
		if not prompt or not prompt.Parent then return nil end
		local parent = prompt.Parent
		if parent:IsA("Attachment") then
			local bp = parent.Parent
			if bp and bp:IsA("BasePart") then
				return bp.Position
			end
		elseif parent:IsA("BasePart") then
			return parent.Position
		end
		local model = parent:FindFirstAncestorOfClass("Model")
		if model then
			local part = model.PrimaryPart
				or model:FindFirstChild("HumanoidRootPart")
				or model:FindFirstChildWhichIsA("BasePart", true)
			if part then return part.Position end
		end
		return nil
	end
	local function pressEChest(holdTime)
		local ok, vim = pcall(function()
			return game:GetService("VirtualInputManager")
		end)
		if not ok or not vim then return false end
		holdTime = math.max(tonumber(holdTime) or 0.08, 0.08)
		return pcall(function()
			vim:SendKeyEvent(true, Enum.KeyCode.E, false, game)
			task.wait(holdTime)
			vim:SendKeyEvent(false, Enum.KeyCode.E, false, game)
		end)
	end
	local bossTeamStatus=Instance.new("TextLabel",farmBossScroll)
	bossTeamStatus.Name="BossDamageTeamStatus";bossTeamStatus.LayoutOrder=1
	bossTeamStatus.Size=UDim2.new(1,-6,0,58);bossTeamStatus.BackgroundTransparency=1
	bossTeamStatus.Font=Enum.Font.Gotham;bossTeamStatus.TextSize=14
	bossTeamStatus.TextWrapped=true;bossTeamStatus.TextXAlignment=Enum.TextXAlignment.Left
	bossTeamStatus.TextColor3=Color3.fromRGB(190,195,205)
	local DamageTeam
	;(function()
local function MountBossDamageTeam(Core,p,report)
	local ctrl={Enabled=true,Ready=false,Snapshot=nil}
	local pets,auras,slots,auraValue,event,auraEvent
	local function refreshDependencies()
		pets=p:FindFirstChild("petsFolder");auras=p:FindFirstChild("powerUpsFolder")
		slots=p:FindFirstChild("equippedPets");auraValue=p:FindFirstChild("equippedPowerUp")
		local remotes=game:GetService("ReplicatedStorage"):FindFirstChild("rEvents")
		event=remotes and remotes:FindFirstChild("equipPetEvent");auraEvent=p:FindFirstChild("equipPowerUpEvent")
		return pets~=nil and slots~=nil and event~=nil
	end
	refreshDependencies()
	local serial=0
	local lastGain={};local observed={}
	local paths={Forca={"Strength","Muscle"},Durabilidade={"Durability"},Agilidade={"Agility","Speed"}}
	local function status(message)pcall(report,message)end
	local function stats()
		local out={};local leaders=p:FindFirstChild("leaderstats")
		for key,names in pairs(paths)do for _,name in ipairs(names)do
			local value=(leaders and leaders:FindFirstChild(name))or p:FindFirstChild(name)
			if value and(value:IsA("NumberValue")or value:IsA("IntValue"))then out[key]=value.Value;break end
		end end
		return out
	end
	Core:StartWorker("Farms.BossTeam.Observe",function(isAlive)
		while isAlive()do
			local now=os.clock();local current=stats()
			if not ctrl.Snapshot then for key,value in pairs(current)do if observed[key]and value>observed[key]then lastGain[key]=now end end end
			observed=current;task.wait(.2)
		end
	end)
	local function owned(item,folder)return item and item.Parent and item:IsDescendantOf(folder)end
	local function perk(item,key)
		local folder=item:FindFirstChild("perksFolder");local value=folder and folder:FindFirstChild(key)
		return value and tonumber(value.Value)or 0
	end
	local function equipped()
		if not slots then return nil end
		local out={};local seen={}
		for _,slot in ipairs(slots:GetChildren())do
			local ref=slot:FindFirstChild("petReference");local pet=ref and ref:IsA("ObjectValue")and ref.Value
			if owned(pet,pets)and not seen[pet]then seen[pet]=true;table.insert(out,pet)
			elseif slot:IsA("ObjectValue")and slot.Value and not pet then return nil end
		end
		return out
	end
	local function has(list,item)for _,v in ipairs(list or{})do if v==item then return true end end;return false end
	local function waitFor(check,seconds,abort)
		local deadline=os.clock()+seconds
		repeat if abort and abort()then return false end;if check()then return true end;task.wait(.05)until os.clock()>=deadline
		return not(abort and abort())and check()
	end
	local function petAction(pet,equip,abort)
		if not owned(pet,pets)then return false end
		event:FireServer(equip and"equipPet"or"unequipPet",pet)
		return waitFor(function()local list=equipped();return list~=nil and has(list,pet)==equip end,1.5,abort)
	end
	local function switchDamagePets(team,abort,removeAll)
		local desired={};for _,pet in ipairs(team)do if not owned(pet,pets)then return false end;desired[pet]=true end
		local current=equipped();if not current then return false end
		local present={};for _,pet in ipairs(current)do present[pet]=true end
		for _,pet in ipairs(current)do
			if abort and abort()then return false end
			if removeAll or not desired[pet]then event:FireServer("unequipPet",pet)end
		end
		for _,pet in ipairs(team)do
			if abort and abort()then return false end
			if removeAll or not present[pet]then event:FireServer("equipPet",pet)end
		end
		return waitFor(function()
			local actual=equipped();if not actual or #actual~=#team then return false end
			for _,pet in ipairs(actual)do if not desired[pet]then return false end end
			return true
		end,2,abort)
	end
	local function auraAction(aura,abort)
		if not auraValue or not auraEvent then return aura==nil end
		if aura and(not auras or not owned(aura,auras))then return false end
		if auraValue.Value==aura then return true end
		if aura then auraEvent:FireServer("equipPowerUp",aura)else auraEvent:FireServer("unequipPowerUp")end
		return waitFor(function()return auraValue.Value==aura end,2,abort)
	end
	local function capacity()
		local count=2;local passes=p:FindFirstChild("ownedGamepasses")
		if p.MembershipType==Enum.MembershipType.Premium then count+=1 end
		if passes and passes:FindFirstChild("+2 Pet Slots")then count+=2 end
		if passes and passes:FindFirstChild("+3 Pet Slots")then count+=3 end
		count+=tonumber(p:GetAttribute("UltimatePetSlot"))or 0
		if p:GetAttribute("IndustrialPetSlot")==1 then count+=1 end
		if p:GetAttribute("ZeroDegreesPetSlot")==1 then count+=1 end
		return math.clamp(count,2,13)
	end
	local function best(folder,limit)
		local list={};if not folder then return list end
		for _,tier in ipairs(folder:GetChildren())do for _,item in ipairs(tier:GetChildren())do
			if(item:IsA("StringValue")or item:IsA("ParticleEmitter"))and perk(item,"bossDamagePercent")>0 then table.insert(list,item)end
		end end
		table.sort(list,function(a,b)
			local x,y=perk(a,"bossDamagePercent"),perk(b,"bossDamagePercent");if x~=y then return x>y end
			local ad,bd=perk(a,"damage"),perk(b,"damage");if ad~=bd then return ad>bd end
			return tostring(a:GetAttribute("ProfileId")or a.Name)<tostring(b:GetAttribute("ProfileId")or b.Name)
		end)
		while #list>limit do table.remove(list)end
		return list
	end
	local function machineAt(root,hum)
		if Core.CaptureTrainingReturn then local saved=Core:CaptureTrainingReturn(p);if saved and saved.Kind=="Máquina"then return saved.Seat end end
		local folder=workspace:FindFirstChild("machinesFolder");if not folder then return nil end
		if hum.SeatPart and hum.SeatPart:IsDescendantOf(folder)then return hum.SeatPart end
		local char=p.Character
		if not char or not(char:GetAttribute("MachineStandingMount")==true or char:GetAttribute("MachineScaleFrozen")==true)then return nil end
		local found,distance=nil,25
		for _,machine in ipairs(folder:GetChildren())do
			local seat=machine:FindFirstChild("interactSeat",true)
			if seat and seat:IsA("Seat")then local d=(seat.Position-root.Position).Magnitude;local ok,pivot=pcall(function()return machine:GetPivot().Position end);if ok then d=math.min(d,(pivot-root.Position).Magnitude)end;if d<distance then found,distance=seat,d end end
		end
		return found
	end
	local function trainingSource(root,hum)
		local treadmill=p:FindFirstChild("treadmillInUse")
		local belt=treadmill and treadmill:IsA("ObjectValue")and treadmill.Value
		if belt and belt.Parent then return "Esteira",nil,belt,nil end
		local machine=machineAt(root,hum)
		if machine then return "Máquina",machine,nil,nil end
		local char=p.Character;local tool=char and char:FindFirstChildOfClass("Tool")
		if tool and tool:IsA("Tool")then return "Ferramenta",nil,nil,tool end
		return "Local",nil,nil,nil
	end
	function ctrl.Prepare(abort,options)
		if not refreshDependencies()then status("Aguardando os dados de pets do jogo; nova tentativa automática.");return false end
		Core:StopWorker("Farms.BossTeam.Verify");serial+=1
		if ctrl.Snapshot then return ctrl.Ready end
		local char=p.Character;local hum=char and char:FindFirstChildOfClass("Humanoid");local root=char and char:FindFirstChild("HumanoidRootPart")
		local old=equipped();if not root or not hum or hum.Health<=0 or not old then status("Não foi possível salvar o time anterior.");return false end
		local team=best(pets,capacity());local aura=best(auras,1)[1]
		if #team==0 then team=old;status("Sem pet com bônus de boss; mantendo o time atual.")end
		local required={};for key,at in pairs(lastGain)do if os.clock()-at<=5 then required[key]=true end end
		local kind,machine,treadmill,tool=trainingSource(root,hum)
		ctrl.Snapshot={pets=old,aura=auraValue and auraValue.Value or nil,position=root.CFrame,machine=machine,treadmill=treadmill,
			trainingReturn=Core:CaptureTrainingReturn(p),
			trainingKind=kind,tool=tool,toolName=tool and tool.Name or nil,wasTraining=next(required)~=nil,stats=required}
		ctrl.Ready=false
		status("Pulando antes de equipar o time de dano...")
		hum.Jump=true;hum.Sit=false;hum:ChangeState(Enum.HumanoidStateType.Jumping);hum:UnequipTools()
		task.wait(.18);if abort and abort()then return false end
		if kind=="Esteira"then
			root.CFrame=root.CFrame+Vector3.new(12,12,0);root.AssemblyLinearVelocity=Vector3.zero
		end
		if not waitFor(function()
			local mount=p:FindFirstChild("machineInUse");local belt=p:FindFirstChild("treadmillInUse")
			return hum.SeatPart==nil and char:GetAttribute("MachineStandingMount")~=true
				and char:GetAttribute("MachineScaleFrozen")~=true and(not mount or mount.Value==nil)and(not belt or belt.Value==nil)
		end,3,abort)then status("Aguardando sair da máquina ou esteira antes de ir ao boss.");return false end
		if not switchDamagePets(team,abort,options and options.UnequipBeforeJump)then
			status("O jogo ainda não confirmou o time de dano completo.");return false
		end
		if aura and not auraAction(aura,abort)then status("Aura de dano não confirmada.");return false end
		if abort and abort()then return false end
		ctrl.Ready=true;status("Time de dano confirmado // "..#team.." pets // retorno: "..kind)
		return true
	end
	function ctrl.Restore(abort)
		ctrl.Ready=false
		local saved=ctrl.Snapshot;if not saved then return true end
		if not refreshDependencies()then status("Aguardando dados para restaurar o time anterior.");return false end
		status("Voltando ao local anterior antes de restaurar o time...")
		local root,hum
		if not waitFor(function()
			local char=p.Character;root=char and char:FindFirstChild("HumanoidRootPart");hum=char and char:FindFirstChildOfClass("Humanoid")
			return root and hum and hum.Health>0
		end,12,abort)then return false end
		root.Anchored=false;hum.PlatformStand=false;hum:UnequipTools()
		root.CFrame=saved.position;root.AssemblyLinearVelocity=Vector3.zero;root.AssemblyAngularVelocity=Vector3.zero
		task.wait(.25)
		if not switchDamagePets(saved.pets,abort,false)then status("Time anterior ainda não confirmado.");return false end
		if not auraAction(saved.aura,abort)then return false end
		local final=equipped();if not final or #final~=#saved.pets then return false end
		if(root.Position-saved.position.Position).Magnitude>15 then root.CFrame=saved.position end
		if saved.trainingKind=="Ferramenta"then
			local char=p.Character;local backpack=p:FindFirstChild("Backpack")
			local tool=saved.tool
			if not tool or not tool.Parent then tool=char:FindFirstChild(saved.toolName)or(backpack and backpack:FindFirstChild(saved.toolName))end
			if not tool or not tool:IsA("Tool")then status("Time restaurado; ferramenta anterior não encontrada.");return false end
			if tool.Parent~=char then hum:EquipTool(tool)end
			if not waitFor(function()return tool.Parent==char end,1,abort)then return false end
			-- Restore only this exact activity; do not start a new auto-farm loop.
			if saved.wasTraining then pcall(function()tool:Activate()end)end
		end
		if saved.trainingReturn and not Core:RestoreTrainingReturn(p,saved.trainingReturn,abort)then
			status("Time anterior confirmado; retomada do treino pendente.");return false
		end
		ctrl.Snapshot=nil;ctrl.Returned=saved
		status("Local, pets e aura anteriores restaurados.")
		return true
	end
	function ctrl.VerifyTraining()
		local saved=ctrl.Returned;if not saved then return end
		ctrl.Returned=nil;local token=serial
		Core:StartWorker("Farms.BossTeam.Verify",function(isAlive)
			local previous=stats();local gains=0;local deadline=os.clock()+8;local interacted=false
			status("Verificando retomada do treino // máximo 8s")
			while isAlive()and token==serial and not ctrl.Snapshot and os.clock()<deadline do
				local current=stats();local positive=false
				for key,value in pairs(current)do
					if previous[key]and value>previous[key]and(next(saved.stats)==nil or saved.stats[key])then positive=true end
				end
				if positive then gains+=1 end;previous=current
				if gains>=2 then status("Treino retomado // ganhos de status confirmados.");return end
				if saved.trainingKind=="Esteira"then
					-- Return to the same belt. The game's contact detector owns
					-- treadmillInUse; do not press E and accidentally mount a nearby machine.
					local belt=p:FindFirstChild("treadmillInUse")
					local char=p.Character;local root=char and char:FindFirstChild("HumanoidRootPart")
					if not interacted and root and saved.treadmill and saved.treadmill.Parent
						and(not belt or belt.Value~=saved.treadmill)then
						interacted=true;root.CFrame=saved.position
					end
				elseif saved.trainingKind=="Máquina"and not interacted and saved.machine and saved.machine.Parent then
					interacted=true
					local char=p.Character;local hum=char and char:FindFirstChildOfClass("Humanoid")
					local mounted=hum and(hum.SeatPart==saved.machine or saved.machine.Occupant==hum or char:GetAttribute("MachineStandingMount")==true or char:GetAttribute("MachineScaleFrozen")==true)
					if not mounted then
						-- Use the game's normal input route. Calling a GUI connection
						-- directly can inherit an incompatible thread capability or
						-- block this verifier inside a server invocation.
						pcall(function()
							local vim=game:GetService("VirtualInputManager")
							vim:SendKeyEvent(true,Enum.KeyCode.E,false,game);task.wait(.1)
							vim:SendKeyEvent(false,Enum.KeyCode.E,false,game)
						end)
					end
				end
				task.wait(.2)
			end
			if isAlive()and token==serial and not ctrl.Snapshot then status("Time restaurado; ganhos ainda não confirmados. Auto Boss continua monitorando.")end
		end)
	end
	local performRestore=ctrl.Restore
	function ctrl.Restore(abort)
		if ctrl.Restoring then return false end
		ctrl.Restoring=true
		local ok,result=pcall(performRestore,abort)
		ctrl.Restoring=false
		if not ok then status("Erro na restauração do time; tentativa pendente.");warn("[ARASAKA BOSS TEAM RESTORE]",result)end
		return ok and result==true
	end
	Core:AddCleanup("BossDamageTeam",function()serial+=1;Core:StopWorker("Farms.BossTeam.Observe");Core:StopWorker("Farms.BossTeam.Verify")end)
	return ctrl
end

	DamageTeam=MountBossDamageTeam(Core,player,function(message)
		pcall(function()if bossTeamStatus.Parent then bossTeamStatus.Text=message end end)
	end)
	end)()
	local normalBossChestClaimed=false
	local normalBossChestRequestedAt=-math.huge
	local refusedBossChestPrompts=setmetatable({}, {__mode="k"})
	local BossReward={Cycle=0,Claimed=false,Awaiting=false,RequestedAt=-math.huge}
	local normalBossConfig={}
	pcall(function()normalBossConfig=require(ReplicatedStorage.shared.config.BossEventConfig)end)
	local function updateDamageTeamButton()DamageTeam.Enabled=true end
	bossTeamStatus.Text="Time de dano automático // ao terminar, restaura o time e o treino anteriores."
	local function restoreBossFarm(abort)
		if DamageTeam.Snapshot then return DamageTeam.Restore(abort)end
		return RestoreFarmContext(abort)
	end
	local function beginBossRewardCycle(target,mode)
		BossReward={Cycle=BossReward.Cycle+1,Target=target,Mode=mode,Claimed=false,Awaiting=false,RequestedAt=-math.huge}
		Core.BossRewardCycle=BossReward
		normalBossChestClaimed=false;normalBossChestRequestedAt=-math.huge
		Core.LastBossCycle=nil
	end
	local function confirmBossReward(chest)
		if not autoFarmActive or BossReward.Mode~=bossEventMode then return end
		if typeof(chest)=="Instance"and BossReward.Chest and chest~=BossReward.Chest then return end
		if os.clock()-BossReward.RequestedAt>10 then return end
		BossReward.Claimed=true
		normalBossChestClaimed=true
	end
	local rewardConnections={}
	local function bindBossRewardEvents()
		local remotes=ReplicatedStorage:FindFirstChild("rEvents");if not remotes then return end
		for _,entry in ipairs({{Mode="Normal",Name=normalBossConfig.CHEST_OPENED_EVENT_NAME or"bossChestOpenedEvent"}})do
			local remote=remotes:FindFirstChild(entry.Name)
			if remote and remote:IsA("RemoteEvent")and not rewardConnections[remote]then
				rewardConnections[remote]=Core:TrackConnection("BossDamageTeam",remote.OnClientEvent:Connect(function(chest)
					if entry.Mode==bossEventMode then confirmBossReward(chest)end
				end))or true
			end
		end
	end
	bindBossRewardEvents()
	-- Only fresh warnings belonging to an actual request may end this cycle.
	local function observeBossRewardRefusal(label)
		if not label:IsA("TextLabel") or label.Name~="areaWarningLabel" then return end
		local function changed()
			if not BossReward.Awaiting or BossReward.Claimed or BossReward.RequestedAt==-math.huge then return end
			if os.clock()-BossReward.RequestedAt>5 or not label.Visible or label.TextTransparency>=1 then return end
			local text=string.lower(label.ContentText or label.Text)
			if text:find("you already claimed this boss reward",1,true) then
				BossReward.Unavailable=true
				if BossReward.Prompt then refusedBossChestPrompts[BossReward.Prompt]=true end
				BossReward.UnavailableReason="already_claimed_other_server"
				bossTeamStatus.Text="Recompensa já coletada em outro servidor // retornando à farm."
			end
		end
		for _,property in ipairs({"Text","Visible","TextTransparency"}) do
			Core:TrackConnection("BossDamageTeam",label:GetPropertyChangedSignal(property):Connect(changed))
		end
	end
	local bossWarningGui=player:FindFirstChildOfClass("PlayerGui")
	if bossWarningGui then
		for _,label in ipairs(bossWarningGui:GetDescendants()) do observeBossRewardRefusal(label) end
		Core:TrackConnection("BossDamageTeam",bossWarningGui.DescendantAdded:Connect(observeBossRewardRefusal))
	end
	local function bossRewardUnavailable()
		if BossReward.Unavailable then return true end
		if not BossReward.Awaiting or os.clock()-(BossReward.WaitStarted or os.clock())<8 then return false end
		if bossEventMode=="Normal"then
			local eligible=player:GetAttribute(normalBossConfig.CHEST_ELIGIBLE_ATTRIBUTE or"BossChestEligible")
			local pending=player:GetAttribute(normalBossConfig.CHEST_PENDING_ATTRIBUTE or"BossChestPending")
			if eligible==false and pending~=true then
				bossTeamStatus.Text="Boss concluído; o jogo não liberou baú para esta conta. Retornando à farm."
				return true
			end
		end
		return false
	end
	local holdNearBossChest,setNoclip
	local function collectBossChest(shouldAbort)
		if shouldAbort and shouldAbort()then return false end
		bindBossRewardEvents()
		if BossReward.Cancelled or BossReward.Unavailable then return false end
		if BossReward.Claimed then return true end
		-- A previous chest must not interrupt a live fight or become this cycle's reward.
		if not BossReward.Awaiting then return false end
		if bossEventMode=="Normal"and normalBossChestClaimed then BossReward.Claimed=true;return true end
		local prompt=getActiveBossChestPrompt()
		if not prompt or not prompt.Parent or not prompt.Enabled then return false end
		local chest=prompt:FindFirstAncestorOfClass("Model")
		if chest and chest:GetAttribute(normalBossConfig.CHEST_EMERGING_ATTRIBUTE or"BossChestEmerging")==true then return false end
		BossReward.Chest=chest
		BossReward.Prompt=prompt
		if not holdNearBossChest()then return false end
		local char=player.Character;local root=char and char:FindFirstChild("HumanoidRootPart")
		local position=getPromptPosition(prompt)
		local range=tonumber(prompt.MaxActivationDistance)or 40
		if not root or not position or(root.Position-position).Magnitude>range then return false end
		if os.clock()-BossReward.RequestedAt<.8 then return false end
		local cycle=BossReward.Cycle
		BossReward.RequestedAt=os.clock()
		normalBossChestRequestedAt=BossReward.RequestedAt
		root.Anchored=false
		task.wait(.3)
		if(shouldAbort and shouldAbort())or cycle~=BossReward.Cycle or player.Character~=char or not prompt.Parent or not prompt.Enabled then return false end
		pressEChest(math.max(.1,(tonumber(prompt.HoldDuration)or 0)+.1))
		if shouldAbort and shouldAbort()then return false end
		task.wait(.25)
		if BossReward.Unavailable or (shouldAbort and shouldAbort()) then return false end
		if not BossReward.Claimed and fireproximityprompt then pcall(function()fireproximityprompt(prompt)end)end
		return BossReward.Claimed
	end
	local function holdBossTransition()
		local char=player.Character;local hum=char and char:FindFirstChildOfClass("Humanoid");local root=char and char:FindFirstChild("HumanoidRootPart")
		if not root or not hum or hum.Health<=0 then return false end
		root.Anchored=false;hum.PlatformStand=false;hum.AutoRotate=true;hum.Sit=false
		root.AssemblyAngularVelocity=Vector3.zero
		return true
	end
	local function chooseBossChestApproach(center, size, promptPos, currentPos, range)
		-- Circumscribed horizontal radius keeps the player outside even when the
		-- chest is rotated. Only candidates inside the prompt's real range count.
		local radius = math.sqrt(size.X * size.X + size.Z * size.Z) * 0.5 + 3
		local best, bestDistance = nil, math.huge
		for index = 0, 7 do
			local angle = index * math.pi / 4
			local candidate = center + Vector3.new(math.cos(angle) * radius, 2.5, math.sin(angle) * radius)
			if (candidate - promptPos).Magnitude <= range then
				local distance = (candidate - currentPos).Magnitude
				if distance < bestDistance then best, bestDistance = candidate, distance end
			end
		end
		return best
	end
	holdNearBossChest = function()
		if BossReward.Cancelled then return false end
		local prompt=getActiveBossChestPrompt();local promptPos=prompt and getPromptPosition(prompt)
		local char=player.Character;local hum=char and char:FindFirstChildOfClass("Humanoid");local root=char and char:FindFirstChild("HumanoidRootPart")
		if not root or not hum or hum.Health<=0 then return false end
		Core:SetBossInverted("Normal",false)
		setNoclip(false)
		holdBossTransition()
		if not promptPos or not prompt.Enabled then return false end
		local chest=prompt:FindFirstAncestorOfClass("Model")
		local range=tonumber(prompt.MaxActivationDistance)or 40
		local approach=BossReward.Approach
		if not approach or approach.Prompt~=prompt or approach.Character~=char or(root.Position-approach.Position).Magnitude>8 then
			local center,size=promptPos,Vector3.new(8,6,8)
			if chest then local ok,bounds,dimensions=pcall(function()return chest:GetBoundingBox()end);if ok then center,size=bounds.Position,dimensions end end
			if(center-promptPos).Magnitude>range*.5 then center=promptPos end
			-- Reward preview WorldModels can inflate bounds; never teleport outside prompt range.
			size=Vector3.new(math.min(size.X,range),size.Y,math.min(size.Z,range))
			local stand=chooseBossChestApproach(center,size,promptPos,root.Position,range)
			if not stand then stand=promptPos+Vector3.new(math.min(8,range*.4),0,0)end
			local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude
			params.FilterDescendantsInstances=chest and{char,chest}or{char};params.RespectCanCollide=true
			local ground=workspace:Raycast(Vector3.new(stand.X,promptPos.Y+35,stand.Z),Vector3.new(0,-250,0),params)
			if not ground or ground.Material==Enum.Material.Water or ground.Normal.Y<.5 then
				bossTeamStatus.Text="Aguardando uma posição firme ao lado do baú.";return false
			end
			stand=Vector3.new(stand.X,ground.Position.Y+hum.HipHeight+root.Size.Y*.5+.1,stand.Z)
			if(stand-promptPos).Magnitude>range then return false end
			approach={Prompt=prompt,Character=char,Position=stand};BossReward.Approach=approach
			if hum:GetState()==Enum.HumanoidStateType.Physics or hum:GetState()==Enum.HumanoidStateType.PlatformStanding then hum:ChangeState(Enum.HumanoidStateType.GettingUp)end
			root.CFrame=CFrame.lookAt(stand,Vector3.new(promptPos.X,stand.Y,promptPos.Z))
			root.AssemblyLinearVelocity=Vector3.zero
		end
		-- Leave physics unanchored so the server receives the settled character position.
		root.AssemblyAngularVelocity=Vector3.zero
		bossTeamStatus.Text="Ao lado do baú // aguardando confirmação da recompensa."
		return true
	end
	local function releaseBossChestHold()
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then
			root.Anchored = false
		end
	end
	local function getNormalBossTargetPosition()
		local events = workspace:FindFirstChild("Events")
		if not events then return nil end
		local bossArena = events:FindFirstChild("BossArena")
		if not bossArena then return nil end
		local targetBosses = {"Boss1", "Boss2", "Boss3", "Boss4", "Boss5", "Boss6", "BossAdmin", "BossRainbow"}
		local sawNamedBoss = false
		for _, bossName in ipairs(targetBosses) do
			local bossObj = bossArena:FindFirstChild(bossName)
			if bossObj then
				sawNamedBoss = true
				if isBossAllowedBySelection(bossName) then
					if bossObj:IsA("Model") then
						local humanoid = bossObj:FindFirstChildOfClass("Humanoid")
						local health=tonumber(bossObj:GetAttribute("Health"))
						if (health==nil or health>0)and bossObj:GetAttribute("BossEmerging")~=true and(not humanoid or humanoid.Health>0)then
							local part = bossObj.PrimaryPart or bossObj:FindFirstChild("HumanoidRootPart") or bossObj:FindFirstChild("Head") or bossObj:FindFirstChildOfClass("BasePart")
							if part then
								return part.Position, bossObj
							end
						end
					elseif bossObj:IsA("BasePart") then
						local parentHumanoid = bossObj.Parent and bossObj.Parent:FindFirstChildOfClass("Humanoid")
						if not parentHumanoid or parentHumanoid.Health > 0 then return bossObj.Position, bossObj end
					end
				end
			end
		end
		return nil
	end
	local function getBossTargetPosition()
		return getNormalBossTargetPosition()
	end
	local bossCollisionStates = setmetatable({}, {__mode = "k"})
	setNoclip=function(_)
		-- Boss combat never disables collisions. Clear any legacy collision override.
		if noclipConnection then noclipConnection:Disconnect();noclipConnection=nil end
		for part,original in pairs(bossCollisionStates)do
			if part.Parent then part.CanCollide=original end
			bossCollisionStates[part]=nil
		end
	end
	local damageCharacterConnection = nil
	local damageCount = 0
	local function disconnectBossDamageChecks()
		Core:StopWorker("Farms.BossDamage")
		if damageCharacterConnection then
			damageCharacterConnection:Disconnect()
			damageCharacterConnection = nil
		end
	end
	local function bindBossDamageCheck()
		 
		 
		Core:ResetBossAltitude("Normal", true)
	end
	local function jumpBeforeFarmReturn()
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not hum or not root or hum.Health <= 0 then return false end
		hum.Sit = false
		hum.Jump = true
		pcall(function()
			hum:ChangeState(Enum.HumanoidStateType.Jumping)
		end)
		local v = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(v.X, math.max(v.Y, 28), v.Z)
		task.wait(0.18)
		return true
	end
	local bossCycleInArena = false
	local bossReturnDeadline = nil
	local bossChestCollected = false
	local bossFarmPauseSnapshot = nil
	getBossTargetForFarm = function()
		if Core.HarvestBossBusy then
			local target=Core.HarvestBossTarget
			if target and target.Parent and (tonumber(target:GetAttribute("Health"))or 0)>0 and target:GetAttribute("BossEmerging")~=true then
				local part=target:FindFirstChild("Boss")or target.PrimaryPart or target:FindFirstChild("HumanoidRootPart")
				if part then return part.Position,target end
			end
			return nil
		end
		return getBossTargetPosition()
	end
	BossAutoEnabled = function() return autoFarmActive and bossEventMode == "Normal" end
	BossPriorityNow = function()
		if not autoFarmActive then return false end
		if bossReturnDeadline or Core.BossReturnPending then return true, "returning" end
		local position, boss = getBossTargetForFarm()
		if position and boss and boss.Parent then
			local health = tonumber(boss:GetAttribute("Health"))
			local humanoid = boss:FindFirstChildOfClass("Humanoid")
			if not humanoid and boss:IsA("BasePart") then
				humanoid = boss.Parent:FindFirstChildOfClass("Humanoid")
			end
			if (health and health > 0) or (health == nil and humanoid and humanoid.Health > 0) then
				return true, "live"
			end
		end
		if Core.BossFarmPaused then return true, "returning" end
		return false
	end
	local function resetBossCycleState()
		Core:SetBossInverted("Normal", false)
		bossCycleInArena = false
		bossReturnDeadline = nil
		bossChestCollected = false
		releaseBossChestHold()
	end
	local function pauseAllFarmsForBoss()
		Core.BossFarmPaused=true
		if bossFarmPauseSnapshot then return end
		pcall(CaptureBossReturnContext)
		bossFarmPauseSnapshot = {
			nativeAutoLift=player:GetAttribute("AutoLiftEnabled"),nativeAutoRebirth=player:GetAttribute("AutoRebirthEnabled"),
			target = targetRebirthActive,
			custom = customRebirthActive,
			autoReps = autoRepsActive,
			unified = autoUnifiedFarmActive,
			overlord = overlordRebirthActive,
			farmOp = farmOpActive,
			mainStrengthOp = mainStrengthOpActive,
			travar = travarLocalActive,
		}
		player:SetAttribute("AutoLiftEnabled",false);player:SetAttribute("AutoRebirthEnabled",false)
		for _, workerName in ipairs({
			"Farms.TargetRebirth",
			"Farms.CustomRebirth",
			"Farms.AutoReps",
			"Farms.AutoUnified",
			"Farms.TrainingWatchdog",
			"Farms.Overlord",
			"Farms.FarmOp",
			"Farms.MainStrengthOp",
		}) do
			Core:StopWorker(workerName)
		end
		if lockConnection then
			lockConnection:Disconnect()
			lockConnection = nil
		end
		 
	end
	local function resumeAllFarmsAfterBoss()
		Core.BossFarmPaused=false
		local snapshot = bossFarmPauseSnapshot
		bossFarmPauseSnapshot = nil
		if not snapshot then return end
		player:SetAttribute("AutoLiftEnabled",snapshot.nativeAutoLift);player:SetAttribute("AutoRebirthEnabled",snapshot.nativeAutoRebirth)
		if FarmQuestPaused then return end
		if snapshot.target and targetRebirthActive and startTargetRebirthWorker then
			startTargetRebirthWorker()
		end
		if snapshot.custom and customRebirthActive and startCustomRebirthWorker then
			startCustomRebirthWorker()
		end
		if snapshot.autoReps and autoRepsActive and startAutoRepsWorker then
			startAutoRepsWorker()
		end
		if snapshot.unified and autoUnifiedFarmActive and startUnifiedFarmWorker then
			startUnifiedFarmWorker()
		end
		if snapshot.overlord and overlordRebirthActive and startOverlordWorker then
			startOverlordWorker()
		end
		if snapshot.farmOp and farmOpActive and startFarmOp then
			startFarmOp()
		end
		if snapshot.mainStrengthOp and mainStrengthOpActive and startMainStrengthOp then
			startMainStrengthOp()
		end
		if snapshot.travar and travarLocalActive then
			local char = player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			lockedCFrame = root and root.CFrame or lockedCFrame
			if lockConnection then
				lockConnection:Disconnect()
			end
			lockConnection = RunService.RenderStepped:Connect(function()
				if not travarLocalActive or not Core:IsAlive() then
					if lockConnection then
						lockConnection:Disconnect()
						lockConnection = nil
					end
					return
				end
				local c = player.Character
				local r = c and c:FindFirstChild("HumanoidRootPart")
				if r and lockedCFrame then
					if not Core.MasteryRunning then r.CFrame = lockedCFrame end
					r.AssemblyLinearVelocity = Vector3.zero
					r.AssemblyAngularVelocity = Vector3.zero
				end
			end)
		end
		refreshTrainingWatchdog()
		 
	end
	local function startBossFarmRuntime()
		bossRuntimeEpoch += 1
		local runtimeEpoch = bossRuntimeEpoch
		Core:StopWorker("Farms.BossPosition")
		Core:StopWorker("Farms.BossAttack")
		resetBossCycleState()
		Core:StartWorker("Farms.BossPosition", function(isAlive)
			local function stopped()
				return not isAlive() or not autoFarmActive or FarmQuestPaused or runtimeEpoch ~= bossRuntimeEpoch
			end
			local lastBossSeen = false
			local lastBossObject = nil
			while not stopped() do
				if not bossCycleInArena and(Core.MasteryTravelling or Core.MasteryReturning)then task.wait(.2);continue end
				if not bossCycleInArena and not bossReturnDeadline then
					local prompt=getActiveBossChestPrompt()
					local pendingValue=player:GetAttribute(normalBossConfig.CHEST_PENDING_ATTRIBUTE or"BossChestPending")
					local pending = bossEventMode == "Normal" and pendingValue == true
					if prompt and not refusedBossChestPrompts[prompt] and(pending)then
						pauseAllFarmsForBoss();beginBossRewardCycle(nil,bossEventMode)
						BossReward.Prompt = prompt
						bossCycleInArena=true;BossReward.Awaiting=true;BossReward.WaitStarted=os.clock()
						bossReturnDeadline=os.clock()+45
					end
				end
				if not getBossTargetForFarm() then Core:SetBossInverted("Normal", false) end
				if collectBossChest(stopped) then
					bossChestCollected = true
				end
				if stopped() then return end
				local character = player.Character
				local hrp = character and character:FindFirstChild("HumanoidRootPart")
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if hrp and humanoid and humanoid.Health > 0 then
					-- A newly spawned selected boss takes priority over chest wait.
					local targetPos, targetObject = getBossTargetForFarm()
					-- Finish reward and return before a newly spawned boss takes over.
					if bossReturnDeadline then
						Core:SetBossInverted("Normal", false)
						BossDamageHudState.BossAlive = false
						holdNearBossChest()
						if collectBossChest(stopped) then
							bossChestCollected = true
						end
						if stopped() then return end
						if DamageTeam.Enabled and bossEventMode=="Normal"and not normalBossChestClaimed and getActiveBossChestPrompt()then
							local chest=getActiveBossChestPrompt()
							if not chest:GetAttribute("ArasakaTeamWaitStarted")then chest:SetAttribute("ArasakaTeamWaitStarted",os.clock())end
							if os.clock()-chest:GetAttribute("ArasakaTeamWaitStarted")<30 then bossReturnDeadline=math.max(bossReturnDeadline,os.clock()+1)end
						end
						local rewardFinished = bossChestCollected or bossRewardUnavailable()
						if rewardFinished or os.clock() >= bossReturnDeadline then
							if not rewardFinished then
								holdNearBossChest()
								if collectBossChest(stopped) then
									bossChestCollected = true
								end
							end
							if stopped() then return end
							holdBossTransition()
							setNoclip(false)
							local restored=restoreBossFarm(function()
								return stopped()
							end)
							if not restored then
								bossReturnDeadline=os.clock()+2
								task.wait(.5)
								continue
							end
							if stopped() then return end
							local previousPrompt = BossReward.Prompt
							if previousPrompt and bossEventMode == "Normal" then refusedBossChestPrompts[previousPrompt] = true end
							Core.LastBossCycle={Target=BossReward.Target,Mode=BossReward.Mode,Claimed=bossChestCollected,UnavailableReason=BossReward.UnavailableReason,
								Returned=true,FinishedAt=os.clock(),Cycle=BossReward.Cycle}
							releaseBossChestHold()
							resetBossCycleState()
							resumeAllFarmsAfterBoss()
							DamageTeam.VerifyTraining()
							lastBossSeen=false;lastBossObject=nil
						end
					else
						BossDamageHudState.BossAlive = targetPos ~= nil
						BossDamageHudState.Mode = bossEventMode
						BossDamageHudState.Target = targetObject
						if targetPos then
							if lastBossObject ~= targetObject then Core:SetBossInverted("Normal", false) end
							lastBossObject = targetObject
							if not lastBossSeen then
								 
								lastBossSeen = true
							end
							if not bossCycleInArena then
								bossCycleInArena = true
								bossChestCollected = false
								pauseAllFarmsForBoss()
								beginBossRewardCycle(targetObject,bossEventMode)
								if not DamageTeam.Prepare(stopped)then
										local restored=restoreBossFarm(function()return not Core:IsAlive()end)
										if restored then resumeAllFarmsAfterBoss();bossCycleInArena=false
										else BossReward.Cancelled=true;bossReturnDeadline=os.clock()end
										task.wait(1);continue
								end
								jumpBeforeFarmReturn()
								if stopped() then return end
							end
							releaseBossChestHold()
							setNoclip(true)
							currentOffsetY = Core:UpdateBossAltitude("Normal", humanoid, targetObject, 45)
							hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, currentOffsetY, 0))
							Core:SetBossInverted("Normal", true)
							hrp.AssemblyLinearVelocity = Vector3.zero
							hrp.AssemblyAngularVelocity = Vector3.zero
						elseif bossCycleInArena then
							if lastBossSeen then
								 
								lastBossSeen = false
							end
							local pending = player:GetAttribute(normalBossConfig.CHEST_PENDING_ATTRIBUTE or "BossChestPending") == true
							local normalPrompt = bossEventMode == "Normal" and getActiveBossChestPrompt()
							local waitForReward = (pending or normalPrompt) and 45 or 6
							bossReturnDeadline = os.clock() + waitForReward
							BossReward.Awaiting=true;BossReward.WaitStarted=os.clock()
							holdNearBossChest()
							if collectBossChest(stopped) then
								bossChestCollected = true
							end
						else
							BossDamageHudState.BossAlive = false
							setNoclip(false)
						end
					end
				end
				if not humanoid or humanoid.Health <= 0 then Core:SetBossInverted("Normal", false) end
				RunService.Heartbeat:Wait()
			end
			if runtimeEpoch ~= bossRuntimeEpoch or not isAlive() then return end
			Core:SetBossInverted("Normal", false)
			BossDamageHudState.BossAlive = false
			releaseBossChestHold()
			setNoclip(false)
			resumeAllFarmsAfterBoss()
		end)
		Core:StartWorker("Farms.BossAttack", function(isAlive)
			local useLeftHand = true
			while isAlive() and autoFarmActive and not FarmQuestPaused do
				if bossCycleInArena and not bossReturnDeadline and DamageTeam.Ready then
					local targetPos = getBossTargetForFarm()
					if targetPos then
						local character = player.Character
						local humanoid = character and character:FindFirstChildOfClass("Humanoid")
						if humanoid and humanoid.Health > 0 then
							local punchTool = equipPunch()
							if punchTool then
								pcall(function() punchTool:Activate() end)
							end
							local event = getMuscleEvent()
							if event then
								local hand = useLeftHand and "leftHand" or "rightHand"
								pcall(function()
									event:FireServer("punch", hand)
								end)
								useLeftHand = not useLeftHand
							end
							queueBossWeight(function()
								return isAlive() and autoFarmActive and not FarmQuestPaused
									and bossCycleInArena and not bossReturnDeadline
									and getBossTargetForFarm() ~= nil
							end)
						end
					end
				end
				task.wait(0.1)
			end
		end)
		if not Core:IsWorkerRunning("Farms.BossSupervisor") then
			Core:StartWorker("Farms.BossSupervisor", function(isAlive)
				while isAlive() and autoFarmActive do
					task.wait(0.5)
					if not isAlive() or not autoFarmActive then break end
					if not FarmQuestPaused and (not Core:IsWorkerRunning("Farms.BossPosition")
						or not Core:IsWorkerRunning("Farms.BossAttack")) then
						startBossFarmRuntime()
					end
				end
			end)
		end
	end
	local function refreshBossConfigButtonText()
		local count = 0
		for _, key in ipairs({"Boss1", "Boss2", "Boss3", "Boss4", "Boss5", "Admin"}) do
			if BossSelection[key] then count += 1 end
		end
		if count == 6 then
			btnBossConfig.Text = "CONFIGURAR BOSSES ⚙️ // TODOS"
		elseif count == 0 then
			btnBossConfig.Text = "CONFIGURAR BOSSES ⚙️ // NENHUM"
		else
			btnBossConfig.Text = string.format("CONFIGURAR BOSSES ⚙️ // %d/6", count)
		end
	end
	local function openBossSelectionMenu()
		local old = targetGui:FindFirstChild("ArasakaBossSelection_Gui")
		if old then old:Destroy() end
		local gui = Instance.new("ScreenGui", targetGui)
		gui.AutoLocalize = false
		gui.Name = "ArasakaBossSelection_Gui"
		gui.IgnoreGuiInset = true
		gui.ResetOnSpawn = false
		gui.DisplayOrder = 7000
		local shade = Instance.new("TextButton", gui)
		shade.Size = UDim2.fromScale(1, 1)
		shade.BackgroundColor3 = Color3.new(0, 0, 0)
		shade.BackgroundTransparency = 0.30
		shade.BorderSizePixel = 0
		shade.Text = ""
		shade.AutoButtonColor = false
		local panel = Instance.new("Frame", gui)
		panel.AnchorPoint = Vector2.new(0.5, 0.5)
		panel.Position = UDim2.fromScale(0.5, 0.5)
		panel.Size = UDim2.new(0, 430, 0, 438)
		panel.BackgroundColor3 = Color3.fromRGB(7, 7, 7)
		panel.BorderSizePixel = 0
		Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 5)
		local ps = Instance.new("UIStroke", panel)
		ps.Color = Color3.fromRGB(150, 25, 25)
		ps.Thickness = 1
		if UserInputService.TouchEnabled then
			local popupScale = Instance.new("UIScale", panel)
			local cam = workspace.CurrentCamera
			local vx = cam and cam.ViewportSize.X or 1280
			local vy = cam and cam.ViewportSize.Y or 720
			popupScale.Scale = math.clamp(math.min(vx / 850, vy / 620), 0.72, 1)
		end
		local topLine = Instance.new("Frame", panel)
		topLine.Size = UDim2.new(1, 0, 0, 3)
		topLine.BackgroundColor3 = Color3.fromRGB(236, 64, 88)
		topLine.BorderSizePixel = 0
		local logo = Instance.new("ImageLabel", panel)
		logo.Size = UDim2.new(0, 32, 0, 32)
		logo.Position = UDim2.new(0, 15, 0, 14)
		logo.BackgroundTransparency = 1
		logo.Image = "rbxassetid://132397224962668"
		logo.ScaleType = Enum.ScaleType.Fit
		local title = Instance.new("TextLabel", panel)
		title.Size = UDim2.new(1, -105, 0, 24)
		title.Position = UDim2.new(0, 56, 0, 10)
		title.BackgroundTransparency = 1
		title.Text = "ARASAKA // SELEÇÃO DE BOSSES"
		title.TextColor3 = Color3.fromRGB(244, 247, 252)
		title.Font = Enum.Font.GothamBlack
		title.TextSize = 13
		title.TextXAlignment = Enum.TextXAlignment.Left
		local sub = Instance.new("TextLabel", panel)
		sub.Size = UDim2.new(1, -105, 0, 17)
		sub.Position = UDim2.new(0, 56, 0, 33)
		sub.BackgroundTransparency = 1
		sub.Text = "MARQUE QUAIS BOSSES O AUTO BOSS PODE FARMAR"
		sub.TextColor3 = Color3.fromRGB(145, 40, 40)
		sub.Font = Enum.Font.Code
		sub.TextSize = 8
		sub.TextXAlignment = Enum.TextXAlignment.Left
		local close = Instance.new("TextButton", panel)
		close.Size = UDim2.new(0, 30, 0, 30)
		close.Position = UDim2.new(1, -42, 0, 12)
		close.BackgroundColor3 = Color3.fromRGB(22, 12, 12)
		close.BorderSizePixel = 0
		close.Text = "×"
		close.TextColor3 = Color3.fromRGB(220, 60, 60)
		close.Font = Enum.Font.GothamBold
		close.TextSize = 18
		Instance.new("UICorner", close).CornerRadius = UDim.new(0, 4)
		local separator2 = Instance.new("Frame", panel)
		separator2.Size = UDim2.new(1, -28, 0, 1)
		separator2.Position = UDim2.new(0, 14, 0, 59)
		separator2.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
		separator2.BorderSizePixel = 0
		local list = Instance.new("Frame", panel)
		list.Position = UDim2.new(0, 14, 0, 70)
		list.Size = UDim2.new(1, -28, 0, 276)
		list.BackgroundTransparency = 1
		local ll = Instance.new("UIListLayout", list)
		ll.Padding = UDim.new(0, 5)
		ll.SortOrder = Enum.SortOrder.LayoutOrder
		local rows = {
			{key = "Boss1", label = "COMUM", internal = "Boss1"},
			{key = "Boss2", label = "RARO", internal = "Boss2"},
			{key = "Boss3", label = "ÉPICO", internal = "Boss3"},
			{key = "Boss4", label = "LENDÁRIO", internal = "Boss4"},
			{key = "Boss5", label = "MÍSTICO", internal = "Boss5"},
			{key = "Admin", label = "ADMIN", internal = "BossAdmin / BossRainbow"},
		}
		local rowButtons = {}
		local function repaintRow(row, button, status)
			local enabled = BossSelection[row.key] == true
			button.BackgroundColor3 = enabled and Color3.fromRGB(28, 85, 28) or Color3.fromRGB(14, 14, 14)
			status.Text = enabled and "ATIVO  ✓" or "IGNORAR  ×"
			status.TextColor3 = enabled and Color3.fromRGB(125, 255, 125) or Color3.fromRGB(220, 75, 75)
		end
		for i, row in ipairs(rows) do
			local b = Instance.new("TextButton", list)
			b.LayoutOrder = i
			b.Size = UDim2.new(1, 0, 0, 41)
			b.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
			b.BorderSizePixel = 0
			b.Text = ""
			b.AutoButtonColor = false
			Instance.new("UICorner", b).CornerRadius = UDim.new(0, 3)
			local bs = Instance.new("UIStroke", b)
			bs.Color = Color3.fromRGB(48, 48, 48)
			bs.Thickness = 1
			local name = Instance.new("TextLabel", b)
			name.Size = UDim2.new(0.58, 0, 1, 0)
			name.Position = UDim2.new(0, 12, 0, 0)
			name.BackgroundTransparency = 1
			name.Text = row.label .. "  //  " .. row.internal
			name.TextColor3 = Color3.fromRGB(244, 247, 252)
			name.Font = Enum.Font.GothamBold
			name.TextSize = 11
			name.TextXAlignment = Enum.TextXAlignment.Left
			local status = Instance.new("TextLabel", b)
			status.Size = UDim2.new(0.35, -12, 1, 0)
			status.Position = UDim2.new(0.65, 0, 0, 0)
			status.BackgroundTransparency = 1
			status.Font = Enum.Font.Code
			status.TextSize = 11
			status.TextXAlignment = Enum.TextXAlignment.Right
			rowButtons[row.key] = {row = row, button = b, status = status}
			repaintRow(row, b, status)
			b.Activated:Connect(function()
				playClickSound()
				BossSelection[row.key] = not BossSelection[row.key]
				repaintRow(row, b, status)
				refreshBossConfigButtonText()
			end)
		end
		local selectAll = Instance.new("TextButton", panel)
		selectAll.Size = UDim2.new(0.5, -21, 0, 34)
		selectAll.Position = UDim2.new(0, 14, 1, -48)
		selectAll.BackgroundColor3 = Color3.fromRGB(130, 24, 24)
		selectAll.BorderSizePixel = 0
		selectAll.Text = "SELECIONAR TODOS"
		selectAll.TextColor3 = Color3.fromRGB(255, 255, 255)
		selectAll.Font = Enum.Font.GothamBold
		selectAll.TextSize = 10
		Instance.new("UICorner", selectAll).CornerRadius = UDim.new(0, 4)
		local clearAll = Instance.new("TextButton", panel)
		clearAll.Size = UDim2.new(0.5, -21, 0, 34)
		clearAll.Position = UDim2.new(0.5, 7, 1, -48)
		clearAll.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
		clearAll.BorderSizePixel = 0
		clearAll.Text = "LIMPAR SELEÇÃO"
		clearAll.TextColor3 = Color3.fromRGB(220, 220, 220)
		clearAll.Font = Enum.Font.GothamBold
		clearAll.TextSize = 10
		Instance.new("UICorner", clearAll).CornerRadius = UDim.new(0, 4)
		local function repaintAll()
			for key, data in pairs(rowButtons) do
				repaintRow(data.row, data.button, data.status)
			end
			refreshBossConfigButtonText()
		end
		selectAll.Activated:Connect(function()
			playClickSound()
			for _, row in ipairs(rows) do BossSelection[row.key] = true end
			repaintAll()
		end)
		clearAll.Activated:Connect(function()
			playClickSound()
			for _, row in ipairs(rows) do BossSelection[row.key] = false end
			repaintAll()
		end)
		local function closeMenu()
			if gui then gui:Destroy() end
		end
		close.Activated:Connect(closeMenu)
		shade.Activated:Connect(closeMenu)
	end
	btnBossConfig.Activated:Connect(function()
		playClickSound()
		openBossSelectionMenu()
	end)
	refreshBossConfigButtonText()
	local function setBossFarmEnabled(enabled, mode)
		if enabled and Core.BossReturnPending then bossTeamStatus.Text="Aguardando restaurar o time e treino anteriores.";return false end
		DamageTeam.Enabled=true
		autoFarmActive = enabled
		if enabled then bossEventMode = mode else bossRuntimeEpoch += 1 end
		if not enabled then
			btnFarm.Text = "AUTO FARM BOSS: OFF 🔴"
			btnFarm.BackgroundColor3 = Color3.fromRGB(180,30,30)
		end
		BossDamageHudState.AutoBossEnabled = autoFarmActive
		if autoFarmActive then
			currentOffsetY = 45
			damageCount = 0
			disconnectBossDamageChecks()
			bindBossDamageCheck()
			damageCharacterConnection = player.CharacterAdded:Connect(function()
				if autoFarmActive then
					task.wait(0.5)
					bindBossDamageCheck()
				end
			end)
			btnFarm.Text = bossEventMode == "Normal" and "AUTO FARM BOSS: ON 🟢" or "AUTO FARM BOSS: OFF 🔴"
			btnFarm.BackgroundColor3 = bossEventMode == "Normal" and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
			startBossFarmRuntime()
		else
			BossDamageHudState.BossAlive = false
			disconnectBossDamageChecks()
			Core:StopWorker("Farms.BossSupervisor")
			Core:StopWorker("Farms.BossPosition")
			Core:StopWorker("Farms.BossAttack")
			setNoclip(false)
			if bossCycleInArena or bossReturnDeadline then
				pcall(jumpBeforeFarmReturn)
				local ok,restored=pcall(restoreBossFarm,function()return not Core:IsAlive()end)
				if not ok or not restored then
					Core.BossReturnPending=true
					Core:StartWorker("Farms.BossReturnRecovery",function(alive)
						while alive()and Core.BossReturnPending do
							local success,result=pcall(restoreBossFarm,function()return not alive()end)
							if success and result then
								Core.BossReturnPending=false;resetBossCycleState();resumeAllFarmsAfterBoss();DamageTeam.VerifyTraining();return
							end
							task.wait(1)
						end
					end)
					return
				end
			end
			resetBossCycleState()
			resumeAllFarmsAfterBoss()
			DamageTeam.VerifyTraining()
			damageCount = 0
			currentOffsetY = 45
			btnFarm.Text = "AUTO FARM BOSS: OFF 🔴"
			btnFarm.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
		end
		-- OFF never selects another boss mode.
	end

	-- Harvest and manual modes share the same combat, reward and return cycle.
	function Core:RunHarvestBoss(target,cancelled,report)
		cancelled=cancelled or function()return false end
		if self.HarvestBossBusy or FarmQuestPaused or self.BossReturnPending then return false end
		if not target or not target.Parent or(tonumber(target:GetAttribute("Health"))or 0)<=0 then return false end
		self.HarvestBossBusy=true
		local previous={active=autoFarmActive,mode=bossEventMode}
		local success=false
		local ok,err=pcall(function()
			if autoFarmActive then setBossFarmEnabled(false,bossEventMode)end
			if self.BossReturnPending then return end
			self.HarvestBossTarget=target
			DamageTeam.Enabled=true
			setBossFarmEnabled(true,"Normal")
			local deadline=os.clock()+300
			while self:IsAlive()and not cancelled()and os.clock()<deadline do
				local result=self.LastBossCycle
				if result and result.Target==target and result.Returned then
					success=not target.Parent or(tonumber(target:GetAttribute("Health"))or 0)<=0;break
				end
				if report then
					if bossReturnDeadline then report(bossChestCollected and"Boss // restaurando time e treino"or"Boss // coletando baú")
					else report(DamageTeam.Ready and"Boss // time de dano, peso e soco"or"Boss // preparando time de dano")end
				end
				task.wait(.1)
			end
		end)
		local clean,cleanupError=pcall(setBossFarmEnabled,false,"Normal")
		self.HarvestBossTarget=nil;self.HarvestBossBusy=false
		if previous.active and self:IsAlive()and not self.BossReturnPending then setBossFarmEnabled(true,previous.mode)end
		if not ok then warn("[ARASAKA HARVEST BOSS]",err)end
		if not clean then warn("[ARASAKA HARVEST RETURN]",cleanupError)end
		return ok and clean and success
	end
	local bossToggleBusy, lastBossToggleAt = false, -math.huge
	local function toggleBossMode(mode)
		if bossToggleBusy or os.clock() - lastBossToggleAt < 0.4 then return end
		bossToggleBusy, lastBossToggleAt = true, os.clock()
		playClickSound()
		local ok, err = pcall(function()
			if autoFarmActive then
				local previous = bossEventMode
				setBossFarmEnabled(false, previous)
				if previous == mode then return end
			end
			setBossFarmEnabled(true, mode)
		end)
		lastBossToggleAt, bossToggleBusy = os.clock(), false
		if not ok then
			autoFarmActive = false
			bossRuntimeEpoch += 1
			Core:StopWorker("Farms.BossSupervisor")
			Core:StopWorker("Farms.BossPosition")
			Core:StopWorker("Farms.BossAttack")
			setNoclip(false)
			pcall(resetBossCycleState)
			pcall(resumeAllFarmsAfterBoss)
			BossDamageHudState.AutoBossEnabled, BossDamageHudState.BossAlive = false, false
			btnFarm.Text = "AUTO FARM BOSS: OFF 🔴"
			btnFarm.BackgroundColor3 = Color3.fromRGB(180,30,30)
			warn("[ARASAKA][BOSS TOGGLE]", err)
		end
	end
	;(function()
		local function statusLabel(parent,name)
			local label=Instance.new("TextLabel",parent)
			label.Name=name;label.LayoutOrder=-10;label.Size=UDim2.new(1,-6,0,62)
			label.BackgroundColor3=Color3.fromRGB(23,25,31);label.BorderSizePixel=0
			label.Font=Enum.Font.Gotham;label.TextSize=14;label.TextColor3=Color3.fromRGB(220,222,230)
			label.TextWrapped=true;label.TextXAlignment=Enum.TextXAlignment.Left
			Instance.new("UICorner",label).CornerRadius=UDim.new(0,8)
			local padding=Instance.new("UIPadding",label);padding.PaddingLeft=UDim.new(0,10);padding.PaddingRight=UDim.new(0,10)
			return label
		end
		local bossStatus=statusLabel(farmBossScroll,"BossRuntimeStatus")
		local rebirthStatus=statusLabel(farmRebirthScroll,"RebirthRuntimeStatus")
		local trainingStatus=statusLabel(farmForcaScroll,"TrainingRuntimeStatus")
		local function customReady()
			local folder=player:FindFirstChild("petsFolder")
			local count=0
			for i=1,MAX_EQUIPPED_PETS do
				local entry=customFarmingSlots[i]
				if entry and entry~="Nenhum"then
					count+=1
					if not CustomPetIdentity.resolve(entry,folder)then return "Pet do Custom não encontrado; selecione novamente."end
				end
			end
			return count==0 and "Escolha os pets do time Custom."or"Treinando com o time Custom selecionado."
		end
		Core:StartWorker("UI.FarmStatus",function(isAlive)
			while isAlive()do
				local character=player.Character
				local hum=character and character:FindFirstChildOfClass("Humanoid")
				local waiting=not hum or hum.Health<=0
				local message="Desativado"
				if autoFarmActive and bossEventMode=="Normal"then
					if waiting then message="Aguardando personagem renascer."
					elseif bossReturnDeadline then message=bossChestCollected and "Retornando à farm anterior."or"Verificando a recompensa antes do retorno."
					elseif FarmQuestPaused then message="Aguardando a quest liberar o treino."
					elseif not Core:IsWorkerRunning("Farms.BossPosition") then message="Rotina do Auto Boss parada. Confira o console."
					elseif getBossTargetForFarm()then message="Atacando o boss selecionado."
					elseif bossCycleInArena then message="Boss derrotado; aguardando o baú."
					else
						local any=false;for _,selected in pairs(BossSelection)do if selected then any=true;break end end
						message=any and "Aguardando um dos bosses selecionados aparecer."or"Escolha pelo menos um boss nas configurações."
					end
				end
				bossStatus.Text="Status: "..message
				local farming=customRebirthActive or targetRebirthActive or autoRepsActive or autoUnifiedFarmActive or farmOpActive or mainStrengthOpActive or overlordRebirthActive
				local farmMessage="Farm desativada; ative uma função para começar."
				if farming then
					if waiting then farmMessage="Aguardando personagem renascer."
					elseif bossFarmPauseSnapshot then
						local _, phase = BossPriorityNow()
						farmMessage = phase == "live" and "Treino pausado: boss vivo."
							or "Voltando ao treino depois do boss."
					elseif Core.QuestFarmPaused or Core.QuestAgilityTrainingPaused then farmMessage="Treino pausado para completar a quest."
					elseif mainStrengthOpActive then
						local ping=mainStrengthState.lastPing
						farmMessage=string.format("MAIN FORÇA // %s // %.0f reps/s // Ping: %s",
							mainStrengthState.pingPaused and "aguardando ping estabilizar"or"treinando",
							mainStrengthState.sendRate,ping and string.format("%.1f ms",ping)or"indisponível")
					elseif customRebirthActive then farmMessage=customReady()
					elseif targetRebirthActive or overlordRebirthActive then farmMessage="Rebirth automático ativo; acompanhando a meta."
					else farmMessage="Treino automático ativo."end
				end
				trainingStatus.Text="Status: "..farmMessage;rebirthStatus.Text="Status: "..farmMessage
				task.wait(.5)
			end
		end)
	end)()

	btnFarm.Activated:Connect(function()toggleBossMode("Normal")end)
	btnTravarLocal.Activated:Connect(function()
		if Core.MasteryRunning then return end
		playClickSound()
		travarLocalActive = not travarLocalActive
		if travarLocalActive then
			local character = player.Character
			local hrp = character and character:FindFirstChild("HumanoidRootPart")
			if hrp then
				lockedCFrame = hrp.CFrame
				btnTravarLocal.Text = "TRAVAR LOCAL: ON 🟢"
				btnTravarLocal.BackgroundColor3 = Color3.fromRGB(40, 160, 40)
				if lockConnection then lockConnection:Disconnect() end
				lockConnection = RunService.RenderStepped:Connect(function()
					if not travarLocalActive or not Core:IsAlive() then
						if lockConnection then lockConnection:Disconnect(); lockConnection = nil end
						return
					end
					local char = player.Character
					local root = char and char:FindFirstChild("HumanoidRootPart")
					if root and lockedCFrame then
						if not Core.MasteryRunning then root.CFrame = lockedCFrame end
						root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					end
				end)
			else
				travarLocalActive = false
			end
		else
			if lockConnection then lockConnection:Disconnect(); lockConnection = nil end
			lockedCFrame = nil
			btnTravarLocal.Text = "TRAVAR LOCAL: OFF 🔴"
			btnTravarLocal.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
		end
	end)
	local function getPromptWorldPosition(prompt)
		if not prompt or not prompt.Parent then return nil end
		local parent = prompt.Parent
		if parent:IsA("Attachment") then
			local bp = parent.Parent
			return (bp and bp:IsA("BasePart")) and bp.Position or nil
		end
		return parent:IsA("BasePart") and parent.Position or nil
	end
	local function findNearestFarmPrompt(position, radius)
		radius = radius or 22
		local nearest, best = nil, math.huge
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("ProximityPrompt") then
				local pos = getPromptWorldPosition(obj)
				if pos then
					local dist = (pos - position).Magnitude
					if dist <= radius and dist < best then
						nearest, best = obj, dist
					end
				end
			end
		end
		return nearest
	end
	CaptureBossReturnContext=function()
		local snapshot=Core:CaptureTrainingReturn(player)
		if not snapshot then return false end
		snapshot.FarmName=FarmResumeContext.FarmName or "FARM ATUAL"
		FarmResumeContext=snapshot
		return true
	end
	local function captureFarmContext(name)
		local snapshot=Core:CaptureTrainingReturn(player)
		if snapshot then snapshot.FarmName=tostring(name or "FARM");FarmResumeContext=snapshot end
	end
	RestoreFarmContext=function(abort)
		return Core:RestoreTrainingReturn(player,FarmResumeContext,abort)
	end
	local farmCaptureConnections = setmetatable({}, {__mode = "k"})
	local function attachFarmContextCapture(obj)
		if not obj:IsA("TextButton") or farmCaptureConnections[obj] then return end
		farmCaptureConnections[obj] = true
		local conn = obj.MouseButton1Down:Connect(function()
			local txt = tostring(obj.Text or "")
			if txt:find("OFF", 1, true) then
				captureFarmContext(txt:gsub("%s*:%s*OFF.*$", ""))
			end
		end)
	end
	for _, scroll in ipairs(farmScrolls) do
		for _, obj in ipairs(scroll:GetDescendants()) do
			attachFarmContextCapture(obj)
		end
		Core:TrackConnection("Farms.ContextCapture", scroll.DescendantAdded:Connect(function(obj)
			if obj:IsA("TextButton") then
				task.defer(function()
					attachFarmContextCapture(obj)
				end)
			end
		end))
	end
	local farmPauseSnapshot = nil
	local questReturnContext=nil
	RestoreQuestFarmContext=function(shouldAbort)
		if not questReturnContext then return false end
		for attempt=1,3 do
			if shouldAbort and shouldAbort()then return false end
			local previous=FarmResumeContext
			FarmResumeContext=questReturnContext
			local ok,restored=pcall(RestoreFarmContext,shouldAbort)
			FarmResumeContext=previous
			if ok and restored then questReturnContext=nil;return true end
			if not Core:IsAlive()then return false end
			task.wait(.25)
		end
		return false
	end

	local function stopBossRuntimeForQuest()
		Core:SetBossInverted("Normal", false)
		disconnectBossDamageChecks()
		Core:StopWorker("Farms.BossPosition")
		Core:StopWorker("Farms.BossAttack")
		setNoclip(false)
	end
	local function startBossRuntimeAfterQuest()
		if not autoFarmActive then return end
		currentOffsetY = 45
		damageCount = 0
		disconnectBossDamageChecks()
		bindBossDamageCheck()
		if damageCharacterConnection then
			damageCharacterConnection:Disconnect()
		end
		damageCharacterConnection = player.CharacterAdded:Connect(function()
			if autoFarmActive and not FarmQuestPaused then
				task.wait(0.5)
				bindBossDamageCheck()
			end
		end)
		startBossFarmRuntime()
	end
	PauseFarmsForQuest = function()
		if not Core:IsAlive() or Core.BossFarmPaused or Core.BossReturnPending then return false end
		if FarmQuestPaused then return false end
		-- Capture before the quest teleports or changes the equipped tool.
		local character=player.Character
		local root=character and character:FindFirstChild("HumanoidRootPart")
		local hum=character and character:FindFirstChildOfClass("Humanoid")
		questReturnContext={}
		for key,value in pairs(FarmResumeContext)do questReturnContext[key]=value end
		if root and hum and hum.Health>0 then
			local tool=character:FindFirstChildOfClass("Tool")
			questReturnContext.Saved=true
			questReturnContext.CFrame=root.CFrame
			questReturnContext.ToolName=tool and tool.Name or FarmResumeContext.ToolName
			questReturnContext.Prompt=findNearestFarmPrompt(root.Position,28)
			questReturnContext.SavedAt=os.clock()
		end
		FarmQuestPaused = true
		Core.QuestFarmPaused=true
		farmPauseSnapshot = {
			autoFarm = autoFarmActive,
			autoReps = autoRepsActive,
			unified = autoUnifiedFarmActive,
			target = targetRebirthActive,
			custom = customRebirthActive,
			overlord = overlordRebirthActive,
			farmOp = farmOpActive,
			mainStrengthOp = mainStrengthOpActive,
			travar = travarLocalActive,
		}
		for _, workerName in ipairs({
			"Farms.TargetRebirth",
			"Farms.CustomRebirth",
			"Farms.AutoReps",
			"Farms.AutoUnified",
			"Farms.TrainingWatchdog",
			"Farms.Overlord",
			"Farms.FarmOp",
			"Farms.MainStrengthOp",
		}) do
			Core:StopWorker(workerName)
		end
		if autoFarmActive then
			stopBossRuntimeForQuest()
		end
		if lockConnection then
			lockConnection:Disconnect()
			lockConnection = nil
		end
		 
	end
	ResumeFarmsAfterQuest = function()
		Core.QuestFarmPaused=false
		local snapshot = farmPauseSnapshot
		FarmQuestPaused = false
		farmPauseSnapshot = nil
		if not snapshot then return end
		if snapshot.target and targetRebirthActive and startTargetRebirthWorker then
			startTargetRebirthWorker()
		end
		if snapshot.custom and customRebirthActive and startCustomRebirthWorker then
			startCustomRebirthWorker()
		end
		if snapshot.autoReps and autoRepsActive and startAutoRepsWorker then
			startAutoRepsWorker()
		end
		if snapshot.unified and autoUnifiedFarmActive and startUnifiedFarmWorker then
			startUnifiedFarmWorker()
		end
		if snapshot.overlord and overlordRebirthActive and startOverlordWorker then
			startOverlordWorker()
		end
		if snapshot.farmOp and farmOpActive and startFarmOp then
			startFarmOp()
		end
		if snapshot.mainStrengthOp and mainStrengthOpActive and startMainStrengthOp then
			startMainStrengthOp()
		end
		if snapshot.autoFarm and autoFarmActive then
			startBossRuntimeAfterQuest()
		end
		if snapshot.travar and travarLocalActive then
			local char = player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			lockedCFrame = root and root.CFrame or lockedCFrame
			if lockConnection then lockConnection:Disconnect() end
			lockConnection = RunService.RenderStepped:Connect(function()
				if not travarLocalActive or not Core:IsAlive() then
					if lockConnection then lockConnection:Disconnect(); lockConnection = nil end
					return
				end
				local c = player.Character
				local r = c and c:FindFirstChild("HumanoidRootPart")
				if r and lockedCFrame then
					if not Core.MasteryRunning then r.CFrame = lockedCFrame end
					r.AssemblyLinearVelocity = Vector3.zero
					r.AssemblyAngularVelocity = Vector3.zero
				end
			end)
		end
		refreshTrainingWatchdog()
		 
	end
		Utils.PerfEnd("FARMS_UI")
	end
	function Farms:Stop()
		Core:StopWorker("Farms.PackPetStatus")
		Core:StopWorker("Farms.TrainingReturnObserve")
		Core:StopWorker("Farms.TrainingReturnVerify")
		Core:CleanupOwner("BossDamageTeam")
		for _, workerName in ipairs({
			"Farms.ConfigAutosave", "Farms.TargetRebirth", "Farms.CustomRebirth",
			"Farms.AutoReps", "Farms.AutoUnified", "Farms.TrainingWatchdog", "Farms.Overlord",
			"Farms.FarmOp", "Farms.MainStrengthOp", "Farms.BossDamage", "Farms.BossPosition", "Farms.BossAttack", "Farms.BossSupervisor"
		}) do
			Core:StopWorker(workerName)
		end
	end
	Core:RegisterModule("Farms", Farms)
	local farmsOk, farmsErr = Core:StartModule("Farms")
	if not farmsOk then warn("[ARASAKA][MODULE:Farms] Falha:", farmsErr) end
	function Teleports:Init()
		Utils.PerfBegin("TELEPORTES_UI")
	local teleScroll = Instance.new("ScrollingFrame", tabTeleports)
	teleScroll.Size = UDim2.new(1, -20, 1, -10)
	teleScroll.Position = UDim2.new(0, 10, 0, 5)
	teleScroll.BackgroundTransparency = 1
	teleScroll.ScrollBarThickness = 4
	local teleLayout = Instance.new("UIListLayout", teleScroll)
	teleLayout.Padding = UDim.new(0, 6)
	teleLayout.SortOrder = Enum.SortOrder.LayoutOrder
	teleLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		teleScroll.CanvasSize = UDim2.new(0, 0, 0, teleLayout.AbsoluteContentSize.Y + 20)
	end)
	local locations = {
		{"Ilha Principal", CFrame.new(16, 9, 133)},
		{"Muscle King Academia", CFrame.new(-8665, 17, -5792)},
		{"Legends Academia", CFrame.new(4516, 991, -3856)},
		{"Jungle Academia", CFrame.new(-8543, 6, 2400)},
		{"Infernal Academia", CFrame.new(-6759, 7, -1284)},
		{"Mythical Academia", CFrame.new(2250, 7, 1073)},
		{"Frost Academia", CFrame.new(-2623, 7, -409)},
		{"Industrial Academia", CFrame.new(-5414.23, 89.76, 4941.73)}
	}
	for idx, loc in ipairs(locations) do
		local tpBtn = Instance.new("TextButton", teleScroll)
		tpBtn.LayoutOrder = idx
		tpBtn.Size = UDim2.new(1, -6, 0, 34)
		tpBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
		tpBtn.Text = "📌 " .. loc[1]
		tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		tpBtn.Font = Enum.Font.GothamBold
		tpBtn.TextSize = 13
		Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)
		tpBtn.Activated:Connect(function()
			playClickSound()
			if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				if not Core.MasteryRunning then player.Character.HumanoidRootPart.CFrame = loc[2]end
			end
		end)
	end
		Utils.PerfEnd("TELEPORTES_UI")
	end
	Core:RegisterModule("Teleports", Teleports)
	local teleOk, teleErr = Core:StartModule("Teleports")
	if not teleOk then warn("[ARASAKA][MODULE:Teleports] Falha:", teleErr) end
	function Pets:Init()
		Utils.PerfBegin("PETS_UI")
	local petScroll = Instance.new("ScrollingFrame", tabPets)
	petScroll.Size = UDim2.new(1, -20, 1, -30)
	petScroll.Position = UDim2.new(0, 10, 0, 10)
	petScroll.BackgroundTransparency = 1
	petScroll.ScrollBarThickness = UserInputService.TouchEnabled and 7 or 4
	petScroll.ScrollingEnabled = true
	petScroll.ScrollingDirection = Enum.ScrollingDirection.Y
	petScroll.ElasticBehavior = Enum.ElasticBehavior.Never
	petScroll.Active = true
	local petLayout = Instance.new("UIListLayout", petScroll)
	petLayout.Padding = UDim.new(0, 5)
	petLayout.SortOrder = Enum.SortOrder.LayoutOrder
	petLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		petScroll.CanvasSize = UDim2.new(0, 0, 0, petLayout.AbsoluteContentSize.Y + 20)
	end)
	local function CriarSecaoTitulo(txt, order)
		local lbl = Instance.new("TextLabel", petScroll)
		lbl.LayoutOrder = order
		lbl.Size = UDim2.new(1, 0, 0, 24)
		lbl.BackgroundTransparency = 1
		lbl.Text = txt
		lbl.TextColor3 = Color3.fromRGB(236, 64, 88)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 15
		lbl.TextXAlignment = Enum.TextXAlignment.Left
	end
	local TradeData = {SelectedPlayer = nil, SelectedPet = nil}
	local function GetUserPetsList()
		local petsFolder = player:FindFirstChild("petsFolder")
		local seen = {}
		local petNames = {}
		if petsFolder then
			for _, folder in ipairs(petsFolder:GetChildren()) do
				if folder:IsA("Folder") then
					for _, pet in ipairs(folder:GetChildren()) do
						local petName = tostring(pet.Name)
						if petName ~= "" and not seen[petName] then
							seen[petName] = true
							table.insert(petNames, petName)
						end
					end
				end
			end
		end
		table.sort(petNames)
		return petNames
	end
	CriarSecaoTitulo("🧬 Evolução Automática:", 1)
	local SelectedEvolvePet = nil
	local btnSelectEvolve = Instance.new("TextButton", petScroll)
	btnSelectEvolve.LayoutOrder = 2
	btnSelectEvolve.Size = UDim2.new(1, -6, 0, 38)
	btnSelectEvolve.BackgroundColor3 = Color3.fromRGB(33, 44, 59)
	btnSelectEvolve.Text = "Escolher Pet p/ Evoluir: Nenhum"
	btnSelectEvolve.TextColor3 = Color3.fromRGB(220, 220, 220)
	btnSelectEvolve.Font = Enum.Font.GothamBold
	btnSelectEvolve.TextSize = 15
	Instance.new("UICorner", btnSelectEvolve).CornerRadius = UDim.new(0, 4)
	btnSelectEvolve.Activated:Connect(function()
		playClickSound()
		local userPets = GetUserPetsList()
		if #userPets > 0 then
			AbrirMenuSelecao("Selecione o Pet para Evoluir", userPets, function(val, text)
				SelectedEvolvePet = tostring(val)
				btnSelectEvolve.Text = "Pet p/ Evoluir: " .. tostring(val)
			end)
		else
			btnSelectEvolve.Text = "Nenhum Pet encontrado no inventário!"
		end
	end)
	local autoEvolveActive = false
	local btnEvolvePet = Instance.new("TextButton", petScroll)
	btnEvolvePet.LayoutOrder = 3
	btnEvolvePet.Size = UDim2.new(1, -6, 0, 38)
	btnEvolvePet.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
	btnEvolvePet.Text = "Auto Evoluir: OFF 🔴"
	btnEvolvePet.TextColor3 = Color3.fromRGB(255, 255, 255)
	btnEvolvePet.Font = Enum.Font.GothamBold
	btnEvolvePet.TextSize = 15
	Instance.new("UICorner", btnEvolvePet).CornerRadius = UDim.new(0, 4)
	btnEvolvePet.Activated:Connect(function()
		playClickSound()
		autoEvolveActive = not autoEvolveActive
		if not autoEvolveActive then Core:StopWorker("Pets.AutoEvolve") end
		btnEvolvePet.Text = "Auto Evoluir: " .. (autoEvolveActive and "ON 🟢" or "OFF 🔴")
		btnEvolvePet.BackgroundColor3 = autoEvolveActive
			and Color3.fromRGB(40, 160, 40)
			or Color3.fromRGB(180, 30, 30)
		if autoEvolveActive then
			Core:StartWorker("Pets.AutoEvolve", function(isAlive)
				local rEvents = ReplicatedStorage:FindFirstChild("rEvents")
				local evolveEvent = rEvents and rEvents:FindFirstChild("petEvolveEvent")
				if not evolveEvent then
					warn("[ARASAKA][EVOLVE] petEvolveEvent nao encontrado")
					autoEvolveActive = false
					btnEvolvePet.Text = "Auto Evoluir: OFF 🔴"
					btnEvolvePet.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
					return
				end
				while isAlive() and autoEvolveActive and Core:IsAlive() do
					local petName = SelectedEvolvePet
					if petName and petName ~= "" then
						 
						local ok, err = pcall(function()
							evolveEvent:FireServer("evolvePet", petName)
						end)
						if not ok then
							warn("[ARASAKA][EVOLVE] Erro:", err)
						end
					else
						warn("[ARASAKA][EVOLVE] Nenhum pet selecionado")
					end
					task.wait(0.5)
				end
			end)
		end
	end)
	CriarSecaoTitulo("🤝 Trocas Automáticas:", 4)
	local btnSelectPlayer = Instance.new("TextButton", petScroll)
	btnSelectPlayer.LayoutOrder = 5
	btnSelectPlayer.Size = UDim2.new(1, -6, 0, 38)
	btnSelectPlayer.BackgroundColor3 = Color3.fromRGB(33, 44, 59)
	btnSelectPlayer.Text = "Escolher Jogador: Nenhum"
	btnSelectPlayer.TextColor3 = Color3.fromRGB(220, 220, 220)
	btnSelectPlayer.Font = Enum.Font.GothamBold
	btnSelectPlayer.TextSize = 15
	Instance.new("UICorner", btnSelectPlayer).CornerRadius = UDim.new(0, 4)
	btnSelectPlayer.Activated:Connect(function()
		playClickSound()
		local plist = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player then table.insert(plist, {Text = p.DisplayName .. " (@" .. p.Name .. ")", Value = p}) end
		end
		if #plist > 0 then
			AbrirMenuSelecao("Selecione o Jogador", plist, function(val, text)
				TradeData.SelectedPlayer = val
				btnSelectPlayer.Text = "Jogador: " .. text
			end)
		else
			btnSelectPlayer.Text = "Sem jogadores disponíveis!"
		end
	end)
	local btnSelectTradePet = Instance.new("TextButton", petScroll)
	btnSelectTradePet.LayoutOrder = 6
	btnSelectTradePet.Size = UDim2.new(1, -6, 0, 38)
	btnSelectTradePet.BackgroundColor3 = Color3.fromRGB(33, 44, 59)
	btnSelectTradePet.Text = "Escolher Pet p/ Troca: Nenhum"
	btnSelectTradePet.TextColor3 = Color3.fromRGB(220, 220, 220)
	btnSelectTradePet.Font = Enum.Font.GothamBold
	btnSelectTradePet.TextSize = 15
	Instance.new("UICorner", btnSelectTradePet).CornerRadius = UDim.new(0, 4)
	btnSelectTradePet.Activated:Connect(function()
		playClickSound()
		local userPets = GetUserPetsList()
		if #userPets > 0 then
			AbrirMenuSelecao("Selecione o Pet para Troca", userPets, function(val, text)
				TradeData.SelectedPet = val
				btnSelectTradePet.Text = "Pet p/ Troca: " .. val
			end)
		else
			btnSelectTradePet.Text = "Nenhum Pet encontrado!"
		end
	end)
	local autoTradeActive = false
	local tradeRequestState = "Preparando solicitação de troca."
	local btnTradePet = Instance.new("TextButton", petScroll)
	btnTradePet.LayoutOrder = 7
	btnTradePet.Size = UDim2.new(1, -6, 0, 38)
	btnTradePet.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
	btnTradePet.Text = "Auto Troca: OFF 🔴"
	btnTradePet.TextColor3 = Color3.fromRGB(255, 255, 255)
	btnTradePet.Font = Enum.Font.GothamBold
	btnTradePet.TextSize = 15
	Instance.new("UICorner", btnTradePet).CornerRadius = UDim.new(0, 4)
	btnTradePet.Activated:Connect(function()
		playClickSound()
		autoTradeActive = not autoTradeActive
		if not autoTradeActive then Core:StopWorker("Pets.AutoTrade") end
		btnTradePet.Text = "Auto Troca: " .. (autoTradeActive and "ON 🟢" or "OFF 🔴")
		btnTradePet.BackgroundColor3 = autoTradeActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if autoTradeActive then
			Core:StartWorker("Pets.AutoTrade", function(isAlive)
				while isAlive() and autoTradeActive and Core:IsAlive() do
					if TradeData.SelectedPlayer and TradeData.SelectedPet then
						local tradingEvent = ReplicatedStorage:FindFirstChild("rEvents") and ReplicatedStorage.rEvents:FindFirstChild("tradingEvent")
						local petsFolder = player:FindFirstChild("petsFolder")
						if tradingEvent and petsFolder then
							local requested=pcall(function() tradingEvent:FireServer("sendTradeRequest", TradeData.SelectedPlayer) end)
							tradeRequestState=requested and "Solicitação enviada; aguardando o jogador aceitar."or"Falha ao enviar solicitação de troca."
							task.wait(0.01)
							local offered = 0
							for _, folder in ipairs(petsFolder:GetChildren()) do
								if folder:IsA("Folder") then
									for _, petObj in ipairs(folder:GetChildren()) do
										if not isAlive() or not autoTradeActive or not Core:IsAlive() then break end
										if petObj.Name == TradeData.SelectedPet then
											pcall(function() tradingEvent:FireServer("offerItem", petObj) end)
											offered += 1
											task.wait(0.01)
											if offered >= 10 then break end
										end
									end
								end
								if offered >= 10 then break end
							end
							task.wait(0.01)
							if isAlive() and autoTradeActive and Core:IsAlive() then pcall(function() tradingEvent:FireServer("acceptTrade") end) end
						end
					end
					task.wait(1)
				end
			end)
		end
	end)
	;(function()
		local status=Instance.new("TextLabel",petScroll)
		status.Name="TradeRuntimeStatus";status.LayoutOrder=8;status.Size=UDim2.new(1,-6,0,58)
		status.BackgroundTransparency=1;status.Font=Enum.Font.Gotham;status.TextSize=14
		status.TextColor3=Color3.fromRGB(190,195,205);status.TextWrapped=true;status.TextXAlignment=Enum.TextXAlignment.Left
		Core:StartWorker("UI.TradeStatus",function(isAlive)
			while isAlive()do
				local message="Desativado"
				if autoTradeActive then
					if not TradeData.SelectedPlayer then message="Escolha o jogador para a troca."
					elseif TradeData.SelectedPlayer.Parent~=Players then message="O jogador selecionado saiu do servidor."
					elseif not TradeData.SelectedPet then message="Escolha o tipo de pet para a troca."
					else
						local folder=player:FindFirstChild("petsFolder");local count=0
						if folder then for _,tier in ipairs(folder:GetChildren())do for _,pet in ipairs(tier:GetChildren())do if pet.Name==TradeData.SelectedPet then count+=1 end end end end
						local events=ReplicatedStorage:FindFirstChild("rEvents")
						local remote=events and events:FindFirstChild("tradingEvent")
						message=not folder and "Aguardando inventário..."or(not remote and "Evento de troca indisponível."or(count==0 and "Sem cópias desse pet no inventário."or tradeRequestState))
					end
				end
				status.Text="Status: "..message;task.wait(1)
			end
		end)
	end)()

		self.StopRuntime = function()
			autoEvolveActive, autoTradeActive = false, false
			Core:StopWorker("Pets.AutoEvolve")
			Core:StopWorker("Pets.AutoTrade")
			btnEvolvePet.Text = "Auto Evoluir: OFF 🔴"
			btnTradePet.Text = "Auto Troca: OFF 🔴"
			btnEvolvePet.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
			btnTradePet.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
		end
		Utils.PerfEnd("PETS_UI")
	end
	function Pets:Stop()
		if self.StopRuntime then self.StopRuntime() end
	end
	Core:RegisterModule("Pets", Pets)
	local petsOk, petsErr = Core:StartModule("Pets")
	if not petsOk then warn("[ARASAKA][MODULE:Pets] Falha:", petsErr) end
	function Visual:BuildSettings(parent)
		Utils.PerfBegin("VISUAL_UI")
	local antiLagActive, fotorealistaActive, blackScreenActive = false, false, false
	local defaultLighting = {
		Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness,
		FogEnd = Lighting.FogEnd, FogColor = Lighting.FogColor, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows,
		GeographicLatitude = Lighting.GeographicLatitude, ShadowSoftness = Lighting.ShadowSoftness
	}
	local function CriarBotaoVisual(parent, texto, posY)
		local index=math.floor((posY-10)/35)+1
		local descriptions={
			{"Modo RTX", "Realca a iluminacao com brilho, raios de sol e desfoque.", Color3.fromRGB(243,211,132)},
			{"Vibe ambiente + meteoros", "Noite em tons roxos com meteoros animados no cenario.", Color3.fromRGB(191,159,255)},
			{"Modo anti-lag", "Remove texturas e sombras. Reentre no jogo para recuperar as texturas.", Color3.fromRGB(127,219,187)},
			{"Modo terror", "Atmosfera escura, tons vermelhos e audio de terror.", Color3.fromRGB(244,117,133)},
			{"Fotorrealista ultra", "Ajusta luz, sombras e efeitos para uma cena mais detalhada.", Color3.fromRGB(155,199,244)},
			{"Modo tela preta", "Cobre o jogo com fundo preto e mantem o painel acessivel.", Color3.fromRGB(187,197,215)},
		}
		local info=descriptions[index]
		local btn=Instance.new("TextButton",parent)
		btn.Size=UDim2.new(1,0,0,74)
		btn.LayoutOrder=160+index
		btn.BackgroundTransparency=1
		btn.BorderSizePixel=0
		btn.AutoButtonColor=false
		btn.Text=texto..": OFF 🔴"
		btn.TextTransparency=1
		local surface=Instance.new("Frame",btn)
		surface.Name="VisualCardSurface"
		surface.Size=UDim2.fromScale(1,1)
		surface.BorderSizePixel=0
		surface.BackgroundColor3=Color3.fromRGB(16,16,16)
		Instance.new("UICorner",surface).CornerRadius=UDim.new(0,8)
		local stroke=Instance.new("UIStroke",surface)
		stroke.Color=Color3.fromRGB(55,45,46)
		local accent=Instance.new("Frame",surface)
		accent.Size=UDim2.new(0,3,1,-20);accent.Position=UDim2.fromOffset(0,10)
		accent.BorderSizePixel=0;accent.BackgroundColor3=info[3]
		local name=Instance.new("TextLabel",surface)
		name.BackgroundTransparency=1;name.Position=UDim2.fromOffset(14,9);name.Size=UDim2.new(1,-125,0,24)
		name.Text=info[1];name.TextColor3=info[3];name.Font=Enum.Font.GothamBold;name.TextSize=15;name.TextXAlignment=Enum.TextXAlignment.Left
		local description=Instance.new("TextLabel",surface)
		description.BackgroundTransparency=1;description.Position=UDim2.fromOffset(14,31);description.Size=UDim2.new(1,-125,0,38)
		description.Text=info[2];description.TextColor3=Color3.fromRGB(220,220,220);description.Font=Enum.Font.GothamMedium;description.TextSize=13
		description.TextXAlignment=Enum.TextXAlignment.Left;description.TextWrapped=true
		local state=Instance.new("TextLabel",surface)
		state.Name="VisualCardState"
		state.BackgroundTransparency=1;state.Size=UDim2.fromOffset(86,24);state.Position=UDim2.new(1,-100,.5,-12)
		state.Font=Enum.Font.GothamBold;state.TextSize=13;state.TextXAlignment=Enum.TextXAlignment.Right
		local function updateCard()
			local enabled=btn.Text:find("%f[%a]ON%f[%A]")~=nil
			surface.BackgroundColor3=enabled and Color3.fromRGB(39,21,24) or Color3.fromRGB(16,16,16)
			stroke.Color=enabled and info[3] or Color3.fromRGB(55,45,46)
			state.Text=enabled and "LIGADO" or "DESLIGADO"
			state.TextColor3=enabled and Color3.fromRGB(99,216,178) or Color3.fromRGB(230,230,230)
		end
		Core:TrackConnection("UI",btn:GetPropertyChangedSignal("Text"):Connect(updateCard))
		updateCard()
		return btn
	end
	local btnAntiLag = CriarBotaoVisual(parent, "MODO ANTI-LAG ⚡", 80)
	local btnFotorealista = CriarBotaoVisual(parent, "MODO FOTORREALISTA ULTRA 📸", 150)
	local btnBlackScreen = CriarBotaoVisual(parent, "MODO TELA PRETA 🖤", 185)
	btnAntiLag.Activated:Connect(function()
		playClickSound()
		antiLagActive = not antiLagActive
		btnAntiLag.Text = "MODO ANTI-LAG: " .. (antiLagActive and "ON 🟢" or "OFF 🔴")
		btnAntiLag.BackgroundColor3 = antiLagActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if antiLagActive then
			for _, v in pairs(workspace:GetDescendants()) do
				if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic
				elseif v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end
			end
			Lighting.GlobalShadows = false
		else
			Lighting.GlobalShadows = defaultLighting.GlobalShadows
		end
	end)
	local fotoEffects = {}
	local blurConn = nil
	local originalMaterials = setmetatable({}, {__mode = "k"})
	local fotoLoopGeneration = 0
	local function VarreduraLeveMateriais(ownFotoGeneration)
		local allDescendants = workspace:GetDescendants()
		local batchSize = 100
		local count = 0
		for i = 1, #allDescendants do
			if not fotorealistaActive or not Core:IsAlive() or ownFotoGeneration ~= fotoLoopGeneration then break end
			local part = allDescendants[i]
			if part:IsA("BasePart") and part.Size.Magnitude > 4 then
				if not part:IsDescendantOf(player.Character) and not part.Parent:FindFirstChildOfClass("Humanoid") then
					if not originalMaterials[part] then
						originalMaterials[part] = {Mat = part.Material, Ref = part.Reflectance}
						if part.Material == Enum.Material.Concrete or part.Material == Enum.Material.Pavement then
							part.Material = Enum.Material.Slate
						elseif part.Material == Enum.Material.Grass then
							part.Material = Enum.Material.Grass
						elseif part.Material == Enum.Material.SmoothPlastic or part.Material == Enum.Material.Plastic then
							part.Material = Enum.Material.SmoothPlastic
						end
						part.Reflectance = math.clamp(part.Reflectance + 0.05, 0, 0.3)
					end
				end
			end
			count += 1
			if count >= batchSize then
				count = 0
				task.wait(0.01)
			end
		end
	end
	btnFotorealista.Activated:Connect(function()
		playClickSound()
		fotorealistaActive = not fotorealistaActive
		fotoLoopGeneration += 1
		local ownFotoGeneration = fotoLoopGeneration
		btnFotorealista.Text = "MODO FOTORREALISTA ULTRA: " .. (fotorealistaActive and "ON 🟢" or "OFF 🔴")
		btnFotorealista.BackgroundColor3 = fotorealistaActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if fotorealistaActive then
			Lighting.Technology = Enum.Technology.Future
			Lighting.GlobalShadows = true
			Lighting.ShadowSoftness = 0.1
			Lighting.Brightness = 2.2
			Lighting.ColorShift_Top = Color3.fromRGB(255, 245, 225)
			Lighting.ColorShift_Bottom = Color3.fromRGB(180, 200, 220)
			Lighting.OutdoorAmbient = Color3.fromRGB(110, 120, 130)
			Lighting.Ambient = Color3.fromRGB(90, 95, 100)
			Lighting.ClockTime = 14.5
			Lighting.GeographicLatitude = 35
			local cc = Instance.new("ColorCorrectionEffect", Lighting)
			cc.Name = "Arasaka_CC"
			cc.Brightness = 0.03
			cc.Contrast = 0.18
			cc.Saturation = 0.15
			cc.TintColor = Color3.fromRGB(255, 252, 245)
			table.insert(fotoEffects, cc)
			local bloom = Instance.new("BloomEffect", Lighting)
			bloom.Name = "Arasaka_Bloom"
			bloom.Intensity = 0.35
			bloom.Size = 18
			bloom.Threshold = 0.85
			table.insert(fotoEffects, bloom)
			local sunRays = Instance.new("SunRaysEffect", Lighting)
			sunRays.Name = "Arasaka_SunRays"
			sunRays.Intensity = 0.12
			sunRays.Spread = 0.8
			table.insert(fotoEffects, sunRays)
			local dof = Instance.new("DepthOfFieldEffect", Lighting)
			dof.Name = "Arasaka_DoF"
			dof.FarIntensity = 0.15
			dof.FocusDistance = 25
			dof.InFocusRadius = 30
			dof.NearIntensity = 0
			table.insert(fotoEffects, dof)
			local blur = Instance.new("BlurEffect", Lighting)
			blur.Name = "Arasaka_MotionBlur"
			blur.Size = 0
			table.insert(fotoEffects, blur)
			blurConn = RunService.RenderStepped:Connect(function()
				if not fotorealistaActive then return end
				local char = player.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp then
					local speed = hrp.AssemblyLinearVelocity.Magnitude
					blur.Size = math.clamp((speed - 15) * 0.15, 0, 6)
				end
			end)
			task.spawn(function()
				while fotorealistaActive and Core:IsAlive() and ownFotoGeneration == fotoLoopGeneration do
					VarreduraLeveMateriais(ownFotoGeneration)
					if ownFotoGeneration ~= fotoLoopGeneration then break end
					task.wait(60)
				end
			end)
		else
			if blurConn then blurConn:Disconnect(); blurConn = nil end
			for _, eff in ipairs(fotoEffects) do
				if eff and eff.Parent then eff:Destroy() end
			end
			fotoEffects = {}
			for part, original in pairs(originalMaterials) do
				if part and part.Parent then
					part.Material = original.Mat
					part.Reflectance = original.Ref
				end
			end
			originalMaterials = setmetatable({}, {__mode = "k"})
			Lighting.GlobalShadows = defaultLighting.GlobalShadows
			Lighting.ShadowSoftness = defaultLighting.ShadowSoftness
			Lighting.Brightness = defaultLighting.Brightness
			Lighting.OutdoorAmbient = defaultLighting.OutdoorAmbient
			Lighting.Ambient = defaultLighting.Ambient
			Lighting.ClockTime = defaultLighting.ClockTime
			Lighting.GeographicLatitude = defaultLighting.GeographicLatitude
		end
	end)
	local blackScreenGui = nil
	local blackScreenConns = {}
	local blackScreenStates = {
		Gui = setmetatable({}, {__mode = "k"}),
		Billboard = setmetatable({}, {__mode = "k"}),
		Effects = setmetatable({}, {__mode = "k"}),
		Lights = setmetatable({}, {__mode = "k"}),
		Sounds = setmetatable({}, {__mode = "k"}),
		Render3DDisabled = false
	}
	local function disconnectBlackScreenConns()
		for _, c in ipairs(blackScreenConns) do
			pcall(function() c:Disconnect() end)
		end
		table.clear(blackScreenConns)
	end
	local function rememberEnabled(bucket, obj)
		if bucket[obj] == nil then
			local ok, value = pcall(function() return obj.Enabled end)
			if ok then bucket[obj] = value end
		end
	end
	local function disableForBlackScreen(obj)
		if not blackScreenActive or not obj then return end
		if obj:IsA("ScreenGui") then
			if obj.Name ~= "ArasakaBlackScreen_Gui"
				and obj.Name ~= "ArasakaPersistentHUD" then
				rememberEnabled(blackScreenStates.Gui, obj)
				pcall(function() obj.Enabled = false end)
			end
			return
		end
		if obj:IsA("BillboardGui") or obj:IsA("SurfaceGui") then
			rememberEnabled(blackScreenStates.Billboard, obj)
			pcall(function() obj.Enabled = false end)
			return
		end
		if obj:IsA("ParticleEmitter")
			or obj:IsA("Trail")
			or obj:IsA("Beam")
			or obj:IsA("Smoke")
			or obj:IsA("Fire")
			or obj:IsA("Sparkles") then
			rememberEnabled(blackScreenStates.Effects, obj)
			pcall(function() obj.Enabled = false end)
			return
		end
		if obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then
			rememberEnabled(blackScreenStates.Lights, obj)
			pcall(function() obj.Enabled = false end)
			return
		end
		if obj:IsA("BloomEffect")
			or obj:IsA("BlurEffect")
			or obj:IsA("ColorCorrectionEffect")
			or obj:IsA("DepthOfFieldEffect")
			or obj:IsA("SunRaysEffect") then
			rememberEnabled(blackScreenStates.Effects, obj)
			pcall(function() obj.Enabled = false end)
			return
		end
		if obj:IsA("Sound") then
			if blackScreenStates.Sounds[obj] == nil then
				blackScreenStates.Sounds[obj] = obj.Volume
			end
			pcall(function() obj.Volume = 0 end)
		end
	end
	local function restoreBucket(bucket)
		for obj, oldValue in pairs(bucket) do
			if obj and obj.Parent then
				pcall(function() obj.Enabled = oldValue end)
			end
		end
		table.clear(bucket)
	end
	local function enableBlackScreenPerformance()
		disconnectBlackScreenConns()
		for _, gui in ipairs(player.PlayerGui:GetDescendants()) do
			disableForBlackScreen(gui)
		end
		for _, obj in ipairs(workspace:GetDescendants()) do
			disableForBlackScreen(obj)
		end
		for _, obj in ipairs(Lighting:GetDescendants()) do
			disableForBlackScreen(obj)
		end
		table.insert(blackScreenConns, player.PlayerGui.DescendantAdded:Connect(function(obj)
			task.defer(disableForBlackScreen, obj)
		end))
		table.insert(blackScreenConns, workspace.DescendantAdded:Connect(function(obj)
			task.defer(disableForBlackScreen, obj)
		end))
		table.insert(blackScreenConns, Lighting.DescendantAdded:Connect(function(obj)
			task.defer(disableForBlackScreen, obj)
		end))
		pcall(function() Lighting.GlobalShadows = false end)
		pcall(function() Lighting.EnvironmentDiffuseScale = 0 end)
		pcall(function() Lighting.EnvironmentSpecularScale = 0 end)
		pcall(function()
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
		end)
		pcall(function()
			RunService:Set3dRenderingEnabled(false)
			blackScreenStates.Render3DDisabled = true
		end)
	end
	local function disableBlackScreenPerformance()
		disconnectBlackScreenConns()
		if blackScreenStates.Render3DDisabled then
			pcall(function() RunService:Set3dRenderingEnabled(true) end)
			blackScreenStates.Render3DDisabled = false
		end
		restoreBucket(blackScreenStates.Gui)
		restoreBucket(blackScreenStates.Billboard)
		restoreBucket(blackScreenStates.Effects)
		restoreBucket(blackScreenStates.Lights)
		for obj, oldVolume in pairs(blackScreenStates.Sounds) do
			if obj and obj.Parent then
				pcall(function() obj.Volume = oldVolume end)
			end
		end
		table.clear(blackScreenStates.Sounds)
		pcall(function() Lighting.GlobalShadows = defaultLighting.GlobalShadows end)
	end
	local function setBlackScreenState(enabled)
		blackScreenActive = enabled == true
		btnBlackScreen.Text = "MODO TELA PRETA: " .. (blackScreenActive and "ON 🟢" or "OFF 🔴")
		btnBlackScreen.BackgroundColor3 = blackScreenActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
		if blackScreenActive then
			if not blackScreenGui then
				blackScreenGui = Instance.new("ScreenGui")
				blackScreenGui.AutoLocalize = false
				blackScreenGui.Name = "ArasakaBlackScreen_Gui"
				blackScreenGui.IgnoreGuiInset = true
				blackScreenGui.ResetOnSpawn = false
				blackScreenGui.DisplayOrder = 2147483647
				blackScreenGui.Parent = targetGui
				local bg = Instance.new("Frame")
				bg.Size = UDim2.new(1, 0, 1, 0)
				bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				bg.BorderSizePixel = 0
				bg.Parent = blackScreenGui
				local label = Instance.new("TextLabel")
				label.Size = UDim2.new(1, 0, 0, 44)
				label.Position = UDim2.new(0, 0, 0.02, 0)
				label.BackgroundTransparency = 1
				label.Text = "ARASAKA // PERFORMANCE MODE"
				label.TextColor3 = Color3.fromRGB(236, 64, 88)
				label.Font = Enum.Font.GothamBold
				label.TextSize = 14
				label.Parent = bg
				local sub = Instance.new("TextLabel")
				sub.Size = UDim2.new(1, 0, 0, 34)
				sub.Position = UDim2.new(0, 0, 0.02, 42)
				sub.BackgroundTransparency = 1
				sub.Text = "3D / partículas / GUIs / efeitos reduzidos ao máximo"
				sub.TextColor3 = Color3.fromRGB(130, 130, 130)
				sub.Font = Enum.Font.Code
				sub.TextSize = 10
				sub.Parent = bg
				local exit = Instance.new("TextButton")
				exit.Size = UDim2.new(0, 180, 0, 34)
				exit.Position = UDim2.new(0.5, -90, 1, -60)
				exit.BackgroundColor3 = Color3.fromRGB(48, 40, 40)
				exit.BorderSizePixel = 0
				exit.Text = "DESATIVAR TELA PRETA"
				exit.TextColor3 = Color3.fromRGB(230, 230, 230)
				exit.Font = Enum.Font.GothamBold
				exit.TextSize = 11
				exit.Parent = bg
				Instance.new("UICorner", exit).CornerRadius = UDim.new(0, 5)
				exit.Activated:Connect(function()
					setBlackScreenState(false)
				end)
			end
			blackScreenGui.Enabled = true
			enableBlackScreenPerformance()
		else
			disableBlackScreenPerformance()
			if blackScreenGui then
				blackScreenGui.Enabled = false
			end
		end
	end
	btnBlackScreen.Activated:Connect(function()
		playClickSound()
		setBlackScreenState(not blackScreenActive)
	end)
	Core:AddCleanup("UI", function()
		fotoLoopGeneration += 1
		if blurConn then blurConn:Disconnect(); blurConn = nil end
		for _, effect in ipairs(fotoEffects) do
			if effect and effect.Parent then effect:Destroy() end
		end
		table.clear(fotoEffects)
		for part, original in pairs(originalMaterials) do
			if part and part.Parent then
				pcall(function()
					part.Material = original.Mat
					part.Reflectance = original.Ref
				end)
			end
		end
		table.clear(originalMaterials)
		if fotorealistaActive then
			pcall(function()
				Lighting.GlobalShadows = defaultLighting.GlobalShadows
				Lighting.ShadowSoftness = defaultLighting.ShadowSoftness
				Lighting.Brightness = defaultLighting.Brightness
				Lighting.OutdoorAmbient = defaultLighting.OutdoorAmbient
				Lighting.Ambient = defaultLighting.Ambient
				Lighting.ClockTime = defaultLighting.ClockTime
				Lighting.GeographicLatitude = defaultLighting.GeographicLatitude
			end)
		end
		fotorealistaActive = false
		if blackScreenActive then
			pcall(disableBlackScreenPerformance)
		else
			disconnectBlackScreenConns()
		end
		blackScreenActive = false
		if blackScreenGui then
			blackScreenGui:Destroy()
			blackScreenGui = nil
		end
	end)
		Utils.PerfEnd("VISUAL_UI")
	end
	function System:Init()
		Utils.PerfBegin("OUTROS_UI")
	local outrosScroll = Instance.new("ScrollingFrame")
	outrosScroll.Name = "ArasakaSettingsScroll"
	outrosScroll:SetAttribute("ArasakaNativeScroll", true)
	outrosScroll.Size = UDim2.new(1, -20, 1, -10)
	outrosScroll.Position = UDim2.new(0, 10, 0, 5)
	outrosScroll.BackgroundTransparency = 1
	outrosScroll.BorderSizePixel = 0
	outrosScroll.Active = true
	outrosScroll.ScrollingEnabled = true
	outrosScroll.ScrollingDirection = Enum.ScrollingDirection.Y
	outrosScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	outrosScroll.CanvasSize = UDim2.new()
	outrosScroll.ScrollBarThickness = UserInputService.TouchEnabled and 8 or 4
	outrosScroll.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
	local outrosLayout = Instance.new("UIListLayout", outrosScroll)
	outrosLayout.Padding = UDim.new(0, 6)
	outrosLayout.SortOrder = Enum.SortOrder.LayoutOrder
	local padding = Instance.new("UIPadding", outrosScroll)
	padding.PaddingBottom = UDim.new(0, 20)
	outrosScroll.Parent = tabOutros
	Visual:BuildSettings(outrosScroll)
	local function CriarBotaoOutros(texto, order)
		local btn = Instance.new("TextButton", outrosScroll)
		btn.LayoutOrder = order
		btn.Size = UDim2.new(1, -6, 0, 32)
		btn.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
		btn.BorderSizePixel = 0
		btn.Text = texto .. ": OFF 🔴"
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 11
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		return btn
	end
	local autoSpinWheelActive = false
	local sizeButton = Instance.new("TextButton", outrosScroll)
	sizeButton.Name = "ArasakaPanelSizeButton"
	sizeButton.LayoutOrder = 110
	sizeButton.Size = UDim2.new(1, -6, 0, 48)
	sizeButton.BackgroundColor3 = Color3.fromRGB(35, 25, 38)
	sizeButton.BorderSizePixel = 0
	sizeButton.TextColor3 = Color3.fromRGB(245, 225, 225)
	sizeButton.Font = Enum.Font.GothamBold
	sizeButton.TextSize = 13
	Instance.new("UICorner", sizeButton).CornerRadius = UDim.new(0, 6)
	local sizeNames = {"MENOR", "NORMAL", "MAIOR"}
	local function refreshSizeButton()
		sizeButton.Text = "TAMANHO DO PAINEL: " .. sizeNames[Core.PanelSizeMode]
	end
	Core:TrackConnection("UI", sizeButton.Activated:Connect(function()
		playClickSound()
		Core.PanelSizeMode=Core.PanelSizeMode%3+1;Core.UpdatePanelSize()
		refreshSizeButton()
	end))
	refreshSizeButton()
	-- Panel size preserves the original controls and text layout.
	;(function()
		local hiddenHud,hiddenList=false,false
		local savedHud=setmetatable({},{__mode="k"})
		local savedList=nil
		local starter=game:GetService("StarterGui")
		local hudButton=CriarBotaoOutros("OCULTAR HUD DO TOPO",150)
		local listButton=CriarBotaoOutros("OCULTAR CLASSIFICAÇÃO",160)
		local function paint()
			hudButton.Text="OCULTAR HUD DO TOPO: "..(hiddenHud and"ON 🟢"or"OFF 🔴")
			listButton.Text="OCULTAR CLASSIFICAÇÃO: "..(hiddenList and"ON 🟢"or"OFF 🔴")
			hudButton.BackgroundColor3=hiddenHud and Color3.fromRGB(40,160,40)or Color3.fromRGB(180,30,30)
			listButton.BackgroundColor3=hiddenList and Color3.fromRGB(40,160,40)or Color3.fromRGB(180,30,30)
		end
		local function restoreHud()
			for object,visible in pairs(savedHud)do if object.Parent then object.Visible=visible end end
			table.clear(savedHud)
		end
		local function applyHud()
			local pg=player:FindFirstChild("PlayerGui")
			local gameGui=pg and pg:FindFirstChild("gameGui")
			local menu=gameGui and gameGui:FindFirstChild("hudNewMenu")
			local top=menu and menu:FindFirstChild("Top")
			local slots=top and top:FindFirstChild("InfoSlots")
			if slots and slots:IsA("GuiObject")then
				if savedHud[slots]==nil then savedHud[slots]=slots.Visible end
				slots.Visible=false
			end
		end
		Core:TrackConnection("StatsVisibility",hudButton.Activated:Connect(function()
			playClickSound();hiddenHud=not hiddenHud
			if hiddenHud then applyHud()else restoreHud()end;paint()
		end))
		Core:TrackConnection("StatsVisibility",listButton.Activated:Connect(function()
			playClickSound()
			if not hiddenList then
				local ok,visible=pcall(function()return starter:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)end)
				if not ok then return end
				local changed=pcall(function()starter:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false)end)
				if changed then savedList=visible;hiddenList=true end
			else
				local changed=pcall(function()starter:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,savedList)end)
				if changed then hiddenList=false;savedList=nil end
			end
			paint()
		end))
		Core:StartWorker("UI.StatsVisibility",function(alive)
			while alive()do if hiddenHud then pcall(applyHud)end;task.wait(.3)end
		end)
		Core:AddCleanup("StatsVisibility",function()
			Core:StopWorker("UI.StatsVisibility");restoreHud()
			if hiddenList and savedList~=nil then pcall(function()starter:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,savedList)end)end
			hiddenHud,hiddenList=false,false;paint()
		end)
		paint()
	end)()

-- Gym Mastery: real activity and server-replicated progress only.
;(function()
 tabIcons["Mastery"]="🏅"
 local tab=CriarAba("Mastery","MASTERY")
 local scroll=Instance.new("ScrollingFrame",tab)
 scroll.Name="MasteryScroll";scroll.Size=UDim2.fromScale(1,1);scroll.BackgroundTransparency=1;scroll.BorderSizePixel=0
 scroll.Active=true;scroll.ScrollingEnabled=true;scroll.ScrollingDirection=Enum.ScrollingDirection.Y;scroll.ScrollBarThickness=6
 scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y;scroll.CanvasSize=UDim2.new()
 local layout=Instance.new("UIListLayout",scroll);layout.Padding=UDim.new(0,10);layout.SortOrder=Enum.SortOrder.LayoutOrder
 local pad=Instance.new("UIPadding",scroll);pad.PaddingTop=UDim.new(0,12);pad.PaddingBottom=UDim.new(0,16);pad.PaddingLeft=UDim.new(0,12);pad.PaddingRight=UDim.new(0,12)
 local function label(text,height,order)
  local o=Instance.new("TextLabel",scroll);o.Size=UDim2.new(1,-8,0,height);o.BackgroundTransparency=1;o.Text=text;o.TextSize=15;o.TextWrapped=true
  o.Font=Enum.Font.Gotham;o.TextColor3=Color3.fromRGB(225,225,230);o.TextXAlignment=Enum.TextXAlignment.Left;o.LayoutOrder=order;o.AutoLocalize=false
  return o
 end
 local heading=label("MASTERY // GRANDMASTER",32,1);heading.Font=Enum.Font.GothamBold;heading.TextColor3=Color3.fromRGB(240,60,80)
 label("Completa os cinco níveis das academias 1 a 7, treinando em cada local até conquistar Grandmaster’s Might: +50% de ganho de força. Respeita o tempo real exigido pelo jogo.",86,2)
 local button=Instance.new("TextButton",scroll);button.Name="AutoMastery";button.LayoutOrder=3;button.Size=UDim2.new(1,-8,0,46)
 button.Text="AUTO MASTERY: OFF 🔴";button.Font=Enum.Font.GothamBold;button.TextSize=15;button.TextColor3=Color3.new(1,1,1)
 button.BackgroundColor3=Color3.fromRGB(180,30,45);button.BorderSizePixel=0;button.AutoLocalize=false
 Instance.new("UICorner",button).CornerRadius=UDim.new(0,8)
 local status=label("Desativado.",64,4)
 local ok,config=pcall(function()return require(ReplicatedStorage.shared.config.GymMasteryConfig)end)
 if not ok then status.Text="Mastery indisponível nesta experiência.";button.Active=false;return end
 local data=require(ReplicatedStorage.packages.ReplicatorClient).get("Data")
 local env=(getgenv and getgenv())or _G
 local A={Alive=true,Enabled=false,Busy=false};env.ArasakaMastery=A
 local titles={Frost="Gelo",Mythical="Mítica",Eternal="Eterna",Legends="Lendas",Jungle="Selva",Industrial="Industrial",ZeroDegrees="Zero Graus"}
 local rows={}
 for i,id in ipairs(config.ORDER)do rows[id]=label(i.." // "..titles[id],48,4+i)end
 local function read()return config.Normalize(data:TryIndex({"gymMastery"}))end
 local function char()
  local c=player.Character;local h=c and c:FindFirstChildOfClass("Humanoid");local r=c and c:FindFirstChild("HumanoidRootPart")
  if h and h.Health>0 and r then return c,h,r end
 end
 local train
 local nextRespawnSpot=0
 local function travel(mapName,expectedGym,alternate)
  local circles=workspace:FindFirstChild("areaCircles");local circle
  if circles then for _,o in ipairs(circles:GetChildren())do local name=o:FindFirstChild("areaName");if name and name.Value==mapName and o:FindFirstChild("circleInner")then
	local _,_,rootPart=char()
	if not circle or(rootPart and(o.circleInner.Position-rootPart.Position).Magnitude<(circle.circleInner.Position-rootPart.Position).Magnitude)then circle=o end
   end end end
  assert(circle,"Portal não encontrado: "..tostring(mapName))
  local c,h,r=char();assert(c,"Personagem indisponível para viajar")
  h.Sit=false;h.Jump=true;h:UnequipTools();task.wait(.25)
  r.CFrame=circle.circleInner.CFrame+Vector3.new(0,3,0);r.AssemblyLinearVelocity=Vector3.zero;task.wait(.5)
  local result=ReplicatedStorage.rEvents.areaTravelRemote:InvokeServer("travelToArea",circle)
  assert(result==true or result=="local","O jogo recusou a viagem para "..mapName)
  local deadline=os.clock()+6
  repeat
   if expectedGym and(A.Enabled or Core.MasteryReturning)and A.Alive and train then pcall(train)end
   task.wait(.2)
  until not expectedGym or player:GetAttribute(config.CURRENT_GYM_ATTRIBUTE)==expectedGym or(not A.Enabled and not Core.MasteryReturning)or not A.Alive or os.clock()>=deadline
  if expectedGym then
   assert(player:GetAttribute(config.CURRENT_GYM_ATTRIBUTE)==expectedGym,"O jogo não reconheceu a academia "..mapName)
   if alternate then
	c,h,r=char()
	if c then
	 local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={c};params.RespectCanCollide=true
	 nextRespawnSpot=nextRespawnSpot+1
	 local offsets={Vector3.new(24,0,18),Vector3.new(-24,0,18),Vector3.new(18,0,-24)}
	 for i=1,#offsets do
	  local offset=offsets[(nextRespawnSpot+i-2)%#offsets+1]
	  local origin=r.Position+offset+Vector3.new(0,35,0)
	  local hit=workspace:Raycast(origin,Vector3.new(0,-90,0),params)
	  if hit and hit.Normal.Y>.65 and hit.Instance.CanCollide then r.CFrame=CFrame.new(hit.Position+Vector3.new(0,h.HipHeight+r.Size.Y*.5+1,0));r.AssemblyLinearVelocity=Vector3.zero;break end
	 end
	end
   end
  end
 end
 local function selected(s)
  for _,id in ipairs(config.ORDER)do if s.Levels[id]<config.MAX_LEVEL then return id end end
 end
 train=function()
  if Core.BossFarmPaused or Core.HarvestActionBusy or Core.HarvestBossBusy then return false end
  local c,h=char();if not c then return false end
  local machine=player:FindFirstChild("machineInUse")
  if h.SeatPart or c:GetAttribute("MachineStandingMount")==true or(machine and machine.Value)then
   local event=player:FindFirstChild("muscleEvent");if event then event:FireServer("rep",machine and machine.Value or h.SeatPart)end
   return true
  end
  local bag=player:FindFirstChild("Backpack")
  local tool=c:FindFirstChild("Weight")or(bag and bag:FindFirstChild("Weight"))or c:FindFirstChild("Pushups")or(bag and bag:FindFirstChild("Pushups"))
  if not tool then error("Weight ou Pushups não disponível para treinar.")end
  if tool.Parent~=c then h:EquipTool(tool)end
  tool:Activate()
  local event=player:FindFirstChild("muscleEvent");if event then event:FireServer("rep")end
  return true
 end
 local function paint()
  button.Text=A.Enabled and"AUTO MASTERY: ON 🟢"or"AUTO MASTERY: OFF 🔴"
  button.BackgroundColor3=A.Enabled and Color3.fromRGB(40,140,60)or Color3.fromRGB(180,30,45)
 end
 function A.Stop()A.Enabled=false;paint();if A.Busy then status.Text="Parando // restaurando treino anterior…"end end
 function A.Start()
  if A.Busy or not A.Alive then return end
  local harvest=env.ArasakaHarvestQuests
  if Core.QuestFarmPaused or Core.QuestAgilityTrainingPaused or Core.BossFarmPaused or Core.HarvestActionBusy or Core.HarvestBossBusy then
   A.Enabled=true;A.Busy=true;paint();status.Text="Aguardando a ação atual retornar ao treino para iniciar Maestria…"
   task.spawn(function()
	while A.Alive and A.Enabled and Core:IsAlive()and(Core.QuestFarmPaused or Core.QuestAgilityTrainingPaused or Core.BossFarmPaused or Core.HarvestActionBusy or Core.HarvestBossBusy)do task.wait(.2)end
	A.Busy=false
	if A.Alive and A.Enabled and Core:IsAlive()then A.Enabled=false;A.Start()else A.Enabled=false;paint()end
   end)
   return
  end
  local c,h,r=char();if not c then status.Text="Aguardando personagem.";return end
  local home=r.CFrame;local homeGym=player:GetAttribute(config.CURRENT_GYM_ATTRIBUTE);local homeMap=homeGym and config.GYMS[homeGym]and config.GYMS[homeGym].MapName or "Beach";local originalTool=c:FindFirstChildOfClass("Tool")
  local homeContext=Core:CaptureTrainingReturn(player)
  if not homeContext then status.Text="Não foi possível registrar o local anterior.";return end
  A.Enabled=true;A.Busy=true;Core.MasteryRunning=true;paint()
  task.spawn(function()
   local restored=false
   local success,err=pcall(function()
	local current,lastProgress,lastAt
	local travelFailures=0;local respawned=false;local previousCharacter=c
	while A.Alive and A.Enabled and Core:IsAlive()do
	 if Core.QuestFarmPaused or Core.QuestAgilityTrainingPaused or Core.BossFarmPaused or Core.HarvestActionBusy or Core.HarvestBossBusy then
	  status.Text="Missão em andamento // Maestria retoma no mesmo ponto após o retorno"
	  lastAt=os.clock();task.wait(.2);continue
	 end
	 local readOk,s=pcall(read)
	 if not readOk then
	  status.Text="Aguardando atualização do progresso // Auto Mastery continua ativo."
	  task.wait(2);continue
	 end
	 local id=selected(s)
	 if not id then status.Text="Concluído // sete academias no nível 5. Grandmaster’s Might desbloqueado!";break end
	 c,h,r=char()
	 if not c then status.Text="Aguardando renascimento do personagem…";current=nil;respawned=true;task.wait(.5);continue end
	 if c~=previousCharacter then previousCharacter=c;current=nil;respawned=true end
	 if current~=id then
	  if not A.Enabled or not A.Alive then break end
	  status.Text="Indo para "..titles[id].." // próxima academia pendente."
	  local moved,moveError=pcall(travel,config.GYMS[id].MapName,id,respawned)
	  if not A.Enabled or not A.Alive then break end
	  if not moved then
	   current=nil;travelFailures+=1;A.LastTravelError=tostring(moveError)
	   local now=char();if not now or now~=c then respawned=true end
	   status.Text="Aguardando acesso ao portal "..titles[id].." // tentando novamente.\n"..tostring(moveError):sub(1,180)
	   task.wait(math.min(10,travelFailures*2));continue
	  end
	  -- Commit the target only AFTER the game confirms arrival.
	  current=id;Core.MasteryTargetGym=id;lastProgress=s.Seconds[id];lastAt=os.clock();travelFailures=0;respawned=false;A.LastTravelError=nil
	 end
	 local trained,trainError=pcall(train)
	 if not trained then
	  status.Text="Aguardando ferramenta de treino // Auto Mastery continua ativo."
	  A.LastTrainingError=tostring(trainError);task.wait(2);continue
	 end
	 status.Text=string.format("%s // nível %d/5 // %s de %s\nTreinando; ao completar, segue para a próxima academia.",titles[id],s.Levels[id],config.FormatTime(s.Seconds[id]),config.FormatTime(config.Threshold(id,5)))
	 if s.Seconds[id]>lastProgress then lastProgress=s.Seconds[id];lastAt=os.clock()end
	 if os.clock()-lastAt>30 then
	  status.Text="Sem progresso recente em "..titles[id].." // verificando o portal novamente."
	  current=nil;lastAt=os.clock();task.wait(2);continue
	 end
	 task.wait(.25)
	end
   end)
   A.Enabled=false;paint()
   while Core:IsAlive()and(Core.QuestFarmPaused or Core.QuestAgilityTrainingPaused or Core.BossFarmPaused or Core.HarvestActionBusy or Core.HarvestBossBusy)do
	status.Text="Aguardando retorno da quest para restaurar o local anterior…";task.wait(.2)
   end
   Core.MasteryReturning=true
   local travelOk,travelError=pcall(travel,homeMap,homeGym)
   if not travelOk then warn("[ARASAKA MASTERY RETURN PORTAL]",travelError)end
   local returnOk,returnResult=pcall(function()Core.MasteryReturning=true;return Core:RestoreTrainingReturn(player,homeContext,function()return not Core:IsAlive()end)end)
   restored=returnOk and returnResult==true
   if not restored then
	c,h,r=char();if c then h:UnequipTools();h.Sit=false;h.Jump=true;task.wait(.2);r.CFrame=home;r.AssemblyLinearVelocity=Vector3.zero;if originalTool and originalTool.Parent then h:EquipTool(originalTool)end end
   end
   Core.MasteryReturning=false;Core.MasteryTargetGym=nil;A.Busy=false;Core.MasteryRunning=false
   if not success then status.Text="Interrompido: "..tostring(err);warn("[ARASAKA MASTERY]",err)
   elseif status.Text:find("Parando",1,true)then status.Text="Desativado // retorno ao treino anterior solicitado."end
  end)
 end
 Core:TrackConnection("UI",button.Activated:Connect(function()playClickSound();if A.Enabled then A.Stop()else A.Start()end end))
 Core:AddCleanup("Mastery",function()A.Alive=false;A.Stop();if env.ArasakaMastery==A then env.ArasakaMastery=nil end end)
 Core:StartWorker("UI.MasteryProgress",function(alive)
  while alive()and A.Alive do
   if not tab.Visible then task.wait(2);continue end
   local ok,s=pcall(read)
   if ok then for i,id in ipairs(config.ORDER)do rows[id].Text=string.format("%d // %s · NÍVEL %d/5\n%s / %s",i,titles[id],s.Levels[id],config.FormatTime(s.Seconds[id]),config.FormatTime(config.Threshold(id,5)))end end
   task.wait(1)
  end
 end)
end)()

;(function()
 tabIcons["Status"]="📊"
 local tab=CriarAba("Status","STATUS")
 local chosen=player
 local page=Instance.new("Frame",tab);page.Size=UDim2.fromScale(1,1);page.BackgroundTransparency=1
 local function text(parent,value,pos,size,fontSize)
  local o=Instance.new("TextLabel",parent);o.Text=value;o.Position=pos;o.Size=size;o.TextSize=fontSize or 15;o.Font=Enum.Font.GothamBold;o.TextColor3=Color3.fromRGB(235,235,240);o.BackgroundTransparency=1;o.TextXAlignment=Enum.TextXAlignment.Left;o.TextWrapped=true;o.AutoLocalize=false;return o
 end
 local title=text(page,"STATUS // JOGADOR",UDim2.fromOffset(12,4),UDim2.new(1,-24,0,30),17)
 title.TextColor3=Color3.fromRGB(240,60,80)
 local function button(name,x)
  local o=Instance.new("TextButton",page);o.Text=name;o.Position=UDim2.new(x,12,0,40);o.Size=UDim2.new(.5,-18,0,40);o.TextSize=15;o.Font=Enum.Font.GothamBold;o.TextColor3=Color3.new(1,1,1);o.BackgroundColor3=Color3.fromRGB(31,30,35);o.BorderSizePixel=0;o.AutoLocalize=false;Instance.new("UICorner",o).CornerRadius=UDim.new(0,8);return o
 end
 local mine=button("EU",0);local people=button("JOGADORES",.5)
 local function scrolling(name)
  local o=Instance.new("ScrollingFrame",page);o.Name=name;o.Position=UDim2.fromOffset(12,90);o.Size=UDim2.new(1,-24,1,-100);o.BackgroundTransparency=1;o.BorderSizePixel=0;o.Active=true;o.ScrollingEnabled=true;o.ScrollingDirection=Enum.ScrollingDirection.Y;o.ScrollBarThickness=6;o.AutomaticCanvasSize=Enum.AutomaticSize.Y;o.CanvasSize=UDim2.new()
  local l=Instance.new("UIListLayout",o);l.Padding=UDim.new(0,8);l.SortOrder=Enum.SortOrder.LayoutOrder
  local pad=Instance.new("UIPadding",o);pad.PaddingBottom=UDim.new(0,12)
  return o
 end
 local stats=scrolling("PlayerStatsScroll");local users=scrolling("StatusPlayersScroll");users.Visible=false
 local identity=Instance.new("Frame",stats);identity.Name="StatusIdentity";identity.Size=UDim2.new(1,-8,0,70);identity.BackgroundColor3=Color3.fromRGB(24,23,29);identity.BorderSizePixel=0;identity.LayoutOrder=0
 Instance.new("UICorner",identity).CornerRadius=UDim.new(0,9)
 local avatar=Instance.new("ImageLabel",identity);avatar.Size=UDim2.fromOffset(48,48);avatar.Position=UDim2.fromOffset(10,10);avatar.BackgroundTransparency=1;Instance.new("UICorner",avatar).CornerRadius=UDim.new(1,0)
 local who=text(identity,"",UDim2.fromOffset(70,6),UDim2.new(1,-80,0,58),15)
 local fields={
  {"💪 Força","Strength"},{"🛡️ Durabilidade","Durability"},{"⚡ Agilidade","Agility"},
  {"⚔️ Kills totais","Kills"},{"😇 Good Karma","goodKarma"},{"😈 Bad Karma","evilKarma"},
  {"🔄 Renascimentos","Rebirths"},{"🥊 Brawls","Brawls"},{"👑 Tempo de Muscle King","muscleKingTime"},
 }
 local rows={}
 for i,f in ipairs(fields)do
  local card=Instance.new("Frame",stats);card.Name="Status_"..f[2];card.Size=UDim2.new(1,-8,0,72);card.BackgroundColor3=Color3.fromRGB(24,23,29);card.BorderSizePixel=0;card.LayoutOrder=i
  Instance.new("UICorner",card).CornerRadius=UDim.new(0,8)
  text(card,f[1],UDim2.fromOffset(12,5),UDim2.new(1,-24,0,24),14)
  local value=text(card,"—",UDim2.fromOffset(12,32),UDim2.new(1,-24,0,32),16)
  rows[i]={card=card,value=value}
 end
 local function full(value)
  local n=tonumber(value);if not n or n~=n or math.abs(n)==math.huge then return "Não disponível"end
  local raw=string.format("%.0f",n)
  local sign=raw:sub(1,1)=="-"and"-"or"";if sign~=""then raw=raw:sub(2)end
  return sign..raw:reverse():gsub("(%d%d%d)","%1."):reverse():gsub("^%.","")
 end
 local function read(p,key)
  if not p or p.Parent~=Players then return nil end
  local root=p:FindFirstChild(key);if root and root:IsA("ValueBase")then return root.Value end
  local leader=p:FindFirstChild("leaderstats");local stat=leader and leader:FindFirstChild(key)
  if stat and stat:IsA("ValueBase")then return stat.Value end
 end
 local function show(p)
  chosen=p or player;stats.Visible=true;users.Visible=false;stats.CanvasPosition=Vector2.zero
  mine.BackgroundColor3=chosen==player and Color3.fromRGB(160,27,46)or Color3.fromRGB(31,30,35)
  people.BackgroundColor3=chosen~=player and Color3.fromRGB(160,27,46)or Color3.fromRGB(31,30,35)
  who.Text=chosen.DisplayName.." (@"..chosen.Name..")"..(chosen==player and" (eu)"or"")
  avatar.Image="rbxthumb://type=AvatarHeadShot&id="..chosen.UserId.."&w=150&h=150"
 end
 local function rebuild()
  for _,o in ipairs(users:GetChildren())do if o:IsA("GuiObject")then o:Destroy()end end
  local list=Players:GetPlayers();table.sort(list,function(a,b)return a.Name:lower()<b.Name:lower()end)
  for i,p in ipairs(list)do
   local row=Instance.new("TextButton",users);row.Name="StatusPlayerChoice";row.Text="";row.Size=UDim2.new(1,-8,0,64);row.BackgroundColor3=Color3.fromRGB(24,23,29);row.BorderSizePixel=0;row.LayoutOrder=i;Instance.new("UICorner",row).CornerRadius=UDim.new(0,8)
   local image=Instance.new("ImageLabel",row);image.Position=UDim2.fromOffset(8,10);image.Size=UDim2.fromOffset(42,42);image.BackgroundTransparency=1;image.Image="rbxthumb://type=AvatarHeadShot&id="..p.UserId.."&w=150&h=150";Instance.new("UICorner",image).CornerRadius=UDim.new(1,0)
   text(row,p.DisplayName.."\n@"..p.Name..(p==player and" (eu)"or""),UDim2.fromOffset(62,4),UDim2.new(1,-74,1,-8),14)
   row.Activated:Connect(function()show(p)end)
  end
 end
 Core:TrackConnection("UI",mine.Activated:Connect(function()playClickSound();show(player)end))
 Core:TrackConnection("UI",people.Activated:Connect(function()playClickSound();rebuild();stats.Visible=false;users.Visible=true;mine.BackgroundColor3=Color3.fromRGB(31,30,35);people.BackgroundColor3=Color3.fromRGB(160,27,46)end))
 Core:TrackConnection("UI",Players.PlayerAdded:Connect(function()if users.Visible then rebuild()end end))
 Core:TrackConnection("UI",Players.PlayerRemoving:Connect(function(p)if chosen==p then show(player)end;if users.Visible then task.defer(rebuild)end end))
 show(player)
 Core:StartWorker("UI.PlayerStatus",function(alive)
  local measure=game:GetService("TextService")
  while alive()do
   if not tab.Visible then task.wait(2);continue end
   if chosen.Parent~=Players then show(player)end
   for i,f in ipairs(fields)do
	local value=read(chosen,f[2]);local formatted=full(value)
	if f[2]=="muscleKingTime"and tonumber(value)then
	 local seconds=math.max(0,math.floor(tonumber(value)))
	 formatted=full(seconds).." segundos\n"..math.floor(seconds/86400).." dias, "..math.floor(seconds/3600)%24 .." horas, "..math.floor(seconds/60)%60 .." minutos e "..seconds%60 .." segundos"
	end
	local row=rows[i];row.value.Text=formatted
	local width=math.max(80,row.value.AbsoluteSize.X)
	local height=math.max(32,measure:GetTextSize(formatted,row.value.TextSize,row.value.Font,Vector2.new(width,100000)).Y+6)
	row.value.Size=UDim2.new(1,-24,0,height);row.card.Size=UDim2.new(1,-8,0,40+height)
   end
   task.wait(1)
  end
 end)
end)()

	local btnSpinWheel = CriarBotaoOutros("GIRAR ROLETA 🎰", 210)

;(function()
 tabIcons["Quests"]="📜"
 local questTab=CriarAba("Quests","QUEST AURA")
 local ok,err=pcall(function()
-- ARASAKA // HARVEST GUIDE — painel separado, progresso confirmado pelo servidor.
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local RunService=game:GetService("RunService")
local UserInputService=game:GetService("UserInputService")
local p=Players.LocalPlayer
local env=(getgenv and getgenv())or _G
if env.ArasakaHarvestQuests then
 local previous=env.ArasakaHarvestQuests;previous.Destroy()
 local finish=os.clock()+15;while previous.Alive and os.clock()<finish do task.wait(.1)end
 if previous.Alive then warn("[ARASAKA HARVEST] O painel anterior ainda está encerrando. Tente novamente.");return end
end
local package=require(RS.shared.config.ThanksgivingQuestConfig)
local Config,Calendar=package.Config,package.Calendar
local Data=require(RS.packages.ReplicatorClient).get("Data")
local events=RS:WaitForChild("rEvents")
local A={Alive=true,Enabled=false,Token=0,Status="Desativado",Mode="idle",OwnedPets={},ProtectedBirdies={}}
env.ArasakaHarvestQuests=A
local connections,cleanups={},{ }
local function connect(signal,fn)local c=signal:Connect(fn);table.insert(connections,c);return c end
local function setStatus(text)
 A.Status = text
end
local function character()
 local c=p.Character;local h=c and c:FindFirstChildOfClass("Humanoid");local r=c and c:FindFirstChild("HumanoidRootPart")
 if c and h and r and h.Health>0 then return c,h,r end
end
local function pets()
 local result={};local f=p:FindFirstChild("petsFolder")
 if f then for _,tier in ipairs(f:GetChildren())do if tier:IsA("Folder")then for _,pet in ipairs(tier:GetChildren())do if pet:IsA("StringValue")then table.insert(result,pet)end end end end end
 return result
end
for _,pet in ipairs(pets())do if pet.Name=="Blue Birdie"then A.ProtectedBirdies[pet]=true end end
local function allDays()
 local raw=Data:TryIndex({Config.SAVE_KEY});local save=Calendar.ReadSave(raw)
 return Calendar.GetDays(save,workspace:GetServerTimeNow(),tonumber(Data:TryIndex({"Rebirths"}))or 0)
end
local function currentDay()
 for _,day in ipairs(allDays())do if day.Status=="Active"or day.Status=="Complete"then return day end end
end
local function requirement(day,key)
 for _,o in ipairs(day and day.Objectives or{})do if o.Key==key then return o end end
end
local function remaining(day,key)
 local o=requirement(day,key);return o and math.max(0,o.Count-o.Progress)or 0
end
local function active(token)return A.Alive and A.Enabled and token==A.Token end
local function waitUntil(check,seconds,token)
 local finish=os.clock()+seconds
 repeat if token and not active(token)then return false end;if check()then return true end;task.wait(.05)until os.clock()>=finish
 return check()
end
local function evolved(pet)local v=pet:FindFirstChild("evolved");return v and v.Value==true end
local function sellOwned(keepBirdies,token)
 local f=p:FindFirstChild("petsFolder")
 for pet in pairs(A.OwnedPets)do
  if token and not active(token)then return false end
  if not pet.Parent or not f or not pet:IsDescendantOf(f)then A.OwnedPets[pet]=nil
  elseif not(keepBirdies and pet.Name=="Blue Birdie"and not evolved(pet))then
   events.sellPetEvent:FireServer("sellPet",pet)
   if not waitUntil(function()return not pet.Parent or not pet:IsDescendantOf(f)end,1.5,token)then
	setStatus("Venda do pet novo ainda não confirmada: "..pet.Name);return false
   end
   A.OwnedPets[pet]=nil
  end
 end
 return true
end
local function openPet(token)
 if not sellOwned(false,token)then return false end
 local before={};for _,pet in ipairs(pets())do before[pet]=true end
 setStatus("Abrindo Blue Crystal // vendendo apenas pets novos")
 local result=table.pack(pcall(function()return events.openCrystalRemote:InvokeServer("openCrystal","Blue Crystal")end))
 if not result[1]then setStatus("Falha ao abrir cristal: "..tostring(result[2]));return false end
 if result[2]==nil then
  setStatus("Aguardando abertura: "..tostring(result[8]or"intervalo do cristal"))
  task.wait(1);return false
 end
 if result[6]==true then return true end -- the game's own auto-sell already handled it
 waitUntil(function()for _,pet in ipairs(pets())do if not before[pet]then return true end end;return false end,.7,token)
 for _,pet in ipairs(pets())do if not before[pet]then A.OwnedPets[pet]=true end end
 return sellOwned(false,token)
end
local function evolvePet(token,day)
 for pet in pairs(A.ProtectedBirdies)do if pet.Parent and not evolved(pet)then
  setStatus("Dia 5: há Blue Birdies anteriores. Guarde-os antes de evoluir por nome.");return false
 end end
 if not sellOwned(true,token)then return false end
 local before=requirement(day,"evolve").Progress
 local beforeEvolution={};for _,pet in ipairs(pets())do beforeEvolution[pet]=true end
 local count=0;for pet in pairs(A.OwnedPets)do if pet.Parent and pet.Name=="Blue Birdie"and not evolved(pet)then count+=1 end end
 if count>0 then
  events.petEvolveEvent:FireServer("evolvePet","Blue Birdie")
  if waitUntil(function()local d=currentDay();return not d or d.Day~=day.Day or(requirement(d,"evolve")and requirement(d,"evolve").Progress>before)end,.7,token)then
   waitUntil(function()
	for _,pet in ipairs(pets())do if not beforeEvolution[pet]and pet.Name=="Blue Birdie"and evolved(pet)then A.OwnedPets[pet]=true;return true end end
	return false
   end,1,token)
   return sellOwned(true,token)
  end
 end
 if count>=12 then setStatus("Evolução não confirmada; compra de novas cópias pausada.");return false end
 local beforePets={};for _,pet in ipairs(pets())do beforePets[pet]=true end
 local shop=RS.shared.runtime:FindFirstChild("cPetShopFolder");local item=shop and shop:FindFirstChild("Blue Birdie")
 if not item then setStatus("Blue Birdie indisponível na loja.");return false end
 local ok,accepted=pcall(function()return events.cPetShopRemote:InvokeServer(item)end)
 if not ok or accepted~=true then setStatus("Compra de Blue Birdie recusada; confira gemas/espaço.");return false end
 waitUntil(function()for _,pet in ipairs(pets())do if not beforePets[pet]then return true end end;return false end,1.5,token)
 for _,pet in ipairs(pets())do if not beforePets[pet]then A.OwnedPets[pet]=true end end
 setStatus("Dia 5 // preparando cópias novas para evolução")
 return true
end
local home,hold,collisionState
local function releaseHold()if hold then hold:Destroy();hold=nil end end
local function jump()
 local _,h,r=character();if not h then return false end
 h.Sit=false;h.Jump=true;h:ChangeState(Enum.HumanoidStateType.Jumping)
 r.AssemblyLinearVelocity=Vector3.new(0,28,0);task.wait(.18);return true
end
local function keyE(seconds)
 local vim=game:GetService("VirtualInputManager")
 vim:SendKeyEvent(true,Enum.KeyCode.E,false,game);task.wait(seconds or .1);vim:SendKeyEvent(false,Enum.KeyCode.E,false,game)
end
local function beginAction()
 while(Core.MasteryTravelling or Core.MasteryReturning)and A.Alive and A.Enabled and Core:IsAlive()do task.wait(.1)end
 if not A.Alive or not A.Enabled then return false end
 if home then return true end
 if FarmQuestPaused then setStatus("Outra quest está usando o treino; aguardando.");return false end
 local c,h,r=character();if not c then return false end
 local context=Core:CaptureTrainingReturn(p)
 Core.HarvestActionBusy=true
 if PauseFarmsForQuest()==false then Core.HarvestActionBusy=false;return false end
 home={CFrame=r.CFrame,Tool=c:FindFirstChildOfClass("Tool"),Mounted=h.SeatPart~=nil or c:GetAttribute("MachineStandingMount")==true,Context=context}
 jump();h:UnequipTools();return true
end
local function restoreHome()
 releaseHold();A.Mode="idle"
 if collisionState then for part,v in pairs(collisionState)do if part.Parent then part.CanCollide=v end end;collisionState=nil end
 if not home then Core.HarvestActionBusy=false;return true end
 local saved=home
 local c,h,r
 if not waitUntil(function()c,h,r=character();return c~=nil end,12)then return false end
 if saved.Context then
  if not Core:RestoreTrainingReturn(p,saved.Context,function()return not Core:IsAlive()end)then return false end
 else
  jump();r.Anchored=false;h.PlatformStand=false;r.CFrame=saved.CFrame;r.AssemblyLinearVelocity=Vector3.zero
  if saved.Tool and saved.Tool.Parent then h:EquipTool(saved.Tool)end
 end
 home=nil;ResumeFarmsAfterQuest();Core.HarvestActionBusy=false;return true
end
local function ensureTool(name)
 local c,h=character();if not c then return end
 local b=p:FindFirstChild("Backpack");local tool=c:FindFirstChild(name)or(b and b:FindFirstChild(name))
 if tool and tool:IsA("Tool")then if tool.Parent~=c then h:EquipTool(tool)end;return tool end
end
local function sendReps(n)
 local event=p:FindFirstChild("muscleEvent");if not event then return end
 for _=1,n do event:FireServer("rep")end
end
local function observeCurrentTraining(token,day,keys)
 local function score(d)
  local total=0
  for _,key in ipairs(keys)do local o=requirement(d,key);total+=o and(tonumber(o.Progress)or 0)or 0 end
  return total
 end
 local before=score(day);local deadline=os.clock()+5
 setStatus("Dia "..day.Day.." // verificando o treino atual por 5 segundos")
 while active(token)and os.clock()<deadline do
  local d=currentDay();if not d or d.Day~=day.Day or d.Status=="Complete"then return true end
  local c,h=character()
  if c then
   local tool=c:FindFirstChildOfClass("Tool")
   if tool then pcall(function()tool:Activate()end)end
   if tool or h.SeatPart or c:GetAttribute("MachineStandingMount")==true then sendReps(6)end
  end
  task.wait(.1)
 end
 if not active(token)then return true end
 local d=currentDay();return not d or d.Day~=day.Day or score(d)>before
end
local function harvestMachinePose()
 if not Core.MasteryRunning then
  return CFrame.new(-80.8689117,3.8657813,1890.79395,.402077,0,.915606,0,1,0,-.915606,0,.402077)
 end
 local ok,config=pcall(function()return require(RS.shared.config.GymMasteryConfig)end)
 local gym=Core.MasteryTargetGym or p:GetAttribute(ok and config.CURRENT_GYM_ATTRIBUTE or"GymMasteryGym")
 local definition=ok and config.GYMS[gym]
 local bounds=workspace
 for _,name in ipairs(definition and definition.Bounds or{})do bounds=bounds and bounds:FindFirstChild(name)end
 if not definition or not bounds or not bounds:IsA("BasePart")then
  setStatus("Aguardando os limites da academia da Maestria para escolher a máquina.");return nil
 end
 local c,h,r=character();if not r then return nil end
 local candidates={};local folder=workspace:FindFirstChild("machinesFolder")
 if folder then for _,machine in ipairs(folder:GetChildren())do
  local seat=machine:FindFirstChild("interactSeat",true)
  if seat and seat:IsA("BasePart")and(not seat:IsA("Seat")or not seat.Occupant or seat.Occupant==h)then
   local localPosition=bounds.CFrame:PointToObjectSpace(seat.Position)
   local half=bounds.Size*.5
   if math.abs(localPosition.X)<=half.X and math.abs(localPosition.Z)<=half.Z and math.abs(localPosition.Y)<=half.Y+80 then
	local requirement=machine:FindFirstChild("strengthRequirement")or machine:FindFirstChild("requiredStrength")or machine:FindFirstChild("strengthRequired")
	local leaders=p:FindFirstChild("leaderstats");local strength=leaders and leaders:FindFirstChild("Strength")
	if not requirement or not strength or strength.Value>=(tonumber(requirement.Value)or 0)then
	 local gain=machine:FindFirstChild("strengthGain")
	 table.insert(candidates,{Seat=seat,Requirement=requirement and tonumber(requirement.Value)or 0,Gain=gain and tonumber(gain.Value)or 0,Distance=(r.Position-seat.Position).Magnitude})
	end
   end
  end
 end end
 table.sort(candidates,function(a,b)
  if a.Requirement~=b.Requirement then return a.Requirement<b.Requirement end
  if a.Gain~=b.Gain then return a.Gain<b.Gain end
  return a.Distance<b.Distance
 end)
 local selected=candidates[1]
 if not selected then setStatus("Nenhuma máquina disponível na academia atual; aguardando sem sair da Maestria.");return nil end
 local seat=selected.Seat
 return seat.CFrame*CFrame.new(0,4,-5),seat
end

local function trainMachine(token,day)
 if observeCurrentTraining(token,day,{"machine"})then return true end
 local pose,machineTarget=harvestMachinePose();if not pose then task.wait(1);return false end
 if not beginAction()then return false end
 A.Mode="machine";local c,h,r=character();if not c then return false end
 h:UnequipTools()
 local scale=h:FindFirstChild("BodyHeightScale")
 if scale and scale.Value>1.001 then
  events.changeSpeedSizeRemote:InvokeServer("changeSize",1)
  if not waitUntil(function()return scale.Value<=1.001 end,3,token)then setStatus("Máquina: tamanho 1 não confirmado.");return false end
 end
 local mounted=h.SeatPart~=nil or c:GetAttribute("MachineStandingMount")==true
 if not mounted then
  r.CFrame=pose;r.AssemblyLinearVelocity=Vector3.zero
  setStatus("Dia "..day.Day.." // preparando máquina")
  local camera=workspace.CurrentCamera;local previous=camera and{Type=camera.CameraType,CFrame=camera.CFrame,Focus=camera.Focus}
  local function unlock()
   if previous and camera.Parent then camera.CameraType=previous.Type;camera.CFrame=previous.CFrame;camera.Focus=previous.Focus end
  end
  local ok,err=pcall(function()
   if camera then camera.CameraType=Enum.CameraType.Scriptable;camera.CFrame=machineTarget and CFrame.lookAt(r.Position+Vector3.new(8,7,8),machineTarget.Position)or CFrame.new(-75.5653,10.8699,1895.2441,.642787,-.476716,.599639,0,.782772,.622308,-.766045,-.400012,.503156)end
   local deadline=os.clock()+4;while active(token)and os.clock()<deadline do task.wait(.1)end
   if not active(token)then return end
   for _=1,2 do keyE(.1);if waitUntil(function()return h.SeatPart~=nil or c:GetAttribute("MachineStandingMount")==true end,2.5,token)then break end end
  end)
  unlock();if not ok then setStatus("Falha ao interagir com máquina: "..tostring(err));return false end
 end
 local before=requirement(day,"machine").Progress
 local last=before;local gainedAt=os.clock();local deadline=os.clock()+35
 while active(token)and os.clock()<deadline do
  local d=currentDay();if not d or d.Day~=day.Day or remaining(d,"machine")==0 then return true end
  local now=requirement(d,"machine").Progress
  if now>last then last=now;gainedAt=os.clock()end
  if os.clock()-gainedAt>6 then setStatus("Máquina sem progresso confirmado; reposicionando.");return false end
  local char,hum=character();if not char then return false end;hum:UnequipTools()
  sendReps(6);setStatus("Máquina // "..now.."/"..requirement(d,"machine").Count)
  task.wait(.1)
 end
 return last>before
end
local function bossTarget()
 local e=workspace:FindFirstChild("Events");local arena=e and e:FindFirstChild("BossArena")
 if not arena then return end
 for _,boss in ipairs(arena:GetChildren())do
  if boss.Name:match("^Boss%d+$")or boss.Name=="BossAdmin"or boss.Name=="BossRainbow"then
   local health=tonumber(boss:GetAttribute("Health"));local hum=boss:FindFirstChildOfClass("Humanoid")
   if (health and health>0)or(not health and hum and hum.Health>0)then
	local part=boss:FindFirstChild("Boss")or boss.PrimaryPart or boss:FindFirstChild("HumanoidRootPart")or boss:FindFirstChildWhichIsA("BasePart")
	if part then return boss,part end
   end
  end
 end
end
local function fightBoss(token,day)
 local boss=bossTarget();if not boss then return false end
 -- Standard runtime owns the original farm position, equipment and restoration.
 if not restoreHome()then return false end
 while(Core.MasteryTravelling or Core.MasteryReturning)and active(token)do task.wait(.1)end
 if not active(token)then return false end
 return Core:RunHarvestBoss(boss,function()return not active(token)end,function(message)setStatus("Dia "..day.Day.." // "..message)end)
end
local function trainReps(token,day,rebirth)
 if not rebirth and observeCurrentTraining(token,day,{"train","strength"})then return true end
 if not beginAction()then return end
 A.Mode="train";local started=os.clock()
 while active(token)and os.clock()-started<20 do
  local d=currentDay();if not d or d.Day~=day.Day or d.Status=="Complete" or d.Status=="Claimed" then return end
  local left=rebirth and remaining(d,"rebirth")or(remaining(d,"train")+remaining(d,"strength"))
  if left==0 then return end
  local c,h=character()
  if not c then
   setStatus("Dia "..day.Day.." // aguardando personagem após renascer")
   task.wait(.2);continue
  end
  -- Rebirth may move the tool to Backpack or replace the character and tool.
  local tool=ensureTool("Weight")or ensureTool("Pushups")
  if not tool or tool.Parent~=c then
   setStatus("Dia "..day.Day.." // aguardando ferramenta de treino")
   task.wait(.2);continue
  end
  pcall(function()tool:Activate()end)
  sendReps(8)
  if rebirth then
   Core:RequestFarmRebirth(p,events.rebirthRemote,"Harvest")
  end
  setStatus("Dia "..day.Day..(rebirth and" // treinando para renascer"or" // repetindo treino"));task.wait(.1)
 end
end
local function work(token)
 while active(token)do
  if Core.MasteryTravelling or Core.MasteryReturning or(Core.BossFarmPaused and not Core.HarvestBossBusy)then task.wait(.2);continue end
  local day=currentDay()
  if not Calendar.IsLive(workspace:GetServerTimeNow())then setStatus("Evento ainda não começou ou já terminou.");break end
  if not day then setStatus("Dias liberados concluídos // aguardando a próxima liberação.");task.wait(2)
  elseif day.Status=="Complete"then
   restoreHome();setStatus("Resgatando recompensa do dia "..day.Day)
   local ok,res=pcall(function()return events[Config.REMOTE_NAME]:InvokeServer("claim",day.Day)end)
   if not ok or type(res)~="table"or not res.Ok then setStatus("Resgate não confirmado: "..tostring(type(res)=="table"and res.Reason or res));task.wait(2)else task.wait(.6)end
  elseif remaining(day,"hatch")>0 then openPet(token);task.wait(.2)
  elseif remaining(day,"evolve")>0 then evolvePet(token,day);task.wait(.2)
  elseif remaining(day,"machine")>0 then trainMachine(token,day);restoreHome()
  elseif remaining(day,"train")+remaining(day,"strength")>0 then trainReps(token,day,false);restoreHome()
  elseif remaining(day,"rebirth")>0 then trainReps(token,day,true);restoreHome()
  elseif remaining(day,"boss")>0 and bossTarget()then fightBoss(token,day);restoreHome()
  else
   restoreHome()
   setStatus(remaining(day,"kills")>0 and "Eliminações pendentes" or remaining(day,"play")>0 and("Dia "..day.Day.." // aguardando tempo normal de jogo; bosses continuam sendo verificados.")or("Dia "..day.Day.." // aguardando boss nascer"))
   task.wait(.5)
  end
 end
end
-- UI is appended by the builder.

local function make(class,props,parent)
 local o=Instance.new(class);for k,v in pairs(props)do o[k]=v end
 if o:IsA("GuiBase2d")then o.AutoLocalize=false end;o.Parent=parent;return o
end
local frame=Instance.new("Frame",questTab)
frame.Name="HarvestContent";frame.Size=UDim2.fromScale(1,1);frame.BackgroundTransparency=1;frame.BorderSizePixel=0
local targetGui=frame
make("TextLabel",{Position=UDim2.fromOffset(12,0),Size=UDim2.new(1,-24,0,44),BackgroundTransparency=1,Text="THANKSGIVING // HARVEST GUIDE",TextSize=16,Font=Enum.Font.GothamBold,TextColor3=Color3.fromRGB(240,60,80),TextXAlignment=Enum.TextXAlignment.Left},frame)
local toggle=make("TextButton",{Position=UDim2.fromOffset(12,50),Size=UDim2.new(1,-24,0,42),BackgroundColor3=Color3.fromRGB(162,27,46),BorderSizePixel=0,Text="AUTO QUEST: OFF",TextSize=15,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1)},frame)
make("UICorner",{CornerRadius=UDim.new(0,8)},toggle)
local status=make("TextLabel",{Position=UDim2.fromOffset(14,98),Size=UDim2.new(1,-28,0,58),BackgroundTransparency=1,Text=A.Status,TextSize=14,Font=Enum.Font.Gotham,TextColor3=Color3.fromRGB(220,220,230),TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left},frame)
local scroll=make("ScrollingFrame",{Name="HarvestDays",Position=UDim2.fromOffset(12,166),Size=UDim2.new(1,-24,1,-180),BackgroundTransparency=1,BorderSizePixel=0,Active=true,ScrollingEnabled=true,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=7,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()},frame)
make("UIListLayout",{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder},scroll)
make("UIPadding",{PaddingBottom=UDim.new(0,12)},scroll)
local rows={}
local names={play="Jogar (minutos)",hatch="Abrir pets",boss="Derrotar bosses",machine="Repetições na máquina",train="Repetições de treino",strength="Ganhar força",evolve="Evoluir pets",kills="Eliminar jogadores",rebirth="Renascimentos"}
local statuses={Active="EM ANDAMENTO",Complete="PRONTO PARA RESGATAR",Claimed="RESGATADO",Locked="BLOQUEADO"}
for i=1,#Config.Days do
 local card=make("Frame",{Size=UDim2.new(1,-8,0,136),BackgroundColor3=Color3.fromRGB(25,23,30),BorderSizePixel=0,LayoutOrder=i},scroll)
 make("UICorner",{CornerRadius=UDim.new(0,8)},card)
 local label=make("TextLabel",{Position=UDim2.fromOffset(10,6),Size=UDim2.new(1,-20,0,28),BackgroundTransparency=1,Text="DIA "..i,TextSize=14,Font=Enum.Font.GothamBold,TextColor3=Color3.fromRGB(235,66,87),TextXAlignment=Enum.TextXAlignment.Left},card)
 local body=make("TextLabel",{Position=UDim2.fromOffset(10,36),Size=UDim2.new(1,-20,1,-42),BackgroundTransparency=1,Text="",TextSize=14,Font=Enum.Font.Gotham,TextColor3=Color3.fromRGB(220,220,230),TextWrapped=true,TextYAlignment=Enum.TextYAlignment.Top,TextXAlignment=Enum.TextXAlignment.Left},card)
 rows[i]={title=label,body=body}
end
local function finishDestroy()
 A.Alive=false;releaseHold()
 for _,fn in ipairs(cleanups)do pcall(fn)end
 for _,c in ipairs(connections)do c:Disconnect()end
 targetGui:Destroy();if env.ArasakaHarvestQuests==A then env.ArasakaHarvestQuests=nil end
end
function A.Stop()
 A.Enabled=false;A.Token+=1;toggle.Text="AUTO QUEST: OFF"
 setStatus(A.WorkerBusy and"Parando // restaurando local anterior"or"Desativado")
end
function A.Start()
 if not A.Alive or A.WorkerBusy then return false end
 A.Token+=1;A.Enabled=true;A.WorkerBusy=true;local token=A.Token
 toggle.Text="AUTO QUEST: ON"
 task.spawn(function()
  local ok,err=pcall(work,token)
  A.Enabled=false
  local restored=pcall(restoreHome)
  A.WorkerBusy=false
  if not ok then setStatus("Erro: "..tostring(err));warn("[ARASAKA HARVEST ERROR]",err)end
  if toggle.Parent then toggle.Text="AUTO QUEST: OFF"end
  if A.ClosePending then finishDestroy()end
 end)
 return true
end
function A.Destroy()
 if not A.Alive then return end
 A.ClosePending=true;A.Stop()
 if not A.WorkerBusy then pcall(restoreHome);finishDestroy()end
end
connect(toggle.Activated,function()if A.Enabled then A.Stop()else A.Start()end end)
Core:AddCleanup("HarvestQuests",A.Destroy)
connect(p.Idled,function()
 if not A.Alive or not A.Enabled then return end
 pcall(function()
  local user=game:GetService("VirtualUser");user:CaptureController();user:ClickButton2(Vector2.zero)
 end)
end)
task.spawn(function()
 while A.Alive do
  local ok,days=pcall(allDays)
  if ok then for _,day in ipairs(days)do
   local row=rows[day.Day];local lines={}
   for _,o in ipairs(day.Objectives)do table.insert(lines,string.format("%s: %s / %s",names[o.Key]or o.Key,tostring(o.Progress),tostring(o.Count)))end
   if day.LockReason=="Calendar"then table.insert(lines,"Liberação: "..os.date("!%d/%m %H:%M",day.UnlocksAt-10800).." (Brasília)")
   elseif day.LockReason=="Previous"then table.insert(lines,"Conclua e resgate o dia anterior.")end
   row.title.Text="DIA "..day.Day.." // "..(statuses[day.Status]or day.Status)
   row.body.Text=table.concat(lines,"\n")
  end end
  status.Text=A.Status;task.wait(.5)
 end
end)


 end)
	if not ok then
		warn("[Quest Aura] Inicialização:", err)
		local playerGui = player:FindFirstChildOfClass("PlayerGui")
		local scroll = Instance.new("ScrollingFrame",questTab)
		scroll.Name = "QuestAuraReadOnly"
		scroll.Size = UDim2.fromScale(1,1)
		scroll.BackgroundTransparency = 1
		scroll.BorderSizePixel = 0
		scroll.ScrollingEnabled = true
		scroll.ScrollingDirection = Enum.ScrollingDirection.Y
		scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
		scroll.CanvasSize = UDim2.new()
		scroll.ScrollBarThickness = 6
		scroll.Active = true
		local layout = Instance.new("UIListLayout",scroll)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout.Padding = UDim.new(0,7)
		local function label(text, size, position, order)
			local value = Instance.new("TextLabel")
			value.Size = UDim2.new(1,-24,0,size)
			value.Position = UDim2.fromOffset(12,position)
			value.LayoutOrder = order or 0
			value.BackgroundTransparency = 1
			value.Font = Enum.Font.GothamMedium
			value.TextColor3 = Color3.fromRGB(240,241,247)
			value.TextSize = 14
			value.TextWrapped = true
			value.TextXAlignment = Enum.TextXAlignment.Left
			value.Text = text
			return value
		end
		local title = label("QUEST AURA  /  MODO CONSULTA",36,0,1)
		title.Font = Enum.Font.GothamBold
		title.TextColor3 = Color3.fromRGB(244,83,108)
		title.Parent = scroll
		local status = label("O módulo do evento falhou. A automação está indisponível nesta sessão.",52,0,2)
		status.Parent = scroll
		local rows = {}
		for day=1,9 do
			local card = Instance.new("Frame",scroll)
			card.Size = UDim2.new(1,-24,0,66)
			card.LayoutOrder = day+2
			card.BackgroundColor3 = Color3.fromRGB(26,27,35)
			Instance.new("UICorner",card).CornerRadius = UDim.new(0,9)
			local name = label("",28,5)
			name.Font = Enum.Font.GothamBold
			name.Parent = card
			local state = label("",25,35)
			state.TextColor3 = Color3.fromRGB(205,212,225)
			state.Parent = card
			rows[day] = {card=card,name=name,state=state}
			card.Visible = false
		end
		local function nativeText(root, key)
			local node = root and root:FindFirstChild(key,true)
			return node and (node:IsA("TextLabel") or node:IsA("TextButton")) and node.Text or nil
		end
		Core:StartWorker("UI.QuestAuraReadOnly",function(alive)
			while alive() and scroll.Parent do
				if questTab.Visible then
					local native = playerGui and playerGui:FindFirstChild("thanksgivingNPCQuests")
					local visibleDays = 0
					for day,row in ipairs(rows) do
						local source = native and native:FindFirstChild("Day"..day,true)
						local claim = source and source:FindFirstChild("ClaimReward",true)
						local mission = nativeText(source,"QuestName")
						local state = nativeText(claim,"ButtonLabel")
						row.card.Visible = mission ~= nil and mission ~= ""
						if row.card.Visible then
							visibleDays += 1
							row.name.Text = "Dia "..day.."  •  "..mission
							if state == "CLAIMED" then state = "Resgatado"
							elseif state and state:sub(1,11) == "UNLOCKS IN " then state = "Libera em "..state:sub(12)
							elseif state == "CLAIM" then state = "Confira os objetivos no NPC"
							end
							row.state.Text = state or "Estado não exibido pelo jogo"
						end
					end
					local tip = visibleDays==0 and " A tela de missões do jogo ainda não carregou." or " Dados exibidos pelo jogo:"
					status.Text = "O módulo do evento falhou. A automação está indisponível nesta sessão."..tip
				end
				task.wait(1)
			end
		end)
	end

end)()

	local btnEatAllBoosts = CriarBotaoOutros("AUTO BOOSTS 💊", 220)

	;(function()
	  local button=CriarBotaoOutros("USAR TODOS PROTEIN EGG + TROPICAL SHAKE",230)
	  button.LayoutOrder=230
	  local running=false;local alive=true;local cancel=false
	  Core:AddCleanup("BulkProteinTropical",function()alive=false;cancel=true end)
	  Core:TrackConnection("UI",button.Activated:Connect(function()
	   if running then cancel=true;button.Text="PARANDO CONSUMO...";return end
	   running=true;cancel=false
	   task.spawn(function()
		local ok,err=pcall(function()
		 local folder=player:FindFirstChild("consumablesFolder")
		 local events=game:GetService("ReplicatedStorage"):FindFirstChild("rEvents")
		 local remote=events and events:FindFirstChild("consumeBoostEvent")
		 assert(folder and remote,"Inventário ou evento indisponível")
		 -- Consumption has no relation to gifting, isFortune, or item origin.
		 local function inventory()
		  local items={}
		  for _,item in ipairs(folder:GetChildren())do
		   if item:IsA("StringValue")and(item.Name=="Protein Egg"or item.Name=="Tropical Shake")then table.insert(items,item)end
		  end
		  return items
		 end
		 local confirmed=0;local attempts={}
		 while alive and not cancel do
		  local items=inventory()
		  if #items==0 then button.Text="CONCLUÍDO // TODOS USADOS ("..confirmed..")";return end
		  local attempted=false
		  for _,item in ipairs(items)do
		   if not alive or cancel then break end
		   if item.Parent==folder and (attempts[item]or 0)<5 then
			attempted=true;attempts[item]=(attempts[item]or 0)+1
			button.Text="USANDO TODOS // RESTAM "..#inventory().." // CLIQUE PARA PARAR"
			remote:FireServer(item,1)
			local deadline=os.clock()+.4
			repeat task.wait(.05)until item.Parent~=folder or os.clock()>=deadline or not alive or cancel
			if item.Parent~=folder then confirmed+=1 end
		   end
		  end
		  if not attempted then
		   button.Text="JOGO NÃO CONFIRMOU "..#inventory().." ITENS // CLIQUE PARA TENTAR NOVAMENTE";return
		  end
		  task.wait(.5)
		 end
		 if alive then button.Text="CONSUMO PARADO // CLIQUE PARA USAR TODOS"end
		end)
		if not ok and alive then button.Text="FALHA AO USAR ITENS // TENTE NOVAMENTE";warn("[ARASAKA CONSUMIR TODOS]",err)end
		running=false
	   end)
	  end))
	end)()

	local btnAutoBesteira = CriarBotaoOutros("AUTO BESTEIRA 🍫", 240)
	local btnServerHop = CriarBotaoOutros("SERVIDOR COM MENOS PESSOAS 🌐", 310)
	local btnRejoin = CriarBotaoOutros("REJOIN 🔄", 320)
	local btnMelhorPing = CriarBotaoOutros("PROCURAR MELHOR PING 📡", 330)
	btnServerHop.Text = "SERVIDOR COM MENOS PESSOAS 🌐"
	btnRejoin.Text = "REJOIN 🔄"
	btnMelhorPing.Text = "PROCURAR MELHOR PING 📡"
	local testPrefsFile = "Arasaka_Premium_Crystal_Test_" .. tostring(player.UserId) .. ".json"
	local testPrefs = {saveConfig = true, autoRejoin = false}
	local function saveTestPrefs()
		if type(writefile) ~= "function" then return false end
		local ok = pcall(function()
			writefile(testPrefsFile, HttpService:JSONEncode(testPrefs))
		end)
		return ok
	end
	if type(readfile) == "function" then
		pcall(function()
			if type(isfile) == "function" and not isfile(testPrefsFile) then return end
			local loaded = HttpService:JSONDecode(readfile(testPrefsFile))
			if type(loaded) == "table" then
				if type(loaded.saveConfig)=="boolean" then testPrefs.saveConfig=loaded.saveConfig end
				if type(loaded.autoRejoin)=="boolean" then testPrefs.autoRejoin=loaded.autoRejoin end
			end
		end)
	end
	local btnSaveConfig = CriarBotaoOutros("SAVE CONFIG 💾", 340)
	local btnAutoRejoin = CriarBotaoOutros("AUTO REJOIN 🔄", 350)
	local function updateTestButtons()
		btnSaveConfig.Text = "SAVE CONFIG 💾: " .. (testPrefs.saveConfig and "ON 🟢" or "OFF 🔴")
		btnAutoRejoin.Text = "AUTO REJOIN 🔄: " .. (testPrefs.autoRejoin and "ON 🟢" or "OFF 🔴")
	end
	updateTestButtons()
	btnSaveConfig.Activated:Connect(function()
		testPrefs.saveConfig = not testPrefs.saveConfig
		local ok = saveTestPrefs()
		updateTestButtons()
		if not ok then warn("[ARASAKA][SAVE] Executor sem writefile ou falha ao salvar") end
	end)
	btnAutoRejoin.Activated:Connect(function()
		testPrefs.autoRejoin = not testPrefs.autoRejoin
		if testPrefs.saveConfig then saveTestPrefs() end
		updateTestButtons()
	end)
	local rejoinPending = false
	local function requestAutoRejoin()
		if not testPrefs.autoRejoin or rejoinPending then return end
		rejoinPending = true
		task.spawn(function()
			task.wait(3)
			local ok,err = pcall(function()
				TeleportService:Teleport(game.PlaceId, player)
			end)
			if not ok then
				warn("[ARASAKA][AUTO REJOIN] Falhou: ", err)
				rejoinPending = false
			end
		end)
	end
	pcall(function()
		local coreGui=game:GetService("CoreGui")
		local promptGui=coreGui:FindFirstChild("RobloxPromptGui")
		if promptGui then
			local overlay=promptGui:FindFirstChild("promptOverlay")
			if overlay then
				Core:TrackConnection("UI", overlay.ChildAdded:Connect(function(child)
					if child.Name=="ErrorPrompt" then requestAutoRejoin() end
				end))
			end
		end
	end)
	local serverHopBusy = false
	local function IrServidorMenosCheio()
		if serverHopBusy then return end
		serverHopBusy = true
		local textoOriginal = btnServerHop.Text
		btnServerHop.Text = "PROCURANDO SERVIDOR..."
		btnServerHop.BackgroundColor3 = Color3.fromRGB(125, 25, 25)
		task.spawn(function()
			local melhorServidor = nil
			local menorQuantidade = math.huge
			local cursor = nil
			for _ = 1, 5 do
				local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId)
					.. "/servers/Public?sortOrder=Asc&limit=100"
				if cursor and cursor ~= "" then
					url = url .. "&cursor=" .. HttpService:UrlEncode(cursor)
				end
				local ok, resposta = pcall(function()
					return HttpService:JSONDecode(game:HttpGet(url))
				end)
				if not ok or type(resposta) ~= "table" then
					break
				end
				for _, servidor in ipairs(resposta.data or {}) do
					local playing = tonumber(servidor.playing) or math.huge
					local maxPlayers = tonumber(servidor.maxPlayers) or 0
					if servidor.id
						and servidor.id ~= game.JobId
						and playing < maxPlayers
						and playing < menorQuantidade then
						melhorServidor = servidor.id
						menorQuantidade = playing
					end
				end
				cursor = resposta.nextPageCursor
				if not cursor or cursor == "" or menorQuantidade == 0 then
					break
				end
			end
			if melhorServidor then
				btnServerHop.Text = "ENTRANDO // " .. tostring(menorQuantidade) .. " PLAYER(S)"
				task.wait(0.25)
				local ok = pcall(function()
					TeleportService:TeleportToPlaceInstance(game.PlaceId, melhorServidor, player)
				end)
				if not ok then
					btnServerHop.Text = "FALHA AO TROCAR SERVIDOR"
					task.wait(1.5)
				end
			else
				btnServerHop.Text = "NENHUM SERVIDOR ENCONTRADO"
				task.wait(1.5)
			end
			if btnServerHop and btnServerHop.Parent then
				btnServerHop.Text = textoOriginal
				btnServerHop.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
			end
			serverHopBusy = false
		end)
	end
	btnServerHop.Activated:Connect(function()
		playClickSound()
		IrServidorMenosCheio()
	end)
	local melhorPingBusy = false
	local function ProcurarServidorMelhorPing()
		if melhorPingBusy then
			return
		end
		melhorPingBusy = true
		btnMelhorPing.Text = "PROCURANDO MELHOR CONEXAO..."
		btnMelhorPing.BackgroundColor3 = Color3.fromRGB(125, 25, 25)
		task.wait(0.25)
		local sucesso, erroTeleport = pcall(function()
			TeleportService:Teleport(game.PlaceId, player)
		end)
		if not sucesso then
			warn("[ARASAKA] Falha no matchmaking:", erroTeleport)
			btnMelhorPing.Text = "FALHA // TENTE NOVAMENTE"
			btnMelhorPing.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
			melhorPingBusy = false
		end
	end
	btnMelhorPing.Activated:Connect(function()
		playClickSound()
		ProcurarServidorMelhorPing()
	end)
	btnRejoin.Activated:Connect(function()
		playClickSound()
		if (ArasakaI18n.Sources[btnRejoin] or btnRejoin.Text) == "REENTRANDO..." then return end
		btnRejoin.Text = "REENTRANDO..."
		btnRejoin.BackgroundColor3 = Color3.fromRGB(125, 25, 25)
		task.delay(0.15, function()
			local ok = pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
			end)
			if not ok and btnRejoin and btnRejoin.Parent then
				btnRejoin.Text = "FALHA NO REJOIN"
				task.wait(1.5)
				if btnRejoin and btnRejoin.Parent then
					btnRejoin.Text = "REJOIN 🔄"
					btnRejoin.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
				end
			end
		end)
	end)
	Core:StartWorker("UI.FortuneWheel", function(isAlive)
		while isAlive() do
			if autoSpinWheelActive then
				local rEvents = ReplicatedStorage:FindFirstChild("rEvents")
				local rspin = rEvents and rEvents:FindFirstChild("openFortuneWheelRemote")
				local chances = ReplicatedStorage:FindFirstChild("shared") and ReplicatedStorage.shared:FindFirstChild("catalogs") and ReplicatedStorage.shared.catalogs:FindFirstChild("fortuneWheelChances") and ReplicatedStorage.shared.catalogs.fortuneWheelChances:FindFirstChild("Fortune Wheel")
				if rspin and chances then
					pcall(function() rspin:InvokeServer("openFortuneWheel", chances) end)
				end
				for i = 1, 10 do
					if not autoSpinWheelActive or not Core:IsAlive() then break end
					task.wait(0.1)
				end
			else
				task.wait(0.1)
			end
		end
	end)
	btnSpinWheel.Activated:Connect(function()
		playClickSound()
		autoSpinWheelActive = not autoSpinWheelActive
		btnSpinWheel.Text = "GIRAR ROLETA: " .. (autoSpinWheelActive and "ON 🟢" or "OFF 🔴")
		btnSpinWheel.BackgroundColor3 = autoSpinWheelActive and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(180, 30, 30)
	end)
	;(function()
local env=(getgenv and getgenv())or _G
if env.ArasakaAutoBoosts then env.ArasakaAutoBoosts.Close() end
local alive,enabled=true,false
local schedule=env.ArasakaBoostScheduleV1 or {};env.ArasakaBoostScheduleV1=schedule
local regular={"Protein Egg","Tropical Shake"}
local xp={"Spooky XP Elixir III","Spooky XP Elixir II","Spooky XP Elixir I"}
local allowed={};for _,n in ipairs(regular)do allowed[n]=1800 end;for _,n in ipairs(xp)do allowed[n]=900 end
allowed["Tropical Shake"]=300
local lastResult="Desativado // itens raros preservados"
local boostStatus=Instance.new("TextLabel",outrosScroll)
boostStatus.Name="AutoBoostStatus";boostStatus.LayoutOrder=221;btnEatAllBoosts.LayoutOrder=220
boostStatus.Size=UDim2.new(1,-6,0,58);boostStatus.BackgroundTransparency=1
boostStatus.TextColor3=Color3.fromRGB(185,185,195);boostStatus.Font=Enum.Font.Gotham
boostStatus.TextSize=13;boostStatus.TextWrapped=true;boostStatus.TextXAlignment=Enum.TextXAlignment.Left
local function timer(name)
 local f=player:FindFirstChild("boostTimersFolder");local v=f and f:FindFirstChild(name)
 if v and(v:IsA("NumberValue")or v:IsA("IntValue"))then return math.max(0,v.Value)end
 return 0
end
local function stock(name)
 local f=player:FindFirstChild("consumablesFolder");local entry,count=nil,0
 if f then for _,v in ipairs(f:GetChildren())do if v.Name==name and v:IsA("StringValue")then count+=1;entry=entry or v end end end
 return entry,count
end
local function xpActive()
 for _,n in ipairs(xp)do if timer(n)>0 or ((schedule[n] and schedule[n].due or 0)>os.time()) then return true end end
 return false
end
local function remaining(name)
 return math.max(timer(name),(schedule[name]and schedule[name].due or 0)-os.time(),0)
end
local function render()
 if not alive then return end
 btnEatAllBoosts.Text=enabled and "AUTO BOOSTS: ON 🟢" or "AUTO BOOSTS: OFF 🔴"
 btnEatAllBoosts.BackgroundColor3=enabled and Color3.fromRGB(40,140,60) or Color3.fromRGB(180,30,30)
 boostStatus.Text="Protein Egg • Tropical Shake • XP III → II → I\n"..lastResult
end
local busy=false
local function consume(name)
 if not allowed[name]or busy or not alive or not enabled or remaining(name)>0 then return false end
 local state=schedule[name]or {};schedule[name]=state
 if os.time()<(state.retry or 0)then return false end
 if name:find("Spooky XP",1,true)and xpActive()then return false end
 if player:GetAttribute("InFortuneAnimation")==true then return false end
 local char=player.Character;local hum=char and char:FindFirstChildOfClass("Humanoid")
 if not hum or hum.Health<=0 then return false end
 local entry=stock(name);if not entry then return false end
 local r=game:GetService("ReplicatedStorage"):FindFirstChild("rEvents")
 local remote=r and r:FindFirstChild("consumeBoostEvent")
 if not remote or not remote:IsA("RemoteEvent")then lastResult="Evento de consumo indisponível";return false end
 busy=true;state.retry=os.time()+60
 local before=timer(name)
 local ok,err=pcall(function()remote:FireServer(entry,1)end)
 if ok then
  local deadline=os.clock()+5
  repeat
   if entry.Parent==nil or timer(name)>before then
	-- Timers replicated by the server override the provisional interval.
	local duration=timer(name)
	state.due=os.time()+(duration>0 and duration or allowed[name]);state.retry=0
	lastResult = "Usado: " .. name
	busy=false;return true
   end
   task.wait(.1)
  until not alive or os.clock()>=deadline
 end
 lastResult=ok and("Sem confirmação: "..name)or("Falha: "..name)
 warn("[ARASAKA AUTO BOOST]",lastResult,err or"");busy=false;return false
end

Core:TrackConnection("UI",btnEatAllBoosts.Activated:Connect(function()
 playClickSound();enabled=not enabled;render()
end))
Core:AddCleanup("AutoBoosts",function()alive=false;enabled=false;Core:StopWorker("UI.Consumables")end)
render()
Core:StartWorker("UI.Consumables",function(isAlive)
 while alive and isAlive() do
  if enabled then
   for _,name in ipairs(regular)do if not alive or not enabled or not isAlive()then break end;consume(name)end
   if alive and enabled and isAlive() and not xpActive()then
	for _,name in ipairs(xp)do if stock(name)then consume(name);break end end
   end
  end
  if alive then render();task.wait(2)end
 end
end)
end)()
	;(function()
		local enabled=false
		local actions={
			["Energy Shake"]="energyShake",["Protein Shake"]="proteinShake",
			["TOUGH Bar"]="toughBar",["ULTRA Shake"]="ultraShake",["Protein Bar"]="proteinBar",
		}
		local function render()
			btnAutoBesteira.Text="AUTO BESTEIRA: "..(enabled and "ON 🟢"or"OFF 🔴")
			btnAutoBesteira.BackgroundColor3=enabled and Color3.fromRGB(40,160,40)or Color3.fromRGB(180,30,30)
		end
		Core:TrackConnection("UI",btnAutoBesteira.Activated:Connect(function()
			playClickSound();enabled=not enabled
			if not enabled then Core:StopWorker("UI.AutoBesteira")end
			render()
			if enabled then Core:StartWorker("UI.AutoBesteira",function(isAlive)
				while enabled and isAlive()do
					local character=player.Character
					local backpack=player:FindFirstChild("Backpack")
					local event=getMuscleEvent()
					for name,action in pairs(actions)do
						if not enabled or not isAlive()then break end
						local tool=(character and character:FindFirstChild(name))or(backpack and backpack:FindFirstChild(name))
						if tool and event then pcall(function()event:FireServer(action,tool)end)end
					end
					task.wait(.05)
				end
			end)end
		end))
		Core:AddCleanup("AutoBesteira",function()enabled=false;Core:StopWorker("UI.AutoBesteira")end)
		render()
	end)()

	local function limparNomeFuncao(texto)
		texto = tostring(texto or "")
		texto = texto:gsub("%s*:%s*ON%s*🟢", "")
		texto = texto:gsub("%s*:%s*OFF%s*🔴", "")
		texto = texto:gsub("%s*ON%s*🟢", "")
		texto = texto:gsub("%s*OFF%s*🔴", "")
		texto = texto:gsub("^%s+", ""):gsub("%s+$", "")
		return texto ~= "" and texto or "FUNÇÃO"
	end
	local function estadoDoTexto(texto)
		texto = string.upper(tostring(texto or ""))
		if texto:find("%f[%a]ON%f[%A]") then return true end
		if texto:find("%f[%a]OFF%f[%A]") then return false end
		return nil
	end
	local botoesNotificacaoConectados = setmetatable({}, {__mode = "k"})
	local function conectarNotificacaoBotao(botao)
		if not botao:IsA("TextButton") or botoesNotificacaoConectados[botao] then return end
		if not botao:IsDescendantOf(screenGui) then return end
		botoesNotificacaoConectados[botao] = true
		Core.MemAuditCounters.watchedButtons += 1
		local ultimoEstado = estadoDoTexto(botao.Text)
		local textoConn = botao:GetPropertyChangedSignal("Text"):Connect(function()
			if not botao.Parent or not Core:IsAlive() then return end
			local atual = estadoDoTexto(botao.Text)
			if atual == nil then return end
			local anterior = ultimoEstado
			ultimoEstado = atual
			if anterior ~= nil and anterior ~= atual then
				Core:NotificarToggle(limparNomeFuncao(botao.Text), atual)
			end
		end)
		local cliqueConn = botao.Activated:Connect(function()
			if not Core:IsAlive() or not botao.Parent then return end
			if botao:FindFirstChild("ActiveLine") then return end
			if estadoDoTexto(botao.Text) ~= nil then return end
			local texto = botao.Text
			local upper = string.upper(texto or "")
			local ehAcao = upper:find("TELEPORT", 1, true)
				or upper:find("REJOIN", 1, true)
				or upper:find("SERVIDOR", 1, true)
				or upper:find("MELHOR PING", 1, true)
			if ehAcao then Core:Notify(limparNomeFuncao(texto), "Ação iniciada.", 2) end
		end)
	end
	local function iniciarNotificacoesUniversais()
		for _, objeto in ipairs(screenGui:GetDescendants()) do
			conectarNotificacaoBotao(objeto)
		end
		local conexaoNovoBotao = screenGui.DescendantAdded:Connect(function(objeto)
			if objeto:IsA("TextButton") then
				task.defer(function()
					conectarNotificacaoBotao(objeto)
				end)
			end
		end)
		if Core then
			Core:TrackConnection("NotificacoesUniversais", conexaoNovoBotao)
		end
		 
	end
	iniciarNotificacoesUniversais()
	local DashboardModule = {
		Name = "Dashboard",
		Connections = {},
		Initialized = false
	}
	function DashboardModule:Init()
		if self.Initialized then return end
		self.Initialized = true
		local card = Instance.new("Frame")
		card.Name = "ArasakaDashboard"
		card.Parent = tabInicio
		card.BackgroundColor3 = Color3.fromRGB(7, 7, 7)
		card.BorderSizePixel = 0
		card.Position = UDim2.new(0, 14, 0, 310)
		card.Size = UDim2.new(1, -28, 0, 145)
		local stroke = Instance.new("UIStroke")
		stroke.Parent = card
		stroke.Color = Color3.fromRGB(70, 18, 18)
		stroke.Thickness = 1
		local title = Instance.new("TextLabel")
		title.Parent = card
		title.BackgroundTransparency = 1
		title.Position = UDim2.new(0, 14, 0, 5)
		title.Size = UDim2.new(1, -28, 0, 20)
		title.Font = Enum.Font.GothamBold
		title.TextSize = 13
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextColor3 = Color3.fromRGB(244, 247, 252)
		title.Text = "ARASAKA // PAINEL DO SISTEMA"
		local info = Instance.new("TextLabel")
		info.Parent = card
		info.BackgroundTransparency = 1
		info.Position = UDim2.new(0, 16, 0, 34)
		info.Size = UDim2.new(1, -32, 0, 105)
		info.Font = Enum.Font.GothamMedium
		info.TextSize = 13
		info.TextXAlignment = Enum.TextXAlignment.Left
		info.TextYAlignment = Enum.TextYAlignment.Top
		info.TextColor3 = Color3.fromRGB(222, 222, 222)
		info.TextWrapped = true
		local fpsFrames, fpsElapsed, fpsValue = 0, 0, 0
		local function formatUptime(seconds)
			seconds = math.max(0, math.floor(seconds))
			local h = math.floor(seconds / 3600)
			local m = math.floor((seconds % 3600) / 60)
			local s = seconds % 60
			return string.format("%02d:%02d:%02d", h, m, s)
		end
		local function refresh()
			if not Core or Core:GetConfig("memPauseDashboard", false) then return end
			local workerCount = 0
			for _, worker in pairs(Core.Workers) do
				if worker.running then workerCount += 1 end
			end
			local playersNow = #Players:GetPlayers()
			local maxPlayers = Players.MaxPlayers
			info.Text = string.format(
				"VERSAO  // %s\nTEMPO ATIVO  // %s\nFPS  // %d    JOGADORES  // %d/%d\nPROCESSOS  // %d em execucao\nCONEXOES  // %d\nCHAT  // %s",
				tostring(Core.Version),
				formatUptime(os.clock() - Core.StartedAt),
				fpsValue,
				playersNow,
				maxPlayers,
				workerCount,
				Core:GetConnectionCount(),
				(Core.Modules.Chat and Core.States.Chat) and "CARREGADO" or "EM ESPERA"
			)
		end
		local conn = RunService.RenderStepped:Connect(function(dt)
			fpsFrames += 1
			fpsElapsed += dt
			if fpsElapsed >= 0.5 then
				fpsValue = math.floor((fpsFrames / fpsElapsed) + 0.5)
				fpsFrames = 0
				fpsElapsed = 0
				refresh()
			end
		end)
		if Core then
			Core:TrackConnection("Dashboard", conn)
		else
			table.insert(self.Connections, conn)
		end
		refresh()
		 
	end
	function DashboardModule:Stop()
		if Core then
			Core:CleanupOwner("Dashboard")
		end
		for _, connection in ipairs(self.Connections) do
			pcall(function() connection:Disconnect() end)
		end
		table.clear(self.Connections)
	end
	if Core then
		Core:RegisterModule("Dashboard", DashboardModule)
		local okDash, errDash = Core:StartModule("Dashboard")
		if not okDash then
			warn("[ARASAKA][MODULE:Dashboard] Falha:", errDash)
		end
	else
		DashboardModule:Init()
	end
	local ProcessPanelModule = {
		Name = "ProcessPanel",
		Connections = {}
	}
	function ProcessPanelModule:Init()
		if self.Initialized then return end
		self.Initialized = true
		local title = Instance.new("TextLabel")
		title.Name = "ProcessManagerTitle"
		title.Parent = outrosScroll
		title.LayoutOrder = 410
		title.BackgroundTransparency = 1
		title.Size = UDim2.new(1, -12, 0, 24)
		title.Font = Enum.Font.GothamBold
		title.TextSize = 14
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextColor3 = Color3.fromRGB(228, 234, 243)
		title.Text = "SISTEMA // GERENCIADOR DE PROCESSOS"
		local status = Instance.new("TextLabel")
		status.Name = "ProcessManagerStatus"
		status.Parent = outrosScroll
		status.LayoutOrder = 420
		status.BackgroundTransparency = 1
		status.Size = UDim2.new(1, -12, 0, 48)
		status.Font = Enum.Font.Code
		status.TextSize = 11
		status.TextWrapped = true
		status.TextTruncate = Enum.TextTruncate.AtEnd
		status.TextXAlignment = Enum.TextXAlignment.Left
		status.TextYAlignment = Enum.TextYAlignment.Top
		status.TextColor3 = Color3.fromRGB(182, 194, 209)
		status.Text = "PROCESSOS // NENHUM ATIVO"
		local stopButton = Instance.new("TextButton")
		stopButton.Name = "MasterStopButton"
		stopButton.Parent = outrosScroll
		stopButton.LayoutOrder = 430
		stopButton.Size = UDim2.new(1, -12, 0, 34)
		stopButton.BackgroundColor3 = Color3.fromRGB(45, 8, 8)
		stopButton.BorderSizePixel = 0
		stopButton.Font = Enum.Font.GothamBold
		stopButton.TextSize = 13
		stopButton.TextColor3 = Color3.fromRGB(255, 90, 90)
		stopButton.Text = "PARAR TODOS OS PROCESSOS"
		local stroke = Instance.new("UIStroke")
		stroke.Parent = stopButton
		stroke.Color = Color3.fromRGB(120, 25, 25)
		stroke.Thickness = 1
		local notifyButton = Instance.new("TextButton")
		notifyButton.Name = "NotificationToggle"
		notifyButton.Parent = outrosScroll
		notifyButton.LayoutOrder = 130
		notifyButton.Size = UDim2.new(1, -12, 0, 32)
		notifyButton.BackgroundColor3 = Color3.fromRGB(20, 27, 39)
		notifyButton.BorderSizePixel = 0
		notifyButton.Font = Enum.Font.GothamBold
		notifyButton.TextSize = 13
		notifyButton.TextColor3 = Color3.fromRGB(185, 185, 185)
		local function refreshNotifyButton()
			local enabled = Core and Core:GetConfig("notifications", true)
			notifyButton.Text = "NOTIFICAÇÕES ARASAKA // " .. (enabled and "ON" or "OFF")
		end
		local notifyConnection = notifyButton.Activated:Connect(function()
			if not Core then return end
			local nextValue = not Core:GetConfig("notifications", true)
			Core:SetConfig("notifications", nextValue)
			refreshNotifyButton()
		end)
		if Core then
			Core:TrackConnection("ProcessPanel", notifyConnection)
		end
		refreshNotifyButton()
		local compactButton = Instance.new("TextButton")
		compactButton.Name = "CompactStatusToggle"
		compactButton.Parent = outrosScroll
		compactButton.LayoutOrder = 140
		compactButton.Size = UDim2.new(1, -12, 0, 32)
		compactButton.BackgroundColor3 = Color3.fromRGB(20, 27, 39)
		compactButton.BorderSizePixel = 0
		compactButton.Font = Enum.Font.GothamBold
		compactButton.TextSize = 12
		compactButton.TextColor3 = Color3.fromRGB(185, 185, 185)
		local function atualizarBotaoCompacto()
			local ativo = Core and Core:GetConfig("compactStatus", false)
			compactButton.Text = "STATUS COMPACTO // " .. (ativo and "ON" or "OFF")
		end
		local compactConnection = compactButton.Activated:Connect(function()
			if not Core then return end
			local novoValor = not Core:GetConfig("compactStatus", false)
			Core:SetConfig("compactStatus", novoValor)
			atualizarBotaoCompacto()
		end)
		if Core then
			Core:TrackConnection("ProcessPanel", compactConnection)
		end
		atualizarBotaoCompacto()
		local function refresh()
			if Core:GetConfig("memPauseProcessPanel", false) then return end
			if not ProcessControlModule then
				status.Text = "PROCESSOS // CONTROLE OFFLINE"
				return
			end
			local running = {}
			for name, worker in pairs(Core.Workers) do
				if worker.running then
					table.insert(running, name)
				end
			end
			table.sort(running)
			local connectionCount = 0
			if Core then
				for _, connections in pairs(Core.Connections) do
					connectionCount += #connections
				end
			end
			local compacto = Core and Core:GetConfig("compactStatus", false)
			if compacto then
				status.Text = "PROCESSOS // " .. tostring(#running)
					.. "   |   CONEXÕES // " .. tostring(connectionCount)
			elseif #running == 0 then
				status.Text = "PROCESSOS // 0   |   CONEXÕES // " .. tostring(connectionCount)
			else
				status.Text = "ATIVOS // " .. table.concat(running, " | ")
					.. "   // CONEXÕES " .. tostring(connectionCount)
			end
		end
		local masterStopConnection = stopButton.Activated:Connect(function()
			if playClickSound then
				pcall(playClickSound)
			end
			if ProcessControlModule then
				ProcessControlModule:StopAllManagedWorkers()
			end
			refresh()
		end)
		if Core then
			Core:TrackConnection("ProcessPanel", masterStopConnection)
		else
			table.insert(self.Connections, masterStopConnection)
		end
		local elapsed = 0
		local refreshConnection = RunService.Heartbeat:Connect(function(dt)
			elapsed += dt
			if elapsed >= 0.5 then
				elapsed = 0
				refresh()
			end
		end)
		if Core then
			Core:TrackConnection("ProcessPanel", refreshConnection)
		else
			table.insert(self.Connections, refreshConnection)
		end
		refresh()
		 
	end
	function ProcessPanelModule:Stop()
		if Core then
			Core:CleanupOwner("ProcessPanel")
		end
		for _, connection in ipairs(self.Connections) do
			pcall(function()
				connection:Disconnect()
			end)
		end
		table.clear(self.Connections)
	end
	if Core then
		Core:RegisterModule("ProcessPanel", ProcessPanelModule)
		local okPanel, errPanel = Core:StartModule("ProcessPanel")
		if not okPanel then
			warn("[ARASAKA][MODULE:ProcessPanel] Falha:", errPanel)
		end
	else
		ProcessPanelModule:Init()
	end
	;(function()
		local function section(text,order)
			local label=Instance.new("TextLabel",outrosScroll)
			label.Name="SettingsSection_"..order;label.LayoutOrder=order;label.Size=UDim2.new(1,-8,0,36)
			label.BackgroundTransparency=1;label.Font=Enum.Font.GothamBold;label.TextSize=15
			label.TextXAlignment=Enum.TextXAlignment.Left;label.TextColor3=Color3.fromRGB(236,64,88);label.Text=text
		end
		section("PAINEL E INTERFACE",100)
		section("BOOSTS E ITENS DO JOGO",200)
		section("SERVIDOR E CONFIGURAÇÃO SALVA",300)
		section("GERENCIADOR DE PROCESSOS",400)
		local button=CriarBotaoOutros("TAMANHO DAS OPÇÕES",120)
		button.Name="ArasakaOptionSizeButton";button.Size=UDim2.new(1,-6,0,48)
		local names={"NORMAL","GRANDE","EXTRA GRANDE"}
		local function paint()button.Text="TAMANHO DAS OPÇÕES: "..names[ArasakaOptionSizing.Mode]end
		Core:TrackConnection("UI",button.Activated:Connect(function()
			playClickSound();ArasakaOptionSizing:SetMode(ArasakaOptionSizing.Mode%3+1);paint()
		end))
		ArasakaOptionSizing.Mode=1;ArasakaOptionSizing:Start();paint()
	end)()

		Utils.PerfEnd("OUTROS_UI")
	end
	Core:RegisterModule("System", System)
	local systemOk, systemErr = Core:StartModule("System")
	if not systemOk then warn("[ARASAKA][MODULE:System] Falha:", systemErr) end
	local SystemUIModule = { Name = "SystemUI" }
	function SystemUIModule:Init()
		local minimizado = false
		local TAMANHO_NORMAL = isMobileUI and UDim2.new(0, 720, 0, 520) or UDim2.new(0, 820, 0, 520)
		local miniLogo = Instance.new("ImageButton")
		miniLogo.Name = "ArasakaMinimizedLogo"
		miniLogo.Size = UDim2.fromOffset(52, 52)
		miniLogo.AnchorPoint = Vector2.new(0, 0)
		miniLogo.Position = UDim2.new(0, 22, 0.5, -26)
		miniLogo.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
		miniLogo.BorderSizePixel = 0
		miniLogo.Image = "rbxassetid://132397224962668"
		miniLogo.ScaleType = Enum.ScaleType.Fit
		miniLogo.AutoButtonColor = true
		miniLogo.Active = true
		miniLogo.Visible = false
		miniLogo.ZIndex = 100
		miniLogo.Parent = screenGui
		Instance.new("UICorner", miniLogo).CornerRadius = UDim.new(0, 12)
		local logoStroke = Instance.new("UIStroke", miniLogo)
		logoStroke.Color = Color3.fromRGB(220, 36, 60)
		logoStroke.Thickness = 1.5
		local function RestaurarPainel()
			minimizado = false
			miniLogo.Visible = false
			frame.Visible = true
			frame.Size = TAMANHO_NORMAL
			if Core.UpdatePanelSize then Core.UpdatePanelSize()end
			btnMinimizar.Text = "—"
			task.defer(clampMainWindow)
		end
		local function MinimizarPainel()
			minimizado = true
			frame.Visible = false
			miniLogo.Visible = true
		end
		btnMinimizar.Activated:Connect(function()
			playClickSound()
			if minimizado then RestaurarPainel() else MinimizarPainel() end
		end)
		local miniDragging = false
		local miniMoved = false
		local miniPressPosition = nil
		local miniStartPosition = nil
		local miniDragInput = nil
		local miniIgnoreClick = false
		miniLogo.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1
				and input.UserInputType ~= Enum.UserInputType.Touch then return end
			miniDragging = true
			miniMoved = false
			miniIgnoreClick = false
			miniPressPosition = input.Position
			miniStartPosition = miniLogo.AbsolutePosition
			miniDragInput = input
		end)
		Core:TrackConnection("UI",UserInputService.InputChanged:Connect(function(input)
			if not miniDragging or not miniPressPosition or not miniStartPosition then return end
			if miniDragInput and miniDragInput.UserInputType == Enum.UserInputType.Touch then
				if input ~= miniDragInput then return end
			elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end
			local delta = input.Position - miniPressPosition
			if delta.Magnitude > 7 then miniMoved = true end
			if not miniMoved then return end
			local camera = workspace.CurrentCamera
			local viewport = camera and camera.ViewportSize or Vector2.new(1920, 1080)
			local size = miniLogo.AbsoluteSize
			local x = math.clamp(miniStartPosition.X + delta.X, 0, math.max(0, viewport.X - size.X))
			local y = math.clamp(miniStartPosition.Y + delta.Y, 0, math.max(0, viewport.Y - size.Y))
			miniLogo.Position = UDim2.fromOffset(x, y)
		end))
		Core:TrackConnection("UI",UserInputService.InputEnded:Connect(function(input)
			if not miniDragging then return end
			if miniDragInput and miniDragInput.UserInputType == Enum.UserInputType.Touch then
				if input ~= miniDragInput then return end
			elseif input.UserInputType ~= Enum.UserInputType.MouseButton1 then
				return
			end
			miniDragging = false
			if miniMoved then miniIgnoreClick = true end
			miniDragInput = nil
			miniPressPosition = nil
			miniStartPosition = nil
		end))
		miniLogo.Activated:Connect(function()
			if miniMoved or miniIgnoreClick then
				miniIgnoreClick = false
				return
			end
			playClickSound()
			screenGui.Enabled = true
			RestaurarPainel()
		end)
		local oldHud = targetGui:FindFirstChild("ArasakaPersistentHUD")
		if oldHud then oldHud:Destroy() end
		local licenseGui = Instance.new("ScreenGui")
		licenseGui.AutoLocalize = false
		licenseGui.Name = "ArasakaPersistentHUD"
		licenseGui.IgnoreGuiInset = true
		licenseGui.ResetOnSpawn = false
		licenseGui.DisplayOrder = 2147483000
		licenseGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		licenseGui.Parent = targetGui
		self.HudGui = licenseGui
		local damageBadge = Instance.new("Frame")
		damageBadge.Name = "BossDamageBadge"
		damageBadge.AnchorPoint = Vector2.new(0.5, 1)
		damageBadge.Position = UDim2.new(0.5, 0, 1, -82)
		damageBadge.Size = UDim2.new(0, 225, 0, 50)
		damageBadge.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
		damageBadge.BackgroundTransparency = 0.04
		damageBadge.BorderSizePixel = 0
		damageBadge.Parent = licenseGui
		damageBadge.Visible = false
		Instance.new("UICorner", damageBadge).CornerRadius = UDim.new(0, 7)
		local damageStroke = Instance.new("UIStroke")
		damageStroke.Color = Color3.fromRGB(125, 20, 25)
		damageStroke.Thickness = 1
		damageStroke.Parent = damageBadge
		local damageLogo = Instance.new("ImageLabel")
		damageLogo.BackgroundTransparency = 1
		damageLogo.Position = UDim2.new(0, 8, 0.5, -18)
		damageLogo.Size = UDim2.new(0, 36, 0, 36)
		damageLogo.Image = "rbxassetid://132397224962668"
		damageLogo.ScaleType = Enum.ScaleType.Fit
		damageLogo.Parent = damageBadge
		local damageTitle = Instance.new("TextLabel")
		damageTitle.BackgroundTransparency = 1
		damageTitle.Position = UDim2.new(0, 51, 0, 7)
		damageTitle.Size = UDim2.new(1, -58, 0, 15)
		damageTitle.Text = "ARASAKA // BOSS"
		damageTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
		damageTitle.Font = Enum.Font.GothamBold
		damageTitle.TextSize = 10
		damageTitle.TextXAlignment = Enum.TextXAlignment.Left
		damageTitle.Parent = damageBadge
		local damageText = Instance.new("TextLabel")
		damageText.BackgroundTransparency = 1
		damageText.Position = UDim2.new(0, 51, 0, 24)
		damageText.Size = UDim2.new(1, -58, 0, 17)
		damageText.Text = "DANO BOSS: --"
		damageText.TextColor3 = Color3.fromRGB(236, 64, 88)
		damageText.Font = Enum.Font.Code
		damageText.TextSize = 10
		damageText.TextXAlignment = Enum.TextXAlignment.Left
		damageText.Parent = damageBadge
		local DAMAGE_BOSS_NAMES = {
			"Boss1", "Boss2", "Boss3", "Boss4",
			"Boss5", "Boss6", "BossAdmin", "BossRainbow"
		}
		local function formatBossDamage(value)
			local n = math.max(0, math.floor(tonumber(value) or 0))
			local s = tostring(n)
			local formatted = s:reverse():gsub("(%d%d%d)", "%1."):reverse()
			if formatted:sub(1, 1) == "." then
				formatted = formatted:sub(2)
			end
			return formatted
		end
		local function getActiveBossDamageFolder()
			local events = workspace:FindFirstChild("Events")
			local arena = events and events:FindFirstChild("BossArena")
			if not arena then return nil, nil end
			for _, bossName in ipairs(DAMAGE_BOSS_NAMES) do
				local boss = arena:FindFirstChild(bossName)
				if boss then
					local damageValues = boss:FindFirstChild("damageValues")
					if damageValues then
						return boss, damageValues
					end
				end
			end
			return nil, nil
		end
		local function readBossDamage()
			local boss, damageValues = getActiveBossDamageFolder()
			if not boss then return nil end
			if not damageValues then return nil end
			for _, key in ipairs({
				player.Name,
				player.DisplayName,
				tostring(player.UserId)
			}) do
				local valueObj = damageValues:FindFirstChild(key)
				if valueObj and (valueObj:IsA("NumberValue") or valueObj:IsA("IntValue")) then
					return tonumber(valueObj.Value) or 0
				end
			end
			local numericValues = {}
			for _, obj in ipairs(damageValues:GetChildren()) do
				if obj:IsA("NumberValue") or obj:IsA("IntValue") then
					table.insert(numericValues, obj)
				end
			end
			if #numericValues == 1 then
				return tonumber(numericValues[1].Value) or 0
			end
			if #numericValues > 1 then
				local total = 0
				for _, obj in ipairs(numericValues) do
					total += tonumber(obj.Value) or 0
				end
				return total
			end
			return 0
		end
		local function refreshBossDamageBadge()
			local bossAliveForAutoFarm =
				BossDamageHudState.AutoBossEnabled == true
				and BossDamageHudState.BossAlive == true
			damageBadge.Visible = bossAliveForAutoFarm
			if not bossAliveForAutoFarm then
				return
			end
			local damage, label = readBossDamage()
			label = label or "DANO BOSS"
			if damage == nil then
				damageText.Text = label .. ": --"
			else
				damageText.Text = label .. ": " .. formatBossDamage(damage)
			end
		end
		Core:StartWorker("UI.LicenseBadge", function(isAlive)
			while isAlive() and licenseGui.Parent do
				if not Core:GetConfig("memPauseHud", false) then
					pcall(refreshBossDamageBadge)
				end
				task.wait(0.10)
			end
		end)
		refreshBossDamageBadge()
		task.defer(clampMainWindow)
	end
	function SystemUIModule:Stop()
		Core:StopWorker("UI.LicenseBadge")
		if self.HudGui then
			pcall(function() self.HudGui:Destroy() end)
			self.HudGui = nil
		end
		Core:CleanupOwner("SystemUI")
	end
	if Core then
		Core:RegisterModule("SystemUI", SystemUIModule)
		local okSystem, errSystem = Core:StartModule("SystemUI")
		if not okSystem then
			warn("[ARASAKA][MODULE:SystemUI] Falha:", errSystem)
		end
	else
		SystemUIModule:Init()
	end
end
function UI:Stop()
	for _, workerName in ipairs({
		"UI.DashboardStats", "UI.Calculator",
		"UI.FortuneWheel", "UI.Consumables", "UI.LicenseBadge",
		"UI.Donations.Refresh", "UI.Donations.Send", "Enchantments.PetAutoSpin", "Pets.AutoEvolve", "Pets.AutoTrade",
	}) do
		Core:StopWorker(workerName)
	end
	for _, moduleName in ipairs({"ProcessPanel", "Dashboard", "SystemUI", "Pets"}) do
		if Core:IsRunning(moduleName) then
			Core:StopModule(moduleName)
		end
	end
	for _, owner in ipairs({"ChatLoader", "NotificacoesUniversais", "Farms.ContextCapture", "Donations", "PetAutoSpin", "UI"}) do
		Core:CleanupOwner(owner)
	end
	if self.ScreenGui then
		pcall(function() self.ScreenGui:Destroy() end)
		self.ScreenGui = nil
	end
	for _, guiName in ipairs({"ArasakaNotificationGui", "ArasakaPersistentHUD"}) do
		local gui = targetGui:FindFirstChild(guiName)
		if gui then pcall(function() gui:Destroy() end) end
	end
end
ProcessControlModule = {
	Name = "ProcessControl"
}
function ProcessControlModule:StopAllManagedWorkers()
	Core:StopAllWorkers()
	 
end
function ProcessControlModule:GetSnapshot()
	return Core:GetWorkerSnapshot()
end
Core:RegisterModule("ProcessControl", ProcessControlModule)
local CoreMemoryModule = {
	Name = "CoreMemory"
}
function CoreMemoryModule:Start()
	if Core:IsWorkerRunning("CoreMemory") then
		return true
	end
	return Core:StartWorker("CoreMemory", function(isAlive)
		while isAlive() do
			local elapsed = 0
			while elapsed < 30 and isAlive() do
				task.wait(0.25)
				elapsed += 0.25
			end
			if not isAlive() then
				break
			end
			local ok, kb = pcall(function() return collectgarbage("count") end)
			if ok then
				Core.MemoryStats = Core.MemoryStats or {}
				Core.MemoryStats.luaMB = kb / 1024
				Core.MemoryStats.at = os.clock()
			end
		end
	end)
end
function CoreMemoryModule:Stop()
	return Core:StopWorker("CoreMemory")
end
Core:RegisterModule("CoreMemory", CoreMemoryModule)
local coreMemoryOk, coreMemoryErr = Core:StartModule("CoreMemory")
if not coreMemoryOk then
	warn("[ARASAKA][MODULE:CoreMemory] Falha:", coreMemoryErr)
else
	 
end
local MemoryJanitorModule = { Name = "MemoryJanitor" }
function MemoryJanitorModule:Start()
	if Core:IsWorkerRunning("MemoryJanitor") then return true end
	return Core:StartWorker("MemoryJanitor", function(isAlive)
		while isAlive() do
			task.wait(60)
			if not isAlive() then break end
			local ok, err = pcall(function()
				Core:MemoryHousekeeping()
			end)
			if not ok then warn("[ARASAKA][MEMORY] Erro na limpeza:", err) end
		end
	end)
end
function MemoryJanitorModule:Stop()
	return Core:StopWorker("MemoryJanitor")
end
Core:RegisterModule("MemoryJanitor", MemoryJanitorModule)
local janitorOk, janitorErr = Core:StartModule("MemoryJanitor")
if not janitorOk then warn("[ARASAKA][MEMORY] Janitor indisponivel:", janitorErr) end
local HubLifecycleModule = {
	Name = "HubLifecycle"
}
function HubLifecycleModule:Start()
	if Core:IsWorkerRunning("HubLifecycle") then
		return true
	end
	return Core:StartWorker("HubLifecycle", function(isAlive)
		while isAlive() do
			task.wait(0.25)
			if not Core:IsAlive() then
				local names = {}
				for workerName in pairs(Core.Workers) do
					if workerName ~= "HubLifecycle" then
						table.insert(names, workerName)
					end
				end
				for _, workerName in ipairs(names) do
					Core:StopWorker(workerName)
				end
				break
			end
		end
	end)
end
function HubLifecycleModule:Stop()
	return Core:StopWorker("HubLifecycle")
end
Core:RegisterModule("HubLifecycle", HubLifecycleModule)
local lifecycleOk, lifecycleErr = Core:StartModule("HubLifecycle")
if not lifecycleOk then
	warn("[ARASAKA][MODULE:HubLifecycle] Falha:", lifecycleErr)
else
	 
end
local WorkerDiagnosticModule = {
	Name = "WorkerDiagnostic"
}
function WorkerDiagnosticModule:Start()
	return Core:StartWorker("DiagnosticHeartbeat", function(isAlive)
		while isAlive() do
			task.wait(0.25)
		end
	end)
end
function WorkerDiagnosticModule:Stop()
	return Core:StopWorker("DiagnosticHeartbeat")
end
Core:RegisterModule("WorkerDiagnostic", WorkerDiagnosticModule)
Core:RegisterModule("Utils", Utils)
Core:RegisterModule("UI", UI)
Core:RegisterModule("Farms", Farms)
Core:RegisterModule("Teleports", Teleports)
Core:RegisterModule("Pets", Pets)
Core:RegisterModule("Calculator", Calculator)
Core:RegisterModule("System", System)
local __arasakaBootStart = os.clock()
 
Core:SetRunning(true)
local uiStart = os.clock()
local uiOk, uiErr = Core:StartModule("UI")
if not uiOk then
	warn("[ARASAKA][MODULE:UI] Falha:", uiErr)
	return
end
local uiElapsed = os.clock() - uiStart
local totalElapsed = os.clock() - __arasakaBootStart
 
 
 
 
 
 
 
 
 
 
 
local __system = Core and Core:GetSystemSnapshot()
if __system then
	 
end
 
 
 
 
 
 
Core:Notify("ARASAKA", "Sistema carregado e pronto para uso.")
print("Velocidade é poder. Poder é Arasaka.")
 

end
do
	local env=(getgenv and getgenv())or _G
	if env.ArasakaBroadcast then env.ArasakaBroadcast.Alive=false end
	if env.ArasakaRestartControl then env.ArasakaRestartControl.Alive=false end
	local Players=game:GetService("Players");local p=Players.LocalPlayer
	local Http=game:GetService("HttpService");local Tween=game:GetService("TweenService")
	local C={Alive=true,Authorized=false,Base="https://arasaka-avisos-1121.bentpancake1.chatgpt.site",OwnerId=2391832464}
	env.ArasakaBroadcast=C
	env.ArasakaBroadcastSeen=env.ArasakaBroadcastSeen or{ids={},order={}}
	local seen=env.ArasakaBroadcastSeen
	local function remember(id)
		if seen.ids[id]then return false end
		seen.ids[id]=true;table.insert(seen.order,id)
		if #seen.order>200 then seen.ids[table.remove(seen.order,1)]=nil end
		return true
	end
	local function sendHTTP(path,body,auth)
		local fn=request or http_request or(syn and syn.request)
		if type(fn)~="function"then return nil,"Seu executor não oferece conexão HTTP."end
		local headers={['Content-Type']='application/json'}
		if auth and env.ArasakaDevSessionToken then headers.Authorization="Bearer "..env.ArasakaDevSessionToken end
		local ok,r=pcall(fn,{Url=C.Base..path,Method=body and"POST"or"GET",Headers=headers,Body=body and Http:JSONEncode(body)or nil,Timeout=15})
		if not ok or type(r)~="table"then return nil,"Servidor indisponível."end
		local decoded,data=pcall(Http.JSONDecode,Http,r.Body or"")
		if not decoded or type(data)~="table"then return nil,"Resposta inválida do servidor."end
		if tonumber(r.StatusCode)~=200 then
			if tonumber(r.StatusCode)==401 then C.Authorized=false end
			return nil,data.error or"Não foi possível enviar."
		end
		return data
	end
	function C.BeginPair()
		if p.UserId~=C.OwnerId then return false,"Acesso restrito."end
		env.ArasakaDevSessionToken=env.ArasakaDevSessionToken or(Http:GenerateGUID(false)..Http:GenerateGUID(false))
		local url=C.Base.."/admin#device="..env.ArasakaDevSessionToken
		if setclipboard then local ok=pcall(setclipboard,url);if ok then return true,"Link copiado. Abra no navegador, entre com sua conta e autorize este painel."end end
		return false,"Não foi possível copiar o link neste executor."
	end
	function C.Check()
		if p.UserId~=C.OwnerId then return false,"Acesso restrito."end
		local data,err=sendHTTP('/api/dev/session',nil,true)
		C.Authorized=data and data.ok==true or false
		return C.Authorized,C.Authorized and"Painel conectado à sua conta."or(err or"Conecte o painel primeiro.")
	end
	function C.SendNotice(message)
		if p.UserId~=C.OwnerId then return false,"Acesso restrito."end
		local data,err=sendHTTP('/api/dev/notice',{message=message,duration=8},true)
		return data and data.ok==true or false,data and"Aviso publicado para Grátis e Premium."or err
	end
	function C.ArmRestart()
		if p.UserId~=C.OwnerId then return nil,"Acesso restrito."end
		return sendHTTP('/api/dev/restart/arm',{},true)
	end
	function C.ConfirmRestart(ticket)
		if p.UserId~=C.OwnerId then return false,"Acesso restrito."end
		local data,err=sendHTTP('/api/dev/restart/confirm',{ticket=ticket},true)
		return data and data.ok==true or false,data and"Reinício publicado para os scripts atualizados."or err
	end
	function C.ShowNotice(message,duration)
		local parent=(gethui and gethui())or p:FindFirstChildOfClass("PlayerGui")
		if not parent then return end
		local old=parent:FindFirstChild("ArasakaAdminNotice");if old then old:Destroy()end
		local function make(kind,props,into)
			local o=Instance.new(kind);o:SetAttribute("ArasakaNoTranslate",true)
			if o:IsA("GuiBase2d")then o.AutoLocalize=false end
			for k,v in pairs(props)do o[k]=v end;o.Parent=into;return o
		end
		local width=math.min(500,math.max(220,workspace.CurrentCamera.ViewportSize.X-28))
		local bounds=game:GetService("TextService"):GetTextSize(message,14,Enum.Font.Gotham,Vector2.new(width-90,1000))
		local height=math.max(92,math.min(260,bounds.Y+61))
		local gui=make("ScreenGui",{Name="ArasakaAdminNotice",ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=10000},parent)
		local box=make("Frame",{AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,-height-12),Size=UDim2.fromOffset(width,height),BackgroundColor3=Color3.fromRGB(19,22,25),BorderSizePixel=0},gui)
		make("UICorner",{CornerRadius=UDim.new(0,16)},box)
		make("UIStroke",{Color=Color3.fromRGB(62,69,74),Thickness=1,Transparency=.3},box)
		make("ImageLabel",{Position=UDim2.fromOffset(15,17),Size=UDim2.fromOffset(42,42),BackgroundTransparency=1,Image="rbxassetid://132397224962668",ScaleType=Enum.ScaleType.Fit},box)
		make("TextLabel",{Position=UDim2.fromOffset(72,13),Size=UDim2.fromOffset(76,22),BackgroundTransparency=1,Text="Arasaka",Font=Enum.Font.GothamBold,TextSize=16,TextColor3=Color3.fromRGB(245,245,247),TextXAlignment=Enum.TextXAlignment.Left},box)
		local badge=make("Frame",{Position=UDim2.fromOffset(145,18),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1},box)
		for angle=0,135,45 do make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(10,10),Rotation=angle,BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(29,155,240)},badge)end
		make("Frame",{Position=UDim2.fromOffset(3,7),Size=UDim2.fromOffset(4,2),Rotation=45,BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1),ZIndex=3},badge)
		make("Frame",{Position=UDim2.fromOffset(6,6),Size=UDim2.fromOffset(6,2),Rotation=-45,BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1),ZIndex=3},badge)
		local bodyScroll=make("ScrollingFrame",{Position=UDim2.fromOffset(72,39),Size=UDim2.new(1,-90,1,-48),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.fromOffset(0,bounds.Y+4),ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,Active=true},box)
		make("TextLabel",{Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,-5,0,bounds.Y+4),BackgroundTransparency=1,Text=message,RichText=false,TextWrapped=true,TextYAlignment=Enum.TextYAlignment.Top,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.Gotham,TextSize=14,TextColor3=Color3.fromRGB(215,221,224)},bodyScroll)
		local close=make("TextButton",{Position=UDim2.new(1,-28,0,8),Size=UDim2.fromOffset(22,22),BackgroundTransparency=1,Text="×",TextSize=18,Font=Enum.Font.Gotham,TextColor3=Color3.fromRGB(170,177,183)},box)
		close.Activated:Connect(function()gui:Destroy()end)
		Tween:Create(box,TweenInfo.new(.45,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new(.5,0,0,12)}):Play()
		task.delay(math.clamp(duration or 8,5,20),function()
			if not gui.Parent then return end
			local leave=Tween:Create(box,TweenInfo.new(.3,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(.5,0,0,-height-12)})
			leave:Play();task.delay(.35,function()if gui.Parent then gui:Destroy()end end)
		end)
	end
	task.spawn(function()
		local initialized=false;local lastRestart
		while C.Alive do
			local data=sendHTTP('/api/state')
			if not C.Alive then return end
			if data and data.protocol=='arasaka-broadcast-1'and type(data.now)=='number'then
				local notice=data.notice
				if type(notice)=='table'and type(notice.id)=='string'and type(notice.message)=='string'and #notice.message<=2400
					and type(notice.issuedAt)=='number'and type(notice.expiresAt)=='number'
					and notice.issuedAt<=data.now and notice.expiresAt>data.now and notice.expiresAt-notice.issuedAt<=300000 and remember(notice.id)then
					pcall(C.ShowNotice,notice.message,notice.duration)
				end
				local command=data.restart
				if type(command)=='table'and command.kind=='restart-script'and type(command.id)=='string'then
					if not initialized then lastRestart=command.id
					elseif command.id~=lastRestart then
						lastRestart=command.id
						if type(command.issuedAt)=='number'and type(command.expiresAt)=='number'and command.issuedAt<=data.now
							and command.expiresAt>data.now and command.expiresAt-command.issuedAt<=120000 and remember(command.id)then
							task.spawn(function()local ok,err=pcall(ArasakaBoot);if not ok then warn('[ARASAKA RESTART]',err)end end)
						end
					end
				end
				initialized=true
			end
			local deadline=os.clock()+15
			repeat task.wait(1)until not C.Alive or os.clock()>=deadline
		end
	end)
end

local bootOk, bootError = xpcall(ArasakaBoot, debug.traceback)
if not bootOk then warn("[ARASAKA][INICIALIZAÇÃO]", bootError)
 end
