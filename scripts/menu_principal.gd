extends Control

@onready var first_level = preload("res://scenes/map.tscn")
@onready var player_selector: OptionButton = $VBoxContainer/PlayerSelector
@onready var competences: ItemList = $VBoxContainer/Competences

var MAX_SELECTION = 0
var COMPETENCES_SELECTED = []
var SELECTED_INDICES = []

func _ready():
	for i in range(1, 7):
		player_selector.add_item(str(i) + " joueur(s)")
	player_selector.select(0)
	competences.multi_selected.connect(_on_multi_selected)

func _on_start_button_down() -> void:
	var selected_index = player_selector.get_selected_id()
	var num_players = selected_index + 1
	
	for i in SELECTED_INDICES:
		COMPETENCES_SELECTED.insert(0, competences.get_item_text(i))
	print("Competences selected: ", COMPETENCES_SELECTED)
	
	Globals.competences_selected = COMPETENCES_SELECTED
	Globals.selected_player_count = num_players
	Globals.pc_list.clear()
	Globals.selected_challenges.clear()
	Globals.challenges_completed = 0
	Globals.cadena_ref = null

	get_tree().change_scene_to_packed(first_level)

func _on_quit_button_down() -> void:
	get_tree().quit()


func _on_player_selector_item_selected(index: int) -> void:
	MAX_SELECTION = index+1
	print("MAX Selections: ", MAX_SELECTION)
	competences.deselect_all()
	var competences_items = competences.get_item_count()
	for item in range(competences_items):
		competences.set_item_selectable(item, true)

func _on_multi_selected(index: int, selected: bool):
	SELECTED_INDICES = competences.get_selected_items()
	if len(SELECTED_INDICES) > MAX_SELECTION:
		competences.deselect(SELECTED_INDICES[0])
		SELECTED_INDICES = competences.get_selected_items()
