extends Node
var min =0
var sec =0
var msec =0
var time =0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time +=delta
	msec = fmod(time, 1)*100
	sec = fmod(time, 60)
	min = fmod(time ,3600)/60
	$Msecs.text = "%02d"%msec
	$Secs.text = "%02d"%sec
	$Mins.text = "%02d"%min
	if (sec >=60):
		get_tree().change_scene_to_file("res://startscreen.tscn")
		
	
	
