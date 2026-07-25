extends Control

var bounce_count: int
var tween_const = 0.005


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bounce_count = 0
	$rightPanel/timeText.text = "0"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if bounce_count < int($leftPanel/bounceText.text):
		
		bounce_count += 1
		
		var rand_size = randf_range(1.2,1.5)
		var tween = get_tree().create_tween()
		
		tween.tween_property($leftPanel/bounceText, "scale", scale * rand_size, rand_size*tween_const)
		tween.tween_property($leftPanel/bounceText, "scale", Vector2(1,1), rand_size)
