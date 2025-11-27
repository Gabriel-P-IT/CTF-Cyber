extends Window

var current_pc = null
@onready var flag_input = $VBoxContainer/LineEdit
@onready var message_label = $Label
@onready var hint_label = $VBoxContainer/HintLabel

const MESSAGE_DELAY := 1.5

func set_flag_context(pc):
	current_pc = pc
	message_label.text = ""
	flag_input.text = ""
	
	if "popup_hint_text" in pc: 
		hint_label.text = pc.popup_hint_text
	elif pc.name.begins_with("Cadena"): 
		hint_label.text = "Entrez le code final"
	else:
		hint_label.text = "Entrez le flag..."

func _on_validate_button_pressed() -> void:
	var entered_flag = flag_input.text.strip_edges()
	
	if entered_flag != current_pc.flag:
		message_label.text = "Flag incorrect."
		flag_input.text = ""
		return

	message_label.text = "Correct !"
	
	if current_pc.has_method("on_challenge_success"):
		current_pc.on_challenge_success()
	
	Globals.add_challenge_completed()

	await get_tree().create_timer(MESSAGE_DELAY).timeout
	hide()

func _on_close():
	hide()
