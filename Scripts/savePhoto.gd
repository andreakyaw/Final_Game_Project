extends Control

var pendingPhoto: Image
var pendingCount: int
var pendingCameraDeets: Node
@onready var photo = $"photo"
@onready var id = $"id"
@onready var situation = $"situation"
@onready var save:Button = $"save"
@onready var cancel:Button = $"cancel"



var dialogueActive: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("ui")
	
	pendingCount = getNextPhotoCount()
	
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	self.visible = false
	save.pressed.connect(savePhto)
	cancel.pressed.connect(cancelPhoto)


func showPhoto(croppedImg: Image, cameraDeets: Node) -> void:
	self.visible = true
	pendingPhoto = croppedImg
	pendingCameraDeets = cameraDeets
	
	
	if(cameraDeets != null):
		id.text= str(cameraDeets.id)
		situation.text = str(cameraDeets.headline)
	else:
		id.text = ""
		situation.text = ""
		
	photo.texture = ImageTexture.create_from_image(croppedImg)
	


func savePhto():
	if pendingCameraDeets != null:
		pendingCameraDeets.photoReaction()
	#oopsie forgot to make it add the folder
	var dir = DirAccess.open("user://")
	if not DirAccess.dir_exists_absolute("user://screenshots"):
		DirAccess.make_dir_absolute("user://screenshots")
		
	var filename = "user://screenshots/ss" + str(pendingCount) + ".png"
	
	var error = pendingPhoto.save_png(filename)

	if error != OK:
		print("Failed to save photo: ", error)
		return
		
	
	PhotoAlbum.addPhoto(pendingPhoto, id.text, situation.text,filename.get_file())
	pendingCount += 1
	self.visible = false

func cancelPhoto():
	self.visible= false

func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
		
func uiInWay() -> bool:
	for ui in get_tree().get_nodes_in_group("ui"):
		if ui != self and ui.visible:
			return false

	return dialogueActive
	
#gets the grid number when saving
func getNextPhotoCount() -> int:
	var count = 1

	while FileAccess.file_exists("user://screenshots/ss" + str(count) + ".png"):
		count += 1

	return count
	
	
	
