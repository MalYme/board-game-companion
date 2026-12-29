extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func _on_add_player_button_pressed() -> void:
	var player_name_input : TextEdit = get_tree().get_first_node_in_group("player_name_input")
	var player_name : String = player_name_input.text.strip_edges()
	if player_name != "":	
		player_name_input.text = ""
		var face : int = get_tree().get_first_node_in_group("PlayerFace").current_face
		PlayersSaveManager.add_new_player(player_name,face)
		print(PlayersSaveManager.get_all_existent_players())
		PlayersSaveManager.save_players_list()
		
