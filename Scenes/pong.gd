extends AnimatableBody2D

const speed = 500
var dir: Vector2
var up: String
var down: String
var left: String
var right: String
var axis: int
var horizontal: bool
var x_pos: float = 640
var y_pos: float = 360
var length: int = 100


func _ready() -> void:
	input()
	print(position)
	$CollisionShape2D.shape.height = length

func _physics_process(delta: float) -> void:
	movement(up, down, left, right)
	identify_postition(delta)


func input():
	if position.x == 300 or position.x == 980:
		up = "p1_up"
		down = "p1_down"
		horizontal = false
	elif position.y == 20 or position.y == 700:
		right = "p3_right"
		left = "p3_left"
		horizontal = true
	#if position.x == 300:
		#up = "p1_up"
		#down = "p1_down"
		#axis = 300
		#horizontal = false
	#elif position.x == 980:
		##up = "p2_up"
		##down = "p2_down"
		#up = "p1_up"
		#down = "p1_down"
		#axis = 980
		#horizontal = false
	#elif position.y == 20:
		#right = "p3_right"
		#left = "p3_left"
		#axis = 20
		#horizontal = true
	#elif position.y == 700:
		##right = "p4_right"
		##left = "p4_left"
		#right = "p3_right"
		#left = "p3_left"
		#axis = 700
		#horizontal = true


func movement(up, down, left, right):
	if horizontal:
		dir.x = Input.get_axis(left, right)
	else:
		dir.y = Input.get_axis(up, down)


func identify_postition(delta):
	if horizontal:
		x_pos += delta * speed * dir.x
		x_pos = clamp(x_pos, 355, 925)
		position.x = clamp(x_pos, 355, 925)

	else:
		y_pos += delta * speed * dir.y
		y_pos = clamp(y_pos, 75, 645)
		position.y = clamp(y_pos, 75, 645)
