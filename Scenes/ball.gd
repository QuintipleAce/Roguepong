extends CharacterBody2D

var speed: int = 300
var speed_increment: float = 1.025
var dir: Vector2
var bounces: int
var trail_node: Node2D

func _ready():
	pass


func _physics_process(delta):
	velocity = dir.normalized() * speed
	
	var collided = move_and_slide()
	
	if collided:
		var collider = get_last_slide_collision().get_collider()
		
		dir = dir.bounce(get_last_slide_collision().get_normal()) + get_trajectory(collider)
		speed *= speed_increment
		bounces += 1


func get_trajectory(collider):
	var y_dist = 0
	var x_dist = 0
	var trajectory = Vector2.ZERO
	var friction = Vector2.ZERO
	
	if collider is AnimatableBody2D:
		friction = collider.dir*0.05
		
		if not collider.horizontal:
			y_dist = (position.y - collider.position.y) / collider.length
		else:
			x_dist = (position.x - collider.position.x) / collider.length

	return Vector2(0.05*x_dist, 0.05*y_dist) + friction


func _on_start_timer_timeout() -> void:
	var rand_x_dir = randf_range(0.1, 0.75)
	var rand_y_dir = randf_range(0.1, 0.75)
	
	rand_x_dir *= [-1,1].pick_random()
	rand_y_dir *= [-1,1].pick_random()
	
	dir = Vector2(rand_x_dir, rand_y_dir).normalized()
	#dir = Vector2(1,0).normalized()
	trail_node = Node2D.new()
	trail_node.name = "BallTrails"
	get_tree().root.add_child(trail_node)
	$trailTimer.start()


#func _on_trail_timer_timeout() -> void:
	#trail()


func _on_trail_timer_timeout() -> void:
	var clone = $MeshInstance2D.duplicate()
	get_tree().root.get_node("BallTrails").add_child(clone)
	clone.position = position
	
	var tween = get_tree().create_tween()
	tween.tween_property(clone, "scale", Vector2(0.1,0.1), 0.5)
	tween.parallel().tween_property(clone, "modulate", Color(1.0, 1.0, 1.0, 0.0),0.5)
	await tween.finished
	clone.queue_free()
