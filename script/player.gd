extends CharacterBody2D

# --- CONFIGURAÇÕES BÁSICAS ---
var vida: int = 100
const SPEED = 180.0
const JUMP_VELOCITY = -400.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var e_o_jogador_atual: bool = false
var pode_atacar: bool = true
var esta_atacando: bool = false

# Variáveis do NPC
var direcao_npc: int = 1

# Referências a Nós
var anim: AnimatedSprite2D
var hitbox_area: Area2D
var hitbox_col: CollisionShape2D
var label_vida: Label # Guarda a Label de vida deste personagem

func _ready() -> void:
	# 1. Busca o Sprite
	for child in get_children():
		if child is AnimatedSprite2D:
			anim = child
			break

	# 2. Busca e Configura a Hitbox
	hitbox_area = find_child("*Hitbox*", true, false) as Area2D
	if not hitbox_area:
		hitbox_area = find_child("Area2D", true, false) as Area2D

	if hitbox_area:
		hitbox_col = hitbox_area.find_child("*Collision*", true, false) as CollisionShape2D
		
		for conexao in hitbox_area.area_entered.get_connections():
			hitbox_area.area_entered.disconnect(conexao.callable)
			
		hitbox_area.area_entered.connect(func(area: Area2D):
			var dono = area.get_parent()
			if dono != self and dono.has_method("levar_dano"):
				dono.levar_dano(15)
		)

	if hitbox_col:
		hitbox_col.disabled = true

	# 3. Identifica se é o Jogador Humano
	if Global.personagem == "wellin" and has_node("wellin"):
		e_o_jogador_atual = true
	elif Global.personagem == "paulinho" and has_node("paulinho"):
		e_o_jogador_atual = true

	# 4. Vincula as Labels de Vida
	# Procura as labels no nó pai (a cena da luta)
	if e_o_jogador_atual:
		label_vida = get_parent().find_child("vidap1", true, false) as Label
	else:
		label_vida = get_parent().find_child("vidap2", true, false) as Label

	# Atualiza o texto inicial da vida na tela
	atualizar_interface_vida()

	# 5. Se for o NPC, inicia a movimentação dele
	if not e_o_jogador_atual:
		iniciar_rotina_npc()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if e_o_jogador_atual:
		processar_player()
	else:
		processar_npc()

	move_and_slide()

# --- CONTROLES DO PLAYER ---
func processar_player() -> void:
	var direction = Input.get_axis("ui_left", "ui_right")
	if direction == 0:
		if Input.is_key_pressed(KEY_A): direction = -1
		elif Input.is_key_pressed(KEY_D): direction = 1

	if direction != 0:
		velocity.x = direction * SPEED
		atualizar_orientacao(direction < 0)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if (Input.is_action_just_pressed("ui_up") or Input.is_key_pressed(KEY_W)) and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_key_pressed(KEY_K) and pode_atacar:
		atacar()

	if not esta_atacando and anim:
		if direction != 0:
			anim.play("andando")
		else:
			anim.stop()
			anim.frame = 0

# --- MOVIMENTAÇÃO DO NPC ---
func processar_npc() -> void:
	velocity.x = direcao_npc * (SPEED * 0.6)
	atualizar_orientacao(direcao_npc < 0)

	if not esta_atacando and anim:
		anim.play("andando")

func iniciar_rotina_npc() -> void:
	while is_inside_tree():
		await get_tree().create_timer(1.2).timeout
		
		if pode_atacar:
			atacar()
		
		direcao_npc *= -1

# --- ATAQUE ---
func atacar() -> void:
	esta_atacando = true
	pode_atacar = false

	if anim:
		anim.play("ataque")

	if hitbox_col:
		hitbox_col.disabled = false

	await get_tree().create_timer(0.2).timeout

	if hitbox_col:
		hitbox_col.disabled = true
	
	esta_atacando = false

	await get_tree().create_timer(0.3).timeout
	pode_atacar = true

# --- ORIENTAÇÃO ---
func atualizar_orientacao(virado_para_esquerda: bool) -> void:
	if anim:
		anim.flip_h = virado_para_esquerda
	if hitbox_area:
		hitbox_area.scale.x = -1 if virado_para_esquerda else 1

# --- DANO, VIDA E DERROTA ---
func levar_dano(quantidade: int) -> void:
	vida -= quantidade
	if vida < 0:
		vida = 0

	atualizar_interface_vida()

	if anim:
		anim.modulate = Color(1, 0.2, 0.2)
		await get_tree().create_timer(0.15).timeout
		anim.modulate = Color(1, 1, 1)

	if vida <= 0:
		queue_free()

func atualizar_interface_vida() -> void:
	if label_vida:
		label_vida.text = "Vida: " + str(vida)
