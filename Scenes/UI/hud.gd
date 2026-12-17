extends CanvasLayer

@onready var cam = $"Control/Toolbar/Camera"
@onready var album = $"Control/Toolbar/Album"
@onready var diary = $"Control/Toolbar/Diary"

@onready var camera = $"../Gaby/Camera2D"
@onready var photoA = $"../UI/CanvasLayer/PhotoAlbum"
@onready var diaary = $"../UI/CanvasLayer/Diary"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	print("Camera node: ", camera)
	print("Gaby node: ", get_node_or_null("../Gaby"))
	#cam.pressed.connect(camera.cameraModeToggle)
	diary.pressed.connect(_on_diary_pressed)
	album.pressed.connect(photoA._on_album_pressed)

func _on_dialogue_started(_resource):
	hide()

func _on_dialogue_ended(_resource):
	show()
	
func _process(delta: float) -> void:
	cam.disabled = !camera.canUseCamera()
	diary.disabled = !TimeManager.canReadDiary
	album.disabled = photoA.dialogueActive


func _on_pause_pressed() -> void:
	if get_tree().paused == false:
		get_tree().paused = true
	else:
		get_tree().paused = false
		
		
func _on_camera_pressed():
	$"../PhotoSubmit".show() 

func _on_album_pressed():
	$"../PhotoAlbum".show() 

func _on_diary_pressed():
	$"../Diary".show() 
