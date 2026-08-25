extends Control


# =====================================================
# VARIÁVEIS
# =====================================================

var loveo = 0
var dialogo_atual = 0

# Tempo entre as falas
var tempo_fala = 3.0


# =====================================================
# DIÁLOGOS
# =====================================================

var dialogos = [

	# =================================================
	# SITUAÇÃO 1 - COMIDA
	# =================================================

	{
		"falas": [
			{
				"texto": "O que você vai pedir?",
				"personagem": "wellingthon"
			},
			{
				"texto": "Ainda não sei...",
				"personagem": "paulinho"
			}
		],

		"escolhas": [

			{
				"texto": "Quer pedir contra filé ao alho?",
				"pontos": 10,

				"personagem_escolha": "wellingthon",

				"resposta": "Você sempre sabe do que eu gosto, né?",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Tem strogonoff.",
				"pontos": -10,

				"personagem_escolha": "wellingthon",

				"resposta": "",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Esperar o Paulinho responder.",
				"pontos": 0,

				"personagem_escolha": "wellingthon",

				"resposta": "Vou pedir contra filé ao alho.",

				"personagem_resposta": "paulinho"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 2 - BEBIDA
	# =================================================

	{
		"falas": [
			{
				"texto": "E o que você vai querer de bebida?",
				"personagem": "wellingthon"
			},
			{
				"texto": "Eu quero uma Coca.",
				"personagem": "paulinho"
			}
		],

		"escolhas": [

			{
				"texto": "Vou pedir a zero pra você.",
				"pontos": 10,

				"personagem_escolha": "wellingthon",

				"resposta": "Por isso você é um cara inteligente.",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Vou pedir a normal.",
				"pontos": -10,

				"personagem_escolha": "wellingthon",

				"resposta": "Tu sabe que não posso, cara...",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Esperar o Paulinho pedir.",
				"pontos": 0,

				"personagem_escolha": "wellingthon",

				"resposta": "Vou pedir a zero mesmo.",

				"personagem_resposta": "paulinho"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 3 - CARRO
	# =================================================

	{
		"falas": [
			{
				"texto": "Tô pensando no que fazer com meu carro...",
				"personagem": "paulinho"
			}
		],

		"escolhas": [

			{
				"texto": "Que tal você vender e comprar um Audi?",
				"pontos": 10,

				"personagem_escolha": "wellingthon",

				"resposta": "Caramba, era exatamente isso que eu estava pensando!!",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Acho melhor você continuar com ele um pouco...",
				"pontos": -10,

				"personagem_escolha": "wellingthon",

				"resposta": "",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Esperar o Paulinho continuar.",
				"pontos": 0,

				"personagem_escolha": "wellingthon",

				"resposta": "Acho que vou vender e comprar um novo...",

				"personagem_resposta": "paulinho"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 4 - PUXAR ASSUNTO
	# =================================================

	{
		"aviso": "Sua vez de puxar assunto.",

		"escolhas": [

			{
				"texto": "Você é um cara tão inteligente e bonito, Paulo...",
				"pontos": 10,

				"personagem_escolha": "wellingthon",

				"resposta_condicional": true,

				"resposta_positiva": "Que isso, pô... você é muito mais que eu...",
				"resposta_negativa": "Que isso... qualquer um é melhor que eu.",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "E seu trabalho fora da ETEC? Deve ser bom não se preocupar com dinheiro, né...",
				"pontos": 0,

				"personagem_escolha": "wellingthon",

				"resposta": "Claro, pô. Um dia vai ser você...",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Não puxar assunto.",
				"pontos": -10,

				"personagem_escolha": "wellingthon",

				"resposta": "",

				"personagem_resposta": "paulinho"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 5 - INTERESSE
	# =================================================

	{
		"falas": [
			{
				"texto": "Chupetinha, você tem algum interesse em mim?",
				"personagem": "paulinho"
			}
		],

		"escolhas": [

			{
				"texto": "Em um ser abjeto como você? Nunca!",
				"pontos": -10,

				"personagem_escolha": "wellingthon",

				"resposta": "",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Claro que sim, finalmente você percebeu...",
				"pontos": 10,

				"personagem_escolha": "wellingthon",

				"resposta": "",

				"personagem_resposta": "paulinho"
			},

			{
				"texto": "Nunca pensei sobre isso...",
				"pontos": 0,

				"personagem_escolha": "wellingthon",

				"resposta": "",

				"personagem_resposta": "paulinho"
			}
		]
	}
]


# =====================================================
# REFERÊNCIAS DOS NODES
# =====================================================

@onready var dialogo_label = $PanelContainer/MarginContainer/VBoxContainer/Label


@onready var botoes = [
	$PanelContainer/MarginContainer/VBoxContainer/escolha1,
	$PanelContainer/MarginContainer/VBoxContainer/escolha2,
	$PanelContainer/MarginContainer/VBoxContainer/escolha3
]


@onready var barra_pontos: ProgressBar = $ProgressBar


# =====================================================
# SPRITES PEQUENOS
# =====================================================

@onready var paulin_pequeno: Sprite2D = $"../paulinpequeno"
@onready var welling_pequeno: Sprite2D = $"../wellingpequeno"


# =====================================================
# ANIMATED SPRITE DO PAULINHO
# =====================================================

@onready var paulin: AnimatedSprite2D = $"../paulinho"


# =====================================================
# INÍCIO
# =====================================================

func _ready():

	# -------------------------------------------------
	# CONFIGURA A BARRA
	# -------------------------------------------------

	barra_pontos.min_value = -50
	barra_pontos.max_value = 50
	barra_pontos.value = loveo


	# -------------------------------------------------
	# CONECTA OS BOTÕES
	# -------------------------------------------------

	for i in range(botoes.size()):

		botoes[i].pressed.connect(
			processar_escolha.bind(i)
		)


	# -------------------------------------------------
	# ESTADO INICIAL
	# -------------------------------------------------

	esconder_botoes()

	parar_animacao_paulin()

	paulin_pequeno.hide()
	welling_pequeno.hide()


	# -------------------------------------------------
	# COMEÇA O DIÁLOGO
	# -------------------------------------------------

	mostrar_dialogo()


# =====================================================
# MOSTRAR DIÁLOGO
# =====================================================

func mostrar_dialogo():

	if dialogo_atual >= dialogos.size():

		finalizar_jogo()

		return


	var dialogo = dialogos[dialogo_atual]


	# -------------------------------------------------
	# ESCONDE OS BOTÕES
	# -------------------------------------------------

	esconder_botoes()


	# -------------------------------------------------
	# AVISO "SUA VEZ DE PUXAR ASSUNTO"
	# -------------------------------------------------

	if dialogo.has("aviso"):

		# Mostra o aviso
		dialogo_label.text = dialogo["aviso"]


		# Wellingthon pequeno aparece
		welling_pequeno.show()
		paulin_pequeno.hide()


		# Paulinho fica parado
		parar_animacao_paulin()


		# Espera
		await get_tree().create_timer(
			tempo_fala
		).timeout


	# -------------------------------------------------
	# FALAS
	# -------------------------------------------------

	if dialogo.has("falas"):

		for fala in dialogo["falas"]:

			mostrar_fala(
				fala["texto"],
				fala["personagem"]
			)

			await get_tree().create_timer(
				tempo_fala
			).timeout


	# -------------------------------------------------
	# TERMINOU A FALA
	# -------------------------------------------------

	parar_animacao_paulin()


	# -------------------------------------------------
	# MOSTRA AS ESCOLHAS
	# -------------------------------------------------

	mostrar_escolhas(
		dialogo["escolhas"]
	)


# =====================================================
# MOSTRAR FALA
# =====================================================

func mostrar_fala(texto: String, personagem: String):

	# Coloca o texto no Label
	dialogo_label.text = texto


	# -------------------------------------------------
	# PAULINHO FALANDO
	# -------------------------------------------------

	if personagem == "paulinho":

		# Paulinho pequeno aparece
		paulin_pequeno.show()

		# Wellingthon pequeno desaparece
		welling_pequeno.hide()


		# Toca a animação do Paulinho
		atualizar_animacao_paulin()


	# -------------------------------------------------
	# WELLINGTHON FALANDO
	# -------------------------------------------------

	elif personagem == "wellingthon":

		# Wellingthon pequeno aparece
		welling_pequeno.show()

		# Paulinho pequeno desaparece
		paulin_pequeno.hide()


		# Paulinho não está falando
		parar_animacao_paulin()


# =====================================================
# ANIMAÇÃO DO PAULINHO
# =====================================================

func atualizar_animacao_paulin():

	if paulin == null:
		return


	# Se o Loveo estiver negativo,
	# Paulinho fica bravo.
	if loveo < 0:

		if paulin.sprite_frames.has_animation("bravo"):

			paulin.play("bravo")

	# Caso contrário, fala normalmente.
	else:

		if paulin.sprite_frames.has_animation("falando"):

			paulin.play("falando")


# =====================================================
# PARAR ANIMAÇÃO DO PAULINHO
# =====================================================

func parar_animacao_paulin():

	if paulin == null:
		return


	paulin.stop()


# =====================================================
# MOSTRAR ESCOLHAS
# =====================================================

func mostrar_escolhas(escolhas):

	for i in range(botoes.size()):

		if i < escolhas.size():

			# Atualiza o texto
			botoes[i].text = escolhas[i]["texto"]


			# Mostra
			botoes[i].modulate.a = 1.0


			# Permite clicar
			botoes[i].mouse_filter = Control.MOUSE_FILTER_STOP

		else:

			# Esconde visualmente
			botoes[i].modulate.a = 0.0


			# Impede clique
			botoes[i].mouse_filter = Control.MOUSE_FILTER_IGNORE


	# Durante as escolhas,
	# mostramos quem está fazendo as opções.
	welling_pequeno.show()
	paulin_pequeno.hide()


	# Paulinho não fala durante as escolhas
	parar_animacao_paulin()


# =====================================================
# PROCESSAR ESCOLHA
# =====================================================

func processar_escolha(indice):

	var dialogo = dialogos[dialogo_atual]

	var escolha = dialogo["escolhas"][indice]


	# -------------------------------------------------
	# ALTERA O LOVEO
	# -------------------------------------------------

	loveo += escolha["pontos"]

	loveo = clamp(loveo, -50, 50)


	print("Escolha: ", escolha["texto"])
	print("Loveo: ", loveo)


	# -------------------------------------------------
	# ATUALIZA A BARRA
	# -------------------------------------------------

	atualizar_barra()


	# -------------------------------------------------
	# ESCONDE OS BOTÕES
	# -------------------------------------------------

	esconder_botoes()


	# -------------------------------------------------
	# MOSTRA A FRASE QUE FOI ESCOLHIDA
	# -------------------------------------------------

	await mostrar_fala_escolhida(escolha)


	# -------------------------------------------------
	# MOSTRA A RESPOSTA
	# -------------------------------------------------

	await mostrar_resposta(escolha)


	# -------------------------------------------------
	# PRÓXIMA SITUAÇÃO
	# -------------------------------------------------

	dialogo_atual += 1

	mostrar_dialogo()


# =====================================================
# MOSTRAR FRASE ESCOLHIDA
# =====================================================

func mostrar_fala_escolhida(escolha):

	var texto = escolha["texto"]

	var personagem = escolha["personagem_escolha"]


	# Mostra a frase escolhida
	mostrar_fala(
		texto,
		personagem
	)


	# Espera 3 segundos
	await get_tree().create_timer(
		tempo_fala
	).timeout


	# Depois da fala, para o Paulinho
	parar_animacao_paulin()


# =====================================================
# MOSTRAR RESPOSTA
# =====================================================

func mostrar_resposta(escolha):

	var resposta = ""


	# -------------------------------------------------
	# RESPOSTA CONDICIONAL
	# -------------------------------------------------

	if escolha.has("resposta_condicional") and escolha["resposta_condicional"]:

		if loveo > 20:

			resposta = escolha["resposta_positiva"]

		else:

			resposta = escolha["resposta_negativa"]


	# -------------------------------------------------
	# RESPOSTA NORMAL
	# -------------------------------------------------

	elif escolha.has("resposta"):

		resposta = escolha["resposta"]


	# -------------------------------------------------
	# SEM RESPOSTA
	# -------------------------------------------------

	if resposta == "":

		return


	# -------------------------------------------------
	# QUEM RESPONDE
	# -------------------------------------------------

	var personagem_resposta = "paulinho"

	if escolha.has("personagem_resposta"):

		personagem_resposta = escolha["personagem_resposta"]


	# -------------------------------------------------
	# MOSTRA A RESPOSTA
	# -------------------------------------------------

	mostrar_fala(
		resposta,
		personagem_resposta
	)


	# Espera 3 segundos
	await get_tree().create_timer(
		tempo_fala
	).timeout


	# Para Paulinho depois da fala
	parar_animacao_paulin()


# =====================================================
# ESCONDER BOTÕES
# =====================================================

func esconder_botoes():

	for botao in botoes:

		# Deixa invisível
		botao.modulate.a = 0.0


		# Impede cliques
		botao.mouse_filter = Control.MOUSE_FILTER_IGNORE


# =====================================================
# ATUALIZAR BARRA
# =====================================================

func atualizar_barra():

	# Cria um novo Tween
	var tween = create_tween()


	# Transição suave
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)


	# Faz a barra "encher/esvaziar"
	# aos poucos.
	tween.tween_property(
		barra_pontos,
		"value",
		loveo,
		0.8
	)


# =====================================================
# FINAL DO JOGO
# =====================================================

func finalizar_jogo():

	dialogo_label.text = "Fim do diálogo!"


	# Esconde tudo
	esconder_botoes()


	# Para Paulinho
	parar_animacao_paulin()


	# Esconde os sprites pequenos
	paulin_pequeno.hide()
	welling_pequeno.hide()


	print("Diálogo terminou!")
	print("Loveo final: ", loveo)


	# -------------------------------------------------
	# FINAL BOM
	# -------------------------------------------------

	if loveo > 30:

		print("Final bom!")

		get_tree().change_scene_to_file(
			"res://scene/final_bom.tscn"
		)


	# -------------------------------------------------
	# FINAL NEUTRO
	# -------------------------------------------------

	elif loveo >= 0:

		print("Final neutro!")

		get_tree().change_scene_to_file(
			"res://scene/final_neutro.tscn"
		)


	# -------------------------------------------------
	# FINAL DE LUTA
	# -------------------------------------------------

	else:

		print("Final de luta!")

		get_tree().change_scene_to_file(
			"res://scene/luta.tscn"
		)
