extends Control

@onready var video = $VideoStreamPlayer


func _ready():
	var janela= Window
	AudioManager.musica.stop()
	if Global.personagem == "paulinho":
		$"../AnimatedSprite2D".play("bravo")
	elif Global.personagem == "welling":
		$"../AnimatedSprite2D".play("paulinbravo")

	# Começa escondido
	video.hide()

	# Espera 5 segundos
	await get_tree().create_timer(3.0).timeout
	$"../AudioStreamPlayer2D".stop()

	# Mostra o vídeo
	video.show()

	# Começa a reprodução
	video.play()

	# Espera 5 segundos
	await get_tree().create_timer(2.5).timeout

	# Para e esconde
	video.stop()
	video.hide()
	get_tree().change_scene_to_file("res://scene/menu.tscn")
