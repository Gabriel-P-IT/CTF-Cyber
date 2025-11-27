extends Node2D

@onready var cadena = $Cadena

func _ready():
	randomize()
	await get_tree().process_frame

	var valid_pcs = []
	for pc in Globals.pc_list:
		if is_instance_valid(pc) and pc != Globals.cadena_ref:
			valid_pcs.append(pc)

	valid_pcs.shuffle()
	
	var count = min(Globals.selected_player_count, 4)
	
	Globals.selected_challenges.clear()
	
	for i in range(count):
		if i < valid_pcs.size():
			var pc = valid_pcs[i]
			Globals.selected_challenges.append(pc)
			if pc.has_method("activate_challenge"):
				pc.activate_challenge() # REVEIL DU PC
	
	if Globals.cadena_ref and Globals.cadena_ref.has_method("activate_challenge"):
		Globals.cadena_ref.activate_challenge()
		Globals.selected_challenges.append(Globals.cadena_ref)

	print("Map initialisée avec ", Globals.selected_challenges.size(), " challenges actifs.")
