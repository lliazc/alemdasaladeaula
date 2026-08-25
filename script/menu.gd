extends Control


func _ready():

	var button = $escolha3

	button.text = "play"

	button.pressed.connect(_button_pressed)


func _button_pressed():

	get_tree().change_scene_to_file("res://scene/select.tscn")
