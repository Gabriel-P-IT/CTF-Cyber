extends Area2D

@export var flag : String = "IUT{default_flag}"
@export var pc_hint : String = "Indication par défaut pour ce PC."

@onready var PopupScene = preload("res://scenes/FlagPopup.tscn")
var popup = null
var player_near = false
@onready var hint_label = $InteractionHint

func _ready():
	popup = PopupScene.instantiate()
	get_tree().get_root().add_child(popup)
	popup.hide()

	hint_label.hide()

	connect("body_entered", Callable(self, "_on_body_entered"))
	connect("body_exited", Callable(self, "_on_body_exited"))

func _on_body_entered(body):
	if body.name == "Player":
		player_near = true
		hint_label.show()

func _on_body_exited(body):
	if body.name == "Player":
		player_near = false
		hint_label.hide()
		popup.hide()

func _input(event):
	if player_near and event.is_action_pressed("interact"):
		popup.show()
		popup.set_flag_context(self)
