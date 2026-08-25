extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready():
	# Verifica se o AnimationPlayer existe
	if animation_player == null:
		print("ERRO: AnimationPlayer não encontrado!")
		return

	# Mostra qual personagem está salvo
	print("Personagem atual: ", Global.personagem)

	# Conecta o sinal de animação terminada
	animation_player.animation_finished.connect(_animacao_terminou)

	# Inicia a animação
	animation_player.play("start")


func _animacao_terminou(animacao: StringName):
	print("Animação terminou: ", animacao)
	get_tree().change_scene_to_file("res://scene/menu.tscn")
