extends CharacterBody2D

var speed: int = 300
var speed_increment: float = 1.05
var dir: Vector2
var bounces: int

func _ready():
	bounces = 0

func _physics_process(delta):
	velocity = dir * speed
	
	var collided = move_and_slide()
	
	if collided:
		dir = dir.bounce(get_last_slide_collision().get_normal())
		speed *= speed_increment
		bounces += 1


func _on_start_timer_timeout() -> void:
	var rand_x_dir = randf_range(0.1, 0.75)
	var rand_y_dir = randf_range(0.1, 0.75)
	
	rand_x_dir *= [-1,1].pick_random()
	rand_y_dir *= [-1,1].pick_random()
	
	dir = Vector2(rand_x_dir, rand_y_dir).normalized()
