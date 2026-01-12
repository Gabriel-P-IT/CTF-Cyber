extends Node

var pc_list: Array = []
var selected_challenges: Array = []
var challenges_completed: int = 0
var cadena_ref = null
var selected_player_count: int = 1
var competences_selected: Array = []


func _ready():
	pc_list.clear()
	selected_challenges.clear()
	challenges_completed = 0
	cadena_ref = null

func register_pc(pc):
	if not pc in pc_list:
		pc_list.append(pc)
	if pc.name.begins_with("Cadena"):
		cadena_ref = pc

func add_challenge_completed():
	challenges_completed += 1
	try_validate_room()

func all_pc_challenges_done() -> bool:
	for pc in selected_challenges:
		if not is_instance_valid(pc): continue
		if pc == cadena_ref: continue
		
		if pc.has_challenge and not pc.challenge_done:
			return false
	return true

func try_validate_room():
	if cadena_ref != null and cadena_ref.challenge_done and all_pc_challenges_done():
		call_deferred("change_scene_safe")

func change_scene_safe():
	get_tree().change_scene_to_file("res://scenes/final.tscn")
