extends Control


@export var tween_intensity: float = 1.1
@export var tween_duration: float = 0.2


@onready var weling: Button = $wellingt
@onready var paulin: Button = $paulin


func _ready():

	# Hover do Wellingthon
	weling.mouse_entered.connect(btn_hovered.bind(weling))
	weling.mouse_exited.connect(btn_hovered.bind(weling))

	# Hover do Paulinho
	paulin.mouse_entered.connect(btn_hovered.bind(paulin))
	paulin.mouse_exited.connect(btn_hovered.bind(paulin))

	# Clique dos botões
	weling.pressed.connect(ir_para_wellington)
	paulin.pressed.connect(ir_para_paulinho)


# =========================
# TWEEN DO HOVER
# =========================

func start_tween(object: Object, property: String, final_val: Variant, duration: float):

	var tween = create_tween()

	tween.tween_property(
		object,
		property,
		final_val,
		duration
	)


func btn_hovered(button: Button):

	button.pivot_offset = button.size / 2

	if button.is_hovered():

		start_tween(
			button,
			"scale",
			Vector2.ONE * tween_intensity,
			tween_duration
		)

	else:

		start_tween(
			button,
			"scale",
			Vector2.ONE,
			tween_duration
		)


# =========================
# MUDAR PARA WELLINGTON
# =========================

func ir_para_wellington():

	Global.personagem = "welling"
	print(Global.personagem)

	get_tree().change_scene_to_file(
		"res://scene/introducao.tscn"
	)


# =========================
# MUDAR PARA PAULINHO
# =========================

func ir_para_paulinho():

	Global.personagem = "paulinho"
	print(Global.personagem)

	get_tree().change_scene_to_file(
		"res://scene/introducao.tscn"
	)
