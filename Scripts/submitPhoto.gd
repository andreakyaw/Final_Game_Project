extends Control

@onready var photoAlbum = $"PhotoAlbum"
@onready var newspaper = $"Newspaper"
@onready var photo = $"UI/photo"
@onready var select:Button = $"UI/select"
@onready var submit:Button = $"UI/submit"
@onready var submitPhotoUI = $"UI"
@onready var x:Button = $"x"

@export var photoIndex: int
signal photoSubmitted

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	photoAlbum.visible = false
	select.pressed.connect(selectPhoto)
	submit.pressed.connect(submitPhoto)
	x.pressed.connect(close)

func close():
	self.visible = false

#open up the album to look through it, press one of them and it shows in $photo
func selectPhoto():
	photoAlbum.visible = true

	
#if pressing submit, show newspaper based on the data in photo
func submitPhoto():
	photoAlbum.visible = false
	submitPhotoUI.visible = false
	x.visible = false
	
	var photoData = PhotoAlbum.photos[photoIndex]
	newspaper.showNewspaper(photoData)
	photoSubmitted.emit()
	
func selectedPhoto(index: int):
	photoIndex = index
	var photoData = PhotoAlbum.photos[photoIndex]
	photo.texture = ImageTexture.create_from_image(photoData["image"])
	

func _input(event):
	if not photoAlbum.visible:
		return

	#if touching outside photo album, close it
	if event is InputEventMouseButton and event.pressed:
		if not photoAlbum.get_global_rect().has_point(get_global_mouse_position()):
			photoAlbum.hide()
			get_viewport().set_input_as_handled()
