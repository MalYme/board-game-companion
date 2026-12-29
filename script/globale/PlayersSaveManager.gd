extends Node


var players_list : Array[Player]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_player()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass



func load_player() -> void :
	var players_file : FileAccess = FileAccess.open("res://user_saves/players.json",FileAccess.READ) 
	var players_file_json : String= players_file.get_as_text()
	if players_file_json == "" : return
	var players_file_dict : Dictionary = JSON.parse_string(players_file_json)
	for player_name : String in players_file_dict.keys():
		var player : Player = Player.new()
		player.player_name=player_name
		player.win= players_file_dict[player_name]["win"]
		player.loose= players_file_dict[player_name]["loose"]
		player.face =  players_file_dict[player_name]["face"]
		players_list.append(player)
	
func get_all_existent_players() -> Array[String] :
	var player_name_list : Array[String]
	for player in players_list:
		player_name_list.append(player.player_name)
	return player_name_list
		

func add_new_player(player_name:String, face : int) -> void :
	if player_name in get_all_existent_players():
		return
	var player : Player= Player.new()
	player.player_name = player_name
	player.face = face
	players_list.append(player)
	
func save_players_list() -> void:
	
	var players : Dictionary
	for player : Player in players_list:
		players[player.player_name] = {
			"win" : player.win,
			"loose" : player.loose,
			"face" : player.face,
		}
		
	var players_file : FileAccess = FileAccess.open("res://user_saves/players.json",FileAccess.WRITE) 
	
	var players_json_string : String = JSON.stringify(players)
	players_file.store_string(players_json_string)
	
	
