extends Node2D
@onready var color_rect: ColorRect = $CanvasLayer/ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("End scene started")
	await fade_to_black(0.0, 1.5).finished

func fade_to_black(target_alpha: float, duration: float = 1.0):
	print("Fade to black start")
	var tween = create_tween()
	tween.tween_property(color_rect, "color:a", target_alpha, duration)
	return tween
