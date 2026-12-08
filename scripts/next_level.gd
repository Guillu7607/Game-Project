extends Area2D

const file_base = "res://niveles/level"

func _on_body_entered(body: Node2D) -> void:
	
	var curr = get_tree().current_scene.scene_file_path
	var file_name = curr.get_file()
	
	var digits = ""
	for value in file_name:
		if value.is_valid_int():
			digits += value
			
	if digits != "":
		var next_level_num = digits.to_int() + 1
		var path = file_base + str(next_level_num) + ".tscn"
		
		if ResourceLoader.exists(path):
			get_tree().call_deferred("change_scene_to_file", path)
