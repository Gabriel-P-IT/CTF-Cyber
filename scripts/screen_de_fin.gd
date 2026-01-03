extends Sprite2D

var speed = 200 # Pixels per second
var direction = Vector2(1, 0) # Move right
var time = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("position x: ", position.x)
	print("viewport x: ", get_viewport_rect().size.x)
	print("texture width: ", texture.get_width())
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#time += 1
	##await.end.fa
	#if time > 60:
		#position += direction * speed * delta
	#if position.x > get_viewport_rect().size.x - (texture.get_width()/2 + 50) or position.x < 0:
		##print("Setting speed to 0")
		#speed = 0
