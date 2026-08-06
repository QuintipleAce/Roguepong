extends Control

var tween_const = 0.005
var bounce_count: int
var bounced: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$rightPanel/timeText.text = "0"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if bounced:
		
		var rand_size = randf_range(1.2,1.5)
		var tween = get_tree().create_tween()
		
		tween.tween_property($leftPanel/bounceText, "scale", scale * rand_size, rand_size*tween_const)
		tween.tween_property($leftPanel/bounceText, "scale", Vector2(1,1), rand_size)
		bounced = false
