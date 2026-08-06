extends Node2D


var elapsed_time: int
var difficulty = (Global.difficulty)**2
var lvlup = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	elapsed_time = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#update bounce text
	$GameUI/leftPanel/bounceText.text = str($Ball.bounces) + "/" + str(difficulty)
	
	if $Ball.collided:
		$GameUI.bounced = true

	#bounce goal reached?
	if difficulty <= $Ball.bounces and lvlup == false:
		Engine.time_scale = 0.1
		$Timers/lvlUpTimer.start()
		$OutArea.monitoring = false
		lvlup = true


func _on_timer_timeout() -> void:
	elapsed_time += 1
	$GameUI/rightPanel/timeText.text = str(elapsed_time)


func _on_out_area_body_entered(body: Node2D) -> void:
	if body == $Ball:
		$Timers/endTimer.start()


func _on_end_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/death_screen.tscn")
	


func _on_lvl_up_timer_timeout() -> void:
	Engine.time_scale = 1
	Global.difficulty += 1
	get_tree().reload_current_scene()
	$OutArea.monitoring = true
	lvlup = false
	print($Ball.speed)
