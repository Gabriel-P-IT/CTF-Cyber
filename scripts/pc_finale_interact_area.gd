extends Area2D
#Transition object
@onready var color_rect: ColorRect = $"../../Fade/ColorRect"

@export_category("Configuration PC")
@export var flag: String = "IUT{1Ut_N4ncy_Brabois}"
@export var has_challenge: bool = true
@export_group("Textes personnalisés")
@export var hint_text_idle: String = "[E] Intéragir avec ce PC"
@export var hint_text_success: String = "Challenge PC validé !"
@export var hint_text_after_done: String = "Déjà validé."
@export var popup_hint_text: String = "Entre le flag pour ce PC."

var challenge_done: bool = false
var player_near: bool = false

var hint_label: Label
var popup_scene := preload("res://scenes/FlagPopup.tscn")
var popup: Window

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("SB_PCFinale ready")
	color_rect.color.a = 0.0
	
	hint_label = get_node_or_null("InteractionHint")
	if hint_label == null:
		print("Label was null")
		hint_label = Label.new()
		hint_label.name = "InteractionHint"
		hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hint_label.position = Vector2(-50, -50)
		add_child(hint_label)
	#hint_label.hide()
	popup = popup_scene.instantiate()
	get_tree().get_root().call_deferred("add_child", popup)
	popup.hide()
	activate_challenge()
	#disable_self()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	#hint_label.show()

func activate_challenge():
	visible = true
	monitoring = true
	monitorable = true
	process_mode = Node.PROCESS_MODE_INHERIT
	for child in get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", false)

func disable_self():
	if hint_label:
		hint_label.hide()

	visible = false
	monitoring = false
	monitorable = false
	process_mode = Node.PROCESS_MODE_DISABLED

	for child in get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", true)

func _on_body_entered(body):
	if body.name == "Player":
		player_near = true
		if hint_label:
			hint_label.text = hint_text_after_done if challenge_done else hint_text_idle
			hint_label.show()

func _on_body_exited(body):
	if body.name == "Player":
		player_near = false
		if hint_label:
			hint_label.hide()
		if popup:
			popup.hide()

func _input(event):
	if not player_near:
		return
	if not event.is_action_pressed("interact"):
		return
	if not has_challenge or challenge_done:
		return
	if popup:
		popup.show()
		popup.set_flag_context(self)

func on_challenge_success():
	challenge_done = true
	if hint_label:
		hint_label.text = hint_text_success
	await get_tree().create_timer(0.5).timeout
	popup.hide()
	print("Game Over -> fade to black")
	await fade_to_black(1.5).finished
	get_tree().change_scene_to_file("res://scenes/end.tscn")
	
func fade_to_black(target_alpha: float, duration: float = 1.0):
	print("Fade to black start")
	var tween = create_tween()
	tween.tween_property(color_rect, "color:a", target_alpha, duration)
	return tween
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if challenge_done:
		#print("Game Over -> fade to black")
		#await fade_to_black(1.0).finished
		#get_tree().change_scene_to_file("res://scenes/end.tscn")
