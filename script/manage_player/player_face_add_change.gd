extends TextureRect

var current_face : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	change_image_to(current_face)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	


func change_player_face(dir:String) -> void :
	var player_face_dir : DirAccess = DirAccess.open("res://assets/player_face/")
	var face_list : Array = player_face_dir.get_files()
	var face_list_without_import : Array
	for file_name : String in face_list:
		if "import" not in file_name:
			face_list_without_import.append(file_name)
	var number_of_face : int = len(face_list_without_import)
	if dir =="left":
		current_face-=1
	elif dir =="right":
		current_face+=1
	current_face = posmod(current_face,number_of_face)
	change_image_to(current_face)
		
func change_image_to(index : int) -> void :
	var path : String = "res://assets/player_face/"+ str(index) +".png"
	texture = load(path)

func _on_right_arrow_pressed() -> void:
	change_player_face("right")


func _on_left_arrow_pressed() -> void:
	change_player_face("left")
