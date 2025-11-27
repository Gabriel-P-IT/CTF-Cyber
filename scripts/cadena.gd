extends Area2D

@export_category("Configuration Cadenas")
@export var flag: String = "IUT{cadenas_challenge}"
@export var has_challenge: bool = true

@export_group("Visuels")
@export var logo_to_hide: Node2D 

var challenge_done: bool = false
var player_near: bool = false
@onready var hint_label = get_node_or_null("InteractionHint")
@onready var PopupScene = preload("res://scenes/FlagPopup.tscn")
var popup = null

func _ready():
	Globals.register_pc(self)
	popup = PopupScene.instantiate()
	get_tree().get_root().call_deferred("add_child", popup)
	popup.hide()
	
	if hint_label: hint_label.hide()
	disable_self()

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func activate_challenge():
	visible = true
	monitoring = true
	monitorable = true
	if logo_to_hide: logo_to_hide.show()
	for child in get_children():
		if child is CollisionShape2D: child.set_deferred("disabled", false)

func disable_self():
	visible = false
	monitoring = false
	monitorable = false
	if logo_to_hide: logo_to_hide.hide()
	for child in get_children():
		if child is CollisionShape2D: child.set_deferred("disabled", true)

func _input(event):
	if player_near and event.is_action_pressed("interact") and has_challenge:
		if Globals.all_pc_challenges_done():
			if popup:
				popup.show()
				popup.set_flag_context(self)
		else:
			if hint_label:
				var original_text = hint_label.text
				hint_label.text = "Vérouillé ! Finissez les PC d'abord."
				await get_tree().create_timer(2.0).timeout
				if player_near: hint_label.text = original_text

func _on_body_entered(body):
	if body.name == "Player":
		player_near = true
		if hint_label: hint_label.show()

func _on_body_exited(body):
	if body.name == "Player":
		player_near = false
		if hint_label: hint_label.hide()
		if popup: popup.hide()

func on_challenge_success():
	challenge_done = true
	if hint_label: hint_label.text = "ACCÈS AUTORISÉ..."
