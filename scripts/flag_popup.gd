extends Window

var current_pc = null
@onready var flag_input = $VBoxContainer/LineEdit
@onready var message_label = $Label
@onready var hint_label = $VBoxContainer/HintLabel

func set_flag_context(pc):
	current_pc = pc
	message_label.text = ""
	flag_input.text = ""
	hint_label.text = pc.pc_hint if "pc_hint" in pc else ""

func _on_validate_button_pressed() -> void:
	var entered_flag = flag_input.text.strip_edges()
	if entered_flag == current_pc.flag:
		Globals.challenges_completed += 1
		message_label.text = "Flag correct !"
		await get_tree().create_timer(1.5).timeout
		hide()
		current_pc.get_parent().queue_free()
	else:
		message_label.text = "Flag incorrect, réessayez."
		flag_input.text = ""

func _on_close():
	hide()
