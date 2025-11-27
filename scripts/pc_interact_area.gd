extends Area2D

# --- CONFIGURATION DANS L'INSPECTEUR ---
@export_category("Configuration PC")
@export var flag: String = "IUT{flag_defaut}"
@export var has_challenge: bool = true

@export_group("Textes personnalisés")
# Texte affiché au-dessus du PC quand on s'approche (avant validation)
@export var hint_text_idle: String = "[E] Intéragir avec ce PC"
# Texte affiché juste après la validation
@export var hint_text_success: String = "Challenge PC validé !"
# Texte affiché si on revient voir un PC déjà validé
@export var hint_text_after_done: String = "Déjà validé."
# Texte affiché DANS la fenêtre popup (titre/instruction)
@export var popup_hint_text: String = "Entre le flag pour ce PC."

@export_group("Visuel")
# Glisse ici le sprite logo que tu veux cacher/afficher
@export var logo_to_hide: Node2D

# --- VARIABLES INTERNES ---
var challenge_done: bool = false
var player_near: bool = false

var hint_label: Label
var popup_scene := preload("res://scenes/FlagPopup.tscn")
var popup: Window

func _ready():
	# Enregistrement auprès du gestionnaire global
	Globals.register_pc(self)

	# Création ou récupération du label d'indication
	hint_label = get_node_or_null("InteractionHint")
	if hint_label == null:
		hint_label = Label.new()
		hint_label.name = "InteractionHint"
		hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		# Ajuste la position verticale si besoin
		hint_label.position = Vector2(-50, -50)
		add_child(hint_label)
	hint_label.hide()

	# Préparation du popup
	popup = popup_scene.instantiate()
	get_tree().get_root().call_deferred("add_child", popup)
	popup.hide()

	# On désactive tout au départ (la Map réactivera si choisi)
	disable_self()

	# Signaux de zone
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# --- ACTIVATION (par map.gd) ---
func activate_challenge():
	visible = true
	monitoring = true
	monitorable = true
	process_mode = Node.PROCESS_MODE_INHERIT

	if logo_to_hide:
		logo_to_hide.show()

	for child in get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", false)


# --- DÉSACTIVATION ---
func disable_self():
	if logo_to_hide:
		logo_to_hide.hide()

	if hint_label:
		hint_label.hide()

	visible = false
	monitoring = false
	monitorable = false
	process_mode = Node.PROCESS_MODE_DISABLED

	for child in get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", true)


# --- DÉTECTION JOUEUR ---
func _on_body_entered(body):
	if body.name == "Player":
		player_near = true
		if hint_label:
			# Utilise les textes personnalisés selon l'état
			hint_label.text = hint_text_after_done if challenge_done else hint_text_idle
			hint_label.show()

func _on_body_exited(body):
	if body.name == "Player":
		player_near = false
		if hint_label:
			hint_label.hide()
		if popup:
			popup.hide()


# --- INTERACTION ---
func _input(event):
	if not player_near:
		return
	if not event.is_action_pressed("interact"):
		return
	if not has_challenge or challenge_done:
		return

	# Ouvre le popup et lui passe 'self' pour qu'il lise nos textes
	if popup:
		popup.show()
		popup.set_flag_context(self)


# --- SUCCÈS (appelé par le popup) ---
func on_challenge_success():
	challenge_done = true

	if hint_label:
		hint_label.text = hint_text_success

	# Petite pause pour lire le message de succès, puis disparition
	await get_tree().create_timer(0.5).timeout
	disable_self()
