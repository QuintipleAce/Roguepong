extends Node2D


var elapsed_time: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	elapsed_time = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$GameUI/leftPanel/bounceText.text = str($Ball.bounces)


func _on_timer_timeout() -> void:
	elapsed_time += 1
	$GameUI/rightPanel/timeText.text = str(elapsed_time)


func _on_out_area_body_entered(body: Node2D) -> void:
	if body == $Ball:
		$Timers/endTimer.start()


func _on_end_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")
