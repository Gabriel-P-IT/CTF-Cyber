extends Node2D

@onready var cadena = $Cadena
var ChallengeReferenceDictionary = {
	"Wireshark": "PcWireshark",
	"Python": "PcScript",
	"Steganographie": "PcSteg",
	"Hacking": "PcMetasploit"
}
#Valid Chall PCs (Objects)
@onready var valid_pcs = []
#Create a reference to the objects with their PC Name (PCSteg, PCWireshark, ...)
@onready var valid_pcs_names = {}

func _ready():
	randomize()
	await get_tree().process_frame
	#Get object references of the Chall PCs
	for pc in Globals.pc_list:
		if is_instance_valid(pc) and pc != Globals.cadena_ref:
			valid_pcs.append(pc)
	#Randomize the list
	valid_pcs.shuffle()
	
	for pcs in valid_pcs:
		#Use global method to get their names and add both to the dictionary
		var pcs_object_to_string = pcs.to_string()
		var pc_name = pcs_object_to_string.substr(0, pcs_object_to_string.find(":"))
		print("pc names to add: ", pc_name)
		valid_pcs_names.set(pc_name, pcs)
	
	print("[?] Valid PCs: ", valid_pcs)
	print("[?] Valid PCs (name->Object): ", valid_pcs_names)
	
	var count = min(Globals.selected_player_count, 4)

	Globals.selected_challenges.clear()
	# All PCs are in list, now choose which to activate	
	# State: Random not in list, competences are not empty -> Cases: amount of players == amount of competences; amount of competences < amount of players
	if "Random" not in Globals.competences_selected and not Globals.competences_selected.is_empty():
		#Case: No random selected/omitted AND competences are set
		if len(Globals.competences_selected) < count:
			#Less competences than players selected, need to add more challenges
			print("Competences and players mismatch")
			#Add the challenges with the chosen competences 
			add_specific_challenges()
			#Fill what is left
			add_random_challenge(count-len(Globals.competences_selected))
		else:
			#Case: Player count is equal to competences, start the game with the respective challenges
			add_specific_challenges()
	#Choose randomly based on player count
	else:
		add_random_challenge(count)

	print("[?] Challenges chosen: ",Globals.selected_challenges)

	if Globals.cadena_ref and Globals.cadena_ref.has_method("activate_challenge"):
		Globals.cadena_ref.activate_challenge()
		Globals.selected_challenges.append(Globals.cadena_ref)

	print("Map initialisée avec ", Globals.selected_challenges.size(), " challenges actifs.")

func add_random_challenge(amount: int):
	var pc
	if Globals.selected_challenges.is_empty():
		for i in range(amount):
			if i < valid_pcs.size():
				pc = valid_pcs[i]
				Globals.selected_challenges.append(pc)
				if pc.has_method("activate_challenge"):
					pc.activate_challenge() # REVEIL DU PC
	else:
		# In case that challenges selected < players then choose a random challenge to add
		for i in range(amount):
			# for the amount of challenges missing, go through the available challenges and chose the first that has not been added yet
			for j in len(valid_pcs):
				if valid_pcs[j] not in Globals.selected_challenges:
					pc = valid_pcs[j]
					Globals.selected_challenges.append(pc)
					if pc.has_method("activate_challenge"):
						pc.activate_challenge()
					break

func add_specific_challenges():
	for competence in Globals.competences_selected:
		var referenced_challenge = ChallengeReferenceDictionary[competence]
		var pc = valid_pcs[valid_pcs.find(valid_pcs_names[referenced_challenge])]
		Globals.selected_challenges.append(pc)
		if pc.has_method("activate_challenge"):
			pc.activate_challenge()
