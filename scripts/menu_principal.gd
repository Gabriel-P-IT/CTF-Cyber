extends Control

@onready var first_level = preload("res://scenes/map.tscn")
@onready var player_selector: OptionButton = $VBoxContainer/PlayerSelector

func _ready():
	for i in range(1, 7):
		player_selector.add_item(str(i) + " joueur(s)")
	player_selector.select(0)

func _on_start_button_down() -> void:
	var selected_index = player_selector.get_selected_id()
	var num_players = selected_index + 1
	Globals.selected_player_count = num_players
	Globals.pc_list.clear()
	Globals.selected_challenges.clear()
	Globals.challenges_completed = 0
	Globals.cadena_ref = null

	get_tree().change_scene_to_packed(first_level)

func _on_quit_button_down() -> void:
	get_tree().quit()
