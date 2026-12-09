extends Control

var pendingPhoto: Image
var pendingCount: int
@onready var photo = $"photo"
@onready var id = $"id"
@onready var situation = $"situation"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func _input(event):
	if not visible:
		return

	if event is InputEventMouseButton and event.pressed:
		if not get_global_rect().has_point(get_global_mouse_position()):
			hide()
			get_viewport().set_input_as_handled()
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func showPhoto(photoData: Dictionary) -> void:
	self.visible = true
	id.text = photoData["id"]
	situation.text = photoData["situation"]

	photo.texture = ImageTexture.create_from_image(photoData["image"])
	
			
