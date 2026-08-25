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
				"texto": "O que você quer pedir?",
				"personagem": "paulinho"
			},
			{
				"texto": "Não sei ainda.",
				"personagem": "wellinghton"
			}
		],

		"escolhas": [
			{
				"texto": "Lasanha",
				"pontos": -10,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Feijoada",
				"pontos": 10,

				"personagem_escolha": "paulinho",

				"resposta": "Você me conhece muito <3",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Esperar Wellingthon responder.",
				"pontos": 0,

				"personagem_escolha": "paulinho",

				"resposta": "Vou pedir feijoada.",
				"personagem_resposta": "wellinghton"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 2 - LIVRO
	# =================================================

	{
		"falas": [
			{
				"texto": "Ando lendo alguns livros interessantes.",
				"personagem": "paulinho"
			},
			{
				"texto": "Terminou de ler o meu?",
				"personagem": "wellinghton"
			}
		],

		"escolhas": [
			{
				"texto": "Não, nunca vou terminar de ler isso, é terrível de início e vai ser até o fim.",
				"pontos": -10,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Li sim, inclusive você é um ótimo escritor.",
				"pontos": 10,

				"personagem_escolha": "paulinho",

				"resposta": "Que isso, Paulinho... quer me deixar tímido?",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Ainda não terminei.",
				"pontos": 0,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 3 - ETEC
	# =================================================

	{
		"falas": [
			{
				"texto": "E a ETEC? Lembra daquele seu episódio com o aluno no laboratório?",
				"personagem": "paulinho"
			},
			{
				"texto": "Sim, é um tópico sensível.",
				"personagem": "wellinghton"
			}
		],

		"escolhas": [
			{
				"texto": "É pesado mesmo, desculpa por comentar.",
				"pontos": 10,

				"personagem_escolha": "paulinho",

				"resposta_condicional": true,

				"resposta_positiva": "Tudo bem, meu amorzinho...",
				"resposta_negativa": "Tudo bem, não se preocupe.",

				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Talvez ele te persiga à noite e você nem sabe... Te perseguia nos cursos, por que ele não continuaria?",
				"pontos": -10,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Sabe que vou te zoar sempre por isso, né?",
				"pontos": 0,

				"personagem_escolha": "paulinho",

				"resposta_condicional": true,

				"resposta_positiva": "Eu sei... eu aceito isso de um homem belo como você.",
				"resposta_negativa": "É né... fazer o quê....",

				"personagem_resposta": "wellinghton"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 4 - ELEIÇÕES
	# =================================================

	{
		"falas": [
			{
				"texto": "As eleições são esse ano, né?",
				"personagem": "paulinho"
			},
			{
				"texto": "Pois é, curioso com o resultado.",
				"personagem": "wellinghton"
			}
		],

		"escolhas": [
			{
				"texto": "Tomara que você seja eleito.",
				"pontos": 10,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Viu a nova proposta do Tarcísio?",
				"pontos": -10,

				"personagem_escolha": "paulinho",

				"resposta": "Não enche meu saco, Paulinho!",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Também estou, um pouco...",
				"pontos": 0,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			}
		]
	},


	# =================================================
	# SITUAÇÃO 5 - INTERESSE
	# =================================================

	{
		"falas": [
			{
				"texto": "Você tem interesse em mim?",
				"personagem": "wellinghton"
			}
		],

		"escolhas": [
			{
				"texto": "Sim, sempre te amei.",
				"pontos": 10,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Nunca pensei sobre isso...",
				"pontos": 0,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
			},

			{
				"texto": "Nunca teria interesse em você, seu megazord da desgraça.",
				"pontos": -10,

				"personagem_escolha": "paulinho",

				"resposta": "",
				"personagem_resposta": "wellinghton"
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
# ANIMATED SPRITE DO WELLINGTHON
# =====================================================

@onready var wellinghton: AnimatedSprite2D = $"../wellingthon"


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

	parar_animacao_wellinghton()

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
	# MOSTRA AS FALAS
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
	# TERMINOU AS FALAS
	# -------------------------------------------------

	parar_animacao_wellinghton()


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


		# Wellingthon não está falando
		parar_animacao_wellinghton()


	# -------------------------------------------------
	# WELLINGTHON FALANDO
	# -------------------------------------------------

	elif personagem == "wellinghton":

		# Wellingthon pequeno aparece
		welling_pequeno.show()

		# Paulinho pequeno desaparece
		paulin_pequeno.hide()


		# Atualiza a expressão do Wellingthon
		atualizar_expressao_wellinghton()


# =====================================================
# ANIMAÇÃO DO WELLINGTHON
# =====================================================

func atualizar_expressao_wellinghton():

	if wellinghton == null:
		return


	# -------------------------------------------------
	# LOVE0 NEGATIVO
	# -------------------------------------------------

	if loveo < 0:

		if wellinghton.sprite_frames.has_animation("bravo"):

			wellinghton.play("bravo")


	# -------------------------------------------------
	# LOVE0 POSITIVO OU ZERO
	# -------------------------------------------------

	else:

		if wellinghton.sprite_frames.has_animation("neutro"):

			wellinghton.play("neutro")


# =====================================================
# PARAR ANIMAÇÃO DO WELLINGTHON
# =====================================================

func parar_animacao_wellinghton():

	if wellinghton == null:
		return

	wellinghton.stop()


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


	# -------------------------------------------------
	# DURANTE AS ESCOLHAS
	# -------------------------------------------------

	# As escolhas são feitas pelo Paulinho
	paulin_pequeno.show()
	welling_pequeno.hide()


	# Wellingthon não fala durante as escolhas
	parar_animacao_wellinghton()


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
	# MOSTRA A ESCOLHA COMO FALA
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
# MOSTRAR FALA ESCOLHIDA
# =====================================================

func mostrar_fala_escolhida(escolha):

	var texto = escolha["texto"]


	var personagem = "paulinho"

	if escolha.has("personagem_escolha"):

		personagem = escolha["personagem_escolha"]


	# Mostra a fala
	mostrar_fala(
		texto,
		personagem
	)


	# Espera
	await get_tree().create_timer(
		tempo_fala
	).timeout


	# Para a animação
	parar_animacao_wellinghton()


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
	# DEFINE QUEM RESPONDE
	# -------------------------------------------------

	var personagem_resposta = "wellinghton"

	if escolha.has("personagem_resposta"):

		personagem_resposta = escolha["personagem_resposta"]


	# -------------------------------------------------
	# MOSTRA A RESPOSTA
	# -------------------------------------------------

	mostrar_fala(
		resposta,
		personagem_resposta
	)


	# Espera
	await get_tree().create_timer(
		tempo_fala
	).timeout


	# Para a animação
	parar_animacao_wellinghton()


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

	var tween = create_tween()


	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)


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

	print("Diálogo terminou!")
	print("Loveo final: ", loveo)


	# Para o personagem
	parar_animacao_wellinghton()


	# Esconde os sprites pequenos
	paulin_pequeno.hide()
	welling_pequeno.hide()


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
