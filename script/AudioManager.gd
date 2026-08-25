extends Node

var musica = AudioStreamPlayer.new()


func _ready():
	add_child(musica)

	musica.stream = load("res://mp3/[no copyright music] 'In Dreamland ' background music - Chillpeach (youtube).mp3")
	musica.play()
